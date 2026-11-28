const STORAGE_PREFIX = 'ftc_atlas_personal_layout_v1'
export const PERSONAL_LAYOUT_LIMIT = 1_000_000

export function personalLayoutKey(projectId, userId, teamId) {
  const user = userId ? 'account-' + userId : 'guest'
  const scope = teamId == null ? 'global' : 'team-' + teamId
  return [STORAGE_PREFIX, projectId, user, scope].join(':')
}

function validPosition(position) {
  return [position?.x, position?.y].every((coordinate) =>
    Number.isFinite(coordinate) && coordinate >= 0 && coordinate <= PERSONAL_LAYOUT_LIMIT
  )
}

function normalizeLayout(value) {
  const positions = Object.fromEntries(Object.entries(value?.positions || {}).filter(
    ([id, position]) => /^[1-9][0-9]*$/.test(id) && validPosition(position)
  ))
  return { enabled: value?.enabled === true, positions }
}

function applyLayoutChange(layout, action, payload) {
  if (action === 'enabled') return { ...layout, enabled: payload.enabled }
  if (action === 'reset') return { ...layout, positions: {} }

  const positions = { ...layout.positions }
  if (action === 'remove') delete positions[payload.nodeId]
  if (action === 'move') positions[payload.nodeId] = payload.position
  return { ...layout, positions }
}

export function createPersonalLayoutStore(storage) {
  let key = null
  let state = normalizeLayout(null)

  function read() {
    if (key == null) return normalizeLayout(null)
    try {
      return normalizeLayout(JSON.parse(storage.getItem(key)))
    } catch {
      return normalizeLayout(null)
    }
  }

  function update(action, payload) {
    if (key == null) return false

    try {
      const next = applyLayoutChange(read(), action, payload)
      storage.setItem(key, JSON.stringify(next))
      state = next
      return true
    } catch {
      return false
    }
  }

  return {
    get key() { return key },
    get snapshot() { return state },
    get enabled() { return state.enabled },
    get hasPositions() { return Object.keys(state.positions).length > 0 },
    position(nodeId) { return Object.hasOwn(state.positions, nodeId) ? state.positions[nodeId] : null },
    positions() { return Object.values(state.positions) },
    select(nextKey) {
      if (key === nextKey) return false
      key = nextKey
      state = read()
      return true
    },
    reload() { state = read() },
    apply(layout) { state = normalizeLayout(layout) },
    setEnabled(enabled) { return update('enabled', { enabled }) },
    setPosition(nodeId, position, officialPosition) {
      const id = String(nodeId)
      if (!/^[1-9][0-9]*$/.test(id) || !validPosition(position)) return false
      const action = position.x === officialPosition.x && position.y === officialPosition.y ? 'remove' : 'move'
      return update(action, { nodeId: id, position })
    },
    reset() { return update('reset') }
  }
}

export function createPersonalLayoutSync(store, request, notify) {
  let workspace = null
  let phase = 'local'
  let retryChange = null

  async function load() {
    const current = workspace
    const legacy = store.snapshot
    phase = 'loading'
    try {
      let remote = await request(current, 'load')
      if (current !== workspace) return
      if (remote == null && (legacy.enabled || Object.keys(legacy.positions).length)) {
        remote = await request(current, 'initialize', legacy)
      }
      if (current !== workspace) return
      store.apply(remote)
      phase = 'ready'
    } catch {
      if (current !== workspace) return
      phase = 'load-error'
    }
    notify()
  }

  async function write(action, payload) {
    const current = workspace
    const previous = store.snapshot
    retryChange = null
    phase = 'saving'
    store.apply(applyLayoutChange(previous, action, payload))
    try {
      const remote = await request(current, action, payload)
      if (current !== workspace) return
      store.apply(remote)
      phase = 'ready'
    } catch {
      if (current !== workspace) return
      store.apply(previous)
      retryChange = { action, payload }
      phase = 'save-error'
    }
    notify()
  }

  return {
    get phase() { return phase },
    get isCloud() { return Boolean(workspace?.owner) },
    get writable() { return phase === 'local' || phase === 'ready' },
    select(next) {
      if ((next?.key ?? null) === (workspace?.key ?? null)) return false
      workspace = next
      store.select(workspace?.key ?? null)
      retryChange = null
      phase = 'local'
      if (workspace?.owner) void load()
      return true
    },
    refresh() {
      if (phase !== 'ready') return
      return load()
    },
    save(action, payload) {
      if (phase !== 'ready') return false
      void write(action, payload)
      return true
    },
    retry() {
      if (phase === 'load-error') return load()
      if (retryChange && phase === 'save-error') return write(retryChange.action, retryChange.payload)
    }
  }
}

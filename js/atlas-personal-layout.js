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

export function createPersonalLayoutStore(storage) {
  let key = null
  let state = { enabled: false, positions: {} }

  function read() {
    if (key == null) return { enabled: false, positions: {} }
    try {
      const parsed = JSON.parse(storage.getItem(key))
      const positions = Object.fromEntries(Object.entries(parsed?.positions || {}).filter(
        ([id, position]) => /^[1-9][0-9]*$/.test(id) && validPosition(position)
      ))
      return { enabled: parsed?.enabled === true, positions }
    } catch {
      return { enabled: false, positions: {} }
    }
  }

  function update(apply) {
    if (key == null) return false

    try {
      const next = apply(read())
      storage.setItem(key, JSON.stringify(next))
      state = next
      return true
    } catch {
      return false
    }
  }

  return {
    get key() { return key },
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
    setEnabled(enabled) { return update((previous) => ({ ...previous, enabled })) },
    setPosition(nodeId, position, officialPosition) {
      const id = String(nodeId)
      if (!/^[1-9][0-9]*$/.test(id) || !validPosition(position)) return false
      return update((previous) => {
        const positions = { ...previous.positions }
        if (position.x === officialPosition.x && position.y === officialPosition.y) {
          delete positions[id]
        } else {
          positions[id] = { x: position.x, y: position.y }
        }
        return { ...previous, positions }
      })
    },
    reset() { return update((previous) => ({ ...previous, positions: {} })) }
  }
}

const PAGE_SIZE = 24
const BATCH_SIZE = 500

function fold(value) {
  return String(value || '').normalize('NFD').replace(/\p{M}/gu, '').toLowerCase()
}

async function readRows(query, signal) {
  const rows = []
  for (let start = 0; ; start += BATCH_SIZE) {
    const { data, error } = await query().order('id').range(start, start + BATCH_SIZE - 1).abortSignal(signal)
    if (error) throw error
    rows.push(...data)
    if (data.length < BATCH_SIZE) return rows
  }
}

export function createAtlasResourceLibrary({
  dialog, client, projectId, teamContext, preferTeam, openNode, close,
  escape, text, listNodes, mediaUrl, signTeamMedia, normalizeUrl
}) {
  const body = dialog.querySelector('#resourceLibraryBody')
  const search = dialog.querySelector('#resourceLibrarySearch')
  const scope = dialog.querySelector('#resourceLibraryScope')
  const results = dialog.querySelector('#resourceLibraryResults')
  const status = dialog.querySelector('#resourceLibraryStatus')
  const more = dialog.querySelector('#resourceLibraryMore')
  let view
  let request
  let contextKey
  let entries = []
  let limit = PAGE_SIZE

  function context() {
    const team = teamContext()
    scope.hidden = !team
    if (!team) scope.value = 'public'
    return scope.value === 'team' ? team : { id: null, key: 'public' }
  }

  function getListings(active, nodes, signal) {
    const team = active.id != null
    const base = (table, columns) => client.from(table).select(columns).eq('project_id', projectId)
    const nodeIds = [...nodes.keys()]
    if (!nodeIds.length) return Promise.resolve([])
    if (view === 'gallery') {
      return readRows(() => {
        const query = base(team ? 'atlas_team_node_media' : 'atlas_node_media',
          'id,node_id,media_type,title,caption,storage_path,external_url')
          .in('media_type', ['image', 'youtube', 'video'])
        return team ? query.eq('team_id', active.id).in('node_id', nodeIds) : query
      }, signal)
    }

    const references = readRows(() => {
      const query = base('atlas_document_references', 'id,title,url,source_type,note,public_node_id,team_node_id')
        .eq('node_scope', team ? 'team' : 'public')
      return team ? query.eq('team_id', active.id).in('team_node_id', nodeIds) : query
    }, signal)
    const resources = team ? [] : readRows(() => base('atlas_resources',
      'id,title,url,description,source_name,resource_type,related_node_id').eq('is_active', true), signal)
    return Promise.all([references, resources]).then(([refs, links]) => [
      ...refs.map(row => ({ ...row, node_id: team ? row.team_node_id : row.public_node_id })),
      ...links.map(row => ({ ...row, node_id: row.related_node_id, note: row.description, source_type: row.resource_type }))
    ])
  }

  function paint() {
    if (!dialog.open || body.hidden || entries.length === 0) return
    const active = context()
    if (active.key !== contextKey) return refresh()
    const terms = fold(search.value).trim().split(/\s+/)
    const matched = entries.filter(row => terms.every(term => row.searchText.includes(term)))
    const page = matched.slice(0, limit)
    status.textContent = matched.length
      ? `${page.length} / ${matched.length} ${text('rezultate', 'results')}`
      : text('Niciun rezultat pentru această căutare.', 'No results for this search.')
    more.hidden = matched.length <= limit
    results.innerHTML = page.map((row) => {
      const url = row.media_type ? mediaUrl({
        mediaType: row.media_type, storagePath: row.storage_path,
        externalUrl: row.external_url, isTeamMedia: active.id != null
      }) : normalizeUrl(row.url)
      const title = row.title || (row.media_type ? text('Material media', 'Media item') : url)
      const privateMedia = active.id != null && Boolean(row.storage_path)
      return `<article class="atlas-library-card">
        ${row.media_type === 'image' && url
          ? `<a href="${escape(url)}" target="_blank" rel="noopener noreferrer"><img src="${escape(url)}" loading="lazy" alt="${escape(title)}"></a>`
          : ''}
        <div class="atlas-library-card-body">
          <strong>${escape(title)}</strong>
          ${row.node || row.source_name ? `<span>${escape([row.node?.title, row.source_name].filter(Boolean).join(' · '))}</span>` : ''}
          ${row.caption || row.note ? `<p>${escape(row.caption || row.note)}</p>` : ''}
          <div class="atlas-library-card-actions">
            ${url ? `<a class="btn" href="${escape(url)}" target="_blank" rel="noopener noreferrer">${row.media_type ? text('Deschide media', 'Open media') : text('Deschide sursa', 'Open source')}</a>` : ''}
            ${privateMedia ? `<button class="btn" type="button" data-private-media="${row.index}">${text('Afișează media', 'Show media')}</button>` : ''}
            ${row.node ? `<button class="btn" type="button" data-resource-lesson="${row.index}">${text('Deschide lecția', 'Open lesson')}</button>` : ''}
          </div>
        </div>
      </article>`
    }).join('')
  }

  async function load() {
    request?.abort()
    const current = new AbortController()
    request = current
    const active = context()
    contextKey = active.key
    const nodes = new Map(listNodes(active).map(node => [Number(node.id), node]))
    entries = []
    limit = PAGE_SIZE
    results.replaceChildren()
    more.hidden = true
    status.textContent = text('Se încarcă biblioteca…', 'Loading library…')

    try {
      const rows = await getListings(active, nodes, current.signal)
      if (request !== current || current.signal.aborted || !dialog.open || body.hidden) return
      if (context().key !== contextKey) return refresh()
      entries = rows.filter(row => row.node_id == null ? view === 'docs' : nodes.has(Number(row.node_id)))
        .filter(row => row.media_type || normalizeUrl(row.url))
        .map((row, index) => {
          const node = nodes.get(Number(row.node_id))
          return { ...row, index, node, searchText: fold([
            row.title, row.note, row.caption, row.source_name, row.source_type, row.url, node?.title
          ].filter(Boolean).join(' ')) }
        })
      if (entries.length) paint()
      else status.textContent = text('Biblioteca este goală pentru Atlasul ales.', 'This Atlas library is empty.')
    } catch {
      if (request !== current || current.signal.aborted) return
      status.textContent = text('Biblioteca nu s-a încărcat.', 'Could not load the library.')
      results.innerHTML = `<button class="btn" type="button" data-resource-retry>${text('Încearcă din nou', 'Retry')}</button>`
    }
  }

  function refresh() {
    if (!body.hidden && dialog.open && context().key !== contextKey) void load()
  }

  function stop() {
    request?.abort()
    request = null
    body.hidden = true
    entries = []
    results.replaceChildren()
  }

  function open(nextView) {
    view = nextView
    body.hidden = false
    scope.value = preferTeam() && teamContext() ? 'team' : 'public'
    search.value = ''
    results.classList.toggle('atlas-library-gallery', view === 'gallery')
    void load()
  }

  scope.addEventListener('change', () => void load())
  search.addEventListener('input', () => {
    limit = PAGE_SIZE
    results.scrollTop = 0
    paint()
  })
  more.addEventListener('click', () => {
    limit += PAGE_SIZE
    paint()
    const next = results.children[limit - PAGE_SIZE]?.querySelector('a, button')
    next?.focus()
  })
  results.addEventListener('click', async (event) => {
    const button = event.target.closest('button')
    if (!button) return
    if (button.hasAttribute('data-resource-retry')) return load()
    const active = context()
    if (active.key !== contextKey) return refresh()
    if (button.hasAttribute('data-resource-lesson')) {
      const row = entries[Number(button.dataset.resourceLesson)]
      if (row?.node) openNode(row, active, close)
      return
    }
    const row = entries[Number(button.dataset.privateMedia)]
    if (!row?.storage_path || active.id == null) return
    button.disabled = true
    const url = normalizeUrl(await signTeamMedia(row.storage_path).catch(() => null))
    if (!button.isConnected || context().key !== active.key) return
    if (!url) {
      button.textContent = text('Reîncearcă afișarea', 'Retry loading media')
      button.disabled = false
      return
    }
    if (row.media_type === 'image') {
      const img = document.createElement('img')
      img.src = url
      img.alt = row.title || text('Imagine', 'Image')
      button.closest('article').prepend(img)
    }
    const link = document.createElement('a')
    link.href = url
    link.target = '_blank'
    link.rel = 'noopener noreferrer'
    link.className = 'btn'
    link.textContent = text('Deschide media', 'Open media')
    button.replaceWith(link)
    link.focus()
  })

  return { open, stop, refresh }
}

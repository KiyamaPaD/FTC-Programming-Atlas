import { createAtlasResourceLibrary } from './atlas-resource-library.js?v=144'
import { atlasSearchGroups } from './atlas-search.js?v=130'

const PAGE_SIZE = 24

export function createAtlasCodeLibrary({
  dialog, client, projectId, teamContext, preferTeam, canOpen, openNode,
  copyCode, renderCode, hydrateMath, languages, languageLabel, escape, text,
  listNodes, mediaUrl, signTeamMedia, normalizeUrl
}) {
  const codeBody = dialog.querySelector('#codeLibraryBody')
  const tabs = [...dialog.querySelectorAll('[data-library-view]')]
  const resources = createAtlasResourceLibrary({
    dialog, client, projectId, teamContext, preferTeam, openNode,
    escape, text, listNodes, mediaUrl, signTeamMedia, normalizeUrl,
    close: () => close()
  })
  const search = dialog.querySelector('#codeLibrarySearch')
  const scope = dialog.querySelector('#codeLibraryScope')
  const teamOption = scope.querySelector('[value="team"]')
  const language = dialog.querySelector('#codeLibraryLanguage')
  const reset = dialog.querySelector('#codeLibraryReset')
  const status = dialog.querySelector('#codeLibraryStatus')
  const results = dialog.querySelector('#codeLibraryResults')
  const pagination = dialog.querySelector('#codeLibraryPagination')
  const pageBack = pagination.querySelector('[data-page-step="-1"]')
  const pageNext = pagination.querySelector('[data-page-step="1"]')
  let offset = 0
  let requestedContext = ''
  let rows = []
  let timer
  let listRequest
  let previewRequest
  let previewCard
  let preview

  function readContext() {
    const team = teamContext()
    teamOption.hidden = !team
    scope.hidden = !team
    if (!team) scope.value = 'public'
    return scope.value === 'team' ? team : { id: null, departments: null, key: 'public' }
  }

  function stopPreview() {
    previewRequest?.abort()
    previewRequest = null
    preview = null
    previewCard = null
  }

  function clearList() {
    clearTimeout(timer)
    listRequest?.abort()
    listRequest = null
    stopPreview()
    rows = []
    results.replaceChildren()
    pagination.hidden = true
  }

  function close() {
    resources.stop()
    clearList()
    search.value = ''
    requestedContext = ''
    dialog.close()
  }

  async function queryCatalog(context, signal, exampleId = null) {
    const query = exampleId == null ? search.value.trim().slice(0, 120) : ''
    const { data, error } = await client.rpc('atlas_code_library', {
      p_project: projectId,
      p_team: context.id,
      p_departments: context.departments,
      p_query: query,
      p_groups: atlasSearchGroups(query),
      p_language: exampleId == null ? language.value || null : null,
      p_offset: exampleId == null ? offset : 0,
      p_example: exampleId
    }).abortSignal(signal)
    if (error) throw error
    return data || []
  }

  function stillCurrent(context, request) {
    return dialog.open && !request.signal.aborted && readContext().key === context.key
  }

  function renderRows(data) {
    rows = data
    const total = Number(rows[0]?.total_count || 0)
    if (!total) {
      status.textContent = text('Nu am găsit exemple pentru filtrele alese.', 'No examples found for these filters.')
      return
    }

    status.textContent = `${offset + 1}–${offset + rows.length} / ${total} ${text('exemple', 'examples')}`
    results.innerHTML = rows.map((row, index) => `
      <details class="code-library-example" data-example-row="${index}" name="atlas-code-examples">
        <summary>
          <span class="code-library-result-title">
            <strong>${escape(row.title || text('Exemplu de cod', 'Code example'))}</strong>
            <span>${escape(row.node_title)}</span>
          </span>
          <span class="code-language-badge">${escape(languageLabel(row.language))}</span>
        </summary>
        <div class="code-library-preview"></div>
      </details>`).join('')
    results.scrollTop = 0
    pagination.hidden = total <= PAGE_SIZE
    pageBack.disabled = offset === 0
    pageNext.disabled = offset + rows.length >= total
  }

  function searchCatalog({ debounce = false, focusResults = false } = {}) {
    clearList()
    const context = readContext()
    requestedContext = context.key
    reset.hidden = !search.value && !language.value && scope.value === defaultScope()
    status.textContent = text('Se încarcă exemplele…', 'Loading examples…')
    const request = new AbortController()
    listRequest = request
    timer = window.setTimeout(async () => {
      try {
        const data = await queryCatalog(context, request.signal)
        if (!stillCurrent(context, request)) return
        if (!data.length && offset) {
          offset = 0
          searchCatalog({ focusResults })
          return
        }
        renderRows(data)
        if (focusResults) status.focus({ preventScroll: true })
      } catch {
        if (!stillCurrent(context, request)) return
        status.textContent = text('Nu am putut încărca exemplele.', 'Could not load examples.')
        results.innerHTML = `<button type="button" class="btn" data-library-retry>${text('Încearcă din nou', 'Retry')}</button>`
      }
    }, debounce ? 180 : 0)
  }

  function refresh() {
    if (!dialog.open) return
    if (codeBody.hidden) return resources.refresh()
    if (readContext().key === requestedContext) return
    offset = 0
    searchCatalog()
  }

  function defaultScope() {
    return preferTeam() && teamContext() ? 'team' : 'public'
  }

  function selectView(view) {
    for (const tab of tabs) tab.setAttribute('aria-pressed', String(tab.dataset.libraryView === view))
    codeBody.hidden = view !== 'code'
    resources.stop()
    clearList()
    if (view !== 'code') {
      resources.open(view)
      return
    }

    scope.value = defaultScope()
    const options = languages().map(([key, label]) =>
      new Option(key === 'text' ? text('Text simplu', 'Plain text') : label, key))
    language.replaceChildren(new Option(text('Toate limbajele', 'All languages'), ''), ...options)
    offset = 0
    searchCatalog()
  }

  function open() {
    if (dialog.open || !canOpen()) return
    for (const item of dialog.querySelectorAll('[data-study-view]')) {
      const query = new URLSearchParams({ view: item.dataset.studyView })
      if (preferTeam() && teamContext()?.id === 1) query.set('team', '1')
      item.href = '/study-library.html?' + query
      item.textContent = item.dataset.studyView === 'labs'
        ? text('Laboratoare', 'Labs') : text('Formule', 'Formulas')
    }
    selectView('code')
    dialog.showModal()
    if (window.matchMedia('(pointer: fine)').matches) search.focus()
  }

  for (const tab of tabs) {
    tab.addEventListener('click', () => {
      if (tab.getAttribute('aria-pressed') !== 'true') selectView(tab.dataset.libraryView)
    })
  }

  async function showPreview(card) {
    stopPreview()
    previewCard = card
    const row = rows[Number(card.dataset.exampleRow)]
    const surface = card.querySelector('.code-library-preview')
    const context = readContext()
    if (!row || context.key !== requestedContext) return

    const request = new AbortController()
    previewRequest = request
    surface.textContent = text('Se încarcă codul…', 'Loading code…')
    try {
      const [example] = await queryCatalog(context, request.signal, Number(row.example_id))
      if (!stillCurrent(context, request) || !card.open || card !== previewCard) return
      if (!example || example.node_id !== row.node_id || typeof example.code !== 'string') {
        surface.textContent = text('Exemplul nu mai este disponibil.', 'This example is no longer available.')
        return
      }
      preview = example
      surface.innerHTML = `
        ${example.description ? `<p class="code-snippet-description">${escape(example.description)}</p>` : ''}
        ${renderCode(example)}
        <div class="code-library-preview-actions">
          <button class="btn primary" type="button" data-library-copy>${text('Copiază codul', 'Copy code')}</button>
          <button class="btn" type="button" data-library-lesson>${text('Deschide lecția', 'Open lesson')}</button>
          <span class="code-library-action-status" role="status"></span>
        </div>`
      void hydrateMath(surface)
    } catch {
      if (!stillCurrent(context, request) || !card.open || card !== previewCard) return
      surface.innerHTML = `<p>${text('Codul nu s-a încărcat.', 'Could not load the code.')}</p>
        <button type="button" class="btn" data-preview-retry>${text('Încearcă din nou', 'Retry')}</button>`
    }
  }

  results.addEventListener('toggle', (event) => {
    const card = event.target
    if (!card.matches?.('details[data-example-row]') || !card.isConnected || !dialog.open) return
    if (card.open) {
      if (card !== previewCard) void showPreview(card)
    } else if (card === previewCard) {
      stopPreview()
      card.querySelector('.code-library-preview').replaceChildren()
    }
  }, true)

  results.addEventListener('click', async (event) => {
    const target = event.target.closest('button')
    if (!target) return
    if (target.hasAttribute('data-library-retry')) {
      searchCatalog()
      return
    }
    const card = target.closest('[data-example-row]')
    const context = readContext()
    if (!card || context.key !== requestedContext) return refresh()
    if (target.hasAttribute('data-preview-retry')) {
      void showPreview(card)
      return
    }
    if (!preview || card !== previewCard || !card.open) return
    if (target.hasAttribute('data-library-lesson')) {
      openNode(preview, context, close)
      return
    }
    if (target.hasAttribute('data-library-copy')) {
      const copyStatus = card.querySelector('.code-library-action-status')
      try {
        await copyCode(preview.code)
        copyStatus.textContent = text('Copiat.', 'Copied.')
      } catch {
        copyStatus.textContent = text('Selectează codul pentru a-l copia.', 'Select the code to copy it.')
      }
    }
  })

  reset.addEventListener('click', () => {
    search.value = ''
    language.value = ''
    scope.value = defaultScope()
    offset = 0
    status.focus({ preventScroll: true })
    searchCatalog()
  })

  search.addEventListener('input', () => {
    offset = 0
    searchCatalog({ debounce: true })
  })
  for (const select of [scope, language]) {
    select.addEventListener('change', () => {
      offset = 0
      searchCatalog()
    })
  }

  pagination.addEventListener('click', (event) => {
    const button = event.target.closest('[data-page-step]')
    if (!button || button.disabled) return
    offset += PAGE_SIZE * Number(button.dataset.pageStep)
    searchCatalog({ focusResults: true })
  })

  dialog.querySelector('[data-close-code-library]').addEventListener('click', close)
  dialog.addEventListener('click', (event) => {
    if (event.target === dialog) close()
  })
  dialog.addEventListener('cancel', (event) => {
    event.preventDefault()
    close()
  })

  return { open, close, refresh, isOpen: () => dialog.open }
}

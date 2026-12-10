export function studyTeamId(value) {
  const serialized = String(value ?? '')
  if (!/^[1-9]\d*$/.test(serialized)) return null
  const id = Number(serialized)
  return Number.isSafeInteger(id) ? id : null
}

export function studyLibraryUrl(view, { entry, team, query, category, page } = {}) {
  const params = new URLSearchParams({ view })
  if (entry) params.set('entry', entry)
  const id = studyTeamId(team)
  if (id) params.set('team', String(id))
  const text = studyQueryText(query).trim()
  if (text) params.set('q', text)
  if (category) params.set('category', category)
  const number = studyPageNumber(page)
  if (number > 1) params.set('page', String(number))
  return '/study-library.html?' + params
}

export function studyQueryText(value) {
  return String(value ?? '').slice(0, 120)
}

function studyPageNumber(value) {
  const serialized = String(value ?? '')
  if (!/^[1-9]\d*$/.test(serialized)) return 1
  const number = Number(serialized)
  return Number.isSafeInteger(number) ? number : 1
}

const greekNames = {
  α: 'alpha', β: 'beta', γ: 'gamma', δ: 'delta', ε: 'epsilon', ζ: 'zeta',
  η: 'eta', θ: 'theta', κ: 'kappa', λ: 'lambda', μ: 'mu', ν: 'nu',
  π: 'pi', ρ: 'rho', σ: 'sigma', τ: 'tau', φ: 'phi', ψ: 'psi', ω: 'omega'
}

function studySearchKey(value) {
  return String(value ?? '').normalize('NFKD').toLowerCase()
    .replace(/\p{M}/gu, '')
    .replace(/\\(?:left|right|quad|qquad|text|mathrm|operatorname)\b/g, ' ')
    .replace(/([\p{L}\p{N}])[_^]\{?([\p{L}\p{N}]+)\}?/gu, '$1$2')
    .replace(/[α-ω]/g, letter => greekNames[letter] ? ' ' + greekNames[letter] + ' ' : letter)
    .replace(/[^\p{L}\p{N}]+/gu, ' ')
    .trim()
}

export function buildStudySearchIndex(entries, catalog) {
  return entries.map(entry => {
    const title = studySearchKey(entry.title)
    const primary = studySearchKey([entry.id, entry.category, entry.meaning, entry.objective,
      ...entry.nodes.map(id => catalog[id]?.title)].join(' '))
    const details = studySearchKey([entry.variables, entry.assumptions, entry.derivation, entry.example,
      entry.instruction, entry.interpretation, entry.limits, entry.tex, entry.model,
      ...(entry.controls || []).map(control => control.label), ...(entry.questions || [])].join(' '))
    return { entry, title, primary: title + ' ' + primary, keywords: title + ' ' + primary + ' ' + details }
  })
}

export function studyResultPage(index, { query, category, page } = {}) {
  const phrase = studySearchKey(studyQueryText(query))
  const terms = phrase ? [...new Set(phrase.split(' '))] : []
  const ranked = []
  for (const item of index) {
    if (category && item.entry.category !== category) continue
    if (!terms.every(term => item.keywords.includes(term))) continue
    const priority = terms.length
      ? Number(item.title.includes(phrase)) * 2 + Number(terms.every(term => item.primary.includes(term)))
      : 0
    ranked.push({ entry: item.entry, priority })
  }
  ranked.sort((a, b) => b.priority - a.priority)
  const size = 12
  const total = ranked.length
  const pageCount = Math.max(1, Math.ceil(total / size))
  const current = Math.min(studyPageNumber(page), pageCount)
  const start = (current - 1) * size
  const items = ranked.slice(start, start + size).map(row => row.entry)
  return { items, total, current, pageCount, first: total ? start + 1 : 0, last: start + items.length }
}

export function studyTraceCsv(traces) {
  const lines = ['x,serie,y']
  for (const { label, points } of traces) {
    const quoted = '"' + label.replaceAll('"', '""') + '"'
    for (const [x, y] of points) lines.push([x, quoted, y].join(','))
  }
  return lines.join('\n')
}

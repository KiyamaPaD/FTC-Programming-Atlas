import { readAtlasLanguage } from './atlas-language.mjs?v=162'
import { hydrateAtlasMath } from './atlas-math.js?v=148'
import { formulas } from './atlas-formulas.mjs?v=225'
import { experiments } from './atlas-experiments.mjs?v=227'
import { buildStudySearchIndex, studyLibraryUrl, studyQueryText, studyResultPage, studyTeamId, studyTraceCsv }
  from './atlas-study-utils.mjs?v=226'

const params = new URLSearchParams(location.search)
const isLab = params.get('view') === 'labs'
const currentView = isLab ? 'labs' : 'formulas'
const teamId = studyTeamId(params.get('team'))
const entries = isLab ? experiments : formulas
const results = document.querySelector('#studyResults')
const status = document.querySelector('#studyStatus')
const pager = document.querySelector('#studyPager')
const search = document.querySelector('#studySearch')
const category = document.querySelector('#studyCategory')
const target = entries.find(entry => entry.id === params.get('entry'))
const categories = [...new Set(entries.map(entry => entry.category))]
const context = {
  query: studyQueryText(params.get('q')),
  category: categories.includes(params.get('category')) ? params.get('category') : '',
  page: params.get('page')
}
const format = new Intl.NumberFormat(readAtlasLanguage() === 'en' ? 'en-GB' : 'ro-RO', { maximumSignificantDigits: 5 })
const ticks = new Intl.NumberFormat(readAtlasLanguage() === 'en' ? 'en-GB' : 'ro-RO', { maximumSignificantDigits: 3 })
const colors = ['#d3b1fa', '#6ee7d9', '#fdad76', '#f691ba', '#9abaff']
const dashes = ['', '9 4', '3 3', '11 4 2 4', '2 5']
const svgNamespace = 'http://www.w3.org/2000/svg'

function element(tag, value) {
  const item = document.createElement(tag)
  if (value !== undefined) item.textContent = value
  return item
}

function studyURL(view, id) {
  return studyLibraryUrl(view, { ...(view === currentView ? context : { query: context.query }), entry: id, team: teamId })
}

function link(name, url) {
  const a = element('a', name)
  a.href = url
  return a
}

function svg(tag, attributes = {}, value) {
  const node = document.createElementNS(svgNamespace, tag)
  for (const [attribute, data] of Object.entries(attributes)) node.setAttribute(attribute, data)
  if (value !== undefined) node.textContent = value
  return node
}

function group(card, title, content) {
  const section = element('section')
  section.append(element('h3', title), typeof content === 'string' ? element('p', content) : content)
  card.append(section)
}

function accordion(label) {
  const details = element('details')
  details.append(element('summary', label))
  return details
}

function math(tex) {
  const formula = element('div', '\\[' + tex + '\\]')
  formula.dataset.atlasMathContent = ''
  return formula
}

async function copyText(value) {
  await navigator.clipboard.writeText(value)
}

function lessonLinks(entry, catalog) {
  const nav = element('ul')
  for (const id of entry.nodes) {
    const lesson = catalog[id]
    if (!lesson) continue
    const address = teamId === 1 && lesson.team ? '/#team-1-node-' + lesson.team : '/node/' + id
    const item = element('li')
    item.append(link(lesson.title, address))
    nav.append(item)
  }
  return nav
}

function drawChart(container, data) {
  const allPoints = data.traces.flatMap(({ points }) => points)
  let [minX, maxX] = [Math.min, Math.max].map(fn => fn(...allPoints.map(([x]) => x)))
  let [minY, maxY] = [Math.min, Math.max].map(fn => fn(...allPoints.map(([, y]) => y), 0))
  const width = Math.min(680, Math.max(250, document.documentElement.clientWidth - 80))
  const height = width < 500 ? 278 : 330
  const left = 51
  const top = 36
  const innerWidth = width - left - 12
  const innerHeight = height - top - 48
  if (data.xDomain) [minX, maxX] = data.xDomain
  if (maxX === minX) { minX -= 0.5; maxX += 0.5 }
  if (maxY === minY) { minY -= 0.5; maxY += 0.5 }
  if (data.equalAxes) {
    const scale = Math.min(innerWidth / (maxX - minX), innerHeight / (maxY - minY))
    const extraX = (innerWidth / scale - (maxX - minX)) / 2
    const extraY = (innerHeight / scale - (maxY - minY)) / 2
    minX -= extraX
    maxX += extraX
    minY -= extraY
    maxY += extraY
  }
  const x = value => left + (value - minX) / (maxX - minX) * innerWidth
  const y = value => top + innerHeight - (value - minY) / (maxY - minY) * innerHeight
  const caption = data.equalAxes ? 'Diagramă în plan: ' + data.x + ', ' + data.y : data.y + ' în funcție de ' + data.x.toLowerCase()
  const chart = svg('svg', { viewBox: `0 0 ${width} ${height}`, role: 'img', 'aria-label': caption })
  const bottom = top + innerHeight
  const right = left + innerWidth
  const legend = element('ul')
  legend.className = 'chart-legend'
  chart.append(svg('text', { x: left, y: 20 }, data.y))
  chart.append(svg('text', { x: right, y: height - 7, 'text-anchor': 'end' }, data.x))
  for (let i = 0; i <= 4; i++) {
    const yValue = minY + (maxY - minY) * i / 4
    const xValue = minX + (maxX - minX) * i / 4
    chart.append(svg('line', { x1: left, x2: right, y1: y(yValue), y2: y(yValue), class: 'gridline' }))
    chart.append(svg('line', { x1: x(xValue), x2: x(xValue), y1: top, y2: bottom, class: 'gridline' }))
    chart.append(svg('text', { x: left - 7, y: y(yValue) + 5, 'text-anchor': 'end' }, ticks.format(yValue)))
    chart.append(svg('text', { x: x(xValue), y: bottom + 21, 'text-anchor': 'middle' }, ticks.format(xValue)))
  }
  data.traces.forEach(({ points, label, dots }, i) => {
    const color = colors[i % colors.length]
    if (dots) {
      for (const [time, value] of points) chart.append(svg('circle', { cx: x(time), cy: y(value), r: 2.8, fill: color }))
    } else {
      chart.append(svg('polyline', {
        points: points.map(([time, value]) => `${x(time)},${y(value)}`).join(' '),
        fill: 'none', stroke: color, 'stroke-width': 2.5, 'stroke-dasharray': dashes[i % dashes.length]
      }))
    }
    const labelItem = element('li', label)
    const swatch = svg('svg', { viewBox: '0 0 28 8', width: 28, height: 8, 'aria-hidden': 'true' })
    swatch.append(dots
      ? svg('circle', { cx: 14, cy: 4, r: 3, fill: color })
      : svg('line', { x1: 0, x2: 28, y1: 4, y2: 4, stroke: color, 'stroke-width': 3, 'stroke-dasharray': dashes[i % dashes.length] }))
    labelItem.prepend(swatch)
    legend.append(labelItem)

  })
  for (const [name, [px, py]] of Object.entries(data.labels ?? {})) {
    const cx = x(px)
    const cy = y(py)
    const [dx, dy] = data.labelOffsets?.[name] ?? [cx > right - 38 ? -6 : 6, cy < top + 16 ? 16 : -5]
    chart.append(svg('circle', { cx, cy, r: 3, fill: 'currentColor' }))
    chart.append(svg('text', {
      x: cx + dx, y: cy + dy, 'text-anchor': dx < 0 ? 'end' : 'start'
    }, name))
  }
  const figure = element('figure')
  figure.append(chart, legend)
  if (data.summary) figure.append(element('figcaption', data.summary + ' = ' + format.format(data.value)))
  if (data.measurements?.length) {
    const metrics = element('ul')
    for (const [label, value] of data.measurements) {
      metrics.append(element('li', label + ' = ' + (typeof value === 'number' ? format.format(value) : value)))
    }
    figure.append(metrics)
  }
  const csv = element('button', 'Exportă punctele CSV')
  csv.type = 'button'
  csv.addEventListener('click', () => {
    const url = URL.createObjectURL(new Blob([studyTraceCsv(data.traces)], { type: 'text/csv;charset=utf-8' }))
    const download = link('', url)
    download.download = 'atlas-simulare.csv'
    download.click()
    setTimeout(() => URL.revokeObjectURL(url), 1000)
  })
  figure.append(csv)
  container.append(figure)
}

function interactiveLab(card, entry) {
  const form = element('form')
  form.className = 'lab-controls'
  form.addEventListener('submit', event => event.preventDefault())
  const charts = element('div')
  const rows = entry.controls.map(control => {
    const label = element('label', control.label)
    const input = element('input')
    const output = element('output')
    input.type = 'range'
    input.min = control.min
    input.max = control.max
    input.step = control.step
    input.value = control.initial
    label.append(input, output)
    form.append(label)
    return { control, input, output }
  })
  const reset = element('button', 'Resetează parametrii')
  reset.type = 'button'
  reset.addEventListener('click', () => {
    for (const { control, input } of rows) input.value = control.initial
    paint()
  })
  form.append(reset)
  card.append(form, charts)

  function paint() {
    const values = Object.fromEntries(rows.map(({ control, input, output }) => {
      output.value = format.format(input.valueAsNumber)
      return [control.key, input.valueAsNumber]
    }))
    const data = entry.simulate(values)
    charts.replaceChildren()
    drawChart(charts, data)
    if (data.secondary) drawChart(charts, data.secondary)
    for (const chart of data.extraCharts ?? []) drawChart(charts, chart)
  }

  form.addEventListener('input', paint)
  window.addEventListener('resize', paint)
  paint()
}

function renderEntry(entry, catalog) {
  const view = isLab ? 'labs' : 'formulas'
  const card = element('article')
  card.className = 'study-card'
  const heading = element('h2')
  heading.append(link(entry.title, studyURL(view, entry.id)))
  card.append(element('span', entry.category), heading, element('p', entry.objective || entry.meaning))
  if (!target && isLab) return card
  if (isLab && entry.href) {
    card.append(link('Deschide simulatorul de autonomie', entry.href))
  } else {
    card.append(math(isLab ? entry.model : entry.tex))
    if (isLab) {
      interactiveLab(card, entry)
      group(card, 'Instrucțiuni', entry.instruction)
      group(card, 'Interpretare', entry.interpretation)
      group(card, 'Limitele modelului', entry.limits)
      const questions = element('ol')
      questions.append(...entry.questions.map(question => element('li', question)))
      group(card, 'Întrebări de verificare', questions)
    } else {
      const details = accordion('Variabile, ipoteze și calcul')
      details.open = Boolean(target)
      group(details, 'Variabile și unități', entry.variables)
      group(details, 'Ipoteze și domeniu', entry.assumptions)
      group(details, 'Deducere', entry.derivation)
      group(details, 'Exemplu', entry.example)
      card.append(details)
    }
  }
  const lessons = lessonLinks(entry, catalog)
  if (lessons.childElementCount) group(card, 'Lecții conectate', lessons)
  const related = isLab ? formulas.filter(formula => formula.lab === entry.id) : experiments.filter(lab => lab.id === entry.lab)
  if (related.length) {
    const links = element('ul')
    for (const item of related) {
      const row = element('li')
      row.append(link(item.title, studyURL(isLab ? 'formulas' : 'labs', item.id)))
      links.append(row)
    }
    group(card, isLab ? 'Formule legate' : 'Laborator', links)
  }
  return card
}

const catalog = (await import('./atlas-study-lessons.mjs?v=223')).lessonCatalog
document.querySelector(isLab ? '#labsNav' : '#formulasNav').setAttribute('aria-current', 'page')
if (teamId) document.querySelector('#atlasHome').href = '/#team-' + teamId
const pageName = isLab ? 'Laboratoare experimentale' : 'Biblioteca de formule'
document.title = (target?.title || pageName) + ' · FTC Programming Atlas'
document.querySelector('#studyTitle').textContent = target?.title || pageName
document.querySelector('#studyIntro').textContent = isLab
  ? 'Simulări idealizate cu parametri reglabili. Graficele sunt calculate din modelele afișate.'
  : 'Fiecare formulă include notația, unitățile, ipotezele și un exemplu de calcul.'
category.append(new Option('Toate categoriile', ''), ...categories.map(value => new Option(value, value)))

function updateNavLinks() {
  document.querySelector('#formulasNav').href = studyURL('formulas')
  document.querySelector('#labsNav').href = studyURL('labs')
}

function updatePager({ current, pageCount }) {
  pager.replaceChildren()
  pager.hidden = pageCount <= 1
  if (pager.hidden) return
  function pageLink(label, page) {
    return link(label, studyLibraryUrl(currentView, { ...context, team: teamId, page }))
  }
  if (current > 1) pager.append(pageLink('Pagina anterioară', current - 1))
  pager.append(element('span', 'Pagina ' + current + ' din ' + pageCount))
  if (current < pageCount) pager.append(pageLink('Pagina următoare', current + 1))
}

if (target) {
  document.querySelector('#studyFilters').hidden = true
  const hasFilter = context.query.trim() || context.category || Number(context.page) > 1
  const backLabel = hasFilter ? 'Înapoi la rezultate' : (isLab ? 'Toate laboratoarele' : 'Toate formulele')
  status.append(link(backLabel, studyURL(currentView)))
  results.append(renderEntry(target, catalog))
  updateNavLinks()
  void hydrateAtlasMath(results, copyText)
} else {
  const index = buildStudySearchIndex(entries, catalog)
  search.value = context.query
  category.value = context.category

  function paintCatalog() {
    const page = studyResultPage(index, context)
    context.page = page.current
    const url = studyURL(currentView)
    if (location.pathname + location.search !== url) history.replaceState(history.state, '', url)
    status.textContent = page.total ? 'Rezultate ' + page.first + '–' + page.last + ' din ' + page.total : 'Niciun rezultat.'
    results.replaceChildren(...page.items.map(entry => renderEntry(entry, catalog)))
    updatePager(page)
    updateNavLinks()
    if (!isLab) void hydrateAtlasMath(results, copyText)
  }

  function applyFilters() {
    context.query = search.value
    context.category = category.value
    context.page = 1
    paintCatalog()
  }

  search.addEventListener('input', applyFilters)
  category.addEventListener('change', applyFilters)
  paintCatalog()
}

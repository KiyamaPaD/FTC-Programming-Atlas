import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { test } from 'node:test'
import { runInNewContext } from 'node:vm'

const app = readFileSync(new URL('../js/atlas-script.js', import.meta.url), 'utf8')

function source(start, end) {
  return app.slice(app.indexOf(start), app.indexOf(end, app.indexOf(start)))
}

test('crossing the viewport buffer keeps overlapping cards and edges mounted', () => {
  function node(id) {
    return { id, title: `Node ${id}`, links: [], x: id * 50, y: 0 }
  }

  const [leaving, stable, adjacent, entering] = [1, 2, 3, 4].map(node)
  leaving.links.push({ targetId: 2 })
  stable.links.push({ targetId: 3 })
  adjacent.links.push({ targetId: 4 })

  const cards = []
  const edges = []
  function addEdges(html) {
    for (const [, edgeSource, edgeTarget] of html.matchAll(/data-edge-source="(\d+)" data-edge-target="(\d+)"/g)) {
      const edge = { dataset: { edgeSource, edgeTarget }, remove: () => edges.splice(edges.indexOf(edge), 1) }
      edges.push(edge)
    }
  }

  const linkLayer = {
    get childElementCount() { return edges.length + Number(this.hasDefs) },
    getAttribute: () => null,
    setAttribute() {},
    querySelectorAll: () => edges,
    set innerHTML(html) {
      this.hasDefs = html.includes('<defs>')
      edges.length = 0
      addEdges(html)
    },
    insertAdjacentHTML: (_position, html) => addEdges(html)
  }
  const nodeLayer = {
    children: cards,
    replaceChildren(fragment) { this.children.length = 0; this.insertBefore(fragment, null) },
    insertBefore(fragment, before) {
      for (const element of fragment.children) element.parentNode = this
      cards.splice(before ? cards.indexOf(before) : cards.length, 0, ...fragment.children)
    }
  }
  let inView = [leaving, stable, adjacent]
  let viewport = { left: 0, top: 0, right: 400, bottom: 800 }
  const sandbox = {
    nodeLayer, linkLayer, selectedId: adjacent.id,
    WORLD_WIDTH: 3000, WORLD_HEIGHT: 4000, VIEWPORT_CULL_MARGIN: 1600,
    renderedWorldViewport: null, editorMode: false, layoutEditMode: false,
    arrangingPersonalLayout: false, view: { x: 0, y: 0 },
    getRenderableNodes: () => inView,
    currentWorldViewport: () => viewport,
    findNode: (id) => [leaving, stable, adjacent, entering].find((item) => item.id === id),
    prefersReducedMotion: () => true, isTouchLayout: () => true,
    isEdgeSelected: () => false, isTeamNodeRead: () => false, canEditNode: () => false,
    getEdgeGeometry: () => ({ pathD: 'M 0 0 L 10 10', labelX: 5, labelY: 5 }),
    nodeSize: () => ({ width: 100, height: 100 }),
    nodeRoutePath: (item) => `/node/${item.id}`,
    mapNodePosition: (item) => item,
    nodeTagNames: () => [],
    nodeCategoryName: () => 'Category', nodeDifficultyName: () => 'Beginner',
    nodeContentPlainText: () => '', nodeReaderTitle: node => node.title, escapeHtml: String,
    document: {
      createDocumentFragment: () => ({
        children: [],
        get childElementCount() { return this.children.length },
        appendChild(element) { this.children.push(element) }
      }),
      createElement: () => {
        const element = {
          dataset: {}, style: {}, addEventListener() {}, setAttribute() {},
          querySelectorAll: () => [],
          remove: () => cards.splice(cards.indexOf(element), 1)
        }
        return element
      }
    }
  }

  runInNewContext(
    source('function rememberViewportGraphState()', 'function hasActiveFilters()') +
    source('function renderLinks(', 'function renderSelectedStrip()'),
    sandbox
  )

  sandbox.updateViewportGraph()
  const stableCard = cards.find((card) => card.dataset.nodeId === '2')
  const stableEdge = edges.find((edge) => edge.dataset.edgeSource === '2')

  viewport = { left: 850, top: 0, right: 1250, bottom: 800 }
  inView = [stable, adjacent, entering]
  sandbox.updateViewportGraph()

  assert.deepEqual(cards.map((card) => card.dataset.nodeId), ['2', '4', '3'])
  assert.deepEqual(edges.map((edge) => edge.dataset.edgeSource), ['2', '3'])
  assert.equal(cards[0], stableCard)
  assert.equal(edges[0], stableEdge)
  assert.equal(linkLayer.hasDefs, true)
})

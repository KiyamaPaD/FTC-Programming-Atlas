import { atlasHighlightRanges } from './atlas-search.js?v=130'

const highlightName = 'atlas-quick-find'
const blockSelector = 'address, article, blockquote, dd, div, dl, dt, figcaption, figure, h1, h2, h3, h4, h5, h6, li, ol, p, pre, section, table, td, th, ul'
const skipSelector = '.atlas-formula, button, iframe, script, style, textarea, [hidden], [aria-hidden="true"]'

function collectTextBlocks(root) {
  const blocks = []
  let block = { text: '', pieces: [] }

  function endBlock() {
    if (block.pieces.length) blocks.push(block)
    block = { text: '', pieces: [] }
  }

  function visit(node) {
    if (node.nodeType === Node.TEXT_NODE) {
      if (!node.data) return
      const start = block.text.length
      block.text += node.data
      block.pieces.push({ node, start, end: block.text.length })
      return
    }

    if (node.nodeType !== Node.ELEMENT_NODE) return
    if (node.matches(skipSelector)) {
      endBlock()
      return
    }
    if (node.tagName === 'BR') {
      block.text += ' '
      return
    }

    const boundary = node.matches(blockSelector)
    if (boundary) endBlock()
    for (const child of node.childNodes) visit(child)
    if (boundary) endBlock()
  }

  for (const child of root.childNodes) visit(child)
  endBlock()
  return blocks
}

function addSurfaceHighlights(highlight, surface, query) {
  if (!surface) return
  const blocks = collectTextBlocks(surface)
  const matches = atlasHighlightRanges(blocks.map(({ text }) => text), query)

  blocks.forEach(({ pieces }, index) => {
    for (const [start, end] of matches[index]) {
      const first = pieces.find((piece) => piece.end > start)
      const last = pieces.find((piece) => piece.end >= end)
      const range = surface.ownerDocument.createRange()
      range.setStart(first.node, start - first.start)
      range.setEnd(last.node, end - last.start)
      highlight.add(range)
    }
  })
}

export function createLessonHighlighter(panel) {
  const registry = globalThis.CSS?.highlights
  if (!registry || !globalThis.Highlight) return () => {}

  let activeQuery = ''

  function paint() {
    const highlight = new Highlight()
    addSurfaceHighlights(highlight, panel.querySelector('.detail-title'), activeQuery)
    addSurfaceHighlights(highlight, panel.querySelector('.detail-document-card .doc-text'), activeQuery)
    if (highlight.size) registry.set(highlightName, highlight)
    else registry.delete(highlightName)
  }

  // Lazy attachments and translated lesson text can arrive after the panel opens.
  const observer = new MutationObserver(paint)

  return (query) => {
    observer.disconnect()
    activeQuery = query
    if (!activeQuery) {
      registry.delete(highlightName)
      return
    }

    paint()
    observer.observe(panel, { childList: true, characterData: true, subtree: true })
  }
}

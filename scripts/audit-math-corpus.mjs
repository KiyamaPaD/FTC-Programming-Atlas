import fs from 'node:fs'
import { splitAtlasMath } from '../js/atlas-math.js'
import { renderToString } from '../js/vendor/katex-0.19.1/katex.mjs'

const documents = JSON.parse(fs.readFileSync(process.argv[2], 'utf8'))
const errors = [], warnings = []
let formulas = 0
for (const doc of documents) {
  for (const [index, segment] of doc.segments.entries()) {
    for (const part of splitAtlasMath(segment)) {
      if (!part.tex) continue
      formulas++
      try {
        renderToString(part.tex, { displayMode: part.display, trust: false, strict: 'error', throwOnError: true, maxExpand: 256, maxSize: 12 })
      } catch (error) {
        errors.push({ kind: doc.kind, id: doc.id, node: doc.node_id, language: doc.language, title: doc.title, index, tex: part.tex, error: error.message })
      }
    }
    const dollars = segment.match(/(?<![\\$])\$(?!\$)([^$\n]{1,400})\$(?!\$)/g)
    if (dollars?.length) warnings.push({ kind: doc.kind, id: doc.id, node: doc.node_id, type: 'single-dollar', samples: dollars.slice(0, 3) })
    const opens = (segment.match(/(?<!\\)\\\(/g) || []).length + (segment.match(/(?<!\\)\\\[/g) || []).length
    const closes = (segment.match(/(?<!\\)\\\)/g) || []).length + (segment.match(/(?<!\\)\\\]/g) || []).length
    if (opens !== closes) warnings.push({ kind: doc.kind, id: doc.id, node: doc.node_id, type: 'delimiter-across-text-nodes-or-incomplete', index, sample: segment.slice(0, 350) })
  }
}
const report = { documents: documents.length, formulas, errors, warnings, controls: documents.filter(d => d.controls?.length).map(d => ({ kind: d.kind, id: d.id, node: d.node_id, controls: d.controls })) }
fs.writeFileSync(process.argv[3], JSON.stringify(report, null, 2))
console.log(JSON.stringify({ documents: report.documents, formulas, errors: errors.length, warnings: warnings.length, controls: report.controls.length }))
if (process.argv.includes('--check') && (errors.length || warnings.length || report.controls.length)) process.exitCode = 1

import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { test } from 'node:test'
import { runInNewContext } from 'node:vm'

const coverageScript = readFileSync(new URL('../js/atlas-i18n-v56.js', import.meta.url), 'utf8').replace(/^import .*\n/, '')

for (const language of ['ro', 'en']) {
  test(`reapplying UI translations leaves an unchanged ${language} viewer untouched`, () => {
    let writes = 0

    function textElement(initial) {
      let text = initial
      return {
        dataset: {},
        get textContent() { return text },
        set textContent(value) {
          text = value
          writes++
        }
      }
    }

    const note = textElement('Editor instructions')
    const title = textElement('Tutorial')
    const subtitle = textElement('')
    const textarea = { dataset: {}, value: 'Tutorial source', setAttribute() {} }
    const elements = {
      modalTitle: title,
      modalSubtitle: subtitle,
      contentInput: textarea,
      modalBackdrop: { classList: { contains: () => true } }
    }
    const sandbox = {
      readAtlasLanguage: () => language,
      Element: class {},
      localStorage: { getItem: () => language },
      NodeFilter: { SHOW_ELEMENT: 1, SHOW_TEXT: 4 },
      document: {
        readyState: 'loading',
        addEventListener() {},
        createTreeWalker: () => ({ nextNode: () => null }),
        getElementById: (id) => elements[id] || null,
        querySelector: (selector) => selector === '.tools-note' ? note : null,
        querySelectorAll: () => []
      }
    }

    runInNewContext(coverageScript, sandbox)
    sandbox.applyAll()
    assert.equal(writes, 3)
    sandbox.applyAll()
    assert.equal(writes, 3)
  })
}

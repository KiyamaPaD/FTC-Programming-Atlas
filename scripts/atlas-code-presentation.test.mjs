import assert from 'node:assert/strict'
import { test } from 'node:test'
import { inlineSnippetLabels } from '../js/atlas-code-presentation.mjs'

test('a code card does not repeat the immediately preceding lesson labels', () => {
  const snippet = { title: 'Conversie RPM', description: 'SI: kg, m, rad/s.' }
  assert.deepEqual(inlineSnippetLabels(snippet, {
    heading: 'Conversie\u00a0RPM', paragraph: '\nSI: kg, m, rad/s.\n'
  }), { title: '', description: '' })
})

test('distinct explanations and standalone code-card labels stay visible', () => {
  const snippet = { title: 'Exemplu complet', description: 'Necesită encoder.' }
  assert.deepEqual(inlineSnippetLabels(snippet), snippet)
  assert.deepEqual(inlineSnippetLabels(snippet, {
    heading: 'Cum funcționează encoderul', paragraph: 'Semnul trebuie calibrat.'
  }), snippet)
  assert.deepEqual(inlineSnippetLabels(snippet, {
    heading: snippet.title, paragraph: 'Altă explicație'
  }), { title: '', description: snippet.description })
})

import assert from 'node:assert/strict'
import test from 'node:test'
import { loadGlobalDetail, loadGlobalIndex } from '../js/atlas-global.js'

function fixture() {
  const calls = []
  const tables = {
    atlas_nodes: [{ id: 999630, title: 'Tangenta unei curbe Bézier', content: '<h2>Română</h2>', content_format: 'html' }],
    atlas_roadmaps: [
      { id: 132, title: 'Parcurs FTC Rookie', description: 'Începe cu FIRST.' },
      { id: 133, title: 'Al doilea parcurs', description: 'Descriere originală.' }
    ],
    atlas_roadmap_steps: [
      { id: 1, roadmap_id: 132, node_id: 999630, position: 2, note: 'Privește tangenta.', is_optional: true },
      { id: 2, roadmap_id: 132, node_id: 999631, position: 1, note: null },
      { id: 3, roadmap_id: 133, node_id: 999630, position: 1, note: 'Altă notă.' }
    ],
    atlas_translations: [
      { entity_id: 999630, entity_type: 'node', language: 'en', field_name: 'title', value: 'The Tangent to a Bézier Curve' },
      { entity_id: 999630, entity_type: 'node', language: 'en', field_name: 'content', value: '<h2>English</h2>', content_format: 'html' },
      { entity_id: 999630, entity_type: 'node', language: 'en', field_name: 'overview', value: 'Overview' },
      { entity_id: 999631, entity_type: 'node', language: 'en', field_name: 'content', value: 'Other document' },
      { entity_id: 132, entity_type: 'roadmap', language: 'en', field_name: 'title', value: 'FTC Rookie' },
      { entity_id: 132, entity_type: 'roadmap', language: 'en', field_name: 'description', value: 'Start with FIRST.' },
      { entity_id: 132, entity_type: 'roadmap', language: 'en', field_name: 'step:999630:note', value: 'Look at the tangent.' },
      { entity_id: 132, entity_type: 'roadmap', language: 'en', field_name: 'step:999631:note', value: 'Old text for a removed note.' }
    ]
  }
  return {
    calls,
    tables,
    from(table) {
      const filters = []
      calls.push({ table, filters })
      const matching = () => (tables[table] || []).filter(row => filters.every(([key, values]) =>
        key === 'project_id' || values.includes(row[key])))
      return {
        select() { return this },
        eq(key, value) { filters.push([key, [value]]); return this },
        in(key, values) { filters.push([key, values]); return this },
        order() { return this },
        async single() { return { data: matching()[0] } },
        async range() { return { data: matching() } }
      }
    }
  }
}

test('English Global index loads translated titles and retains the canonical Romanian title', async () => {
  const ro = fixture()
  assert.equal((await loadGlobalIndex(ro, 'atlas')).nodes[0].title, 'Tangenta unei curbe Bézier')
  assert.ok(!ro.calls.some(call => call.table === 'atlas_translations'))
  const en = fixture()
  const result = await loadGlobalIndex(en, 'atlas', { english: true })
  assert.equal(result.nodes[0].title, 'The Tangent to a Bézier Curve')
  assert.equal(result.nodes[0].sourceTitle, 'Tangenta unei curbe Bézier')
  assert.match(result.roadmaps[0].title, /^FTC Rookie/)
  assert.deepEqual(en.calls.find(call => call.table === 'atlas_translations').filters.at(-1), ['field_name', ['title']])
})

test('English lesson content is scoped to the selected Public node and does not replace the source model', async () => {
  const client = fixture()
  const result = await loadGlobalDetail(client, 'atlas', { id: 999630 }, { english: true })
  assert.deepEqual(result.englishDocument, { content: '<h2>English</h2>', contentFormat: 'html' })
  assert.equal(result.content, '<h2>Română</h2>')
  assert.equal(result.englishOverview, 'Overview')
  assert.ok(client.calls.find(call => call.table === 'atlas_translations').filters.some(
    ([key, ids]) => key === 'entity_id' && ids[0] === 999630))
  const ro = fixture()
  assert.equal((await loadGlobalDetail(ro, 'atlas', { id: 999630 })).englishDocument, null)
  assert.ok(!ro.calls.some(call => call.table === 'atlas_translations'))
})

test('Global roadmap translations belong to each roadmap and keep the editor source and progress IDs', async () => {
  const client = fixture()
  const { roadmaps } = await loadGlobalIndex(client, 'atlas', { english: true })
  const [rookie, other] = roadmaps
  assert.equal(rookie.description, 'Start with FIRST.')
  assert.equal(rookie.sourceDescription, 'Începe cu FIRST.')
  assert.equal(rookie.sourceTitle, 'Parcurs FTC Rookie')
  assert.deepEqual(rookie.steps.map(step => [step.id, step.nodeId, step.note]), [
    [2, 999631, null], [1, 999630, 'Look at the tangent.']
  ])
  assert.equal(rookie.steps[1].sourceNote, 'Privește tangenta.')
  assert.equal(rookie.steps[1].isOptional, true)
  assert.equal(other.description, 'Descriere originală.')
  assert.equal(other.steps[0].note, 'Altă notă.')
  const ro = await loadGlobalIndex(client, 'atlas')
  assert.equal(ro.roadmaps[0].description, 'Începe cu FIRST.')
  assert.equal(ro.roadmaps[0].steps[1].note, 'Privește tangenta.')
})

test('English embedded captions are scoped to the current lesson and preserve the source attachments', async () => {
  const client = fixture()
  client.tables.atlas_node_code_snippets = [
    { id: 1, node_id: 999630, title: 'Exemplu', description: 'Explicație', code: 'int n = 1;' },
    { id: 2, node_id: 999631, title: 'Alt fragment' }
  ]
  client.tables.atlas_node_media = [
    { id: 1, node_id: 999630, title: 'Imagine', caption: 'Legendă', external_url: 'https://example.com/ref' }
  ]
  client.tables.atlas_translations.push(
    { entity_type: 'snippet', entity_id: 1, language: 'en', field_name: 'description', value: 'Explanation' },
    { entity_type: 'snippet', entity_id: 2, language: 'en', field_name: 'title', value: 'Another snippet' },
    { entity_type: 'media', entity_id: 1, language: 'en', field_name: 'title', value: 'Picture' }
  )
  const doc = await loadGlobalDetail(client, 'atlas', { id: 999630 }, { english: true })
  assert.equal(doc.codeSnippets[0].description, 'Explicație')
  assert.equal(doc.englishDocument.codeSnippets[0].description, 'Explanation')
  assert.equal(doc.englishDocument.codeSnippets[0].title, 'Exemplu')
  assert.equal(doc.englishDocument.codeSnippets[0].code, 'int n = 1;')
  assert.equal(doc.englishDocument.media[0].title, 'Picture')
  assert.equal(doc.englishDocument.media[0].externalUrl, 'https://example.com/ref')
  for (const type of ['snippet', 'media']) {
    const fetch = client.calls.find(call => call.table === 'atlas_translations' &&
      call.filters.some(([key, values]) => key === 'entity_type' && values[0] === type))
    assert.deepEqual(fetch.filters.find(([key]) => key === 'entity_id'), ['entity_id', [1]])
  }
})

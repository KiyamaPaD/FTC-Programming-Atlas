import assert from 'node:assert/strict'
import test from 'node:test'
import { loadGlobalDetail, loadGlobalIndex } from '../js/atlas-global.js'

function fixture() {
  const calls = []
  const tables = {
    atlas_nodes: [{ id: 999630, title: 'Tangenta unei curbe Bézier', content: '<h2>Română</h2>', content_format: 'html' }],
    atlas_roadmaps: [{ id: 132, title: 'Parcurs FTC Rookie' }],
    atlas_translations: [
      { entity_id: 999630, entity_type: 'node', language: 'en', field_name: 'title', value: 'The Tangent to a Bézier Curve' },
      { entity_id: 999630, entity_type: 'node', language: 'en', field_name: 'content', value: '<h2>English</h2>', content_format: 'html' },
      { entity_id: 999630, entity_type: 'node', language: 'en', field_name: 'overview', value: 'Overview' },
      { entity_id: 999631, entity_type: 'node', language: 'en', field_name: 'content', value: 'Other document' }
    ]
  }
  return {
    calls,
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

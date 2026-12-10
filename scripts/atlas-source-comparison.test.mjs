import { readFile } from 'node:fs/promises'
import test from 'node:test'
import assert from 'node:assert/strict'
import { loadSourceComparison } from '../js/atlas-global.js'

function fakeClient(overrides = {}) {
  const calls = []
  const rows = {
    atlas_team_nodes: { content: 'team override', content_format: 'html', source_snapshot: { content: 'baseline' } },
    atlas_nodes: { content: 'global current', content_format: 'html' },
    atlas_team_node_code_snippets: [{ code: 'team' }],
    atlas_node_code_snippets: [{ code: 'global' }]
  }
  return { calls, from(table) {
    const call = { table, filters: {} }
    calls.push(call)
    return {
      select(columns) { call.columns = columns; return this },
      eq(key, value) { call.filters[key] = value; return this },
      order() { return this },
      range() { return this },
      single() { return this },
      then(resolve) { return resolve(overrides[table] || { data: rows[table] }) }
    }
  } }
}

test('loads exactly one team baseline with fresh document and code data for comparison', async () => {
  const client = fakeClient()
  const data = await loadSourceComparison(client, 'project', 12, 34, 56)
  assert.deepEqual(client.calls.filter(({ columns }) => columns.includes('source_snapshot')), [
    { table: 'atlas_team_nodes', columns: 'content,content_format,source_snapshot', filters: { project_id: 'project', team_id: 12, id: 34 } }
  ])
  assert.equal(client.calls.find(({ table }) => table === 'atlas_team_node_code_snippets').filters.team_id, 12)
  assert.equal(data.baseline.content, 'baseline')
  assert.equal(data.teamDocument.content, 'team override')
  assert.deepEqual(data.publicDocument.codeSnippets, [{ code: 'global' }])
})

test('map bootstrap excludes the baseline and comparison refuses a failed fetch', async () => {
  const script = await readFile(new URL('../js/atlas-script.js', import.meta.url), 'utf8')
  const bootstrap = script.slice(script.indexOf('async function loadActiveTeamAtlasNodes'), script.indexOf('async function loadTeamNodeContent'))
  assert.doesNotMatch(bootstrap, /source_snapshot/)
  const client = fakeClient({ atlas_team_node_code_snippets: { error: new Error('unavailable') } })
  await assert.rejects(loadSourceComparison(client, 'project', 12, 34, 56), /unavailable/)
})

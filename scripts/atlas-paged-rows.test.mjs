import test from 'node:test'
import assert from 'node:assert/strict'
import { readAtlasRows } from '../js/atlas-paged-rows.mjs'
import { loadGlobalIndex } from '../js/atlas-global.js'

function clientFor(tables, { cap = 1000, failAt, onRequest } = {}) {
  const calls = []
  return {
    calls,
    from(table) {
      const call = { table, filters: [], order: [] }
      return {
        select(columns, options) {
          call.columns = columns
          call.count = options?.count
          return this
        },
        eq(key, value) { call.filters.push([key, value]); return this },
        order(key) { call.order.push(key); return this },
        async range(start, end) {
          Object.assign(call, { start, end })
          calls.push(call)
          onRequest?.(call)
          if (start === failAt) return { data: null, error: new Error('REST page failed') }
          const candidates = (tables[table] || []).filter(row =>
            call.filters.every(([key, value]) => row[key] === value))
          const ordered = candidates.sort((a, b) => {
            for (const key of call.order) if (a[key] !== b[key]) return a[key] - b[key]
            return 0
          })
          return { data: ordered.slice(start, Math.min(end + 1, start + cap)),
            count: call.count === 'exact' ? ordered.length : null, error: null }
        }
      }
    }
  }
}

const projectId = 'atlas-test'
const teamId = 42
const scoped = query => query.eq('project_id', projectId).eq('team_id', teamId).order('id')
const teamNodes = Array.from({ length: 1253 }, (_, i) => ({ project_id: projectId, team_id: teamId, id: i + 1 })).reverse()
const table = 'atlas_team_nodes'

test('paged REST reads honor the server cap, captured scope and inclusive offsets', async () => {
  const client = clientFor({ [table]: [...teamNodes, { project_id: projectId, team_id: 43, id: 1254 }] }, { cap: 500 })
  const { data, error } = await readAtlasRows(client, table, 'id', scoped)
  assert.equal(error, null)
  assert.deepEqual(data.map(row => row.id), Array.from({ length: 1253 }, (_, i) => i + 1))
  assert.deepEqual(client.calls.map(({ start, end, count }) => [start, end, count]), [
    [0, 999, 'exact'], [500, 1499, undefined], [1000, 1999, undefined]
  ])
  for (const call of client.calls) {
    assert.deepEqual(call.filters, [['project_id', projectId], ['team_id', teamId]])
    assert.deepEqual(call.order, ['id'])
  }
})

test('exactly one or two full pages do not trigger redundant requests', async () => {
  for (const size of [0, 1000, 2000]) {
    const rows = Array.from({ length: size }, (_, i) => ({ project_id: projectId, team_id: teamId, id: i + 1 }))
    const client = clientFor({ [table]: rows })
    assert.equal((await readAtlasRows(client, table, 'id', scoped)).data.length, size)
    assert.equal(client.calls.length, size === 2000 ? 2 : 1)
  }
})

test('second-page failures and a changed Team context discard accumulated rows', async () => {
  const failure = clientFor({ [table]: teamNodes }, { failAt: 1000 })
  const { data, error } = await readAtlasRows(failure, table, 'id', scoped)
  assert.equal(data, null)
  assert.match(error.message, /REST page failed/)

  let isCurrent = true
  const stale = clientFor({ [table]: teamNodes }, {
    cap: 400,
    onRequest({ start }) { if (start === 400) isCurrent = false }
  })
  assert.deepEqual(await readAtlasRows(stale, table, 'id', scoped, { isCurrent: () => isCurrent }), {
    data: null, error: null
  })
  assert.deepEqual(stale.calls.map(call => call.start), [0, 400])
})

test('Global nodes retain department assignments from later pages', async () => {
  const scopedRows = rows => rows.map(row => ({ ...row, project_id: projectId }))
  const client = clientFor({
    atlas_nodes: scopedRows([{ id: 1 }, { id: 2 }]),
    atlas_node_departments: scopedRows([
      { node_id: 2, department_id: 20 }, { node_id: 1, department_id: 10 }, { node_id: 1, department_id: 30 }
    ])
  }, { cap: 1 })
  const { nodes } = await loadGlobalIndex(client, projectId)
  assert.deepEqual(nodes.map(node => node.departmentIds), [[10, 30], [20]])
  const departments = client.calls.filter(call => call.table === 'atlas_node_departments')
  assert.deepEqual(departments.map(call => call.start), [0, 1, 2])
  assert.ok(departments.every(call => call.order.join(',') === 'node_id,department_id'))
})

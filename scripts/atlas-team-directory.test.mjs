import test from 'node:test'
import assert from 'node:assert/strict'
import { loadDirectoryAccess, loadDirectoryRecords, loadDirectoryCounts, loadDirectoryInvites } from '../js/atlas-team-directory.mjs'

const project = 'atlas-test'
const current = () => true
const rows = values => values.map(row => ({ ...row, project_id: project }))

function clientFor(tables, { cap = 500, failure, onCall } = {}) {
  const calls = []
  return {
    calls,
    from(table) {
      const query = { table, filters: [], orders: [] }
      let columns
      let count
      function fetch(start, size) {
        query.start = start
        query.size = size
        calls.push(query)
        onCall?.(query)
        if (failure?.(query)) return { data: null, error: new Error('query failed') }
        const filtered = (tables[table] || []).filter(row => query.filters.every(([op, key, value]) => {
          if (op === 'eq') return row[key] === value
          if (op === 'in') return value.includes(row[key])
          return row[key] > value
        }))
        filtered.sort((a, b) => {
          for (const [key, ascending] of query.orders) {
            if (a[key] !== b[key]) return (a[key] < b[key] ? -1 : 1) * (ascending ? 1 : -1)
          }
          return 0
        })
        return {
          data: filtered.slice(start, start + Math.min(size, cap))
            .map(row => Object.fromEntries(columns.split(',').map(key => [key.trim(), row[key.trim()]]))),
          count: count === 'exact' ? filtered.length : null,
          error: null
        }
      }
      return {
        select(value, options) { columns = value; count = options?.count; return this },
        eq(key, value) { query.filters.push(['eq', key, value]); return this },
        gt(key, value) { query.filters.push(['gt', key, value]); return this },
        in(key, value) { query.filters.push(['in', key, value]); return this },
        order(key, { ascending = true } = {}) { query.orders.push([key, ascending]); return this },
        async range(from, to) { return fetch(from, to - from + 1) },
        async limit(limit) { return fetch(0, limit) }
      }
    }
  }
}

test('a regular user reads only their own active memberships, pending invites and recent requests', async () => {
  const client = clientFor({
    atlas_team_memberships: rows([
      { id: 1, team_id: 1, user_id: 'u1', status: 'active' },
      { id: 2, team_id: 2, user_id: 'u2', status: 'active' },
      { id: 3, team_id: 3, user_id: 'u1', status: 'inactive' }
    ]),
    atlas_team_invites: rows([
      { id: 1, email: 'u1@example.test', status: 'pending', expires_at: '2029-01-01' },
      { id: 2, email: 'u1@example.test', status: 'pending', expires_at: '2020-01-01' },
      { id: 3, email: 'u2@example.test', status: 'pending', expires_at: '2029-01-01' }
    ]),
    atlas_team_requests: rows([
      { id: 1, requester_user_id: 'u1', status: 'approved' },
      { id: 2, requester_user_id: 'u2', status: 'pending' }
    ])
  })
  const result = await loadDirectoryAccess(client, project, {
    userId: 'u1', email: 'u1@example.test', canEdit: false, now: '2028-01-01', isCurrent: current
  })
  assert.deepEqual(result.memberships.data.map(row => row.team_id), [1])
  assert.deepEqual(result.invites.data.map(row => row.id), [1])
  assert.deepEqual(result.requests.data.map(row => row.id), [1])
  assert.equal(client.calls.filter(call => call.table === 'atlas_team_requests').length, 1)
  assert.ok(!client.calls.some(call => call.table === 'atlas_teams'))
})

test('the admin queue includes old pending requests and deduplicates the account list', async () => {
  const requests = Array.from({ length: 1100 }, (_, i) => ({
    id: i + 1, requester_user_id: i === 0 ? 'admin' : 'other', status: 'pending', created_at: i
  }))
  requests.push({ id: 2000, requester_user_id: 'admin', status: 'approved', created_at: 2000 })
  const client = clientFor({ atlas_team_requests: rows(requests) })
  const result = await loadDirectoryAccess(client, project, {
    userId: 'admin', email: '', canEdit: true, now: '2028-01-01', isCurrent: current
  })
  assert.equal(result.requests.data.length, 1101)
  assert.equal(result.requests.data.filter(row => row.status === 'pending').length, 1100)
  const queueCalls = client.calls.filter(call => call.filters.some(([, key, value]) => key === 'status' && value === 'pending')
    && call.table === 'atlas_team_requests')
  assert.deepEqual(queueCalls.map(call => call.start), [0, 500, 1000])
})

test('directory IDs are batched and member and department scopes stay on the authorized teams', async () => {
  const ids = Array.from({ length: 205 }, (_, i) => i + 1)
  const client = clientFor({
    atlas_teams: rows(ids.map(id => ({ id, is_active: true }))),
    atlas_team_memberships: rows([
      ...Array.from({ length: 1001 }, (_, i) => ({ id: i + 1, team_id: 1 })),
      { id: 1002, team_id: 205 }, { id: 1003, team_id: 206 }
    ]),
    atlas_team_member_departments: rows([{ membership_id: 1, department_id: 2, team_id: 1 }, { membership_id: 2, department_id: 3, team_id: 205 }]),
    atlas_team_departments: rows([{ team_id: 1, department_id: 2 }, { team_id: 205, department_id: 3 }])
  })
  const [teams, members, memberDepartments, departments] = await loadDirectoryRecords(client, project,
    [205, ...ids].reverse(), [1, 205], current)
  assert.deepEqual(teams.data.map(row => row.id), ids)
  assert.equal(members.data.length, 1002)
  assert.equal(members.data.at(-1).team_id, 205)
  assert.deepEqual(memberDepartments.data.map(row => row.team_id), [1, 205])
  assert.deepEqual(departments.data.map(row => row.team_id), [1, 205])
  assert.deepEqual(client.calls.filter(call => call.table === 'atlas_teams').map(call =>
    call.filters.find(([op]) => op === 'in')[2].length), [100, 100, 5])
})

test('team counters read later rows, distinguish zero from failure, and invitations stop when stale', async () => {
  const client = clientFor({
    atlas_team_nodes: rows(Array.from({ length: 1201 }, (_, i) => ({ id: i + 1, team_id: i < 1200 ? 1 : 2 }))),
    atlas_team_roadmaps: rows(Array.from({ length: 1001 }, (_, i) => ({ id: i + 1, team_id: 2 })))
  }, { failure: call => call.table === 'atlas_team_roadmaps' && call.start === 1000 })
  const [nodes, roadmaps] = await loadDirectoryCounts(client, project, [1, 2, 3], current)
  assert.deepEqual([...nodes.counts], [[1, 1200], [2, 1], [3, 0]])
  assert.equal(roadmaps.counts, null)
  assert.match(roadmaps.error.message, /query failed/)

  let active = true
  const inviteClient = clientFor({
    atlas_team_invites: rows(Array.from({ length: 1100 }, (_, i) => ({ id: i + 1, team_id: 9, created_at: i })))
  }, { onCall: ({ start }) => { if (start === 500) active = false } })
  assert.deepEqual(await loadDirectoryInvites(inviteClient, project, 9, () => active), { data: null, error: null })
  assert.deepEqual(inviteClient.calls.map(call => call.start), [0, 500])
  assert.ok(inviteClient.calls.every(call => call.filters.some(([, key, id]) => key === 'team_id' && id === 9)))
})

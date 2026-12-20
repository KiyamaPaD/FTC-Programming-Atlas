import { readAtlasRows } from './atlas-paged-rows.mjs?v=153'

const inviteColumns = 'id, team_id, email, display_name, role, department_ids, token, status, expires_at, created_at'
const requestColumns = 'id, requester_user_id, requester_email, requester_display_name, team_name, team_number, description, status, admin_note, reviewed_by, reviewed_at, created_team_id, created_at, updated_at'
const emptyResult = { data: [], error: null }

function projectRows(client, projectId, table, columns, order, isCurrent) {
  return readAtlasRows(client, table, columns, query => order(query.eq('project_id', projectId)), { isCurrent })
}

async function projectRowsForIds(client, projectId, table, columns, key, ids, order, isCurrent) {
  const values = [...new Set(ids)].sort((a, b) => a - b)
  const rows = []
  // Bound the size of each PostgREST IN filter independently of the response page size.
  for (let offset = 0; offset < values.length && isCurrent(); offset += 100) {
    const batch = values.slice(offset, offset + 100)
    const { data, error } = await projectRows(client, projectId, table, columns, query =>
      order(query.in(key, batch).order(key)), isCurrent)
    if (error || data === null) return { data: null, error }
    rows.push(...data)
  }
  return { data: isCurrent() ? rows : null, error: null }
}

export async function loadDirectoryAccess(client, projectId, { userId, email, canEdit, now, isCurrent }) {
  const read = (table, columns, scope) => projectRows(client, projectId, table, columns, scope, isCurrent)
  const [memberships, invites, adminTeams, ownRequests, pendingRequests] = await Promise.all([
    read('atlas_team_memberships', 'team_id', query =>
      query.eq('user_id', userId).eq('status', 'active').order('team_id')),
    email
      ? read('atlas_team_invites', inviteColumns, query =>
          query.eq('email', email).eq('status', 'pending').gt('expires_at', now)
            .order('created_at', { ascending: false }).order('id'))
      : emptyResult,
    canEdit
      ? read('atlas_teams', 'id', query => query.eq('is_active', true).order('name').order('id'))
      : emptyResult,
    client.from('atlas_team_requests').select(requestColumns)
      .eq('project_id', projectId).eq('requester_user_id', userId)
      .order('created_at', { ascending: false }).order('id', { ascending: false }).limit(20),
    canEdit
      ? read('atlas_team_requests', requestColumns, query =>
          query.eq('status', 'pending').order('created_at').order('id'))
      : emptyResult
  ])

  return {
    memberships, invites, adminTeams,
    requests: {
      data: [...new Map([...(ownRequests.data || []), ...(pendingRequests.data || [])]
        .map(row => [row.id, row])).values()],
      error: ownRequests.error || pendingRequests.error,
      pendingError: pendingRequests.error
    }
  }
}

export function loadDirectoryRecords(client, projectId, teamIds, membershipTeamIds, isCurrent) {
  const read = (table, columns, key, ids, order) =>
    projectRowsForIds(client, projectId, table, columns, key, ids, order, isCurrent)
  return Promise.all([
    read('atlas_teams', 'id, name, team_number, slug, description, documentation_language, is_active, created_at, updated_at',
      'id', teamIds, query => query.eq('is_active', true)),
    read('atlas_team_memberships', 'id, team_id, user_id, display_name, role, status, onboarding_completed_at, joined_at, created_at',
      'team_id', membershipTeamIds, query => query.order('id')),
    read('atlas_team_member_departments', 'membership_id, department_id, team_id',
      'team_id', membershipTeamIds, query => query.order('membership_id').order('department_id')),
    read('atlas_team_departments', 'team_id, department_id',
      'team_id', membershipTeamIds, query => query.order('department_id'))
  ])
}

export function loadDirectoryInvites(client, projectId, teamId, isCurrent) {
  return projectRows(client, projectId, 'atlas_team_invites', inviteColumns, query =>
    query.eq('team_id', teamId).order('created_at', { ascending: false }).order('id'), isCurrent)
}

export async function loadDirectoryCounts(client, projectId, teams, isCurrent) {
  const ids = [...new Set(teams)]
  const count = async table => {
    const { data, error } = await projectRowsForIds(client, projectId, table, 'team_id', 'team_id',
      ids, query => query.order('id'), isCurrent)
    if (data === null || error) return { counts: null, error }
    const counts = new Map(ids.map(id => [id, 0]))
    for (const row of data) {
      const id = Number(row.team_id)
      if (counts.has(id)) counts.set(id, counts.get(id) + 1)
    }
    return { counts, error: null }
  }
  return Promise.all([count('atlas_team_nodes'), count('atlas_team_roadmaps')])
}

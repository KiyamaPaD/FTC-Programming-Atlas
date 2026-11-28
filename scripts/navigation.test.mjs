import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { test } from 'node:test'
import { runInNewContext } from 'node:vm'
import { matchesReaderEntry } from '../js/atlas-resume.js'

const source = readFileSync(new URL('../js/atlas-script.js', import.meta.url), 'utf8')
function sliceFunctions(first, after) {
  const start = source.indexOf(`function ${first}(`)
  const end = source.indexOf(`function ${after}(`, start)
  assert.ok(start >= 0 && end > start, `Missing navigation code: ${first}`)
  return source.slice(start, end)
}

function navigationFixture(role = 'team_leader') {
  const preferences = new Map([['department', 'universal']])
  const context = {
    activeDepartmentScope: null, activeDepartmentId: null, activeTeamId: 1, activePublicSection: 'global',
    CACHE_KEYS: { department: 'department' },
    localStorage: { getItem: key => preferences.get(key), setItem: (key, value) => preferences.set(key, value) },
    departments: [
      { id: 1, slug: 'universal' }, { id: 2, slug: 'programming' }, { id: 3, slug: 'cad-mechanical' },
      { id: 4, slug: 'fundraising' }, { id: 5, slug: 'public-relations' }
    ],
    publicNodes: [{ departmentIds: [1] }, { departmentIds: [2] }],
    roadmaps: [],
    currentTeamDepartmentIds: () => [1, 2, 3, 4, 5],
    effectiveCurrentTeamRole: () => role,
    effectiveAssignedDepartmentIds: () => [2, 3],
    nodeDepartmentIds: node => node.departmentIds,
    getDepartmentById: id => context.departments.find(item => item.id === id),
    detailOpen: false,
    clearFiltersForDeepLink() {},
    renderMapNavigationState() {},
    departmentTabs: { querySelector: () => null },
    requestAnimationFrame() {},
    restoreOrFitMap() {}
  }
  runInNewContext([
    sliceFunctions('readableTeamDepartmentIds', 'teamAtlasRoleCanEdit'),
    sliceFunctions('currentViewDepartments', 'renderDepartmentNavigation')
  ].join('\n'), context)
  return context
}

test('the team opens on Programming despite a legacy Universal choice and lists all enabled departments', () => {
  const nav = navigationFixture()
  nav.activePublicSection = 'team'
  nav.normalizeDepartmentState()
  assert.equal(nav.activeDepartmentId, 2)
  assert.equal(nav.currentViewDepartments().map(item => item.id).join(), '1,2,3,4,5')
})

test('Global and each team remember separate departments, shared between Explore and Roadmaps', () => {
  const nav = navigationFixture()
  nav.normalizeDepartmentState()
  nav.selectDepartment(1)
  nav.activePublicSection = 'team'
  nav.normalizeDepartmentState()
  assert.equal(nav.activeDepartmentId, 2)
  nav.selectDepartment(3)
  nav.activePublicSection = 'team-roadmaps'
  nav.normalizeDepartmentState()
  assert.equal(nav.activeDepartmentId, 3)
  nav.activePublicSection = 'global-roadmaps'
  nav.normalizeDepartmentState()
  assert.equal(nav.activeDepartmentId, 1)
  nav.activePublicSection = 'team'
  nav.activeTeamId = 2
  nav.normalizeDepartmentState()
  assert.equal(nav.activeDepartmentId, 2)
  nav.activeTeamId = 1
  nav.normalizeDepartmentState()
  assert.equal(nav.activeDepartmentId, 3)
})

test('members see only assigned team departments and cannot select another', () => {
  const nav = navigationFixture('team_member')
  nav.activePublicSection = 'team'
  nav.normalizeDepartmentState()
  assert.equal(nav.currentViewDepartments().map(item => item.id).join(), '2,3')
  nav.selectDepartment(1)
  assert.equal(nav.activeDepartmentId, 2)
})

test('a direct node route selects its department before rendering, without changing the saved choice', () => {
  const nav = navigationFixture()
  nav.normalizeDepartmentState()
  nav.selectDepartment(1)
  nav.activePublicSection = 'team'
  nav.activateDepartmentForNode({ departmentIds: [3] })
  nav.normalizeDepartmentState()
  assert.equal(nav.activeDepartmentId, 3)
  assert.equal(nav.localStorage.getItem('department:team-1'), undefined)
  assert.equal(nav.localStorage.getItem('department:global'), 'universal')
})

test('lists all direct neighbors once and keeps related lessons separate', () => {
  const current = { id: 1, links: [{ targetId: 2, label: 'continue' }, { targetId: 99, label: 'missing' }], departmentIds: [1] }
  const next = { id: 2, title: 'Next lesson', links: [{ targetId: 1, label: 'review' }], departmentIds: [1] }
  const incoming = Array.from({ length: 7 }, (_, index) => ({
    id: index + 3, title: `Incoming ${index}`, links: [{ targetId: 1 }], departmentIds: [1]
  }))
  const similar = { id: 10, title: 'Similar lesson', departmentIds: [1] }
  const context = { nodeDepartmentIds: node => node.departmentIds }
  runInNewContext(sliceFunctions('documentConnections', 'renderDocumentConnections'), context)
  const { direct, related } = context.documentConnections(current, [current, next, ...incoming, similar])
  assert.equal(direct.map(({ target }) => target.id).join(), '2,3,4,5,6,7,8,9')
  assert.equal([...direct[0].outgoing].join(), 'continue')
  assert.equal([...direct[0].incoming].join(), 'review')
  assert.equal(related.map(({ target }) => target.id).join(), '10')
})

test('Team connections only include nodes in readable departments of the active team', () => {
  const node = (id, teamId, ...departmentIds) => ({ id, teamId, departmentIds })
  const context = {
    activeTeamId: 1,
    readableTeamDepartmentIds: () => [2, 6],
    privateDepartmentIds: new Set([6]),
    teamNodes: [node(1, 1, 2), node(2, 1, 4), node(3, 1, 2, 6), node(4, 2, 2)],
    nodeDepartmentIds: node => node.departmentIds
  }
  runInNewContext(sliceFunctions('readableTeamAtlasNodes', 'finderContext'), context)
  assert.equal(context.readableTeamAtlasNodes().map(({ id }) => id).join(), '1')
})

test('reader history keeps connection metadata on back but clears it on a new lesson', () => {
  const window = { history: { state: { atlasRoute: 'node', nodeId: 2, connectionFrom: 1, connectionScrollTop: 135, readerScrollTop: 270 } } }
  const context = {
    window, currentUser: null, activeDepartmentId: 4, matchesReaderEntry, rememberRecentNode() {}, updateDocumentSeo() {},
    nodeRoutePath: node => '/node/' + node.id,
    pushRouteState: (_, state) => { window.history.state = state },
    replaceRouteState: (_, state) => { window.history.state = state }
  }
  runInNewContext(sliceFunctions('setNodeRoute', 'setHomeRoute'), context)
  context.setNodeRoute({ id: 2 }, { push: false })
  assert.equal(window.history.state.connectionFrom, 1)
  assert.equal(window.history.state.connectionScrollTop, 135)
  assert.equal(window.history.state.readerScrollTop, 270)
  assert.equal(window.history.state.readerDepartment, 4)
  context.setNodeRoute({ id: 3 }, { connectionFrom: 2 })
  assert.equal(window.history.state.connectionFrom, 2)
  assert.equal(window.history.state.connectionScrollTop, undefined)
  assert.equal(window.history.state.readerScrollTop, undefined)
})

test('a Global deep link survives the session resolving before the public index loads', async () => {
  const node = { id: 41, title: 'Global lesson' }
  let homeReplacements = 0
  const context = {
    clearTimeout() {}, readerSaveTimer: null, pendingReaderScroll: null, lessonFindMatch: null,
    restorePendingTeamRouteIfNeeded() {}, teamNodeRouteFromLocation: () => null,
    routeNodeIdFromLocation: () => 41, publicIndexReady: false, activePublicSection: 'team',
    syncActiveNodeCollection() {}, findNode: () => context.publicIndexReady ? node : null,
    setHomeRoute: () => { homeReplacements++ }, restoreReaderDepartment() {}, clearFiltersForDeepLink() {},
    selectedId: null, detailOpen: false, setNodeRoute() {}, queueReaderScroll() {}, queueTeamNodeDetailHydration() {}
  }
  const start = source.indexOf('async function applyRouteFromLocation(')
  const end = source.indexOf('function openNodeDetail(', start)
  runInNewContext(source.slice(start, end), context)
  assert.equal(await context.applyRouteFromLocation(), null)
  assert.equal(homeReplacements, 0)
  context.publicIndexReady = true
  assert.equal(await context.applyRouteFromLocation(), node)
  assert.equal(context.activePublicSection, 'global')
  assert.equal(context.detailOpen, true)
  assert.equal(context.selectedId, 41)
})

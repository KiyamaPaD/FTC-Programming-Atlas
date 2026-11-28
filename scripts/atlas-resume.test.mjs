import assert from 'node:assert/strict'
import { test } from 'node:test'
import {
  cameraStorageKey, captureAtlasCamera, restoreAtlasCamera,
  matchesReaderEntry, readerScrollPosition
} from '../js/atlas-resume.js'

test('restoring a map uses the same world center and zoom on a laptop and phone', () => {
  const originalView = { x: -571.25, y: -131, scale: 1.4 }
  const camera = captureAtlasCamera(originalView, 1440, 900)
  const mobileView = restoreAtlasCamera(camera, 390, 844)
  const roundTrip = restoreAtlasCamera(captureAtlasCamera(mobileView, 390, 844), 1440, 900)

  assert.equal(mobileView.scale, originalView.scale)
  assert.ok(Math.abs(roundTrip.x - originalView.x) < 1e-8)
  assert.ok(Math.abs(roundTrip.y - originalView.y) < 1e-8)
  assert.equal(restoreAtlasCamera({ x: 1, y: 2, scale: 0 }, 390, 844), null)
  assert.equal(restoreAtlasCamera({ x: 'invalid', y: 2, scale: 1 }, 390, 844), null)
})

test('camera storage separates the active department, team and account', () => {
  const keys = [
    cameraStorageKey('ftc-main', null, null, 2),
    cameraStorageKey('ftc-main', 'account-a', null, 2),
    cameraStorageKey('ftc-main', 'account-a', 1, 2),
    cameraStorageKey('ftc-main', 'account-a', 2, 2),
    cameraStorageKey('ftc-main', 'account-a', 2, 3),
    cameraStorageKey('ftc-main', 'account-b', 2, 3)
  ]
  assert.equal(new Set(keys).size, keys.length)
})

test('reader checkpoints are scoped to the history entry and preserve a deliberate scroll to top', () => {
  const state = {
    atlasRoute: 'team-node', nodeId: 15, teamId: 3, readerOwner: 'reader-a',
    readerScrollTop: 0, connectionScrollTop: 327
  }
  const node = { id: '15', teamId: 3, isTeamNode: true }

  assert.equal(matchesReaderEntry(state, node, 'reader-a'), true)
  assert.equal(matchesReaderEntry(state, node, 'reader-b'), false)
  assert.equal(matchesReaderEntry(state, { ...node, teamId: 4 }, 'reader-a'), false)
  assert.equal(matchesReaderEntry(state, { id: '15' }, 'reader-a'), false)
  assert.equal(matchesReaderEntry(null, node, 'reader-a'), false)
  assert.equal(readerScrollPosition(state), 0)
  assert.equal(readerScrollPosition({ connectionScrollTop: 327 }), 327)
  assert.equal(readerScrollPosition({ readerScrollTop: -2 }), 0)
})

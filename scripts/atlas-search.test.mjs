import assert from 'node:assert/strict'
import { test } from 'node:test'
import { atlasSearchGroups, matchesAtlasTerms, normalizeAtlasSearch, rankAtlasResults } from '../js/atlas-search.js'

test('matches Romanian with and without diacritics and preserves meaningful negation', () => {
  assert.equal(normalizeAtlasSearch('LOCALIZĂRI ȘI MOTOARE'), 'localizari si motoare')
  for (const query of ['motor fără encoder', 'motor fara encoder', 'motor without encoder']) {
    const groups = atlasSearchGroups(query)
    assert.ok(matchesAtlasTerms('DcMotor RUN_WITHOUT_ENCODER', groups))
    assert.ok(!matchesAtlasTerms('Motor: RUN_USING_ENCODER', groups))
  }
})

test('recognizes library names, acronyms and code identifiers without substring matches', () => {
  for (const [query, text] of [['road runner', 'RoadRunner'], ['PedroPathing', 'Pedro Pathing'],
    ['AprilTag','April Tag'], ['pid','PIDF coefficients'], ['setPower', 'motor.setPower(0.2)']]) {
    assert.ok(matchesAtlasTerms(text, atlasSearchGroups(query)), query)
  }
  assert.ok(!matchesAtlasTerms('stupid', atlasSearchGroups('pid')))
  assert.deepEqual(atlasSearchGroups('% -- a de'), [])
  assert.equal(atlasSearchGroups('x z q r y b f g h').length, 8)
})

test('ranks exact titles above related hits and preserves source indicators', () => {
  const candidates = ['Motor control', 'PIDF coefficients', 'PID'].map((title, id) => ({node: {id, title}}))
  const hits = [{found_node_id: 0, score: 8, sources: ['code'], preview: 'setPIDFCoefficients'},
    {found_node_id: 99, score: 500, sources: ['code']}]
  const results = rankAtlasResults(candidates, hits, 'PID', atlasSearchGroups('PID'), () => '')
  assert.deepEqual(results.map(r => r.node.title), ['PID', 'PIDF coefficients', 'Motor control'])
  assert.deepEqual(results[2].sources, ['code'])
  assert.equal(results[2].preview, 'setPIDFCoefficients')
})

test('finds partially typed titles while rejecting words with unrelated prefixes', () => {
  const node = {id: 31, title: 'Conducere mecanum'}
  assert.deepEqual(rankAtlasResults([{node}], [], 'meca', atlasSearchGroups('meca'), () => [])[0].sources, ['title'])
  assert.ok(!matchesAtlasTerms('Mecanum', atlasSearchGroups('anum'), {prefix: true}))
})

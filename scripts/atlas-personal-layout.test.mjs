import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { test } from 'node:test'
import { runInNewContext } from 'node:vm'
import { createPersonalLayoutStore, personalLayoutKey } from '../js/atlas-personal-layout.js'

const global = personalLayoutKey('ftc-main', null, null)
const team = personalLayoutKey('ftc-main', 'alice', 1)

function fakeStorage() {
  const values = new Map()
  return { getItem: (key) => values.get(key) ?? null, setItem: (key, value) => values.set(key, value) }
}

test('positions survive a reload and are isolated by account and Atlas', () => {
  const storage = fakeStorage()
  const writer = createPersonalLayoutStore(storage)
  writer.select(team)
  writer.setEnabled(true)
  const node = { id: 17, x: 20, y: 20, title: 'Example' }
  writer.setPosition(node.id, { x: 325, y: 260 }, node)
  assert.deepEqual(node, { id: 17, x: 20, y: 20, title: 'Example' })

  const reader = createPersonalLayoutStore(storage)
  for (const key of [global, personalLayoutKey('ftc-main', 'bob', 1),
    personalLayoutKey('ftc-main', 'alice', 2), personalLayoutKey('ftc-main', 'alice', null)]) {
    reader.select(key)
    assert.equal(reader.enabled, false)
    assert.equal(reader.position(17), null)
  }

  reader.select(team)
  assert.equal(reader.enabled, true)
  assert.deepEqual(reader.position(17), { x: 325, y: 260 })
  reader.setEnabled(false)
  assert.deepEqual(reader.position(17), { x: 325, y: 260 })
  reader.setEnabled(true)
  reader.reset()
  assert.equal(reader.hasPositions, false)
  assert.equal(reader.enabled, true)
})

test('merges positions written in different tabs and keeps previous state after failed saves', () => {
  const storage = fakeStorage()
  const first = createPersonalLayoutStore(storage)
  const second = createPersonalLayoutStore(storage)
  first.select(global)
  second.select(global)
  first.setEnabled(true)
  first.setPosition(1, { x: 200, y: 200 }, { x: 20, y: 20 })
  second.setPosition(2, { x: 400, y: 400 }, { x: 20, y: 20 })
  first.reload()
  assert.deepEqual(first.position(1), { x: 200, y: 200 })
  assert.deepEqual(first.position(2), { x: 400, y: 400 })

  storage.setItem = () => { throw Error('quota') }
  assert.equal(first.setPosition(1, { x: 600, y: 600 }, { x: 20, y: 20 }), false)
  assert.deepEqual(first.position(1), { x: 200, y: 200 })
})

test('ignores malformed positions and removes an override when it matches the official coordinates', () => {
  const storage = fakeStorage()
  storage.setItem(global, '{"enabled":true,"positions":{"7":{"x":-8,"y":9},"8":{"x":33,"y":44},"bad":{"x":10,"y":10}}}')
  const store = createPersonalLayoutStore(storage)
  store.select(global)
  assert.equal(store.position(7), null)
  assert.equal(store.position('bad'), null)
  assert.deepEqual(store.position(8), { x: 33, y: 44 })
  assert.equal(store.setPosition(8, { x: 500, y: Infinity }, { x: 22, y: 22 }), false)
  store.setPosition(8, { x: 22, y: 22 }, { x: 22, y: 22 })
  assert.equal(store.hasPositions, false)
})

test('a moved endpoint gets a local route while official and unaffected edges keep their control points', () => {
  const source = readFileSync(new URL('../js/atlas-script.js', import.meta.url), 'utf8')
  const a = { id: 1, x: 0, y: 0 }
  const b = { id: 2, x: 100, y: 100 }
  const link = { controlPoints: [{ x: 80, y: 55 }] }
  let personal = false
  const context = {
    mapNodePosition: (node) => personal && node === b ? { x: 210, y: 150 } : node,
    normalizeEdgeControlPoints: (points) => points,
    nodeSize: () => ({ width: 10, height: 10 }),
    clamp: (value, min, max) => Math.min(Math.max(value, min), max)
  }
  const start = source.indexOf('function automaticEdgeControl(')
  const end = source.indexOf('function edgeWorldPoint(', start)
  runInNewContext(source.slice(start, end), context)
  const official = context.getEdgeGeometry(a, b, link)
  assert.equal(official.custom, true)
  personal = true
  const relocated = context.getEdgeGeometry(a, b, link)
  assert.equal(relocated.custom, false)
  assert.equal(relocated.bx, 215)
  assert.equal(relocated.by, 155)
  personal = false
  assert.equal(context.getEdgeGeometry(a, b, link).pathD, official.pathD)
})

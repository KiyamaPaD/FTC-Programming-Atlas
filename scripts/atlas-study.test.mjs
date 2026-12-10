import test from 'node:test'
import assert from 'node:assert/strict'
import { renderToString } from '../js/vendor/katex-0.19.1/katex.mjs'
import { formulas } from '../js/atlas-formulas.mjs'
import { experiments } from '../js/atlas-experiments.mjs'
import { lessonCatalog } from '../js/atlas-study-lessons.mjs'

const defaults = experiment => Object.fromEntries(experiment.controls.map(control => [control.key, control.initial]))
const byId = id => experiments.find(experiment => experiment.id === id)
const run = (id, overrides = {}) => {
  const experiment = byId(id)
  return experiment.simulate({ ...defaults(experiment), ...overrides })
}

function validPlot(plot) {
  assert.ok(plot.x && plot.y)
  for (const { points } of plot.traces) {
    assert.ok(points.length)
    for (const point of points) assert.ok(point.length === 2 && point.every(Number.isFinite))
  }
}

test('study catalog formulas render in strict KaTeX and resolve their related entries', () => {
  assert.equal(new Set(formulas.map(({ id }) => id)).size, formulas.length)
  assert.equal(new Set(experiments.map(({ id }) => id)).size, experiments.length)
  for (const entry of [...formulas, ...experiments]) {
    const tex = entry.tex || entry.model
    if (entry.model) assert.doesNotMatch(entry.model.trimStart(), /^\+/, entry.id)
    if (tex) assert.doesNotThrow(() => renderToString(tex, { strict: 'error', throwOnError: true }), entry.id)
    for (const node of entry.nodes) assert.ok(lessonCatalog[node], `${entry.id} lesson ${node}`)
    if (entry.lab) assert.ok(byId(entry.lab), entry.id)
  }
})

test('lab charts remain valid across combined slider settings', t => {
  const models = experiments.filter(entry => entry.simulate)
  let checked = 0
  let seed = 0x92d68ca2
  const random = () => {
    seed = (Math.imul(1664525, seed) + 1013904223) >>> 0
    return seed / 2 ** 32
  }

  for (const { id, controls, simulate } of models) {
    const configurations = controls.reduce((partial, control) => partial.flatMap(values =>
      [...new Set([control.min, control.initial, control.max])].map(value => [...values, value])), [[]])
    for (let trial = 0; trial < 80; trial++) {
      configurations.push(controls.map(({ min, max, step }) => {
        const steps = Math.round((max - min) / step)
        return Number((min + step * Math.floor(random() * (steps + 1))).toPrecision(12))
      }))
    }

    const seen = new Set()
    for (const configuration of configurations) {
      const key = JSON.stringify(configuration)
      if (seen.has(key)) continue
      seen.add(key)
      const settings = Object.fromEntries(controls.map((control, i) => [control.key, configuration[i]]))
      const context = id + ' ' + JSON.stringify(settings)
      assert.doesNotThrow(() => {
        const plot = simulate(settings)
        const charts = [plot, ...(plot.secondary ? [plot.secondary] : []), ...(plot.extraCharts || [])]
        for (const chart of charts) {
          validPlot(chart)
          assert.ok(chart.traces.length)
          if (chart.summary) assert.ok(Number.isFinite(chart.value))
          if (chart.xDomain) {
            const [min, max] = chart.xDomain
            assert.ok(Number.isFinite(min) && Number.isFinite(max) && min < max)
            for (const { points } of chart.traces) {
              assert.ok(points.every(([x]) => x >= min - 1e-9 && x <= max + 1e-9))
            }
          }
          for (const point of Object.values(chart.labels || {})) {
            assert.equal(point.length, 2)
            assert.ok(point.every(Number.isFinite))
          }
          for (const [label, value] of chart.measurements || []) {
            assert.ok(label)
            assert.ok(Number.isFinite(value) || (typeof value === 'string' && value.length > 0))
          }
        }
      }, context)
      checked++
    }
  }

  t.diagnostic(`${checked} configurații distincte în ${models.length} laboratoare`)
})

test('PWM, RL and LQR display the values predicted by their declared models', () => {
  const pwm = run('pwm', { duty: 25, voltage: 12 })
  assert.equal(pwm.traces[1].points[0][1], 3)
  assert.ok(pwm.traces[0].points.some(([, y]) => y === 12))
  const rl = run('rl', { r: 2, l: 0.2, v: 12 })
  assert.ok(Math.abs(rl.traces[0].points[15][1] - 6 * (1 - 1 / Math.E)) < 1e-12)
  const lqr = run('lqr', { q: 4, r: 1 })
  assert.equal(lqr.secondary.traces[0].points[0][1], -2)
  assert.ok(Math.abs(lqr.traces[0].points[40][1] - Math.exp(-2)) < 1e-12)
})

test('Kalman variance grows during gaps and drops upon correction', () => {
  const plot = run('kalman', { missing: 10, q: 0.5 })
  const variance = plot.secondary.traces[0].points
  assert.ok(Math.abs(variance[39][1] - variance[29][1] - 5) < 1e-10)
  assert.ok(variance[40][1] < variance[39][1])
  assert.equal(plot.traces[1].points.length, 90)
})

test('hysteresis keeps a previous ON state between thresholds', () => {
  const plot = run('hysteresis', { amplitude: 0 })
  const direct = plot.secondary.traces[0].points
  const remembered = plot.secondary.traces[1].points
  assert.ok(direct.some(([, value], i) => value === 0 && remembered[i][1] === 1))
})

test('MPC and PID respect their modeled constraints', () => {
  const mpc = run('mpc', { horizon: 6, limit: 0.4 })
  assert.ok(mpc.traces[1].points.every(([, state]) => state >= -1e-10 && state <= 1.1 + 1e-10))
  assert.ok(mpc.secondary.traces[0].points.every(([, u]) => Math.abs(u) <= 0.4))
  const pid = run('pid', { limit: 0.8 })
  assert.ok(pid.secondary.traces.every(({ points }) => points.every(([, u]) => Math.abs(u) <= 0.8)))
  assert.notDeepEqual(pid.traces[1].points, pid.traces[4].points)
})

test('delayed camera frames correct at capture time, preserving arrival gaps', () => {
  const undelayed = run('kalman-camera', { dropout: 0, delay: 0 })
  const delayed = run('kalman-camera', { dropout: 0, delay: 80 })
  const without = delayed.traces[1].points
  assert.ok(Math.abs(without[0][0] - 0.08) < 1e-12)
  assert.equal(undelayed.traces[1].points[5][1], without[5][1])
  const withGap = run('kalman-camera', { dropout: 1, delay: 80 })
  assert.ok(withGap.traces[1].points.length < without.length)
  const variance = withGap.secondary.traces[0].points
  assert.ok(variance[105][1] > variance[75][1])
})

test('flywheel recovery uses the same dip, holds boost and preserves the actuator ceiling', () => {
  const plot = run('flywheel-recovery')
  const baseline = plot.traces[1].points
  const boosted = plot.traces[2].points
  const duty = plot.secondary.traces.map(trace => new Map(trace.points))
  assert.deepEqual(baseline.filter(([t]) => t === 1), [[1, 1500], [1, 1430]])
  assert.deepEqual(boosted.filter(([t]) => t === 1), [[1, 1500], [1, 1430]])
  assert.equal(duty[0].get(1), 0.89)
  assert.equal(duty[1].get(1), 1)
  assert.ok(boosted.find(([t]) => t === 1.02)[1] > baseline.find(([t]) => t === 1.02)[1])

  const release = boosted.findIndex(([t, speed]) => t > 1 && speed >= 1475)
  assert.ok(release > 0)
  assert.equal(duty[1].get(boosted[release - 1][0]), 1)
  assert.ok(duty[1].get(boosted[release][0]) < 1)
  assert.ok(duty.every(trace => [...trace.values()].every(value => value >= 0 && value <= 1)))

  const belowThreshold = run('flywheel-recovery', { drop: 60 })
  assert.deepEqual(belowThreshold.traces[1].points, belowThreshold.traces[2].points)
  const saturated = run('flywheel-recovery', { kp: 0.004 })
  assert.ok(saturated.secondary.traces.every(trace => new Map(trace.points).get(1) === 1))
})

test('PI pole placement separates the step numerator from the closed-loop poles', () => {
  const plot = run('pi-pole-placement')
  const [, pi, withFeedforward] = plot.traces
  const tolerance = 1e-12
  for (const [i, [t, velocity]] of pi.points.entries()) {
    assert.ok(Math.abs(velocity - (1 - Math.exp(-4 * t))) < tolerance)
    assert.ok(Math.abs(withFeedforward.points[i][1] - (1 + Math.exp(-2 * t) - 2 * Math.exp(-4 * t))) < tolerance)
  }
  assert.ok(Math.abs(plot.value - 12.5) < 0.01)
  assert.deepEqual(plot.secondary.traces.map(curve => curve.points[0][1]), [1, 1.5])

  const zeroWeight = run('pi-pole-placement', { weight: 0 })
  assert.deepEqual(zeroWeight.traces[1].points, zeroWeight.traces[2].points)
  assert.deepEqual(zeroWeight.secondary.traces[0].points, zeroWeight.secondary.traces[1].points)
})

test('sampled PI uses the held motor input and crosses the unit circle at 750 ms', () => {
  const nominal = run('pi-sampled', { periodMs: 20 })
  assert.deepEqual(nominal.traces[0].points, nominal.traces[1].points)
  assert.ok(Math.abs(nominal.secondary.value - 0.9591412831269512) < 1e-12)

  const boundary = run('pi-sampled', { periodMs: 750 })
  assert.ok(Math.abs(boundary.secondary.value - 1) < 1e-12)

  const slow = run('pi-sampled', { periodMs: 800 })
  const [, firstUpdate, secondUpdate] = slow.traces[1].points
  const a = Math.exp(-1.6)
  const b = 2 * (1 - a)
  assert.ok(Math.abs(firstUpdate[1] - (b - a)) < 1e-12)
  assert.ok(Math.abs(secondUpdate[1] - (-((b - a) ** 2) + b * 2 * 0.8)) < 1e-12)
  assert.ok(Math.abs(slow.secondary.value - 1.0768568597548465) < 1e-12)
})

test('motor identification fits the calibration run and measures independent validation errors', () => {
  const matched = run('motor-identification', { sampleMs: 200, validationTau: 0.4 })
  assert.ok(Math.abs(matched.value - 0.4) < 1e-12)
  assert.ok(matched.secondary.value < 1e-12)

  const slower = run('motor-identification', { sampleMs: 200, validationTau: 0.65 })
  assert.equal(slower.value, matched.value)
  assert.ok(slower.secondary.traces[0].points.slice(1).every(([, error]) => error < 0))
  const coarse = run('motor-identification', { sampleMs: 250 })
  assert.ok(coarse.value > 0.4 && coarse.value < 0.5)
})

test('lift observations separate hidden speed from an unobservable position offset', () => {
  const plot = run('state-observability')
  const [a, b, c] = plot.traces.map(curve => curve.points)
  assert.equal(a[0][1], b[0][1])
  assert.notEqual(a[1][1], b[1][1])
  for (const [i, [, position]] of a.entries()) {
    assert.ok(Math.abs(c[i][1] - position - 0.2) < 1e-12)
  }
  assert.deepEqual(plot.secondary.traces[0].points, plot.secondary.traces[2].points)
  const rest = run('state-observability', { speed: 0 })
  assert.deepEqual(rest.traces[0].points, rest.traces[1].points)
})

test('lift observer converges and faster poles amplify alternating measurement error', () => {
  const clean = run('lift-observer', { noiseCm: 0 })
  const [truth, observer, difference] = clean.traces.map(curve => curve.points)
  assert.ok(Math.abs(observer[1][1] - 0.26) < 1e-12)
  assert.ok(Math.abs(observer.at(-1)[1] - truth.at(-1)[1]) < 1e-6)
  assert.ok(Math.abs(difference[0][1] - truth[1][1]) < 1e-12)

  const steadyErrors = plot => plot.traces[1].points.slice(-10).map(([, speed], index) =>
    Math.abs(speed - plot.traces[0].points.at(index - 10)[1]))
  assert.ok(Math.min(...steadyErrors(run('lift-observer', { pole: 0.2 }))) >
    Math.max(...steadyErrors(run('lift-observer', { pole: 0.6 }))))
})

test('Kalman assumes R independently of the noise and skips the gain when observations are absent', () => {
  const low = run('kalman', { r: 1, missing: 15 })
  const high = run('kalman', { r: 8, missing: 15 })
  assert.deepEqual(low.traces[1].points, high.traces[1].points)
  const gains = new Map(low.extraCharts[0].traces[0].points)
  assert.ok(gains.get(0) > high.extraCharts[0].traces[0].points[0][1])
  for (let k = 30; k < 45; k++) {
    assert.ok(!gains.has(k))
    assert.equal(low.secondary.traces[0].points[k][1], low.secondary.traces[1].points[k][1])
  }
  assert.ok(gains.get(45) > gains.get(29))
  assert.equal(run('kalman', { amplitude: 0 }).value, 0)
})

test('camera correction timing agrees at zero delay and removes lag in the constant-speed section', () => {
  const undelayed = run('kalman-camera', { delay: 0, dropout: 0 })
  assert.deepEqual(undelayed.traces[2].points, undelayed.traces[3].points)
  const delayed = run('kalman-camera', { delay: 80, dropout: 0 })
  const window = trace => trace.points.filter(([t]) => t >= 1 && t <= 1.8)
  const meanAbsolute = trace => {
    const points = window(trace)
    return points.reduce((sum, [, error]) => sum + Math.abs(error), 0) / points.length
  }
  const [capture, arrival] = delayed.extraCharts[0].traces
  assert.ok(meanAbsolute(capture) < meanAbsolute(arrival))
})

test('Mahalanobis ellipse maintains the threshold and flips the two decisions when correlation flips', () => {
  const positive = run('vision-gating', { rho: 0.8 })
  const negative = run('vision-gating', { rho: -0.8 })
  const [ellipse, a, b] = positive.traces
  assert.match(a.label, /acceptată.*1\.6/)
  assert.match(b.label, /respinsă.*14\.4/)
  assert.match(negative.traces[1].label, /respinsă/)
  assert.match(negative.traces[2].label, /acceptată/)
  assert.deepEqual(positive.traces.slice(1).map(t => t.points), negative.traces.slice(1).map(t => t.points))
  for (const [x, y] of ellipse.points) {
    const score = (x * x - 1.6 * x * y + y * y) / 36
    assert.ok(Math.abs(score + 2 * Math.log(0.05)) < 1e-10)
  }
})

test('camera pose reconstruction recovers the robot center and rotates the lever arm', () => {
  const closePoint = (actual, expected) => {
    actual.forEach((value, i) => assert.ok(Math.abs(value - expected[i]) < 1e-12))
  }
  for (const [heading, expectedCamera] of [[0, [1.2, 1.1]], [90, [0.9, 1.2]], [180, [0.8, 0.9]], [-90, [1.1, 0.8]]]) {
    const plot = run('camera-offset', { heading })
    closePoint(plot.traces[2].points[0], expectedCamera)
    closePoint(plot.traces[3].points[0], [1, 1])
    assert.ok(Math.abs(plot.value - Math.hypot(20, 10)) < 1e-12)
  }
  const aligned = run('camera-offset', { forward: 0, left: 0 })
  assert.deepEqual(aligned.traces[2].points, aligned.traces[3].points)
})

test('lift braking finds the minimum-effort feasible two-step commands and exposes infeasibility', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-12)
  const plot = run('lift-braking')
  const [feedback, plan] = plot.traces
  close(feedback.points.at(-1)[1], 0.2701522610341774)
  close(plan.points[25][1], -0.09)
  close(plan.points.at(-1)[1], -0.01)
  close(plot.secondary.traces[1].points.at(-1)[1], 0)
  close(plot.extraCharts[0].traces[1].points[0][1], -0.96)
  close(plot.extraCharts[0].traces[1].points.at(-1)[1], -0.64)
  for (const [speed, distance] of [[0.8, 0.35], [1.01, 0.8]]) {
    const impossible = run('lift-braking', { speed, distance })
    assert.match(impossible.summary, /infezabil/)
    assert.equal(impossible.secondary.traces.length, 1)
  }
  close(run('lift-braking', { distance: 0.36 }).value, -1)
  close(run('lift-braking', { distance: 0.5 }).value, -0.8)
})

test('terminal MPC replans with descending nominal cost and stops when the measured state is infeasible', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-12)
  const plot = run('mpc-terminal')
  const [nominal, disturbed] = plot.traces
  const costs = plot.secondary.traces[0].points
  const commands = plot.extraCharts[0].traces[0].points
  close(costs[0][1], 0.4375)
  close(costs[1][1], 0.10416666666666667)
  close(nominal.points[2][1], 1 / 12)
  for (let k = 0; k + 1 < costs.length; k++) {
    const state = nominal.points[k][1]
    const command = commands[k * 2][1]
    assert.ok(costs[k + 1][1] <= costs[k][1] - state ** 2 - command ** 2 + 1e-12)
  }
  assert.equal(disturbed.points.length, 2)
  close(disturbed.points[1][1], 0.55)
  assert.equal(plot.secondary.traces[1].points.length, 1)
  assert.equal(plot.value, 1)
  assert.match(run('mpc-terminal', { disturbance: 0.25 }).summary, /^Fezabil/)
  assert.match(run('mpc-terminal', { disturbance: 0.26 }).summary, /^Infezabil/)
})

test('landmark association retains ambiguity and enforces a distinct visible second landmark', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-12)
  const one = run('landmark-association', { visible: 0 })
  assert.equal(one.value, 3)
  assert.deepEqual(one.traces.slice(3).map(item => item.points[0][0]), [2, 3, 4.5])
  const two = run('landmark-association')
  assert.equal(two.value, 2)
  assert.match(two.traces[5].label, /fără al doilea reper/)
  close(two.secondary.traces[0].points[0][1], 6.25)
  close(two.secondary.traces[1].points[0][1], 0)
  const tie = run('landmark-association', { range: 2.25 })
  close(tie.secondary.traces[0].points[0][1], tie.secondary.traces[1].points[0][1])
  const shifted = run('landmark-association', { range: 3.5 })
  close(shifted.secondary.traces[0].points[0][1], 0)
  assert.equal(shifted.value, 1)
  assert.equal(run('landmark-association', { range: 3.1 }).value, 2)
})

test('loop closure solves the quadratic and Huber branches and agrees at the threshold', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-12)
  const wrong = run('loop-closure')
  close(wrong.traces[1].points.at(-1)[1], 4 / 3)
  close(wrong.value, 1.9)
  close(wrong.traces[2].points[1][1], 0.95)
  close(run('loop-closure', { sigma: 0.05 }).value, 1.6)
  const plausible = run('loop-closure', { closure: 2 })
  close(plausible.value, 31 / 15)
  close(plausible.value, plausible.traces[1].points.at(-1)[1])
  const boundary = run('loop-closure', { closure: 1.75 })
  close(boundary.value, boundary.traces[1].points.at(-1)[1])
  close(run('loop-closure', { closure: 2.6, delta: 0.5 }).value, 2.3)
})

test('frame-age simulation separates throughput and latency when the worker is overloaded', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-9)
  const overloaded = run('vision-frame-age')
  const [fifo, latest] = overloaded.traces
  assert.equal(fifo.points.length, 20)
  assert.equal(latest.points.length, 20)
  close(fifo.points.at(-1)[1], 2000 - 19 * 1000 / 30)
  close(latest.points.at(-1)[1], 100)
  assert.equal(overloaded.secondary.traces[0].points.at(-1)[1], 38)
  assert.equal(overloaded.secondary.traces[1].points.at(-1)[1], 0)
  const hasCapacity = run('vision-frame-age', { processing: 25 })
  assert.deepEqual(hasCapacity.traces[0].points, hasCapacity.traces[1].points)
  assert.ok(hasCapacity.traces[0].points.every(([, age]) => Math.abs(age - 25) < 1e-9))
})

test('Bezier subdivision preserves the path and signed curvature, with distinct local derivatives', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-12)
  const original = run('bezier-join')
  assert.deepEqual(original.traces[4].points[0], [3, 3])
  assert.deepEqual(original.traces[2].points[30], [7.5, 3.75])
  const [leftDerivative, rightDerivative] = original.extraCharts[0].traces
  close(leftDerivative.points.at(-1)[1], Math.hypot(3, 2))
  close(rightDerivative.points[0][1], Math.hypot(9, 6))
  for (const split of [0.1, 0.25, 0.5, 0.9]) close(run('bezier-join', { split }).value, 0)
  const modified = run('bezier-join', { offset: 6 })
  const [leftCurvature, rightCurvature] = modified.secondary.traces
  close(rightCurvature.points[0][1], leftCurvature.points.at(-1)[1] / 3)
  close(modified.extraCharts[0].traces[1].points[0][1], Math.hypot(9, 6))
})

test('Hermite transitions preserve endpoint directions and let the quintic match terminal curvature', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-12)
  const defaultRun = run('hermite-transition')
  const [cubic, quintic] = defaultRun.traces
  for (const curve of [cubic, quintic]) {
    assert.deepEqual(curve.points[0], [0, 0])
    assert.deepEqual(curve.points.at(-1), [12, 8])
  }
  close(cubic.points[20][1], 1.25)
  const [cubicCurvature, quinticCurvature] = defaultRun.secondary.traces
  close(cubicCurvature.points[0][1], 1 / 3)
  close(cubicCurvature.points.at(-1)[1], -1 / 3)
  close(quinticCurvature.points[0][1], 0)
  close(defaultRun.value, 0)
  close(run('hermite-transition', { endSecond: -48 }).value, -1 / 3)
  close(defaultRun.extraCharts[0].traces[0].points[0][1], 48)
  const faster = run('hermite-transition', { speed: 24 })
  assert.deepEqual(faster.secondary, defaultRun.secondary)
  close(faster.extraCharts[0].traces[0].points[0][1], 192)
})

test('path profile respects lateral, heading and braking limits across each cell', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-10)
  const turning = run('path-speed-budget')
  const [speed, cap, lateral] = turning.traces.map(item => item.points)
  close(speed[0][1], 0)
  close(speed.at(-1)[1], 0)
  close(cap[50][1], 12)
  close(speed[50][1], 12)
  close(lateral[0][1], 24)
  const fixedHeading = run('path-speed-budget', { rotation: 0 })
  assert.ok(fixedHeading.value < turning.value)
  close(fixedHeading.traces[1].points[50][1], 24)

  const length = speed.at(-1)[0]
  for (let i = 1; i < speed.length; i++) {
    const [start, v0] = speed[i - 1]
    const [end, v1] = speed[i]
    const delta = v1 ** 2 - v0 ** 2
    assert.ok(Math.abs(delta / (2 * (end - start))) <= 24 + 1e-10)
    for (const fraction of [0, 0.25, 0.5, 0.75, 1]) {
      const vSquared = v0 ** 2 + fraction * delta
      const w = (start + fraction * (end - start)) / length
      assert.ok(vSquared / 12 <= 48 + 1e-10)
      assert.ok(Math.sqrt(vSquared) * (6 * (Math.PI / 2) / length) * w * (1 - w) <= 1.5 + 1e-10)
    }
  }
})

test('Pedro plateau bias changes the estimated time constant even without measurement error', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-10)
  const exact = run('regression-plateau')
  close(exact.value, 0.4)
  assert.ok(run('regression-plateau', { plateau: 36 }).value < 0.4)
  assert.ok(run('regression-plateau', { plateau: 44 }).value > 0.4)
  for (const [, measured] of exact.traces[2].points) assert.ok(measured >= 4 && measured <= 32)
})

test('Forward Ramp can fit with zero training error and fail on steady-speed validation', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-10)
  const plot = run('regression-ramp-bias')
  close(plot.value, 0.16)
  for (const [, error] of plot.secondary.traces[0].points) close(error, 0)
  const baseOnly = run('regression-ramp-bias', { correlation: 0 })
  for (const [, error] of baseOnly.secondary.traces[1].points) close(error, 0.04)
  close(run('regression-ramp-bias', { baseAcceleration: 0, correlation: 0 }).value, 0)
})

test('autonomous checkpoint separates planned triggers from measured crossing and aborts at deadline', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-10)
  const point = (plot, label) => plot.traces.find(item => item.label === label).points[0]
  const normal = run('autonomy-checkpoint')
  close(point(normal, 'Marker de 18 in din plan')[0], 1.5)
  close(point(normal, 'Trecere măsurată de 18 in')[0], 2.4)
  close(normal.value, 0.4 + 24 / 9 + 0.35)

  const slowerPlan = run('autonomy-checkpoint', { planSpeed: 8 })
  close(point(slowerPlan, 'Marker temporal din plan')[1], 12)
  close(point(slowerPlan, 'Marker de 18 in din plan')[0], 2.25)
  close(point(slowerPlan, 'Trecere măsurată de 18 in')[0], 2.4)

  const timedOut = run('autonomy-checkpoint', { deadline: 2.8 })
  close(timedOut.value, 21.6)
  assert.ok(timedOut.traces.every(item => item.label !== 'Plecare permisă spre C'))
  const slowRobot = run('autonomy-checkpoint', { measuredSpeed: 5, deadline: 2 })
  assert.ok(slowRobot.traces.every(item => item.label !== 'Trecere măsurată de 18 in'))
})

test('action race short circuits in child order and explicit cleanup changes the final command', () => {
  const timerFirst = run('action-race-cleanup')
  assert.equal(timerFirst.value, 80)
  assert.deepEqual(timerFirst.secondary.traces[1].points, [[100, 0]])
  assert.deepEqual(timerFirst.traces[0].points.at(-1), [140, 0.6])
  assert.deepEqual(timerFirst.traces[1].points.at(-1), [140, 0])
  assert.deepEqual(timerFirst.traces[1].points.at(-2), [100, 0])
  assert.equal(run('action-race-cleanup', { motorFirst: 1 }).value, 100)
  const betweenTicks = run('action-race-cleanup', { timeout: 105 })
  assert.equal(betweenTicks.value, 100)
  assert.deepEqual(betweenTicks.secondary.traces[1].points, [[120, 0]])
})

test('Pedro HOLD timeout is strict and endpoint confirmation requires distinct timely frames', () => {
  const events = (result, label) => result.secondary.traces.find(item => item.label === label)?.points
  const normal = run('pedro-endpoint-gate')
  assert.equal(normal.value, 120)
  assert.deepEqual(events(normal, 'Prima sosire confirmată'), [[340, 160]])

  const slowlySampled = run('pedro-endpoint-gate', { framePeriod: 80 })
  assert.deepEqual(events(slowlySampled, 'Prima sosire confirmată'), [[400, 160]])
  assert.deepEqual(events(slowlySampled, 'Fereastră susținută de cadre noi')[15], [300, 0])

  const gapsTooLarge = run('pedro-endpoint-gate', { framePeriod: 120 })
  assert.equal(events(gapsTooLarge, 'Prima sosire confirmată'), undefined)
  assert.ok(events(gapsTooLarge, 'Fereastră susținută de cadre noi').every(([, value]) => value === 0))
})

test('pose handoff distinguishes a stale translation from a heading frame error', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-10)
  const moved = run('pose-handoff-frames')
  assert.deepEqual(moved.traces[0].points, [[6, 0], [0, 24]])
  assert.deepEqual(moved.traces[1].points, [[6, 0], [6, 24]])
  assert.deepEqual(moved.secondary.traces[1].points, [[0, 0], [1, 0]])
  assert.equal(moved.value, 6)

  const rotated = run('pose-handoff-frames', { shift: 0, headingDelta: 90 })
  const [x, y] = rotated.traces[1].points.at(-1)
  close(x, -24)
  close(y, 0)
  close(rotated.value, 24 * Math.SQRT2)
  const [stickX, stickY] = rotated.secondary.traces[1].points.at(-1)
  close(stickX, 0)
  close(stickY, 1)
  close(run('pose-handoff-frames', { shift: 0, headingDelta: 0 }).value, 0)
})

test('Pinpoint offset error can close after a full turn while scale error shifts the physical stop', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-10)
  const normal = run('pinpoint-offset-scale')
  const rotation = normal.traces[0].points
  const errorAt = degrees => rotation.find(([angle]) => angle === degrees)[1]
  close(errorAt(90), 20 * Math.SQRT2)
  close(errorAt(180), 40)
  close(errorAt(360), 0)
  assert.deepEqual(normal.secondary.traces[3].points, [[50, 60]])
  const slower = run('pinpoint-offset-scale', { offsetError: 0, scale: 0.8 })
  assert.ok(slower.traces[0].points.every(([, error]) => error === 0))
  assert.deepEqual(slower.secondary.traces[3].points, [[75, 60]])
})

test('replanning can reduce geometric clearance independently of the profile duration', () => {
  const crossing = run('route-replan-clearance')
  assert.equal(crossing.value, -3)
  assert.deepEqual(crossing.traces[3].points, [[12, 4]])
  assert.deepEqual(crossing.secondary.traces[1].points[30], [1.5, 4])
  const slower = run('route-replan-clearance', { duration: 6 })
  assert.equal(slower.value, crossing.value)
  assert.deepEqual(slower.secondary.traces[1].points[30], [3, 4])
  assert.equal(run('route-replan-clearance', { startY: 0 }).value, 1)
  assert.equal(run('route-replan-clearance', { startY: 0, radius: 4 }).value, 0)
})

test('Bézier tangent lab distinguishes stationary start from interior reversal', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-10)
  const reversed = run('bezier-tangent-reversal')
  close(reversed.value, -0.5)
  close(reversed.traces[1].points[0][0], 1 / 6)
  assert.ok(reversed.secondary.traces[0].points[0][1] < 0)
  assert.ok(reversed.secondary.traces[0].points.at(-1)[1] > 0)

  const stationary = run('bezier-tangent-reversal', { handle: 0 })
  assert.equal(stationary.value, 0)
  assert.equal(stationary.secondary.traces[0].points[0][1], 0)
  assert.ok(stationary.secondary.traces[0].points[1][1] > 0)
  assert.ok(run('bezier-tangent-reversal', { handle: 3 }).secondary.traces[0].points[0][1] > 0)
})

test('HuskyLens persistence rejects a short reflection but admits a sustained one', () => {
  const decision = overrides => run('husky-confirmation-deadline', overrides).traces[3].points[0]
  assert.deepEqual(run('husky-confirmation-deadline').traces[2].points[0], [0, 1])
  assert.deepEqual(decision({}), [400, 2])
  assert.deepEqual(decision({ deadline: 350 }), [350, 0])
  assert.deepEqual(decision({ deadline: 400 }), [400, 2])
  assert.deepEqual(decision({ reflection: 175 }), [150, 1])
  assert.deepEqual(decision({ reflection: 0 }), [400, 2])
})

test('circular hue accepts both sides of the wrap and still requires adequate saturation', () => {
  const mask = overrides => run('hue-circular-mask', overrides).secondary.value
  assert.equal(run('hue-circular-mask').value, 2)
  assert.equal(mask({ hue: 174, saturation: 100 }), 1)
  assert.equal(mask({ hue: 6, saturation: 100 }), 1)
  assert.equal(mask({ hue: 173 }), 0)
  assert.equal(mask({ hue: 7 }), 0)
  assert.equal(mask({ hue: 179, saturation: 99 }), 0)
  assert.equal(mask({ hue: 0, tolerance: 0 }), 1)
  assert.equal(mask({ hue: 179, tolerance: 0 }), 0)
})

test('shared vision and odometry errors prevent the independent variance reduction', () => {
  const id = 'vision-shared-uncertainty'
  assert.equal(run(id).value, Math.sqrt(14))
  assert.equal(run(id, { correlation: 0 }).value, Math.sqrt(8))
  assert.equal(run(id, { correlation: 1 }).value, 4)
  assert.equal(run(id, { correlation: -1 }).value, 0)
  assert.equal(run(id, { visionWeight: 0 }).value, 4)
  assert.equal(run(id, { visionWeight: 1 }).value, 4)
})

test('complementary heading isolates transport lag from gyro bias', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-10)
  const id = 'complementary-heading-delay'
  const keep = Math.exp(-0.25 / 0.5)
  const asymptoticBias = 0.25 * keep / (1 - keep)
  const finiteTime = 1 - keep ** 24
  close(run(id).value, (0.1 + asymptoticBias) * finiteTime)
  const noBias = run(id, { bias: 0 })
  close(noBias.traces[1].points.at(-1)[1], -6 * finiteTime)
  assert.equal(noBias.value, 0)
  const noDelay = run(id, { delay: 0 })
  assert.deepEqual(noDelay.traces[1].points, noDelay.traces[2].points)
})

test('asymmetric motion profile computes separate braking and acceleration phases', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-10)
  const id = 'asymmetric-motion-profile'
  const nominal = run(id)
  assert.equal(nominal.value, 0.5)
  assert.deepEqual(nominal.traces[0].points[1], [1, 0])
  assert.deepEqual(nominal.secondary.traces[0].points, [[0, 0], [1, 1], [1.25, 1], [1.75, 0]])
  assert.equal(nominal.secondary.value, 0.25)

  const short = run(id, { distance: 0.5 }).secondary
  assert.equal(short.value, 0)
  close(short.traces[0].points[1][1], Math.sqrt(2 / 3))

  const symmetric = run(id, { brake: 1 })
  assert.deepEqual(symmetric.traces[0].points, symmetric.traces[1].points)
})

test('intake current lab distinguishes RMS from duration- and velocity-based jam evidence', () => {
  const id = 'intake-current-persistence'
  const nominal = run(id)
  assert.equal(nominal.value, Math.sqrt(20))
  assert.deepEqual(nominal.traces[1].points, [[0, 4], [400, 4]])
  assert.equal(nominal.secondary.value, 150)
  assert.equal(run(id, { pulse: 150 }).secondary.value, 0)
  assert.equal(run(id, { pulse: 175 }).secondary.value, 150)
  const moving = run(id, { speed: 250 })
  assert.equal(moving.secondary.value, 0)
  assert.equal(moving.value, nominal.value)
})

test('homing stops on raw contact, resets once after persistence, and gives STOP priority', () => {
  const id = 'homing-contact-priority'
  const nominal = run(id)
  const outputAt = time => nominal.traces[0].points.filter(([t]) => t === time).at(-1)[1]
  assert.equal(outputAt(100), 0)
  assert.equal(outputAt(120), -0.2)
  assert.equal(outputAt(160), 0)
  assert.equal(nominal.value, 1)
  assert.deepEqual(nominal.secondary.traces[1].points, [[220, 1]])

  const stopped = run(id, { cancel: 1 })
  assert.equal(stopped.value, 0)
  assert.deepEqual(stopped.secondary.traces[1].points, [[220, 1]])
  assert.equal(stopped.secondary.traces[1].label, 'STOP')
  assert.deepEqual(stopped.traces[0].points, nominal.traces[0].points)
})

test('contour separates principal angle, winding, and an undefined integral on the path', () => {
  const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-10)
  const enclosed = run('contour', { center: 0.5 })
  close(enclosed.value, 2 * Math.PI)
  close(enclosed.secondary.traces[0].points.at(-1)[1], 0)
  close(enclosed.secondary.traces[1].points.at(-1)[1], 2 * Math.PI)
  close(run('contour', { center: 0.5, signedTurns: -1 }).value, -2 * Math.PI)
  close(run('contour', { center: 1.5 }).value, 0)
  close(enclosed.extraCharts[0].value, 0)
  const openArc = run('contour', { center: 2, signedTurns: 0.5 })
  assert.equal(openArc.value, 0)
  close(openArc.extraCharts[0].value, Math.log(1 / 3))
  close(run('contour', { center: 0, signedTurns: -0.5 }).value, -Math.PI)

  for (const signedTurns of [0.5, -0.5, 1, -1]) {
    const singular = run('contour', { center: 1, signedTurns })
    assert.equal(singular.value, undefined)
    assert.equal(singular.secondary, undefined)
    assert.equal(singular.extraCharts, undefined)
    assert.match(singular.traces.at(-1).label, /integrală nedefinită/)
  }
  close(run('contour', { center: 1, signedTurns: 0.25 }).value, Math.PI / 4)
})

test('encoder velocity estimates expose quantization, signed motion, and trailing-window lag', () => {
  const id = 'encoder-velocity-window'
  const estimates = (options = {}) => run(id, options).traces[1].points
  const steady = points => points.filter(([time]) => time >= 0.6 && time <= 1.4).map(([, value]) => value)
  assert.deepEqual(new Set(steady(estimates({ windowMs: 20 }))), new Set([0, 50]))
  assert.deepEqual(new Set(steady(estimates())), new Set([15]))
  assert.deepEqual(new Set(steady(estimates({ speed: -15 }))), new Set([-15]))
  assert.equal(estimates().find(([time]) => time === 1.5)[1], 10)
  assert.equal(estimates().find(([time]) => time === 1.6)[1], 0)
  assert.equal(run(id).secondary.traces[0].points.at(-1)[1], 15)
})

test('button sampling separates an unobserved press from a press missed by telemetry', () => {
  const id = 'gamepad-event-visibility'
  const nominal = run(id)
  assert.equal(nominal.value, 1)
  assert.deepEqual(nominal.traces.at(-1).points, [[80, 1]])
  assert.ok(nominal.secondary.traces[0].points.every(([, pressed]) => pressed === 0))
  assert.deepEqual(nominal.secondary.traces[1].points.slice(0, 2), [[0, 0], [100, 1]])

  const missed = run(id, { duration: 5, displayMs: 20 })
  assert.equal(missed.value, 0)
  assert.ok(missed.secondary.traces[1].points.every(([, count]) => count === 0))

  const fastDisplay = run(id, { displayMs: 20 })
  assert.equal(fastDisplay.value, nominal.value)
  assert.deepEqual(fastDisplay.secondary.traces[0].points.find(([time]) => time === 80), [80, 1])
  assert.equal(run(id, { start: 80, duration: 5 }).value, 1)
})

test('bulk cache freshness tracks acquisition across missed clears and at rest', () => {
  const id = 'bulk-cache-freshness'
  const nominal = run(id)
  const at = (points, time) => points.find(([t]) => t === time)[1]
  assert.equal(at(nominal.traces[1].points, 140), 15)
  assert.equal(at(nominal.traces[1].points, 160), 40)
  assert.equal(at(nominal.secondary.traces[1].points, 100), 40)
  assert.equal(at(nominal.secondary.traces[1].points, 160), 0)
  assert.deepEqual(nominal.secondary.traces.at(-1).points, [[120, 60], [140, 80]])
  assert.equal(nominal.value, 2)
  assert.equal(run(id, { maxAgeMs: 80 }).value, 0)
  assert.equal(run(id, { skips: 0 }).value, 0)
  const atRest = run(id, { speed: 0 })
  assert.deepEqual(atRest.traces[0].points, atRest.traces[1].points)
  assert.equal(atRest.value, nominal.value)
})

test('loop overrun clusters distinguish ordering from the distribution and use a strict budget', () => {
  const id = 'loop-overrun-clusters'
  const nominal = run(id)
  const sortedPeriods = ({ points }) => points.map(([, period]) => period).sort((a, b) => a - b)
  assert.deepEqual(sortedPeriods(nominal.traces[0]), sortedPeriods(nominal.traces[1]))
  assert.equal(sortedPeriods(nominal.traces[0])[94], 8)
  assert.equal(nominal.value, 8.8)
  assert.equal(Math.max(...nominal.secondary.traces[0].points.map(([, count]) => count)), 1)
  assert.equal(nominal.secondary.value, 4)
  assert.equal(run(id, { budgetMs: 28 }).secondary.value, 0)
  assert.equal(run(id, { slowCount: 1 }).secondary.value, 1)
})

test('late iterations shorten or miss fixed windows while preserving relative duration', () => {
  const id = 'state-entry-vs-schedule'
  assert.equal(run(id, { resumeMs: 100 }).value, 100)
  assert.equal(run(id).value, 40)
  assert.equal(run(id).secondary.value, 100)
  assert.equal(run(id, { resumeMs: 200 }).value, 0)
  assert.equal(run(id, { resumeMs: 220 }).secondary.value, 100)
  assert.deepEqual(run(id).secondary.traces[0].points.filter(([time]) => time === 260), [[260, 1], [260, 0]])
})

test('excluding a module on one Gradle path leaves the other provider at runtime', () => {
  const id = 'gradle-classpath-providers'
  const baseline = run(id)
  assert.deepEqual(baseline.traces[0].points, [[1, 2], [2, 2]])
  assert.deepEqual(baseline.secondary.traces[0].points, [[1, 1], [2, 2]])
  const excludedA = run(id, { excludeCompilePath: 1 })
  assert.deepEqual(excludedA.traces[0].points, [[1, 1], [2, 2]])
  assert.equal(excludedA.secondary.value, 2)
  const excludedB = run(id, { excludeRuntimePath: 1 })
  assert.equal(excludedB.value, 2)
  assert.equal(excludedB.secondary.value, 1)
  assert.equal(run(id, { excludeCompilePath: 1, excludeRuntimePath: 1 }).value, 1)
  assert.equal(run(id, { excludeCompilePath: 1, excludeRuntimePath: 1, replacement: 0 }).value, 0)
})

test('telemetry window maxima preserve a measured peak missed by sparse reporting', () => {
  const id = 'telemetry-peak-window'
  const sparse = run(id)
  assert.equal(sparse.value, 50)
  assert.equal(sparse.secondary.value, 150)
  assert.deepEqual(sparse.secondary.traces[1].points.filter(([time]) => time >= 100 && time <= 200),
    [[100, 100], [150, 150], [200, 100]])
  const aligned = run(id, { reportMs: 25 })
  assert.equal(aligned.value, 0)
  assert.deepEqual(aligned.secondary.traces[1].points.find(([time]) => time === 125), [125, 150])
  assert.equal(run(id, { reportMs: 25, peakMs: 130 }).value, 25)
})

test('replay preserves cancellation order when display timestamps collide', () => {
  const id = 'replay-event-order'
  const lossy = run(id)
  assert.equal(lossy.value, 0)
  assert.equal(lossy.secondary.value, 1)
  assert.deepEqual(lossy.traces[1].points, [[60, 1], [60, 2]])
  assert.deepEqual(lossy.secondary.traces[1].points.slice(1, 3), [[60, 0], [60, 1]])
  assert.equal(run(id, { bucketMs: 1 }).secondary.value, 0)
  assert.equal(run(id, { cancelMs: 65, bucketMs: 1 }).value, 0)
  assert.equal(run(id, { cancelMs: 65, bucketMs: 1 }).secondary.value, 1)
  assert.equal(run(id, { cancelMs: 66, bucketMs: 1 }).value, 1)
  assert.equal(run(id, { cancelMs: 66, bucketMs: 1 }).secondary.value, 1)
})

test('a long lock delays control checks while snapshot reads can see stale data', () => {
  const id = 'lock-snapshot-freshness'
  const result = run(id)
  assert.equal(result.value, 25)
  assert.equal(result.secondary.value, 2)
  assert.deepEqual(result.traces[0].points.filter(([time]) => time >= 40 && time <= 70), [[40, 25], [70, 0]])
  assert.ok(result.secondary.traces[0].points.some(([time, age]) => time === 65 && age === 30))
  assert.ok(result.secondary.traces[1].points.some(([time, age]) => time === 60 && age === 60))
  const exactBoundary = run(id, { startMs: 40, workMs: 20, maxAgeMs: 50 })
  assert.equal(exactBoundary.value, 20)
  assert.equal(exactBoundary.secondary.value, 0)
  assert.deepEqual(exactBoundary.traces[0].points.filter(([time]) => time >= 40 && time <= 70), [[40, 20], [70, 0]])
  assert.equal(run(id, { maxAgeMs: 20 }).secondary.value, 3)
})

test('a sequential group retains the union of requirements through its last child', () => {
  const id = 'command-group-requirements'
  const result = run(id)
  const firstActiveTick = ({ points }) => points.find(([, active]) => active === 1)[0]
  assert.equal(result.value, 4)
  assert.equal(result.secondary.value, 8)
  assert.deepEqual(result.secondary.traces.map(firstActiveTick), [4, 8])
  assert.deepEqual(result.traces[2].points.slice(1, 5), [[4, 0], [4, 1], [8, 1], [8, 0]])
  const longer = run(id, { driveTicks: 1, armTicks: 12 })
  assert.equal(longer.value, 12)
  assert.deepEqual(longer.secondary.traces.map(firstActiveTick), [2, 14])
})

test('servo arrival requires a fresh hold window and does not confirm a limited mechanism', () => {
  const id = 'servo-arrival-feedback'
  const nominal = run(id)
  const gap = run(id, { gap: 100 })
  const limited = run(id, { limit: 75 })
  const exactBand = run(id, { limit: 88 })
  const at = (item, ms) => item.points.findLast(([time]) => time === ms)[1]
  assert.equal(nominal.secondary.value, 440)
  assert.equal(at(nominal.secondary.traces[1], 400), 0)
  assert.equal(at(nominal.secondary.traces[1], 440), 1)
  assert.equal(gap.secondary.value, 560)
  assert.equal(exactBand.secondary.value, 440)
  assert.equal(limited.secondary.summary, 'Poziție neconfirmată până la (ms)')
  assert.ok(limited.secondary.traces[1].points.every(([, permission]) => permission === 0))
  assert.deepEqual(limited.secondary.traces[0].points, nominal.secondary.traces[0].points)
})

test('local watchdog detects expiry at the next check and fresh data alone cannot rearm', () => {
  const id = 'watchdog-rearm'
  const nominal = run(id)
  const at = (item, ms) => item.points.findLast(([time]) => time === ms)[1]
  assert.equal(nominal.value, 60)
  assert.equal(nominal.secondary.value, 340)
  assert.equal(at(nominal.secondary.traces[2], 130), 1)
  assert.equal(at(nominal.secondary.traces[2], 140), 0)
  assert.equal(at(nominal.secondary.traces[1], 240), 1)
  assert.equal(at(nominal.secondary.traces[2], 240), 0)
  assert.equal(at(nominal.secondary.traces[2], 340), 1)
  assert.equal(run(id, { resumeMs: 40 }).value, 0)
  assert.equal(run(id, { timeoutMs: 30 }).value, 0)
  assert.equal(run(id, { timeoutMs: 40 }).value, 100)
})

test('worker queue policy bounds pending samples and checks target generation even with a generous age limit', () => {
  const id = 'worker-result-age'
  const nominal = run(id)
  assert.ok(Math.max(...nominal.traces[0].points.map(([, size]) => size)) > 1)
  assert.equal(Math.max(...nominal.traces[1].points.map(([, size]) => size)), 1)
  assert.deepEqual(nominal.secondary.traces[0].points.slice(0, 3), [[50, 50], [100, 80], [150, 110]])
  assert.deepEqual(nominal.secondary.traces[1].points.slice(0, 3), [[50, 50], [100, 60], [150, 50]])
  assert.equal(nominal.value, 2)
  assert.equal(nominal.secondary.value, 7)
  const generous = run(id, { maxAgeMs: 200, switchMs: 100 })
  assert.equal(generous.secondary.value, 7)
  assert.deepEqual(generous.secondary.traces.find(item => item.label === 'Respins · ultima probă').points, [[100, 60]])
  const fast = run(id, { workMs: 10 })
  assert.equal(fast.value, 20)
  assert.equal(fast.secondary.value, 20)
})

test('independent rotation exposes crossed encoders even when commanded readouts match', () => {
  const id = 'motor-port-mapping'
  const normal = run(id)
  const crossed = run(id, { powerSwap: 1, encoderSwap: 1 })
  assert.equal(normal.value, 0)
  assert.equal(normal.secondary.value, 0)
  assert.equal(crossed.value, 2)
  assert.equal(crossed.secondary.value, 2)
  assert.deepEqual(crossed.traces.slice(2), normal.traces.slice(2))
  assert.deepEqual(crossed.traces[0].points, normal.traces[1].points)
  assert.deepEqual(crossed.secondary.traces[0].points, normal.secondary.traces[1].points)

  const remapped = run(id, { configSwap: 1, powerSwap: 1 })
  assert.equal(remapped.value, 0)
  assert.equal(remapped.secondary.value, 2)
  assert.deepEqual(run(id, { configSwap: 1, powerSwap: 1, encoderSwap: 1 }), normal)
})

test('analog calibration keeps nonlinear error as ADC quantization shrinks', () => {
  const id = 'analog-calibration-validation'
  const coarse = run(id, { bits: 5 })
  const fine = run(id, { bits: 12 })
  const residualAt = plot => plot.secondary.traces[1].points.find(([angle]) => angle === 45)[1]
  assert.deepEqual(coarse.traces[1].points, fine.traces[1].points)
  assert.ok(Math.abs(fine.traces[1].points[45][1] - 54) < 1e-10)
  assert.ok(Math.abs(residualAt(fine) - 9) < 0.02)
  assert.ok(Math.abs(residualAt(coarse) - 9) > Math.abs(residualAt(fine) - 9))
  assert.equal(fine.secondary.value, 9)
  assert.equal(run(id, { bits: 12, tolerance: 10 }).secondary.value, 0)
  assert.equal(run(id, { bits: 12, biasMv: 0 }).secondary.value, 0)
})

test('field-to-robot changes the point with position, leaves the command invariant, and preserves distance under rotation', () => {
  const id = 'field-robot-point-vector'
  const closePair = (actual, expected) => actual.forEach((value, i) => assert.ok(Math.abs(value - expected[i]) < 1e-10))
  const endpoints = options => run(id, options).secondary.traces.map(item => item.points.at(-1))
  const [target, command] = endpoints()
  closePair(target, [0, -1])
  closePair(command, [1, 0])
  const [movedTarget, movedCommand] = endpoints({ robotX: 3 })
  closePair(movedTarget, [0, 0])
  closePair(movedCommand, command)
  const [unrotatedTarget, unrotatedCommand] = endpoints({ heading: 0 })
  closePair(unrotatedTarget, [1, 0])
  closePair(unrotatedCommand, [0, 1])
  assert.ok(Math.abs(run(id, { heading: 35, robotY: 0 }).secondary.value - Math.SQRT2) < 1e-10)
})

test('servo command trace distinguishes a shared channel from an extra writer', () => {
  const id = 'servo-command-ownership'
  const positions = result => result.traces.map(item => item.points.map(([, position]) => position))
  assert.deepEqual(positions(run(id)), [[0.5, 0.4, 0.4, 0.4], [0.5, 0.5, 0.65, 0.65]])
  assert.deepEqual(positions(run(id, { sharedChannel: 1 })), [[0.5, 0.4, 0.65, 0.65], [0.5, 0.5, 0.5, 0.5]])
  assert.deepEqual(positions(run(id, { extraWriter: 1 })), [[0.5, 0.4, 0.4, 0.5], [0.5, 0.5, 0.65, 0.65]])
  assert.deepEqual(positions(run(id, { sharedChannel: 1, extraWriter: 1 })), [[0.5, 0.4, 0.65, 0.5], [0.5, 0.5, 0.5, 0.5]])
  assert.equal(run(id, { sharedChannel: 1, rightTarget: 1 }).value, 1)
})

test('deploy checkpoint separates the built version, installed Hub and OpMode registration', () => {
  const values = options => run('ftc-deploy-checkpoint', options).traces[0].points.map(([, value]) => value)
  assert.deepEqual(values({}), [2, 2, 1, 2])
  assert.deepEqual(values({ targetHub: 0 }), [2, 1, 1, 1])
  assert.deepEqual(values({ targetHub: 2, opModeEnabled: 0 }), [2, 1, 2, 1])
  assert.deepEqual(values({ buildOk: 0, opModeEnabled: 0 }), [0, 1, 1, 1])
  assert.deepEqual(values({ opModeEnabled: 0 }), [2, 2, 1, 0])
})

test('a telemetry delivery gap and a producer pause look identical until recovery', () => {
  const id = 'driver-station-telemetry-gap'
  const delivery = run(id)
  const producer = run(id, { producerPause: 1, deliveryGap: 0 })
  const nominal = run(id, { deliveryGap: 0 })
  assert.deepEqual(delivery.traces[1].points.slice(0, 6), producer.traces[1].points.slice(0, 6))
  assert.deepEqual(delivery.traces[0].points[5], [500, 5])
  assert.deepEqual(producer.traces[0].points[5], [500, 2])
  assert.deepEqual(delivery.traces[1].points[6], [600, 6])
  assert.deepEqual(producer.traces[1].points[6], [600, 3])
  assert.deepEqual(nominal.traces[0].points, nominal.traces[1].points)
  assert.equal(run(id, { producerPause: 1, gapMs: 400 }).value, 5)
})

test('combined Driver Hub updates hide which version change was sufficient', () => {
  const id = 'driver-hub-update-matrix'
  const points = options => run(id, options).traces[0].points
  assert.deepEqual(points({}), [[1, 0], [4, 1]])
  for (const scenario of [2, 3]) assert.deepEqual(points({ scenario }), points({}))
  assert.deepEqual(points({ scenario: 1, protocol: 1 }), [[1, 0], [2, 1], [4, 1]])
  assert.deepEqual(points({ scenario: 2, protocol: 2 }), [[1, 0], [3, 1], [4, 1]])
  assert.deepEqual(points({ scenario: 3, protocol: 3 }), [[1, 0], [2, 0], [3, 0], [4, 1]])
})

test('power sampling pairs the same load phase only before the pulse ends', () => {
  const id = 'power-sample-skew'
  const nominal = run(id)
  const late = run(id, { gapMs: 100 })
  assert.ok(Math.abs(nominal.value - 11.84) < 1e-10)
  assert.equal(late.value, nominal.value)
  assert.deepEqual(nominal.secondary.traces[1].points, [[120, 10]])
  assert.deepEqual(late.secondary.traces[1].points, [[220, 2]])
  assert.equal(run(id, { gapMs: 70 }).secondary.value, 10)
  assert.equal(run(id, { gapMs: 80 }).secondary.value, 2)
  assert.equal(run(id, { gapMs: 100, durationMs: 160 }).secondary.value, 10)
})

test('Sloth reload model keeps the APK revision separate from the active component', () => {
  const id = 'sloth-reload-provenance'
  const revisions = options => run(id, options).traces.map(item => item.points.map(([, value]) => value))
  assert.deepEqual(revisions({}), [[1, 1, 1, 1, 1], [1, 1, 2, 2, 2]])
  assert.deepEqual(revisions({ scope: 2 }), [[1, 1, 1, 1, 1], [1, 1, 1, 1, 1]])
  assert.deepEqual(revisions({ scope: 3 }), revisions({ scope: 2 }))
  assert.deepEqual(revisions({ scope: 3, cleanInstall: 1 }), [[1, 1, 1, 1, 2], [1, 1, 1, 1, 2]])
})

test('Ivy priorities resolve a declared conflict and allow distinct requirements concurrently', () => {
  const id = 'ivy-mechanism-requirement-identity'
  const active = options => run(id, options).traces.map(item => item.points.map(([, value]) => value))
  assert.deepEqual(active({}), [[1, 0, 0], [0, 1, 0]])
  assert.deepEqual(active({ incomingPriority: -1 }), [[1, 1, 1], [0, 0, 0]])
  assert.deepEqual(active({ equalOverride: 0 }), active({ incomingPriority: -1 }))
  assert.deepEqual(active({ incomingPriority: 1, equalOverride: 0 }), active({}))
  assert.deepEqual(active({ sharedRequirement: 0, incomingPriority: -1 }), [[1, 1, 1], [0, 1, 0]])
  assert.equal(run(id, { sharedRequirement: 0 }).value, 2)
})

test('architecture cadence exposes duplicate updates and drift from a nominal period', () => {
  const id = 'architecture-update-cadence'
  assert.equal(run(id).value, 100)
  assert.equal(run(id, { callsPerFrame: 2 }).value, 60)
  assert.equal(run(id, { frameMs: 40 }).value, 200)
  assert.equal(run(id, { callsPerFrame: 0 }).value, -1)
  assert.deepEqual(run(id, { callsPerFrame: 2 }).traces[1].points.slice(1, 4), [[20, 40], [40, 80], [60, 120]])
})

test('archived DECODE scoring uses the first assessment event and a strict pre-TELEOP cutoff', () => {
  const id = 'decode-scoring-checkpoints'
  assert.equal(run(id).value, 5)
  assert.equal(run(id, { settleDelay: 6 }).value, 8)
  const championship = run(id, { settleDelay: 2, eligibleTime: 8, championship: 1 })
  assert.equal(championship.value, 10)
  assert.equal(championship.traces[0].label, 'Criteriu îndeplinit înainte de TELEOP')
  assert.equal(run(id, { eligibleTime: 8 }).traces[0].label, 'Criteriu îndeplinit la/după TELEOP')
  assert.equal(run(id, { settleDelay: 12, championship: 1 }).value, 15)
})

test('Control System diagnostics separate driver connection from expansion power and data', () => {
  const id = 'control-hub-link-isolation'
  const states = options => run(id, options).traces.map(item => item.points[0][1])
  assert.deepEqual(states({}), [1, 1, 1])
  assert.deepEqual(states({ moduleLink: 0 }), [1, 1, 0])
  assert.deepEqual(states({ expansionPower: 0 }), [1, 0, 0])
  assert.deepEqual(states({ stationLink: 0 }), [0, 1, 1])
  assert.deepEqual(states({ stationLink: 0, moduleLink: 0, expansionPower: 0 }), [0, 0, 0])
})

test('DECODE advancement example applies the award tiebreaker and skips teams that already advanced', () => {
  const id = 'ftc-advancement-slots'
  const allocation = options => run(id, options).secondary.traces.map(item => item.points[0][1])
  assert.deepEqual(allocation({}), [0, 0, 1])
  assert.deepEqual(allocation({ slots: 2 }), [0, 1, 1])
  assert.deepEqual(allocation({ awardPoints: 6, slots: 2 }), [1, 0, 1])
  assert.deepEqual(allocation({ awardPoints: 6, alreadyAdvanced: 1 }), [1, 0, 0])
  assert.deepEqual(allocation({ awardPoints: 12, slots: 3, alreadyAdvanced: 1 }), [1, 1, 0])
})

test('sensor replay reveals the exact validation regression and the revert restores it', () => {
  const id = 'pr-sensor-replay-regression'
  const decisions = options => run(id, options).traces[0].points.map(([, accepted]) => accepted)
  assert.deepEqual(decisions({}), [0, 1, 0])
  assert.deepEqual(decisions({ sampleKind: 0 }), [1, 1, 1])
  assert.deepEqual(decisions({ sampleKind: 2 }), [0, 0, 0])
  assert.deepEqual(decisions({ sampleKind: 2, removedCheck: 2 }), [0, 1, 0])
  assert.deepEqual(decisions({ sampleKind: 1, removedCheck: 2 }), [0, 0, 0])
})

test('beam polling distinguishes missed, filtered and late confirmations', () => {
  const id = 'beam-polling-deadline'
  const nominal = run(id)
  assert.deepEqual(nominal.traces.at(-1).points, [[80, 3]])
  assert.equal(nominal.value, 2)
  assert.equal(run(id, { debounce: 0 }).value, 1)
  assert.equal(run(id, { width: 5, debounce: 0 }).value, 0)
  assert.equal(run(id, { width: 15 }).value, 0)
  assert.equal(run(id, { period: 10 }).value, 1)
  assert.equal(run(id, { period: 10, onset: 21, width: 35 }).value, 1)
})

test('shooter calibration totals can reverse under different battery allocations', () => {
  const id = 'shooter-calibration-blocks'
  const uneven = run(id)
  assert.deepEqual(uneven.traces.slice(2).map(({ points }) => points[0]), [[20, 66], [80, 74]])
  assert.equal(uneven.value, -8)
  const equal = run(id, { aHigh: 50, bHigh: 50 })
  assert.deepEqual(equal.traces.slice(2).map(({ points }) => points[0]), [[50, 75], [50, 65]])
  for (const count of [10, 50, 90]) {
    assert.equal(run(id, { aHigh: count, bHigh: count }).value, 10)
  }
})

test('flywheel load affects one independent axis or the shared inertia', () => {
  const id = 'flywheel-axis-coupling'
  const baseline = run(id)
  assert.equal(baseline.value, 90)
  assert.equal(baseline.traces[1].points.at(-1)[1], 100)
  assert.equal(baseline.secondary.value, 95)
  const heavierSecond = run(id, { inertia2: 3 })
  assert.equal(heavierSecond.value, 90)
  assert.equal(heavierSecond.secondary.value, 96)
  const unloaded = run(id, { impulse: 0 })
  assert.equal(unloaded.value, 100)
  assert.equal(unloaded.secondary.value, 100)
})

test('definite integral rectangles show convergence and oriented bounds', () => {
  const id = 'definite-integral-rectangles'
  assert.equal(run(id).value, -0.5)
  assert.equal(run(id, { count: 16 }).value, -0.125)
  const forward = run(id, { start: 1, end: 2 })
  const reversed = run(id, { start: 2, end: 1 })
  assert.equal(forward.value, 0.375)
  assert.equal(reversed.value, -0.625)
  assert.match(forward.traces[1].label, /exactă: 0.5/)
  assert.match(reversed.traces[1].label, /exactă: -0.5/)
  assert.equal(run(id, { start: 1, end: 1 }).value, 0)
})

test('physics labs distinguish averages, projections, inertia and work', () => {
  const pwm = run('pwm-resistor-heating')
  assert.deepEqual(pwm.traces.map(({ points }) => points.at(-1)[1]), [12, 6])
  assert.equal(pwm.value, 2)
  assert.equal(run('pwm-resistor-heating', { duty: 100 }).value, 1)

  const torque = angle => run('lever-force-projection', { angle }).value
  assert.equal(torque(180), 0)
  assert.equal(torque(90), 1)
  assert.equal(torque(-90), -1)

  const energy = radius => run('rotor-mass-radius', { radius }).value
  assert.equal(energy(8), 4 * energy(4))

  const fast = run('lift-work-vs-power', { duration: 1 })
  const slow = run('lift-work-vs-power', { duration: 2 })
  assert.equal(fast.value, 2 * slow.value)
  assert.deepEqual(slow.traces.map(({ points }) => points.at(-1)[1]), [9.81, 9.81])
})

test('math labs expose finite-difference error, the mixed term and base rates', () => {
  assert.equal(run('derivative-secant-limit', { step: 0.25 }).value, 0.25)
  assert.equal(run('derivative-secant-limit', { step: 0.05 }).value, 0.05)

  assert.ok(run('jacobian-arm-local-error', { turn: 30 }).value > 1)
  assert.equal(run('jacobian-arm-local-error', { turn: 0 }).value, 0)

  assert.equal(run('hessian-mixed-area').value, 6)
  assert.equal(run('hessian-mixed-area', { heightChange: -3 }).value, -6)
  assert.equal(run('hessian-mixed-area', { widthChange: 0 }).value, 0)

  const alerts = run('sensor-base-rate')
  assert.deepEqual(alerts.traces.slice(2).map(({ points }) => points[0]), [[5, 450], [5, 950]])
  assert.equal(alerts.value, 100 * 450 / 1400)
  assert.ok(run('sensor-base-rate', { prevalence: 25 }).value > alerts.value)
})

test('gear and voltage divider labs separate ideal conversion from sensor loading', () => {
  const geared = run('gear-ratio-power')
  const overdrive = run('gear-ratio-power', { ratio: 0.5 })
  assert.equal(geared.value, 30)
  assert.equal(overdrive.value, 180)
  for (const result of [geared, overdrive]) {
    assert.ok(Math.abs(result.value * result.secondary.value - 27) < 1e-10)
  }

  const loaded = run('voltage-divider-loading')
  const highImpedance = run('voltage-divider-loading', { input: 100 })
  assert.equal(loaded.traces[0].points[0][1], 2.5)
  assert.equal(loaded.value, 5 / 3)
  assert.ok(highImpedance.value > loaded.value && highImpedance.value < 2.5)
})

test('Euler and projection labs cover instability and segment boundaries', () => {
  const stable = run('euler-decay-step')
  const unstable = run('euler-decay-step', { steps: 4 })
  assert.equal(stable.value, -0.5)
  assert.equal(unstable.value, -1.25)
  assert.ok(unstable.traces[1].points.at(-1)[1] > 1)
  assert.ok(unstable.traces[0].points.at(-1)[1] < 1)

  const interior = run('point-segment-projection', { pointX: 2, pointY: 1 })
  const pastEnd = run('point-segment-projection', { pointX: 9, pointY: 3 })
  const beforeStart = run('point-segment-projection', { pointX: -2, pointY: -1 })
  assert.equal(interior.value, 0)
  assert.equal(pastEnd.value, 3)
  assert.deepEqual(pastEnd.traces.at(-1).points, [[6, 3]])
  assert.deepEqual(beforeStart.traces.at(-1).points, [[0, 0]])
})

test('field triangle labs agree with exact 3-4-5 and right-angle cases', () => {
  const diagonal = run('field-right-triangle')
  assert.equal(diagonal.value, 150)
  assert.equal(diagonal.secondary.value, 72)
  assert.deepEqual(diagonal.secondary.traces[2].points, [[54, 0]])

  const right = run('field-triangle-cosines', { sideAB: 90, sideAC: 120, angle: 90 })
  assert.equal(right.value, diagonal.value)
  assert.equal(right.secondary.value, 5400)
  assert.ok(run('field-triangle-cosines', { angle: 120 }).value > run('field-triangle-cosines', { angle: 90 }).value)
})

test('area tests classify polygon interiors, true boundaries and exterior points', () => {
  const at = (shape, pointX, pointY) => run('point-in-polygon-areas', { shape, pointX, pointY })
  const verdict = (plot, expected) => assert.equal(plot.traces.at(-1).label, 'P: ' + expected)
  const inside = at(2, 4, 3)
  const boundary = at(2, 4, 0)
  const outside = at(2, 4, 7)
  verdict(inside, 'În interior')
  verdict(boundary, 'Pe contur')
  verdict(outside, 'În exterior')
  assert.equal(inside.value, 48)
  assert.equal(inside.secondary.value, 0)
  assert.equal(boundary.secondary.value, 0)
  assert.equal(outside.secondary.value, 8)
  verdict(at(1, 0, 0), 'Pe contur')
  verdict(at(2, 9, 0), 'În exterior')
  verdict(at(3, 1, 1), 'În interior')
  const concaveInterior = at(3, 1, 5)
  verdict(concaveInterior, 'În interior')
  assert.equal(concaveInterior.value, 36)
  verdict(at(3, 3, 5), 'Pe contur')
  verdict(at(3, 6, 5), 'În exterior')
})

test('Ceva laboratory draws convergence precisely when the product is one', () => {
  const skew = run('ceva-three-lines')
  assert.equal(skew.value, 2)
  assert.match(skew.traces.at(-1).label, /doar AD și BE/)
  const concurrent = run('ceva-three-lines', { f: 2 })
  assert.equal(concurrent.value, 1)
  assert.equal(concurrent.traces.at(-1).label, 'P: drepte concurente')
  assert.deepEqual(run('ceva-three-lines', { d: 2 }).traces.at(-1).points, [[7 / 3, 5 / 3]])
})

test('power of a point keeps its value as a secant rotates or misses the circle', () => {
  const radial = run('circle-point-power')
  assert.equal(radial.value, 16)
  assert.deepEqual(radial.traces.slice(-2).map(({ points }) => points[0]), [[-3, 0], [3, 0]])
  assert.equal(run('circle-point-power', { angle: 90 }).value, 16)
  assert.match(run('circle-point-power', { angle: 90 }).traces.at(-1).label, /ratează/)
  assert.equal(run('circle-point-power', { distance: 2 }).value, -5)
  assert.equal(run('circle-point-power', { distance: 3, angle: 90 }).value, 0)
})

test('CSV preserves point order and repeated x values for each plotted series', async () => {
  const { studyTraceCsv } = await import('../js/atlas-study-utils.mjs')
  assert.equal(studyTraceCsv([
    { label: 'prima', points: [[1, 7], [0, 9]] },
    { label: 'a "doua"', points: [[0, 2], [1, 3], [0, 4]] }
  ]), 'x,serie,y\n1,"prima",7\n0,"prima",9\n0,"a ""doua""",2\n1,"a ""doua""",3\n0,"a ""doua""",4')
})

test('study navigation preserves a valid team context across views and links', async () => {
  const { studyLibraryUrl, studyTeamId } = await import('../js/atlas-study-utils.mjs')
  assert.equal(studyLibraryUrl('labs', { entry: 'pwm', team: 42 }), '/study-library.html?view=labs&entry=pwm&team=42')
  assert.equal(studyLibraryUrl('formulas', { team: 'other' }), '/study-library.html?view=formulas')
  assert.equal(studyTeamId('9007199254740992'), null)
})

test('the six geometry formula cards open their matching constructions', () => {
  const pairs = new Map([
    ['triangle-leibniz', 'leibniz-centroid'], ['stewart-cevian', 'stewart-division'],
    ['ptolemy-cyclic', 'ptolemy-circle'], ['varignon-midpoint-quadrilateral', 'varignon-midpoints'],
    ['menelaus-collinearity', 'menelaus-signed-segments'], ['euler-line-triangle', 'euler-line-centers']
  ])
  for (const [formula, lab] of pairs) {
    assert.equal(formulas.find(entry => entry.id === formula).lab, lab)
    const experiment = byId(lab)
    const corners = experiment.controls.reduce((inputs, { key, min, initial, max }) =>
      inputs.flatMap(input => [min, initial, max].map(value => ({ ...input, [key]: value }))), [{}])
    for (const input of corners) {
      const plot = run(lab, input)
      validPlot(plot)
      assert.ok(plot.equalAxes)
      assert.ok(Object.values(plot.labels).flat().every(Number.isFinite))
      assert.ok(plot.measurements.every(([, value]) => typeof value === 'string' || Number.isFinite(value)))
    }
  }
})

test('Leibniz and Stewart produce the distances predicted by independent coordinate calculations', () => {
  const leibniz = (offsetX, offsetY) => run('leibniz-centroid', { offsetX, offsetY })
  const minimum = leibniz(0, 0)
  assert.deepEqual(minimum.labels['P = G'], [7 / 3, 4 / 3])
  for (const [dx, dy] of [[0, 0], [1, 0], [0, 1], [-6, 6]]) {
    const m = new Map(leibniz(dx, dy).measurements)
    assert.ok(Math.abs(m.get('Suma PA² + PB² + PC² (u²)') - (94 / 3 + 3 * (dx * dx + dy * dy))) < 1e-12)
    assert.equal(m.get('Diferența absolută (u²)'), 0)
  }
  for (const [position, expected] of [[0, 5], [100 / 3, Math.sqrt(17)], [50, 4], [100, 5]]) {
    const plot = run('stewart-division', { position })
    const m = new Map(plot.measurements)
    assert.ok(Math.abs(m.get('AD din Stewart (u)') - expected) < 1e-12)
    assert.equal(m.get('BD (u)') + m.get('DC (u)'), 6)
    assert.equal(m.get('Diferența absolută (u)'), 0)
  }
})

test('Ptolemy equality and Varignon area ratio reflect their actual point configurations', () => {
  const ptolemy = (angleB, angleC, radial) => new Map(run('ptolemy-circle', { angleB, angleC, radial }).measurements)
  for (const angleB of [45, 80, 115]) {
    for (const angleC of [165, 185, 220]) {
      assert.equal(ptolemy(angleB, angleC, 100).get('Diferența laturi − diagonale (u²)'), 0)
      for (const radial of [80, 120]) assert.ok(ptolemy(angleB, angleC, radial).get('Diferența laturi − diagonale (u²)') > 0)
    }
  }
  const plot = run('varignon-midpoints', { cornerX: 9, cornerY: 2 })
  assert.deepEqual(plot.labels.E, [4, 0])
  assert.deepEqual(plot.labels.F, [8.5, 2])
  assert.deepEqual(plot.labels.G, [5, 3])
  assert.deepEqual(plot.labels.H, [0.5, 1])
  const m = new Map(plot.measurements)
  assert.equal(m.get('EF (u)'), m.get('AC / 2 (u)'))
  assert.equal(m.get('FG (u)'), m.get('BD / 2 (u)'))
  assert.equal(m.get('Aria EFGH / aria ABCD'), 0.5)
})

test('Menelaus uses signed extensions and Euler displays independently constructed centers', () => {
  const plot = run('menelaus-signed-segments', { onBC: 2 / 3, onAB: -1 / 3 })
  const m = new Map(plot.measurements)
  assert.ok(m.get('AF orientat (u)') < 0 && m.get('FB orientat (u)') > 0)
  assert.ok(Math.abs(m.get('Produsul celor trei rapoarte') + 1) < 1e-12)
  const { D, E, F } = plot.labels
  assert.ok(Math.abs((E[0] - D[0]) * (F[1] - D[1]) - (E[1] - D[1]) * (F[0] - D[0])) < 1e-12)

  const right = run('euler-line-centers', { apexX: 0, heightScale: 1 })
  assert.deepEqual(right.labels.H, right.labels.B)
  assert.equal(right.labels.O[0], 4)
  assert.ok(Math.abs(right.labels.O[1] - right.labels.A[1] / 2) < 1e-12)
  assert.ok(Math.abs(new Map(right.measurements).get('GH / OG') - 2) < 1e-12)
  const equilateral = run('euler-line-centers', { apexX: 4, heightScale: 1 })
  assert.ok(equilateral.labels['O = G = H'])
  assert.equal(new Map(equilateral.measurements).get('GH / OG'), 'Nedefinit pentru centre coincidente')
})

test('study search includes examples, assumptions, notation and lab controls', async () => {
  const { buildStudySearchIndex, studyResultPage } = await import('../js/atlas-study-utils.mjs')
  const formulaIndex = buildStudySearchIndex(formulas, lessonCatalog)
  const experimentIndex = buildStudySearchIndex(experiments, lessonCatalog)
  const ids = (index, query, category) => studyResultPage(index, { query, category }).items.map(item => item.id)

  assert.deepEqual(ids(experimentIndex, 'RAZA RELATIV'), ['ptolemy-circle'])
  assert.ok(ids(formulaIndex, 'secanta', 'Geometrie de bază').includes('menelaus-collinearity'))
  assert.deepEqual(ids(formulaIndex, '3PG²'), ['triangle-leibniz'])
  assert.deepEqual(ids(formulaIndex, '3PG^2'), ['triangle-leibniz'])
  assert.equal(ids(formulaIndex, 'k_V')[0], 'feedforward')
  assert.deepEqual(ids(experimentIndex, 'RAZA RELATIV', 'Control modern'), [])

  const topical = [
    { id: 'detail-first', title: 'Dinamică', category: 'Control', nodes: [], example: 'Apare θ aici.' },
    { id: 'title-match', title: 'Theta', category: 'Control', nodes: [] }
  ]
  assert.deepEqual(ids(buildStudySearchIndex(topical, {}), 'θ'), ['title-match', 'detail-first'])
})

test('study pagination searches the full catalog and clamps out-of-range results', async () => {
  const { buildStudySearchIndex, studyResultPage } = await import('../js/atlas-study-utils.mjs')
  const index = buildStudySearchIndex(experiments, lessonCatalog)
  const first = studyResultPage(index)
  assert.equal(first.first, 1)
  assert.equal(first.last, 12)
  assert.equal(first.total, experiments.length)
  const all = Array.from({ length: first.pageCount }, (_, page) => studyResultPage(index, { page: page + 1 }))
    .flatMap(page => page.items)
  assert.deepEqual(all.map(x => x.id), experiments.map(x => x.id))
  const last = studyResultPage(index, { page: '99999' })
  assert.equal(last.current, first.pageCount)
  assert.equal(last.last, experiments.length)
  for (const page of ['-2', '2.5', '0', '9007199254740992']) assert.equal(studyResultPage(index, { page }).current, 1)
  assert.deepEqual(studyResultPage(index, { query: 'fărărezultate123', page: 10 }),
    { items: [], total: 0, current: 1, pageCount: 1, first: 0, last: 0 })
  assert.equal(studyResultPage(index, { query: 'exportă punctele', page: 2 }).total, 0)
})

test('the study detail and return URLs preserve Team, search, category and page', async () => {
  const { studyLibraryUrl } = await import('../js/atlas-study-utils.mjs')
  const view = 'labs'
  const state = { team: 42, query: '  rază × Δt  ', category: 'Geometrie de bază', page: '2' }
  for (const entry of ['ptolemy-circle', undefined]) {
    const url = new URL(studyLibraryUrl(view, { ...state, entry }), 'https://ftcprogrammingatlas.com')
    assert.equal(url.pathname, '/study-library.html')
    assert.deepEqual(Object.fromEntries(url.searchParams), {
      view, ...(entry ? { entry } : {}), team: '42', q: 'rază × Δt', category: 'Geometrie de bază', page: '2'
    })
  }
  assert.equal(studyLibraryUrl(view, { query: ' ', page: '1' }), '/study-library.html?view=labs')
})

test('flywheel energy plot reaches the theoretical stop at both ends of the control ranges', () => {
  for (const j of [0.002, 0.005, 0.02]) {
    for (const speed of [100, 150, 200]) {
      const plot = run('flywheel', { j, speed })
      const energy = j * speed ** 2 / 2
      const [curve, reference] = plot.traces
      assert.equal(plot.value, energy)
      assert.deepEqual(curve.points[0], [0, speed])
      assert.deepEqual(curve.points.at(-1), [energy, 0])
      assert.equal(reference.points[0][0], 9)
      assert.ok(Math.abs(reference.points[0][1] ** 2 - (speed ** 2 - 18 / j)) < 1e-9)
      for (let k = 1; k < curve.points.length; k++) {
        assert.ok(curve.points[k][0] > curve.points[k - 1][0])
        assert.ok(curve.points[k][1] < curve.points[k - 1][1])
      }
    }
  }
})

test('combined limits preserve PWM saturation, sampling deadlines and path constraints', () => {
  for (const desired of [1, 9, 15]) {
    for (const ref of [8, 12, 15]) {
      const { traces } = run('voltage-comp', { desired, ref })
      for (const [battery, supplied] of traces[1].points) {
        assert.ok(supplied <= battery && supplied <= desired)
        assert.equal(supplied, Math.min(battery, desired))
      }
    }
  }

  const polling = byId('beam-polling-deadline')
  const [p, onset, width, d] = polling.controls
  for (const period of [p.min, p.initial, p.max]) {
    for (const start of [onset.min, onset.initial, onset.max]) {
      for (const duration of [width.min, width.initial, width.max]) {
        for (const debounce of [d.min, d.initial, d.max]) {
          const plot = run(polling.id, { period, onset: start, width: duration, debounce })
          let stable = false
          let firstSample = 0
          let hadBlock = false
          let outcome = 0
          for (let time = 0; time <= 150; time += period) {
            const active = time >= start && time < start + duration
            if (active !== stable) {
              firstSample = time
              stable = active
            }
            if (time - firstSample < debounce) continue
            if (stable) hadBlock = true
            else if (hadBlock) {
              outcome = time <= 70 ? 1 : 2
              break
            }
          }
          assert.equal(plot.value, outcome, JSON.stringify({ period, start, duration, debounce }))
        }
      }
    }
  }

  for (const radius of [6, 12, 30]) {
    for (const lateralLimit of [12, 48, 96]) {
      for (const rotation of [0, 90, 180]) {
        const profile = run('path-speed-budget', { radius, lateralLimit, rotation })
        const [speed, ceiling] = profile.traces.map(trace => trace.points)
        assert.ok(speed.every(([, v], i) => v <= ceiling[i][1] + 1e-10))
        assert.ok(profile.secondary.traces[0].points.every(([, a]) => a <= lateralLimit + 1e-10))
        assert.ok(profile.extraCharts[0].traces[0].points.every(([, omega]) => omega <= 1.5 + 1e-10))
        for (let i = 1; i < speed.length; i++) {
          const [s0, v0] = speed[i - 1]
          const [s1, v1] = speed[i]
          assert.ok(Math.abs(v1 ** 2 - v0 ** 2) <= 48 * (s1 - s0) + 1e-10)
        }
      }
    }
  }
})

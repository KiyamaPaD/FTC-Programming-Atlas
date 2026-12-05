import assert from 'node:assert/strict'
import { test } from 'node:test'
import { makeCurve, measureCurve, curveCurvature, fitLine } from '../js/atlas-autonomy-lab.mjs'

function isClose(actual, expected, tolerance = 1e-10) {
  assert.ok(Math.abs(actual - expected) <= tolerance, actual + ' is not close to ' + expected)
}

test('the quadratic Bézier matches the construction, arc, and curvature in the lesson', () => {
  const curve = makeCurve('bezier')
  assert.deepEqual(curve.construction(0.5), [[3, 4], [9, 4]])
  assert.deepEqual(curve.point(0.5), [6, 4])
  isClose(curveCurvature(curve, 0.5), -2 / 9)
  const measurement = measureCurve(curve)
  isClose(measureCurve(curve, 1).total, 12)
  isClose(measureCurve(curve, 4).total, 2 * (Math.sqrt(18) + Math.sqrt(10)))
  assert.ok(measureCurve(curve, 8).total > measureCurve(curve, 4).total)
  const exact = (320 + 144 * Math.log(3)) / 32
  isClose(measurement.total, exact, 0.0001)
  isClose(measurement.distanceAt(0.5), measurement.total / 2)
  isClose(measurement.parameterAt(0), 0)
  isClose(measurement.parameterAt(1), 1)
})

test('half the parameter can cover only a quarter of the distance', () => {
  const curve = makeCurve('uneven')
  const measurement = measureCurve(curve)
  isClose(measurement.total, 12)
  isClose(measurement.distanceAt(0.5), 3)
  isClose(measurement.parameterAt(0.5), Math.SQRT1_2, 0.00001)
  assert.equal(curveCurvature(curve, 0), null)
})

test('the Hermite example keeps endpoint slopes and second derivatives zero on Y', () => {
  const curve = makeCurve('hermite')
  assert.deepEqual(curve.point(0), [0, 0])
  assert.deepEqual(curve.point(1), [12, 8])
  for (const endpoint of [0, 1]) {
    assert.deepEqual(curve.derivative(endpoint), [12, 0])
    isClose(curve.secondDerivative(endpoint)[1], 0)
  }
})

test('the displayed regression uses the same coefficients as the worked example', () => {
  const points = [[10, 0.8], [20, 1.5], [30, 1.8], [40, 2.5]]
  const { intercept, slope } = fitLine(points)
  isClose(intercept, 0.30)
  isClose(slope, 0.054)
  isClose(intercept + 30 * slope, 1.92)
  isClose(points.reduce((sum, [x, y]) => sum + (y - intercept - slope * x) ** 2, 0), 0.032)
  assert.equal(fitLine([[10, 0.8], [10, 1.5]]), null)
})

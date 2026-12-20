import { readAtlasLanguage } from './atlas-language.mjs?v=162'
const subdivisions = 512
const measurements = [[10, 0.8], [20, 1.5], [30, 1.8], [40, 2.5]]
const svgNamespace = 'http://www.w3.org/2000/svg'
const format = new Intl.NumberFormat(readAtlasLanguage() === 'en' ? 'en-GB' : 'ro-RO', { maximumFractionDigits: 3 })

function lerp(start, end, fraction) {
  return start + (end - start) * fraction
}

function lerpPoint(start, end, fraction) {
  return [
    lerp(start[0], end[0], fraction),
    lerp(start[1], end[1], fraction)
  ]
}

export function makeCurve(type, height = 8) {
  if (type === 'uneven') {
    return {
      point: u => [12 * u * u, 0],
      derivative: u => [24 * u, 0],
      secondDerivative: () => [24, 0]
    }
  }

  if (type === 'hermite') return makeHermiteShift('quintic')

  return makeQuadraticBezier([[0, 0], [6, height], [12, 0]])
}

export function makeHermiteShift(degree, endSecondDerivative = 0) {
  const displacement = 8
  if (degree === 'cubic') {
    return {
      point: u => [12 * u, displacement * u ** 2 * (3 - 2 * u)],
      derivative: u => [12, 6 * displacement * u * (1 - u)],
      secondDerivative: u => [0, 6 * displacement * (1 - 2 * u)]
    }
  }

  // The start value, both first derivatives and the initial second derivative of y are zero.
  const a = 10 * displacement + endSecondDerivative / 2
  const b = -15 * displacement - endSecondDerivative
  const c = 6 * displacement + endSecondDerivative / 2
  return {
    point: u => [12 * u, u ** 3 * (a + u * (b + u * c))],
    derivative: u => [12, u ** 2 * (3 * a + u * (4 * b + u * 5 * c))],
    secondDerivative: u => [0, u * (6 * a + u * (12 * b + u * 20 * c))]
  }
}

export function makeQuadraticBezier(control) {
  const [start, middle, end] = control
  const difference = (from, to) => from.map((value, axis) => to[axis] - value)
  const firstDifference = difference(start, middle)
  const secondDifference = difference(middle, end)
  const acceleration = difference(firstDifference, secondDifference).map(value => 2 * value)
  const construction = u => [lerpPoint(start, middle, u), lerpPoint(middle, end, u)]
  return {
    control,
    construction,
    point: u => lerpPoint(...construction(u), u),
    derivative: u => lerpPoint(firstDifference, secondDifference, u).map(value => 2 * value),
    secondDerivative: () => acceleration
  }
}

export function curveCurvature(curve, u) {
  const [dx, dy] = curve.derivative(u)
  const [ddx, ddy] = curve.secondDerivative(u)
  const norm = Math.hypot(dx, dy)
  return norm === 0 ? null : (dx * ddy - dy * ddx) / norm ** 3
}

export function measureCurve(curve, steps = subdivisions) {
  const samples = [curve.point(0)]
  const lengths = [0]
  for (let i = 1; i <= steps; i++) {
    const point = curve.point(i / steps)
    const previous = samples[i - 1]
    samples.push(point)
    lengths.push(lengths[i - 1] + Math.hypot(point[0] - previous[0], point[1] - previous[1]))
  }
  const total = lengths[steps]

  return {
    samples,
    total,
    distanceAt(u) {
      const lower = Math.floor(u * steps)
      const upper = Math.min(lower + 1, steps)
      return lerp(lengths[lower], lengths[upper], u * steps - lower)
    },
    parameterAt(fraction) {
      const target = fraction * total
      let low = 0
      let high = steps
      while (high - low > 1) {
        const middle = Math.floor((low + high) / 2)
        if (lengths[middle] < target) low = middle
        else high = middle
      }
      const interval = lengths[high] - lengths[low]
      return (low + (interval > 0 ? (target - lengths[low]) / interval : 0)) / steps
    }
  }
}

export function fitLine(points) {
  const meanX = points.reduce((sum, [x]) => sum + x, 0) / points.length
  const meanY = points.reduce((sum, [, y]) => sum + y, 0) / points.length
  let covariance = 0
  let spread = 0
  for (const [x, y] of points) {
    covariance += (x - meanX) * (y - meanY)
    spread += (x - meanX) ** 2
  }
  if (spread === 0) return null
  const slope = covariance / spread
  return { slope, intercept: meanY - slope * meanX }
}

function add(parent, tag, attributes, label = '') {
  const node = document.createElementNS(svgNamespace, tag)
  for (const [key, value] of Object.entries(attributes)) node.setAttribute(key, value)
  if (label) node.textContent = label
  parent.append(node)
}

function plotLine(chart, start, end, style) {
  add(chart, 'line', { x1: start[0], y1: start[1], x2: end[0], y2: end[1], class: style })
}

function plotPolyline(chart, points, style) {
  add(chart, 'polyline', { points: points.map(point => point.join(',')).join(' '), class: style })
}

function plotPoint(chart, point, radius, style) {
  add(chart, 'circle', { cx: point[0], cy: point[1], r: radius, class: style })
}

function plotLabel(chart, x, y, label, style = 'axis-label', anchor = 'start') {
  add(chart, 'text', { x, y, class: style, 'text-anchor': anchor }, label)
}

function mountLab() {
  const get = id => document.getElementById(id)
  const set = (id, value) => { get(id).textContent = value }
  const curveChart = get('curve-chart')
  const fitChart = get('fit-chart')
  const slider = get('progress')
  const height = get('control-height')
  const type = get('curve-type')
  const segments = get('arc-segments')
  const slopeInput = get('slope')
  const interceptInput = get('intercept')
  // Use the same scale for X and Y so tangents and curvature remain visually meaningful.
  const curvePoint = ([x, y]) => [104 + 24 * x, 220 - 24 * y]
  let curve
  let measured

  function refreshCurve() {
    const progress = Number(slider.value) / 100
    const arcParameter = measured.parameterAt(progress)
    const paramPoint = curvePoint(curve.point(progress))
    const arcPoint = curvePoint(curve.point(arcParameter))
    const curv = curveCurvature(curve, progress)
    const [dx, dy] = curve.derivative(progress)
    const norm = Math.hypot(dx, dy)

    set('progress-value', slider.value + '%')
    set('height-value', format.format(Number(height.value)) + ' in')
    set('total-arc', format.format(measured.total) + ' in')
    set('local-arc', format.format(measured.distanceAt(progress)) + ' in')
    set('arc-u', format.format(arcParameter))
    set('curvature', curv === null ? 'nedefinită' : format.format(curv) + ' in⁻¹')

    curveChart.replaceChildren()
    for (let i = 0; i <= 12; i += 2) {
      const [x] = curvePoint([i, 0])
      plotLine(curveChart, [x, 24], [x, 412], 'grid')
      plotLabel(curveChart, x, 430, String(i), 'axis-label', 'middle')
    }
    for (let i = -8; i <= 8; i += 2) {
      const [, y] = curvePoint([0, i])
      plotLine(curveChart, [86, y], [419, y], 'grid')
      plotLabel(curveChart, 80, y + 4, String(i), 'axis-label', 'end')
    }
    plotLabel(curveChart, 434, 425, 'x (in)')
    plotLabel(curveChart, 31, 21, 'y (in)')
    if (curve.control) {
      const control = curve.control.map(curvePoint)
      plotPolyline(curveChart, control, 'construction')
      const interpolated = curve.construction(progress).map(curvePoint)
      plotPolyline(curveChart, interpolated, 'construction')
      interpolated.forEach(point => plotPoint(curveChart, point, 4, 'construction-point'))
      control.forEach((point, i) => {
        plotPoint(curveChart, point, 4, 'construction-point')
        plotLabel(curveChart, point[0] + 10, point[1] + 15, 'P' + i, 'point-label')
      })
    }
    const chordPoints = measured.samples.map(curvePoint)
    plotPolyline(curveChart, chordPoints, 'shape')
    if (chordPoints.length <= 33) {
      chordPoints.forEach(point => plotPoint(curveChart, point, 3, 'construction-point'))
    }
    if (norm > 0) {
      const offsetX = 34 * dx / norm
      const offsetY = -34 * dy / norm
      plotLine(curveChart, [paramPoint[0] - offsetX, paramPoint[1] - offsetY],
        [paramPoint[0] + offsetX, paramPoint[1] + offsetY], 'tangent')
    }
    plotPoint(curveChart, paramPoint, 6, 'param-marker')
    plotPoint(curveChart, arcPoint, 9, 'arc-marker')
  }

  function changeCurve() {
    curve = makeCurve(type.value, Number(height.value))
    measured = measureCurve(curve, Number(segments.value))
    get('control-label').hidden = type.value !== 'bezier'
    refreshCurve()
  }

  function drawFit() {
    const slope = Number(slopeInput.value)
    const intercept = Number(interceptInput.value)
    const predict = x => intercept + slope * x
    const squaredError = measurements.reduce((sum, [x, y]) => sum + (y - predict(x)) ** 2, 0)
    const placement = ([x, y]) => [64 + 9.4 * x, 273 - 53 * y]

    set('slope-value', format.format(slope) + ' V/(in/s)')
    set('intercept-value', format.format(intercept) + ' V')
    set('squared-error', format.format(squaredError) + ' V²')
    set('predicted-voltage', format.format(predict(30)) + ' V')

    fitChart.replaceChildren()
    for (let v = 0; v <= 40; v += 10) {
      const [x] = placement([v, 0])
      plotLine(fitChart, [x, 20], [x, 273], 'grid')
      plotLabel(fitChart, x, 293, String(v), 'axis-label', 'middle')
    }
    for (let voltage = 0; voltage <= 4; voltage++) {
      const [, y] = placement([0, voltage])
      plotLine(fitChart, [64, y], [487, y], 'grid')
      plotLabel(fitChart, 56, y + 4, String(voltage), 'axis-label', 'end')
    }
    plotLabel(fitChart, 487, 311, 'Viteză (in/s)', 'axis-label', 'end')
    plotLabel(fitChart, 12, 17, 'Tensiune (V)')
    plotLine(fitChart, placement([0, predict(0)]), placement([45, predict(45)]), 'shape')
    for (const [x, y] of measurements) {
      plotLine(fitChart, placement([x, y]), placement([x, predict(x)]), 'residual')
      plotPoint(fitChart, placement([x, y]), 5, 'measured')
    }
  }

  slider.addEventListener('input', refreshCurve)
  type.addEventListener('change', changeCurve)
  segments.addEventListener('change', changeCurve)
  height.addEventListener('input', changeCurve)
  slopeInput.addEventListener('input', drawFit)
  interceptInput.addEventListener('input', drawFit)
  get('best-fit').addEventListener('click', () => {
    const { slope, intercept } = fitLine(measurements)
    slopeInput.value = slope.toFixed(3)
    interceptInput.value = intercept.toFixed(2)
    drawFit()
  })
  changeCurve()
  drawFit()
}

if (typeof document !== 'undefined' && document.getElementById('curve-chart')) mountLab()

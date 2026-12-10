import { curveCurvature, fitLine, makeCurve, makeHermiteShift, makeQuadraticBezier } from './atlas-autonomy-lab.mjs?v=217'
import { geometryExperiments } from './atlas-geometry-experiments.mjs?v=225'

const slider = (key, label, min, max, step, initial) => ({ key, label, min, max, step, initial })
const trace = (label, points) => ({ label, points })
const series = (length, count, value) =>
  Array.from({ length: count + 1 }, (_, index) => {
    const x = length * index / count
    return [x, value(x)]
  })
const clip = (value, limit) => Math.min(limit, Math.max(-limit, value))

const lab = (id, category, title, objective, model, controls, instruction, interpretation, limits, questions, nodes, simulate) =>
  ({ id, category, title, objective, model, controls, instruction, interpretation, limits, questions, nodes, simulate })

function pidResponse({ kp, ki, kd, limit, anti }, method) {
  const dt = 0.01
  let velocity = 0
  let integralOutput = 0
  const samples = []
  for (let k = 0; k <= 800; k++) {
    const t = k * dt
    const target = t < 0.5 ? 0 : t < 3.5 ? 1.6 : 0.65
    const error = target - velocity
    const derivative = k ? -(velocity - samples[k - 1].velocity) / dt : 0
    const raw = kp * error + integralOutput + kd * derivative
    const output = clip(raw, limit)
    samples.push({ t, target, velocity, output })
    const increment = dt * ki * error
    if (method === 'back') {
      integralOutput += increment + dt * anti * (output - raw)
    } else if (method === 'clamp') {
      integralOutput = clip(integralOutput + increment, limit)
    } else if (method === 'conditional') {
      const pushesIntoSaturation = (raw - output) * increment > 0
      if (!pushesIntoSaturation) integralOutput += increment
    } else {
      integralOutput += increment
    }
    velocity += dt * (output - velocity) / 0.45
  }
  return samples
}

function noise(index) {
  return 0.6 * Math.sin(index * 2.71) + 0.4 * Math.sin(index * 1.37)
}

function flywheelRecovery({ drop, kp, on, off, tau }) {
  const target = 1500
  const speedAtFullPower = 2000
  const feedforward = target / speedAtFullPower
  const dt = 0.02
  const decay = Math.exp(-dt / tau)
  let baseline = target
  let boosted = target
  let enabled = false
  let previousBase = feedforward
  let previousBoost = feedforward
  const baselineSpeed = []
  const boostedSpeed = []
  const baselineDuty = []
  const boostedDuty = []

  for (let k = 0; k <= 150; k++) {
    const t = k * dt
    if (k === 50) {
      baselineSpeed.push([t, baseline])
      boostedSpeed.push([t, boosted])
      baseline -= drop
      boosted -= drop
    }

    const error = target - boosted
    enabled = enabled ? error > off : error > on
    const baseDuty = Math.max(0, Math.min(1, feedforward + kp * (target - baseline)))
    const boostDuty = enabled ? 1 : Math.max(0, Math.min(1, feedforward + kp * error))
    baselineSpeed.push([t, baseline])
    boostedSpeed.push([t, boosted])
    baselineDuty.push([t, previousBase], [t, baseDuty])
    boostedDuty.push([t, previousBoost], [t, boostDuty])
    previousBase = baseDuty
    previousBoost = boostDuty

    // Exact first-order update while the duty is held for one sample.
    baseline = decay * baseline + (1 - decay) * speedAtFullPower * baseDuty
    boosted = decay * boosted + (1 - decay) * speedAtFullPower * boostDuty
  }

  return { x: 'Timp (s)', y: 'Viteză (TPS)', traces: [
    trace('Țintă', [[0, target], [3, target]]),
    trace('P + F', baselineSpeed),
    trace('P + F cu boost', boostedSpeed)
  ], secondary: { x: 'Timp (s)', y: 'Duty aplicat', traces: [
    trace('P + F', baselineDuty),
    trace('P + F cu boost', boostedDuty)
  ] } }
}

function piPolePlacement({ slow, fast, weight }) {
  const timeConstant = 0.5
  const motorGain = 2
  const kp = (timeConstant * (slow + fast) - 1) / motorGain
  const ki = timeConstant * slow * fast / motorGain
  const runs = [['PI', 0], ['PI cu feedforward', weight]].map(([label, feedforwardWeight]) => {
    const initialSlope = (motorGain * kp + feedforwardWeight) / timeConstant
    const a = (initialSlope - fast) / (fast - slow)
    const b = -1 - a
    const speed = t => 1 + a * Math.exp(-slow * t) + b * Math.exp(-fast * t)
    const slope = t => -slow * a * Math.exp(-slow * t) - fast * b * Math.exp(-fast * t)
    return {
      label,
      speed: series(6, 480, speed),
      voltage: series(6, 480, t => (timeConstant * slope(t) + speed(t)) / motorGain)
    }
  })
  return {
    x: 'Timp (s)',
    y: 'Viteză normalizată',
    traces: [trace('Referință', [[0, 1], [6, 1]]), ...runs.map(run => trace(run.label, run.speed))],
    summary: 'Depășirea eșantionată la PI cu feedforward (%)',
    value: 100 * Math.max(0, ...runs[1].speed.map(([, speed]) => speed - 1)),
    secondary: {
      x: 'Timp (s)',
      y: 'Tensiune cerută (V)',
      traces: runs.map(run => trace(run.label, run.voltage)),
      summary: 'Kₚ = ' + Number(kp.toFixed(5)) + '  |  Kᵢ',
      value: ki
    }
  }
}

function sampledPiRun(stepSeconds) {
  // T = 0.5 s, g = 2, Kp = 1 and Ki = 2. Motor command is held for one step.
  const a = Math.exp(-2 * stepSeconds)
  const b = -2 * Math.expm1(-2 * stepSeconds)
  const speedCoefficient = a - b
  const integralCoefficient = 2 * b
  const sum = speedCoefficient + 1
  const product = speedCoefficient + stepSeconds * integralCoefficient
  const discriminant = sum ** 2 - 4 * product
  const offset = Math.sqrt(Math.abs(discriminant)) / 2
  const poles = discriminant >= 0
    ? [[sum / 2 + offset, 0], [sum / 2 - offset, 0]]
    : [[sum / 2, offset], [sum / 2, -offset]]

  let speed = -1
  let integral = 0
  const points = []
  for (let k = 0; k <= Math.floor(8 / stepSeconds); k++) {
    points.push([k * stepSeconds, speed])
    const nextSpeed = speedCoefficient * speed + integralCoefficient * integral
    integral -= stepSeconds * speed
    speed = nextSpeed
  }
  return { points, poles }
}

function motorIdentification({ sampleMs, validationTau }) {
  const gain = (800 - 400) / (4 - 2)
  const step = sampleMs / 1000
  const response = (time, initial, delta, tau) => initial - delta * Math.expm1(-time / tau)
  const calibration = series(12 * step, 12, time => response(time, 400, 400, 0.4))
  const threshold = 400 - 400 * Math.expm1(-1)
  const crossing = calibration.findIndex(([, speed]) => speed >= threshold)
  const [beforeTime, beforeSpeed] = calibration[crossing - 1]
  const [afterTime, afterSpeed] = calibration[crossing]
  const fittedTau = beforeTime + (afterTime - beforeTime) * (threshold - beforeSpeed) / (afterSpeed - beforeSpeed)
  const delta = gain * (4.5 - 3)
  const predicted = series(2, 40, time => response(time, 600, delta, fittedTau))
  const validation = series(2, 40, time => response(time, 600, delta, validationTau))
  const residuals = validation.map(([time, speed], i) => [time, speed - predicted[i][1]])
  const rmse = Math.sqrt(residuals.reduce((sum, [, error]) => sum + error ** 2, 0) / residuals.length)
  return {
    x: 'Timp după treaptă (s)', y: 'Viteză (TPS)',
    traces: [trace('Predicție', predicted), { ...trace('Probe de validare sintetice', validation), dots: true }],
    summary: 'T estimat din calibrare (s)', value: fittedTau,
    secondary: { x: 'Timp după treaptă (s)', y: 'Reziduu (TPS)',
      traces: [trace('Măsurat sintetic minus prezis', residuals)], summary: 'RMSE în primele 2 s (TPS)', value: rmse }
  }
}

export const experiments = [
  ...geometryExperiments,
  lab('gear-ratio-power', 'Fizică și hardware', 'Ce câștigă și ce pierde un reductor ideal?',
    'Schimbă raportul și urmărește simultan viteza, cuplul și puterea la ieșire.',
    String.raw`g=\frac{N_{\mathrm{out}}}{N_{\mathrm{in}}},\qquad \omega_{\mathrm{out}}=\frac{\omega_{\mathrm{in}}}{g},\qquad \tau_{\mathrm{out}}=g\tau_{\mathrm{in}}`,
    [slider('ratio', 'Raport g', 0.5, 5, 0.25, 3),
      slider('speed', 'Viteză la intrare (rad/s)', 20, 120, 10, 90),
      slider('torque', 'Cuplu la intrare (N·m)', 0.1, 1, 0.1, 0.3)],
    'N este numărul de dinți. Indicii in și out desemnează intrarea și ieșirea. Pentru o pereche de roți cu 20 și 60 de dinți, g = 3. Simbolul ω este modulul vitezei unghiulare, iar τ este modulul cuplului. Urmărește marcajele pentru raportul ales.',
    'Într-un interval dat trece același număr de dinți prin punctul de contact. O ieșire cu de trei ori mai mulți dinți face astfel o treime din rotații. În modelul fără pierderi, puterea mecanică P = τω rămâne egală la intrare și ieșire, deci cuplul se multiplică de trei ori.',
    'O singură pereche ideală de roți dințate, în regim staționar. Pentru roți dințate exterioare, sensurile de rotație sunt opuse. Graficele arată modulele și presupun aceeași viteză și același cuplu la intrare când schimbi raportul.',
    ['Ce se întâmplă cu ieșirea la g = 0,5?', 'Dacă viteza la ieșire se înjumătățește datorită raportului, ce se întâmplă cu cuplul?'], [999521, 999485],
    ({ ratio, speed, torque }) => {
      const curve = fn => series(4.5, 36, x => fn(x + 0.5)).map(([x, y]) => [x + 0.5, y])
      const speedAt = g => speed / g
      const torqueAt = g => torque * g
      return { x: 'Raport g', y: 'Viteză la ieșire (rad/s)', traces: [
        trace('Viteza pentru fiecare raport', curve(speedAt)),
        { ...trace('Viteza la raportul selectat', [[ratio, speedAt(ratio)]]), dots: true }
      ], summary: 'Viteză la raportul selectat (rad/s)', value: speedAt(ratio),
      secondary: { x: 'Raport g', y: 'Cuplu la ieșire (N·m)', traces: [
        trace('Cuplul pentru fiecare raport', curve(torqueAt)),
        { ...trace('Cuplul la raportul selectat', [[ratio, torqueAt(ratio)]]), dots: true }
      ], summary: 'Cuplu la raportul selectat (N·m)', value: torqueAt(ratio) } }
    }),
  lab('voltage-divider-loading', 'Fizică și hardware', 'Când aparatul de măsură schimbă tensiunea?',
    'Compară tensiunea unui divizor fără sarcină cu tensiunea citită de o intrare cu rezistență finită.',
    String.raw`R_{\mathrm{jos}}=\frac{R_2R_{\mathrm{in}}}{R_2+R_{\mathrm{in}}},\qquad V_{\mathrm{out}}=V_s\frac{R_{\mathrm{jos}}}{R_1+R_{\mathrm{jos}}}`,
    [slider('upper', 'Rezistența de sus R₁ (kΩ)', 1, 30, 1, 10),
      slider('lower', 'Rezistența de jos R₂ (kΩ)', 1, 30, 1, 10),
      slider('input', 'Rezistența intrării Rᵢₙ (kΩ)', 1, 100, 1, 10)],
    'R₁ leagă sursa de punctul de măsură. R₂ și intrarea Rᵢₙ leagă acel punct la masă. Vₛ = 5 V este o sursă ipotetică. Vout este tensiunea punctului față de masă.',
    'Curentul se poate împărți între R₂ și intrare, pentru că au aceeași tensiune între borne. Din I = V/R, curenții se adună, deci 1/Rjos = 1/R₂ + 1/Rᵢₙ. Acum R₁ și Rjos sunt în serie, iar legea lui Ohm dă raportul tensiunilor.',
    'Model continuu cu sursă ideală și intrare rezistivă. O intrare reală poate avea și efecte dinamice, de exemplu la eșantionare. Valorile sunt pentru simulare.',
    ['De ce divizorul inițial arată 2,5 V fără sarcină și circa 1,67 V cu o intrare de 10 kΩ?', 'Ce valoare urmărește graficul când Rᵢₙ crește mult?'], [999681, 999526],
    ({ upper, lower, input }) => {
      const unloaded = 5 * lower / (upper + lower)
      const loaded = resistance => {
        const parallel = lower * resistance / (lower + resistance)
        return 5 * parallel / (upper + parallel)
      }
      return { x: 'Rezistența de intrare (kΩ)', y: 'Tensiune la ieșire (V)', traces: [
        trace('Fără sarcină', [[1, unloaded], [100, unloaded]]),
        trace('Cu intrarea conectată', series(99, 99, x => loaded(x + 1)).map(([x, y]) => [x + 1, y])),
        { ...trace('Intrarea selectată', [[input, loaded(input)]]), dots: true }
      ], summary: 'Tensiune cu intrarea selectată (V)', value: loaded(input) }
    }),
  lab('pwm-resistor-heating', 'Fizică și hardware', 'Aceeași tensiune medie, altă încălzire',
    'Compară un rezistor alimentat în impulsuri cu același rezistor la tensiunea medie constantă.',
    String.raw`\overline P_{\mathrm{PWM}}=D\,\frac{V^2}{R},\qquad P_{\mathrm{constant}}=\frac{(DV)^2}{R}`,
    [slider('duty', 'Fracțiune ON D (%)', 10, 100, 5, 50),
      slider('voltage', 'Tensiunea impulsului V (V)', 4, 14, 1, 12),
      slider('resistance', 'Rezistența R (Ω)', 2, 20, 1, 6)],
    'D este partea din perioadă în care impulsul e pornit. P este puterea termică, în wați. Pornește de la D = 50%. Ambele alimentări au media de 6 V. Prezice care încălzește mai mult.',
    'Într-un rezistor, din U = RI și P = UI rezultă P = U²/R. Aplică pătratul înainte de mediere. La valorile inițiale, impulsurile disipă în medie 12 W, iar tensiunea constantă de 6 V disipează 6 W.',
    'Rezistor ideal, R constantă și impulsuri între 0 V și V. Graficul cumulează energia dintr-un interval de o secundă pentru fiecare duty cycle. Temperatura și curentul dintr-un motor inductiv cer alte modele.',
    ['La ce duty cycle se întâlnesc curbele în domeniul afișat?', 'La D = 25%, de câte ori diferă cele două puteri?'], [999681, 999680],
    ({ duty, voltage, resistance }) => {
      const fraction = duty / 100
      const onPower = voltage ** 2 / resistance
      const pwmPower = onPower * fraction
      const constantPower = onPower * fraction ** 2
      return { x: 'Timp (s)', y: 'Energie termică (J)', traces: [
        trace('Alimentare PWM · medie pe perioade', [[0, 0], [1, pwmPower]]),
        trace('Alimentare constantă la tensiunea medie', [[0, 0], [1, constantPower]])
      ], summary: 'Putere medie PWM / putere constantă', value: pwmPower / constantPower }
    }),
  lab('lever-force-projection', 'Fizică și hardware', 'Aceeași forță pe braț, alt cuplu',
    'Află de ce o forță îndreptată spre ax poate avea cuplu zero chiar când este mare.',
    String.raw`\tau=rF\sin\varphi`,
    [slider('arm', 'Distanța de la ax r (cm)', 2, 20, 1, 10),
      slider('force', 'Mărimea forței F (N)', 2, 20, 1, 10),
      slider('angle', 'Unghiul orientat φ (°)', -180, 180, 15, 30)],
    'Imaginează-ți brațul orizontal spre dreapta. Unghiul φ se măsoară de la braț către forță. Testează 0°, 90°, 180° și −90°. τ este momentul forței în jurul axului, în N·m.',
    'Descompune forța într-o componentă paralelă și una perpendiculară. Componenta paralelă trece prin ax. Cea perpendiculară are mărimea cu semn F sin φ. La 10 cm și 10 N, o forță perpendiculară dă 1 N·m, iar una la 30° dă 0,5 N·m.',
    'Model la un singur instant, cu forța în plan și ax perpendicular pe plan. Semnul pozitiv indică sensul antiorar. Formula folosește r în metri.',
    ['Aceeași forță la 30° și 150° produce același moment?', 'Unde s-ar afla punctul de aplicare pentru jumătate din cuplu la același unghi?'], [999521, 999473, 999680],
    ({ arm, force, angle }) => {
      const moment = degrees => (Math.abs(degrees) % 180 === 0 ? 0 : arm / 100 * force * Math.sin(degrees * Math.PI / 180))
      return { x: 'Unghi orientat (°)', y: 'Cuplu (N·m)', traces: [
        trace('Cuplu în funcție de unghi', series(360, 48, degrees => moment(degrees - 180)).map(([x, y]) => [x - 180, y])),
        { ...trace('Unghi selectat', [[angle, moment(angle)]]), dots: true }
      ], summary: 'Cuplul la unghiul selectat (N·m)', value: moment(angle) }
    }),
  lab('rotor-mass-radius', 'Fizică și hardware', 'Aceeași masă, altă inerție',
    'Mută aceeași masă radial și compară energia stocată la o viteză unghiulară fixă.',
    String.raw`J=mr^2,\qquad E=\frac12 m(r\omega)^2=\frac12 J\omega^2`,
    [slider('mass', 'Masă totală m (g)', 50, 500, 50, 200),
      slider('radius', 'Distanță față de ax r (cm)', 2, 12, 1, 8),
      slider('speed', 'Viteză unghiulară ω (rad/s)', 10, 100, 10, 50)],
    'Compară 4 cm cu 8 cm la aceeași masă și aceeași viteză unghiulară. J este inerția față de ax, în kg·m², iar E este energia de rotație, în jouli.',
    'La aceeași viteză unghiulară, o masă de două ori mai departe de ax are viteză liniară dublă. Energia este proporțională cu pătratul vitezei. De aceea la 8 cm obții de patru ori cât la 4 cm.',
    'Masa este împărțită în două puncte identice la aceeași rază, pe părți opuse ale axului. Suportul nu are masă în model. Un disc real distribuie masa pe mai multe raze.',
    ['Ce se schimbă dacă dublezi masa la rază și viteză fixă?', 'Cum schimbi ω ca să păstrezi E când dublezi r?'], [999521],
    ({ mass, radius, speed }) => {
      const energy = cm => 0.5 * (mass / 1000) * (cm / 100 * speed) ** 2
      return { x: 'Rază (cm)', y: 'Energie de rotație (J)', traces: [
        trace('Energie pentru masa aleasă', series(12, 48, energy)),
        { ...trace('Raza selectată', [[radius, energy(radius)]]), dots: true }
      ], summary: 'Energie la raza selectată (J)', value: energy(radius) }
    }),
  lab('lift-work-vs-power', 'Fizică și hardware', 'Aceeași ridicare, altă putere',
    'Compară două ridicări ideale ale aceleiași sarcini, pe aceeași înălțime, în durate diferite.',
    String.raw`W=mgh,\qquad \overline P=\frac{W}{T}`,
    [slider('mass', 'Sarcina m (kg)', 0.5, 4, 0.5, 2),
      slider('height', 'Înălțime h (m)', 0.1, 0.8, 0.1, 0.5),
      slider('duration', 'Durata ridicării rapide T (s)', 0.5, 3, 0.5, 1)],
    'W este lucrul mecanic în jouli, m masa, g accelerația gravitațională, iar h urcarea verticală. P medie, măsurată în wați, arată aceeași energie împărțită la durata ridicării. Compară cu o ridicare în 2T.',
    'Greutatea este mg, iar deplasarea verticală este h. Produsul dă lucrul mecanic împotriva greutății. Dacă înjumătățești timpul, aceeași energie se transferă de două ori mai repede, în medie.',
    'Model idealizat cu g = 9,81 m/s². Graficul arată un ritm constant al transferului de energie. Puterea electrică la borne depinde de pierderi și de evoluția mișcării.',
    ['Care curbă ajunge prima la aceeași energie totală?', 'Ce se întâmplă cu puterea medie dacă dublezi atât înălțimea, cât și durata?'], [999681, 999507],
    ({ mass, height, duration }) => {
      const work = mass * 9.81 * height
      return { x: 'Timp (s)', y: 'Lucru mecanic acumulat (J)', traces: [
        trace('Ridicare în T', [[0, 0], [duration, work], [2 * duration, work]]),
        trace('Ridicare în 2T', [[0, 0], [2 * duration, work]])
      ], summary: 'Puterea mecanică medie la ridicarea în T (W)', value: work / duration }
    }),
  lab('pwm', 'Fizică și hardware', 'PWM și duty cycle',
    'Separă nivelul impulsului de valoarea sa medie.',
    String.raw`U(t)\in\{0,V\},\qquad \bar U=DV`,
    [slider('duty', 'Duty cycle (%)', 5, 95, 1, 40), slider('voltage', 'Baterie (V)', 8, 15, 0.1, 12)],
    'Ține bateria la 12 V și dublează duty cycle-ul de la 25% la 50%.',
    'Linia mediei se dublează. Vârfurile impulsurilor rămân la tensiunea bateriei.',
    'Impulsuri unipolare ideale. Curentul motorului depinde de inductanță, sarcină și felul în care comută puntea.',
    ['Care este media la 10 V și 30%?', 'Ce se modifică pe grafic când schimbi numai bateria?'], [999473, 999528, 999680],
    ({ duty, voltage }) => {
      const fraction = duty / 100
      const points = [[0, 0], [0, voltage]]
      for (let t = 0; t < 3; t++) {
        points.push([t + fraction, voltage], [t + fraction, 0], [t + 1, 0])
        if (t < 2) points.push([t + 1, voltage])
      }
      return { x: 'Perioade', y: 'Tensiune (V)', traces: [trace('Impuls', points), trace('Medie', [[0, voltage * fraction], [3, voltage * fraction]])] }
    }),
  lab('rl', 'Fizică și hardware', 'Bobină și circuit RL',
    'Observă cum inductanța modifică viteza de creștere a curentului.',
    String.raw`I(t)=\tfrac VR(1-e^{-Rt/L})`,
    [slider('r', 'Rezistență (Ω)', 0.5, 5, 0.1, 2), slider('l', 'Inductanță (H)', 0.05, 0.5, 0.01, 0.2), slider('v', 'Treaptă (V)', 2, 14, 0.1, 12)],
    'Dublează L, păstrând R și V. Compară curentul la 0,1 s și linia de regim permanent.',
    'L mai mare amână atingerea regimului permanent. Valoarea de regim permanent depinde de V/R.',
    'Componente ideale, treaptă constantă și curent inițial nul. Valorile sunt ipotetice.',
    ['De ce începe graficul la zero?', 'Cu cât se modifică limita curentului dacă dublezi R?'], [999473, 999557, 999683],
    ({ r, l, v }) => ({ x: 'Timp (s)', y: 'Curent (A)', traces: [
      trace('Curent', series(2, 300, t => v / r * -Math.expm1(-r * t / l))), trace('Regim permanent', [[0, v / r], [2, v / r]])] })),
  lab('back-emf', 'Fizică și hardware', 'Back EMF și cuplu',
    'Leagă creșterea vitezei de curentul și cuplul disponibile la tensiune fixă.',
    String.raw`I=(V-k_e\omega)/R,\qquad \tau=k_t I`,
    [slider('v', 'Tensiune (V)', 4, 14, 0.1, 12), slider('r', 'Rezistență (Ω)', 1, 5, 0.1, 2)],
    'Compară viteza la curent zero și curentul la viteză zero pentru două tensiuni.',
    'Pentru același V, cu cât Back EMF este mai mare, cu atât rămâne mai puțină tensiune pe rezistență.',
    'Regim electric staționar, kₑ = 0,04 V·s/rad și kₜ = 0,04 N·m/A, ipotetice. Scala verticală arată curentul, care se convertește în cuplu prin kₜ. Curentul negativ presupune un circuit care acceptă acest regim.',
    ['La ce viteză se obține I = 0 pentru V = 8 V?', 'Ce cuplu corespunde unui curent de 3 A?'], [999473, 999521, 999557, 999683],
    ({ r, v }) => ({ x: 'Viteză (rad/s)', y: 'Curent (A)', traces: [trace('Curent', series(350, 50, speed => (v - 0.04 * speed) / r))] })),
  lab('sag', 'Fizică și hardware', 'Voltage sag și sarcini multiple',
    'Calculează contribuția curentului total la tensiunea disponibilă.',
    String.raw`V=V_0-R_{\mathrm{int}}(I_1+I_2)`,
    [slider('v', 'Tensiune în gol (V)', 10, 14, 0.1, 12.5), slider('r', 'Rezistență internă (Ω)', 0.01, 0.18, 0.01, 0.08), slider('i1', 'Prima sarcină (A)', 0, 25, 1, 10), slider('i2', 'A doua sarcină (A)', 0, 25, 1, 10)],
    'Aplică două sarcini suprapuse. Compară platoul când funcționează una singură cu intervalul în care funcționează ambele.',
    'Cea mai mare cădere apare în fereastra în care se adună curenții.',
    'Model static cu sarcini de curent constante. Bateria și cablurile reale au răspuns termic și dinamic.',
    ['Cât scade tensiunea pentru 20 A la 0,08 Ω?', 'Poate măsurarea în gol să stabilească singură rezistența internă?'], [999490, 999526],
    ({ v, r, i1, i2 }) => ({ x: 'Timp (s)', y: 'Tensiune (V)', traces: [
      trace('În gol', [[0, v], [4, v]]), trace('La borne', [[0, v], [1, v], [1, v-r*i1], [1.5, v-r*i1], [1.5, v-r*(i1+i2)], [2, v-r*(i1+i2)], [2, v-r*i2], [3, v-r*i2], [3, v], [4, v]])] })),
  lab('flywheel', 'Fizică și hardware', 'Energia flywheel-ului și căderea de viteză',
    'Izolează efectul inerției pentru o pierdere dată de energie.',
    String.raw`\omega_f=\sqrt{\omega_i^2-2\Delta E/J}`,
    [slider('j', 'Inerție (kg·m²)', 0.002, 0.02, 0.001, 0.005), slider('speed', 'Viteză inițială (rad/s)', 100, 200, 1, 100)],
    'Crește inerția și urmărește viteza finală la o pierdere de 9 J.',
    'La aceeași viteză inițială, inerția mai mare înseamnă o fracție mai mică de energie pierdută pentru același ΔE.',
    'Model idealizat pentru un puls de sarcină. Curba se oprește la energia inițială disponibilă. Motorul și frecarea sunt excluse în timpul pulsului.',
    ['Ce se întâmplă dacă pierderea cerută depășește energia inițială?', 'De ce crește și timpul de accelerare sub același cuplu?'], [999521, 999508],
    ({ j, speed }) => {
      const energy = j * speed ** 2 / 2
      const speedAfterFraction = fraction => speed * Math.sqrt(1 - fraction)
      return {
        x: 'Energie extrasă (J)', y: 'Viteză finală (rad/s)',
        traces: [
          trace('Viteză', series(1, 120, speedAfterFraction).map(([fraction, value]) => [fraction * energy, value])),
          { ...trace('Probă la o pierdere de 9 J', [[9, speedAfterFraction(9 / energy)]]), dots: true }
        ],
        summary: 'Energie inițială disponibilă (J)', value: energy
      }
    }),
  lab('adc', 'Fizică și hardware', 'ADC și cuantizare',
    'Vezi când două tensiuni distincte intră în același interval de cuantizare.',
    String.raw`c=\min(2^N-1,\lfloor 2^N U/V_{\mathrm{ref}}\rfloor)`,
    [slider('bits', 'Biți (model ipotetic)', 2, 8, 1, 4), slider('v', 'Referință (V)', 2, 5, 0.1, 5)],
    'Dublează numărul de niveluri adăugând un bit.',
    'Treapta de tensiune se înjumătățește. Curba reprezintă codul digital care ar fi citit.',
    'Transfer unipolar ideal. Domeniul sliderului este ales pentru vizualizare și nu indică specificația unui Hub REV.',
    ['Câte coduri are un ADC cu 5 biți?', 'La 4 V și 4 biți, cât de lată este o treaptă?'], [999526, 999528],
    ({ bits, v }) => {
      const count = 2 ** bits
      const staircase = Array.from({ length: count }, (_, code) => [[v * code / count, code], [v * (code + 1) / count, code]]).flat()
      return { x: 'Tensiune la intrare (V)', y: 'Cod digital', traces: [trace('Cod cuantizat', staircase)] }
    }),
  lab('analog-calibration-validation', 'Fizică și hardware', 'Calibrare analogică și eroare între capete',
    'Compară unghiul de referință cu estimările înainte și după cuantizare.',
    String.raw`x=\theta/90^\circ,\qquad V=0.8+1.8x+4b\,x(1-x),\qquad \widehat\theta=50^\circ/\mathrm{V}\,(V-0.8\,\mathrm{V})`,
    [slider('biasMv', 'Abaterea tensiunii la mijloc, b (mV)', -300, 300, 10, 180),
      slider('bits', 'Rezoluția ADC ipotetic (biți)', 5, 12, 1, 8),
      slider('tolerance', 'Toleranța mecanismului (°)', 0.5, 15, 0.5, 2)],
    'Pornește cu b = 180 mV. Compară eroarea la 45° cu toleranța, apoi crește numărul de biți. Repetă cu b = 0.',
    'Curba fără cuantizare arată eroarea calibrării liniare. Diferența față de punctele raportate de ADC vine din treptele în tensiune. Indicatorul numără pozițiile de validare din afara toleranței.',
    'Date sintetice. În formulă V și b sunt în volți. Conversia folosește capetele cunoscute exact, 0,8 V și 2,6 V, ca să izoleze efectul ADC. Convertorul ideal folosește 3,2 V și raportează centrul intervalului. Validarea verifică nouă poziții de la 9° la 81°, la pas de 9°.',
    ['De ce calibrarea rămâne fixă la capete când schimbi b?', 'La ce poziții ar trebui să mai măsori înainte să accepți modelul pentru robot?'], [999477, 999528],
    ({ biasMv, bits, tolerance }) => {
      const stepV = 3.2 / 2 ** bits
      const voltage = angle => {
        const x = angle / 90
        return 0.8 + 1.8 * x + 4 * (biasMv / 1000) * x * (1 - x)
      }
      const angleFromVoltage = volts => 50 * (volts - 0.8)
      const estimate = angle => angleFromVoltage(voltage(angle))
      const quantized = angle => angleFromVoltage((Math.floor(voltage(angle) / stepV) + 0.5) * stepV)
      const checks = Array.from({ length: 9 }, (_, i) => (i + 1) * 9)
      const residuals = checks.map(angle => [angle, quantized(angle) - angle])
      return { x: 'Unghi de referință (°)', y: 'Unghi estimat (°)', traces: [
        trace('Estimare ideală', [[0, 0], [90, 90]]),
        trace('Calibrare liniară înainte de cuantizare', series(90, 90, estimate)),
        { ...trace('Estimare după cuantizare', series(90, 90, quantized)), dots: true }
      ], secondary: { x: 'Unghi de referință (°)', y: 'Eroare semnată (°)', traces: [
        trace('Eroare înainte de cuantizare', series(90, 90, angle => estimate(angle) - angle)),
        { ...trace('Puncte de validare după cuantizare', residuals), dots: true },
        trace('Toleranță superioară', [[0, tolerance], [90, tolerance]]),
        trace('Toleranță inferioară', [[0, -tolerance], [90, -tolerance]])
      ], summary: 'Poziții de validare în afara toleranței (din 9)',
      value: residuals.filter(([, error]) => Math.abs(error) > tolerance).length } }
    }),
  lab('motor-port-mapping', 'Fizică și hardware', 'Porturile motorului și encoderului',
    'Urmărește ce roată mișcă o comandă și ce nume din cod raportează ticks.',
    String.raw`r=P(C(n)),\qquad \text{citire}=C^{-1}(F(r))`,
    [slider('configSwap', 'Nume inversate în configurație (0/1)', 0, 1, 1, 0),
      slider('powerSwap', 'Cabluri de putere inversate (0/1)', 0, 1, 1, 0),
      slider('encoderSwap', 'Cabluri de encoder inversate (0/1)', 0, 1, 1, 0)],
    'În prima probă, comandă stânga între 0–100 ms și dreapta între 200–300 ms. În a doua, rotește manual stânga și apoi dreapta în aceleași ferestre. Activează inversarea cablurilor de putere și a celor de encoder.',
    'C transformă numele în port, P duce puterea de la port la roată, iar F trimite feedbackul roții la intrarea de encoder. Două inversări în cablare pot face ca telemetria din prima probă să pară corectă în timp ce roata fizică este greșită.',
    'Date sintetice: un Hub, două motoare de tracțiune, câte 100 ticks echivalenți pe probă și același sens pozitiv. Fiecare grafic pornește de la zero ca diferență față de poziția de la început. Modelul exclude inerția, cablurile întrerupte și reglarea în buclă închisă.',
    ['Care probă identifică independent traseul feedbackului?', 'De ce aceleași rezultate la roți și în telemetrie nu identifică întotdeauna porturile fizice?'], [999472, 999483],
    ({ configSwap, powerSwap, encoderSwap }) => {
      const roster = ['stânga', 'dreapta']
      const portForName = name => configSwap ? 1 - name : name
      const wheelForPort = port => powerSwap ? 1 - port : port
      const encoderPortForWheel = wheel => encoderSwap ? 1 - wheel : wheel
      // With two ports, the name-to-port permutation is its own inverse.
      const commandedWheels = roster.map((_, name) => wheelForPort(portForName(name)))
      const reportedNames = roster.map((_, wheel) => portForName(encoderPortForWheel(wheel)))
      const cumulativeTicks = slot => {
        const start = slot * 200
        return [[0, 0], [start, 0], [start + 100, 100], [300, 100]]
      }
      const readouts = wheels => roster.map((name, index) =>
        trace(`Citire ${name}`, cumulativeTicks(wheels.findIndex(wheel => reportedNames[wheel] === index))))
      return { x: 'Timp (ms)', y: 'Deplasare (ticks)', traces: [
        ...roster.map((wheel, index) => trace(`Roată fizică ${wheel}`, cumulativeTicks(commandedWheels.indexOf(index)))),
        ...readouts(commandedWheels)
      ], summary: 'Comenzi care mișcă roata din partea opusă (din 2)',
      value: commandedWheels.filter((wheel, name) => wheel !== name).length,
      secondary: { x: 'Timp (ms)', y: 'Citire la rotirea manuală (ticks)', traces: readouts([0, 1]),
        summary: 'Rotiri manuale raportate sub numele opus (din 2)',
        value: reportedNames.filter((name, wheel) => name !== wheel).length } }
    }),
  lab('flywheel-axis-coupling', 'Fizică și hardware', 'Ce măsoară două encodere când sarcina apare pe o singură roată?',
    'Aplică aceeași perturbare la două discuri cu axe independente și apoi la aceleași discuri montate rigid pe un ax comun.',
    String.raw`\Delta\omega=-\frac{I_b}{J_{\mathrm{afectat}}}`,
    [slider('inertia1', 'Inerția discului 1 (g·m²)', 1, 5, 1, 2),
      slider('inertia2', 'Inerția discului 2 (g·m²)', 1, 5, 1, 2),
      slider('impulse', 'Impulsul de frânare (mN·m·s)', 0, 40, 5, 20)],
    'Pornește de la 100 rad/s pe fiecare disc. Perturbarea apare la 50 ms pe discul 1. Compară graficele înainte de a mări inerția discului 2.',
    'În formulă, Δω este viteza de după impuls minus viteza de dinainte, I_b este mărimea pozitivă a impulsului de frânare, iar J_afectat este inerția care își schimbă viteza. Cu axe independente, J_afectat este inerția discului 1. Cu ax comun, aduni inerțiile celor două discuri.',
    'Modelul folosește un impuls instantaneu și o transmisie rigidă cu raport 1:1. Motoarele, frecarea și revenirea controlată sunt omise pe durata afișată. Etichetele g·m² și mN·m·s folosesc același factor de conversie către unitățile SI, 0,001.',
    ['Cum se schimbă fiecare grafic dacă dublezi inerția discului 2?', 'Ce informație dispare dacă faci media celor două citiri pe axe independente?'], [999506, 999521],
    ({ inertia1, inertia2, impulse }) => {
      const initialSpeed = 100
      const afterIndependent = initialSpeed - impulse / inertia1
      const afterShared = initialSpeed - impulse / (inertia1 + inertia2)
      const speedAfter = speed => [[0, initialSpeed], [50, initialSpeed], [50, speed], [100, speed]]
      const x = 'Timp (ms)'
      const y = 'Viteză unghiulară (rad/s)'
      return { x, y, traces: [
        trace('Discul 1 pe ax independent', speedAfter(afterIndependent)),
        trace('Discul 2 pe ax independent', speedAfter(initialSpeed))
      ], summary: 'Discul 1 după impuls (rad/s)', value: afterIndependent,
      secondary: { x, y, traces: [
        trace('Cele două discuri pe ax comun', speedAfter(afterShared))
      ], summary: 'Axul comun după impuls (rad/s)', value: afterShared } }
    }),
  lab('shooter-calibration-blocks', 'Control FTC', 'De ce se inversează clasamentul la calibrare?',
    'Compară două configurații A și B la baterie mai încărcată și mai puțin încărcată, apoi urmărește ce se întâmplă când însumezi probele.',
    String.raw`r=100\cdot\frac{h_{\mathrm{plus}}+h_{\mathrm{minus}}}{n_{\mathrm{plus}}+n_{\mathrm{minus}}}\,\%`,
    [slider('aHigh', 'Probe A cu bateria mai încărcată', 10, 90, 10, 20),
      slider('bHigh', 'Probe B cu bateria mai încărcată', 10, 90, 10, 80)],
    'Pornește de la A cu 20 de probe și B cu 80 de probe la bateria mai încărcată. Apoi setează ambele la 50. În formulă, h numără reușitele, n numără încercările, iar indicii plus și minus indică cele două condiții ale bateriei.',
    'În condiția mai încărcată ratele sunt 90% la A și 80% la B. În condiția mai puțin încărcată sunt 60% la A și 50% la B. Liniile arată cum se schimbă rata totală cu alocarea probelor. Punctele marchează alocările selectate.',
    'Datele sunt fictive. Fiecare configurație are 100 de încercări, iar glisoarele mută încercările între condiții. Ratele din fiecare condiție sunt fixate pentru a ilustra efectul ponderilor.',
    ['Cum ajunge B să conducă în total când A conduce în ambele condiții?', 'Ce se întâmplă dacă alegi aceeași alocare pentru A și B, chiar dacă nu este 50/50?'], [999520, 999525],
    ({ aHigh, bHigh }) => {
      const rateA = high => (9 * high + 6 * (100 - high)) / 10
      const rateB = high => (8 * high + 5 * (100 - high)) / 10
      const counts = Array.from({ length: 9 }, (_, index) => 10 * (index + 1))
      const aTotal = rateA(aHigh)
      const bTotal = rateB(bHigh)
      return { x: 'Încercări cu bateria mai încărcată (din 100)', y: 'Rată totală de reușită (%)', traces: [
        trace('Configurația A', counts.map(count => [count, rateA(count)])),
        trace('Configurația B', counts.map(count => [count, rateB(count)])),
        { ...trace(`Rezultat A: ${aTotal}%`, [[aHigh, aTotal]]), dots: true },
        { ...trace(`Rezultat B: ${bTotal}%`, [[bHigh, bTotal]]), dots: true }
      ], summary: 'Diferență A − B (puncte procentuale)', value: aTotal - bTotal }
    }),
  lab('beam-polling-deadline', 'Programare FTC', 'Când vede software-ul trecerea unei piese?',
    'Compară bariera optică, citirile periodice și confirmarea pe care o poate folosi transferul.',
    String.raw`t_{\mathrm{confirmare}}=t_{\mathrm{prima\ citire}}+T\,\left\lceil D/T\right\rceil`,
    [slider('period', 'Interval între citiri T (ms)', 5, 35, 5, 20),
      slider('onset', 'Începutul pulsului (ms)', 1, 26, 5, 6),
      slider('width', 'Durata pulsului (ms)', 5, 45, 5, 40),
      slider('debounce', 'Durată minimă de stabilitate D (ms)', 0, 30, 5, 10)],
    'Cererea expiră la 70 ms. Încearcă întâi setările inițiale, apoi D = 0. Un punct pe rândul 3 marchează momentul când detectorul confirmă ieșirea.',
    'Detectorul confirmă o trecere după un blocaj stabil urmat de o eliberare stabilă. Transferul folosește doar confirmarea care ajunge până la 70 ms. Un puls care cade integral între citiri poate rămâne invizibil.',
    'Citiri strict periodice, o singură piesă, senzor inițial liber și prag fix ales pentru exemplu. La egalitate, confirmarea are prioritate în model. Un robot real are jitter și poate alege o altă politică la limită.',
    ['Pentru setările inițiale, când se eliberează fizic bariera și când se confirmă ieșirea?', 'Ce deosebește un puls ratat de o trecere confirmată prea târziu?'], [999510, 999571],
    ({ period, onset, width, debounce }) => {
      const end = onset + width
      const deadline = 70
      const nextRead = time => Math.ceil(time / period) * period
      const stability = nextRead(debounce)
      const blockConfirmed = nextRead(onset) + stability < end
      const confirmation = nextRead(end) + stability
      const samples = Array.from({ length: Math.floor(150 / period) + 1 }, (_, index) => {
        const time = index * period
        return [time, Number(time >= onset && time < end)]
      })
      const traces = [trace('Barieră blocată', [[0, 0], [onset, 0], [onset, 1], [end, 1], [end, 0], [150, 0]]),
        { ...trace('Citiri (1 · liber, 2 · blocat)', samples.map(([time, blocked]) => [time, blocked + 1])), dots: true },
        trace('Deadline transfer', [[deadline, 0], [deadline, 3]])]
      if (blockConfirmed) traces.push({ ...trace('Confirmare de trecere', [[confirmation, 3]]), dots: true })
      const result = blockConfirmed ? (confirmation <= deadline ? 1 : 2) : 0
      return { x: 'Timp după cerere (ms)', y: 'Nivel sau observație', xDomain: [0, 150], traces,
        summary: 'Rezultat (0 · fără confirmare, 1 · în termen, 2 · târziu)', value: result }
    }),
  lab('pr-sensor-replay-regression', 'Programare FTC', 'Ce arată replay-ul înainte și după revert?',
    'Trimite aceeași probă de orientare către versiunea de bază, PR și versiunea cu revert.',
    String.raw`\mathrm{acceptare}=\mathrm{valoare\ finita}\land\mathrm{secventa\ noua}`,
    [slider('sampleKind', 'Probă (0 · nouă, 1 · duplicată, 2 · NaN)', 0, 2, 1, 1),
      slider('removedCheck', 'PR elimină verificarea (1 · secvență, 2 · valoare finită)', 1, 2, 1, 1)],
    'În toate versiunile, ultima probă acceptată are numărul 42 și unghiul 30°. Încearcă mai întâi duplicatul numărului 42, apoi o probă 43 cu același unghi. Comută pe NaN și verifică ce se întâmplă dacă PR-ul elimină verificarea valorii finite.',
    'O probă cu număr nou poate repeta unghiul și poate fi validă. Când răspunsul diferă numai în PR, replay-ul reproduce o regresie în validare pentru șirul dat.',
    'Model offline care compară doar cele două verificări indicate. Versiunea cu revert restaurează verificarea eliminată. Datele sunt sintetice și laboratorul nu identifică sursa fizică a unei anomalii.',
    ['De ce proba 43 cu unghi identic poate fi acceptată?', 'Ce poți afirma când doar PR-ul acceptă duplicatul, fără o măsurătoare fizică a incidentului?'], [999513, 999575],
    ({ sampleKind, removedCheck }) => {
      const newer = sampleKind !== 1
      const finite = sampleKind !== 2
      const baseline = newer && finite
      const candidate = (newer || removedCheck === 1) && (finite || removedCheck === 2)
      const states = [baseline, candidate, baseline]
      const points = states.map((accepts, build) => [build + 1, Number(accepts)])
      return { x: 'Versiune (1 · bază, 2 · PR, 3 · revert)', y: 'Decizia (0 · respinsă, 1 · acceptată)', xDomain: [0, 4],
        traces: [{ ...trace('Rezultatul validării', points), dots: true }],
        summary: 'PR acceptă o probă respinsă de bază (0/1)', value: Number(candidate && !baseline) }
    }),
  lab('ftc-advancement-slots', 'Competiție FTC', 'Când ajung punctele pentru un loc de avansare?',
    'Compară totalul punctelor, departajarea și numărul de locuri la un eveniment fictiv.',
    String.raw`P_{\mathrm{total}}=P_{\mathrm{calificari}}+P_{\mathrm{selectie}}+P_{\mathrm{playoff}}+P_{\mathrm{premiu}}`,
    [slider('awardPoints', 'Punctele echipei A din premiu', 0, 12, 6, 0),
      slider('slots', 'Locuri disponibile', 1, 3, 1, 1),
      slider('alreadyAdvanced', 'Echipa C a avansat deja (0/1)', 0, 1, 1, 0)],
    'A pornește cu 46 de puncte, B cu 52, C cu 74. Adaugă 6 puncte de premiu pentru A. Încearcă apoi două locuri sau setează la 1 opțiunea pentru echipa C deja calificată.',
    'La egalitate între A și B, în acest exemplu A are mai multe puncte din premiu și trece în fața lui B. C poate rămâne prima după total, dar este sărită la alocare dacă a avansat deja.',
    'Exemplu sintetic inspirat din DECODE TU32. Punctele din calificări și selecție sunt date. Modelul aplică doar prima departajare, suficientă pentru toate pozițiile selectabile. Presupune că A și B sunt eligibile și că echipele care nu apar în grafic sunt mai jos.',
    ['Dacă A și B au 52 de puncte și C nu a avansat încă, cine primește singurul loc?', 'Prin ce două schimbări poate ajunge A să primească un loc fără să își mărească totalul?'], [999030, 999588],
    ({ awardPoints, slots, alreadyAdvanced }) => {
      const teams = [
        { name: 'A', position: 1, total: 46 + awardPoints, award: awardPoints, eligible: true },
        { name: 'B', position: 2, total: 52, award: 0, eligible: true },
        { name: 'C', position: 3, total: 74, award: 0, eligible: !alreadyAdvanced }
      ]
      const ranked = teams.filter(team => team.eligible).sort((a, b) => b.total - a.total || b.award - a.award)
      const advance = new Set(ranked.slice(0, slots).map(team => team.name))
      const marker = (team, value) => ({ ...trace('Echipa ' + team.name, [[team.position, value]]), dots: true })
      const x = 'Echipă (1 · A, 2 · B, 3 · C)'
      return { x, y: 'Total puncte de avansare', xDomain: [0, 4], traces: teams.map(team => marker(team, team.total)),
        summary: 'Total echipa A', value: teams[0].total,
        secondary: { x, y: 'Loc primit (0/1)', xDomain: [0, 4],
          traces: teams.map(team => marker(team, Number(advance.has(team.name)))),
          summary: 'Echipa A primește un loc (0/1)', value: Number(advance.has('A')) } }
    }),
  lab('control-hub-link-isolation', 'Fizică și hardware', 'Ce legătură lipsește între Driver Station și Expansion Hub?',
    'Compară legătura Driver Station cu Robot Controller, alimentarea Expansion Hub-ului și răspunsul între module.',
    String.raw`\mathrm{Expansion\ disponibil}=\mathrm{alimentare}\land\mathrm{RS485}`,
    [slider('stationLink', 'Legătură Driver Station–Robot Controller (0/1)', 0, 1, 1, 1),
      slider('expansionPower', 'Alimentare Expansion Hub (0/1)', 0, 1, 1, 1),
      slider('moduleLink', 'Legătură RS-485 între hub-uri (0/1)', 0, 1, 1, 1)],
    'Control Hub rămâne alimentat în toate variantele. Oprește întâi legătura RS-485, apoi restabilește-o și oprește alimentarea Expansion Hub-ului. Compară observațiile 1 — legătura DS–RC, 2 — alimentarea Expansion Hub, 3 — răspunsul local al modulului.',
    'Un Expansion Hub poate fi alimentat fără să răspundă către Control Hub. Dacă lipsește doar legătura de la Driver Station, o observație independentă de pe robot poate confirma în continuare legătura dintre module.',
    'Model idealizat pentru trierea pe straturi. Presupune Control Hub funcțional și configurație corectă. Un răspuns local din model nu indică faptul că un OpMode rămâne activ sau că un actuator este comandat.',
    ['Ce două defecte pot lăsa aceeași observație de lipsă a răspunsului?', 'Ce observație le separă înainte să schimbi TeamCode?'], [999585, 999586],
    ({ stationLink, expansionPower, moduleLink }) => {
      const expansionReply = Number(Boolean(expansionPower && moduleLink))
      const marker = (name, check, status) => ({ ...trace(name, [[check, status]]), dots: true })
      return { x: 'Verificare (1–3)', y: 'Stare (0 · absentă, 1 · prezentă)', xDomain: [0, 4], traces: [
        marker('Conexiune DS–RC', 1, stationLink),
        marker('Alimentare Expansion Hub', 2, expansionPower),
        marker('Răspuns local pe RS-485', 3, expansionReply)
      ], summary: 'Răspuns local Expansion Hub (0/1)', value: expansionReply }
    }),
  lab('decode-scoring-checkpoints', 'Competiție FTC', 'Când se evaluează un rezultat din AUTO?',
    'Compară sfârșitul AUTO, momentul îndeplinirii criteriului pentru o piesă și evaluarea AUTO PATTERN în arhiva DECODE.',
    String.raw`t_{\mathrm{pattern}}=\min(t_{\mathrm{repaus}},t_{\mathrm{TELEOP}})`,
    [slider('eligibleTime', 'Momentul în care piesa îndeplinește criteriul (s)', 0, 16, 1, 4),
      slider('settleDelay', 'Secunde de la criteriu până la repaus', 0, 12, 1, 1),
      slider('championship', 'Tranziție DECODE Championship (0/1)', 0, 1, 1, 0)],
    'Timpul 0 este finalul AUTO, nu începutul meciului. Mărește timpul de la criteriu până la repaus de la 1 la 6 s și observă unde rămâne evaluarea AUTO PATTERN. Schimbă apoi durata tranziției la cea documentată pentru FIRST Championship.',
    'În exemplul DECODE, evaluarea AUTO PATTERN este la primul dintre repausul tuturor pieselor și începutul TELEOP. Pentru piesa urmărită, marcajul arată dacă îndeplinește criteriul CLASSIFIED sau OVERFLOW strict înainte de TELEOP și poate fi atribuită perioadei AUTO.',
    'Interpretează timpii dintr-un scenariu istoric DECODE. Piesa din exemplu îndeplinește criteriile fizice la momentul indicat. Simulatorul nu urmărește penalizări, puncte, comenzi ale robotului sau rezultatul oficial al meciului.',
    ['Dacă piesele se opresc după 10 s, ce se schimbă între tranzițiile de 8 s și 15 s?', 'Ce eveniment limitează atribuirea unei piese la AUTO în acest exemplu?'], [999584, 999587],
    ({ eligibleTime, settleDelay, championship }) => {
      const restTime = eligibleTime + settleDelay
      const teleop = championship ? 15 : 8
      const pattern = Math.min(restTime, teleop)
      const event = (label, time, row) => ({ ...trace(label, [[time, row]]), dots: true })
      const eligibleLabel = eligibleTime < teleop ? 'Criteriu îndeplinit înainte de TELEOP' : 'Criteriu îndeplinit la/după TELEOP'
      return { x: 'Timp după finalul AUTO (s)', y: 'Eveniment (1 · piesă, 2 · repaus, 3 · evaluare, 4 · TELEOP)', xDomain: [0, 28],
        traces: [event(eligibleLabel, eligibleTime, 1), event('Piesele în repaus', restTime, 2),
          event('Evaluare AUTO PATTERN', pattern, 3), event('Început TELEOP', teleop, 4)],
        summary: 'Evaluare AUTO PATTERN după finalul AUTO (s)', value: pattern }
    }),
  lab('architecture-update-cadence', 'Programare FTC', 'Cine face update în fiecare iterație?',
    'Compară timpul estimat din numărul apelurilor cu timpul măsurat de la pornire.',
    String.raw`t_{\mathrm{estimate}}=N_{\mathrm{update}}\,\Delta t_{\mathrm{nominal}}`,
    [slider('callsPerFrame', 'Apeluri update în fiecare iterație', 0, 2, 1, 1),
      slider('frameMs', 'Perioada reală a iterației (ms)', 10, 40, 10, 20)],
    'În model, fiecare apel adaugă 20 ms la contor. Timeout-ul este 100 ms. Încearcă întâi două apeluri pe iterație, apoi un apel cu o perioadă reală de 40 ms.',
    'Două apeluri la fiecare 20 ms umflă timpul estimat. Cu o perioadă reală de 40 ms și un singur apel, contorul rămâne în urmă. Graficul folosește puncte doar la granițele iterațiilor.',
    'Model didactic cu iterații echidistante și cost neglijabil al fiecărui apel. Comparația cu timpul măsurat este evaluată de bucla exterioară. Pe robot, un timeout din aceeași buclă se poate observa numai când codul revine la verificare.',
    ['La ce timp atinge sau depășește contorul pragul de 100 ms când sunt două apeluri pe iterație?', 'De ce un deadline verificat în buclă nu întrerupe un apel care a blocat acea buclă?'], [999535, 999540],
    ({ callsPerFrame, frameMs }) => {
      const elapsed = series(6 * frameMs, 6, time => time)
      const estimated = elapsed.map(([time], frame) => [time, frame * callsPerFrame * 20])
      const countTrips = estimated.find(([, estimate]) => estimate >= 100)
      return { x: 'Timp măsurat (ms)', y: 'Timp folosit de verificare (ms)', traces: [
        { ...trace('Timp măsurat', elapsed), dots: true },
        { ...trace('Timp calculat din apeluri', estimated), dots: true },
        trace('Prag timeout', [[0, 100], [6 * frameMs, 100]])
      ], summary: 'Timpul real la declanșarea contorului (ms, −1 · absent)', value: countTrips?.[0] ?? -1 }
    }),
  lab('ivy-mechanism-requirement-identity', 'Programare FTC', 'Două comenzi pot primi același motor?',
    'Testează când schedulerul vede conflictul dintre două comenzi care ar scrie pe același motor.',
    String.raw`\mathrm{requirements}(A)\cap\mathrm{requirements}(B)`,
    [slider('sharedRequirement', 'Requirement comun (0/1)', 0, 1, 1, 1),
      slider('incomingPriority', 'Prioritatea B (A are 0)', -1, 1, 1, 0),
      slider('equalOverride', 'La egalitate, B înlocuiește A (0/1)', 0, 1, 1, 1)],
    'A rulează deja. Încearcă B cu prioritatea −1, apoi cu 0. Dezactivează requirement-ul comun și repetă. Ambele comenzi reprezintă intenții de a scrie pe același motor.',
    'Un requirement comun face ca schedulerul să aplice politica de conflict. Când mecanismele au chei distincte, ambele comenzi pot rula chiar dacă referă același motor fizic. Prioritatea nu rezolvă o resursă declarată sub două chei.',
    'Model cu două comenzi, END pentru comanda întreruptă și CANCEL pentru cererea cu prioritate mai mică. Fără coadă sau reluare. Graficul arată dreptul de execuție în model, fără a simula apeluri SDK sau puterea finală.',
    ['De ce B poate rula cu prioritate −1 când cele două chei diferă?', 'În cazul de egalitate cu OVERRIDE, A mai rulează după terminarea lui B?'], [999537, 999538],
    ({ sharedRequirement, incomingPriority, equalOverride }) => {
      const startsB = !sharedRequirement || incomingPriority > 0 || (incomingPriority === 0 && equalOverride)
      const keepsA = !sharedRequirement || !startsB
      return { x: 'Etapă (0 · înainte, 1 · conflict, 2 · după B)', y: 'Comandă activă (0/1)', xDomain: [0, 2],
        traces: [trace('Comanda A', [[0, 1], [1, Number(keepsA)], [2, Number(keepsA)]]),
          trace('Comanda B', [[0, 0], [1, Number(startsB)], [2, 0]])],
        summary: 'Comenzi active când se cere B', value: Number(keepsA) + Number(startsB) }
    }),
  lab('sloth-reload-provenance', 'Programare FTC', 'Ce versiune rulează după hot reload?',
    'Urmărește separat codul încărcat dinamic și versiunea instalată în APK.',
    String.raw`\mathrm{APK}\quad\text{și}\quad\text{cod activ}`,
    [slider('scope', 'Schimbare (1 · TeamCode eligibil, 2 · clasă pinned, 3 · dependență)', 1, 3, 1, 1),
      slider('cleanInstall', 'Instalare completă la final (0/1)', 0, 1, 1, 0)],
    'Versiunea inițială este 1. Încearcă o schimbare eligibilă, apoi una pinned sau de dependență. Citește etapele: 0 — inițial, 1 — upload în timpul OpMode-ului, 2 — OpMode încheiat, 3 — restart, 4 — verificare finală.',
    'În model, codul eligibil devine activ după încheierea OpMode-ului și rămâne activ după restart. Versiunea APK rămâne 1 până la instalarea completă, care în model include eliminarea codului încărcat dinamic.',
    'Model didactic pentru o singură modificare. Schimbările din afara domeniului sunt desenate fără efect; în realitate, un upload poate eșua sau un proiect cu schimbări mixte poate avea efecte parțiale. Marcajele sunt revizii ale componentei urmărite.',
    ['Ce verifici după upload, cât timp OpMode-ul vechi rulează?', 'De ce restartul nu înlocuiește proba cu un APK instalat complet?'], [999533, 999534],
    ({ scope, cleanInstall }) => {
      const afterReload = scope === 1 ? 2 : 1
      const installed = cleanInstall ? 2 : 1
      const active = cleanInstall ? installed : afterReload
      const revisionTrace = (label, revisions) =>
        ({ ...trace(label, revisions.map((value, stage) => [stage, value])), dots: true })
      return { x: 'Etapă (0–4)', y: 'Revizie a componentei', xDomain: [0, 4], traces: [
        revisionTrace('APK instalat', [1, 1, 1, 1, installed]),
        revisionTrace('Componentă activă', [1, 1, afterReload, afterReload, active])
      ], summary: 'Revizie activă la final', value: active }
    }),
  lab('power-sample-skew', 'Fizică și hardware', 'Tensiunea și curentul au fost citite în aceeași fază?',
    'Compară două citiri succesive când sarcina se termină între ele.',
    String.raw`V_{\mathrm{repaus}}-V_{\text{sarcină}}=R\,(I_{\text{sarcină}}-I_{\mathrm{repaus}})`,
    [slider('gapMs', 'Decalaj între citiri (ms)', 0, 120, 10, 0),
      slider('durationMs', 'Durata sarcinii (ms)', 40, 160, 10, 100),
      slider('extraAmps', 'Curent suplimentar (A)', 4, 12, 1, 8)],
    'Sarcina începe la 100 ms. Tensiunea se citește la 120 ms, iar curentul la 120 ms plus decalajul setat. Încearcă întâi 0 ms, apoi 100 ms.',
    'La setările inițiale, 11,84 V și 10 A descriu faza sub sarcină. Cu decalajul de 100 ms, aceeași tensiune este alăturată citirii de 2 A de după sarcină. O pereche din faze diferite nu poate fi folosită pentru a deduce rezistența din această probă.',
    'Model idealizat: 12,8 V și 2 A la repaus, rezistență echivalentă constantă de 0,12 Ω, curent total cunoscut și sarcină dreptunghiulară. Timpii din model sunt momentele probelor. Pe Hub poți măsura durata apelului, iar momentul intern al achiziției poate fi necunoscut.',
    ['La ce decalaj începe citirea de curent să cadă după sarcină?', 'De ce nu poți calcula rezistența folosind curentul unui singur motor dacă și alte mecanisme își schimbă sarcina?'], [999490, 999529],
    ({ gapMs, durationMs, extraAmps }) => {
      const start = 100
      const end = start + durationMs
      const voltageTime = 120
      const currentTime = voltageTime + gapMs
      const voltageDrop = 0.12 * extraAmps
      const voltage = 12.8 - voltageDrop
      const current = currentTime < end ? 2 + extraAmps : 2
      const pulse = (rest, loaded) => [[0, rest], [start, rest], [start, loaded], [end, loaded], [end, rest], [300, rest]]
      return { x: 'Timp (ms)', y: 'Tensiune (V)', xDomain: [0, 300],
        traces: [trace('Tensiunea din model', pulse(12.8, voltage)),
          { ...trace('Citirea de tensiune', [[voltageTime, voltage]]), dots: true }],
        summary: 'Tensiunea citită (V)', value: voltage,
        secondary: { x: 'Timp (ms)', y: 'Curent (A)', xDomain: [0, 300],
          traces: [trace('Curentul din model', pulse(2, 2 + extraAmps)),
            { ...trace('Citirea de curent', [[currentTime, current]]), dots: true }],
          summary: 'Curentul citit (A)', value: current } }
    }),
  lab('driver-hub-update-matrix', 'Programare FTC', 'Ce a schimbat rezultatul după update?',
    'Compară un update simultan cu probe în care schimbi separat sistemul și aplicația Driver Station.',
    String.raw`r=r(\mathrm{OS},\mathrm{DS})`,
    [slider('scenario', 'Scenariu (1 · OS suficient, 2 · DS suficient, 3 · ambele necesare)', 1, 3, 1, 1),
      slider('protocol', 'Probe (0 · simultan, 1 · OS întâi, 2 · DS întâi, 3 · toate)', 0, 3, 1, 0)],
    'În etapa 1 ambele versiuni sunt vechi. În etapa 2 schimbi doar OS, în etapa 3 doar DS, iar în etapa 4 le schimbi pe ambele. Alege întâi probele simultane și schimbă scenariul. Apoi include câte o probă separată.',
    'Cu update simultan ai aceleași rezultate în toate cele trei scenarii. Probele separate arată dacă fiecare schimbare este suficientă în combinație cu versiunea veche a celeilalte componente.',
    'Matrice sintetică, cu același gamepad, cablu și aceeași configurație în toate probele. Graficul omite combinațiile netestate. Pe hardware, testează doar combinații acceptate de producător.',
    ['Dacă trece proba cu OS nou și DS vechi, ce ai demonstrat pentru acea configurație?', 'Dacă ambele combinații separate eșuează, ce poți spune despre cele două versiuni noi împreună?'], [999573, 999493],
    ({ scenario, protocol }) => {
      const trials = [[1, 0]]
      if (protocol === 1 || protocol === 3) trials.push([2, Number(scenario === 1)])
      if (protocol === 2 || protocol === 3) trials.push([3, Number(scenario === 2)])
      trials.push([4, 1])
      return { x: 'Combinație testată (1–4)', y: 'Rezultat (0 · eșec, 1 · trece)',
        xDomain: [0, 4], traces: [{ ...trace('Probe efectuate', trials), dots: true }],
        summary: 'Combinații testate', value: trials.length }
    }),
  lab('driver-station-telemetry-gap', 'Programare FTC', 'De ce a înghețat telemetria din Driver Station?',
    'Compară contorul produs pe Robot Controller cu ultima valoare văzută pe Driver Station.',
    String.raw`n_{\mathrm{DS}}=n_{\mathrm{ultimul\ mesaj\ primit}}`,
    [slider('producerPause', 'Pauză în producerea probelor (0/1)', 0, 1, 1, 0),
      slider('deliveryGap', 'Pauză în livrarea probelor (0/1)', 0, 1, 1, 1),
      slider('gapMs', 'Durata pauzei (ms)', 100, 400, 100, 300)],
    'Probele sunt programate din 100 în 100 ms. Pauza începe la 300 ms. Cu o singură pauză activă, mut-o de pe livrare pe producere și compară cele două serii.',
    'În pauza de producere, se oprește și contorul local. În pauza de livrare, contorul local avansează, iar Driver Station păstrează ultima valoare primită. La revenire, o săritură în numărul probei arată că lipsesc valori intermediare din afișaj.',
    'Modelul sare peste probele programate în pauza producătorului și peste livrările din pauza canalului. Nu simulează protocolul FTC, ping-ul sau repetarea pachetelor. Pe robot, o săritură poate proveni și din limitarea frecvenței telemetriei.',
    ['De ce cele două pauze pot arăta la fel pe Driver Station în timpul incidentului?', 'Ce compari în logul de pe Robot Controller pentru a le deosebi?'], [999572, 999574],
    ({ producerPause, deliveryGap, gapMs }) => {
      let produced = 0
      let delivered = 0
      const local = [[0, 0]]
      const station = [[0, 0]]
      for (let time = 100; time <= 900; time += 100) {
        const insideGap = time >= 300 && time < 300 + gapMs
        if (!(insideGap && producerPause)) {
          produced++
          if (!(insideGap && deliveryGap)) delivered = produced
        }
        local.push([time, produced])
        station.push([time, delivered])
      }
      return { x: 'Timp (ms)', y: 'Număr de probă', traces: [
        trace('Produsă pe Robot Controller', local),
        trace('Ultima văzută pe Driver Station', station)
      ], summary: 'Probe produse în 900 ms', value: produced }
    }),
  lab('ftc-deploy-checkpoint', 'Programare FTC', 'Ce versiune rulează pe robot?',
    'Urmărește o modificare din TeamCode până la mesajul văzut după INIT pe Driver Station.',
    String.raw`\mathrm{TeamCode}\to\mathrm{APK}\to\mathrm{Hub}\to\mathrm{INIT}`,
    [slider('buildOk', 'Build reușit (0/1)', 0, 1, 1, 1),
      slider('targetHub', 'Țintă de instalare (0 · niciuna, 1 · A, 2 · B)', 0, 2, 1, 1),
      slider('opModeEnabled', 'OpMode activ în versiunea nouă (0/1)', 0, 1, 1, 1)],
    'Driver Station este conectat la Hub A. Ambele Hub-uri pornesc cu versiunea 1. Selectează ținta B, apoi repetă cu ținta A și OpMode-ul dezactivat.',
    'Un build reușit produce versiunea 2. Ea înlocuiește versiunea instalată numai pe ținta aleasă. Driver Station arată mesajul din OpMode-ul de pe Hub A dacă acesta este disponibil.',
    'Modelul presupune instalare reușită ori de câte ori build-ul trece și alegi un Hub. Pe robot, verifică separat rezultatul instalării și identitatea dispozitivului.',
    ['De ce poate apărea versiunea 1 după un build verde?', 'Ce verifici dacă știi că A are versiunea 2, dar OpMode-ul lipsește?'], [999032, 999469],
    ({ buildOk, targetHub, opModeEnabled }) => {
      const apk = buildOk ? 2 : 0
      const hubA = apk && targetHub === 1 ? 2 : 1
      const hubB = apk && targetHub === 2 ? 2 : 1
      const observed = hubA === 2 && !opModeEnabled ? 0 : hubA
      return { x: 'Etapă (1 · build, 2 · Hub A, 3 · Hub B, 4 · INIT pe A)', y: 'Versiune (0 · fără rezultat)',
        xDomain: [0.5, 4.5], traces: [
          { ...trace('Rezultatul fiecărei etape', [[1, apk], [2, hubA], [3, hubB], [4, observed]]), dots: true }
        ], summary: 'Versiune văzută după INIT (0 · fără mesaj)', value: observed }
    }),
  lab('servo-command-ownership', 'Programare FTC', 'Cine a scris ultima comandă pentru servo?',
    'Urmărește țintele celor două servo-uri și comanda rămasă pe fiecare canal după un ciclu.',
    String.raw`u_c=u_{k^*},\quad k^*=\max\{k:c_k=c\}`,
    [slider('leftTarget', 'Țintă stânga', 0, 1, 0.05, 0.4),
      slider('rightTarget', 'Țintă dreapta', 0, 1, 0.05, 0.65),
      slider('sharedChannel', 'Ambele referințe duc la A (0/1)', 0, 1, 1, 0),
      slider('extraWriter', 'Scriere suplimentară de 0,50 pe A (0/1)', 0, 1, 1, 0)],
    'Canalele A și B pornesc de la 0,50. Urmărește scrierea țintei stânga, a țintei dreapta și apoi a unei valori din OpMode, dacă este activată. Activează pe rând cele două opțiuni.',
    'Dacă ambele referințe ajung pe A, ținta din dreapta schimbă comanda lui A, iar B păstrează valoarea inițială. Dacă OpMode-ul mai scrie pe A după subsystem, valoarea din OpMode rămâne ultima în acel ciclu, chiar și cu două canale distincte.',
    'Modelul arată comenzile în ordinea apelurilor într-un singur ciclu. Valorile sunt poziții normalizate ilustrative. Graficul nu măsoară unghiul sau timpul de răspuns al unui servo real.',
    ['Cum deosebești canalele mapate greșit de o scriere suplimentară?', 'Ce valoare păstrează B dacă activezi ambele opțiuni?'], [999470, 999480],
    ({ leftTarget, rightTarget, sharedChannel, extraWriter }) => {
      const afterRight = sharedChannel ? [rightTarget, 0.5] : [leftTarget, rightTarget]
      const afterLoop = [extraWriter ? 0.5 : afterRight[0], afterRight[1]]
      const stages = [[0.5, 0.5], [leftTarget, 0.5], afterRight, afterLoop]
      const channelTrace = (label, channel) =>
        ({ ...trace(label, stages.map((commands, phase) => [phase, commands[channel]])), dots: true })
      return { x: 'Pas (0 · inițial, 1 · stânga, 2 · dreapta, 3 · final)', y: 'Comandă normalizată',
        xDomain: [-0.25, 3.25],
        traces: [channelTrace('Canal A', 0), channelTrace('Canal B', 1)],
        summary: 'Comanda finală pe A', value: afterLoop[0] }
    }),
  lab('gradle-classpath-providers', 'Programare FTC', 'Când rămâne clasa duplicată după un exclude?',
    'Urmărește ce versiune se rezolvă și câte module furnizează aceeași clasă.',
    String.raw`n_{\mathrm{providers}}=\left|\{m:\mathrm{TelemetryBridge}\in m\}\right|`,
    [slider('excludeCompilePath', 'Excludere pe calea A (0/1)', 0, 1, 1, 0),
      slider('excludeRuntimePath', 'Excludere pe calea B (0/1)', 0, 1, 1, 0),
      slider('replacement', 'Provider alternativ prezent (0/1)', 0, 1, 1, 1)],
    'Calea A cere org.example:telemetry:1.0 în compilare și rulare. Calea B cere versiunea 2.0 doar la rulare. Providerul alternativ are alte coordonate și aceeași clasă. Exclude întâi A, apoi și B.',
    'Cele două cereri pentru modulul org.example:telemetry se reduc la o versiune pe classpath. Excluderea pe o singură cale poate elimina modulul din compilare, dar îl poate lăsa la rulare prin cealaltă cale. Verifică numărul de provideri pentru fiecare configurație.',
    'Graf sintetic: modulele au versiuni fixe, selecția implicită folosește versiunea mai mare și nu există constrângeri, substituții sau alte căi. Rezultatul compară prezența clasei. Compatibilitatea metodelor și a build-ului trebuie verificată separat.',
    ['De ce selectarea versiunii 2.0 nu repară duplicarea cu modulul alternativ?', 'Ce se întâmplă dacă excluzi ambele căi și elimini și providerul alternativ?'], [999531, 999532],
    ({ excludeCompilePath, excludeRuntimePath, replacement }) => {
      const compileVersion = excludeCompilePath ? 0 : 1
      const runtimeVersion = excludeRuntimePath ? compileVersion : 2
      const compileProviders = Number(compileVersion > 0) + replacement
      const runtimeProviders = Number(runtimeVersion > 0) + replacement
      const classpath = 'Classpath (1 · compilare, 2 · rulare)'
      return { x: classpath, y: 'Module care furnizează aceeași clasă', xDomain: [0.5, 2.5], traces: [
        { ...trace('Număr de provideri', [[1, compileProviders], [2, runtimeProviders]]), dots: true }
      ], summary: 'Provideri la rulare', value: runtimeProviders,
      secondary: { x: classpath, y: 'Versiunea org.example:telemetry (0 · absent)', xDomain: [0.5, 2.5], traces: [
        { ...trace('Versiune selectată', [[1, compileVersion], [2, runtimeVersion]]), dots: true }
      ], summary: 'Versiunea la rulare (0 · absent)', value: runtimeVersion } }
    }),
  lab('telemetry-peak-window', 'Programare FTC', 'Vârful dintre două puncte din Dashboard',
    'Compară ultima probă transmisă cu maximul măsurat în același interval.',
    String.raw`m_j=\max\{y_k:t_{j-1}<t_k\le t_j\}`,
    [slider('peakMs', 'Momentul vârfului (ms)', 100, 145, 5, 125),
      slider('reportMs', 'Intervalul de raportare (ms)', 10, 100, 5, 50),
      slider('halfWidthMs', 'Jumătate din durata vârfului (ms)', 5, 40, 5, 10)],
    'Cu raportare la 50 ms, compară punctele de la 100 și 150 ms cu vârful de la 125 ms. Setează apoi raportarea la 25 ms și mută momentul vârfului cu 5 ms.',
    'Ultima valoare spune ce era disponibil la finalul intervalului. Maximul rezumă probele din întreaga fereastră, inclusiv cele pe care graficul valorilor instantanee le omite. Timpul raportării maximului diferă de timpul la care a avut loc vârful.',
    'Date sintetice: un impuls triunghiular de la 100 la 150 TPS și înapoi, probe de control din 5 în 5 ms și ferestre fără suprapunere. Simulăm o strategie de raportare aleasă în aplicație, fără latență de transport. Maximul este calculat din probe de control și poate rata un vârf mai scurt decât pasul lor.',
    ['Cum poți avea un grafic plat și totuși un vârf în datele de control?', 'Ce trebuie să salvezi dacă ai nevoie și de durata vârfului?'], [999484, 999515],
    ({ peakMs, reportMs, halfWidthMs }) => {
      const sampleMs = 5
      const duration = Math.floor(300 / reportMs) * reportMs
      const signal = time => 100 + 50 * Math.max(0, 1 - Math.abs(time - peakMs) / halfWidthMs)
      const samples = series(duration, duration / sampleMs, signal)
      const reports = []
      const maxima = []
      for (let end = reportMs; end <= duration; end += reportMs) {
        const window = samples.slice((end - reportMs) / sampleMs + 1, end / sampleMs + 1)
        reports.push([end, window.at(-1)[1]])
        maxima.push([end, Math.max(...window.map(([, speed]) => speed))])
      }
      const maximum = points => Math.max(...points.map(([, speed]) => speed))
      return { x: 'Timp (ms)', y: 'Viteză (TPS)', traces: [
        trace('Probe de control', samples),
        { ...trace('Ultima probă transmisă', reports), dots: true }
      ], summary: 'Vârf ratat de ultima probă (TPS)', value: maximum(samples) - maximum(reports),
      secondary: { x: 'Sfârșitul ferestrei (ms)', y: 'Viteză raportată (TPS)', traces: [
        { ...trace('Ultima probă', reports), dots: true },
        { ...trace('Maximul pe fereastră', maxima), dots: true }
      ], summary: 'Cel mai mare maxim raportat (TPS)', value: maximum(maxima) } }
    }),
  lab('replay-event-order', 'Programare FTC', 'Ce se pierde când două evenimente au același timp în log?',
    'Reia o anulare și un semnal READY, apoi compară ordinea înregistrată cu o sortare pe timpul afișat.',
    String.raw`t_{\mathrm{afisat}}=q\left\lfloor\frac{t_{\mathrm{real}}}{q}\right\rfloor`,
    [slider('cancelMs', 'Timpul anulării (ms)', 45, 80, 1, 62),
      slider('bucketMs', 'Pasul timpului afișat (ms)', 1, 40, 1, 20)],
    'READY se produce la 65 ms. Cu anulare la 62 ms și un pas de afișare de 20 ms, ambele evenimente apar la 60 ms. Redu pasul la 1 ms, apoi încearcă o anulare la 65 ms.',
    'Replay-ul cu secvență aplică ordinea înregistrată. Celălalt replay ilustrează o reconstrucție greșită: la egalitate pune READY primul. La final, ambele sunt inactive, dar pot avea un număr diferit de porniri.',
    'Date sintetice: un singur owner, o acțiune în așteptare înainte de primul eveniment, fără rearmare. Dacă evenimentele au efectiv același timp, ownerul procesează anularea prima. Pornirea este o tranziție logică fără comandă de motor.',
    ['Când simpla sortare crescătoare după timpul afișat devine ambiguă?', 'De ce compararea doar a stării finale nu ar prinde diferența?'], [999530, 999569],
    ({ cancelMs, bucketMs }) => {
      const duration = 100
      const readyMs = 65
      const recorded = [{ time: cancelMs, kind: 'cancel' }, { time: readyMs, kind: 'ready' }]
        .sort((a, b) => a.time - b.time)
      const quantize = time => Math.floor(time / bucketMs) * bucketMs
      const displayed = recorded.map(event => ({ ...event, time: quantize(event.time) }))
        .sort((a, b) => a.time - b.time || Number(a.kind === 'cancel') - Number(b.kind === 'cancel'))
      const replay = events => {
        let cancelled = false
        let starts = 0
        const points = [[0, 0]]
        for (const { time, kind } of events) {
          if (kind === 'cancel') cancelled = true
          if (kind === 'ready' && !cancelled) {
            points.push([time, starts])
            starts++
            points.push([time, starts])
          }
        }
        points.push([duration, starts])
        return { points, starts }
      }
      const intact = replay(recorded)
      const rounded = replay(displayed)
      return { x: 'Timp (ms)', y: 'Eveniment (1 · anulare, 2 · READY)', traces: [
        { ...trace('Evenimente la timpul inițial', [[cancelMs, 1], [readyMs, 2]]), dots: true },
        { ...trace('Evenimente la timpul afișat', [[quantize(cancelMs), 1], [quantize(readyMs), 2]]), dots: true }
      ], summary: 'Porniri cu ordinea înregistrată', value: intact.starts,
      secondary: { x: 'Timp folosit de replay (ms)', y: 'Porniri cumulate', traces: [
        trace('Ordine înregistrată', intact.points), trace('Timp afișat, READY primul la egalitate', rounded.points)
      ], summary: 'Porniri în replay-ul reconstruit', value: rounded.starts } }
    }),
  lab('lock-snapshot-freshness', 'Programare FTC', 'Cât costă un calcul făcut sub lock?',
    'Compară așteptarea buclei cu vârsta ultimului rezultat publicat.',
    String.raw`w=\max(0,t_{\mathrm{eliberare}}-t_{\mathrm{cerere}}),\qquad a=t_{\mathrm{consum}}-t_{\mathrm{captura}}`,
    [slider('startMs', 'Începutul calculului workerului (ms)', 15, 45, 5, 35),
      slider('workMs', 'Durata calculului (ms)', 10, 60, 5, 30),
      slider('maxAgeMs', 'Vârsta maximă a unei probe (ms)', 20, 100, 5, 45)],
    'La 0 ms există deja un rezultat. Workerul captează o probă nouă când începe calculul și o publică după ce termină. Compară ce se întâmplă la verificările planificate la 40, 50 și 60 ms cu setările inițiale.',
    'Dacă workerul ține lock-ul în timpul calculului, prima citire concurentă așteaptă. Cu publicare atomică, verificările pot continua și văd rezultatul anterior până la publicare. Vârsta acelui rezultat poate depăși limita înainte să apară unul nou.',
    'Un singur calcul sintetic, cu aceeași durată în ambele variante. Bucla încearcă să citească din 10 în 10 ms și sare peste verificările care au trecut în timp ce era blocată. Captura este la începutul calculului. Copierea intrării și publicarea sunt instantanee în model. Costurile JVM, hardware și ale planificatorului nu sunt simulate.',
    ['De ce rezultatul publicat la 65 ms are deja 30 ms vechime?', 'Ce devine indisponibil dacă limita de vârstă este mai scurtă decât durata calculului?'], [999549, 999550],
    ({ startMs, workMs, maxAgeMs }) => {
      const duration = 120
      const publishedAt = startMs + workMs
      const waits = []
      const blockingAges = []
      const snapshotAges = []
      let lastBlockingCheck = -1
      let expiredDuringWork = 0
      for (let planned = 0; planned <= duration; planned += 10) {
        const calculating = planned >= startMs && planned < publishedAt
        const snapshotAge = planned - (planned < publishedAt ? 0 : startMs)
        snapshotAges.push([planned, snapshotAge])
        if (calculating && snapshotAge > maxAgeMs) expiredDuringWork++
        if (planned > lastBlockingCheck) {
          const actual = calculating ? publishedAt : planned
          waits.push([planned, actual - planned])
          blockingAges.push([actual, actual - (actual < publishedAt ? 0 : startMs)])
          lastBlockingCheck = actual
        }
      }
      return { x: 'Moment planificat (ms)', y: 'Așteptare la citire (ms)', traces: [
        { ...trace('Citire cu lock ținut de worker', waits), dots: true },
        trace('Citire din snapshot atomic · idealizată', [[0, 0], [duration, 0]])
      ], summary: 'Așteptare maximă la lock (ms)', value: Math.max(...waits.map(([, wait]) => wait)),
      secondary: { x: 'Momentul verificării efective (ms)', y: 'Vârsta probei disponibile (ms)', traces: [
        { ...trace('Citire cu lock', blockingAges), dots: true },
        { ...trace('Citire din snapshot atomic', snapshotAges), dots: true },
        trace('Limită de vârstă', [[0, maxAgeMs], [duration, maxAgeMs]])
      ], summary: 'Verificări cu snapshot expirat în timpul calculului', value: expiredDuringWork } }
    }),
  lab('command-group-requirements', 'Programare FTC', 'Când revine comanda implicită după o secvență?',
    'Urmărește cât timp grupul rezervă Drive după ce alinierea șasiului s-a terminat.',
    String.raw`R(\mathrm{grup})=R(\mathrm{aliniere})\cup R(\mathrm{brat})`,
    [slider('driveTicks', 'Durata alinierii (iterații)', 1, 8, 1, 3),
      slider('armTicks', 'Durata comenzii brațului (iterații)', 1, 12, 1, 4)],
    'Pornește cu 3 iterații pentru aliniere și 4 pentru braț. Pe primul grafic urmărește când se termină alinierea și când se eliberează Drive. Pe al doilea compară prima execuție a comenzii implicite.',
    'Grupul FTCLib păstrează reuniunea cerințelor până la sfârșit. Cu două comenzi programate separat, coordonatorul poate lăsa Drive liber după aliniere, dacă mișcarea brațului permite acest lucru.',
    'Model discret bazat pe FTCLib 2.1.1. Prima iterație este 1, iar alinierea începe înainte de ea. Un interval pentru iterația k descrie faza execute din iterația k. Comanda implicită cere doar Drive, se inițializează la finalul iterației care eliberează Drive și execută la următoarea. Modelul exclude cereri concurente și STOP.',
    ['De ce comanda implicită nu revine imediat ce se încheie alinierea din grup?', 'Când ar fi greșit să lași șasiul liber cât timp brațul încă se mișcă?'], [999536, 999539],
    ({ driveTicks, armTicks }) => {
      const lastGroupTick = driveTicks + armTicks
      const end = lastGroupTick + 3
      const interval = (first, afterLast) => [[1, 0], [first, 0], [first, 1], [afterLast, 1], [afterLast, 0], [end, 0]]
      const onwards = first => [[1, 0], [first, 0], [first, 1], [end, 1]]
      return { x: 'Iterația schedulerului', y: 'Execută sau rezervă resursa (0/1)', traces: [
        trace('Grupul rezervă Drive', interval(1, lastGroupTick + 1)),
        trace('Comanda de aliniere execută', interval(1, driveTicks + 1)),
        trace('Comanda brațului execută', interval(driveTicks + 1, lastGroupTick + 1))
      ], summary: 'Iterații în care grupul rezervă Drive după aliniere', value: lastGroupTick - driveTicks,
      secondary: { x: 'Iterația schedulerului', y: 'Comanda implicită execută (0/1)', traces: [
        trace('Comenzi programate separat', onwards(driveTicks + 1)),
        trace('Într-un grup secvențial', onwards(lastGroupTick + 1))
      ], summary: 'Prima execuție a comenzii implicite după grup', value: lastGroupTick + 1 } }
    }),
  lab('servo-arrival-feedback', 'Fizică și hardware', 'Când a ajuns servo-ul la poziția comandată?',
    'Compară un temporizator fix cu confirmarea din probe fizice succesive.',
    String.raw`e_k=|\theta_k-\theta_{\mathrm{ref}}|,\qquad e_k\le 2^{\circ}\quad\text{timp de 100 ms}`,
    [slider('speed', 'Viteză ipotetică (°/s)', 60, 240, 10, 180),
      slider('limit', 'Capăt disponibil în model (°)', 65, 90, 1, 90),
      slider('gap', 'Pauză în feedback începând la 360 ms (ms)', 0, 200, 20, 0)],
    'Ținta este 90° și timerul permite următorul pas la 400 ms. Încearcă un capăt disponibil de 75°. Revino la 90°, apoi setează pauza semnalului la 100 ms.',
    'Confirmarea cere probe noi în toleranță, apoi o fereastră de 100 ms. O pauză de cel puțin 40 ms între probe întrerupe fereastra. Un capăt sub banda țintei împiedică orice confirmare.',
    'Date sintetice: pornire la 30°, viteză constantă, probe la 20 ms, feedback ideal în grade și pas de simulare de 10 ms. Capătul este o constrângere a modelului; testarea reală nu se face forțând un opritor.',
    ['De ce timerul poate permite pasul chiar dacă poziția nu poate fi atinsă?', 'De ce repetarea aceleiași valori din cache nu dovedește o fereastră de 100 ms?'], [999474, 999511],
    ({ speed, limit, gap }) => {
      const duration = 900
      const target = 90
      const timerMs = 400
      const sampleMs = 20
      const staleMs = 40
      const holdMs = 100
      const actual = series(duration, 90, time => Math.min(limit, 30 + speed * time / 1000))
      const samples = []
      const permission = []
      let lastSample = -Infinity
      let inBandSince = null
      let ready = false
      let confirmedAt = null
      for (const [time, angle] of actual) {
        if (time - lastSample >= staleMs) {
          inBandSince = null
          ready = false
        }
        if (time % sampleMs === 0 && (time < 360 || time >= 360 + gap)) {
          lastSample = time
          samples.push([time, angle])
          if (Math.abs(angle - target) <= 2) {
            inBandSince ??= time
            ready = time - inBandSince >= holdMs
            if (ready) confirmedAt ??= time
          } else {
            inBandSince = null
            ready = false
          }
        }
        const nextPermission = Number(ready)
        const previous = permission.at(-1)?.[1] ?? nextPermission
        if (nextPermission !== previous) permission.push([time, previous])
        permission.push([time, nextPermission])
      }
      return { x: 'Timp (ms)', y: 'Poziție (°)', traces: [
        trace('Țintă', [[0, target], [duration, target]]), trace('Unghi fizic simulat', actual),
        { ...trace('Probe de feedback noi', samples), dots: true }
      ], secondary: { x: 'Timp (ms)', y: 'Permisiune pentru următorul pas (0/1)', traces: [
        trace('Timer fix', [[0, 0], [timerMs, 0], [timerMs, 1], [duration, 1]]),
        trace('Confirmare din feedback', permission)
      ], summary: confirmedAt === null ? 'Poziție neconfirmată până la (ms)' : 'Prima confirmare (ms)',
      value: confirmedAt ?? duration } }
    }),
  lab('watchdog-rearm', 'Programare FTC', 'Termenul watchdogului și rearmarea după fault',
    'Compară expirarea heartbeatului, prima verificare a ownerului și reluarea comenzii.',
    String.raw`t_{\mathrm{exp}}=t_h+T,\qquad t_{\mathrm{det}}=\min\{t_k:t_k\ge t_{\mathrm{exp}}\}`,
    [slider('timeoutMs', 'Termen de la ultimul heartbeat (ms)', 30, 180, 10, 80),
      slider('resumeMs', 'Sfârșitul pauzei ownerului (ms)', 40, 220, 10, 140)],
    'Ultimul heartbeat este la 0 ms. Ownerul sare peste iterațiile de la 40 ms până la reluare. Datele revin la 240 ms, butonul se eliberează la 280 ms și este apăsat din nou la 340 ms. Mută reluarea la 40 ms pentru comparația fără pauză.',
    'Termenul este o valoare de pe ceas. Un watchdog local poate schimba comanda abia la o iterație care observă expirarea. După revenirea datelor, compară reluarea automată cu o regulă care cere neutru și o apăsare nouă.',
    'Model sintetic cu pas de 10 ms și aceeași bază de timp pentru toate evenimentele. După recuperare vine câte o probă nouă la 20 ms. În pauză graficul păstrează ultima comandă din model. Nu reprezintă comportamentul firmware-ului, latența comunicației sau oprirea fizică a unui mecanism.',
    ['De ce scurtarea termenului poate lăsa momentul detecției neschimbat?', 'La ce moment poate porni din nou o acțiune dacă butonul era încă ținut la recuperare?'], [999514, 999577],
    ({ timeoutMs, resumeMs }) => {
      const duration = 400
      const recoveryMs = 240
      const gapStartMs = 40
      const releaseMs = 280
      const pressMs = 340
      let output = 1
      let autoOutput = 1
      let faultAt = null
      let rearmAt = null
      let sawNeutral = false
      const age = []
      const checks = []
      const commands = []
      const autoCommands = []
      const button = []
      for (let time = 0; time <= duration; time += 10) {
        const fresh = time >= recoveryMs
        const ageMs = fresh ? (time - recoveryMs) % 20 : time
        const pressed = time < releaseMs || time >= pressMs
        age.push([time, ageMs])
        button.push([time, Number(pressed)])
        if (time < gapStartMs || time >= resumeMs) {
          checks.push([time, ageMs])
          if (ageMs >= timeoutMs) faultAt ??= time
          const healthy = ageMs < timeoutMs
          autoOutput = Number(healthy && pressed)
          if (faultAt !== null && healthy) {
            if (!pressed) sawNeutral = true
            else if (sawNeutral) rearmAt ??= time
          }
          output = Number(healthy && pressed && (faultAt === null || rearmAt !== null))
        }
        commands.push([time, output])
        autoCommands.push([time, autoOutput])
      }
      const stepPoints = samples => samples.flatMap(([time, value], index) => {
        const previous = samples[index - 1]?.[1] ?? value
        return previous === value ? [[time, value]] : [[time, previous], [time, value]]
      })
      return { x: 'Timp (ms)', y: 'Vârsta heartbeatului (ms)', traces: [
        trace('Vârstă', age),
        { ...trace('Verificări ale ownerului', checks), dots: true },
        trace('Termen', [[0, timeoutMs], [duration, timeoutMs]])
      ], summary: 'Întârziere între expirare și detecție (ms)', value: faultAt - timeoutMs,
      secondary: { x: 'Timp (ms)', y: 'Comandă (0/1)', traces: [
        trace('Buton', stepPoints(button)), trace('Reluare automată la date proaspete', stepPoints(autoCommands)),
        trace('Rearmare cu apăsare nouă', stepPoints(commands))
      ], summary: 'Prima comandă după rearmare (ms)', value: rearmAt } }
    }),
  lab('worker-result-age', 'Programare FTC', 'Coada workerului și vârsta rezultatului',
    'Compară un worker cu FIFO și unul care păstrează doar ultima probă în așteptare.',
    String.raw`a=t_{\mathrm{final}}-t_{\mathrm{cap}},\qquad \mathrm{acceptare}:\ a\le A_{\max}\ \land\ g_{\mathrm{job}}=g_{\mathrm{curent}}`,
    [slider('workMs', 'Durata calculului (ms)', 10, 100, 10, 50),
      slider('maxAgeMs', 'Vârsta maximă acceptată (ms)', 20, 200, 10, 80),
      slider('switchMs', 'Momentul schimbării țintei (ms)', 40, 360, 20, 120)],
    'Pornește cu probe la 20 ms și calcule de 50 ms. Compară graficele, apoi scade calculul la 10 ms. Mută momentul schimbării țintei la 100 ms.',
    'FIFO procesează probele în ordine. Dacă probele vin mai repede decât se termină calculele, așteptarea se acumulează. Înlocuirea probei în așteptare nu oprește calculul început. La final, rezultatele pentru ținta anterioară se resping chiar dacă sunt încă proaspete.',
    'Model determinist, o sesiune, un singur worker per simulare și cel mult o probă în așteptare pentru politica „ultima probă”. La același timp se schimbă ținta, se capturează proba, se validează rezultatul terminat și apoi se poate începe alt calcul. Citirea rezultatului este instantanee în model.',
    ['Dacă mărești toleranța de vârstă, poate trece un rezultat pentru ținta veche?', 'Când ultima probă ar pierde evenimente pe care FIFO le păstrează?'], [999547, 999548],
    ({ workMs, maxAgeMs, switchMs }) => {
      const duration = 400
      const probePeriod = 20
      const generationAt = time => Number(time >= switchMs)
      const runWorker = keepLatest => {
        const pending = []
        const backlog = []
        const ages = []
        const rejected = []
        let job = null
        let accepted = 0
        for (let time = 0; time <= duration; time += 10) {
          if (time < duration && time % probePeriod === 0) {
            if (keepLatest) pending.length = 0
            pending.push(time)
          }
          if (job?.finish === time) {
            const age = time - job.capture
            const point = [time, age]
            if (age <= maxAgeMs && generationAt(job.capture) === generationAt(time)) accepted++
            else rejected.push(point)
            ages.push(point)
            job = null
          }
          if (!job && pending.length) {
            job = { capture: pending.shift(), finish: time + workMs }
          }
          backlog.push([time, pending.length])
        }
        return { backlog, ages, rejected, accepted }
      }
      const fifo = runWorker(false)
      const latest = runWorker(true)
      return { x: 'Timp (ms)', y: 'Probe în așteptare', traces: [
        trace('FIFO', fifo.backlog), trace('Ultima probă', latest.backlog)
      ], summary: 'Rezultate FIFO acceptate', value: fifo.accepted,
      secondary: { x: 'Timpul finalizării (ms)', y: 'Vârsta la finalizare (ms)', traces: [
        { ...trace('Vârstă FIFO', fifo.ages), dots: true },
        { ...trace('Vârstă ultima probă', latest.ages), dots: true },
        trace('Vârsta maximă acceptată', [[0, maxAgeMs], [duration, maxAgeMs]]),
        ...[ ['Respins · FIFO', fifo], ['Respins · ultima probă', latest] ]
          .filter(([, run]) => run.rejected.length)
          .map(([label, run]) => ({ ...trace(label, run.rejected), dots: true }))
      ], summary: 'Rezultate acceptate cu ultima probă', value: latest.accepted } }
    }),
  lab('pid', 'Control clasic', 'PID și cele trei metode anti-windup',
    'Compară aceeași plantă și aceleași câștiguri cu patru reguli de integrare.',
    String.raw`\dot y=(u-y)/0.45,\qquad u=\operatorname{clip}(K_Pe+I_u-K_D\dot y)`,
    [slider('kp', 'Kₚ', 0, 4, 0.05, 1.2), slider('ki', 'Kᵢ (s⁻¹)', 0, 4, 0.05, 1.8), slider('kd', 'Kᴅ (s)', 0, 0.35, 0.01, 0.08), slider('limit', 'Limită simetrică', 0.7, 1.5, 0.05, 1), slider('anti', 'Kaw (s⁻¹)', 0, 20, 0.5, 5)],
    'Lasă ținta de 1,6 să rămână imposibilă între 0,5 și 3,5 s. Compară ieșirile după coborârea țintei la 0,65. Setează câștigurile la zero pe rând ca să izolezi termenii.',
    'Fără anti-windup, integrala acumulată poate ține comanda la limită după coborârea țintei. Integrarea condiționată oprește numai actualizările care adâncesc saturația.',
    'Plantă de ordinul întâi, mărimi normalizate, Euler la 10 ms și D pe ieșire. Limita integrală din acest model coincide numeric cu limita actuatorului.',
    ['De ce nu ajunge ieșirea la 1,6?', 'Când trebuie lăsată integrala să se actualizeze chiar dacă actuatorul este saturat?'], [999482, 999487, 999495, 999627, 999691, 999692, 999690],
    (p) => {
      const methods = [['none', 'Fără protecție'], ['clamp', 'Limitare I'], ['conditional', 'Integrare condiționată'], ['back', 'Back-calculation']]
      const runs = methods.map(([method, name]) => [name, pidResponse(p, method)])
      return { x: 'Timp (s)', y: 'Ieșire normalizată', traces: [
        trace('Țintă', [[0, 0], [0.5, 0], [0.5, 1.6], [3.5, 1.6], [3.5, 0.65], [8, 0.65]]),
        ...runs.map(([name, data]) => trace(name, data.map(({ t, velocity }) => [t, velocity])))
      ], secondary: { x: 'Timp (s)', y: 'Comandă executată', traces: runs.map(([name, data]) => trace(name, data.map(({ t, output }) => [t, output]))) } }
    }),
  lab('derivative', 'Control clasic', 'Derivative kick și filtrare separată',
    'Compară derivarea erorii cu derivarea măsurătorii și observă efectul unui filtru pe D.',
    String.raw`D_e=K_D\Delta e/\Delta t,\quad D_y=-K_D\Delta y/\Delta t`,
    [slider('kd', 'Kᴅ (comandă·s/TPS)', 0, 0.006, 0.0001, 0.001), slider('amplitude', 'Zgomot (TPS)', 0, 30, 1, 10), slider('tau', 'Constanta filtrului D (s)', 0.01, 0.3, 0.01, 0.07)],
    'Setează zgomotul la zero. Citește impulsul pentru saltul de la 1500 la 2000 TPS în 10 ms, apoi adaugă zgomot.',
    'Derivata erorii vede saltul referinței imediat. Derivata pe măsurătoare se schimbă pe măsură ce viteza răspunde. Filtrul reduce vârfurile și întârzie reacția.',
    'Răspunsul vitezei este un semnal modelat independent de cele trei comenzi D. Graficul izolează termenul D.',
    ['Care este derivata erorii la salt, dacă viteza este constantă?', 'Ce pierde un filtru D foarte lent?'], [999487, 999523, 999689],
    ({ kd, amplitude, tau }) => {
      const dt = 0.01
      let previousSpeed = 1500
      let previousError = 0
      let filtered = 0
      const points = [[], [], []]
      for (let k = 0; k <= 200; k++) {
        const t = k * dt
        const base = 1500 + 500 * -Math.expm1(-Math.max(t - 0.5, 0) / 0.3)
        const speed = base + amplitude * noise(k)
        const error = (t < 0.5 ? 1500 : 2000) - speed
        const onError = kd * (error - previousError) / dt
        const onMeasurement = -kd * (speed - previousSpeed) / dt
        filtered += -Math.expm1(-dt / tau) * (onMeasurement - filtered)
        for (const [i, value] of [onError, onMeasurement, filtered].entries()) points[i].push([t, value])
        previousSpeed = speed
        previousError = error
      }
      return { x: 'Timp (s)', y: 'Termen D', traces: ['Pe eroare', 'Pe măsurătoare', 'D filtrat'].map((name, i) => trace(name, points[i])) }
    }),
  lab('voltage-comp', 'Control clasic', 'Compensarea tensiunii',
    'Separă duty cycle-ul cerut de tensiunea medie disponibilă.',
    String.raw`U_{\mathrm{executat}}=V_{\mathrm{bat}}\min(1,U_{\mathrm{dorit}}/V_{\mathrm{bat}})`,
    [slider('desired', 'Tensiune dorită (V)', 1, 15, 0.1, 9), slider('ref', 'Tensiune de calibrare (V)', 8, 15, 0.1, 12)],
    'Urmărește ce se întâmplă la 10, 12 și 14 V. Crește tensiunea dorită peste tensiunea disponibilă.',
    'Cu compensare, tensiunea livrată rămâne aproape de țintă cât timp există rezervă de comandă.',
    'PWM unipolar ideal și comandă pozitivă. Sunt excluse limitele de curent și căderile din driver.',
    ['Ce duty cycle cere o țintă de 6 V la 10 V?', 'Ce tensiune se poate obține la 100% duty dacă bateria este la 9 V?'], [999486, 999490],
    ({ desired, ref }) => {
      const batterySeries = value => series(7, 140, x => value(x + 8)).map(([x, y]) => [x + 8, y])
      return { x: 'Tensiunea bateriei (V)', y: 'Tensiune medie (V)', traces: [
        trace('Țintă', [[8, desired], [15, desired]]), trace('Cu compensare', batterySeries(v => Math.min(v, desired))),
        trace('Duty calibrat fix', batterySeries(v => v * Math.min(1, desired / ref)))] }
    }),
  lab('hysteresis', 'Control clasic', 'Bang-Bang și histerezis cu memorie',
    'Arată de ce aceeași eroare poate produce o comandă diferită când istoricul este diferit.',
    String.raw`b_k=\begin{cases}1&e_k>e_{\mathrm{on}}\\0&e_k\le e_{\mathrm{off}}\\b_{k-1}&\text{altfel}\end{cases}`,
    [slider('on', 'Prag ON (TPS)', 40, 85, 1, 60), slider('off', 'Prag OFF (TPS)', 10, 40, 1, 25), slider('amplitude', 'Zgomot (TPS)', 0, 30, 1, 14)],
    'Compară un singur prag ON cu o pereche ON/OFF. Apropie pragurile și observă comutările.',
    'Între praguri, ieșirea depinde de starea anterioară. Boost-ul rămâne pornit până când eroarea a scăzut suficient.',
    'Semnal de eroare prescris. Comanda afișată poate arăta comutarea, fără să modifice semnalul din acest experiment.',
    ['Ce se întâmplă la 40 TPS după un vârf de 70 TPS?', 'Ce se întâmplă la 40 TPS după ce eroarea a fost 0 TPS?'], [999509, 999518],
    ({ on, off, amplitude }) => {
      let enabled = false
      let previousDirect = 0
      let previousState = 0
      const direct = []
      const remembered = []
      const error = series(6, 300, t => {
        const value = 40 + 35 * Math.sin(2.4 * t - 1.2) + amplitude * noise(Math.round(t * 50))
        const nextDirect = Number(value > on)
        enabled = enabled ? value > off : value > on
        const nextState = Number(enabled)
        direct.push([t, previousDirect], [t, nextDirect])
        remembered.push([t, previousState], [t, nextState])
        previousDirect = nextDirect
        previousState = nextState
        return value
      })
      return { x: 'Timp (s)', y: 'Eroare (TPS)', traces: [trace('Eroare', error), trace('ON', [[0, on], [6, on]]), trace('OFF', [[0, off], [6, off]])],
        secondary: { x: 'Timp (s)', y: 'Boost (0 sau 1)', traces: [trace('Un prag', direct), trace('Histerezis', remembered)] } }
    }),
  lab('flywheel-recovery', 'Control clasic', 'Recuperare flywheel cu P + F și boost',
    'Compară viteza și duty-ul după aceeași cădere instantanee de viteză.',
    String.raw`\dot y=(2000u-y)/\tau,\quad e=1500-y,\quad u_b=\operatorname{clip}_{[0,1]}(0.75+K_pe)`,
    [slider('drop', 'Cădere la t = 1 s (TPS)', 0, 400, 5, 70), slider('kp', 'Kₚ (duty/TPS)', 0, 0.008, 0.0005, 0.002),
      slider('on', 'Prag ON (TPS)', 50, 100, 1, 60), slider('off', 'Prag OFF (TPS)', 5, 45, 1, 25), slider('tau', 'Constanta motorului (s)', 0.15, 0.8, 0.05, 0.35)],
    'Începe cu o cădere de 70 TPS. Urmărește comanda la 1 s, apoi crește Kₚ până când și P + F ajunge la plafon. Micșorează căderea sub pragul ON și compară din nou.',
    'Boost-ul trece la duty 1 peste pragul ON și revine la P + F la pragul OFF sau mai jos. Acolo unde P + F este deja la 1, cele două variante au aceeași comandă.',
    'Model ipotetic de ordinul întâi. Pas de comandă 20 ms, duty constant între pași, baterie fixă și cădere aplicată instantaneu. Curbele reprezintă viteză și comandă, fără măsurători reale.',
    ['La ce abatere ajunge P + F singur la 1 în configurația inițială?', 'În ce porțiune ajută boost-ul dacă ambele comenzi pleacă de la 1?'], [999508, 999518], flywheelRecovery),
  lab('filters', 'Filtrare și estimare', 'SMA, EMA și mediană',
    'Compară întârzierea, reacția la un impuls aberant și păstrarea unei căderi reale.',
    String.raw`\hat y_k=\hat y_{k-1}+(1-e^{-\Delta t/T})(y_k-\hat y_{k-1})`,
    [slider('tau', 'T pentru EMA (s)', 0.03, 0.6, 0.01, 0.15), slider('window', 'Fereastră SMA/mediană (probe)', 3, 21, 2, 7), slider('amplitude', 'Zgomot (TPS)', 0, 60, 1, 20),
      slider('jitter', 'Variație dt (%)', 0, 80, 5, 50)],
    'Compară vârful fals de la proba 34 cu căderea reală care începe la 2,1 s. Schimbă frecvența efectivă prin jitter.',
    'Mediana respinge un impuls izolat într-o fereastră majoritar curată. EMA cu α dinamic ține cont de durata efectivă a pasului.',
    'Semnal și zgomot deterministe, filtru cauzal cu stare. Fereastra exprimată în probe are durată variabilă în timp.',
    ['Care filtru elimină cel mai bine impulsul izolat?', 'Cum se poate pierde scăderea reală dacă mărești fereastra?'], [999522, 999551, 999508, 999695],
    ({ tau, window, amplitude, jitter }) => {
      let t = 0
      let ema = 1600
      const buffer = []
      const points = [[], [], [], [], []]
      for (let k = 0; k <= 160; k++) {
        const dt = 0.035 * (1 + jitter / 100 * Math.sin(k * 1.73))
        const actual = 1600 - (t < 2.1 ? 0 : 230 * Math.exp(-(t - 2.1) / 0.35))
        const sample = actual + amplitude * noise(k) + (k === 34 ? 220 : 0)
        buffer.push(sample)
        if (buffer.length > window) buffer.shift()
        const sma = buffer.reduce((sum, value) => sum + value, 0) / buffer.length
        const sorted = [...buffer].sort((a, b) => a - b)
        const median = (sorted[Math.floor((sorted.length - 1) / 2)] + sorted[Math.floor(sorted.length / 2)]) / 2
        ema += -Math.expm1(-dt / tau) * (sample - ema)
        for (const [i, value] of [actual, sample, sma, ema, median].entries()) points[i].push([t, value])
        t += dt
      }
      return { x: 'Timp (s)', y: 'Viteză (TPS)', traces: ['Semnal real simulat', 'Măsurat simulat', 'SMA', 'EMA', 'Mediană'].map((name, i) => trace(name, points[i])) }
    }),
  lab('kalman', 'Filtrare și estimare', 'Kalman scalar, model și măsurători lipsă',
    'Urmărește ce se întâmplă cu estimarea și incertitudinea atunci când senzorul tace.',
    String.raw`\hat x^- = \hat x + Bu,\quad P^- = P+Q,\quad K=\tfrac{P^-}{P^-+R}`,
    [slider('q', 'Q pe pas (unități²)', 0.01, 4, 0.01, 0.3), slider('r', 'R (unități²)', 0.1, 16, 0.1, 4), slider('missing', 'Gol de observație (probe)', 0, 30, 1, 15),
      slider('model', 'Increment folosit de model (%)', 0, 100, 5, 100),
      slider('amplitude', 'Amplitudinea zgomotului simulat (unități)', 0, 6, 0.1, 3)],
    'Păstrează zgomotul simulat fix și modifică R. Compară câștigul, RMSE și estimarea. Mărește apoi fereastra fără observații.',
    'Fără observație se face doar predicția. P crește cu Q la fiecare pas. La revenirea măsurătorilor, câștigul tinde să fie mai mare.',
    'Model scalar cu increment cunoscut aproximativ și observație directă. Forma standard presupune erori necorelate. Zgomotul simulat folosește aceeași secvență deterministă la orice R. Amplitudinea ei este reglabilă separat.',
    ['Cât crește P în cinci pași fără măsurătoare?', 'Ce se întâmplă dacă ai un model greșit și Q foarte mic?'], [999552, 999554, 999555, 999696],
    ({ q, r, missing, model, amplitude }) => {
      let x = 0
      let trueX = 0
      let variance = 1
      const actual = []
      const samples = []
      const estimate = []
      const uncertainty = []
      const predictedUncertainty = []
      const gains = []
      let squaredError = 0
      for (let k = 0; k <= 99; k++) {
        const increment = k > 15 && k <= 64 ? 0.35 : 0
        trueX += increment
        x += increment * model / 100
        variance += q
        predictedUncertainty.push([k, variance])
        if (k < 30 || k >= 30 + missing) {
          const measured = trueX + amplitude * noise(k)
          const gain = variance / (variance + r)
          gains.push([k, gain])
          x += gain * (measured - x)
          variance *= 1 - gain
          samples.push([k, measured])
        }
        actual.push([k, trueX])
        estimate.push([k, x])
        uncertainty.push([k, variance])
        squaredError += (x - trueX) ** 2
      }
      return { x: 'Probă', y: 'Stare (unități)', traces: [trace('Stare simulată', actual), { ...trace('Observație', samples), dots: true }, trace('Estimare Kalman', estimate)],
        summary: 'RMSE pe rularea simulată (unități)', value: Math.sqrt(squaredError / actual.length),
        secondary: { x: 'Probă', y: 'Varianță (unități²)', traces: [
          trace('P după procesarea probei', uncertainty), trace('P înainte de corecție', predictedUncertainty)
        ] },
        extraCharts: [{ x: 'Probă', y: 'Câștig Kalman (0–1)', xDomain: [0, 99], traces: [
          { ...trace('K la corecție', gains), dots: true }
        ] }] }
    }),
  lab('camera-offset', 'Filtrare și estimare', 'Unde este centrul robotului față de cameră?',
    'Reconstruiește centrul dintr-o observație ideală a unui tag și din poziția camerei pe șasiu.',
    String.raw`T_{F\leftarrow R}=T_{F\leftarrow T}\,T_{C\leftarrow T}^{-1}\,T_{R\leftarrow C}^{-1}`,
    [slider('heading', 'Heading robot (°)', -180, 180, 5, 90),
      slider('forward', 'Offsetul camerei spre înainte (cm)', -30, 30, 1, 20),
      slider('left', 'Offsetul camerei spre stânga (cm)', -30, 30, 1, 10)],
    'Rotește robotul și urmărește lentila în jurul centrului. Adu apoi ambele offseturi la zero pentru a suprapune cele două puncte.',
    'Distanța dintre cameră și centru rămâne constantă la rotație. Coordonatele decalajului se schimbă în reperul de teren.',
    'Model geometric plan, cu montura aliniată unghiular. Observația relativă este generată ideal, fără câmp vizual, ocluzii sau zgomot. Axele sunt X înainte și Y spre stânga pe robot.',
    ['Ce se schimbă în offsetul pe teren când heading-ul crește cu 180°?', 'De ce o poziție corectă a lentilei nu este direct poziția șasiului?'],
    [999503, 999489, 999556],
    ({ heading, forward, left }) => {
      const rotate = ([x, y], radians) => {
        const c = Math.cos(radians)
        const s = Math.sin(radians)
        return [c * x - s * y, s * x + c * y]
      }
      const theta = heading * Math.PI / 180
      const tag = [2, 1.5]
      const tagHeading = Math.PI
      const mounting = [forward / 100, left / 100]
      const [mountX, mountY] = rotate(mounting, theta)
      const measuredTag = rotate([tag[0] - (1 + mountX), tag[1] - (1 + mountY)], -theta)
      const measuredTagHeading = tagHeading - theta
      const cameraHeading = tagHeading - measuredTagHeading
      const [tagX, tagY] = rotate(measuredTag, cameraHeading)
      const camera = [tag[0] - tagX, tag[1] - tagY]
      const [dx, dy] = rotate(mounting, cameraHeading)
      const robot = [camera[0] - dx, camera[1] - dy]
      return { x: 'Teren X (m)', y: 'Teren Y (m)', equalAxes: true,
        traces: [
          trace('Centrul către lentilă', [robot, camera]),
          { ...trace('Tag în teren', [tag]), dots: true },
          { ...trace('Lentilă în teren', [camera]), dots: true },
          { ...trace('Centru reconstruit', [robot]), dots: true }
        ],
        summary: 'Eroare dacă tratezi lentila drept centru (cm)', value: Math.hypot(dx, dy) * 100
      }
    }),
  lab('landmark-association', 'Filtrare și estimare', 'Ce reper a generat detecția?',
    'Compară trei poziții ale robotului care explică prima detecție și folosește a doua distanță pentru a le evalua.',
    String.raw`x=m_i-z_1,\qquad d^2=\left(\frac{z_2-(m_j-x)}{\sigma}\right)^2`,
    [slider('visible', 'A doua detecție (0 absentă, 1 prezentă)', 0, 1, 1, 1),
      slider('range', 'Distanța celei de-a doua detecții (m)', 1.65, 3.75, 0.05, 2.5)],
    'Ascunde a doua detecție. Apoi activeaz-o și compară distanțele de 2,50 m, 2,25 m și 3,50 m.',
    'Un scor mai mic indică o potrivire geometrică mai bună. Două ipoteze pot trece poarta sau pot avea același scor.',
    'Hartă pe o axă, heading fix și prima detecție exactă la 1 m. Pentru a doua detecție, σ = 0,20 m și pragul este d² = 9. Fiecare detecție reprezintă un reper distinct din fața robotului. Scorurile nu sunt probabilități.',
    ['De ce ipoteza C trece când avem o singură detecție?', 'Care ipoteze au același scor la 2,25 m?'],
    [999562, 999563],
    ({ visible, range }) => {
      const landmarks = [{ name: 'A', position: 3 }, { name: 'B', position: 4 }, { name: 'C', position: 5.5 }]
      const sigma = 0.2
      const threshold = 9
      const dots = (label, points) => ({ ...trace(label, points), dots: true })
      const hypotheses = landmarks.map(first => {
        const position = first.position - 1
        const followups = landmarks
          .filter(point => point !== first && point.position > position)
          .map(point => ({ name: point.name, score: ((range - (point.position - position)) / sigma) ** 2 }))
        const best = followups.reduce((lowest, point) => !lowest || point.score < lowest.score ? point : lowest, null)
        return { first, position, best, passes: !visible || (best !== null && best.score <= threshold + 1e-12) }
      })

      const feasible = hypotheses.filter(candidate => candidate.passes)
      const description = ({ first, best, passes }) => {
        if (!visible) return `Prima detecție → ${first.name} · compatibilă`
        if (!best) return `Prima detecție → ${first.name} · fără al doilea reper eligibil`
        const score = best.score.toLocaleString('ro-RO', { maximumFractionDigits: 2 })
        return `${first.name} → ${best.name} · d² = ${score} · ${passes ? 'în prag' : 'respinsă'}`
      }

      return {
        x: 'Coordonată pe hartă (m)', y: 'Nivel (0 robot, 1 reper)', traces: [
          ...landmarks.map(point => dots(`Reperul ${point.name}`, [[point.position, 1]])),
          ...hypotheses.map(candidate => dots(description(candidate), [[candidate.position, 0]]))
        ],
        summary: 'Ipoteze care explică detecțiile în prag',
        value: feasible.length,
        ...(visible ? { secondary: {
          x: 'Poziția posibilă a robotului (m)', y: 'Scorul celei de-a doua detecții',
          traces: [
            ...hypotheses.filter(candidate => candidate.best).map(candidate =>
              dots(description(candidate), [[candidate.position, candidate.best.score]])),
            trace('Prag', [[2, threshold], [4.5, threshold]])
          ]
        } } : {})
      }
    }),
  lab('loop-closure', 'Filtrare și estimare', 'Cum deformează traseul o închidere greșită?',
    'Compară traseul odometric cu două ajustări ale aceluiași graf folosind pierdere pătratică și Huber.',
    String.raw`r=(t-c)/\sigma_c,\qquad J(t)=\tfrac{(t-2{,}20)^2}{2\cdot0{,}02}+\rho(r)`,
    [slider('closure', 'Capăt propus de închidere (m)', 0.6, 2.6, 0.05, 0.9),
      slider('sigma', 'Abaterea standard a închiderii (m)', 0.05, 0.3, 0.01, 0.1),
      slider('delta', 'Prag Huber (abateri standard)', 0.5, 5, 0.1, 1.5)],
    'Compară o închidere la 0,90 m cu una la 2,00 m. Apoi mărește încrederea în închiderea greșită micșorând abaterea standard.',
    'Pierderea pătratică trage mai puternic de traseu când reziduul crește. Huber limitează contribuția acestui factor la gradient.',
    'Graf scalar idealizat, cu origine ancorată, două segmente odometrice independente cu varianțe egale și un singur factor de închidere.',
    ['Când coincid soluțiile?', 'De ce poate un factor greșit cu abatere standard foarte mică să deformeze și graful robust?'],
    [999564, 999565],
    ({ closure, sigma, delta }) => {
      const odometry = 2.2
      const variance = 0.02
      const quadratic = (sigma ** 2 * odometry + variance * closure) / (sigma ** 2 + variance)
      const residual = (quadratic - closure) / sigma
      const robust = Math.abs(residual) <= delta ? quadratic
        : odometry - variance * delta / sigma * Math.sign(residual)
      const trajectory = end => [[0, 0], [1, end / 2], [2, end]]
      const odometryCost = end => (end - odometry) ** 2 / (2 * variance)
      const quadraticLoss = error => error ** 2 / 2
      const huberLoss = error => Math.abs(error) <= delta ? quadraticLoss(error)
        : delta * (Math.abs(error) - delta / 2)
      const cost = loss => series(2.8, 140,
        end => odometryCost(end) + loss((end - closure) / sigma))

      return {
        x: 'Indicele pose-ului', y: 'Poziția estimată (m)', traces: [
          trace('Odometrie', trajectory(odometry)),
          trace('Ajustare pătratică', trajectory(quadratic)),
          trace('Ajustare Huber', trajectory(robust)),
          { ...trace('Capătul propus de închidere', [[2, closure]]), dots: true }
        ],
        summary: 'Capăt estimat cu Huber (m)', value: robust,
        secondary: { x: 'Poziție terminală candidată (m)', y: 'Cost total', traces: [
          trace('Cost pătratic', cost(quadraticLoss)),
          trace('Cost cu Huber', cost(huberLoss))
        ] }
      }
    }),
  lab('regression-plateau', 'Matematică', 'Cum schimbă platoul timpul estimat în Pedro?',
    'Aplică regresia logaritmică aceleiași trepte sintetice cu mai multe estimări ale platoului.',
    String.raw`w(t)=40(1-e^{-t/0{,}40}),\qquad \widehat T=-1/m`,
    [slider('plateau', 'Platou estimat (in/s per unitate de comandă)', 34, 48, 0.5, 40),
      slider('noise', 'Amplitudinea perturbației de măsurare (in/s)', 0, 1, 0.1, 0)],
    'Începe cu platoul 40 și fără perturbație. Apoi încearcă 36 și 44 și compară timpul obținut.',
    'Punctele folosite provin din intervalul 10–80% din platoul ales. Schimbarea estimării platoului modifică atât logaritmul deficitului, cât și fereastra de date.',
    'Semnal sintetic de ordinul întâi cu T = 0,40 s. Alegerea platoului este manuală în acest laborator. Perturbația opțională este deterministă.',
    ['De ce scade estimarea lui T dacă alegi un platou prea mic?', 'Cealaltă rulare ar trebui să fie comparată în viteză sau numai în coordonate logaritmice?'],
    [999626, 999629],
    ({ plateau, noise: amplitude }) => {
      const expected = t => 40 * (1 - Math.exp(-t / 0.4))
      const measured = series(1.6, 40, t => expected(t) + amplitude * Math.sin(22 * t))
      const accepted = measured.filter(([, speed]) => speed >= 0.1 * plateau && speed <= 0.8 * plateau)
      // The reference speed makes the logarithm dimensionless and only shifts the intercept.
      const logPoints = accepted.map(([time, speed]) => [time, Math.log((plateau - speed) / 40)])
      const { slope, intercept } = fitLine(logPoints)
      const fittedSpeed = t => plateau - 40 * Math.exp(intercept + slope * t)
      const first = logPoints[0][0]
      const last = logPoints.at(-1)[0]
      return {
        x: 'Timp (s)', y: 'Viteză normalizată (in/s)', traces: [
          trace('Răspunsul adevărat', series(1.6, 100, expected)),
          trace('Reconstrucție din regresie', series(1.6, 100, fittedSpeed)),
          { ...trace('Probe acceptate', accepted), dots: true }
        ],
        summary: 'Constanta de timp estimată (s)', value: -1 / slope,
        secondary: { x: 'Timp (s)', y: 'Logaritmul deficitului normalizat', traces: [
          { ...trace('Probe din fereastra 10–80%', logPoints), dots: true },
          trace('Dreapta ajustată', [[first, intercept + slope * first], [last, intercept + slope * last]])
        ] }
      }
    }),
  lab('regression-ramp-bias', 'Matematică', 'Forward Ramp și accelerația ascunsă în pantă',
    'Compară regresia obținută în rampă cu o probă independentă la viteză constantă.',
    String.raw`V=k_S+k_Vv+k_Aa,\qquad a=b+\gamma v`,
    [slider('baseAcceleration', 'Accelerația de bază b (in/s²)', 0, 6, 0.5, 2),
      slider('correlation', 'Factorul γ dintre accelerație și viteză (s⁻¹)', 0, 0.4, 0.02, 0.2)],
    'Pune γ la zero și urmărește cum rămâne un decalaj constant. Apoi pune b la zero și verifică rularea la viteză constantă.',
    'Dreapta poate trece exact prin punctele rampei și totuși să supraestimeze tensiunea din proba de validare.',
    'Date sintetice pe sens pozitiv, fără zgomot sau saturație, cu kS = 0,50 V, kV = 0,040 V/(in/s) și kA = 0,020 V/(in/s²).',
    ['Ce se schimbă în ajustare dacă γ este zero și b rămâne pozitiv?', 'Ce informație lipsește pentru a separa kV de kA pe această singură rampă?'],
    [999626, 999629],
    ({ baseAcceleration, correlation }) => {
      const steadyVoltage = speed => 0.5 + 0.04 * speed
      const speeds = [10, 20, 30, 40]
      const training = speeds.map(speed => [speed, steadyVoltage(speed) + 0.02 * (baseAcceleration + correlation * speed)])
      const { slope, intercept } = fitLine(training)
      const predicted = speed => intercept + slope * speed
      const validation = speeds.map(speed => [speed, steadyVoltage(speed)])
      return {
        x: 'Viteză (in/s)', y: 'Tensiune (V)', traces: [
          trace('Dreapta ajustată pe rampă', [[10, predicted(10)], [40, predicted(40)]]),
          { ...trace('Probe de rampă', training), dots: true },
          { ...trace('Validare la accelerație zero', validation), dots: true }
        ],
        summary: 'Eroare de predicție la 30 in/s (V)', value: predicted(30) - steadyVoltage(30),
        secondary: { x: 'Viteză (in/s)', y: 'Tensiune prezisă minus valoarea de referință (V)', traces: [
          trace('Eroare în rampă', training.map(([speed, actual]) => [speed, predicted(speed) - actual])),
          trace('Eroare în validare', validation.map(([speed, actual]) => [speed, predicted(speed) - actual]))
        ] }
      }
    }),
  lab('route-replan-clearance', 'Control modern', 'Replanificare · Coridor și referință în timp',
    'Verifică dacă segmentul refăcut din poziția actuală mai are loc pe teren.',
    String.raw`m=d(C,[A,B])-R,\qquad u=3(t/T)^2-2(t/T)^3`,
    [slider('startY', 'Poziția nouă pe axa Y (in)', -12, 20, 1, 8),
      slider('radius', 'Raza de excludere (in)', 1, 8, 0.5, 3),
      slider('duration', 'Durata profilului didactic (s)', 2, 6, 0.5, 3)],
    'Pornește cu valorile implicite. Mută startul la 0 in, apoi schimbă doar durata și urmărește ce rămâne identic în planul terenului.',
    'Marja pozitivă înseamnă separare în model. Marja zero înseamnă atingere, iar o valoare negativă indică intrarea în zona de excludere.',
    'Segment rectiliniu cu o zonă de excludere circulară fixă. Axele desenului pot avea scări diferite. Profilul cubic din graficul temporal este didactic și nu simulează constrângerile sau feedback-ul bibliotecilor.',
    ['Poate o viteză mai mică să schimbe marja geometrică a aceleiași linii?', 'La ce poziție Y trece segmentul direct prin centrul obstacolului?'],
    [999543, 999544],
    ({ startY, radius, duration }) => {
      const start = [0, startY]
      const goal = [24, 0]
      const obstacle = [12, 4]
      const dy = -startY
      const fraction = (24 * obstacle[0] + dy * (obstacle[1] - startY)) / (24 ** 2 + dy ** 2)
      const u = Math.min(1, Math.max(0, fraction))
      const closest = [24 * u, startY + dy * u]
      const margin = Math.hypot(obstacle[0] - closest[0], obstacle[1] - closest[1]) - radius
      const exclusion = series(2 * Math.PI, 72, angle => [
        obstacle[0] + radius * Math.cos(angle), obstacle[1] + radius * Math.sin(angle)
      ]).map(([, point]) => point)
      return {
        x: 'X teren (in)', y: 'Y teren (in)', traces: [
          trace('Traseu vechi', [[0, 0], goal]),
          trace('Traseu refăcut', [start, goal]),
          trace('Limită de excludere', exclusion),
          { ...trace('Cel mai apropiat punct de pe ruta nouă', [closest]), dots: true }
        ],
        summary: 'Marja rutei noi (in)', value: margin,
        secondary: { x: 'Timp (s)', y: 'Referința Y (in)', traces: [
          trace('Y plan vechi', [[0, 0], [duration, 0]]),
          trace('Y plan refăcut', series(duration, 60, time => {
            const z = time / duration
            return startY * (1 - 3 * z ** 2 + 2 * z ** 3)
          }))
        ] }
      }
    }),
  lab('pinpoint-offset-scale', 'Control modern', 'Pinpoint · Eroare de offset și eroare de scară',
    'Compară rotația pe loc cu o deplasare dreaptă care se termină la ținta estimată.',
    String.raw`\|e(\varphi)\|=2|\varepsilon\sin(\varphi/2)|,\qquad x=\frac{r}{k}`,
    [slider('offsetError', 'Offset X configurat minus offset X real (mm)', -60, 60, 5, 20),
      slider('scale', 'Raport distanță estimată / distanță fizică', 0.6, 1.4, 0.05, 1.2)],
    'Urmărește eroarea după 90°, 180° și 360°. În al doilea grafic, citește poziția fizică unde estimarea ajunge la 60 in.',
    'Un offset greșit poate lăsa o eroare mare la jumătatea manevrei și zero la finalul turei. O scară greșită schimbă poziția fizică la care atingi ținta estimată.',
    'Model geometric idealizat pentru rotație, cu heading exact, un singur offset incorect și fără translația centrului. Modelul pe linie folosește un punct de pornire corect și oprirea la pragul estimat, fără dinamica Foresight.',
    ['Poate o tură completă fără abatere finală să valideze offsetul?', 'La raportul 0,8, câți inch parcurge fizic robotul până când estimarea indică 60 in?'],
    [999496, 999497],
    ({ offsetError, scale }) => {
      const target = 60
      const physicalAtTarget = target / scale
      const errorAtAngle = degrees => 2 * Math.abs(offsetError * Math.sin(degrees * Math.PI / 360))
      return {
        x: 'Unghi parcurs (°)', y: 'Eroare de poziție (mm)', traces: [
          trace('Eroare de offset în timpul rotației', series(360, 72, errorAtAngle))
        ],
        summary: 'Eroare de poziție la 180° (mm)', value: errorAtAngle(180),
        secondary: { x: 'Poziția fizică (in)', y: 'Poziția indicată (in)', traces: [
          trace('Localizare fără eroare de scară', [[0, 0], [100, 100]]),
          trace('Localizare cu scara aleasă', [[0, 0], [100, 100 * scale]]),
          trace('Ținta de 60 in', [[0, target], [100, target]]),
          { ...trace('Poziție fizică la atingerea țintei estimate', [[physicalAtTarget, target]]), dots: true }
        ] }
      }
    }),
  lab('pose-handoff-frames', 'Control modern', 'Pose handoff · Poziția salvată și heading-ul folosit',
    'Compară navigarea spre un marcaj fix cu deplasarea field-centric cerută de stick.',
    String.raw`d_{\mathrm{executat}}=R(\theta-\hat\theta)d,\qquad d_{\mathrm{marcaj}}=q-\hat p`,
    [slider('shift', 'Deplasarea după salvare pe axa X (in)', -12, 12, 1, 6),
      slider('headingDelta', 'Heading real minus heading folosit (°)', -90, 90, 5, 0)],
    'Lasă diferența de heading la 0° și schimbă deplasarea. Apoi fixează deplasarea la 0 in și modifică diferența de heading.',
    'Un snapshot vechi deplasează destinația calculată spre marcaj. O eroare de heading rotește atât vectorul spre marcaj, cât și direcția stickului.',
    'Model geometric idealizat. Poziția salvată este (0, 0), marcajul este (0, 24) in, iar stickul cere +X. Vectorul de navigare este aplicat integral într-un singur pas, fără feedback ulterior sau alunecare.',
    ['Care grafic se schimbă la deplasarea robotului dacă heading-ul a rămas corect?', 'Ce se întâmplă cu norma vectorului când modifici doar heading-ul folosit?'],
    [999498, 999566],
    ({ shift, headingDelta }) => {
      const radians = headingDelta * Math.PI / 180
      const cos = Math.cos(radians)
      const sin = Math.sin(radians)
      const start = [shift, 0]
      const target = [0, 24]
      const estimate = [shift - 24 * sin, 24 * cos]
      return {
        x: 'X teren (in)', y: 'Y teren (in)', traces: [
          { ...trace('Vector corect spre marcaj', [start, target]), dots: true },
          { ...trace('Vector executat cu snapshotul și heading-ul folosit', [start, estimate]), dots: true }
        ],
        summary: 'Distanța dintre destinația executată și marcaj (in)',
        value: Math.hypot(estimate[0] - target[0], estimate[1] - target[1]),
        secondary: { x: 'Componenta X a stickului', y: 'Componenta Y a stickului', traces: [
          { ...trace('Direcție cerută de stick', [[0, 0], [1, 0]]), dots: true },
          { ...trace('Direcție executată în teren', [[0, 0], [cos, sin]]), dots: true }
        ] }
      }
    }),
  lab('pedro-endpoint-gate', 'Control modern', 'Pedro 3 · Timeout și sosire confirmată',
    'Urmărește cât poate dura corecția în HOLD și câte măsurători proaspete confirmă sosirea.',
    String.raw`t>t_{\mathrm{timeout}},\qquad t_k-t_0\ge150\,\mathrm{ms}`,
    [slider('timeout', 'Timeout în HOLD (ms)', 60, 400, 10, 100),
      slider('settling', 'Intrarea în toleranța mecanismului (ms)', 80, 400, 20, 180),
      slider('framePeriod', 'Intervalul cadrelor noi (ms)', 20, 140, 20, 20)],
    'La valorile implicite, compară ieșirea din busy la 120 ms cu confirmarea la 340 ms. Apoi mărește intervalul cadrelor la 120 ms.',
    'Punctele sunt cadre noi. Linia ferestrei arată cât timp este susținut de aceste cadre și revine la zero după o pauză mai mare de 100 ms.',
    'Model idealizat cu buclă la 20 ms, pornită la primul calcul HOLD. Eroarea XY trece de la 1,30 la 0,50 in, rămânând peste pragul intern de 0,10 in. Vitezele și eroarea de heading sunt sub pragurile gate-ului. Curba descrie măsurători sintetice fără a simula dinamica robotului.',
    ['De ce bucla observă expirarea după valoarea setată?', 'De ce o măsurătoare repetată nu prelungește fereastra?'],
    [999541, 999542],
    ({ timeout, settling, framePeriod }) => {
      const row = []
      const frames = []
      const window = []
      const timeoutEvents = []
      const readyEvents = []
      let firstGood = null
      let lastFresh = null
      for (let time = 0; time <= 1000; time += 20) {
        const error = time < settling ? 1.3 : 0.5
        row.push([time, error])
        if (time > timeout && timeoutEvents.length === 0) timeoutEvents.push([time, 0])
        if (lastFresh !== null && time - lastFresh > 100) firstGood = null
        if (time % framePeriod === 0) {
          frames.push([time, error])
          lastFresh = time
          firstGood = error <= 0.75 ? (firstGood ?? time) : null
          if (firstGood !== null && time - firstGood >= 150 && readyEvents.length === 0) {
            readyEvents.push([time, time - firstGood])
          }
        }
        // A held frame only supports the duration seen at its own timestamp.
        window.push([time, firstGood === null ? 0 : lastFresh - firstGood])
      }
      return {
        x: 'Timp de la primul HOLD (ms)', y: 'Eroare XY (in)', traces: [
          trace('Eroare în model', row),
          trace('Pragul mecanismului', [[0, 0.75], [1000, 0.75]]),
          { ...trace('Cadre noi', frames), dots: true }
        ],
        summary: 'Prima observare a timeout-ului (ms)', value: timeoutEvents[0][0],
        secondary: { x: 'Timp de la primul HOLD (ms)', y: 'Durata ferestrei (ms)', traces: [
          trace('Fereastră susținută de cadre noi', window),
          trace('Pragul de 150 ms', [[0, 150], [1000, 150]]),
          { ...trace('Timeout observat', timeoutEvents), dots: true },
          ...(readyEvents.length ? [{ ...trace('Prima sosire confirmată', readyEvents), dots: true }] : [])
        ] }
      }
    }),
  lab('action-race-cleanup', 'Control modern', 'Când se termină cursa, cine oprește motorul?',
    'Compară sfârșitul unei RaceAction cu starea comenzii rămase la actuator.',
    String.raw`t_{\mathrm{final}}=\left\lceil\frac{t_{\mathrm{termen}}}{\Delta t}\right\rceil\Delta t`,
    [slider('timeout', 'Termenul timerului (ms)', 45, 205, 5, 100),
      slider('period', 'Perioada buclei (ms)', 10, 40, 5, 20),
      slider('motorFirst', 'Ordinea (0 timer primul, 1 motor primul)', 0, 1, 1, 0)],
    'Încearcă ambele ordini la termenul de 100 ms. Apoi folosește un termen de 105 ms și vezi când se observă expirarea.',
    'În ordinea timer → motor, apelul motorului lipsește din iterația finală. Comanda deja emisă dispare doar dacă ownerul o schimbă.',
    'Executare cooperativă idealizată pentru Road Runner v1.0.1. Modelul presupune o buclă regulată și afișează comanda, fără a simula viteza motorului.',
    ['Ce comandă poate rămâne după ce se termină cursa?', 'De ce diferă ultima iterație a motorului când schimbi ordinea?'],
    [999545, 999546],
    ({ timeout, period, motorFirst }) => {
      const commanded = 0.6
      const bare = [[0, 0]]
      const withCleanup = [[0, 0]]
      const motorCalls = []
      const expiry = []
      const timer = time => time < timeout
      const motor = time => {
        motorCalls.push([time, 1])
        return true
      }
      const children = motorFirst ? [motor, timer] : [timer, motor]
      for (let time = 0; ; time += period) {
        const finished = children.some(run => !run(time))
        bare.push([time, commanded])
        withCleanup.push([time, commanded])
        if (finished) {
          expiry.push([time, 0])
          withCleanup.push([time, 0], [time + 2 * period, 0])
          bare.push([time + 2 * period, commanded])
          break
        }
      }
      return {
        x: 'Timp (ms)', y: 'Comandă normalizată a motorului', traces: [
          trace('Cursă fără comandă de oprire', bare),
          trace('Cursă cu oprire explicită la final', withCleanup)
        ],
        summary: 'Ultimul apel al copilului motor (ms)', value: motorCalls.at(-1)[0],
        secondary: { x: 'Timp (ms)', y: 'Evenimente (1 motor, 0 final)', traces: [
          { ...trace('Apel motor', motorCalls), dots: true },
          { ...trace('Cursa devine terminată', expiry), dots: true }
        ] }
      }
    }),
  lab('autonomy-checkpoint', 'Control modern', 'Marker programat și checkpoint confirmat',
    'Compară progresul din plan cu distanța din proba idealizată și verifică decizia înaintea parcării.',
    String.raw`x_{\mathrm{plan}}=\min(24,v_p t),\qquad x=\min(24,v_m\max(0,\min(t,t_d)-t_0))`,
    [slider('planSpeed', 'Viteză planificată (in/s)', 8, 18, 1, 12),
      slider('measuredSpeed', 'Viteză după pornire (in/s)', 5, 16, 1, 9),
      slider('delay', 'Întârziere la pornire (s)', 0, 0.8, 0.05, 0.4),
      slider('deadline', 'Deadline pentru sosirea în B (s)', 2, 5, 0.05, 4)],
    'Încearcă mai întâi valorile implicite. Apoi mută deadline-ul la 2,80 s și verifică dacă ruta pleacă spre parcare.',
    'Un marker din plan se poate declanșa înainte ca robotul să treacă efectiv de prag. Checkpointul verificat permite plecarea după pauza de 0,35 s.',
    'Model scalar cu traseu de 24 in, viteză constantă după întârzierea t₀ și oprire instantanee la B sau la deadline-ul t_d. Presupune că poziția din model este disponibilă exact. Progresul lateral și heading-ul nu sunt simulate.',
    ['Când se declanșează markerul de deplasare dacă reduci doar viteza planificată?', 'Ce condiție împiedică plecarea la parcare după deadline?'],
    [999624, 999591],
    ({ planSpeed, measuredSpeed, delay, deadline }) => {
      const checkpoint = 24
      const threshold = 18
      const dwell = 0.35
      const fixedTime = 1.5
      const arrival = delay + checkpoint / measuredSpeed
      const observedCrossing = delay + threshold / measuredSpeed
      const scheduledCrossing = threshold / planSpeed
      const arrived = arrival <= deadline + 1e-12
      const parking = arrival + dwell
      const duration = Math.max(deadline, checkpoint / planSpeed, arrived ? parking : 0) + 0.25
      const planned = time => Math.min(checkpoint, planSpeed * time)
      const measured = time => Math.min(checkpoint, measuredSpeed * Math.max(0, Math.min(time, deadline) - delay))
      const marker = (label, time, position) => ({ ...trace(label, [[time, position]]), dots: true })

      return {
        x: 'Timp de la START (s)', y: 'Deplasare către B (in)', traces: [
          trace('Progres planificat', series(duration, 140, planned)),
          trace('Progres în modelul robotului', series(duration, 140, measured)),
          marker('Marker temporal din plan', fixedTime, planned(fixedTime)),
          marker('Marker de 18 in din plan', scheduledCrossing, threshold),
          ...(observedCrossing <= deadline + 1e-12
            ? [marker('Trecere măsurată de 18 in', observedCrossing, threshold)] : []),
          arrived ? marker('Plecare permisă spre C', parking, checkpoint)
            : marker('Deadline depășit', deadline, measured(deadline))
        ],
        summary: arrived ? 'Plecare spre C după confirmare (s)' : 'Oprit înainte de B · poziția la deadline (in)',
        value: arrived ? parking : measured(deadline)
      }
    }),
  lab('path-speed-budget', 'Control modern', 'Cât de repede poți lua același viraj?',
    'Construiește profilul pe un sfert de cerc, cu limite de accelerație laterală, rotire și frânare.',
    String.raw`a_N=v^2/R,\qquad \dot\psi=v\frac{\mathrm d\psi}{\mathrm ds},\qquad v_{i+1}^2-v_i^2=2a_T\Delta s`,
    [slider('radius', 'Raza virajului (in)', 6, 30, 1, 12),
      slider('lateralLimit', 'Limită laterală (in/s²)', 12, 96, 6, 48),
      slider('rotation', 'Rotația șasiului pe arc (°)', 0, 180, 5, 90)],
    'Pornește la 90° rotație, apoi treci la 0°. Privește plafonul de viteză și locul în care începe frânarea.',
    'Viteza profilată stă sub plafon. Frânarea poate începe înainte de porțiunea cu plafon mic, ca să-l poată respecta când ajunge acolo.',
    'Sfert de cerc, repaus la capete, maximum 36 in/s în translație, 24 in/s² tangențial și 1,50 rad/s la rotire. Modelul folosește limite independente pe componente și accelerație tangențială constantă pe celule.',
    ['De ce trebuie o trecere de calcul dinspre final spre început?', 'Ce limită domină la jumătate când șasiul se rotește cu 90°?'],
    [999623, 999625],
    ({ radius, lateralLimit, rotation }) => {
      const count = 100
      const length = Math.PI * radius / 2
      const ds = length / count
      const angularLimit = 1.5
      const maxLateralSpeed = Math.sqrt(lateralLimit * radius)
      const mechanicalCap = Math.min(36, maxLateralSpeed)
      const slope = fraction => 6 * (rotation * Math.PI / 180) * fraction * (1 - fraction) / length
      const cellLimit = Array.from({ length: count }, (_, i) => {
        // The rotation slope is quadratic and peaks at the midpoint of the arc.
        const peak = Math.min((i + 1) / count, Math.max(i / count, 0.5))
        return Math.min(mechanicalCap, angularLimit / slope(peak))
      })
      const cap = Array.from({ length: count + 1 }, (_, i) =>
        Math.min(cellLimit[Math.max(i - 1, 0)], cellLimit[Math.min(i, count - 1)]))
      const squared = cap.map(speed => speed ** 2)
      const step = 2 * 24 * ds
      squared[0] = 0
      squared[count] = 0
      for (let i = 1; i < count; i++) squared[i] = Math.min(squared[i], squared[i - 1] + step)
      for (let i = count - 1; i > 0; i--) squared[i] = Math.min(squared[i], squared[i + 1] + step)

      const speed = squared.map(Math.sqrt)
      let duration = 0
      for (let i = 1; i <= count; i++) duration += 2 * ds / (speed[i - 1] + speed[i])
      const samples = values => values.map((value, i) => [i * ds, value])
      const horizontal = value => [[0, value], [length, value]]
      return {
        x: 'Distanță parcursă (in)', y: 'Viteză (in/s)', traces: [
          trace('Profil din repaus până la repaus', samples(speed)),
          trace('Plafon combinat', samples(cap)),
          trace('Plafon din accelerația laterală', horizontal(maxLateralSpeed))
        ],
        summary: 'Durata profilului (s)', value: duration,
        secondary: { x: 'Distanță parcursă (in)', y: 'Accelerație laterală (in/s²)', traces: [
          trace('Accelerație laterală', samples(squared.map(value => value / radius))),
          trace('Limită laterală', horizontal(lateralLimit))
        ] },
        extraCharts: [{ x: 'Distanță parcursă (in)', y: 'Viteză unghiulară (rad/s)', traces: [
          trace('Rotația șasiului', samples(speed.map((value, i) => value * slope(i / count)))),
          trace('Limită unghiulară', horizontal(angularLimit))
        ] }]
      }
    }),
  lab('hermite-transition', 'Matematică', 'Aceeași schimbare de bandă, cubică și quintică',
    'Compară traseele cu aceleași poziții și tangente la capete și vezi ce schimbă condiția pe derivata a doua.',
    String.raw`x(u)=12u,\qquad \kappa=\frac{12y''}{(12^2+(y')^2)^{3/2}},\qquad a_n=v^2\kappa`,
    [slider('speed', 'Viteză fizică constantă (in/s)', 0, 24, 1, 12),
      slider('endSecond', 'Derivata a doua laterală la final (in / unitate de parametru²)', -48, 48, 6, 0)],
    'Pornește cu derivata a doua finală zero. Seteaz-o apoi la −48 și verifică dacă valorile curburii la ieșire coincid.',
    'Schimbarea vitezei fizice modifică accelerația normală cerută. Forma și curbura sunt determinate de datele Hermite.',
    'Model geometric plan. Ambele trasee au x = 12u și tangente orizontale la capete. Viteza fizică este o ipoteză pentru calculul accelerației normale, iar axa graficului rămâne parametrul u.',
    ['De ce quintica poate avea curbură zero la intrare?', 'Ce se întâmplă cu accelerația normală când dublezi viteza?'],
    [999622, 999628],
    ({ speed, endSecond }) => {
      const cubic = makeHermiteShift('cubic')
      const quintic = makeHermiteShift('quintic', endSecond)
      const compare = measure => [
        trace('Hermite cubic', measure(cubic)),
        trace('Hermite quintic', measure(quintic))
      ]
      const path = curve => Array.from({ length: 81 }, (_, i) => curve.point(i / 80))
      const signedCurvature = curve => series(1, 80, u => curveCurvature(curve, u))
      return {
        x: 'X (in)', y: 'Y (in)', equalAxes: true, traces: compare(path),
        summary: 'Curbura quinticii la ieșire (in⁻¹)', value: curveCurvature(quintic, 1),
        secondary: { x: 'Parametru geometric u', y: 'Curbură cu semn (in⁻¹)', traces: compare(signedCurvature) },
        extraCharts: [{ x: 'Parametru geometric u', y: 'Accelerație normală cu semn (in/s²)',
          traces: compare(curve => series(1, 80, u => speed ** 2 * curveCurvature(curve, u))) }]
      }
    }),
  lab('bezier-tangent-reversal', 'Matematică', 'Bézier · Când se inversează sensul?',
    'Mută punctul de control al unei curbe pătratice aflate pe axa X.',
    String.raw`x(u)=2hu+(12-2h)u^2,\qquad x'(u)=2h+2(12-2h)u`,
    [slider('handle', 'Coordonata mânerului h (in)', -6, 6, 0.5, -3)],
    'Încearcă h = −3, 0 și +3 in. Urmărește minimul poziției și semnul derivatei în vecinătatea lui.',
    'Un mâner negativ face curba să pornească spre stânga și apoi să se întoarcă. La h = 0, derivata se anulează numai la start și curba continuă spre dreapta.',
    'Punctele de control sunt (0, 0), (h, 0) și (12, 0) in. Graficele folosesc parametrul geometric și nu simulează comanda de heading sau viteza fizică.',
    ['De ce graficul x(u) poate avea un minim chiar dacă drumul se află pe o linie?', 'Cum deosebești anularea derivatei la start de cea din interior?'],
    [999630, 999621],
    ({ handle }) => {
      const curve = makeQuadraticBezier([[0, 0], [handle, 0], [12, 0]])
      const minimumAt = handle < 0 ? -handle / (12 - 2 * handle) : 0
      const minimumX = curve.point(minimumAt)[0]
      return {
        x: 'Parametru u', y: 'Poziția X (in)', traces: [
          trace('Poziție', series(1, 120, u => curve.point(u)[0])),
          { ...trace('Poziție minimă', [[minimumAt, minimumX]]), dots: true }
        ],
        summary: 'Poziția minimă (in)', value: minimumX,
        secondary: { x: 'Parametru u', y: 'Derivata X (in / unitate de parametru)', traces: [
          trace('Derivata semnată', series(1, 120, u => curve.derivative(u)[0])),
          trace('Nivelul zero', [[0, 0], [1, 0]])
        ] }
      }
    }),
  lab('bezier-join', 'Matematică', 'Taie o curbă Bézier și verifică îmbinarea',
    'Subdivide aceeași curbă și urmărește ce se întâmplă cu tangenta și curbura dacă muți capătul din dreapta.',
    String.raw`L=(1-a)P_0+aP_1,\quad R=(1-a)P_1+aP_2,\quad M=(1-a)L+aR`,
    [slider('split', 'Parametrul la tăietură', 0.1, 0.9, 0.05, 0.25),
      slider('offset', 'Deplasarea verticală a capătului din dreapta (in)', -6, 8, 0.5, 0)],
    'Pornește la 0,25 și 0 in. Mută capătul din dreapta la +6 in și compară curburile în punctul comun.',
    'La offset zero cele două bucăți coincid cu traseul original. Mișcarea capătului păstrează prima tangentă a segmentului din dreapta, dar poate schimba curbura.',
    'Două curbe Bézier pătratice plane, cu scară egală pentru axele geometrice. Derivatele se calculează în parametrii locali. Nu se simulează viteza fizică sau cadrul robotului.',
    ['De ce normele derivatelor locale se potrivesc la tăietura 0,50?', 'Se schimbă direcția în punctul comun când deplasezi doar capătul din dreapta?'],
    [999620, 999621],
    ({ split, offset }) => {
      const curve = makeCurve('bezier')
      const [start, , end] = curve.control
      const [l, r] = curve.construction(split)
      const join = curve.point(split)
      const left = makeQuadraticBezier([start, l, join])
      const right = makeQuadraticBezier([join, r, [end[0], end[1] + offset]])
      const path = segment => Array.from({ length: 61 }, (_, i) => segment.point(i / 60))
      const plots = measure => [
        trace('Bucata stângă', series(1, 60, u => measure(left, u))),
        trace('Bucata dreaptă', series(1, 60, u => measure(right, u)).map(([u, value]) => [1 + u, value]))
      ]
      return {
        x: 'X (in)', y: 'Y (in)', equalAxes: true, traces: [
          trace('Curba inițială', path(curve)),
          trace('Bucata stângă', path(left)),
          trace('Bucata dreaptă', path(right)),
          trace('Poligoanele de control', [start, l, join, r, right.control[2]]),
          { ...trace('Îmbinarea', [join]), dots: true }
        ],
        summary: 'Curbură din dreapta minus cea din stânga (in⁻¹)',
        value: curveCurvature(right, 0) - curveCurvature(left, 1),
        secondary: { x: 'Parametru local concatenat', y: 'Curbură cu semn (in⁻¹)', traces: plots(curveCurvature) },
        extraCharts: [{ x: 'Parametru local concatenat', y: 'Norma derivatei (in / unitate de parametru)',
          traces: plots((segment, u) => Math.hypot(...segment.derivative(u))) }]
      }
    }),
  lab('complementary-heading-delay', 'Filtrare și estimare', 'Filtru complementar · Derivă și observații întârziate',
    'Compară orientarea integrată din gyro cu două moduri de a aplica observația camerei.',
    String.raw`e_k=a(e_{k-1}+bP)+(1-a)D,\qquad a=e^{-P/\tau}`,
    [slider('delay', 'Vârsta observației (ms)', 0, 200, 10, 100),
      slider('bias', 'Bias gyro (°/s)', -3, 3, 0.25, 1),
      slider('tau', 'Constanta de timp (s)', 0.15, 2, 0.05, 0.5)],
    'Pune biasul la zero și compară curbele cu vârsta de 100 ms. Apoi mărește constanta de timp și urmărește cât de repede apare eroarea.',
    'Un gyro fără bias poate transporta exact observația în prezent în acest model. Cu bias, transportul adaugă propria abatere pe durata dintre captură și utilizare.',
    'Robotul se rotește uniform la 60°/s. Camera este exactă la captură și furnizează o observație nouă la 250 ms. Graficele afișează eroarea la momentele imediat după corecție, fără zgomot sau saturație.',
    ['De ce observația întârziată duce la −6° când biasul este zero?', 'Ce erori mai rămân dacă întârzierea devine zero?'],
    [999553, 999693],
    ({ delay, bias, tau }) => {
      const period = 0.25
      const age = delay / 1000
      const keep = Math.exp(-period / tau)
      const rawObservationError = -60 * age
      const alignedObservationError = bias * age
      const applyCorrection = (previous, observation) =>
        keep * (previous + bias * period) + (1 - keep) * observation
      const delayed = [[0, 0]]
      const aligned = [[0, 0]]
      for (let step = 1; step <= 24; step++) {
        const time = period * step
        delayed.push([time, applyCorrection(delayed.at(-1)[1], rawObservationError)])
        aligned.push([time, applyCorrection(aligned.at(-1)[1], alignedObservationError)])
      }
      return {
        x: 'Timp (s)', y: 'Eroare de heading (°)', traces: [
          trace('Doar gyro', [[0, 0], [6, 6 * bias]]),
          trace('Corecție cu observația veche', delayed),
          trace('Corecție cu observația transportată', aligned)
        ],
        summary: 'Eroare cu observația transportată la 6 s (°)', value: aligned.at(-1)[1]
      }
    }),
  lab('vision-shared-uncertainty', 'Filtrare și estimare', 'Viziune și odometrie · Ce se schimbă când erorile sunt corelate?',
    'Compară precizia estimării combinate cu și fără termenul de covarianță.',
    String.raw`\sigma_f^2=\sigma^2\left[(1-w)^2+w^2+2w(1-w)\rho\right]`,
    [slider('correlation', 'Corelația erorilor ρ', -1, 1, 0.05, 0.75),
      slider('visionWeight', 'Ponderea viziunii w', 0, 1, 0.05, 0.5)],
    'Lasă ponderea la 0,5 și compară ρ = 0, 0,75 și 1. Mută apoi ponderea la 0 și verifică dacă sursa vizuală mai influențează rezultatul.',
    'Erorile corelate pozitiv se reduc mai puțin prin mediere. Dacă sunt identice, toate ponderile păstrează aceeași deviație standard.',
    'Model scalar cu deviații standard de 4 cm pentru ambele surse. Corelația este un parametru didactic, nu o valoare măsurată pentru Limelight. Un bias fix necesită analiză separată.',
    ['Când poate corelația să schimbe rezultatul?', 'Care este deviația standard la ponderi egale și ρ = 1?'],
    [999501, 999505],
    ({ correlation, visionWeight }) => {
      const sigma = 4
      const deviation = (weight, rho) => {
        const odometryWeight = 1 - weight
        const mixture = odometryWeight ** 2 + weight ** 2 + 2 * odometryWeight * weight * rho
        return sigma * Math.sqrt(Math.max(0, mixture))
      }
      const selected = deviation(visionWeight, correlation)
      return {
        x: 'Ponderea viziunii', y: 'Deviația standard (cm)', traces: [
          trace('Covarianță zero', series(1, 80, weight => deviation(weight, 0))),
          trace('Corelația aleasă', series(1, 80, weight => deviation(weight, correlation))),
          { ...trace('Ponderea aleasă', [[visionWeight, selected]]), dots: true }
        ],
        summary: 'Deviația standard la ponderea aleasă (cm)', value: selected
      }
    }),
  lab('hue-circular-mask', 'Matematică', 'HSV · De ce 179 este lângă 0',
    'Compară distanțele de hue și verifică ce pixeli trec prin masca roșie.',
    String.raw`d_H=\min(|h_1-h_2|,180-|h_1-h_2|)`,
    [slider('hue', 'Hue măsurat (cod OpenCV)', 0, 179, 1, 178),
      slider('tolerance', 'Toleranța față de hue 0 (coduri)', 0, 30, 1, 6),
      slider('saturation', 'Saturație măsurată (cod OpenCV)', 0, 255, 1, 210)],
    'Compară nuanțele 178 și 3. Păstrează nuanța fixă și micșorează saturația la 55.',
    'La aceeași distanță circulară, un pixel cu saturație sub prag iese din mască. Zona acceptată poate continua de la capătul axei până la începutul ei, pe cerc.',
    'Conversie HSV standard pe 8 biți. Ținta este H=0. Praguri inclusive pentru S ≥ 100 și V ≥ 60, cu V fixat la 180. Laboratorul nu simulează procesarea imaginii.',
    ['Care este distanța circulară la hue 174?', 'Ce condiție eșuează la hue 178 și saturație 55?'],
    [999594, 999504],
    ({ hue, tolerance, saturation }) => {
      const circular = code => Math.min(code, 180 - code)
      const accepted = code => Number(saturation >= 100 && circular(code) <= tolerance)
      return {
        x: 'Hue OpenCV', y: 'Distanță față de codul 0', traces: [
          trace('Diferență obișnuită', [[0, 0], [179, 179]]),
          trace('Distanță circulară', [[0, 0], [90, 90], [179, 1]]),
          trace('Toleranță', [[0, tolerance], [179, tolerance]]),
          { ...trace('Nuanța selectată', [[hue, circular(hue)]]), dots: true }
        ],
        summary: 'Distanța circulară pentru pixelul ales (coduri)', value: circular(hue),
        secondary: { x: 'Hue OpenCV', y: 'Rezultatul măștii (0 respins, 1 acceptat)', traces: [
          { ...trace('Criteriile măștii', series(179, 179, accepted)), dots: true },
          { ...trace('Pixelul ales', [[hue, accepted(hue)]]), dots: true }
        ], summary: accepted(hue) ? 'Pixel acceptat' : 'Pixel respins', value: accepted(hue) }
      }
    }),
  lab('husky-confirmation-deadline', 'Filtrare și estimare', 'HuskyLens · Reflexie, confirmare și deadline',
    'Compară acceptarea primei citiri cu o fereastră minimă de persistență.',
    String.raw`\Delta t=P\max\!\left(N-1,\left\lceil W/P\right\rceil\right)`,
    [slider('reflection', 'Durata reflexiei A (ms)', 0, 225, 25, 100),
      slider('deadline', 'Deadline-ul deciziei (ms)', 100, 600, 25, 500)],
    'Încearcă deadline-ul 350 ms, apoi 400 ms. Revino la 500 ms și prelungește reflexia la 175 ms.',
    'O reflexie scurtă poate trece regula primei citiri. O reflexie persistentă poate trece și confirmarea. Un deadline scurt poate împiedica alegerea unei piese reale.',
    'Date sintetice. Se citește la 50 ms, iar piesa B apare la 250 ms. Se cer trei citiri consecutive și 120 ms între prima și ultima. Citirea de la deadline este eligibilă. Nu se simulează cadre interne, întârzieri I²C sau jitter.',
    ['De ce cele trei citiri din 250, 300 și 350 ms nu sunt suficiente?', 'Ce devine imposibil de deosebit dacă reflexia produce același ID destul timp?'],
    [999499, 999500],
    ({ reflection, deadline }) => {
      const samples = series(600, 12, time => time < reflection ? 1 : time >= 250 ? 2 : 0)
      let firstRead = [deadline, 0]
      let confirmed = [deadline, 0]
      let previous = 0
      let firstTime = 0
      let count = 0
      for (const [time, id] of samples) {
        if (time > deadline) break
        if (id && !firstRead[1]) firstRead = [time, id]
        if (id !== previous) {
          firstTime = time
          count = 0
        }
        count = id ? count + 1 : 0
        previous = id
        if (id && count >= 3 && time - firstTime >= 120) {
          confirmed = [time, id]
          break
        }
      }
      const result = ['fallback', 'reflexie A', 'piesă B'][confirmed[1]]
      return {
        x: 'Timp host (ms)', y: 'Candidat (0 lipsă, 1 reflexie A, 2 piesă B)', traces: [
          { ...trace('Citiri sintetice', samples), dots: true },
          trace('Deadline', [[deadline, 0], [deadline, 2]]),
          { ...trace('Decizie la prima citire validă', [firstRead]), dots: true },
          { ...trace('Decizie cu persistență', [confirmed]), dots: true }
        ],
        summary: 'Decizie cu persistență · ' + result + ' (ms)', value: confirmed[0]
      }
    }),
  lab('vision-frame-age', 'Filtrare și estimare', 'Cât de vechi este cadrul folosit de robot?',
    'Compară simularea unei cozi FIFO cu alegerea celui mai recent cadru disponibil.',
    String.raw`a=t_u-t_c=(t_s-t_c)+(t_u-t_s)`,
    [slider('fps', 'Cadre capturate pe secundă', 10, 60, 1, 30),
      slider('processing', 'Timpul de analiză pe cadru (ms)', 15, 150, 5, 100),
      slider('budget', 'Buget de vârstă (ms)', 20, 200, 5, 40)],
    'Pornește la 30 FPS și 100 ms. Redu analiza la 25 ms și compară din nou cele două grafice.',
    'Când analiza devine mai lentă decât sosirea cadrelor, debitul poate rămâne constant chiar dacă rezultatele din FIFO se învechesc.',
    'Model pentru un worker propriu, cu sosiri regulate, durată constantă și consum imediat la final. Nu modelează stiva VisionPortal, transportul USB sau timpul până la următorul loop.',
    ['De ce cele două politici pot furniza același număr de rezultate?', 'Când o analiză de 100 ms poate satisface un buget de 40 ms?'],
    [999567, 999568],
    ({ fps, processing, budget }) => {
      const interval = 1000 / fps
      const duration = 2000
      const run = newest => {
        let next = 0
        let finished = 0
        const age = []
        const remaining = []
        for (;;) {
          const start = Math.max(finished, next * interval)
          finished = start + processing
          if (finished > duration + 1e-9) break
          const lastArrived = Math.floor(start / interval + 1e-9)
          const selected = newest ? lastArrived : next
          age.push([finished, finished - selected * interval])
          remaining.push([start, lastArrived - selected])
          next = selected + 1
        }
        return { age, remaining }
      }
      const fifo = run(false)
      const latest = run(true)
      return {
        x: 'Timp de la pornire (ms)', y: 'Vârsta observației la consum (ms)', traces: [
          trace('Prima intrată, prima procesată', fifo.age),
          trace('Cel mai recent cadru disponibil', latest.age),
          trace('Buget de vârstă', [[0, budget], [duration, budget]])
        ],
        summary: 'Ultima vârstă din FIFO (ms)', value: fifo.age.at(-1)[1],
        secondary: { x: 'Începutul analizei (ms)', y: 'Cadre rămase în coadă după selecție', traces: [
          trace('Prima intrată, prima procesată', fifo.remaining),
          trace('Cel mai recent cadru disponibil', latest.remaining)
        ] }
      }
    }),
  lab('vision-gating', 'Filtrare și estimare', 'Ce poziții acceptă estimatorul?',
    'Compară două inovații la aceeași distanță de origine, cu semne diferite pe Y.',
    String.raw`d^2=\nu^\mathsf{T} S^{-1}\nu,\qquad d^2\le-2\ln(0.05)\quad\text{(XY, 95\%)}`,
    [slider('rho', 'Corelația X–Y', -0.9, 0.9, 0.05, 0.8),
      slider('sigma', 'Abaterea standard pe fiecare axă (cm)', 4, 20, 1, 10),
      slider('offset', 'Abaterea inovației pe fiecare axă (cm)', 1, 30, 1, 12)],
    'Pornește cu o corelație de +0,8. Mută corelația la zero, apoi la −0,8. Verifică dacă punctele rămân în același loc și cum se schimbă deciziile.',
    'Conturul marchează pragul scorului. Pentru o elipsă înclinată, două inovații de aceeași lungime pot primi decizii diferite.',
    'Inovații XY în centimetri, cu aceeași varianță pe ambele axe și covarianță pozitiv definită. Pragul statistic presupune un model gaussian calibrat, după verificările de timp și geometrie.',
    ['Ce se schimbă dacă dublezi abaterea standard?', 'De ce acest prag are altă interpretare când adaugi heading?'], [999556, 999502, 999696],
    ({ rho, sigma, offset }) => {
      const threshold = -2 * Math.log(0.05)
      const scale = sigma * Math.sqrt(threshold)
      const orthogonalScale = Math.sqrt(1 - rho ** 2)
      const ellipse = series(2 * Math.PI, 160, angle => Math.cos(angle))
        .map(([angle, cosine]) => [scale * cosine, scale * (rho * cosine + orthogonalScale * Math.sin(angle))])
      const squaredOffset = (offset / sigma) ** 2
      const samples = [1, -1].map(sign => {
        const score = 2 * squaredOffset / (1 + sign * rho)
        const decision = score <= threshold ? 'acceptată' : 'respinsă'
        const name = sign > 0 ? 'Inovația A' : 'Inovația B'
        return { ...trace(name + ' · ' + decision + ' · d² ≈ ' + Number(score.toFixed(2)), [[offset, sign * offset]]), dots: true }
      })
      return { x: 'Inovație X (cm)', y: 'Inovație Y (cm)', equalAxes: true,
        traces: [trace('Conturul de 95%', ellipse), ...samples] }
    }),
  lab('kalman-camera', 'Filtrare și estimare', 'Unghi, viteză și corecții de cameră întârziate',
    'Compară două filtre pe aceleași cadre: corecție la captură și corecție la recepție.',
    String.raw`x=(\theta,\omega)^T,\qquad A=\begin{bmatrix}1&\Delta t\\0&1\end{bmatrix},\qquad C=[1\ \ 0]`,
    [slider('delay', 'Întârziere cameră (ms)', 0, 180, 20, 80),
      slider('variance', 'Varianță presupusă a accelerației pe pas', 10, 30000, 10, 2500),
      slider('r', 'Varianță presupusă a camerei (°²)', 0.5, 25, 0.5, 4),
      slider('dropout', 'Pierdere de cadre (s)', 0, 1.5, 0.1, 0.6)],
    'Începe cu întârziere zero: estimările coincid. Crește întârzierea și compară erorile în porțiunea cu rotație constantă.',
    'Un cadru nou corectează starea estimată la momentul capturii. Predicția propagă corecția până la momentul curent. Viteza se corectează prin covarianța ei cu unghiul.',
    'Simulare în grade cu o singură cameră, ritm de 10 Hz și pas de 20 ms. Întârziere constantă, fără inversări ale ordinii cadrelor. Modelul presupune viteză constantă cu accelerație aleatoare pe fiecare pas. Semnalul de referință rămâne în interiorul intervalului unghiular fără salt de înfășurare.',
    ['De ce predicția poate cere varianță mai mare la schimbări de direcție?', 'De ce crește încrederea numai când există un cadru nou?'], [999502, 999554, 999555, 999556, 999696, 999693, 999694],
    ({ delay, variance, r, dropout }) => {
      const dt = 0.02
      const frameSteps = 5
      const delaySteps = Math.round(delay / (1000 * dt))
      const q = variance
      const a = dt * dt / 2
      const q00 = q * a * a
      const q01 = q * a * dt
      const q11 = q * dt * dt
      const angle = t => t < 2 ? 45 * t : 90 + 28 * Math.sin((t - 2) * 1.6)
      const truth = []
      const estimate = []
      const seen = []
      const uncertainty = []
      const estimateAtArrival = []
      const captureErrors = []
      const arrivalErrors = []
      let filtered = { theta: 0, omega: 0, p00: 9, p01: 0, p11: 250 }
      let filteredAt = 0
      let atArrival = filtered

      function predict(state) {
        const { theta, omega, p00, p01, p11 } = state
        return { theta: theta + dt * omega, omega,
          p00: p00 + 2 * dt * p01 + dt * dt * p11 + q00,
          p01: p01 + dt * p11 + q01, p11: p11 + q11 }
      }
      function correct(state, measurement) {
        const { theta, omega, p00, p01, p11 } = state
        const residual = measurement - theta
        const k0 = p00 / (p00 + r)
        const k1 = p01 / (p00 + r)
        return {
          theta: theta + k0 * residual,
          omega: omega + k1 * residual,
          p00: (1 - k0) ** 2 * p00 + k0 ** 2 * r,
          p01: (1 - k0) * (p01 - k1 * p00) + k0 * k1 * r,
          p11: p11 - 2 * k1 * p01 + k1 ** 2 * (p00 + r)
        }
      }
      for (let k = 0; k <= 220; k++) {
        const t = k * dt
        if (k > 0) atArrival = predict(atArrival)
        const capture = k - delaySteps
        const capturedAt = capture * dt
        const dropped = capturedAt >= 1.4 && capturedAt < 1.4 + dropout
        if (capture >= 0 && capture % frameSteps === 0 && !dropped) {
          while (filteredAt < capture) {
            filtered = predict(filtered)
            filteredAt++
          }
          const measurement = angle(capturedAt) + 2 * noise(capture / frameSteps)
          filtered = correct(filtered, measurement)
          atArrival = correct(atArrival, measurement)
          seen.push([t, measurement])
        }
        let current = filtered
        for (let i = filteredAt; i < k; i++) current = predict(current)
        const trueAngle = angle(t)
        truth.push([t, trueAngle])
        estimateAtArrival.push([t, atArrival.theta])
        captureErrors.push([t, current.theta - trueAngle])
        arrivalErrors.push([t, atArrival.theta - trueAngle])
        estimate.push([t, current.theta])
        uncertainty.push([t, current.p00])
      }
      return { x: 'Timp pe ceasul simulat (s)', y: 'Unghi (°)', traces: [
        trace('Unghi real simulat', truth), { ...trace('Cadrul afișat la recepție', seen), dots: true }, trace('Corecție la captură', estimate), trace('Corecție la recepție', estimateAtArrival)
      ], secondary: { x: 'Timp pe ceasul simulat (s)', y: 'Varianță unghi (°²)', traces: [trace('Pθθ cu corecție la captură', uncertainty)] },
        extraCharts: [{ x: 'Timp pe ceasul simulat (s)', y: 'Eroare estimată minus adevăr (°)', traces: [
          trace('Corecție la captură', captureErrors), trace('Corecție la recepție', arrivalErrors)
        ] }] }
    }),
  lab('lqr', 'Control modern', 'LQR scalar și efectul ponderilor',
    'Leagă câștigul optim de compromisul dintre eroare și comandă.',
    String.raw`\dot x=u,\quad u=-Kx,\quad K=\sqrt{q/r}`,
    [slider('q', 'Ponderea q', 0.1, 10, 0.1, 4), slider('r', 'Ponderea r', 0.1, 10, 0.1, 1)],
    'Ține r fix și mărește q, apoi multiplică ambele ponderi cu aceeași constantă.',
    'Raportul q/r modifică viteza de convergență. Scalarea comună a costului păstrează politica optimă.',
    'Integrator de ordinul întâi cu stare disponibilă, orizont infinit și actuator ideal nesaturat.',
    ['Ce K obții pentru q = 9 și r = 1?', 'De ce două perechi de ponderi distincte pot da aceeași comandă?'], [999557, 999558, 999561],
    ({ q, r }) => {
      const gain = Math.sqrt(q / r)
      const state = t => Math.exp(-gain * t)
      return { x: 'Timp (s)', y: 'Stare normalizată', traces: [trace('Stare', series(5, 200, state))],
        secondary: { x: 'Timp (s)', y: 'Comandă', traces: [trace('u', series(5, 200, t => -gain * state(t)))] } }
    }),
  lab('lift-braking', 'Control modern', 'Frânarea liftului lângă o limită',
    'Compară feedback-ul LQR, echivalent aici cu PD, cu un plan de frânare care include limita de poziție.',
    String.raw`v_{k+1}=v_k+hu_k,\qquad p_{k+1}=p_k+hv_k+\tfrac12 h^2u_k`,
    [slider('distance', 'Distanța inițială până la obstacol (m)', 0.30, 0.80, 0.01, 0.37),
      slider('speed', 'Viteza inițială în sus (m/s)', 0.40, 1.10, 0.01, 0.80)],
    'Pornește de la 0,37 m și 0,80 m/s. Apropie punctul de pornire la 0,35 m și urmărește când dispare planul.',
    'Planul verifică dacă există două accelerații care opresc liftul la o secundă și păstrează marja de 1 cm. Dintre ele, alege perechea cu suma pătratelor minimă.',
    'Model idealizat cu accelerație netă între −1 și +1 m/s². Graficul arată un singur plan pe doi pași, calculat din starea inițială. Poziția planificată crește până la oprire. Feedback-ul are câștiguri continue aplicate la fiecare 0,5 s.',
    ['De ce limitarea accelerației nu limitează singură poziția?', 'La ce distanță inițială devine din nou posibilă oprirea cu marjă?'],
    [999558, 999561],
    ({ distance, speed }) => {
      const dt = 0.5
      const positionLimit = -0.01
      const accelerationLimit = 1
      const start = -distance
      const sum = -speed / dt
      // Eliminate u1 using v2 = 0 and intersect both position bounds with the actuator bounds.
      const minimum = Math.max(-accelerationLimit, sum - accelerationLimit)
      const maximum = Math.min(
        accelerationLimit, sum + accelerationLimit,
        (positionLimit - start - dt * speed) / (0.5 * dt ** 2),
        (positionLimit - start - 1.5 * dt * speed) / dt ** 2
      )
      const feasible = minimum <= maximum + 1e-12
      const first = Math.max(minimum, Math.min(maximum, sum / 2))

      const trajectory = choose => {
        let p = start
        let v = speed
        const position = [[0, p]]
        const velocity = [[0, v]]
        const command = []
        for (let k = 0; k < 2; k++) {
          const u = choose(k, p, v)
          command.push([k * dt, u], [(k + 1) * dt, u])
          for (let i = 1; i <= 25; i++) {
            const time = i * dt / 25
            position.push([k * dt + time, p + v * time + u * time ** 2 / 2])
            velocity.push([k * dt + time, v + u * time])
          }
          p = position.at(-1)[1]
          v = velocity.at(-1)[1]
        }
        return { position, velocity, command }
      }

      const feedback = trajectory((_, position, velocity) =>
        clip(-0.1 * position - Math.sqrt(0.21) * velocity, accelerationLimit))
      const plan = feasible ? trajectory(k => k === 0 ? first : sum - first) : null
      const comparison = key => [
        trace('Feedback LQR / PD', feedback[key]),
        ...(plan ? [trace('Plan cu limite', plan[key])] : [])
      ]
      const horizontal = y => [[0, y], [1, y]]
      return {
        x: 'Timp (s)', y: 'Poziția față de obstacol (m)', traces: [
          ...comparison('position'),
          trace('Obstacol', horizontal(0)),
          trace('Marjă de oprire', horizontal(positionLimit))
        ],
        summary: feasible ? 'Plan fezabil · prima accelerație (m/s²)' : 'Plan infezabil · distanța maximă de parcurs cu marjă (m)',
        value: feasible ? first : distance + positionLimit,
        secondary: { x: 'Timp (s)', y: 'Viteză (m/s)', traces: comparison('velocity') },
        extraCharts: [{ x: 'Timp (s)', y: 'Accelerație comandată (m/s²)', traces: comparison('command') }]
      }
    }),
  lab('mpc-terminal', 'Control modern', 'MPC cu sosire exactă și fezabilitate recursivă',
    'Verifică dacă planul poate fi refolosit și cum se schimbă costul după fiecare măsurătoare.',
    String.raw`x_{k+1}=x_k+u_k,\qquad |u_k|\le 0{,}25,\qquad x_2=0\text{ la capătul fiecărui plan}`,
    [slider('start', 'Poziția inițială (m)', 0.1, 0.5, 0.01, 0.5),
      slider('disturbance', 'Perturbarea după prima comandă (m)', -0.5, 0.5, 0.01, 0.3)],
    'Pornește fără perturbare, apoi aplică +0,30 m. Compară poziția și costul cu rularea nominală.',
    'Dacă starea iese din intervalul fezabil, simularea acelei rulări se oprește. Linia costului se termină la ultimul plan calculat.',
    'Model scalar idealizat, cu orizont fix de doi pași, stare cunoscută exact și o singură deplasare neprevăzută. Comanda este deplasare pe interval. Nu se simulează inerția sau un mod de rezervă.',
    ['De ce trebuie să poți rămâne la reper pentru a refolosi planul?', 'La ce perturbare pozitivă maximă rămâne fezabil primul plan refăcut?'],
    [999559, 999688],
    ({ start, disturbance }) => {
      const limit = 0.25
      const horizonReach = 2 * limit
      const run = offset => {
        let x = start
        const states = []
        const costs = []
        const commands = []
        let failedAt = null
        for (let k = 0; k <= 8; k++) {
          states.push([k, x])
          // Eliminate the second command with u1 = -x - u0.
          const minimum = Math.max(-limit, -x - limit, -1 - x)
          const maximum = Math.min(limit, -x + limit, 1 - x)
          if (Math.abs(x) > 1 || minimum > maximum + 1e-12) {
            failedAt = k
            break
          }
          const first = Math.max(minimum, Math.min(maximum, -2 * x / 3))
          const predicted = x + first
          costs.push([k, x ** 2 + first ** 2 + 2 * predicted ** 2])
          if (k < 8) commands.push([k, first], [k + 1, first])
          x = predicted + (k === 0 ? offset : 0)
        }
        return { states, costs, commands, failedAt }
      }
      const nominal = run(0)
      const measured = run(disturbance)
      const comparison = key => [trace('Nominal', nominal[key]), trace('Cu perturbarea aleasă', measured[key])]
      return {
        x: 'Pasul buclei', y: 'Poziție (m)', traces: [
          ...comparison('states'),
          trace('Limita superioară de fezabilitate', [[0, horizonReach], [8, horizonReach]]),
          trace('Limita inferioară de fezabilitate', [[0, -horizonReach], [8, -horizonReach]])
        ],
        summary: measured.failedAt === null ? 'Fezabil · cost optim după prima comandă' : 'Infezabil la pasul',
        value: measured.failedAt ?? measured.costs[1][1],
        secondary: { x: 'Pasul buclei', y: 'Cost optim', traces: comparison('costs') },
        extraCharts: [{ x: 'Pasul buclei', y: 'Deplasare comandată (m pe interval)', traces: comparison('commands') }]
      }
    }),
  lab('mpc', 'Control modern', 'MPC scalar cu orizont reglabil',
    'Urmărește o optimizare cu constrângeri care se repetă după fiecare comandă.',
    String.raw`x_{k+1}=x_k+u_k,\qquad J=\sum_{j=0}^{H-1}\big[(x_{k+j+1}-r)^2+\lambda u_{k+j}^2\big]`,
    [slider('horizon', 'Orizont H (pași)', 1, 6, 1, 4), slider('limit', 'Pas maxim de comandă', 0.15, 0.5, 0.05, 0.3), slider('penalty', 'Pondere comandă λ', 0, 4, 0.1, 1)],
    'Compară orizontul de un pas cu cel de șase, la aceeași limită și pondere. Uită-te la comanda executată în primii trei pași.',
    'La fiecare pas se evaluează secvențe noi. Decizia aplicată este prima comandă a secvenței de cost minim.',
    'Comenzi cuantizate în trei opțiuni, stare perfect cunoscută, fără solver QP și fără garanție de atingere exactă a țintei. Starea este între 0 și 1,1.',
    ['Câte secvențe brute are H = 4?', 'De ce ar putea fi aleasă comanda zero chiar dacă eroarea nu este zero?'], [999557, 999559],
    ({ horizon, limit, penalty }) => {
      const actions = [0, limit, -limit]
      const target = 1
      let state = 0
      const states = [[0, state]]
      const commands = []
      for (let k = 0; k < 15; k++) {
        let bestCost = Infinity
        let command = 0
        function explore(x, depth, cost, first) {
          if (depth === horizon) {
            if (cost < bestCost) {
              command = first
              bestCost = cost
            }
            return
          }
          for (const action of actions) {
            const next = x + action
            if (next < -1e-10 || next > 1.1 + 1e-10) continue
            explore(next, depth + 1, cost + (next - target) ** 2 + penalty * action ** 2, depth ? first : action)
          }
        }
        explore(state, 0, 0, 0)
        commands.push([k, command], [k + 1, command])
        state += command
        states.push([k + 1, state])
      }
      return { x: 'Pas', y: 'Stare', traces: [trace('Țintă', [[0, target], [15, target]]), trace('Stare', states)],
        secondary: { x: 'Pas', y: 'Comandă', traces: [trace('Prima comandă aplicată la fiecare pas', commands)] } }
    }),
  lab('field-robot-point-vector', 'Matematică', 'Din coordonatele terenului în coordonatele robotului',
    'Mută și rotește robotul. Vezi cum se schimbă poziția unei ținte față de șasiu și componentele unei comenzi de direcție.',
    String.raw`p_R=R(-h)(p_F-o_F),\qquad d_R=R(-h)d_F`,
    [slider('robotX', 'Poziția robotului pe X (m)', -1, 4, 0.5, 2),
      slider('robotY', 'Poziția robotului pe Y (m)', -1, 3, 0.5, 1),
      slider('heading', 'Heading antiorar (°)', -180, 180, 5, 90)],
    'Cu ținta fixă la (3, 1), mută robotul fără să-i schimbi heading-ul. Urmărește ținta locală și comanda +Y teren. Apoi rotește robotul și compară din nou.',
    'Schimbarea originii afectează poziția țintei. O comandă de direcție deja exprimată ca vector are nevoie doar de schimbarea axelor.',
    'Model geometric plan. În poziția de referință, +X este dreapta și +Y înainte. Săgeata de comandă este reprezentată printr-o deplasare de referință de 1 m pe +Y; nu simulează dinamica roților.',
    ['Ce coordonate locale are ținta când robotul se află chiar la (3, 1)?', 'La +90°, ce semn are comanda de strafe ca să mergi spre +Y teren?'],
    [999479, 999527],
    ({ robotX, robotY, heading }) => {
      const radians = heading * Math.PI / 180
      const cosine = Math.cos(radians)
      const sine = Math.sin(radians)
      const origin = [robotX, robotY]
      const target = [3, 1]
      const toRobot = (x, y) => [cosine * x + sine * y, -sine * x + cosine * y]
      const localTarget = toRobot(target[0] - robotX, target[1] - robotY)
      return { x: 'Teren X (m)', y: 'Teren Y (m)', equalAxes: true,
        traces: [
          trace('Axa robotului +X', [origin, [robotX + cosine, robotY + sine]]),
          trace('Axa robotului +Y', [origin, [robotX - sine, robotY + cosine]]),
          trace('Comanda +Y teren', [origin, [robotX, robotY + 1]]),
          { ...trace('De la robot la țintă', [origin, target]), dots: true }
        ],
        secondary: { x: 'Robot X (m)', y: 'Robot Y (m)', equalAxes: true, traces: [
          { ...trace('Ținta în cadrul robotului', [[0, 0], localTarget]), dots: true },
          { ...trace('Comanda +Y teren în cadrul robotului', [[0, 0], toRobot(0, 1)]), dots: true }
        ], summary: 'Distanța până la țintă (m)', value: Math.hypot(...localTarget) }
      }
    }),
  lab('linear-transform', 'Matematică', 'Transformări liniare și determinant',
    'Vezi cum o matrice transformă cele două laturi ale unui pătrat și îi schimbă aria.',
    String.raw`A=\begin{bmatrix}a&b\\c&d\end{bmatrix},\qquad \det A=ad-bc`,
    [slider('a', 'a', -2, 2, 0.1, 1.5), slider('b', 'b', -2, 2, 0.1, 0.5),
      slider('c', 'c', -2, 2, 0.1, 0), slider('d', 'd', -2, 2, 0.1, 0.8)],
    'Adu coloanele matricei în aceeași direcție. Apoi schimbă semnul determinantului și urmărește orientarea.',
    'Imaginile vectorilor unitari sunt coloanele matricei. Modulul determinantului este aria paralelogramului rezultat.',
    'Transformare 2D reală. Graficul păstrează aceeași scară pe ambele axe.',
    ['Ce determinant are o proiecție pe axa x?', 'Ce matrici pot păstra aria și inversa orientarea?'], [999557, 999566, 999685],
    ({ a, b, c, d }) => {
      const square = [[0, 0], [1, 0], [1, 1], [0, 1], [0, 0]]
      return { x: 'x', y: 'y', equalAxes: true, summary: 'Determinant', value: a * d - b * c, traces: [
        trace('Pătrat unitate', square), trace('Imaginea pătratului', square.map(([x, y]) => [a*x+b*y, c*x+d*y])), trace('Prima coloană', [[0, 0], [a, c]])] }
    }),
  lab('gamepad-event-visibility', 'Fizică și hardware', 'Apăsarea pe care telemetria o poate rata',
    'Urmărește același buton la intrare, în bucla OpMode și în afișajul Driver Station simulat.',
    String.raw`e_k=\mathbf{1}_{\{b_{k-1}=0,\ b_k=1\}},\qquad C_k=C_{k-1}+e_k`,
    [slider('start', 'Începutul apăsării simulate (ms)', 45, 95, 5, 65),
      slider('duration', 'Durata apăsării (ms)', 5, 80, 5, 25),
      slider('displayMs', 'Intervalul afișajului simulat (ms)', 20, 200, 20, 100)],
    'La 65–90 ms, bucla detectează apăsarea la 80 ms. Afișajul de la 100 ms arată butonul eliberat, dar contorul a crescut. Redu durata la 5 ms, apoi încearcă un interval de afișare de 20 ms.',
    'Contorul păstrează dovada unui front observat. Dacă frontul cade între două citiri ale buclei, reducerea intervalului de afișare nu îl poate recupera.',
    'Model idealizat: o singură apăsare disponibilă ca stare în SDK, buclă la fiecare 20 ms și afișaj sincronizat la multipli ai buclei. Fără întârziere de rețea, cozi sau pierderi de pachete.',
    ['De ce pot afișa două cadre eliberat deși contorul a crescut?', 'Ce s-ar schimba dacă mutăm începutul apăsării de 5 ms exact la 80 ms?'],
    [999475, 999476],
    ({ start, duration, displayMs }) => {
      const end = start + duration
      const input = [[0, 0], [start, 0], [start, 1], [end, 1], [end, 0], [400, 0]]
      const readings = series(400, 20, time => Number(time >= start && time < end))
      const edges = []
      const shownButton = []
      const shownCount = []
      let previous = 0
      let count = 0
      for (const [time, pressed] of readings) {
        if (pressed && !previous) {
          count++
          edges.push([time, 1])
        }
        previous = pressed
        if (time % displayMs === 0) {
          shownButton.push([time, pressed])
          shownCount.push([time, count])
        }
      }
      return { x: 'Timp (ms)', y: 'Starea butonului', summary: 'Apăsări detectate de OpMode', value: count,
        traces: [trace('Stare disponibilă în SDK (simulată)', input), { ...trace('Citiri ale buclei', readings), dots: true },
          ...(edges.length ? [{ ...trace('Front detectat', edges), dots: true }] : [])],
        secondary: { x: 'Timp (ms)', y: 'Valori publicate în afișaj', xDomain: [0, 400], traces: [
          { ...trace('Buton apăsat acum (0 sau 1)', shownButton), dots: true },
          { ...trace('Apăsări detectate de la START', shownCount), dots: true }
        ] } }
    }),
  lab('encoder-velocity-window', 'Fizică și hardware', 'Viteza encoderului între două citiri',
    'Vezi de ce un ax care se rotește lent poate da alternativ zero și valori mari când estimezi viteza din poziție.',
    String.raw`\widehat v(t)=\frac{N(t)-N(t-T)}{T}\quad[\mathrm{ticks/s}]`,
    [slider('speed', 'Viteza axului (ticks/s)', -100, 100, 5, 15),
      slider('windowMs', 'Fereastra de măsurare (ms)', 20, 300, 20, 200)],
    'Compară ferestrele de 20 ms și 200 ms la 15 ticks/s. La oprirea de la 1,4 s, urmărește cât timp mai apare o valoare nenulă. Repetă cu semn negativ.',
    'O fereastră mai lungă reduce pasul dintre valorile estimate, dar păstrează în calcul mișcarea din trecut o perioadă mai mare.',
    'Contor ideal, probe la fiecare 20 ms, mișcare de la 0,4 s la 1,4 s. Viteza de referință se schimbă instantaneu. Simulăm o estimare din poziții în codul utilizatorului, fără să modelăm getVelocity() sau firmware-ul Hub-ului.',
    ['Câți ticks se adună în 200 ms la 15 ticks/s?', 'Cum deosebești o probă zero de o poziție neschimbată pe tot intervalul de mișcare?'],
    [999473, 999485],
    ({ speed, windowMs }) => {
      const sampleMs = 20
      const lag = windowMs / sampleMs
      const counts = Array.from({ length: 101 }, (_, index) => {
        const timeMs = index * sampleMs
        const movingMs = Math.max(0, Math.min(timeMs - 400, 1000))
        return [timeMs / 1000, Math.floor(0.25 + speed * movingMs / 1000)]
      })
      const velocity = counts.slice(lag).map(([time, count], index) =>
        [time, (count - counts[index][1]) / (windowMs / 1000)])
      const heldCounts = counts.flatMap(([time, count], index) =>
        index === 0 ? [[time, count]] : [[time, counts[index - 1][1]], [time, count]])
      const reference = [[0, 0], [0.4, 0], [0.4, speed], [1.4, speed], [1.4, 0], [2, 0]]
      return { x: 'Timp (s)', y: 'Viteză (ticks/s)', summary: 'Pasul estimării (ticks/s)', value: 1000 / windowMs,
        traces: [trace('Referință ideală', reference), trace('Viteză estimată din poziții', velocity)],
        secondary: { x: 'Timp (s)', y: 'Poziție (ticks)', traces: [trace('Contor la probe', heldCounts)] } }
    }),
  lab('motor-commutation', 'Fizică și hardware', 'Comutația unei spire într-un motor DC',
    'Compară semnul cuplului pentru aceeași spiră înainte și după inversarea curentului.',
    String.raw`\tau=NIAB\sin\theta,\qquad \tau_{\mathrm{comutat}}=N|I|AB|\sin\theta|`,
    [slider('i', 'Curent (A)', 0, 5, 0.1, 2), slider('b', 'Câmp uniform (T)', 0.1, 1, 0.05, 0.5)],
    'Urmărește ce ar face spira fără comutație după 180° și crește curentul.',
    'În modelul comutat, inversarea curentului păstrează semnul cuplului. Chiar și așa, o singură spiră are puncte de cuplu nul.',
    'O spiră, arie 0,01 m², câmp uniform și comutație ideală la 180°. Urmărim cuplul în funcție de unghi, fără a rezolva ecuația mișcării.',
    ['La ce unghiuri se anulează cuplul?', 'Cum pot contribui mai multe spire la cuplu în zona punctului mort?'], [999473, 999521, 999680],
    ({ i, b }) => {
      const torque = angle => 0.01 * i * b * Math.sin(angle * Math.PI / 180)
      return { x: 'Unghiul dintre normala spirei și câmp (°)', y: 'Cuplu (N·m)', traces: [
        trace('Curent cu sens fix', series(360, 180, torque)),
        trace('Curent comutat', series(360, 180, degrees => Math.abs(torque(degrees))))] }
    }),
  lab('bulk-timing', 'Fizică și hardware', 'Bulk Reading și bugetul unei iterații',
    'Estimează impactul numărului de cereri hardware și al variației timpului de răspuns.',
    String.raw`T_k=T_{\mathrm{logic}}+N_{\mathrm{cereri}}\ell_k`,
    [slider('reads', 'Citiri eligibile pe Hub', 1, 8, 1, 4), slider('hubs', 'Hub-uri', 1, 2, 1, 2),
      slider('request', 'Latență pe cerere (ms)', 0.5, 5, 0.1, 2.2), slider('variation', 'Variație latență (%)', 0, 60, 5, 25)],
    'Crește numărul de encodere și compară scenariul cu cereri individuale cu un pachet eligibil per Hub și per iterație.',
    'Cererea bulk amortizează costul comunicării. Citirile neeligibile rămân cereri separate în ambele scenarii.',
    'Model ipotetic cu logică de 2 ms și o citire separată. Reducerea numărului de cereri depinde de API, mod de cache și SDK. Valorile afișate sunt simulări, fără cronometrare de hardware.',
    ['Pentru două Hub-uri, câte pachete bulk noi sunt modelate într-un ciclu?', 'De ce citirea repetată din același cache nu înseamnă o măsurătoare fizică nouă?'], [999491, 999529, 999551],
    ({ reads, hubs, request, variation }) => {
      const duration = (index, requests) => 2 + requests * request * (1 + variation / 100 * noise(index))
      return { x: 'Iterație', y: 'Durată simulată (ms)', traces: [
        trace('Individuale și o citire separată', series(119, 119, k => duration(k, hubs * reads + 1))),
        trace('Bulk și o citire separată', series(119, 119, k => duration(k, hubs + 1)))] }
    }),
  lab('state-entry-vs-schedule', 'Control clasic', 'Timpul programat și timpul petrecut într-o stare',
    'Compară o fereastră fixă de semnalizare cu o durată minimă măsurată de la intrarea efectivă în stare.',
    String.raw`t_{\mathrm{final}}^{\mathrm{fix}}=t_0+200\,\mathrm{ms},\qquad t_{\mathrm{final}}^{\mathrm{rel}}=t_{\mathrm{in}}+100\,\mathrm{ms}`,
    [slider('resumeMs', 'Prima iterație după pauză (ms)', 100, 260, 20, 160)],
    'La 160 ms, compară ieșirile la 200 și 260 ms. Mută revenirea la 220 ms ca să vezi ce se întâmplă dacă întreaga fereastră fixă a trecut.',
    'Varianta absolută respectă reperul global, chiar dacă semnalul se scurtează. Varianta relativă păstrează durata minimă și mută în timp sfârșitul.',
    'Semnalizare simulată. Iterații la 20 ms, cu o pauză după 80 ms. Fereastra nominală este 100–200 ms. În afara iterațiilor se păstrează comanda precedentă.',
    ['Când dau același rezultat cele două variante?', 'De ce un semnal ratat nu poate fi emis retroactiv?'],
    [999471, 999481],
    ({ resumeMs }) => {
      const sampleTimes = series(400, 20, () => 0).map(([time]) => time)
        .filter(time => time <= 80 || time >= resumeMs)
      const signal = endMs => {
        let last = 0
        let activeMs = 0
        const points = []
        for (const [index, time] of sampleTimes.entries()) {
          const value = Number(time >= resumeMs && time < endMs)
          if (index > 0) activeMs += last * (time - sampleTimes[index - 1])
          points.push([time, last], [time, value])
          last = value
        }
        return { points, activeMs }
      }
      const fixed = signal(200)
      const relative = signal(resumeMs + 100)
      return { x: 'Timp (ms)', y: 'Semnal (0 sau 1)', traces: [trace('Fereastră fixă', fixed.points)],
        summary: 'Durată activă în fereastra fixă (ms)', value: fixed.activeMs,
        secondary: { x: 'Timp (ms)', y: 'Semnal (0 sau 1)', traces: [trace('Durată de la intrare', relative.points)],
          summary: 'Durată activă de la intrare (ms)', value: relative.activeMs } }
    }),
  lab('loop-overrun-clusters', 'Fizică și hardware', 'Intervale lente izolate sau consecutive',
    'Compară două bucle cu aceeași distribuție a perioadelor și vezi ce schimbă ordinea intervalelor lente.',
    String.raw`r_k=\begin{cases}r_{k-1}+1,&\Delta t_k>T\\0,&\Delta t_k\le T\end{cases},\qquad r_0=0`,
    [slider('slowCount', 'Număr intervale lente', 1, 20, 1, 4),
      slider('slowMs', 'Perioada intervalelor lente (ms)', 12, 60, 2, 28),
      slider('budgetMs', 'Bugetul unei perioade (ms)', 10, 40, 2, 20)],
    'Compară vârfurile izolate cu grupul de vârfuri. Ridică bugetul exact la perioada lentă și urmărește cum se schimbă numărătoarea depășirilor.',
    'Media, p95, maximul și numărul total de depășiri coincid între configurații. Seria consecutivă poate diferenția cele două rulări.',
    '100 de perioade sintetice pe rulare, 8 ms pentru perioadele obișnuite. Depășirea este strict peste buget. Graficul nu simulează dinamica robotului sau cauza întârzierilor.',
    ['Când pot p95 și maximul să coincidă?', 'În câte intervale consecutive depășești bugetul în fiecare rulare?'],
    [999524, 999494],
    ({ slowCount, slowMs, budgetMs }) => {
      const sampleCount = 100
      const separated = new Set(Array.from({ length: slowCount }, (_, index) =>
        Math.floor((index + 0.5) * sampleCount / slowCount)))
      const groupedStart = 40
      const isolated = Array.from({ length: sampleCount }, (_, index) => [index + 1, separated.has(index) ? slowMs : 8])
      const grouped = Array.from({ length: sampleCount }, (_, index) =>
        [index + 1, index >= groupedStart && index < groupedStart + slowCount ? slowMs : 8])
      const streaks = periods => {
        let length = 0
        return periods.map(([index, period]) => {
          length = period > budgetMs ? length + 1 : 0
          return [index, length]
        })
      }
      const groupedStreak = streaks(grouped)
      return { x: 'Interval', y: 'Perioada buclei (ms)', traces: [
        trace('Întârzieri izolate', isolated), trace('Întârzieri grupate', grouped),
        trace('Bugetul unei perioade', [[1, budgetMs], [sampleCount, budgetMs]])
      ], summary: 'Media ambelor rulări (ms)', value: ((sampleCount - slowCount) * 8 + slowCount * slowMs) / sampleCount,
      secondary: { x: 'Interval', y: 'Depășiri consecutive', traces: [
        trace('Rulare cu întârzieri izolate', streaks(isolated)), trace('Rulare cu întârzieri grupate', groupedStreak)
      ], summary: 'Cea mai lungă serie grupată', value: Math.max(...groupedStreak.map(([, length]) => length)) } }
    }),
  lab('bulk-cache-freshness', 'Fizică și hardware', 'O citire nouă dintr-un cache vechi',
    'Urmărește ce se întâmplă cu poziția și vârsta datelor când unul dintre două Hub-uri nu mai primește clear.',
    String.raw`a_k=t_k-t_{\text{achiziție}},\qquad \mathrm{expirat}\iff a_k>T_{\max}`,
    [slider('skips', 'Iterații fără clear pe Hub B', 0, 8, 1, 4),
      slider('maxAgeMs', 'Pragul de vârstă (ms)', 0, 160, 20, 40),
      slider('speed', 'Mișcare simulată (ticks/iterație)', 0, 10, 1, 5)],
    'Cu valorile inițiale, Hub B păstrează proba de la 60 ms până la următoarea achiziție, la 160 ms. Observă ce se întâmplă la pragul de 40 ms, apoi setează mișcarea la zero și urmărește aceleași vârste.',
    'Vârsta depinde de momentul achiziției. Un contor poate fi neschimbat la repaus și totuși proaspăt. Marcarea fiecărei recitiri cu timpul curent ar ascunde vechimea probei.',
    'Model idealizat la 20 ms, cu citiri eligibile reușite. Ambele Hub-uri văd același profil de test. Hub A primește clear în fiecare iterație, iar omisiunile pe B încep la 80 ms. Simulatorul nu modelează durata tranzacției, firmware-ul sau datele de substituție la erori.',
    ['În ce iterație depășești prima dată 40 ms?', 'Poți depista problema numai din poziție dacă axul stă pe loc?'],
    [999491, 999492],
    ({ skips, maxAgeMs, speed }) => {
      const periodMs = 20
      const skipStart = 80
      const position = time => speed * time / periodMs
      const fresh = series(320, 16, position)
      const cached = []
      const ages = []
      const expired = []
      let acquiredAt = 0
      for (const [time] of fresh) {
        if (time < skipStart || time >= skipStart + skips * periodMs) acquiredAt = time
        const age = time - acquiredAt
        cached.push([time, position(acquiredAt)])
        ages.push([time, age])
        if (age > maxAgeMs) expired.push([time, age])
      }
      return { x: 'Timp (ms)', y: 'Poziția raportată (ticks)', traces: [
        trace('Hub A · probă nouă în fiecare iterație', fresh), trace('Hub B · citire cu cache', cached)
      ], summary: 'Probe Hub B peste prag', value: expired.length,
      secondary: { x: 'Timp (ms)', y: 'Vârsta probei (ms)', traces: [
        trace('Hub A · vârstă zero în model', [[0, 0], [320, 0]]),
        trace('Hub B · vârsta achiziției', ages),
        trace('Pragul acceptat', [[0, maxAgeMs], [320, maxAgeMs]]),
        ...(expired.length ? [{ ...trace('Probe B expirate', expired), dots: true }] : [])
      ] } }
    }),
  lab('homing-contact-priority', 'Control clasic', 'Homing · Contact, confirmare și STOP',
    'Verifică separat comanda axei și evenimentul care stabilește zero.',
    String.raw`t_{\mathrm{valid}}-t_{\mathrm{start}}\ge T_{\mathrm{confirmare}}`,
    [slider('hold', 'Durata minimă de confirmare (ms)', 20, 120, 20, 60),
      slider('cancel', 'STOP în iterația confirmării (0 nu, 1 da)', 0, 1, 1, 0)],
    'Uită-te întâi la contactele de la 100 și 160 ms. Apoi activează STOP în iterația confirmării și compară câte resetări sunt emise.',
    'Comanda către senzor se oprește la prima probă apăsată. La un STOP simultan cu confirmarea, politica laboratorului suprimă și resetul.',
    'Intrări sintetice la 20 ms, pentru un stand orizontal. Contact scurt la 100 ms și contact continuu începând de la 160 ms. Graficul arată comanda software, fără dinamica axei sau semnale electrice.',
    ['De ce contactul scurt nu produce un zero?', 'Poți depista un reset nedorit dacă înregistrezi doar comanda motorului?'],
    [999576, 999570],
    ({ hold, cancel }) => {
      const contact = series(360, 18, time => Number(time === 100 || time >= 160))
      const commands = []
      const resets = []
      const stops = []
      let pressedAt = null
      let finished = false
      for (const [time, pressed] of contact) {
        pressedAt = pressed ? (pressedAt ?? time) : null
        const confirmed = pressedAt !== null && time - pressedAt >= hold
        if (!finished && confirmed) {
          if (cancel) stops.push([time, 1])
          else resets.push([time, 1])
          finished = true
        }
        commands.push([time, pressed || finished ? 0 : -0.2])
      }
      const heldCommands = commands.flatMap(([time, value], index) =>
        index === 0 ? [[time, value]] : [[time, commands[index - 1][1]], [time, value]])
      return {
        x: 'Timp (ms)', y: 'Comandă normalizată', traces: [trace('Comanda axei', heldCommands)],
        summary: 'Număr resetări encoder', value: resets.length,
        secondary: { x: 'Timp (ms)', y: 'Contact și evenimente (0 sau 1)', traces: [
          { ...trace('Contact logic', contact), dots: true },
          ...(resets.length ? [{ ...trace('Reset encoder', resets), dots: true }] : []),
          ...(stops.length ? [{ ...trace('STOP', stops), dots: true }] : [])
        ] }
      }
    }),
  lab('intake-current-persistence', 'Control clasic', 'Intake · Curent efectiv și blocaj observat',
    'Compară încălzirea rezistivă ideală cu verdictul unui detector bazat pe curent și viteză.',
    String.raw`I_{\mathrm{RMS}}=\sqrt{\frac{\sum_i I_i^2\Delta t_i}{\sum_i\Delta t_i}}`,
    [slider('pulse', 'Durata impulsului (ms)', 25, 350, 25, 200),
      slider('peak', 'Curent în impuls (A)', 3, 8, 0.5, 6),
      slider('speed', 'Viteza în impuls (ticks/s)', 0, 400, 25, 50)],
    'Pornește cu valorile implicite. Compară 150 și 175 ms, apoi ridică viteza peste 100 ticks/s fără să schimbi curentul.',
    'Detectorul cere persistență și viteză mică. Curentul efectiv depinde de istoricul curentului, indiferent de verdict.',
    'Date sintetice pe 400 ms, cu 2 A în afara impulsului și comandă activă. Probele vin la 50 ms, cu praguri ilustrative de 5 A, 100 ticks/s și 150 ms. RMS este exact pentru semnalul ideal, fără model termic sau PWM.',
    ['De ce la 150 ms impulsul se termină înainte de confirmare?', 'Ce efect are modificarea exclusivă a vitezei asupra RMS?'],
    [999512, 999517],
    ({ pulse, peak, speed }) => {
      const duration = 400
      const baseline = 2
      const weight = pulse / duration
      const average = weight * peak + (1 - weight) * baseline
      const rms = Math.sqrt(weight * peak ** 2 + (1 - weight) * baseline ** 2)
      const candidates = series(duration, 8, time => Number(time < pulse && peak >= 5 && speed <= 100))
      const confirmation = candidates.find(([time, candidate]) => candidate && time >= 150)
      return {
        x: 'Timp (ms)', y: 'Curent (A)', traces: [
          trace('Impuls și curent de bază', [[0, peak], [pulse, peak], [pulse, baseline], [duration, baseline]]),
          trace('Curent constant de aceeași medie', [[0, average], [duration, average]])
        ],
        summary: 'Curent efectiv al impulsului și bazei (A)', value: rms,
        secondary: { x: 'Timp (ms)', y: '0 normal, 1 suspect, 2 confirmat', traces: [
          { ...trace('Probe ale detectorului', candidates), dots: true },
          ...(confirmation ? [{ ...trace('Prima confirmare', [[confirmation[0], 2]]), dots: true }] : [])
        ], summary: confirmation ? 'Prima confirmare (ms)' : 'Blocaj neconfirmat (0)', value: confirmation?.[0] ?? 0 }
      }
    }),
  lab('asymmetric-motion-profile', 'Control clasic', 'Accelerație și frânare cu limite diferite',
    'Compară inversarea unei referințe de viteză cu un profil de poziție de la repaus la repaus.',
    String.raw`v_{\text{vârf}}=\min\!\left(v_{\max},\sqrt{\frac{2d}{1/a+1/b}}\right)`,
    [slider('accel', 'Accelerația a (m/s²)', 0.5, 3, 0.25, 1),
      slider('brake', 'Decelerația b (m/s²)', 0.5, 3, 0.25, 2),
      slider('distance', 'Distanța până la țintă (m)', 0.1, 2, 0.05, 1)],
    'Cu a = 1 și b = 2, compară timpul până la zero în primul grafic. În al doilea, scade distanța la 0,5 m și observă dispariția croazierei.',
    'Într-o inversare, frânarea reduce modulul vitezei până la zero. În profilul de poziție, aria de sub graficul viteză–timp este distanța.',
    'Referințe ideale. Inversare de la −1 la +1 m/s. Profil rectiliniu cu viteza maximă 1 m/s și fără simularea urmăririi fizice sau a limitării jerk-ului.',
    ['Ce se schimbă la inversare dacă a este egal cu b?', 'De ce frânarea mai slabă poate elimina croaziera?'],
    [999516, 999519],
    ({ accel, brake, distance }) => {
      const stopAt = 1 / brake
      const reverseAt = stopAt + 1 / accel
      const algebraicEnd = 2 / accel
      const reversalDuration = Math.max(reverseAt, algebraicEnd)
      const peak = Math.min(1, Math.sqrt(2 * distance / (1 / accel + 1 / brake)))
      const accelerateFor = peak / accel
      const brakeFor = peak / brake
      const distanceAtMaxSpeed = 1 / (2 * accel) + 1 / (2 * brake)
      const cruiseFor = Math.max(0, distance - distanceAtMaxSpeed) / peak
      const brakeStart = accelerateFor + cruiseFor
      const end = brakeStart + brakeFor
      return {
        x: 'Timp (s)', y: 'Referința la inversare (m/s)', traces: [
          trace('Limitare algebrică', [[0, -1], [1 / accel, 0], [algebraicEnd, 1], [reversalDuration, 1]]),
          trace('Frânare, apoi accelerare', [[0, -1], [stopAt, 0], [reverseAt, 1], [reversalDuration, 1]])
        ],
        summary: 'Timp până la zero cu frânare separată (s)', value: stopAt,
        secondary: { x: 'Timp (s)', y: 'Viteza profilului de poziție (m/s)', traces: [
          trace('Profil asimetric', [[0, 0], [accelerateFor, peak], [brakeStart, peak], [end, 0]]),
          trace('Viteza maximă permisă', [[0, 1], [end, 1]])
        ], summary: 'Durata croazierei (s)', value: cruiseFor }
      }
    }),
  lab('slew', 'Control clasic', 'Rampă de țintă și limitarea comenzii',
    'Pune în evidență unde se aplică o limită de variație și cum afectează recuperarea.',
    String.raw`w_k=w_{k-1}+\operatorname{clip}(w^*_k-w_{k-1},-L\Delta t,L\Delta t)`,
    [slider('rate', 'Limită de variație (unități/s)', 0.15, 3, 0.05, 0.75), slider('kp', 'Kₚ', 0.1, 3, 0.05, 1.5)],
    'După 2,7 s apare o sarcină temporară. Compară varianta în care ții sub control schimbarea țintei cu varianta în care limitezi comanda actuatorului.',
    'O rampă de țintă încetinește schimbările cerute de utilizator. Un limitator la ieșire influențează și cât de repede poate reacționa la sarcină.',
    'Plantă scalară de ordinul întâi cu P + feedforward egal cu referința. Parametrii sunt normalizați. Sarcina este prescrisă.',
    ['Când se schimbă ținta rampată în acest experiment?', 'De ce o limită pe comandă poate întârzia recuperarea după o cădere reală?'], [999516, 999519, 999508],
    ({ rate, kp }) => {
      const dt = 0.02
      let ramp = 0
      let applied = 0
      let speedA = 0
      let speedB = 0
      const data = [[], [], []]
      for (let k = 0; k <= 300; k++) {
        const t = k * dt
        const target = t < 0.5 ? 0 : 0.8
        const disturbance = t >= 2.7 && t < 3.2 ? 0.8 : 0
        ramp += clip(target - ramp, rate * dt)
        const commandA = clip(ramp + kp * (ramp - speedA), 1)
        const wantedB = clip(target + kp * (target - speedB), 1)
        applied += clip(wantedB - applied, rate * dt)
        for (const [i, value] of [target, speedA, speedB].entries()) data[i].push([t, value])
        speedA += dt * (commandA - speedA - disturbance) / 0.45
        speedB += dt * (applied - speedB - disturbance) / 0.45
      }
      return { x: 'Timp (s)', y: 'Viteză normalizată', traces: ['Țintă', 'Rampă pe referință', 'Limitator pe comandă'].map((name, i) => trace(name, data[i])) }
    }),
  lab('poles', 'Control modern', 'Amortizare și poli de ordinul al doilea',
    'Urmărește cum se schimbă poziția polilor și răspunsul la treaptă când reglezi amortizarea.',
    String.raw`\ddot y+2\zeta\omega_n\dot y+\omega_n^2y=\omega_n^2r`,
    [slider('zeta', 'Amortizare ζ', 0, 2, 0.05, 0.45), slider('wn', 'Pulsație naturală (rad/s)', 0.5, 6, 0.1, 3)],
    'Compară ζ = 0,45, ζ = 1 și ζ = 1,5, cu ωₙ fix. Citește și pozițiile polilor.',
    'Polii conjugați apar pentru ζ < 1, polul real dublu la ζ = 1, iar două rădăcini reale diferite pentru ζ > 1.',
    'Model continuu, treaptă unitară și condiții inițiale nule. Curbele folosesc soluția analitică.',
    ['Care este regimul în care oscilația poate persista?', 'De ce un pol dublu poate introduce un factor t în răspuns?'], [999495, 999557, 999627, 999687],
    ({ zeta, wn }) => {
      let evaluate
      let poles
      if (zeta < 1) {
        const damped = wn * Math.sqrt(1 - zeta ** 2)
        evaluate = t => 1 - Math.exp(-zeta * wn * t) * (Math.cos(damped * t) + zeta * wn / damped * Math.sin(damped * t))
        poles = [[-zeta * wn, damped], [-zeta * wn, -damped]]
      } else if (zeta === 1) {
        evaluate = t => 1 - (1 + wn * t) * Math.exp(-wn * t)
        poles = [[-wn, 0]]
      } else {
        const root = Math.sqrt(zeta ** 2 - 1)
        const first = -wn * (zeta - root)
        const second = -wn * (zeta + root)
        evaluate = t => 1 + (second * Math.exp(first * t) - first * Math.exp(second * t)) / (first - second)
        poles = [[first, 0], [second, 0]]
      }
      return { x: 'Timp (s)', y: 'Răspuns la treaptă', traces: [trace('Referință', [[0, 1], [12, 1]]), trace('Ieșire', series(12, 480, evaluate))],
        secondary: { x: 'Re(s)', y: 'Im(s)', equalAxes: true, xDomain: [Math.min(-0.2, ...poles.map(([x])=> x)), 0.2],
          traces: [{ ...trace(zeta === 1 ? 'Pol dublu' : 'Poli', poles), dots: true }] } }
    }),
  lab('pi-pole-placement', 'Control modern', 'Aceiași poli, două răspunsuri PI',
    'Compară viteza și tensiunea cerută pentru PI și PI cu feedforward la aceiași poli.',
    String.raw`P(s)=T(s+a)(s+b),\quad K_P=\frac{T(a+b)-1}{g},\quad K_I=\frac{Tab}{g}`,
    [slider('slow', 'Rata polului lent a (s⁻¹)', 1, 2.9, 0.1, 2), slider('fast', 'Rata polului rapid b (s⁻¹)', 3, 8, 0.1, 4),
      slider('weight', 'Ponderea feedforward w', 0, 1.5, 0.05, 1)],
    'Începe cu polii −2 și −4. Redu w la zero și urmărește cum se suprapun curbele. Schimbă apoi un pol și citește câștigurile sub graficul de tensiune.',
    'Ponderea feedforward schimbă tensiunea inițială și ponderea modurilor, păstrând ambii poli ai modelului. Depășirea afișată este estimată din punctele graficului.',
    'Model continuu ipotetic cu T = 0,5 s și g = 2 unități de viteză/V. Treaptă de la 0 la 1 și stări inițiale nule. Tensiunea este comanda cerută înaintea limitării. Modelul exclude saturația, zgomotul și întârzierile.',
    ['De ce PI fără feedforward urcă monoton la polii −2 și −4?', 'Cum se schimbă tensiunea la t = 0 când crești w?'], [999495, 999627, 999487], piPolePlacement),
  lab('pi-sampled', 'Control modern', 'PI eșantionat și cercul unitate',
    'Vezi cum perioada mută polii discretizați și modifică răspunsul la o abatere inițială.',
    String.raw`a=e^{-h/T},\quad b=g(1-a),\quad
      M=\begin{bmatrix}a-bK_P & bK_I\\-h & 1\end{bmatrix}`,
    [slider('periodMs', 'Perioada eșantionării (ms)', 20, 900, 10, 800)],
    'Compară perioada de 800 ms cu 750 ms, apoi cu 20 ms. Urmărește punctele în planul z și eșantioanele vitezei. Alege 20 ms pentru a suprapune seriile.',
    'Un pol cu modul sub 1 își micșorează contribuția la fiecare pas. La 750 ms, cei doi poli au modul 1 în acest model. La 800 ms, oscilația crește.',
    'Model ipotetic cu T = 0,5 s, g = 2, Kₚ = 1 și Kᵢ = 2. Viteza pleacă cu o unitate sub echilibru. Comanda folosește integrala veche și rămâne fixă între probe. Perioada este constantă. Modelul exclude saturația și latențele suplimentare.',
    ['De ce poli continui negativi pot coexista cu poli discreți în afara cercului?', 'Cum ai testa o singură pauză lungă în mijlocul unui loop rapid?'], [999627, 999551, 999682],
    ({ periodMs }) => {
      const baseline = sampledPiRun(0.02)
      const selected = sampledPiRun(periodMs / 1000)
      const circle = series(2 * Math.PI, 120, angle => Math.sin(angle))
        .map(([angle, imaginary]) => [Math.cos(angle), imaginary])
      return { x: 'Timp (s)', y: 'Abaterea vitezei față de echilibru', xDomain: [0, 8], traces: [
        trace('Perioadă 20 ms', baseline.points),
        { ...trace('Eșantioane la perioada aleasă', selected.points), dots: true }
      ], secondary: {
        x: 'Re(z)',
        y: 'Im(z)',
        equalAxes: true,
        traces: [trace('Cerc unitate', circle), { ...trace('Poli pentru perioada aleasă', selected.poles), dots: true }],
        summary: 'Modul maxim al polilor',
        value: Math.max(...selected.poles.map(([real, imaginary]) => Math.hypot(real, imaginary)))
      } }
    }),
  lab('state-observability', 'Control modern', 'Poziția și viteza văzute de senzori',
    'Compară trei stări inițiale când toate primesc aceeași accelerație cunoscută.',
    String.raw`p(t)=p_0+v_0t+\tfrac12ut^2,\qquad v(t)=v_0+ut`,
    [slider('speed', 'Viteza inițială în A (m/s)', 0, 0.6, 0.05, 0.3),
      slider('acceleration', 'Accelerația comună u (m/s²)', -0.5, 0.5, 0.05, 0.1)],
    'Compară A cu B. Pleacă din aceeași poziție, dar vitezele lor inițiale sunt opuse. Compară apoi A cu C. Au aceeași viteză inițială, iar C pleacă cu 20 cm mai sus.',
    'În graficul poziției poți deosebi A de B după prima citire, dacă vitezele inițiale sunt diferite. În graficul vitezei curbele A și C se suprapun pentru orice comandă comună.',
    'Model cinematic ideal. Poziția se măsoară față de un zero cunoscut. Accelerația este intrarea cunoscută, iar graficele exclud limitele de cursă, frecarea și zgomotul.',
    ['Dacă viteza inițială e zero, ce se întâmplă cu A și B?', 'De ce accelerația comună nu permite senzorului de viteză să distingă A de C?'],
    [999557, 999682, 999627],
    ({ speed, acceleration }) => {
      const starts = [
        ['A · poziție 0,20 m', 0.2, speed],
        ['B · viteză opusă', 0.2, -speed],
        ['C · poziție 0,40 m', 0.4, speed]
      ]
      return {
        x: 'Timp (s)', y: 'Poziție (m)',
        traces: starts.map(([label, p, v]) => trace(label, series(0.5, 50, t => p + v * t + acceleration * t ** 2 / 2))),
        secondary: {
          x: 'Timp (s)', y: 'Viteză (m/s)',
          traces: starts.map(([label, , v]) => trace(label, series(0.5, 50, t => v + acceleration * t)))
        }
      }
    }),
  lab('lift-observer', 'Control modern', 'Estimează viteza liftului din poziție',
    'Compară viteza reală, diferența de poziții și observatorul cu câștig fix.',
    String.raw`\hat x_{k+1}=A_d\hat x_k+B_du_k+L(y_k-C\hat x_k)`,
    [slider('pole', 'Primul pol al observatorului', 0.2, 0.85, 0.05, 0.6),
      slider('noiseCm', 'Abaterea alternantă a poziției (cm)', 0, 3, 0.1, 1)],
    'Pornește fără zgomot și urmărește convergența. Adaugă eroare de poziție și mută primul pol spre 0,2. Al doilea pol este mereu cu 0,1 mai mare.',
    'Diferența citirilor transmite zgomotul direct către viteză. Un observator mai rapid poate prelua mai mult din oscilația citirilor, deși corectează mai repede eroarea de pornire.',
    'Lift cinematic cu accelerație cunoscută și pas de 0,1 s. Encoderul idealizat adaugă o eroare alternantă, nu zgomot măsurat pe robot. Diferența de poziții include corecția pentru accelerația constantă ca să estimeze viteza de la capătul intervalului.',
    ['Ce se schimbă la viteza estimată când muți polii spre zero?', 'De ce comparația se schimbă dacă accelerația reală diferă de comanda folosită de model?'],
    [999557, 999696],
    ({ pole, noiseCm }) => {
      const dt = 0.1
      const acceleration = 0.2
      const secondPole = pole + 0.1
      const positionGain = 2 - pole - secondPole
      const velocityGain = (1 - pole) * (1 - secondPole) / dt
      let position = 0.2
      let velocity = 0.3
      let estimatedPosition = 0
      let estimatedVelocity = 0
      let previousReading
      const truth = []
      const observer = []
      const difference = []
      for (let k = 0; k <= 50; k++) {
        const time = k * dt
        const reading = position + (k % 2 === 0 ? 1 : -1) * noiseCm / 100
        const innovation = reading - estimatedPosition
        truth.push([time, velocity])
        observer.push([time, estimatedVelocity])
        if (k > 0) {
          difference.push([time, (reading - previousReading) / dt + acceleration * dt / 2])
        }
        previousReading = reading
        position += velocity * dt + acceleration * dt ** 2 / 2
        velocity += acceleration * dt
        estimatedPosition += estimatedVelocity * dt + acceleration * dt ** 2 / 2 + positionGain * innovation
        estimatedVelocity += acceleration * dt + velocityGain * innovation
      }
      return { x: 'Timp (s)', y: 'Viteză (m/s)', traces: [
        trace('Viteza reală', truth), trace('Observator', observer), trace('Diferență de poziții', difference)
      ], summary: 'Câștig de corecție a vitezei (s⁻¹)', value: velocityGain }
    }),
  lab('motor-identification', 'Control modern', 'Identificarea și validarea modelului motorului',
    'Estimează constanta de timp pe o treaptă și compară modelul cu o a doua rulare sintetică.',
    String.raw`g=\frac{\Delta y_\infty}{\Delta V},\qquad \hat y(t)=y_0+g\Delta V(1-e^{-t/\widehat T})`,
    [slider('sampleMs', 'Intervalul probelor de calibrare (ms)', 50, 250, 10, 200),
      slider('validationTau', 'Constanta reală în rularea de validare (s)', 0.2, 1, 0.05, 0.65)],
    'Calibrarea folosește 2 → 4 V și 400 → 800 TPS. Reglează intervalul probelor, apoi setează constanta de validare la 0,40 s. Urmărește ce se întâmplă cu reziduurile.',
    'Validarea folosește treapta 3 → 4,5 V. Reziduurile negative din urcare arată că viteza observată este sub predicție. RMSE rezumă abaterea pe fereastra aleasă.',
    'Două rulări sintetice, cu g = 200 TPS/V. Calibrarea folosește T = 0,40 s și pragul de 63,2% interpolat liniar. Platourile sunt considerate cunoscute exact. Modelul exclude zgomotul, întârzierile și saturația.',
    ['Ce efect are o constantă de validare mai mare decât estimarea?', 'Când poate fereastra RMSE să ascundă o abatere din tranzient?'],
    [999560, 999507, 999627], motorIdentification),
  lab('ceva-three-lines', 'Geometrie de bază', 'Ceva · aliniază trei segmente într-un singur punct',
    'Alege pozițiile a trei puncte pe laturi. Verifică dacă dreptele din vârfuri se întâlnesc.',
    String.raw`r_D=\frac{BD}{DC},\qquad r_E=\frac{CE}{EA},\qquad
r_F=\frac{AF}{FB},\qquad r_Dr_Er_F=1`,
    [slider('d', 'Punctul D (1 aproape de B, 3 aproape de C)', 1, 3, 1, 3),
      slider('e', 'Punctul E (1 aproape de C, 3 aproape de A)', 1, 3, 1, 2),
      slider('f', 'Punctul F (1 aproape de A, 5 aproape de B)', 1, 5, 1, 3)],
    'D se află pe BC, E pe CA, F pe AB. Legenda arată rapoartele alese. Caută poziția lui F pentru care dreapta CF trece prin P, intersecția dintre AD și BE.',
    'Fiecare raport de laturi se poate scrie ca un raport de arii de triunghiuri cu înălțime comună. Când dreptele trec prin același P, pe produs apare fiecare arie o dată sus și o dată jos, deci rămâne 1.',
    'Punctele sunt strict pe segmentele laturilor. Pentru D și E rapoartele disponibile sunt 1/2, 1 și 2. Pentru F, raportul ia valorile 1/4, 1/2, 1, 2 și 4, astfel încât există exact o poziție concurentă pentru orice combinație a celorlalte două.',
    ['Dacă rapoartele lui D și E sunt 2 și 1, ce raport alegi pentru F?', 'Unde cad cele trei puncte când toate rapoartele sunt 1?'], [999685],
    ({ d, e, f }) => {
      const A = [0, 0]
      const B = [6, 0]
      const C = [1, 5]
      const rD = 2 ** (d - 2)
      const rE = 2 ** (e - 2)
      const rF = 2 ** (f - 3)
      const divide = (start, end, ratio) => start.map((value, i) => (value + ratio * end[i]) / (1 + ratio))
      const [D, E, F] = [divide(B, C, rD), divide(C, A, rE), divide(A, B, rF)]
      const weightA = rD * rE
      const weightC = rD
      const P = B.map((value, i) => (weightA * A[i] + value + weightC * C[i]) / (weightA + 1 + weightC))
      const product = rD * rE * rF
      return { x: 'X', y: 'Y', equalAxes: true, traces: [
        trace('Triunghiul ABC', [A, B, C, A]),
        trace('AD · BD/DC = ' + rD, [A, D]),
        trace('BE · CE/EA = ' + rE, [B, E]),
        trace('CF · AF/FB = ' + rF, [C, F]),
        { ...trace(product === 1 ? 'P: drepte concurente' : 'P: doar AD și BE se întâlnesc aici', [P]), dots: true }
      ], summary: 'Produsul celor trei rapoarte', value: product }
    }),
  lab('circle-point-power', 'Geometrie de bază', 'Puterea punctului · rotește secanta și verifică produsul',
    'Mută punctul prin interior, pe cerc sau în exterior. Apoi rotește secanta și urmărește ce rămâne constant.',
    String.raw`t_{\pm}=-d\cos\theta\pm\sqrt{R^2-d^2\sin^2\theta},\qquad t_-t_+=d^2-R^2`,
    [slider('distance', 'Distanța OP = d', 0, 7, 0.5, 5),
      slider('angle', 'Direcția dreptei prin P (°)', 0, 90, 5, 0)],
    'Cercul are raza R = 3. P se află la distanța d de centru. θ măsoară direcția dreptei din P față de axa X. t₋ și t₊ sunt deplasările orientate până la intersecții: valorile negative merg în sensul opus direcției alese.',
    'Pune P=(d,0). Un punct de pe dreaptă are coordonatele (d+t cos θ,t sin θ). Pune suma pătratelor egală cu R² și rezultă t²+2d cos θ·t+d²−R²=0. Din relațiile lui Viète, produsul rădăcinilor este termenul liber d²−R².',
    'Dacă expresia din radical este negativă, dreapta ratează cercul și nu are două distanțe reale de înmulțit. Puterea punctului rămâne definită prin d²−R². Tangenta apare când cele două rădăcini coincid.',
    ['Pentru P în interior, de ce au deplasările semne opuse?', 'Cât este puterea punctului pentru d = 5, chiar dacă rotești dreapta până ratează cercul?'], [999685, 999619],
    ({ distance, angle }) => {
      const radius = 3
      const theta = angle * Math.PI / 180
      const cos = Math.cos(theta)
      const sin = Math.sin(theta)
      const onLine = t => [distance + t * cos, sin === 0 ? 0 : t * sin]
      const discriminant = radius ** 2 - (distance * sin) ** 2
      const intersects = discriminant >= -1e-10
      const traces = [
        trace('Cercul de rază 3', series(2 * Math.PI, 100, a => radius * Math.sin(a))
          .map(([a, y]) => [radius * Math.cos(a), y])),
        trace('Dreapta prin P', [onLine(-11), onLine(4)]),
        { ...trace(intersects ? 'Punctul P' : 'Punctul P · dreapta ratează cercul', [[distance, 0]]), dots: true }
      ]
      if (intersects) {
        const offset = Math.sqrt(Math.max(0, discriminant))
        const roots = [-distance * cos - offset, -distance * cos + offset]
        const signedDistance = value => value.toLocaleString('ro-RO', { maximumFractionDigits: 3 })
        traces.push({ ...trace('A · t = ' + signedDistance(roots[0]), [onLine(roots[0])]), dots: true })
        if (offset > 0) {
          traces.push({ ...trace('B · t = ' + signedDistance(roots[1]), [onLine(roots[1])]), dots: true })
        }
      }
      return { x: 'X', y: 'Y', equalAxes: true, traces,
        summary: 'Puterea punctului (unități pătrate)', value: distance ** 2 - radius ** 2 }
    }),
  lab('field-right-triangle', 'Geometrie de bază', 'Diagonala pe teren și înălțimea pe ipotenuză',
    'Reconstruiește diagonala dintre două poziții și vezi cum înălțimea împarte triunghiul dreptunghic în două triunghiuri asemenea.',
    String.raw`c=\sqrt{a^2+b^2},\qquad h=\frac{ab}{c},\qquad p=\frac{a^2}{c},\quad q=\frac{b^2}{c}`,
    [slider('horizontal', 'Cateta orizontală a (cm)', 30, 240, 10, 90),
      slider('vertical', 'Cateta verticală b (cm)', 30, 240, 10, 120)],
    'A este colțul drept. B se află la a cm spre dreapta, C la b cm în sus. Segmentul BC este ipotenuza c. H este piciorul perpendicularei din A pe BC. Sectoarele BH și HC au lungimile p și q.',
    'Pitagora dă lungimea lui BC. Compară aria ab/2 cu aceeași arie scrisă folosind baza BC și înălțimea AH: ch/2. Obții h = ab/c. Triunghiurile ABH și ABC sunt asemenea, deci p/a = a/c. În același fel, q/b = b/c.',
    'Distanța este segmentul direct într-un plan, în centimetri. Dacă traseul are obstacole sau urmează o curbă, distanța efectiv parcursă poate fi mai mare.',
    ['Dacă te deplasezi 90 cm pe X și 120 cm pe Y, care este distanța directă și câți centimetri parcurgi dacă mergi pe cele două catete?', 'De ce p + q trebuie să dea c?'], [999619, 999479],
    ({ horizontal: a, vertical: b }) => {
      const c = Math.hypot(a, b)
      const foot = [a * (b / c) ** 2, b * (a / c) ** 2]
      return { x: 'X (cm)', y: 'Y (cm)', equalAxes: true, traces: [
        trace('Catetele', [[a, 0], [0, 0], [0, b]]),
        trace('Ipotenuza BC', [[a, 0], [0, b]]),
        trace('Înălțimea AH', [[0, 0], foot]),
        { ...trace('Piciorul înălțimii H', [foot]), dots: true }
      ], summary: 'Diagonala BC (cm)', value: c,
      secondary: { x: 'Distanță de la B pe BC (cm)', y: 'Poziția față de axa BC', traces: [
        trace('BH', [[0, 0], [a * a / c, 0]]),
        trace('HC', [[a * a / c, 0], [c, 0]]),
        { ...trace('H', [[a * a / c, 0]]), dots: true }
      ], summary: 'Înălțimea AH (cm)', value: a * b / c } }
    }),
  lab('field-triangle-cosines', 'Geometrie de bază', 'Când unghiul se schimbă, cum se schimbă distanța?',
    'Compară teorema cosinusului cu Pitagora pe un triunghi cu două laturi și unghiul dintre ele cunoscute.',
    String.raw`a^2=b^2+c^2-2bc\cos A,\qquad K=\frac12 bc\sin A`,
    [slider('sideAB', 'Latura AB = c (cm)', 30, 240, 10, 100),
      slider('sideAC', 'Latura AC = b (cm)', 30, 240, 10, 100),
      slider('angle', 'Unghiul A (°)', 15, 165, 15, 60)],
    'Din reperul A măsori distanțele până la B și C și unghiul dintre direcții. a este distanța BC, iar K este aria. Mută unghiul la 90°, apoi încearcă 120°.',
    'Pune B la (c,0) și C la (b cos A,b sin A). Aplică Pitagora diferențelor de coordonate. Dezvoltând pătratele și folosind sin² A + cos² A = 1 obții teorema cosinusului. Pentru arie, baza este c, iar înălțimea față de dreapta AB este b sin A.',
    'Unghiul este cel dintre cele două laturi cunoscute. Pentru A obtuz, proiecția lui C cade pe prelungirea bazei. Coordonatele și aria se calculează în cm, respectiv cm².',
    ['De ce devine BC mai mare la 120° decât la 90°?', 'Ce unghi dă aria maximă când b și c rămân fixe?'], [999619, 999685],
    ({ sideAB: c, sideAC: b, angle }) => {
      const turn = angle * Math.PI / 180
      const x = angle === 90 ? 0 : b * Math.cos(turn)
      const y = b * Math.sin(turn)
      return { x: 'X (cm)', y: 'Y (cm)', equalAxes: true, traces: [
        trace('Triunghiul ABC', [[0, 0], [c, 0], [x, y], [0, 0]]),
        trace('Proiecția pe dreapta AB', [[x, y], [x, 0], [0, 0]])
      ], summary: 'Distanța BC (cm)', value: Math.hypot(c - x, y),
      secondary: { x: 'Unghiul A (°)', y: 'Aria (cm²)', traces: [
        trace('Aria când se schimbă unghiul', series(180, 36, value => c * b * Math.sin(value * Math.PI / 180) / 2)),
        { ...trace('Aria la unghiul ales', [[angle, c * y / 2]]), dots: true }
      ], summary: 'Aria triunghiului (cm²)', value: c * y / 2 } }
    }),
  lab('point-in-polygon-areas', 'Geometrie de bază', 'Punct în interior, pe margine sau în exterior?',
    'Mută punctul P și compară ariile triunghiurilor formate cu muchiile. La un poligon concav aplică testul pe triunghiurile unei partiții.',
    String.raw`2K(A,B,P)=\left|\det(B-A,P-A)\right|,\qquad
\Delta=\sum_i K(V_i,V_{i+1},P)-K_{\mathrm{poligon}}\quad\text{(poligon convex)}`,
    [slider('shape', 'Formă (1 triunghi, 2 dreptunghi, 3 poligon în L)', 1, 3, 1, 2),
      slider('pointX', 'Coordonata x a punctului P (m)', -1, 9, 0.5, 4),
      slider('pointY', 'Coordonata y a punctului P (m)', -1, 8, 0.5, 3)],
    'Vᵢ sunt vârfurile citite în ordine pe contur. K înseamnă aria fără semn, în m². Aria de referință se calculează cu formula șiretului. În dreptunghiul de 8 × 6 m, încearcă P = (4,3), (4,0) și (4,7). Urmărește verdictul lângă grafic și diferența de arie.',
    'La un poligon convex, ariile cu P și fiecare muchie acoperă exact poligonul dacă P este în interior sau pe contur. Pe contur, o arie este zero și P se află între capetele muchiei. În exterior suma depășește aria poligonului. În L, verifică întâi muchiile exterioare, apoi caută un triunghi din partiție pentru care suma celor trei arii mici este egală cu aria lui.',
    'Aici coordonatele sunt pe o grilă de 0,5 m, astfel că egalitățile sunt exacte numeric. Cu poziții măsurate folosește o toleranță de distanță pentru margine. Pentru un poligon concav general ai nevoie de o triangulare validă sau de un test cu o rază. O diagonală a triangulării aflată în interior nu face parte din contur.',
    ['În poligonul în L, de ce (6,5) este în exterior, deși intră în dreptunghiul care încadrează forma?', 'Ce verdict primești pentru (1,1), care se află pe o diagonală interioară, și pentru (3,5), care se află pe contur?'], [999685, 999619],
    ({ shape, pointX, pointY }) => {
      const vertices = [
        [[0, 0], [8, 0], [0, 6]],
        [[0, 0], [8, 0], [8, 6], [0, 6]],
        [[0, 0], [8, 0], [8, 3], [3, 3], [3, 7], [0, 7]]
      ][shape - 1]
      const point = [pointX, pointY]
      const edgesOf = polygon => polygon.map((a, i) => [a, polygon[(i + 1) % polygon.length]])
      const area = ([ax, ay], [bx, by], [px, py]) => Math.abs((bx - ax) * (py - ay) - (by - ay) * (px - ax)) / 2
      const edges = edgesOf(vertices)
      const boundary = edges.some(([a, b]) => area(a, b, point) === 0 &&
        point.every((coordinate, i) => coordinate >= Math.min(a[i], b[i]) && coordinate <= Math.max(a[i], b[i])))
      const triangles = vertices.slice(1, -1).map((vertex, i) => [vertices[0], vertex, vertices[i + 2]])
      const areaTotal = Math.abs(edges.reduce((sum, [[ax, ay], [bx, by]]) => sum + ax * by - ay * bx, 0)) / 2
      const edgeAreas = edges.map(([a, b]) => area(a, b, point))
      const excess = edgeAreas.reduce((sum, value) => sum + value, 0) - areaTotal
      const triangleGaps = triangles.map(triangle =>
        edgesOf(triangle).reduce((sum, [a, b]) => sum + area(a, b, point), 0) - area(...triangle))
      const concave = shape === 3
      const inside = concave ? triangleGaps.includes(0) : excess === 0
      const verdict = boundary ? 'Pe contur' : inside ? 'În interior' : 'În exterior'
      const partitions = concave
        ? triangles.map((triangle, i) => trace('Triunghiul ' + (i + 1), [...triangle, triangle[0]]))
        : edges.map(([a, b], i) => trace('Triunghi cu muchia ' + (i + 1), [a, b, point, a]))
      const measure = concave ? triangleGaps : edgeAreas
      return { x: 'X (m)', y: 'Y (m)', equalAxes: true, traces: [
        ...partitions, trace('Conturul poligonului', [...vertices, vertices[0]]),
        { ...trace('P: ' + verdict, [point]), dots: true }
      ], summary: 'Aria poligonului (m²)', value: areaTotal,
      secondary: { x: concave ? 'Triunghi din partiție' : 'Muchie',
        y: concave ? 'Diferență de arie (m²)' : 'Aria triunghiului cu P (m²)', traces: [
          { ...trace(concave ? 'Sumă minus aria triunghiului' : 'Aria la fiecare muchie',
            measure.map((value, i) => [i + 1, value])), dots: true }
        ], summary: concave ? 'Cea mai mică diferență din partiție (m²)' : 'Suma ariilor minus aria poligonului (m²)',
        value: concave ? Math.min(...triangleGaps) : excess } }
    }),
  lab('euler-decay-step', 'Matematică', 'Când face pasul Euler o soluție stabilă să crească?',
    'Compară răspunsul exact cu o simulare pas cu pas, pe aceleași șase secunde.',
    String.raw`y'=-ky,\qquad y_{n+1}=y_n+h(-ky_n)=(1-hk)y_n,\qquad y(t)=e^{-kt}`,
    [slider('decay', 'Rata de scădere k (1/s)', 0.5, 2, 0.25, 1.5),
      slider('steps', 'Număr de pași în 6 s', 3, 30, 1, 6)],
    'y începe de la 1. k arată cât de repede scade soluția exactă. n este indexul pasului și h = 6 împărțit la numărul de pași, în secunde. Încearcă 6 pași, apoi 4.',
    'Derivata este panta instantanee. Într-un pas Euler îngheți panta la valoarea −kyₙ și o înmulțești cu durata h. Obții factorul 1 − hk. Când este negativ, rezultatul schimbă semnul la fiecare pas. Modulul sub 1 înseamnă că oscilația se stinge, modulul 1 îi păstrează amplitudinea, iar peste 1 o face să crească.',
    'Ecuația continuă are soluția exactă descrescătoare pentru k > 0. Alternarea semnelor din grafic aparține aproximării numerice Euler explicite.',
    ['Pentru k = 1,5, de ce rezultatul estimat crește în amplitudine cu patru pași?', 'Cum alegi h ca să obții o scădere fără alternarea semnului?'], [999687, 999592],
    ({ decay, steps }) => {
      const h = 6 / steps
      const multiplier = 1 - h * decay
      const estimate = Array.from({ length: steps + 1 }, (_, step) => [step * h, multiplier ** step])
      return { x: 'Timp (s)', y: 'Starea y', traces: [
        trace('Soluție exactă', series(6, 120, t => Math.exp(-decay * t))),
        trace('Pași Euler', estimate),
        { ...trace('Valori calculate', estimate), dots: true }
      ], summary: 'Factorul dintre doi pași Euler', value: multiplier }
    }),
  lab('point-segment-projection', 'Matematică', 'Cel mai apropiat punct de segment poate fi un capăt',
    'Proiectează un punct pe dreapta traseului, apoi verifică dacă proiecția se află pe segmentul parcurs.',
    String.raw`t=\frac{(P-A)\cdot(B-A)}{(B-A)\cdot(B-A)},\qquad Q_{\mathrm{segment}}=A+\min(1,\max(0,t))(B-A)`,
    [slider('pointX', 'Coordonata x a punctului P', -3, 10, 0.5, 4),
      slider('pointY', 'Coordonata y a punctului P', -3, 7, 0.5, 0)],
    'Traseul pornește din A = (0,0) și se termină în B = (6,3). P este poziția urmărită. t măsoară progresul de la A către B, cu t = 0 la A și t = 1 la B.',
    'Punctul Q = A + t(B − A) este proiecția pe dreaptă dacă deplasarea P − Q este perpendiculară pe B − A. Produsul lor scalar este atunci zero. Înlocuiești Q, desfaci paranteza și izolezi t. Dacă t iese din intervalul [0,1], punctul cel mai apropiat de segment este capătul din acea direcție.',
    'Distanțe euclidiene în plan și un segment cu lungime nenulă. Graficul punctează proiecția pe dreaptă și indică punctul cel mai apropiat din traseul finit.',
    ['Unde ajunge punctul cel mai apropiat pentru P = (9,3)?', 'De ce distanțele pe dreaptă și pe segment coincid pentru t între 0 și 1?'], [999685, 999619],
    ({ pointX, pointY }) => {
      const t = (6 * pointX + 3 * pointY) / 45
      const segmentT = Math.max(0, Math.min(1, t))
      const point = [pointX, pointY]
      const projection = [6 * t, 3 * t]
      const closest = [6 * segmentT, 3 * segmentT]
      return { x: 'Coordonata x', y: 'Coordonata y', equalAxes: true, traces: [
        trace('Segmentul A–B', [[0, 0], [6, 3]]),
        trace('Perpendiculară pe dreaptă', [point, projection]),
        trace('Distanța până la segment', [point, closest]),
        { ...trace('Poziția P', [point]), dots: true },
        { ...trace('Proiecția pe dreaptă', [projection]), dots: true },
        { ...trace('Punctul cel mai apropiat de pe segment', [closest]), dots: true }
      ], summary: 'Distanța până la segment', value: Math.hypot(pointX - closest[0], pointY - closest[1]) }
    }),
  lab('derivative-secant-limit', 'Matematică', 'Cum apare tangenta din două puncte?',
    'Apropie două puncte de pe un grafic și urmărește cum panta secantei se apropie de derivată.',
    String.raw`\frac{f(a+h)-f(a)}{h}=\frac{(a+h)^2-a^2}{h}=2a+h,\qquad f'(a)=2a`,
    [slider('position', 'Primul punct a', -1, 1, 0.25, 0.5),
      slider('step', 'Pasul spre al doilea punct h', 0.05, 1, 0.05, 0.5)],
    'Funcția f(x) = x² pune fiecărui x în corespondență o înălțime. a fixează primul punct, a + h pe al doilea. Panta secantei este diferența de înălțime împărțită la diferența pe orizontală.',
    'Dezvoltă pătratul: (a + h)² − a² = 2ah + h². Pentru h nenul, simplifici h și rămâne 2a + h. Când h se apropie de zero, panta se apropie de 2a. Asta explică de unde vine formula derivatei în exemplu.',
    'Exemplu exact pentru o parabolă. Glisorul păstrează h pozitiv, deci afișează apropierea din dreapta. Aceeași expresie 2a + h se obține și pentru h negativ.',
    ['Unde tangenta este orizontală?', 'Dacă secanta are panta 1,5 și h = 0,5, ce pantă are tangenta?'], [999592, 999684],
    ({ position, step }) => {
      const tangent = 2 * position
      const secant = tangent + step
      const fromAnchor = slope => x => position ** 2 + slope * (x - position)
      const left = position - 0.5
      const right = position + 1
      return { x: 'x', y: 'Înălțime', traces: [
        trace('Parabolă', series(4, 80, x => (x - 2) ** 2).map(([x, y]) => [x - 2, y])),
        trace('Secantă', [[left, fromAnchor(secant)(left)], [right, fromAnchor(secant)(right)]]),
        trace('Tangentă', [[left, fromAnchor(tangent)(left)], [right, fromAnchor(tangent)(right)]]),
        { ...trace('Puncte de măsură', [[position, position ** 2], [position + step, (position + step) ** 2]]), dots: true }
      ], summary: 'Diferența dintre pante', value: step }
    }),
  lab('jacobian-arm-local-error', 'Matematică', 'Când încetează Jacobianul să aproximeze bine?',
    'Compară deplasarea exactă a vârfului unui braț cu aproximația liniară de lângă poziția inițială.',
    String.raw`y(r,\theta)=r\sin\theta,\qquad \Delta y_{\mathrm{lin}}=\sin\theta\,\Delta r+r\cos\theta\,\Delta\theta`,
    [slider('stretch', 'Schimbarea razei Δr (cm)', -10, 10, 1, 3),
      slider('turn', 'Rotirea cerută Δθ (°)', -70, 70, 5, 30)],
    'Brațul pornește la r = 30 cm și θ = 30°. y este înălțimea vârfului. Δr schimbă lungimea, iar Δθ unghiul. Pentru calculul derivatei, convertim Δθ în radiani.',
    'Ține întâi θ fix și derivează după r, apoi ține r fix și derivează după θ. Obții cele două valori din rândul Jacobianului pentru înălțime. Înmulțește fiecare cu schimbarea intrării corespunzătoare și adună. Graficul compară această predicție cu geometria exactă.',
    'Graficul pornește din aceeași poziție și aplică treptat ambele schimbări. Derivatele se evaluează o singură dată în poziția inițială. Modelul descrie geometria, fără sarcini sau întârzieri.',
    ['Ce se întâmplă cu eroarea când faci schimbări foarte mici?', 'De ce cu Δθ = 0 aproximația înălțimii este exactă?'], [999684, 999685],
    ({ stretch, turn }) => {
      const r = 30
      const theta = Math.PI / 6
      const deltaTheta = turn * Math.PI / 180
      const exact = fraction => {
        if (turn === 0) return fraction * stretch * Math.sin(theta)
        return (r + fraction * stretch) * Math.sin(theta + fraction * deltaTheta) - r * Math.sin(theta)
      }
      const prediction = Math.sin(theta) * stretch + r * Math.cos(theta) * deltaTheta
      return { x: 'Fracțiune din schimbarea aleasă', y: 'Deplasare verticală (cm)', traces: [
        trace('Geometrie exactă', series(1, 40, exact)),
        trace('Predicție locală din Jacobian', [[0, 0], [1, prediction]])
      ], summary: 'Eroare absolută la capăt (cm)', value: Math.abs(exact(1) - prediction) }
    }),
  lab('hessian-mixed-area', 'Matematică', 'Ce măsoară un termen mixt din Hessian?',
    'Schimbă lățimea și înălțimea unui dreptunghi și izolează contribuția produsă când se schimbă amândouă.',
    String.raw`A(x+\Delta x,y+\Delta y)-A(x,y)=y\,\Delta x+x\,\Delta y+\Delta x\,\Delta y,\qquad
\frac{\partial^2 A}{\partial y\,\partial x}=1`,
    [slider('widthChange', 'Schimbare lățime Δx (cm)', -4, 4, 1, 2),
      slider('heightChange', 'Schimbare înălțime Δy (cm)', -4, 4, 1, 3)],
    'A(x,y) = xy este aria, x = 6 cm este lățimea inițială, iar y = 5 cm este înălțimea inițială. Modifică numai lățimea, numai înălțimea, apoi ambele.',
    'Dezvoltă (x + Δx)(y + Δy). După ce scazi aria inițială xy, rămân cele două benzi și produsul ΔxΔy. Derivând A după x obții y. Dacă derivezi apoi după y, obții 1. Acesta e termenul mixt din Hessian.',
    'Exemplu biliniar exact. Pentru alte funcții, Hessianul descrie local termenii de ordinul doi. Δx și Δy pot avea semne diferite, caz în care contribuția mixtă este negativă.',
    ['De ce termenul mixt dispare dacă modifici o singură dimensiune?', 'Ce semn are produsul dacă micșorezi doar una dintre cele două dimensiuni și o mărești pe cealaltă?'], [999684],
    ({ widthChange, heightChange }) => {
      const linear = 5 * widthChange + 6 * heightChange
      const mixed = widthChange * heightChange
      return { x: 'Fracțiune aplicată din ambele schimbări', y: 'Variație a ariei (cm²)', traces: [
        trace('Variația exactă a ariei', series(1, 40, f => linear * f + mixed * f ** 2)),
        trace('Suma contribuțiilor liniare', [[0, 0], [1, linear]])
      ], summary: 'Contribuția mixtă la capăt (cm²)', value: mixed }
    }),
  lab('sensor-base-rate', 'Matematică', 'Cât valorează o alarmă când evenimentul e rar?',
    'Vezi cum se schimbă probabilitatea ca o detecție să fie corectă când apar mai puține obiecte căutate.',
    String.raw`P(\text{obiect}\mid\text{alarmă})=\frac{sp}{sp+q(1-p)}`,
    [slider('prevalence', 'Obiect căutat în lot p (%)', 1, 50, 1, 5),
      slider('sensitivity', 'Detectări când obiectul e prezent s (%)', 50, 100, 1, 90),
      slider('falseRate', 'Alarme în absența obiectului q (%)', 1, 30, 1, 10)],
    'p este proporția obiectelor căutate, s este probabilitatea de alarmă când obiectul este prezent, iar q probabilitatea de alarmă când obiectul lipsește. Bara verticală din P(obiect | alarmă) înseamnă „dacă știm că a apărut o alarmă”.',
    'Imaginează-ți 10.000 de observații cu procentele inițiale. Din 500 cu obiect, 450 alertează corect. Din 9.500 fără obiect, 950 alertează greșit. Dintre toate cele 1.400 de alarme, 450 sunt corecte, adică aproximativ 32%.',
    'Numere așteptate într-un model cu rate fixe. Glisoarele descriu un senzor ipotetic. Un sistem real se verifică prin măsurători la iluminare și poziții diferite.',
    ['De ce valoarea de 90% nu răspunde la întrebarea despre alarmele primite?', 'Ce schimbare ajută mai mult aici: reducerea ratei alarmelor false sau creșterea sensibilității?'], [999594, 999552],
    ({ prevalence, sensitivity, falseRate }) => {
      const trueAlerts = percent => percent * sensitivity
      const falseAlerts = percent => (100 - percent) * falseRate
      return { x: 'Observații cu obiectul căutat (%)', y: 'Număr așteptat de alarme la 10.000 observații', traces: [
        trace('Alarme corecte', series(50, 50, trueAlerts)),
        trace('Alarme false', series(50, 50, falseAlerts)),
        { ...trace('Alarme corecte la proporția aleasă', [[prevalence, trueAlerts(prevalence)]]), dots: true },
        { ...trace('Alarme false la proporția aleasă', [[prevalence, falseAlerts(prevalence)]]), dots: true }
      ], summary: 'Alarme corecte dintre toate alarmele (%)',
      value: 100 * trueAlerts(prevalence) / (trueAlerts(prevalence) + falseAlerts(prevalence)) }
    }),
  lab('definite-integral-rectangles', 'Matematică', 'Integrala definită · Ce adună dreptunghiurile?',
    'Alege unde începi și unde termini, apoi vezi cum o sumă de dreptunghiuri aproximează acumularea cu semn.',
    String.raw`\int_a^b f(x)\,dx=\lim_{n\to\infty}\sum_{k=0}^{n-1}f(a+k\Delta x)\,\Delta x,\qquad \Delta x=\frac{b-a}{n}`,
    [slider('start', 'Capăt de plecare a', 0, 2, 0.25, 0),
      slider('end', 'Capăt final b', 0, 2, 0.25, 2),
      slider('count', 'Număr de dreptunghiuri n', 1, 25, 1, 4)],
    'În figură, x este poziția pe axa orizontală. a este locul de plecare, b locul unde te oprești, n numărul de bucăți egale și k indexul bucății, de la 0 în sus. Δx este pasul cu semn, iar dx arată variabila după care adunăm. În fiecare bucată, f(x) dă înălțimea cu semn la capătul de unde pornești.',
    'Pentru f(x) = x − 1 între 0 și 2, acumularea exactă este zero. Triunghiul de sub axă contribuie cu −0,5, iar cel de deasupra cu +0,5. Încearcă și intervalele 1 → 2 și 2 → 1. Inversarea capetelor schimbă semnul rezultatului exact. Verifică diferența dintre cele două aproximări, care pot folosi înălțimi diferite.',
    'Pentru acest grafic liniar, rezultatul exact este media valorilor din capete înmulțită cu pasul total b − a. Suma de dreptunghiuri converge pentru funcția afișată. Când a = b, lățimile și ambele rezultate sunt zero.',
    ['De ce poate fi integrala zero când graficul mărginește două regiuni?', 'De ce suma de dreptunghiuri se poate îndepărta de rezultat dacă scazi n?'], [999592],
    ({ start, end, count }) => {
      const rate = x => x - 1
      const step = (end - start) / count
      const rectangles = []
      let estimate = 0
      for (let k = 0; k < count; k++) {
        const from = start + step * k
        const to = k === count - 1 ? end : start + step * (k + 1)
        const height = rate(from)
        estimate += height * step
        rectangles.push([from, 0], [from, height], [to, height], [to, 0])
      }
      const exact = (end - start) * (rate(start) + rate(end)) / 2
      return { x: 'Poziția x', y: 'Înălțime cu semn', xDomain: [0, 2], traces: [
        trace('Funcția f(x) = x − 1', [[0, -1], [2, 1]]),
        trace(`Dreptunghiuri (integrala exactă: ${exact})`, rectangles)
      ], summary: 'Suma dreptunghiurilor cu semn', value: estimate }
    }),
  lab('contour', 'Matematică', 'Integrala lui 1/z pe cerc',
    'Urmărește separat rotația privirii și schimbarea distanței față de origine pe un arc.',
    String.raw`z(t)=c+\rho e^{it},\qquad \int_{\gamma}\frac{dz}{z}=\ln\!\frac{|z(T)|}{|z(0)|}+i[\theta(T)-\theta(0)]`,
    [slider('radius', 'Raza ρ', 0.5, 2, 0.1, 1), slider('signedTurns', 'Fracțiune orientată dintr-o tură', -1, 1, 0.05, 1),
      slider('center', 'Centrul pe axa reală c', 0, 3, 0.1, 0)],
    'Pe orizontală vezi partea reală a punctului z, pe verticală partea imaginară. ρ este raza, c mută centrul, iar T este unghiul total parcurs pe cerc, cu semn. Încearcă c = 2, ρ = 1 și o jumătate de tură. Pleci la distanța 3 de origine și ajungi la distanța 1.',
    'Jumătatea de cerc cu c = 2 și ρ = 1 are partea imaginară zero și partea reală ln(1/3). La o tură completă revii la distanța inițială, deci partea reală este zero. Dacă arcul atinge originea, integrala obișnuită nu este definită.',
    'Model geometric ideal, cu raza strict pozitivă. Graficul compară argumentul principal cu valoarea continuă. Pentru o fracțiune de tură, rezultatul aparține unui arc deschis.',
    ['Când poate un cerc care trece prin origine să aibă totuși un arc fără singularitate?', 'De ce pot coincide unghiurile afișate la capete chiar dacă ai acumulat o tură?'],
    [999619, 999592, 999686, 999478],
    ({ radius, signedTurns, center }) => {
      const sweep = 2 * Math.PI * signedTurns
      const point = angle => [center + radius * Math.cos(angle), radius * Math.sin(angle)]
      const samples = series(1, 200, fraction => sweep * fraction)
      const path = samples.map(([, angle]) => point(angle))
      const hitsOrigin = center === radius && Math.abs(signedTurns) >= 0.5
      const plot = { x: 'Re(z)', y: 'Im(z)', equalAxes: true,
        traces: [trace('Cerc de referință', series(2 * Math.PI, 200, t => t).map(([, t]) => point(t))), trace('Arc parcurs', path),
          { ...trace('Punctul de plecare', [path[0]]), dots: true },
          { ...trace('Capătul arcului', [path.at(-1)]), dots: true },
          { ...trace(hitsOrigin ? 'Singularitate pe arc · integrală nedefinită' : 'Origine', [[0, 0]]), dots: true }] }
      if (hitsOrigin) return plot

      const principal = path.map(([x, y], i) => [samples[i][0], Math.atan2(y, x)])
      // When the origin is enclosed, factor out e^(it). The other factor stays in the right half-plane.
      const continuous = center < radius
        ? samples.map(([fraction, angle]) => [fraction,
          angle + Math.atan2(-center * Math.sin(angle), radius + center * Math.cos(angle))])
        : principal
      const imaginaryIntegral = center > radius && Number.isInteger(2 * signedTurns) ? 0 : continuous.at(-1)[1]
      const initialRadius = center + radius
      const logDistance = path.map(([x, y], i) => [samples[i][0], Math.log(Math.hypot(x, y) / initialRadius)])
      return { ...plot, summary: 'Partea imaginară a integralei (rad)', value: imaginaryIntegral,
        secondary: { x: 'Fracțiune parcursă din arcul ales', y: 'Unghi (rad)', traces: [
          { ...trace('Argument principal (probe)', principal), dots: true },
          trace('Argument continuu', continuous)
        ] },
        extraCharts: [{ x: 'Fracțiune parcursă din arcul ales', y: 'Logaritmul raportului distanțelor',
          traces: [trace('ln(distanța curentă / distanța inițială)', logDistance)],
          summary: 'Partea reală a integralei', value: logDistance.at(-1)[1] }] }
    }),
  lab('lyapunov', 'Control modern', 'Funcția Lyapunov pentru o dinamică scalară',
    'Compară starea cu o mărime pozitivă care scade sau crește pe măsură ce sistemul evoluează.',
    String.raw`\dot x=-kx,\qquad V=x^2/2,\qquad \dot V=-2kV`,
    [slider('k', 'Rată k (s⁻¹)', -1, 3, 0.05, 0.8), slider('x0', 'Stare inițială', -2, 2, 0.05, 1.4)],
    'Schimbă semnul lui x₀, apoi semnul lui k. Compară direcția mișcării cu sensul variației lui V.',
    'Semnul lui x₀ se vede în stare. V este nenegativă și scade când k > 0, pentru x nenul.',
    'Model scalar exact, fără saturație, perturbații sau zgomot.',
    ['Ce se întâmplă cu V pentru k = 0?', 'De ce V poate scădea când x crește de la −2 către zero?'], [999557, 999558, 999688],
    ({ k, x0 }) => {
      const state = t => x0 * Math.exp(-k * t)
      return { x: 'Timp (s)', y: 'Stare', traces: [trace('x', series(4, 200, state))],
        secondary: { x: 'Timp (s)', y: 'Funcție Lyapunov', traces: [trace('V', series(4, 200, t => state(t) ** 2 / 2))] } }
    }),
  {
    id: 'autonomy', category: 'Matematică', title: 'Bézier, Hermite și lungimea de arc',
    objective: 'Mișcă punctul de control și compară parametrul geometric cu distanța acumulată. Include și ajustarea unei drepte din date.',
    nodes: [999619, 999620, 999622, 999623, 999628, 999629], href: '/autonomy-lab.html'
  }
]

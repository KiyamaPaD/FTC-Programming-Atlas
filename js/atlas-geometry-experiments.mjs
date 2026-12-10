const control = (key, label, min, max, step, initial) => ({ key, label, min, max, step, initial })
const trace = (label, ...points) => ({ label, points })
const polygon = (label, points) => trace(label, ...points, points[0])
const subtract = ([x, y], [a, b]) => [x - a, y - b]
const length = ([x, y]) => Math.hypot(x, y)
const distance = (a, b) => length(subtract(a, b))
const squaredDistance = (a, b) => subtract(a, b).reduce((sum, term) => sum + term ** 2, 0)
const cross = ([x, y], [a, b]) => x * b - y * a
const dot = ([x, y], [a, b]) => x * a + y * b
const roundoff = value => Math.abs(value) < 1e-12 ? 0 : value
const along = (a, b, t) => a.map((value, i) => value + t * (b[i] - value))
const midpoint = (a, b) => along(a, b, 0.5)
const centroid = (a, b, c) => a.map((value, i) => (value + b[i] + c[i]) / 3)
const area = points => Math.abs(points.reduce((sum, p, i) => sum + cross(p, points[(i + 1) % points.length]), 0)) / 2
const plane = (traces, labels, measurements) => ({ x: 'X (u)', y: 'Y (u)', equalAxes: true, traces, labels, measurements })

export const geometryExperiments = [
  {
    id: 'leibniz-centroid', title: 'Leibniz · mută punctul față de centrul de greutate',
    objective: 'Compară suma distanțelor la pătrat cu valoarea minimă plus penalizarea pentru depărtarea de G.',
    model: String.raw`PA^2+PB^2+PC^2=\frac{AB^2+BC^2+CA^2}{3}+3PG^2`,
    controls: [
      control('offsetX', 'Deplasarea lui P față de G pe X (u)', -6, 6, 0.25, 2),
      control('offsetY', 'Deplasarea lui P față de G pe Y (u)', -6, 6, 0.25, 1)
    ],
    instruction: 'P este punctul mobil. G este centrul de greutate. Încearcă deplasările (0,0), (1,0) și (0,1), apoi mută P în exteriorul triunghiului.',
    interpretation: 'Calculează stânga din PA, PB și PC. Pentru dreapta, folosește cele trei laturi și PG. Mutarea lui P cu o unitate din G adaugă 3 u² indiferent de direcție.',
    limits: 'Triunghiul este fix. Relația folosește distanțe euclidiene la pătrat și se aplică oricărei poziții a lui P în plan.',
    questions: ['De ce două puncte de pe același cerc cu centrul în G dau aceeași sumă?', 'Ce valori obții pentru P = G?'],
    nodes: [999685],
    simulate({ offsetX, offsetY }) {
      const a = [0, 0], b = [6, 0], c = [1, 4]
      const g = centroid(a, b, c)
      const p = [g[0] + offsetX, g[1] + offsetY]
      const direct = [a, b, c].reduce((sum, vertex) => sum + squaredDistance(p, vertex), 0)
      const minimum = (squaredDistance(a, b) + squaredDistance(b, c) + squaredDistance(c, a)) / 3
      const penalty = 3 * squaredDistance(p, g)
      const labels = { A: a, B: b, C: c, ...(penalty ? { G: g, P: p } : { 'P = G': g }) }
      return plane([polygon('Triunghiul ABC', [a, b, c]), trace('PA și PB', a, p, b), trace('PC', p, c), trace('PG', p, g)], labels,
        [['Suma PA² + PB² + PC² (u²)', direct], ['Minimul la G (u²)', minimum], ['3PG² (u²)', penalty],
          ['Minim + 3PG² (u²)', minimum + penalty], ['Diferența absolută (u²)', Math.abs(roundoff(direct - minimum - penalty))]])
    }
  },
  {
    id: 'stewart-division', title: 'Stewart · mută punctul D pe latura BC',
    objective: 'Compară lungimea geometrică a cevianei AD cu lungimea dedusă din laturi și segmentarea bazei.',
    model: String.raw`AD^2=\frac{AC^2\cdot BD+AB^2\cdot DC}{BC}-BD\cdot DC`,
    controls: [
      control('apexX', 'Coordonata x a vârfului A (u)', -2, 8, 0.25, 3),
      control('height', 'Înălțimea vârfului A (u)', 1, 8, 0.25, 4),
      control('position', 'D pe segmentul BC (%)', 0, 100, 5, 35)
    ],
    instruction: 'B = (0,0), C = (6,0). Mută D la mijloc pentru mediană, apoi la B sau C. Mută și vârful A în afara proiecției bazei.',
    interpretation: 'Măsoară BD și DC separat. AD măsurat din coordonate coincide cu AD obținut din formula lui Stewart. Când D coincide cu B, rezultatul este AB.',
    limits: 'D rămâne pe segmentul BC. Pentru D pe o prelungire este necesară o formulare cu segmente orientate.',
    questions: ['Ce rezultat obții când D e la C?', 'Cu A = (3,4), cum se schimbă AD când treci de la 30% la 70%?'],
    nodes: [999685],
    simulate({ apexX, height, position }) {
      const a = [apexX, height], b = [0, 0], c = [6, 0]
      const d = along(b, c, position / 100)
      const m = distance(b, d), n = distance(d, c)
      const direct = distance(a, d)
      const predicted = Math.sqrt((squaredDistance(a, c) * m + squaredDistance(a, b) * n) / distance(b, c) - m * n)
      const labels = { A: a, [position === 0 ? 'B = D' : 'B']: b, [position === 100 ? 'C = D' : 'C']: c }
      if (position > 0 && position < 100) labels.D = d
      return plane([trace('Laturile AB și AC', b, a, c), trace('BD = m', b, d), trace('DC = n', d, c), trace('Ceviana AD', a, d)], labels,
        [['BD (u)', m], ['DC (u)', n], ['AD din coordonate (u)', direct],
          ['AD din Stewart (u)', predicted], ['Diferența absolută (u)', Math.abs(roundoff(direct - predicted))]])
    }
  },
  {
    id: 'ptolemy-circle', title: 'Ptolemeu · deplasează un vârf pe cerc și în afara lui',
    objective: 'Compară produsul diagonalelor cu suma produselor laturilor opuse, înainte și după ieșirea din configurația inscriptibilă.',
    model: String.raw`AC\cdot BD\leq AB\cdot CD+BC\cdot DA\qquad\text{egalitate dacă ABCD este inscriptibil}`,
    controls: [
      control('angleB', 'Unghiul vârfului B pe cerc (°)', 45, 115, 5, 80),
      control('angleC', 'Unghiul vârfului C pe cerc (°)', 165, 220, 5, 185),
      control('radial', 'Raza lui D relativ la cerc (%)', 80, 120, 5, 100)
    ],
    instruction: 'A, B și C rămân pe cercul de rază 4. Mută B și C, apoi schimbă raza punctului D de la 100% la 80% sau la 120%.',
    interpretation: 'Cu D pe cerc, cei doi membri sunt egali. Dacă muți D radial, diferența dintre suma produselor laturilor și produsul diagonalelor devine pozitivă.',
    limits: 'Controalele păstrează patrulaterul convex și ordinea A–B–C–D. O diferență foarte mică afișată ca zero poate proveni din rotunjire.',
    questions: ['Mutarea lui B pe cerc afectează egalitatea?', 'Poate ieșirea lui D spre interior să rupă egalitatea la fel ca ieșirea spre exterior?'],
    nodes: [999685, 999619],
    simulate({ angleB, angleC, radial }) {
      const point = (angle, r = 4) => [r * Math.cos(angle * Math.PI / 180), r * Math.sin(angle * Math.PI / 180)]
      const a = point(0), b = point(angleB), c = point(angleC), d = point(300, 4 * radial / 100)
      const diagonalProduct = distance(a, c) * distance(b, d)
      const oppositeSides = distance(a, b) * distance(c, d) + distance(b, c) * distance(d, a)
      const circle = Array.from({ length: 73 }, (_, index) => point(index * 5))
      return plane([trace('Cercul prin A, B și C', ...circle), polygon('Patrulaterul ABCD', [a, b, c, d]),
        trace('Diagonala AC', a, c), trace('Diagonala BD', b, d)], { A: a, B: b, C: c, D: d },
      [['AC × BD (u²)', diagonalProduct], ['AB × CD + BC × DA (u²)', oppositeSides],
        ['Diferența laturi − diagonale (u²)', roundoff(oppositeSides - diagonalProduct)]])
    }
  },
  {
    id: 'varignon-midpoints', title: 'Varignon · construiește patrulaterul mijloacelor',
    objective: 'Verifică jumătățile diagonalelor și raportul ariilor când schimbi forma patrulaterului.',
    model: String.raw`EF=\frac{AC}{2},\qquad FG=\frac{BD}{2},\qquad K_{EFGH}=\frac{K_{ABCD}}2`,
    controls: [
      control('cornerX', 'Coordonata x a vârfului C (u)', 6, 9, 0.25, 7),
      control('cornerY', 'Coordonata y a vârfului D (u)', 2, 5, 0.25, 4)
    ],
    instruction: 'E, F, G și H sunt mijloacele laturilor, în ordine. Deformează conturul și compară EF cu jumătate din AC, apoi FG cu jumătate din BD.',
    interpretation: 'EF este segmentul mijlociu al triunghiului ABC. FG este segmentul mijlociu în BCD. Cele patru mijloace formează un paralelogram, iar aria sa rămâne jumătate din aria conturului.',
    limits: 'Exemplul folosește patrulatere convexe și nedegenerate. Aria este calculată în u² din coordonatele vârfurilor.',
    questions: ['Are EFGH nevoie de unghiuri drepte pentru a avea jumătate din arie?', 'Ce diagonală este paralelă cu FG?'],
    nodes: [999685],
    simulate({ cornerX, cornerY }) {
      const a = [0, 0], b = [8, 0], c = [cornerX, 4], d = [1, cornerY]
      const [e, f, g, h] = [midpoint(a, b), midpoint(b, c), midpoint(c, d), midpoint(d, a)]
      const outer = area([a, b, c, d]), inner = area([e, f, g, h])
      return plane([polygon('Conturul ABCD', [a, b, c, d]), polygon('Paralelogramul EFGH', [e, f, g, h]),
        trace('Diagonala AC', a, c), trace('Diagonala BD', b, d)],
      { A: a, B: b, C: c, D: d, E: e, F: f, G: g, H: h },
      [['EF (u)', distance(e, f)], ['AC / 2 (u)', distance(a, c) / 2],
        ['FG (u)', distance(f, g)], ['BD / 2 (u)', distance(b, d) / 2],
        ['Aria ABCD (u²)', outer], ['Aria EFGH (u²)', inner], ['Aria EFGH / aria ABCD', inner / outer]])
    }
  },
  {
    id: 'menelaus-signed-segments', title: 'Menelaus · urmărește semnele pe prelungire',
    objective: 'Mută secanta care taie triunghiul și verifică produsul celor trei rapoarte orientate.',
    model: String.raw`\frac{\overline{BD}}{\overline{DC}}\frac{\overline{CE}}{\overline{EA}}\frac{\overline{AF}}{\overline{FB}}=-1`,
    controls: [
      control('onBC', 'Fracțiunea orientată B→C pentru D', 0.15, 0.85, 0.05, 0.65),
      control('onAB', 'Fracțiunea orientată A→B pentru F', -1, -0.2, 0.05, -0.35)
    ],
    instruction: 'Alege D pe BC și F pe dreapta AB înainte de A. E este intersecția dintre DF și CA. Urmărește segmentele AF și FB în sensul A→B.',
    interpretation: 'D și E sunt între capetele laturilor lor. AF are semn negativ, iar FB are semn pozitiv. Produsul rapoartelor rămâne −1 cât timp punctele sunt coliniare în această configurație.',
    limits: 'Configurația exclude atingerea vârfurilor și liniile paralele cu latura CA. Rapoartele sunt definite pe axe orientate individual pentru fiecare latură.',
    questions: ['De ce AF are semn negativ dacă distanța dintre A și F este pozitivă?', 'Ce produs obții dacă elimini toate semnele?'],
    nodes: [999685],
    simulate({ onBC, onAB }) {
      const a = [2, 5], b = [0, 0], c = [8, 0]
      const d = along(b, c, onBC), f = along(a, b, onAB)
      const direction = subtract(f, d)
      const onCA = cross(subtract(d, c), direction) / cross(subtract(a, c), direction)
      const e = along(c, a, onCA)
      const af = onAB * distance(a, b), fb = (1 - onAB) * distance(a, b)
      const bd = onBC / (1 - onBC), ce = onCA / (1 - onCA)
      return plane([polygon('Triunghiul ABC', [a, b, c]), trace('Secanta DEF', d, f),
        trace('Prelungirea laturii AB dincolo de A', a, f)],
      { A: a, B: b, C: c, D: d, E: e, F: f },
      [['BD / DC', bd], ['CE / EA', ce], ['AF orientat (u)', af], ['FB orientat (u)', fb],
        ['AF / FB', af / fb], ['Produsul celor trei rapoarte', bd * ce * af / fb]])
    }
  },
  {
    id: 'euler-line-centers', title: 'Dreapta lui Euler · construiește O, G și H',
    objective: 'Urmărește centrul circumscris O, centrul de greutate G și ortocentrul H când schimbi triunghiul.',
    model: String.raw`\overrightarrow{OH}=3\overrightarrow{OG},\qquad OG:GH=1:2\quad\text{dacă }O\ne H`,
    controls: [
      control('apexX', 'Coordonata x a vârfului A (u)', 0, 8, 0.25, 2),
      control('heightScale', 'Înălțimea relativ la triunghiul echilateral', 0.5, 1.5, 0.05, 0.75)
    ],
    instruction: 'B = (0,0) și C = (8,0). Mută A la x = 0 pentru cazul dreptunghic și încearcă x = 4 cu înălțime relativă 1 pentru cazul echilateral.',
    interpretation: 'O vine din mediatoare, H din înălțimi, iar G din media coordonatelor. Verifică lungimile și reziduul vectorial OH − 3OG. Când centrele coincid, raportul devine nedeterminat.',
    limits: 'Vârful A rămâne deasupra lui BC. În cazul echilateral cele trei centre coincid și desenul marchează un singur punct comun.',
    questions: ['Unde se mută O pentru un triunghi dreptunghic?', 'Ce se întâmplă cu raportul când toate cele trei centre coincid?'],
    nodes: [999685, 999619],
    simulate({ apexX, heightScale }) {
      const height = 4 * Math.sqrt(3) * heightScale
      const a = [apexX, height], b = [0, 0], c = [8, 0], m = midpoint(b, c)
      const g = centroid(a, b, c)
      const o = [m[0], (squaredDistance(a, b) - 2 * m[0] * apexX) / (2 * height)]
      const h = [apexX, apexX * (8 - apexX) / height]
      const ac = subtract(c, a)
      const foot = along(a, c, dot(subtract(b, a), ac) / dot(ac, ac))
      const same = distance(o, h) < 1e-12
      const labels = { A: a, B: b, C: c, ...(same ? { 'O = G = H': g } : { O: o, G: g, H: h }) }
      const traces = [polygon('Triunghiul ABC', [a, b, c]), trace('Mediana din A', a, m),
        trace('Mediatoarele lui BC și AC', m, o, midpoint(a, c)),
        trace('Înălțimea din A', a, [apexX, 0]), trace('Înălțimea din B', b, foot)]
      if (!same) traces.push(trace('Dreapta lui Euler: segmentul OH', o, h))
      const oh = subtract(h, o), og = subtract(g, o)
      return {
        ...plane(traces, labels, [['OG (u)', roundoff(distance(o, g))], ['GH (u)', roundoff(distance(g, h))],
          ['GH / OG', same ? 'Nedefinit pentru centre coincidente' : distance(g, h) / distance(o, g)],
          ['Norma reziduului OH − 3OG (u)', roundoff(length(oh.map((value, i) => value - 3 * og[i])))]]),
        labelOffsets: { O: [-7, -6], H: [7, -6], G: [7, 15] }
      }
    }
  }
].map(experiment => ({ category: 'Geometrie de bază', ...experiment }))

const stopWords = new Set('a al ale cu de despre din do for how in la of pe pentru sa the to un una unui vreau'.split(' '))

const aliases = {
  motor: ['motoare', 'motors', 'dcmotor', 'dc motor'],
  motoare: ['motor', 'motors', 'dcmotor', 'dc motor'],
  motors: ['motor', 'motoare', 'dcmotor', 'dc motor'],
  encoder: ['encoders', 'encodere'],
  encoders: ['encoder', 'encodere'],
  encodere: ['encoder', 'encoders'],
  odometrie: ['odometry'],
  odometry: ['odometrie'],
  pid: ['pidf'],
  pidf: ['pid'],
  'fara encoder': ['without encoder', 'run without encoder', 'runwithoutencoder'],
  'without encoder': ['fara encoder', 'run without encoder', 'runwithoutencoder'],
  autonomie: ['autonom', 'autonomous', 'autonomous mode'],
  autonomous: ['autonomie', 'autonom'],
  viziune: ['vision'],
  vision: ['viziune'],
  'pedro pathing': ['pedropathing'],
  pedropathing: ['pedro pathing'],
  'road runner': ['roadrunner'],
  roadrunner: ['road runner'],
  'set power': ['setpower'],
  setpower: ['set power'],
  'set velocity': ['setvelocity'],
  setvelocity: ['set velocity'],
  'april tag': ['apriltag'],
  apriltag: ['april tag']
}

const camelCaseBoundary = /([a-zăâîșțşţ])([A-ZĂÂÎȘȚŞŢ])/g
const lowercaseBeforeCapital = /[a-zăâîșțşţ]$/
const uppercaseAfterLowercase = /^[A-ZĂÂÎȘȚŞŢ]/

export function normalizeAtlasSearch(value) {
  return String(value ?? '')
    .replace(camelCaseBoundary, '$1 $2')
    .normalize('NFD').replace(/\p{M}/gu, '').toLowerCase()
    .replace(/[^a-z0-9]+/g, ' ').trim()
}

export function atlasSearchGroups(value) {
  const words = normalizeAtlasSearch(value).split(' ').filter(Boolean)
  const groups = new Map()
  for (let i = 0; i < words.length && groups.size < 8; i++) {
    const phrase = words.slice(i, i + 2).join(' ')
    let word = words[i]
    if (phrase.includes(' ') && Object.hasOwn(aliases, phrase)) {
      word = phrase
      i++
    }
    if (!stopWords.has(word) && word.length <= 48) {
      groups.set(word, [word, ...(Object.hasOwn(aliases, word) ? aliases[word] : [])])
    }
  }
  return [...groups.values()]
}

export function matchesAtlasTerms(text, groups, {prefix = false} = {}) {
  const normalized = ' ' + normalizeAtlasSearch(text) + ' '
  return groups.every((group, index) => group.some(term => normalized.includes(' ' + term + ' ')) ||
    (prefix && index === groups.length - 1 && group[0].length >= 3 && normalized.includes(' ' + group[0])))
}

const sourceOrder = ['title', 'metadata', 'documentation', 'code', 'media', 'file']

export function rankAtlasResults(candidates, serverHits, query, groups, metadataText) {
  if (!groups.length) return []
  const hits = new Map(serverHits.map(row => [Number(row.found_node_id), row]))
  const phrase = normalizeAtlasSearch(query)
  return candidates.flatMap(candidate => {
    const { node } = candidate
    const title = normalizeAtlasSearch(node.title)
    const direct = matchesAtlasTerms(title, groups)
    const titlePrefix = !direct && matchesAtlasTerms(title, groups, {prefix: true})
    const metadata = !direct && !titlePrefix && matchesAtlasTerms(metadataText(candidate), groups, {prefix: true})
    const server = hits.get(Number(node.id))
    if (!direct && !titlePrefix && !metadata && !server) return []
    const sources = new Set(server?.sources || [])
    if (direct || titlePrefix) sources.add('title')
    if (metadata) sources.add('metadata')
    const boost = title === phrase ? 200 : title.startsWith(phrase + ' ') ? 130
      : (' ' + title + ' ').includes(' ' + phrase + ' ') ? 95 : direct ? 68 : titlePrefix ? 35 : metadata ? 22 : 0
    return [{...candidate, score: boost + Number(server?.score || 0),
      sources: sourceOrder.filter(source => sources.has(source)), preview: server?.preview || ''}]
  }).sort((a, b) => b.score - a.score || a.node.title.localeCompare(b.node.title, 'ro') || a.node.id - b.node.id)
    .slice(0, 40)
}

function searchTextOffsets(text) {
  const units = []
  let normalized = ''
  let previous = ''

  for (const { 0: raw, index } of text.matchAll(/.\p{M}*/gsu)) {
    const letter = raw.normalize('NFD').replace(/\p{M}/gu, '').toLowerCase()
    const separator = lowercaseBeforeCapital.test(previous) && uppercaseAfterLowercase.test(raw)
    previous = raw

    if (separator && normalized && !normalized.endsWith(' ')) {
      normalized += ' '
      units.push(null)
    }

    for (const char of letter) {
      if (/[a-z0-9]/.test(char)) {
        normalized += char
        units.push({ start: index, end: index + raw.length })
      } else if (normalized && !normalized.endsWith(' ')) {
        normalized += ' '
        units.push(null)
      }
    }
  }

  return { normalized: normalized.trimEnd(), units }
}

function findHighlightMatches({ normalized, units }, pattern) {
  return Array.from(normalized.matchAll(pattern), (match) => {
    const start = match.index + match[1].length
    return [units[start].start, units[start + match[2].length - 1].end]
  })
}

export function atlasHighlightRanges(texts, query) {
  const phrase = normalizeAtlasSearch(query)
  const groups = atlasSearchGroups(query)
  if (!phrase || !groups.length) return texts.map(() => [])

  const blocks = texts.map(searchTextOffsets)
  const exact = new RegExp('(^| )(' + phrase + ')(?= |$)', 'g')
  const exactRanges = blocks.map((block) => findHighlightMatches(block, exact))
  if (exactRanges.some((ranges) => ranges.length)) return exactRanges

  const terms = [...new Set(groups.flat())].sort((a, b) => b.length - a.length)
  const prefix = groups.at(-1)[0]
  const alternatives = prefix.length >= 3
    ? terms.join('|') + '|' + prefix + '[a-z0-9]*'
    : terms.join('|')
  const pattern = new RegExp('(^| )(' + alternatives + ')(?= |$)', 'g')
  return blocks.map((block) => findHighlightMatches(block, pattern))
}

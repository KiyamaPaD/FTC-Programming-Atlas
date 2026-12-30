// Stable editorial identifiers, never derived from translated heading text.
const SECTION = /^atlas-section-[a-z][a-z0-9]*(?:-[a-z0-9]+)*$/
const HEADINGS = 'h1,h2,h3,h4,h5,h6'
const positiveId = value => {
  const number = Number(value)
  return /^[1-9]\d*$/.test(String(value)) && Number.isSafeInteger(number) ? number : null
}
export const sectionId = value => typeof value === 'string' && value.length <= 96 && SECTION.test(value) ? value : null
export const isSectionHeading = tag => /^H[1-6]$/.test(tag)
export function sectionAliases(value) {
  return [...new Set(String(value || '').trim().split(/\s+/).map(sectionId).filter(Boolean))].slice(0, 12)
}

export function parseTeamNodeHash(hash) {
  const match = /^#team-(\d+)-node-(\d+)(?:\/(atlas-section-[a-z0-9-]+))?$/.exec(String(hash || ''))
  if (!match) return null
  const teamId = positiveId(match[1]), nodeId = positiveId(match[2])
  const section = match[3] ? sectionId(match[3]) : null
  return teamId && nodeId && (!match[3] || section) ? {teamId, nodeId, section} : null
}
export function parsePublicNodeId(path) {
  const match = /^\/node\/(\d+)(?:\/[^/?#]*)?\/?$/.exec(String(path || ''))
  return match ? positiveId(match[1]) : null
}
export function sectionRoutePath(base, section) {
  const key = sectionId(section)
  return key ? base + (base.startsWith('/#team-') ? '/' : '#') + key : base
}
export function sectionForNode(location, node) {
  if (!node) return null
  if (node.isTeamNode) {
    const route = location.pathname === '/' && parseTeamNodeHash(location.hash)
    return route && route.teamId === Number(node.teamId) && route.nodeId === Number(node.id) ? route.section : null
  }
  return parsePublicNodeId(location.pathname) === Number(node.id) ? sectionId(String(location.hash || '').slice(1)) : null
}

// Narrowly validate only authored heading IDs and aliases. Duplicate canonical IDs
// are removed from *every* occurrence; aliases never shadow canonical IDs.
export function normalizeSectionAnchors(root) {
  const headings = [...root.querySelectorAll(HEADINGS)]
  const canonical = new Map(), aliases = new Map()
  for (const h of headings) {
    const key = sectionId(h.getAttribute('id'))
    if (!key) { h.removeAttribute('id'); h.removeAttribute('data-atlas-section-aliases'); continue }
    canonical.set(key, [...(canonical.get(key) || []), h])
  }
  for (const [key, owners] of canonical) {
    if (owners.length !== 1) {
      for (const h of owners) { h.removeAttribute('id'); h.removeAttribute('data-atlas-section-aliases') }
      continue
    }
    const h = owners[0]
    for (const alias of sectionAliases(h.getAttribute('data-atlas-section-aliases'))) {
      if (!canonical.has(alias)) aliases.set(alias, [...(aliases.get(alias) || []), h])
    }
  }
  for (const h of headings) {
    const unique = sectionAliases(h.getAttribute('data-atlas-section-aliases')).filter(alias => aliases.get(alias)?.length === 1 && aliases.get(alias)[0] === h)
    if (unique.length) h.setAttribute('data-atlas-section-aliases', unique.join(' '))
    else h.removeAttribute('data-atlas-section-aliases')
  }
}
export function findSectionHeading(root, section) {
  const key = sectionId(section)
  if (!root || !key) return null
  const headings = [...root.querySelectorAll(HEADINGS)]
  const exact = headings.filter(h => h.id === key)
  if (exact.length) return exact.length === 1 ? exact[0] : null
  const alias = headings.filter(h => sectionId(h.id) && sectionAliases(h.getAttribute('data-atlas-section-aliases')).includes(key))
  return alias.length === 1 ? alias[0] : null
}
export function focusSectionHeading(heading, scrollContainer) {
  if (!heading || !scrollContainer) return false
  heading.tabIndex = -1
  heading.focus({preventScroll:true})
  const top = heading.getBoundingClientRect().top - scrollContainer.getBoundingClientRect().top + scrollContainer.scrollTop - 12
  scrollContainer.scrollTop = Math.max(0, top)
  return true
}

// Only the current, already-authorized workspace candidates may participate.
// Ambiguous mappings explicitly fall back to the public lesson.
export function resolveSectionLink(href, {siteOrigin, localOrigin, currentNode, currentPath, readableTeamNodes = []}) {
  if (!href || !currentNode) return null
  const local = href.startsWith('#') && sectionId(href.slice(1))
  if (local) return {href: sectionRoutePath(currentPath, local), section: local}
  let url
  try { url = new URL(href, siteOrigin + '/') } catch { return null }
  if (![siteOrigin, localOrigin].includes(url.origin) || url.username || url.password) return null
  const team = url.pathname === '/' ? parseTeamNodeHash(url.hash) : null
  if (team?.section) {
    // No new private route is rendered into a public lesson.
    if (!currentNode.isTeamNode) return {blocked:true}
    return {href: sectionRoutePath('/#team-' + team.teamId + '-node-' + team.nodeId, team.section), section: team.section}
  }
  const nodeId = parsePublicNodeId(url.pathname), key = sectionId(url.hash.slice(1))
  if (!nodeId || !key) return null
  if (currentNode.isTeamNode) {
    const candidates = readableTeamNodes.filter(n => n.isTeamNode && Number(n.teamId) === Number(currentNode.teamId) && Number(n.sourcePublicNodeId) === nodeId && positiveId(n.id))
    if (candidates.length === 1) return {href: sectionRoutePath('/#team-' + candidates[0].teamId + '-node-' + candidates[0].id, key), section:key}
    return {href: sectionRoutePath('/node/' + nodeId, key), section:key, globalFallback:true}
  }
  return {href: sectionRoutePath('/node/' + nodeId, key), section:key}
}

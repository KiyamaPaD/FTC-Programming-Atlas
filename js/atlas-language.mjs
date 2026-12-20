// The v2 preference belongs to a workspace; browser locale and legacy v1 never override it.
export const LANGUAGE_PREFIX = 'ftc_atlas_language_v2:'
export const INFOTRONX_SCOPE = 'team:1' // ftc-main · infotronx-19119
const supported = value => value === 'en' || value === 'ro'
const get = (storage, key) => { try { return storage?.getItem(key) } catch { return null } }
export function atlasLanguageScope(location, storage) {
  const params = new URLSearchParams(location.search || '')
  const teamRoute = String(location.hash || '').match(/^#team-(\d+)-node-\d+/)
  const team = teamRoute?.[1] || params.get('team')
  if (team && /^\d+$/.test(team) && Number(team) > 0) return `team:${Number(team)}`
  if (/^\/node\//.test(location.pathname || '') || /(?:study-library|autonomy-lab)\.html$/.test(location.pathname || '')) return 'global'
  if (['team', 'team-roadmaps'].includes(get(storage, 'ftc_atlas_primary_section_v2'))) {
    const saved = get(storage, 'ftc_atlas_active_team_v1')
    if (/^\d+$/.test(saved || '') && Number(saved) > 0) return `team:${Number(saved)}`
  }
  return 'global'
}
export function readAtlasLanguage({ location = typeof window === 'undefined' ? {} : window.location, storage = typeof localStorage === 'undefined' ? null : localStorage, scope = atlasLanguageScope(location, storage), allowQuery = true } = {}) {
  const query = allowQuery && new URLSearchParams(location.search || '').get('lang')
  if (supported(query)) return query
  const saved = get(storage, LANGUAGE_PREFIX + scope)
  return supported(saved) ? saved : scope === INFOTRONX_SCOPE ? 'ro' : 'en'
}
export function saveAtlasLanguage(value, { location = typeof window === 'undefined' ? {} : window.location, storage = typeof localStorage === 'undefined' ? null : localStorage, scope = atlasLanguageScope(location, storage) } = {}) {
  if (!supported(value)) return false
  try { storage.setItem(LANGUAGE_PREFIX + scope, value); return true } catch { return false }
}

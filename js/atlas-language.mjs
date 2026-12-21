// The v2 preference belongs to a workspace; browser locale and legacy v1 never override it.
export const LANGUAGE_PREFIX = 'ftc_atlas_language_v2:'
export const INFOTRONX_SCOPE = 'team:1' // ftc-main · infotronx-19119
export const LANGUAGE_METADATA_KEY = 'atlas_language_preferences_v2'
const AUTH_STORAGE_KEY = 'sb-sznohntrlyynbhdigdgb-auth-token'
const CACHE_PREFIX = 'ftc_atlas_user_languages_v2:'
const parse = value => { try { return JSON.parse(value) } catch { return null } }
const supportedScope = value => value === 'global' || /^team:[1-9]\d*$/.test(value)
let configuredClient = null
let standaloneClient = null
export function configureAtlasLanguageClient(client) { configuredClient = client }
export function atlasStoredLanguageUser(storage) {
  let session = parse(get(storage, AUTH_STORAGE_KEY))
  if (typeof session === 'string') session = parse(session)
  return session?.user || session?.session?.user || null
}
export function atlasLanguagePreferences(user) {
  const values = user?.user_metadata?.[LANGUAGE_METADATA_KEY]
  return values && typeof values === 'object' && !Array.isArray(values)
    ? Object.fromEntries(Object.entries(values).filter(([k,v]) => supportedScope(k) && supported(v))) : {}
}
export function syncAtlasLanguageUser(user, storage = typeof localStorage === 'undefined' ? null : localStorage) {
  if (!user?.id) return
  try { storage?.setItem(CACHE_PREFIX + user.id, JSON.stringify(atlasLanguagePreferences(user))) } catch {}
}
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
export function readAtlasLanguage({ location = typeof window === 'undefined' ? {} : window.location, storage = typeof localStorage === 'undefined' ? null : localStorage, scope = atlasLanguageScope(location, storage), allowQuery = true, user } = {}) {
  const query = allowQuery && new URLSearchParams(location.search || '').get('lang')
  if (supported(query)) return query
  const account = user === undefined ? atlasStoredLanguageUser(storage) : user
  const cached = account?.id ? parse(get(storage, CACHE_PREFIX + account.id)) : null
  const saved = account?.id
    ? (user === undefined && cached && typeof cached === 'object' ? cached[scope] : atlasLanguagePreferences(account)[scope])
    : get(storage, LANGUAGE_PREFIX + scope)
  return supported(saved) ? saved : scope === INFOTRONX_SCOPE ? 'ro' : 'en'
}
export function saveAtlasLanguage(value, { location = typeof window === 'undefined' ? {} : window.location, storage = typeof localStorage === 'undefined' ? null : localStorage, scope = atlasLanguageScope(location, storage) } = {}) {
  if (!supported(value)) return false
  try { storage.setItem(LANGUAGE_PREFIX + scope, value); return true } catch { return false }
}

export async function persistAtlasLanguage(value, { location = typeof window === 'undefined' ? {} : window.location, storage = typeof localStorage === 'undefined' ? null : localStorage, scope = atlasLanguageScope(location, storage), client = configuredClient } = {}) {
  if (!supported(value) || !supportedScope(scope)) throw new Error('Unsupported Atlas language or workspace.')
  if (!client && atlasStoredLanguageUser(storage)?.id) {
    if (!standaloneClient) {
      const { createClient } = await import('https://esm.sh/@supabase/supabase-js@2.112.3')
      standaloneClient = createClient('https://sznohntrlyynbhdigdgb.supabase.co','sb_publishable_Qv7L9k8PD2zN1LKuXXHzMQ_FfGDR_e4',{auth:{persistSession:true,autoRefreshToken:true,detectSessionInUrl:true}})
    }
    client = standaloneClient
  }
  if (!client) return saveAtlasLanguage(value,{location,storage,scope})
  const {data: sessionData,error: sessionError}=await client.auth.getSession()
  if (sessionError) throw sessionError
  if (!sessionData?.session) {
    if (atlasStoredLanguageUser(storage)?.id) throw new Error('Session expired. Sign in again.')
    return saveAtlasLanguage(value,{location,storage,scope})
  }
  const {data,error}=await client.auth.getUser()
  if (error || !data?.user?.id) throw error || new Error('Unable to verify your account.')
  const account=data.user
  const preferences={...atlasLanguagePreferences(account),[scope]:value}
  const {data:saved,error:saveError}=await client.auth.updateUser({data:{[LANGUAGE_METADATA_KEY]:preferences}})
  if (saveError || saved?.user?.id!==account.id) throw saveError || new Error('Language preference was not saved.')
  syncAtlasLanguageUser(saved.user,storage)
  return true
}

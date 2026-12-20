// Public metadata is paginated. Full lesson bodies load only for a reader/editor request.
export async function fetchPublicTranslations({ origin, projectId, key, nodeId = null, fetcher = fetch }) {
  const rows = [], pageSize = 500
  for (let offset = 0; ; offset += pageSize) {
    const url = new URL('/rest/v1/atlas_translations', origin)
    for (const [name, value] of Object.entries({select:'entity_type,entity_id,field_name,language,value,content_format',project_id:`eq.${projectId}`,language:'eq.en',order:'id',limit:String(pageSize),offset:String(offset)})) url.searchParams.set(name,value)
    if (nodeId == null) url.searchParams.set('or','(entity_type.neq.node,field_name.neq.content)')
    else { url.searchParams.set('entity_type','eq.node');url.searchParams.set('entity_id',`eq.${Number(nodeId)}`) }
    const response = await fetcher(url, {headers:{apikey:key,accept:'application/json'}})
    if (!response.ok) throw new Error(`Translation lookup failed with HTTP ${response.status}`)
    const page = await response.json()
    if (!Array.isArray(page)) throw new Error('Invalid translation response')
    rows.push(...page)
    if (page.length < pageSize) return rows
  }
}

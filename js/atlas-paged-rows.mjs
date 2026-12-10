// Every page uses the same scope and a unique sort order within that scope.
export async function readAtlasRows(client, table, columns, scope, { isCurrent = () => true } = {}) {
  const pageSize = 1000
  const rows = []
  let total = null

  while (isCurrent()) {
    const offset = rows.length
    const options = offset === 0 ? { count: 'exact' } : undefined
    const query = scope(client.from(table).select(columns, options))
    const { data, error, count } = await query.range(offset, offset + pageSize - 1)
    if (!isCurrent()) break
    if (error) return { data: null, error }
    if (offset === 0) total = count ?? null
    if (!data?.length) return { data: rows, error: null }
    rows.push(...data)
    // A project may cap REST responses below the requested page size.
    if (total === null ? data.length < pageSize : rows.length >= total) return { data: rows, error: null }
  }

  return { data: null, error: null }
}

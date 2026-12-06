export function studyTeamId(value) {
  const serialized = String(value ?? '')
  if (!/^[1-9]\d*$/.test(serialized)) return null
  const id = Number(serialized)
  return Number.isSafeInteger(id) ? id : null
}

export function studyLibraryUrl(view, { entry, team } = {}) {
  const query = new URLSearchParams({ view })
  if (entry) query.set('entry', entry)
  const id = studyTeamId(team)
  if (id) query.set('team', String(id))
  return '/study-library.html?' + query
}

export function studyTraceCsv(traces) {
  const lines = ['x,serie,y']
  for (const { label, points } of traces) {
    const quoted = '"' + label.replaceAll('"', '""') + '"'
    for (const [x, y] of points) lines.push([x, quoted, y].join(','))
  }
  return lines.join('\n')
}

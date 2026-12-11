import { readAtlasRows } from './atlas-paged-rows.mjs?v=153'

const englishRows = (client, projectId, entityType, scope = query => query) =>
  readAtlasRows(client, 'atlas_translations', 'entity_id,field_name,value,content_format', query =>
    scope(query.eq('project_id', projectId).eq('entity_type', entityType).eq('language', 'en')).order('id'))

async function englishAttachments(client, projectId, type, attachments, fields) {
  if (!attachments.length) return null
  const { data } = await englishRows(client, projectId, type, query =>
    query.in('entity_id', attachments.map(item => item.id)).in('field_name', fields))
  if (!data?.length) return null
  const values = new Map(data.map(row => [`${row.entity_id}:${row.field_name}`, row.value]))
  return attachments.map(item => ({
    ...item,
    ...Object.fromEntries(fields.map(field => [field, values.get(`${item.id}:${field}`)?.trim() || item[field]]))
  }))
}

// Public reading uses public tables only. Team nodes and their read state stay isolated.
export async function publicRows(client, projectId, table, columns = '*') {
  const { data, error } = await readAtlasRows(client, table, columns, query =>
    query.eq('project_id', projectId).order('id'))
  if (error) throw error
  return data
}

export async function loadGlobalIndex(client, projectId, { english = false } = {}) {
  const names = ['atlas_nodes', 'atlas_edges', 'atlas_roadmaps', 'atlas_roadmap_steps',
    'atlas_categories', 'atlas_difficulties']
  const [nodeRows, edges, roadmaps, steps, categories, difficulties, departmentsResult, translationResult, roadmapTranslationResult] = await Promise.all([
    ...names.map(name => publicRows(client, projectId, name,
      name === 'atlas_nodes' ? 'id,title,tag,x,y,width,height,category_id,difficulty_id,content_format,created_at,updated_at' : '*')),
    readAtlasRows(client, 'atlas_node_departments', 'node_id,department_id', query =>
      query.eq('project_id', projectId).order('node_id').order('department_id')),
    english ? englishRows(client, projectId, 'node', query => query.eq('field_name', 'title')) : { data: [] },
    english ? englishRows(client, projectId, 'roadmap') : { data: [] }
  ])
  if (departmentsResult.error) throw departmentsResult.error
  const departments = departmentsResult.data
  const englishTitles = new Map((translationResult.data || []).map(row => [Number(row.entity_id), row.value]))
  const roadmapTranslations = new Map((roadmapTranslationResult.data || []).map(row =>
    [`${row.entity_id}:${row.field_name}`, row.value]))
  const roadmapText = (id, field, source) => roadmapTranslations.get(`${id}:${field}`)?.trim() || source
  return {
    categories, difficulties,
    nodes: nodeRows.map(row => ({
      id: Number(row.id), isTeamNode: false,
      title: englishTitles.get(Number(row.id)) || row.title || '', sourceTitle: row.title || '', legacyTag: row.tag || '',
      categoryId: row.category_id, difficultyId: row.difficulty_id, tagIds: [],
      departmentIds: departments.filter(d => d.node_id === row.id).map(d => Number(d.department_id)),
      x: Number(row.x), y: Number(row.y), width: row.width, height: row.height,
      content: '', contentFormat: row.content_format || 'html', contentLoaded: false,
      attachmentsLoaded: false, contentLoadError: null, codeSnippets: [], media: [], files: [], references: [],
      links: edges.filter(e => e.source_id === row.id).map(e => ({
        targetId: Number(e.target_id), label: e.label || 'relație',
        controlPoints: Array.isArray(e.control_points) ? e.control_points : []
      })),
      createdAt: row.created_at, updatedAt: row.updated_at
    })),
    roadmaps: roadmaps.map(row => ({
      id: Number(row.id), title: roadmapText(row.id, 'title', row.title), slug: row.slug,
      description: row.description?.trim() ? roadmapText(row.id, 'description', row.description) : row.description,
      sourceTitle: row.title, sourceDescription: row.description,
      departmentId: Number(row.department_id), isActive: row.is_active, sortOrder: row.sort_order,
      steps: steps.filter(s => s.roadmap_id === row.id).sort((a,b) => a.position - b.position || a.id - b.id)
        .map(s => ({
          id: s.id, nodeId: Number(s.node_id), position: s.position,
          note: s.note?.trim() ? roadmapText(row.id, `step:${s.node_id}:note`, s.note) : s.note,
          sourceNote: s.note, isOptional: s.is_optional
        }))
    }))
  }
}

export async function loadGlobalDetail(client, projectId, node, { english = false } = {}) {
  const query = table => readAtlasRows(client, table, '*', scoped =>
    scoped.eq('project_id', projectId).eq('node_id', node.id).order('sort_order').order('id'))
  const [documentResult, codesResult, mediaResult, filesResult, translationResult] = await Promise.all([
    client.from('atlas_nodes').select('content,content_format,updated_at').eq('project_id', projectId).eq('id', node.id).single(),
    query('atlas_node_code_snippets'), query('atlas_node_media'), query('atlas_node_files'),
    english ? englishRows(client, projectId, 'node', q => q.eq('entity_id', node.id).in('field_name', ['content', 'overview']))
      : { data: [] }
  ])
  const results = [documentResult, codesResult, mediaResult, filesResult]
  for (const result of results) if (result.error) throw result.error
  const [document, codes, media, files] = results.map(r => r.data)
  const translation = translationResult.data?.find(row => row.field_name === 'content' && row.value.trim())
  const englishOverview = translationResult.data?.find(row => row.field_name === 'overview')?.value || ''
  const common = r => ({id: Number(r.id), nodeId: node.id, title: r.title || '', description: r.description || '', sortOrder: r.sort_order})
  const codeSnippets = codes.map(r => ({...common(r), language: r.language, code: r.code}))
  const mediaItems = media.map(r => ({...common(r), mediaType: r.media_type, storagePath: r.storage_path,
    externalUrl: r.external_url, mimeType: r.mime_type, fileSize: r.file_size, caption: r.caption || ''}))
  let englishDocument = null
  if (translation) {
    const [translatedCode, translatedMedia] = await Promise.all([
      englishAttachments(client, projectId, 'snippet', codeSnippets, ['title', 'description']),
      englishAttachments(client, projectId, 'media', mediaItems, ['title', 'caption'])
    ])
    englishDocument = { content: translation.value, contentFormat: translation.content_format }
    if (translatedCode) englishDocument.codeSnippets = translatedCode
    if (translatedMedia) englishDocument.media = translatedMedia
  }
  return {
    content: document.content || '', contentFormat: document.content_format, updatedAt: document.updated_at,
    englishDocument, englishOverview,
    contentLoaded: true, attachmentsLoaded: true, contentLoadError: null,
    codeSnippets, media: mediaItems,
    files: files.map(r => ({...common(r), storagePath: r.storage_path, originalName: r.original_name,
      relativePath: r.relative_path, mimeType: r.mime_type, fileSize: r.file_size}))
  }
}

export async function loadSourceComparison(client, projectId, teamId, teamNodeId, publicNodeId, options) {
  const scoped = (table, columns) => client.from(table).select(columns).eq('project_id', projectId)
  const codeFields = 'language,title,description,code,sort_order'
  const results = await Promise.all([
    scoped('atlas_team_nodes', 'content,content_format,source_snapshot')
      .eq('team_id', teamId).eq('id', teamNodeId).single(),
    scoped('atlas_nodes', 'content,content_format').eq('id', publicNodeId).single(),
    readAtlasRows(client, 'atlas_team_node_code_snippets', codeFields, query =>
      query.eq('project_id', projectId).eq('team_id', teamId).eq('node_id', teamNodeId)
        .order('sort_order').order('id'), options),
    readAtlasRows(client, 'atlas_node_code_snippets', codeFields, query =>
      query.eq('project_id', projectId).eq('node_id', publicNodeId)
        .order('sort_order').order('id'), options)
  ])
  for (const result of results) if (result.error) throw result.error
  const [team, global, teamCode, globalCode] = results.map(r => r.data)
  if (!team || !global) throw new Error('Documentul nu este disponibil.')
  return {
    baseline: team.source_snapshot || {},
    teamDocument: { content: team.content, contentFormat: team.content_format, codeSnippets: teamCode || [] },
    publicDocument: { content: global.content, contentFormat: global.content_format, codeSnippets: globalCode || [] }
  }
}

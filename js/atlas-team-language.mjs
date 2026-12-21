// A Team Atlas owns its translations. Source/editor models always remain Romanian.
export function teamEnglishEnabled(team) {
  return Boolean(team) && team?.documentationLanguage !== 'ro' && team?.documentation_language !== 'ro'
}
export function teamUsesEnglish(node, team, english) {
  return Boolean(english && node?.isTeamNode && teamEnglishEnabled(team) && (node.englishTitle?.trim() || node.englishContent?.trim()))
}
export function teamDisplayTitle(node, team, english) {
  return english && node?.isTeamNode && teamEnglishEnabled(team) ? node.englishTitle?.trim() || `[RO] ${node.title || ''} · EN unavailable` : node?.title || ''
}
export function teamEnglishDocument(node) {
  if (!node?.englishContent?.trim()) return null
  return {
    content: node.englishContent, contentFormat: 'html',
    codeSnippets: (node.codeSnippets || []).map(s => ({ ...s,
      title: s.englishTitle?.trim() || s.title,
      description: s.englishDescription?.trim() || s.description })),
    files: (node.files || []).map(f => ({...f,title:f.englishTitle?.trim() || f.title,description:f.englishDescription?.trim() || f.description})),
    media: (node.media || []).map(m => ({ ...m,
      title: m.englishTitle?.trim() || m.title,
      caption: m.englishCaption?.trim() || m.caption }))
  }
}

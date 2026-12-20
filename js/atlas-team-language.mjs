// A Team Atlas owns its translations. Source/editor models always remain Romanian.
export function teamEnglishEnabled(team) {
  return team?.documentationLanguage !== 'ro' && team?.documentation_language !== 'ro'
}
export function teamUsesEnglish(node, team, english) {
  return Boolean(english && node?.isTeamNode && teamEnglishEnabled(team) && node.englishCurrent)
}
export function teamDisplayTitle(node, team, english) {
  return teamUsesEnglish(node, team, english) ? node.englishTitle?.trim() || node.title : node?.title || ''
}
export function teamEnglishDocument(node) {
  if (!node?.englishCurrent || !node.englishContent?.trim()) return null
  return {
    content: node.englishContent, contentFormat: 'html',
    codeSnippets: (node.codeSnippets || []).map(s => ({ ...s,
      title: s.englishTitle?.trim() || s.title,
      description: s.englishDescription?.trim() || s.description })),
    media: (node.media || []).map(m => ({ ...m,
      title: m.englishTitle?.trim() || m.title,
      caption: m.englishCaption?.trim() || m.caption }))
  }
}

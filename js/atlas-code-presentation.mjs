const normalize = value => String(value || '').normalize('NFC').replace(/\s+/gu, ' ').trim()

// Keep a lesson's authored heading/description, and avoid printing the same
// labels a second time inside the immediately following code card.
export function inlineSnippetLabels(snippet, context = {}) {
  return {
    title: normalize(snippet.title) && normalize(snippet.title) === normalize(context.heading)
      ? '' : snippet.title,
    description: normalize(snippet.description) && normalize(snippet.description) === normalize(context.paragraph)
      ? '' : snippet.description
  }
}

import assert from 'node:assert/strict'
import { test } from 'node:test'
import { splitAtlasMath, protectAtlasMathHtml } from '../js/atlas-math.js'
import { renderToString } from '../js/vendor/katex-0.19.1/katex.mjs'

test('comparison signs in TeX cannot turn into HTML tags before sanitization', () => {
  assert.equal(protectAtlasMathHtml(String.raw`<p>Low if \(e<-h\), high if \(e>h\).</p>`),
    String.raw`<p>Low if \(e&lt;-h\), high if \(e&gt;h\).</p>`)
  assert.equal(protectAtlasMathHtml(String.raw`\[m=\max\{y_k:t_{j-1}<t_k\le t_j\}\]`),
    String.raw`\[m=\max\{y_k:t_{j-1}&lt;t_k\le t_j\}\]`)
})

test('math HTML protection is idempotent and preserves normal markup and currency', () => {
  const source = String.raw`<h2>Cost $5</h2><p>\(a&lt;b\)</p><code>x &lt; y</code>`
  assert.equal(protectAtlasMathHtml(source), source)
  const protectedSource = protectAtlasMathHtml(String.raw`<p>$$a<b$$</p>`)
  assert.equal(protectAtlasMathHtml(protectedSource), protectedSource)
})

test('Romanian word labels render as text rather than strict math identifiers', () => {
  assert.match(renderToString(String.raw`\tfrac12 J_m(3\omega_{\text{ieșire}})^2`, {
    trust: false, strict: 'error', throwOnError: true
  }), /<math/)
})

test('reads inline and multiline display math while leaving currency and normal prose alone', () => {
  assert.deepEqual(splitAtlasMath(String.raw`Costă $5. Viteza este \(\frac{d}{t}\). $$a^2+b^2=c^2$$`), [
    { text: 'Costă $5. Viteza este ' },
    { tex: String.raw`\frac{d}{t}`, display: false },
    { text: '. ' },
    { tex: 'a^2+b^2=c^2', display: true }
  ])
  assert.deepEqual(splitAtlasMath('\\[\nx+y\n\\]'), [{ tex: 'x+y', display: true }])
})

test('leaves escaped, incomplete and oversized expressions readable as author text', () => {
  for (const value of [String.raw`\\(x\)`, String.raw`\(x`, String.raw`\( \)`, '\\(' + 'x'.repeat(2401) + '\\)']) {
    assert.deepEqual(splitAtlasMath(value), [{ text: value }])
  }
})

test('local KaTeX renders accessible math and does not allow HTML URLs', () => {
  const options = { trust: false, strict: 'error', throwOnError: true, maxExpand: 256, maxSize: 12 }
  const output = renderToString(String.raw`S(t)=\int_0^t e(\tau)\,\mathrm{d}\tau`, options)
  assert.match(output, /<math/)
  assert.match(output, /application\/x-tex/)
  const untrusted = String.raw`\href{https://example.com}{x}`
  try {
    assert.doesNotMatch(renderToString(untrusted, options), /href=/)
  } catch (error) {
    assert.equal(error.name, 'ParseError')
  }
})

test('only explicitly marked text attachments are eligible for math rendering', async () => {
  const { isAtlasMathSnippet } = await import('../js/atlas-math.js')
  assert.equal(isAtlasMathSnippet('text', String.raw`Cost: \(J=e^2\)`), true)
  assert.equal(isAtlasMathSnippet('text', 'x[k+1] = Ax[k] + Bu[k]'), false)
  assert.equal(isAtlasMathSnippet('java', String.raw`// \(f(x)\)`), false)
  assert.equal(isAtlasMathSnippet('bash', 'echo $$'), false)
})

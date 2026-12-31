# Master Audit II · A1 — stable section links (v166)

31 December 2026. **Implementation and local Node/release checks complete. Browser acceptance pending.** This is an engineering audit note, not a curriculum lesson. [A0 live inventory](2026-12-31-master-audit-ii-a0.md) found no authored section IDs and no exact-section links in existing lesson bodies. A1 does not change any lesson body, database schema, RLS policy, roadmap, or membership. Editorial use of new links remains gated on a real browser check.

## Authoring contract

Use one stable, language-neutral, namespaced identifier per canonical section, identical in RO and EN. For example (illustrative only; not a claim that the derivative section is already published):

```html
<h2 id="atlas-section-rate-of-change">Rata de variație</h2>
<h2 id="atlas-section-rate-of-change">Rate of change</h2>
```

These are alternative localized headings in separate documents, not two IDs in one document. Use lowercase ASCII letters/digits joined by single hyphens, beginning with a letter after the fixed prefix, maximum 96 characters. Do not generate IDs from translated titles, the heading number, or current document order. Only headings H1–H6 may carry these IDs. Preserve keys across title changes; for a deliberate key migration, add a token list of former keys in `data-atlas-section-aliases` on the same heading. Duplicate canonical keys are removed from every duplicate, alias ambiguity is discarded, and aliases cannot shadow canonical IDs.

Public route: `/node/<id>/<optional-title-slug>#atlas-section-<key>`. Old whole-node links remain valid; numeric ID remains canonical identity. Team route: `/#team-<team-id>-node-<team-node-id>/atlas-section-<key>`. Old whole-node Team hashes remain valid. For same-lesson references, `#atlas-section-<key>` is expanded at render time. For cross-lesson reminders, link to the public source node and semantic key; in an authenticated Team reader, a unique already-readable source-linked copy in that same team is preferred. If none or multiple are present, explicitly label the public fallback “Global”. If a selected Team copy exists but its requested heading does not, the reader reports the missing section and offers a Global link when the public source is known. A public lesson does not render private exact-section links; authors must also never store private team URLs in public content. Whole-node links are not rewritten by this feature.

Do not publish the illustrative keys until the corresponding headings have actually been added and verified. Add canonical ownership and prerequisites progressively in the Master Audit II concept registry. Use short contextual reminders and redefine indispensable local notation rather than duplicating entire derivations.

## Implementation and safeguards

- New `js/atlas-sections.mjs`: validated route/section parsing, namespaced canonical IDs and aliases, scoped lookup, focus and reader-container scrolling, source-linked Team reference mapping.
- Existing rich-content sanitizer preserves only validated heading attributes; arbitrary IDs, event handlers, styles, dangerous URLs and disallowed tags are still rejected. The existing document outline uses real links only for explicitly authored keys; unkeyed headings still support local outline navigation without publishing fragile ordinal fragments.
- Canonicalization preserves the semantic section across title slugs, EN/RO reload and Back/Forward. The section takes precedence over a previously saved pixel offset; ordinary whole-node reader checkpoints keep the old behavior. Section lookup waits for the selected content and math hydration and repeats after Team attachment loading unless the reader starts scrolling. Missing sections produce a localized status rather than silently landing at an unrelated heading.
- Team deep links keep the existing sign-in, membership/editor and readable-node guards. No new DB grants or private metadata are sent to public readers. Check the user and route again after async Team loading; closed private readers remove their old lesson DOM. Route hash is local browser state; public canonical/SEO route still omits fragments. This is not a comprehensive Team RLS or SEO security audit.
- Release marker updated to v166 across app, preload, i18n shell and mobile release metadata. No changes to database or existing instructional content. Rollback base: `30c432cdafe153fc1170b6b9d25a50c880e5f275`.

## Verification

- `node --test scripts/atlas-sections.test.mjs scripts/atlas-language.test.mjs scripts/atlas-resume.test.mjs`: **22 passed, 0 failed** (10 new exact-section tests and 12 existing language/resume tests). Includes real application routing function with mocked authorization/data loading, malformed/legacy routes, blocked guest/unprivileged access, correct authorized scope, stale session, ambiguous or absent Team mapping, aliases and duplicate keys.
- `node scripts/release-check.mjs`: **passed**, v166. New module syntax is checked by the release script. The partial local checkout does not contain all dependencies/assets, and a complete npm suite or mobile bundle was not run.
- Optional repeatable offline Chromium fixture saved in `scripts/atlas-sections-browser.py`. It uses the actual app sanitizer, rich renderer, route and focus functions in a synthetic reader with mocked Team authorization. The current executor's `/usr/bin/chromium` launcher failed because `/usr/lib/chromium/chromium` is missing. **No browser pass was obtained**; rerun with installed Chromium (set `CHROMIUM_BIN`) and Python Playwright, then exercise the live reader on desktop and mobile, including real authorized and denied Team accounts. Do not conflate mocks with backend/RLS checks.
- No production private-account test, full deployment confirmation or new lesson-anchor publication is claimed by this report.

## Next gate

A1 code is ready for browser validation; don't mark full end-to-end acceptance until the fixture and live UI checks pass. A2: rework the existing first Programming node (999032), with the engineering philosophy and cycle; assign bilingual section keys and publish actual reminders only after section-navigation validation. All 183 nodes remain pending Master Audit II semantic review.


## Production smoke test (31 December 2026)

- v166 published by Netlify; deployment `6b359ad407c6d27afa9a39bb`, application commit `da3aa6002f87286a6b8dd5d14fb1104bc21e9975`, state ready.
- Public EN route `/node/999032#atlas-section-missing-test` resolves to the canonical slug preserving its fragment, displays the expected lesson and a missing-section message, and focuses that message.
- The legacy whole-node URL `/node/999032` opens the same lesson without a section status.
- Anonymous Team route `/#team-1-node-11/atlas-section-missing-test` does not display a private reader after initial page loading. This is a guest UI smoke test, not a full RLS test.
- An exploratory `?lang=ro` URL override returned to EN through canonicalization. The ordinary language selector and cross-language section navigation were not verified in the live UI.
- Acceptance remains partial: the offline Chromium fixture, exact heading focus/scroll with a real authored anchor, cross-language navigation, and authenticated cross-team checks remain outstanding. A2 must validate the first real bilingual anchor before promoting exact-section reminders.

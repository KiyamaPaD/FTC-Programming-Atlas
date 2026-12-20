# Team language support and PR/FR routes — 20 December 2026

PR (8 lessons) and fundraising (5 lessons) now have documentation roadmaps in Global and InfotronX. Public titles/descriptions have English translations. Steps contain no assigned exercises.

Private Team Atlases default to bilingual documentation. Copying Global lessons seeds an independently editable English document, translates copied asset captions and remaps embedded assets and links to the team. Source Romanian fields remain separate. Existing private-table RLS and department edit permissions apply. English saves use optimistic concurrency; Romanian source changes invalidate the earlier translation. Missing or stale English falls back to the full Romanian document. InfotronX is explicitly Romanian-only and has no English document rows.

The authenticated English editor is available through the document menu in editor mode. UI context is checked before and after asynchronous loading/saving; team changes remove an open translation dialog. Private translation content uses the existing per-user/team cache and sanitizer. No private source bodies, member identities, tokens or test teams are published here.

Validation: 164 repository tests pass; release checks and mobile web build pass at v161. A rolled-back database transaction verifies bilingual copy, embedded resource ownership, independent English saves, stale-version rejection, source-change invalidation, InfotronX opt-out, outsider RLS and anonymous execution denial. The transaction fixture is in scripts/test-team-english-transaction.sql. The two migrations were applied after rollback dry runs.

Database state: InfotronX is the only existing team; documentation_language=ro, zero English documents. Global roadmap IDs 135/136 contain 8/5 steps; InfotronX roadmap IDs 47/48 contain 8/5 steps. Global lesson bodies and existing team read markers are unchanged.

responsive.html is an isolated public fixture using the production styles with a public English print lesson and synthetic editor content, at selectable 320/390/768 CSS-pixel iframe widths. It loads no application data or account session and performs no writes. It is not a physical-device test or an authenticated end-to-end translation test. Live review results are recorded separately after deployment.

Live review: v161 confirmed; PR/FR English route metadata and all 8/5 lesson steps rendered. The PR print lesson opened through the route and rendered both tables. Reader and synthetic translation editor were checked at 320/390/768 CSS pixels: no horizontal document overflow. No physical phone, keyboard/safe-area behavior or authenticated browser translation save is claimed. GitHub Actions run 50636867437 passed. See live-verification.json.

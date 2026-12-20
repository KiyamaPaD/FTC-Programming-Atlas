# PR, fundraising and department journals

The curriculum contains 15 lessons in Romanian and English: PR roles and coordination, notebook/portfolio, communication, design, photo/video, social media/outreach, fundraising needs, sponsor calls/emails, CRM, contractual concepts, four department journals, and banners/posters/display systems with vectorization and QR production.

`curriculum-ro.json` and `curriculum-en.json` are the current editorial sources. Language folders contain the corresponding HTML. Public downloads live under `downloads/pr-fr/`; the print subdirectory contains separate nominal-size print grids and production briefs. Both languages have resource kits. The sponsor workbook retains cash amounts in RON in both languages and keeps goods/services separate.

The site contains documentation and worked examples rather than assigned learner exercises, grading questions, checklists or editorial pending-work notes. Procedures for actual engineering verification remain explanatory documentation. Symbolic English media IDs are resolved by the English migration; they are not hardcoded generated identifiers.

Season limits cite FIRST Awards TU06 and are identified by edition/date. Romanian pronunciation cites DOOM³ and remains a Romanian-language topic in EN. Sponsorship concepts cite Romanian Law 32/1994; the discussion sheet is not a ready-to-sign contract, and no universal tax percentage is promised. Examples and phone windows are editorial guidance, not legal requirements or guaranteed outcomes.

Historical initial publication and print migrations are frozen records and must not be rerun. `build_curriculum.py` now preserves the current canonical source instead of overwriting it with the original seed. Spreadsheet builders require the primary-runtime artifact-tool dependency, an absolute `ATLAS_PR_FR_OUTPUT`, and the saved-workbook formatter/checks. Public artifact previews do not certify physical equipment, printer templates or QR scans.

Validation evidence: `docs/audits/2026-12-20-docs-only/`.

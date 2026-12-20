# Documentation-only cleanup and English completion

The full current corpus was scanned: 183 public lessons, 176 English body/overview rows and 168 team lessons. The guarded cleanup changed 125 public lessons, 110 English rows and 120 team lessons. It removed 500 headed learner assignment/checklist sections and 114 assignment/editorial-status paragraphs; 127 worked-example or documentary headings were retained under neutral names. Technical procedures, explanations and worked calculations remain. Retained code and formula blocks were not rewritten by the cleanup.

Every changed body was checked for new HTML parser errors and replayed from its exact before text. The database rollback dry run passed, then all 355 post-write hashes matched. Private restoration SQL was saved to Library and is deliberately absent from the public repository. No team source bodies or private backup are published here; the forward migration uses deletion offsets, hashes and neutral heading replacements.

Two pre-existing team math problems were separately corrected: a Romanian Unicode word used with math roman instead of text, and a raw less-than sign parsed as HTML. Final corpus scan: 527 documents, 6124 formulas, zero KaTeX errors, delimiter warnings or control characters. No unresolved local anchor links were found. Repository checks: 161/161 tests; v159 release and mobile bundle checks passed.

The 15 PR/FR lesson bodies now have manually edited English equivalents, including four journals and print production. Tables and external source references were preserved. Romanian pronunciation examples remain explicitly Romanian; sponsorship law remains explicitly about Romania. Local automatic draft output was not published. Source content is in `docs/pr-fr/curriculum-en.json`; symbolic media references resolve to database-generated IDs during migration.

English resources include the 200-row sponsor CRM, four journals, design brief, collaboration discussion sheet, call/email script, original editable page layout, A3 and 850×2000 mm roller-banner grids, preview and print brief. Workbook status/count formulas, missing-step handling and contact-stop behaviour were exercised and the template restored empty. Saved formula, font/style and worksheet-order checks passed. All four sheet previews and English SVG previews were inspected. No physical print or QR scan validation is claimed. QR graphic areas are placeholders.

Publication migrations must not be rerun after application. Existing canonical Romanian source takes precedence over the historical initial curriculum seed to prevent reintroducing removed exercises.

## Live publication evidence

Source/data commit `cca576f22479dd45d722e800ee3a06c5bdb249f2`, CI run 50608854243 succeeded. Database coverage is 183/183 English lesson bodies, zero missing. All 15 new EN bodies matched exact post-read comparison after media-ID substitution (556 and 557). All 21 English public assets returned HTTP 200 and matched source bytes, with semantic HTML comparison for the Netlify-normalized script page. Browser confirmed RO/EN print text, English image load, English CRM and XLSX link, and cleaned REV documentation. The language switch was exercised from the map in both directions.

The finishing UI patch translates the new PR/FR/journal and existing CAD/mechanics category labels in the English interface. Release v160 invalidates the immutable runtime URLs. Its local 161 tests and release/mobile build checks pass.

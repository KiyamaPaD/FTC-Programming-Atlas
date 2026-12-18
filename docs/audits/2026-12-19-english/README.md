# English technical extensions — closure, 19 December 2026

The current technical extensions are translated into English in **15 existing Global lessons**: **CSE-01–35 and FV-DRAW-01**. Existing English lesson content is retained; the pending-translation notices for these extensions are removed. No duplicate curriculum nodes are created.

The latest instruction removes exercise and consolidation prompts. Question-only assessment passages are therefore omitted in both languages, while technical explanations, worked examples, source references and procedural demonstrations remain. **CSE-36 is retired from the lesson reading flow**, rather than introducing a new English exam. Its old worksheet remains a historical repository artifact; no examination or certification is claimed.

## Coverage and provenance

- [coverage.json](coverage.json) maps all 36 translated technical sections to their existing nodes and English source files.
- [changes.json](changes.json) records the affected translation and Romanian rows with before/after hashes. Romanian changes remove the remaining question-only passages and the retired assessment.
- A local Marian/OPUS draft was used, followed by technical terminology corrections and editorial review. The draft model was loaded with CTranslate2 from `gaudi/opus-mt-roa-en-ctranslate2`, revision `3dba032f452453932cdce2997b97134b32adc416`; weights are not added to this repository.
- 216 text units and 37 draft headings received explicit terminology/editorial corrections before publication; further label, hardware-module and handover corrections followed. This is a technical translation, not a claim that every paragraph received an independent bilingual review.
- Checks compare retained HTML structure, every code block, mathematical expression and source URL with Romanian. The only intentional link-language substitutions point to the new English baseline and wireless-report templates.
- Identifier checks cover API names and hardware terms, including ANR, PID, RC, RHC1, attachWebServer and dependencyInsight. Numeric mismatches and flagged negations were reviewed; false-positive flags include “disconnected”, “unanswered”, “nothing”, “none” and “motionless”.

## Limits

Translation does not establish hardware compatibility or validate an interface on an unobserved version. Android Settings and Axon MK2 remain version-dependent; the LED catalog retains its stated coverage limits. No hardware update, recovery operation, servo movement, ESD test or examination was performed.

The English baseline and wireless-report templates are available under `docs/cse/` with `-en.md` suffixes. The Field View English source is `docs/field-view/drawing-backgrounds-en.html`. Code is shared with the Romanian edition and is not translated into divergent implementations.

## Recovery and next department

[rollback.sql](rollback.sql) restores the exact earlier text, with hash guards against overwriting subsequent edits. Publication uses a guarded migration; before applying it, the full transaction is tested with rollback.

The next required stage is **CAD and mechanical content review**, as recorded in [department-sequence.md](../../plans/department-sequence.md). Further programming-topic expansion is deferred. PR/FR follows once that review is closed or finds no gaps.

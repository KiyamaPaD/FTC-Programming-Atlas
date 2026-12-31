# Master Audit II · B2 — Linear algebra

Date: 31 December 2026. Status: published and scoped checks passed. This is an internal audit artifact, not a learner-facing checklist.

## Scope and overlap audit

- Reworked canonical Global node 999685 in both languages; no new nodes, graph changes, schema changes or permission changes.
- Reviewed adjacent topics including 999557 (State Space dimensions, rank tests and observability), 999555 (EKF and local Jacobian), 999684 (gradient, Jacobian and Hessian) and 999687 (ODE, numerical integration and stability). Retained distinct owners; B2 provides foundational mathematics and a short bridge, not another full controller/estimator lesson.
- Existing examples preserved: robot/field 90-degree rotation, signed determinant and proportional columns, sensor ambiguity, two distinct eigenvectors, defective shear, discrete and continuous modal scaling; the prior question prompts are now fully worked explanations rather than problems.
- The lesson starts with real vectors/points, span/basis/independence, geometry, linear maps and column representation, then matrix shape/composition, frame transformations, determinant, elimination/inverse, rank/nullity, eigenvalues, diagonalization and justified dynamical applications. Includes caveats for mixed units, conditioning, body/field frame derivatives, instantaneous versus temporal observation, real versus complex eigenspaces and linear-model limitations.
- Added original theory and worked examples using synthetic data, not measured hardware results. Full general spectral proofs using Jordan form are not included. Retained all three prior original resource URLs; added verified MIT OCW 18.06 references and exact links to existing B1/A2 concepts.
- B1 node 999592: only href to 999685 changed, now targeting `#atlas-section-vectors-and-coordinates` in both languages; remaining body unchanged byte-for-byte. Existing 60 keys unaffected.
- Exact source-linked InfotronX copies updated after guarded check of matching old bodies/current translation/source snapshot; no independent team edits overwritten, no other teams targeted.

## Verification

| Check | Result |
| --- | --- |
| 999685 HTML structure / original resource preservation | Pass: 13 stable heading IDs, 202 math expressions per language, headings/links match; all original links and embeds preserved. |
| RO/EN math sequence | Exact after decimal localization normalization. |
| Word count (HTML text token proxy) | RO 3,107; EN 3,396. Prior body chars 6,023/6,192; new chars 26,128/26,170. |
| Strict production KaTeX | 202/202 in RO and 202/202 in EN with vendored 0.19.1 (blob ac5976d08a3fd2ebde7143e3bf90bc222b77cd0f), trust false, strict error, throwOnError. |
| Numerical checks | Nine assertion groups pass: matrix/vector products, rotation, noncommutativity, determinant changes, kernel and measurement ambiguity, eigenvectors, diagonalization/powers, modal factors. |
| Publication | Two exact target rows planned in a rolled-back transaction. Guarded publication succeeded; independent readback matched eight planned body hashes. Both English-source/current and source-snapshot flags true. |
| Browser | Actual public guest desktop EN and RO B1 → B2 reminder click: canonical URL hash, correct translated heading focus and top=65 px in viewport 936 px, 13 keys; 202/202 rendered in each language, no formula-source fallback or KaTeX error. Reverse B2 → B1 functions/domains click focused intended heading in EN and RO. Restored guest EN. |
| Private backup | Validated ZIP, saved before write; includes old and new Global and exact source-copy bodies, preview, publication SQL and guarded rollback. Older timestamps/revision history not restored by rollback. |

### Published Global hashes

| ID | RO MD5 | EN MD5 |
| --- | --- | --- |
| 999592 | 7fc86984e466cc77760627ac9d596d0f | 1ce04405ad75bb637886424eacec773a |
| 999685 | 95fb0d880ce10b28227f53ac9fe0d38d | ed70ae8ea7efa6dd8c8942d7e80e5bcf |

No private team bodies, identities or backup files are included in this repository report.

## Acceptance and next lot

3/183 existing nodes now have scoped Master Audit II passes; 0/183 fully closed against complete acceptance (mobile, authenticated Team/cross-scope checks and remaining full technical/semantic/auxiliary verification are open). 73 authored section keys total. No hardware experiments or authenticated account tests performed. Existing English-default behavior retained. Next: B3, existing 999684; use the [concept registry](master-audit-ii-concept-registry.md) to link rather than duplicate scalar calculus and matrix foundations. 

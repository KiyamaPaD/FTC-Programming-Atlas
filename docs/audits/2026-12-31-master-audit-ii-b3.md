# Master Audit II · B3 — Multivariable calculus

Date: 31 December 2026. Status: published and scoped checks passed. Internal audit artifact, not a learner-facing checklist.

## Scope and overlap audit

- Reworked canonical Global node 999684 in both languages; no new nodes, graph changes, schema changes or permission changes.
- Reviewed live headings of 999555 (EKF and local Jacobian), 999557 (State Space dimensions, rank tests and observability), 999558 (LQR), 999559 (MPC), 999566 (kinematics/coordinate frames), 999619 (arc length), 999687 (ODEs and numerical integration), and B1/B2 foundations. Kept domain-specific implementation and specialised mathematics with those owners.
- Retained original scalar polynomial and vector-function examples: partials/gradient at (1,2), level-curve normal, exact first-order and quadratic remainder, rectangular Jacobian, numerical forward-difference example, odometry heading sensitivity, saddle and zero-second-derivative comparison. Removed student-facing check prompts and converted them to worked theory. Corrected English decimal localisation and used unambiguous semicolons in decimal-coordinate pairs.
- Introduced domains/open balls, multivariable limits, partial and directional derivatives, gradient/row-vs-column convention, Jacobian, total Fréchet differentiability and little-o with counterexamples, C1/C2 sufficient hypotheses, tangent plane/differentials, chain rule, numerical central difference, Hessian symmetry, quadratic forms, second-order Taylor and local extremum tests. Distinguishes existence of partial/directional derivatives from total differentiability; singular semidefinite Hessian test not decisive in general; constrained boundary and physical limitations explicit.
- All examples synthetic, not robot measurements. Included OpenStax Calculus Volume 3 chapter 4 references; all three old resource URLs preserved. B1 and B2 incoming reminders upgraded to exact multivariable-functions section; predecessor Global contents otherwise byte-for-byte unchanged. No new student problem sets.
- All three exact source-linked InfotronX copies updated after guarded check of matching old bodies/current translation/source snapshot; no independent team edits overwritten, no other teams targeted.

## Verification

| Check | Result |
| --- | --- |
| HTML / old resources | Pass: 18 stable heading IDs, 183 math expressions in each language, headings/links match and all original links and embeds preserved. |
| RO/EN math sequence | Exact after decimal-localisation normalisation. |
| Word count (HTML text token proxy) | RO 3,597; EN 3,910. Prior body chars 5,932/6,229; new chars 30,293/30,733. |
| Strict production KaTeX | 183/183 in RO and 183/183 in EN with vendored 0.19.1 (blob ac5976d08a3fd2ebde7143e3bf90bc222b77cd0f), trust false, strict error, throwOnError. |
| Numerical checks | Ten assertion groups: scalar value, partials, linear and quadratic changes, exact vector increment, forward/central differences, level orthogonality and chain rule, odometry, matrix multiplication, completed-square identity and directional counterexample. |
| Publication | Three exact targets planned in a rolled-back transaction. Guarded publication succeeded; independent readback matched twelve planned body hashes, three English-current, source-hash and snapshot flags true. |
| Browser | Actual public guest desktop EN and RO B2 → B3 and B1 → B3 reminder clicks: canonical section URL, correct translated heading focus and top=65 px in viewport 936 px, 18 keys; 183/183 rendered in each language, no formula-source fallback or KaTeX error. Reverse B3 → B1 functions/domains and B3 → B2 vectors/coordinates clicks focused intended headings in both languages. Restored guest EN; direct total-differentiability anchor focused. |
| Private backup | Validated ZIP saved before write; old/new Global and exact source-copy bodies, preview, publication SQL and guarded rollback included. Older timestamps/revision history not restored by rollback. |

### Published Global hashes

| ID | RO MD5 | EN MD5 |
| --- | --- | --- |
| 999592 | f8b4335bf8c0cdbdae167f84f666d37e | 21b8d43cc15f92eaba8d352c310582f5 |
| 999684 | a7a280dc4cd3b35d254bd62591d6471e | 3d0c211b19f82e7ed420b2a53731523f |
| 999685 | 54a130f19fe989587b7bc7ad61c05d57 | 0a0123b7486dad24d667a34691c9cf05 |

No private team bodies, identities or backup files are included in this repository report.

## Acceptance and next lot

4/183 existing nodes now have scoped Master Audit II passes; 0/183 fully closed against complete acceptance (mobile, authenticated Team/cross-scope checks and remaining full technical/semantic/auxiliary verification are open). 91 authored section keys total. No hardware experiments or authenticated account tests performed. Existing English-default behavior retained. Next B4: existing 999687 ODEs and numerical integration; use exact scalar derivative/integral, modal stability and total derivative prerequisites from the [concept registry](master-audit-ii-concept-registry.md). Continue with physical and curve foundations afterward.

# Master Audit II · B6 — Curves, arc length and line integrals

Date: 31 December 2026. Status: published and scoped checks passed. Internal audit artifact, not a learner-facing checklist.

## Scope and overlap audit

- Reworked canonical Global node 999619 in RO/EN without changing its ID, category, difficulty, graph, schema or permissions. Audited existing scalar/multivariable calculus, linear algebra, ODE foundations, path/trajectory, Bézier, tangent, curvature, continuity, Hermite, library and complex-contour material (999497, 999519, 999541, 999542, 999566, 999592, 999620–999623, 999625, 999628, 999630, 999684, 999686, 999687). Specialised proofs remain with their existing owners.
- Progressively introduced parametric curves, domain, derivative, parametric speed and rectifiable length. Derived the integral from chord partitions using the triangle inequality and uniform continuity of the derivative; stated piecewise differentiability and reparametrisation conditions. Distinguished parameter, geometric image, traversal multiplicity, orientation, physical time, displacement and distance.
- Established accumulated length, ds, scalar line integrals and direction-sensitive vector line integrals, with synthetic mass/work and circle examples. Conservative fields link to the multivariable owner; the separate complex dz treatment remains in 999686. Explained the inverse accumulated length function and zero-speed subtleties.
- Preserved and expanded the quadratic Bézier example, analytic length 10 + 4.5 ln(3) ≈ 14.943755299 in, chord approximation and trapezoidal/Simpson quadrature. Proved polynomial Bézier chord/control-polygon bounds using Bernstein weights and De Casteljau subdivision; distinguished rigorous exact-arithmetic bounds from heuristic estimates, rounding and depth limits.
- Explained cumulative lookup tables and inverse interpolation, with a worked 0.12-in position error and sensitivity bound requiring a positive lower bound on parametric speed. Verified the distinct algorithmic approaches in source tags Pedro core 3.0.2 (BezierCurve) and Road Runner core 1.0.1 (Curves.kt and Math.kt); no generalised claims about other versions. Added OpenStax Calculus vol. 3 §§3.3/6.2 and vol. 2 §3.6 references. Preserved original examples and links; no new exercises.
- Upgraded five incoming Global whole-node links (999541 → library-models, 999542 → physical-time, 999592 → length-integral, 999630 → arc-function, 999686 → scalar-line-integral). Only the existing href changed in each language of these five precursor lessons. Exact outgoing reminders use verified B1–B4 keys; unreviewed specialised destinations remain whole-node links.
- Updated only six exact InfotronX source-linked copies, conditional on old RO/EN hashes and source/current state. No independent Team edits or other teams targeted.

## Verification

| Check | Result |
| --- | --- |
| HTML / old resources | Pass: 21 stable headings, 85 mathematical expressions per language, heading/link order and original resources preserved; predecessor href-only checks passed. |
| RO/EN math sequence | Exact after decimal-localisation, odd/even text labels and whitespace normalisation. |
| Word count (HTML text token proxy) | RO 4,550; EN 4,706. Old body chars 8,151/8,259; new chars 38,014/37,342. |
| Strict production KaTeX | 85/85 in RO and 85/85 in EN, v0.19.1, strict error, trust false, throwOnError. |
| Numerical checks | Passed analytical Bézier length, chord/quadrature estimates, subdivision bounds, inverse lookup, circle, scalar/vector line integrals and other worked-example assertions. |
| Publication | Rolled-back preview matched six exact targets. Guarded publication succeeded; independent readback matched all 24 Global/Team body hashes; all six English-current/source-snapshot/source-hash flags true. |
| Browser | Public guest desktop keyboard Enter activated the exact 999592 → arc-length-integral EN and 999686 → scalar-line-integral RO reminders, with correct focused heading and canonical URL. Both languages displayed 21 headings and 85 KaTeX expressions, zero KaTeX error elements. Initial EN wait timed out despite the link being visible; subsequent keyboard activation and render passed. Guest EN restored and direct arc-length-integral URL passed. Other three incoming links verified structurally and by database readback, not activated in browser in this lot; full pointer, mobile, authenticated Team remain open. |
| Private backup | Integrity-checked archive saved before production write; original bodies, new bodies, compose/validation tools, preview, publication SQL and guarded rollback included. Rollback restores body/source metadata subject to matching current hashes; historical timestamps/revisions are not restored. |

### Published Global hashes

| ID | RO MD5 | EN MD5 |
| --- | --- | --- |
| 999541 | 2b0a00c20767bf18c50839d63a8403d9 | 1ee4254b0c150d0068dcec667f1d8e73 |
| 999542 | fb92c76fc1b74493aa9d247db412f12c | d5766b9549216ea6c6ad576fe29a8fc6 |
| 999592 | b6df0a1d8d65c8a5410b7ac269809191 | 8c35771b2bae81f7b9de3bd600fdbdb9 |
| 999619 | 37edfd5ff605e42ee492c72f44eb7c68 | 2672c588e6e281d7be94d27b8d8882a7 |
| 999630 | 3b1f4050a8529e6fa1b5099877bf8af5 | 8694ef1b5af517a7f47bea8eca8fa755 |
| 999686 | 1a42b3776f14fbc31aa4e6119f55c22f | 5dce7f38ee84d2d1b61f3bbc31c878fb |

No private team bodies, identities or backup files are included in this repository report.

## Acceptance and next lot

7/183 existing nodes now have scoped Master Audit II editorial passes; 0/183 fully closed against complete acceptance (mobile, authenticated Team/cross-scope checks and remaining comprehensive technical/semantic/auxiliary verification are open). 153 authored section keys total. No hardware experiments or authenticated account tests performed. Existing English-default behavior retained. Next B7: existing 999686 complex contour integration as a clearly optional mathematical extension; distinguish complex dz, scalar ds and vector dr by exact reminders to B6. Subsequently review stability and uncertainty foundations in accordance with A0. Follow the [concept registry](master-audit-ii-concept-registry.md).

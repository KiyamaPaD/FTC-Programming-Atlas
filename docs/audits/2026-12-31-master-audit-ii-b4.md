# Master Audit II · B4 — Differential equations and numerical integration

Date: 31 December 2026. Status: published and scoped checks passed. Internal audit artifact, not a learner-facing checklist.

## Scope and overlap audit

- Reworked canonical Global node 999687 in RO/EN without changing its ID, category, difficulty, graph, schema or permissions. Reviewed B1 scalar calculus, B2 linear algebra, B3 multivariable calculus and overlapping existing nodes 999508 (flywheel recovery), 999521 (flywheel physics), 999557 (State Space), 999560 (system identification), 999619 (arc length), 999627 (PI pole placement), 999682 (DC motor and transfer function), 999683 (inductance and back EMF), 999688 (Lyapunov), and 999695 (low-pass filter). Their specialised applications are not rederived.
- Established ordinary differential equation vs PDE, first/second derivatives and units, initial conditions, autonomous/linear/homogeneous distinctions, sufficient local existence and uniqueness (continuous right-hand side and local Lipschitz uniformly in time), and a continuous nonunique counterexample. Explained exponential decay by separation and integrating factor, dimensionless logarithm, time constant, half-life, equilibrium, step response and time-varying input.
- Established state-vector formulation, higher-order reduction, Jacobian linearisation and locality of stability, scalar exact discretisation for zero-order hold with zero-coefficient limit, and homogeneous matrix exponential distinguished from elementwise exponentiation. Derived explicit Euler from the integral, introduced Heun and classical RK4 with stage meanings, compared numerical results, local/global defects and orders, convergence, discontinuities, stiffness and numerical stability separated from physical stability.
- Derived second-order characteristic equation, distinct real, repeated and complex roots with initial conditions; repeated-root factor derives by substitution, damped envelope differs from periodic sinusoidal component. Distinguished damping ratio and natural angular frequency, modal stability and input–output poles/cancellations.
- Retained original synthetic exponential, first-order equilibrium, integrating-factor, numerical-method comparison, excessive Euler step, repeated-root and damping examples, with theory/worked illustrations instead of student exercises. All old links preserved; added references to OpenStax Calculus Volumes 2/3 and MIT OCW numerical analysis Chapter 5. All examples explicitly synthetic, not hardware measurements or tuning recommendations.
- Upgraded the existing B1 (999592) whole-node reminder to the initial-value-problem heading and B2 (999685) reminder to the exact-discretization heading; only the href changed in each predecessor Global body. B4 has exact links to B1 derivative, integral, fundamental theorem, numerical integration; B2 vectors, modal stability, eigenvalues and diagonalisation; B3 partial and total differentiability; A2 engineering cycle.
- Updated only three verified exact InfotronX source-linked copies, conditional on old RO/EN hashes and source/current state. No independent Team edits or other teams targeted.

## Verification

| Check | Result |
| --- | --- |
| HTML / old resources | Pass: 21 stable heading IDs, 201 math expressions per language, heading/link order and old link/media preservation; predecessor only-href checks passed. |
| RO/EN math sequence | Exact after decimal-localisation and whitespace normalisation. |
| Word count (HTML text token proxy) | RO 4,128; EN 4,343. Prior body chars 7,760/7,912; new chars 33,715/33,980. |
| Strict production KaTeX | 201/201 in RO and 201/201 in EN, v0.19.1 from blob ac5976d08a3fd2ebde7143e3bf90bc222b77cd0f, strict error, trust false, throwOnError. |
| Numerical checks | Passed decay/half-life, equilibrium and initial slope, exact-discretisation multiplier, four RK4 stages, method comparison errors, fixed-time convergence table, unstable Euler factor, characteristic roots, initial conditions and piecewise nonunique example assertions. |
| Publication | Rolled-back preview matched three exact targets. Guarded publication succeeded; independent readback matched all twelve planned Global/Team body hashes; three English-current, snapshot-match and source-hash-match flags true. |
| Browser | Public guest desktop EN B2 → B4 and B1 → B4 actual click navigation focused correct headings, and B4 → B1 passed. RO initial B2 → B4 pointer clicks did not navigate, although the href and direct destination were correct; subsequent real keyboard Enter activation successfully navigated B4 → B1 → B4 → B2 → B4, with correct canonical section URLs, translated headings/focus and target top approximately 65 px. Both languages displayed 201/201 formulas, zero raw fallback or KaTeX errors. Guest EN restored and numerical-stability anchor opened. RO pointer-click consistency remains a frontend follow-up rather than a claimed pass. |
| Private backup | Integrity-checked ZIP saved before production write; old/new bodies, preview, publication SQL and guarded rollback included. Rollback restores body/source metadata subject to matching current hashes; historical timestamps/revisions are not restored. |

### Published Global hashes

| ID | RO MD5 | EN MD5 |
| --- | --- | --- |
| 999592 | dc7d0d79b271f89ce1ded0bd611d59f8 | d68f4bd2e887b969e664d1ebaf4b37c7 |
| 999685 | 9a49c96313f8f9bd5b62f3481a44937e | f6b503a57320fca0e96553889ec86432 |
| 999687 | 34c6a6a9f4cb4d8b066e9ceb4942cc2b | dcc4bbce0564eec37edb681c108900cf |

No private team bodies, identities or backup files are included in this repository report.

## Acceptance and next lot

5/183 existing nodes now have scoped Master Audit II passes; 0/183 fully closed against complete acceptance (mobile, authenticated Team/cross-scope checks and remaining comprehensive technical/semantic/auxiliary verification are open). 112 authored section keys total. No hardware experiments or authenticated account tests performed. Existing English-default behavior retained. Next B5: physical quantities and electricity in existing 999681; review overlaps with motor, inductance, power, wiring and mechanical nodes first. Then canonical curve/arc-length foundations, following A0 and the [concept registry](master-audit-ii-concept-registry.md).

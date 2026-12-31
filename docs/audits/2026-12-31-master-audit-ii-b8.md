# Master Audit II · B8 — Lyapunov stability foundations

Date: 31 December 2026. Status: published and scoped checks passed. Internal audit report, not a learner-facing checklist.

## Scope and overlap audit

- Reworked canonical Global node 999688 in RO/EN without changing its ID, category, difficulty, graph, schema or permissions. Audited ODE 999687, LQR 999558, MPC 999559, PID/robust PID/feedforward, shooter recovery, system identification and controller comparison, plus B1–B4 linear algebra, multivariable and scalar foundations. Retained existing reference and simulator destinations. Theory only, with fully worked illustrations, no new problem sets.
- The autonomous state-space model, equilibrium, norm/units, epsilon–delta definition, local versus global stability, attraction, asymptotic and exponential stability are introduced progressively; no conflation with numerical integration stability. Positive definite functions, compact sublevels and first-exit proof, strict decrease and convergence using compactness, and quantitative exponential estimates are distinguished. LaSalle is stated with compact positive invariance and largest invariant subset requirements, not merely a vanishing derivative.
- Worked scalar nonlinear decay, undamped/damped oscillator energy (including LaSalle), and an omitted-state counterexample. Explained positive definite quadratic forms, eigenvalue bounds, matrix Lyapunov equation, integral construction for Hurwitz matrices, and a nonnormal two-state example where Euclidean norm initially grows despite asymptotic stability. The local nonlinear argument bounds the Jacobian remainder explicitly; continuous and discrete Lyapunov equations are not interchangeable.
- Connected energy-based PD feedback to physical units and gravity compensation, while noting that PID integral state and actuator dynamics change the certificate. Derived a saturation-safe illustrative sublevel and disturbance bound (ultimate boundedness, not automatic exact convergence). Explained continuous/discrete LQR Riccati identities under the established solution assumptions and nominal MPC terminal shifted-sequence proof with feasibility and terminal inequality conditions. Existing numerical examples solved, not presented as exercises or experimental results.
- Retained links to original simulator, terminal-condition lab and academic material; added MIT Underactuated Robotics, MIT 16.30 and Stanford EE363/MPC references. Clear assumptions, limits, and distinctions between model, implementation and hardware test.
- Three existing incoming reminders changed href only: 999558 → LQR certificate, 999559 → MPC shifted proof, 999687 → nonlinear linearization. Four exact matching InfotronX source-linked nodes synchronized conditionally on prior bodies/snapshots. No independent Team edits or other teams targeted.

## Verification

| Check | Result |
| --- | --- |
| HTML / old resources | Pass: 24 stable headings, 60 math expressions per language, heading/link order equivalent; prior resource destinations retained, exact anchor upgrades verified; three predecessor href-only checks passed. |
| RO/EN math sequence | Exact after whitespace/decimal-localisation normalization. |
| Word count (HTML text token proxy) | RO 5,747; EN 5,963. Old body chars 8,469/8,583; new 45,643/44,795. |
| Strict production KaTeX | 60/60 in RO and 60/60 in EN, v0.19.1, strict error, trust false, throwOnError. |
| Mathematical examples | Passed analytical matrix and numerical worked-example assertions; no physical experiments. |
| Publication | Rolled-back preview matched four exact targets. Guarded publication succeeded; independent readback matched all sixteen Global/Team body hashes; all four English-current, snapshot-match and source-hash-match checks true. |
| Browser | Public guest desktop EN and RO: actual keyboard Enter activation from 999558, 999559 and 999687 navigated to the correct focused canonical heading and URL (six successes); both languages displayed 24/24 headings, 60/60 KaTeX expressions, zero errors. Guest EN restored and direct sublevel-invariance anchor passed. Pointer, authenticated Team and mobile tests remain open. |
| Private backup | Integrity-checked archive saved before the live write; original bodies, new bodies, compose/validation tools, preview, publication SQL and guarded rollback included. Rollback restores body/source metadata subject to matching current hashes; historical timestamps/revisions are not restored. |

### Published Global hashes

| ID | RO MD5 | EN MD5 |
| --- | --- | --- |
| 999558 | 32cb0eccededccbabf83f1673234b002 | ac2aa2f19b200d3470ca4adb2018d74d |
| 999559 | f414be8eb4f5302d70d0a9135d187303 | 7749c123ca98eb6cfacc5c691e7350d9 |
| 999687 | 74c14d0ffd94840db510c3b0b88a1afd | f3ec9ce85c9a33156526efe9521f2ccb |
| 999688 | 77ec34dd4a412f3939907e67a26ddf06 | 82275f0eaf89fd902d24d52981ae51c5 |

No private team bodies, identities or backup files are included in this repository report.

## Acceptance and next lot

9/183 existing nodes now have scoped Master Audit II editorial passes; 0/183 fully closed against complete acceptance (mobile, authenticated Team/cross-scope checks and remaining comprehensive technical/semantic/auxiliary verification are open). 199 authored section keys total. No hardware or authenticated account tests performed. Existing English-default behavior retained. Next B9: existing 999552 probability, noise, variance and covariance foundations; audit overlapping measurement and estimation material in accordance with A0. Follow the [concept registry](master-audit-ii-concept-registry.md).

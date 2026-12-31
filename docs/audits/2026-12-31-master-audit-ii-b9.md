# Master Audit II · B9 — Probability, uncertainty and covariance foundations

Date: 31 December 2026. Status: published and scoped checks passed. Internal audit report, not a learner-facing checklist.

## Scope and overlap audit

- Reworked canonical Global node 999552 in RO/EN without changing its ID, category, difficulty, graph, schema or permissions. Audited the A0 concept ownership assignment and existing state estimation, scalar and matrix Kalman, complementary filter, vision fusion, odometry, AprilTag, EMA, first-order filtering, experimentation, system identification, controller comparison and measurement/tolerance lessons. Retained existing resource destinations. Theory with worked examples, no problem sets.
- Introduced state/input/observation, sign conventions, sample space and events, probability axioms and sigma-algebra concept, conditional probability and Bayes through a synthetic detection example. Distinguished PMF, density, CDF and point probabilities, expectation and variance via sums and integrals, Bernoulli and uniform quantisation assumptions.
- Distinguished theoretical and descriptive/sample moments, standard deviation and variance units, bias, repeatability and MSE/RMSE; preserved both original distance reading sets. Derived Bessel correction under i.i.d. finite-variance assumptions, distinguished S² from S, discussed Gaussian coverage, Chebyshev bound and distributional limitations.
- Established joint/marginal distributions, independence versus uncorrelatedness, covariance/correlation and Cauchy–Schwarz; gave dependent zero-covariance counterexample. Retained four paired camera errors, added table of centred pairs and products, demonstrated effect of pairing and projection. Established symmetric PSD matrix condition, dimensions and units, rank limit for sample covariance, exact AΣAᵀ and cross-covariance terms for added random errors.
- Derived ellipse axes and Mahalanobis weighting using eigenvalues; distinguished Gaussian chi-square mass (2D 95% threshold 5.991), observation spread from confidence regions and non-Gaussian limits. Used Jacobian for first-order nonlinear propagation, not exact covariance; range/heading example and Monte Carlo limitations.
- Derived variance of correlated sample mean, repeated-camera-frame limit, stationary lag autocovariance and Chebyshev weak law; stated CLT assumptions. Preserved original two-reading velocity example, derived differencing covariance and negative adjacent-difference correlation. Distinguished bias from noise, time uncertainties and model limitations.
- Defined P, Qd, R units and roles, predicted covariance under zero cross-covariance, innovation covariance and Mahalanobis gating conditions; conditional mean minimum-MSE identity. Retained matrix Kalman and WPILib resource links and deferred actual filtering algorithms to their established lessons. Academic references MIT 6.041, NIST propagation and autocorrelation linked. Experimental interpretation separates regime changes, reference uncertainty, selection bias, missing measurements and within/between-run variability; all examples synthetic.
- Existing incoming comparison href (999561) upgraded to state-measurement; concise reminder paragraphs added to 999554 (P/Q/R) and 999696 (linear covariance propagation) immediately after existing relevant headings. No other changes to those predecessor texts, formulas, headings or embeds. Exact four matching InfotronX source-linked nodes synchronized conditionally on prior bodies/snapshots. No independent Team edits or other teams targeted.

## Verification

| Check | Result |
| --- | --- |
| HTML / old resources | Pass: 23 stable headings, 59 math expressions per language, heading/link order equivalent; original resource destinations retained; live RO and EN prerequisite heading keys verified; exact predecessor body changes verified. |
| RO/EN math sequence | Exact after whitespace/decimal-localisation normalization. |
| Word count (HTML text token proxy) | RO 5,843; EN 5,946. Old body chars 7,680/7,909; new 46,567/45,416. |
| Strict production KaTeX | 59/59 in RO and 59/59 in EN, v0.19.1, strict error, trust false, throwOnError. |
| Mathematical examples | Passed Bayes, bias/MSE, sample variance, zero-covariance counterexample, paired covariance, rotated covariance, eigenpairs/Mahalanobis, Gaussian ellipse threshold, Jacobian propagation, correlated averaging, velocity differencing, P prediction and normalised innovation numeric assertions. No physical experiments. |
| Publication | Rolled-back preview matched four exact targets. Guarded publication succeeded; independent readback matched all sixteen Global/Team body hashes; all four English-current, snapshot-match and source-hash-match checks true. |
| Browser | Public guest desktop EN and RO: actual keyboard Enter activation from 999554, 999696 and 999561 navigated to the correct focused canonical heading and URL (six successes); both languages displayed 23/23 headings, 59/59 KaTeX expressions, zero errors. Guest EN restored and direct covariance-sample anchor and table verified. Pointer, authenticated Team and mobile tests remain open. |
| Private backup | Integrity-checked archive saved before the live write; original bodies, new bodies, compose/validation tools, prerequisite key manifest, preview, publication SQL and guarded rollback included. Rollback restores body/source metadata subject to matching current hashes; historical timestamps/revisions are not restored. |

### Published Global hashes

| ID | RO MD5 | EN MD5 |
| --- | --- | --- |
| 999552 | 01a2c3ef0b77feb8dadeee3d53e0f002 | b939de86bb4df35521c292571d7b3357 |
| 999554 | 31b5071adaa9270b5d310ebdcaf027df | 17c7278420dae23c5b5c346fef539a66 |
| 999561 | 4f607b5ce08bbfad00a9f6da72b57b1e | 22c687879b2d8676515cc263428ae0d1 |
| 999696 | 5295024b31c7a75bb13277947378eda2 | 26049045303e3afc7e5c5524b81bef86 |

No private team bodies, identities or backup files are included in this repository report.

## Acceptance and next lot

10/183 existing nodes now have scoped Master Audit II editorial passes; 0/183 fully closed against complete acceptance (mobile, authenticated Team/cross-scope checks and remaining comprehensive technical/semantic/auxiliary verification are open). 222 authored section keys total. No hardware or authenticated account tests performed. Existing English-default behavior retained. Next B10: existing 999560 system identification, least squares and optimisation foundations under A0; audit Pedro/Road Runner regression, LQR/MPC and statistical foundations first. Follow the [concept registry](master-audit-ii-concept-registry.md).

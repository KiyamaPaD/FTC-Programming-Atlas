# FTC Programming Atlas — Master Audit II · Lot A0: live inventory and audit design

31 December 2026. **Status: A0 inventory and triage complete; semantic reviews and implementation not started.**

This is an internal audit artifact, not a lesson or a personal checklist. It activates the previously recorded [Future Ideas](../study-expansion-audit.md#future-ideas) after the [93-lot EN/RO body editorial revision](2026-12-27-editorial-parity-lots40-51.md). It does not publish new educational content, alter the database, modify authorization, or deploy frontend changes. The requirements remain authoritative in the original Future Ideas sections, including the Android Studio masterprompt and two addenda.

## 1. Live baseline

Read-only Supabase queries for project `ftc-main` and inspection of current default-branch source. The [183-row baseline CSV](2026-12-31-master-audit-ii-nodes.csv) records every Global ID, category, difficulty, department, RO/EN content lengths and MD5 hashes, structural counts, preliminary keyword signals and proposed primary review group. All rows begin in `INVENTORIED_SEMANTIC_REVIEW_PENDING` state. No private team lesson bodies or member information are exported.

| Object | Observed |
| --- | ---: |
| Global nodes | 183 |
| Matching InfotronX source-linked nodes | 183 |
| Global graph edges | 194 |
| Global code snippets | 443 |
| Public document-reference rows | 600 |
| Global media rows | 154 |
| Global node-file rows | 0 |
| Global resource rows | 0 |
| Global roadmaps | 33 |
| Global roadmap steps | 472 |
| Global announcement rows | 15 |
| Formula catalog entries (current JS source) | 55 |
| Lab catalog entries (103 local declarations + 6 geometry + 1 autonomy) | 110 |
| Global RO / EN lesson-body characters including markup | 2,313,300 / 2,335,205 |

Formula and lab counts are static declaration counts, not fresh functional tests; zero table rows do not imply absence of downloads or sources in HTML. The 15 nodes 999764–999777 and 999779 have no structured public reference rows; inspect their existing embedded links and add only verified metadata when needed. There are 46 Beginner, 23 Intermediate, 67 Advanced and 47 Expert nodes. Department memberships overlap: Programming 143, CAD & Mechanical 20, Universal 8, Public Relations 12, Fundraising 6; six nodes belong to more than one department.

All 194 edge endpoints exist; no node is isolated. The four graph roots with no inbound edge are 999030 FIRST, 999592 Mathematics for FTC Control, 999707 Workshop and 999764 PR. Root status is not itself a defect. The introduction 999032 is reached from FIRST and connects to Android Studio 999469 and Java 999470. Live roadmaps 120, 97 and 98 start at 999032; the corresponding InfotronX source-linked node is 11. Preserve node IDs, relationships, layouts and progress.

### Structural parity signals (not semantic verification)

- 3,093 H1–H6 tag occurrences per language; all 183 nodes have equal counts.
- 2,204 literal opening markers `\\(` or `\\[` and 18 literal `$$` occurrences per language; 112 nodes contain at least one of these markers. Counts match per node. These are textual marker occurrences, **not** counts of valid equations or a KaTeX pass; inline Unicode notation and other math representations still require human review.
- 465 textual `/node/<numeric-id>` occurrences per language. The RO occurrences are distributed across 176 nodes, with zero nonexistent Global target IDs; this checks ID membership, not HTTP, exact link destination equality or page rendering.
- Zero stored heading `id` attributes and zero `/node/<numeric-id>#...` occurrences in either language. This is a material gap in the contextual reminder requirement.

## 2. Canonical-section map: evidence and remaining work

Keyword searches covered the text of both languages across all 183 nodes. Targeted review extracted RO and EN heading labels for 45 relevant nodes and read the Programming introduction. The following are **candidate canonical owners and existing section labels**, not a claim that the full mathematical exposition is complete or that anchors already exist. Section labels are current headings (shortened where indicated); IDs, concepts and actual derivations must be reviewed before publication.

| Concept / desired progression | Existing owner and evidence | Audit decision |
| --- | --- | --- |
| Engineering philosophy | 999032 Introduction; current first sections explain Blocks / OnBot / Java / SDK; 999494 experimentation and 999515 research methodology exist | Extend the existing introduction with the supplied bilingual principle, model limitations, engineering cycle, and one fully explained hypothetical shooter case; preserve technical content and defer advanced definitions to canonical owners. No new introduction node. |
| Functions, units, limit, derivative, integral | 999592 — “The derivative is the rate at which something changes”, “How to read the integral and where the formula comes from” | Strengthen elementary object/notation definitions, signed area vs accumulation, hypotheses, basic continuity and units. Review existing exemplars; unify link targets for applications. |
| Vectors, matrices, rank, determinants, eigenvalues | 999685 — “The determinant measures signed area”, “Eigen-directions”, “Rank, kernel, and what information you have lost” | Review linear algebra sequence, explicit dimensionality and diagonalization conditions; link 999557, 999555 and drivetrain transformations to this owner. |
| Multivariable calculus | 999684 — “One output means a gradient”, “Multiple outputs mean a Jacobian”, “How does the slope itself change?” | Extend prerequisites and precise gradient/Jacobian/Hessian conventions; validate derivatives and units in 999555 EKF. |
| Curves, arc length and curvature | 999625 path/heading/trajectory; 999620 Bézier; 999630 tangent; 999619 “An integral that measures the path” and “Integrate the velocity norm using trapezoids and Simpson's rule”; 999621 continuity, 999622/999628 Hermite, 999623 curvature | Preserve separate semantic concepts; derive parametrization and ds before scalar arc-length integration; compare numerical quadrature assumptions and error; cross-link tangents rather than duplicate. |
| Complex contour integration | 999686 — “Read the point and displacement before the integral”, “Same radius, different integral when you change what you measure” | Clearly distinguish complex dz, scalar ds and vector dr; justify FTC relevance as optional mathematical extension, not required for path length. |
| Differential equations and numerical steps | 999687 — “Three ways to go from the current slope to the next value”; 999682 motor model/transfer function; 999619 numerical arc length | Review existence/initial conditions, continuous/discrete distinction, step size and approximation error; inspect what integrators are actually taught before proposing new content. |
| Physics and measurement | 999681 electricity, 999680 motor commutation, 999683 inductance/back EMF, 999521 flywheel physics, 999708 tolerances, 999713 transmission | Establish physical quantities, units, assumptions, sign conventions, energy/torque/power and mechanical vs electrical limitations as canonical foundations. |
| Probability, variance, covariance | 999552 — “Noise, bias, standard deviation and variance”, “Covariance: errors can move together”; 999554/999696 Kalman; 999555 EKF | Review uncertainty foundations, noise versus bias, conditional assumptions and covariance dimensions; avoid repeated derivations in fusion lessons. |
| Identification and optimization | 999560 — “Dynamic data and the derivative”; 999626 Pedro regression; 999629 Road Runner regression; 999558 LQR and 999559 MPC | Candidate general least squares owner 999560; verify objectives, residuals, fit quality and constraints; library-specific algorithms belong in their own nodes. |
| Feedback, feedforward and stability | 999482 PID, 999486 feedforward, 999487 robust PID, 999688 — “Stability and attraction”, “The choice of function determines what you can prove”; 999695 first-order filter | Correct continuous/discrete units, sign, actuator limits, observability and stability conditions; mathematical proof belongs with the foundations. |
| Digital images, RGB/HSV | 999594 — “RGB normalization”; 999504 — “ROI, color and filters”, “An OpenCV processor explained” | Distinguish single sensor channels from an image as a sampled function/tensor. Extend 999504 (or a tightly scoped foundational node only if review shows need) with indexing, kernels, discrete derivatives and borders. |
| Frequency-domain vision / Fourier / CNN | 999504 candidate classical image-processing owner; 999695 first-order filter is a related but distinct control topic | The literal keyword scan found zero explicit Fourier/FFT and CNN/feature-map hits. Treat as investigation candidates, not a proof of absolute absence. Introduce frequency analysis and CNNs only where justified; keep classical tags distinct. |
| Camera geometry, projective transforms, lens calibration, PnP | 999503 — “From four corners to position”, “Camera pose / extrinsics”, “Composing transformations”; 999501 Limelight setup; 999527 SDK navigation quaternion types; 999566 kinematics | Review pinhole projection, intrinsics/extrinsics, distortion and calibration, homographies and PnP before adding new nodes. Existing scan did not find explicit homography/homogeneous-coordinate/projective-geometry terms. Provide assumptions, frames and reprojection error. |
| AprilTag encoding, rotation and fusion | 999567 cluster detection; 999503 geometry; 999502 result validity; 999505/999556 fusion; 999527 quaternion types | Check Hamming coding in 999567 (keyword hit not proof of full coverage), camera geometry and observation confidence. Teach classical detection without asserting CNN/Fourier dependence. Introduce SO(3), SE(2), SE(3) as justified extensions. |
| Research methodology | 999494 — “Hypothesis”, “Control variables”, “A/B/A”, “CSV and timestamps”; 999515 — “Source hierarchy”, “Claim types”, “Portability” | Keep 999494 canonical for experimental method, 999515 for evidence and research claims. Expand reproducibility, measurement uncertainty, ablations, metrics, and distinctions between engineering improvement and original discovery. |
| Realistic FTC cases | 999508 recovery, 999490 voltage sag, 999520 compression, 999489 odometry drift, 999505 camera/odometry fusion, 999734 mechanical shooter arrangements | Cross-link theory and research cycle, distinguish simulated from real data. No invented measurements or student problem sets. |
| Advanced functional analysis / metric spaces / fixed points | No confirmed canonical owner | Only add when an actual mathematical connection and hypotheses justify it. Keyword hits in 999479, 999708, 999715, 999732 are not evidence of mathematical fixed-point theory. |
| Android Studio module | 999469 — Welcome Screen, project tree, Gradle Sync, Build vs Run vs Deploy; 999032 setup; 999476/999530 logs; 999531/999532 build/dependencies; 999513 Git | Existing content is substantial; extend canonical 999469 and direct users to original sections in companion nodes. Compare actual content against the Android Studio masterprompt and addenda in the dedicated audit; no second generic IDE course. |
| External libraries | 999535 library map; 999484 Dashboard; 999497, 999541–543 Pedro; 999544–546 Road Runner; 999537 Ivy, 999538 NextFTC, 999539 FTCLib; 999533/534 Sloth and panels; 999504 OpenCV; 999569 simulation | Audit module/API coverage against versioned official documentation, not copied websites; start with existing owners. No module-level completeness claim yet. |

The keyword fields in the CSV are intentionally broad retrieval hints (e.g. “limit” may retrieve a mechanical travel limit and “kernel” may retrieve Android/Linux rather than a convolution kernel). Absence under a regex is not evidence that a concept is absent in formulas, figures, code, alternative wording or source references. The detailed semantic review of all 183 bodies is the next stage, not completed by this inventory.

## 3. Priority finding: exact section link support is not ready

Current frontend inspection at `js/atlas-script.js`:

- `nodeRoutePath` creates public `/node/<id>/<slug>` and private `/#team-<team>-node-<id>` routes (around lines 1762–1770).
- `teamNodeRouteFromLocation` and `rememberPendingTeamRoute` accept only exact team-node hash strings (around 1781–1805); a suffix would break parsing today.
- `setNodeRoute` reconstructs the route without a section component, `currentReaderState` matches the entire path/hash, and `applyRouteFromLocation` resets pending reader scroll (around 1902–2021).
- `sanitizeRichHtml` removes arbitrary attributes, including heading `id`, from rich lesson content (around 8350–8400). It allows safe links but this does not establish a working section-navigation contract.

**A1 infrastructure gate** (proposed implementation, not shipped): stable, unique, semantic, language-neutral section keys, a narrow allowlist for heading IDs, validation/duplicate handling and reserved-name protection, compatible public and private URL parsing, authentication and authorization before Team navigation, focus/scroll after async content and language rendering, back/forward and current reader state preservation, aliases for renamed sections and missing-anchor fallback. Do not loosen sanitization globally. Add unit and browser tests in both languages and both scopes, including unauthenticated/unauthorized team routes, direct URLs, reload and mobile. The public SEO renderer must not expose team data. Only when the contract is verified should educational authors publish new section links.

## 4. Audit roadmap and definitions of done

This is a work plan distinct from learner-facing theory. Each node is reviewed in both languages, then publishes in a guarded transaction with original bodies preserved for rollback, links/format/graph preserved, and independent readback. A concept registry tracks canonical node + stable section key + prerequisites; secondary contexts receive concise reminders and local symbol definitions, not copied chapters. Avoid circular prerequisite chains. Preserve existing optional laboratory and exercise resources separately; no new problem sets in the theory course.

| Order | Workstream |
| --- | --- |
| A0 | This inventory, triage, architecture evidence, initial ownership map. Complete. |
| A1 | Implement and test stable exact-section deep-link infrastructure before publishing reminder links. |
| A2 | First Programming node 999032; bilingual engineering-cycle philosophy, accessible worked example; retain SDK introduction and existing progress. |
| B | Foundations and notation: functions/units, vector/matrix foundations, calculus, physical quantities, curve integrals, EDO and stability. |
| C | Computer vision: pixels, classical image processing, optical/projective geometry, tags and separately justified neural methods. |
| D | Modeling and control: apply canonical mathematical/physical foundations to mechanisms, drivetrain, localization and autonomy. |
| E | Research methodology and realistic case studies, provenance and uncertainty. |
| F | Cross-site educational and semantic regression, including CAD/Mechanical, Universal, PR/FR and auxiliary resources; keep private team checks authorized. |
| G | Android Studio workspace and workflow masterprompt + two addenda; dedicated audit can begin after A gates and in parallel order where prerequisites permit. |
| H | External libraries/API coverage matrix; versioned sources, current contracts and verified examples. |
| I | Advanced public SEO and English-first identity; sitemap/rendering/indexability, authorized Team privacy tests, no guarantee of search indexing. |

The CSV assigns one first-pass group per node only for batching; a node can require any other stream. The order and grouping are editorial decisions from the live inventory, subject to revision when dependencies are identified. For a node to count as fully reviewed: verified conceptual definitions and prerequisites; introduced symbols/types/units; checked calculations and assumptions; reasoned physical interpretation; correct limits; original explanations and authoritative sources; equivalent RO/EN; validated anchors and meaningful backlinks; strict KaTeX on applicable expressions; desktop/mobile render and live readback. Record offline, browser and hardware evidence separately and never treat absence of hardware as a successful physical test.

**Current totals:** 183/183 inventoried, 0/183 closed in Master Audit II, 0 lesson bodies changed, no database/frontend deployment. This baseline does not close the prior master audit's open technical or experimental items. The next lot is A1.

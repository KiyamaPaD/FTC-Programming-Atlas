# Master Audit II · B15 — vision, cameras, color and state estimation

2 January 2027. **Published; scoped editorial and public desktop reader pass, full acceptance remains open.** Three parallel agents plus coordinator; guarded update Global and exact source-linked InfotronX copies. No ZIP backup as requested.

## Scope and evidence

| Global | InfotronX source-linked node | Editorial scope | New keys | KaTeX RO / EN |
| --- | ---: | --- | ---: | ---: |
| 999499 | 44 | HuskyLens data flow, algorithm/training and block geometry, observable contract and evaluation metrics. | 17 | 6 / 6 |
| 999500 | 45 | Robust HuskyLens detection, ROI, confirmation, sample identity, deadline/fallback and asset caveats. | 17 | 14 / 14 |
| 999501 | 46 | Limelight setup, polling source contract, pipeline transitions, coordinate frames and orientation. | 15 | 11 / 11 |
| 999502 | 47 | Limelight LLResult clock domains, construction timestamp, distinct observations, partial latency and pose gating. | 14 | 2 / 2 |
| 999503 | 48 | Camera pinhole projection, intrinsics/extrinsics, distortion, homography, PnP, classical AprilTag/Hamming vs CNN, field transforms and uncertainty. | 17 | 10 / 10 |
| 999504 | 49 | Discrete images and color processing, VisionPortal lifecycle, pixel/ROI, filters, masks, morphology and HSV. | 19 | 7 / 7 |
| 999505 | 50 | Geometric vision–odometry correction and replay alignment, bounded heuristics, deduplication and relocalization. | 14 | 25 / 25 |
| 999527 | 73 | FTC Navigation Types, Pose2D/Pose3D, quaternion orientation and unit vs frame/time semantics. | 20 | 16 / 16 |
| 999556 | 102 | Mahalanobis innovation and cross covariance, Cholesky whitening, chi-square threshold and chronological replay. | 11 | 44 / 44 |
| 999567 | 113 | AprilTag cluster target identity, class/geometry guards, target frame and distinct observations. | 12 | 7 / 7 |
| 999568 | 114 | Vision performance and lifecycle, bandwidth, motion blur, queue/age and empirical measurement. | 11 | 11 / 11 |
| 999594 | 139 | Color mathematics: RGB/HSV, normalization, distance/unknown classification and illumination. | 11 | 32 / 32 |
| 999693 | 238 | Limelight pan tracking angle, principal pixel/crosshair, controller units, encoder angle, stopping margin and state transitions. | 10 | 14 / 14 |
| 999694 | 239 | Limelight delayed prediction, clock map, encoder interpolation, bearing ambiguity and bounded uncertainty. | 9 | 18 / 18 |

- 14 newly scoped Global nodes (both RO and EN), 14 source-linked InfotronX rows; 197 new stable headings, 1514 cumulative. 51,413 words across final 28 language bodies including preserved material, not a new-word count.
- Existing code/media/interactive embeds, original link destinations and bilingual structure retained, no new unsolved exercises. No graph changes, new nodes, code/media alterations, RLS or permission changes.
- 434/434 strict KaTeX 0.19.1 expressions, identical paired formula sequences after locale normalization (zero remaining formula differences); unique bilingual anchors, strict HTML stack, embed and href parity. 69 distinct exact target pairs: 39 prior destinations verified independently against both live language bodies, 30 intra-lot.
- 376 coordinator exact/numerical assertions (SE(2) propagation, cross covariance signs, Cholesky and unit scaling, chi-square threshold, scalar replay); 62 geometry and 63 Limelight numerical/logic assertions. Color lane: 1000 exact uniform-scale invariances, all 180 OpenCV hue codes, further HSV, RGB, ROI, morphology, HuskyLens classification and deadline cases. Actual Java 21 source-launcher execution of existing BoundedCorrection1D and Mahalanobis2D helper bodies (package/class visibility adapted locally, no SDK dependencies) passed 316 assertions. FTC SDK adapters were not compiled or hardware-tested.
- Source evidence included official FTC SDK v12.0 tagged sample code, exact FTC Hardware 12.0.0 Maven source archive (SHA256 a199d102a8011242624ccd5af62b337023aef58b79adb591c8d0562079ed3d43; Limelight source inspected directly), FIRST AprilTag/VisionPortal docs, Limelight official FTC and JSON/coordinate documentation, OpenCV color/calib3d docs, AprilTag University of Michigan sources, pinned Pedro 3.0.2 Follower.java, WPILib pose-estimation concepts, and NIST chi-square table. Classical AprilTag detection and CNN-based methods are distinguished, without inventing internal SDK detector implementation. SDK12 geometry Javadoc direct retrieval not all available; official tagged samples and docs corroborate scoped behaviors.
- Clarified LLResult SDK12 timestamp is host wall-clock at result construction (after HTTP text/JSONObject, before result-specific parsing), not capture time; repeated parsing and empty/default result, polling and transition constraints. No guaranteed device latency/firmware claim. Corrected gate semantics, correlated errors, clock mapping, history and out-of-order behavior, fallback and numeric boundaries without modifying original code assets.
- Publication preview matched all authored Global hashes; independent readback matched 56 body hashes (Global+InfotronX RO/EN) and 42 current/source-snapshot/source-hash flags.
- Public desktop guest browser: all 14 nodes in both language versions had exactly expected authored headings and 217 KaTeX expressions per language, zero errors. Four real keyboard link activations demonstrated Limelight prediction → statistical fusion replay → geometric SE(2) propagation in both RO/EN, all correct target hashes; exact focus confirmed for three, not captured on second RO activation. EN restored. Not all 69 distinct links clicked.
- Metadata follow-up: 999568 public EN reader's existing title remains mixed with Romanian “și” (same title shown in RO and EN). Record for separate cross-site title/metadata/SEO language audit. This scoped content lot did not edit titles.

## Progress and next step

90/183 distinct nodes now have scoped Master Audit II editorial passes (76 before B15, 14 new); 0/183 closed under complete acceptance standard. 1514 cumulative section keys. B16 parallel lanes: Pedro v3, RR v1, command architecture Ivy/NextFTC/FTCLib, library map/choice/Dashboard. Private/authenticated Team, mobile/pointer, auxiliary resource, title metadata, actual physical/SDK execution verification remain open; complete wider cross-site acceptance before closing the Goal.

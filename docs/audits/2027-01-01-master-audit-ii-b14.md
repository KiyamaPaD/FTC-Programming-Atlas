# Master Audit II · B14 — geometry, kinematics, localization and trajectories

1 January 2027. **Published; scoped editorial and public desktop reader pass, full acceptance remains open.** Three parallel agents plus coordinator; guarded update of Global and exact source-linked InfotronX copies. No ZIP backup as requested.

## Scope and evidence

| Global | InfotronX source-linked node | Editorial scope | New keys | KaTeX RO / EN |
| --- | ---: | --- | ---: | ---: |
| 999478 | 22 | IMU orientation, mount/configuration, yaw/angle convention, timestamp and validity. | 29 | 12 / 12 |
| 999479 | 23 | Mecanum mixing, inverse/field-centric transforms, normalization and model limits. | 29 | 23 / 23 |
| 999489 | 33 | Odometry and tracked point, wheel observations, offsets, SE(2) integration and timing. | 17 | 16 / 16 |
| 999496 | 41 | Pinpoint V2 version-specific contract, scale identification, offsets, host timing and status. | 17 | 32 / 32 |
| 999498 | 43 | Auto-to-TeleOp pose handoff, identity, freshness, frame and motion validity, fallback. | 17 | 20 / 20 |
| 999519 | 65 | Motion profiles: signed triangular/trapezoidal, asymmetric bounds, replanning and reference tracking. | 28 | 47 / 47 |
| 999566 | 112 | Coordinate frames, pose composition, SE(2), mecanum matrix model and kinematic boundaries. | 15 | 34 / 34 |
| 999620 | 165 | Bézier LERP, De Casteljau, Bernstein basis, convex hull and subdivision. | 7 | 82 / 82 |
| 999621 | 166 | Continuity C0/C1/C2 and G0/G1/G2, reparameterization, curvature and Bézier joining. | 7 | 45 / 45 |
| 999622 | 167 | Cubic Hermite endpoint conditions, basis, conversion to Bézier, parameter scaling and curvature. | 8 | 47 / 47 |
| 999623 | 168 | Signed curvature, regularity, acceleration components and speed/acceleration limit. | 4 | 51 / 51 |
| 999624 | 169 | Markers, actual vs planned checkpoints, pinned RR and Pedro semantics, validity/fallback. | 5 | 11 / 11 |
| 999625 | 170 | Path, heading, trajectory time law, angular acceleration and discrete speed envelope. | 6 | 38 / 38 |
| 999628 | 173 | Quintic Hermite six endpoint conditions, residual and basis forms, parameter-time scaling, exact RR 1.0.1 builder. | 6 | 62 / 62 |
| 999630 | 175 | Bézier tangent, derivative, endpoint/unit directions, regularity and singular cases. | 8 | 39 / 39 |

- 15 newly scoped Global nodes (both RO and EN), 15 source-linked InfotronX rows; 203 new stable headings, 1317 cumulative. 47,523 words across final 30 language bodies including preserved material, not a new-word count.
- Existing code/media/interactive embeds, original link destinations and bilingual structure retained, no new unsolved exercises. No graph changes, new nodes, code/media alterations, RLS or permission changes.
- 1118/1118 strict KaTeX 0.19.1 expressions, identical paired formula sequences after locale normalization (zero remaining formula differences); unique bilingual anchors, strict HTML stack, embed and href parity. 66 distinct exact destination pairs: 31 prior destinations independently verified in both live language bodies, 35 intra-lot.
- 1008 coordinator numerical/exact-rational assertions (scale identification, error bound, all six quintic endpoint conditions, 80 randomized coefficient sets and parameter scaling); 111 kinematics assertions; 84 trajectory/profile/marker assertions. Curve lane independently checked 144 exact rational De Casteljau/subdivision/derivative sets, 100 Hermite/Bézier exact conversion cases plus join, curvature and tangent examples. Mathematical verification is not robot hardware evidence; no new FTC SDK compilation or hardware test.
- Sources reviewed: Modern Robotics, FIRST universal IMU documentation and SDK interfaces, goBILDA V2 product and V1 offset geometry documentation with version caveat, OpenStax Calculus, Michigan Technological University Bézier notes and UC Berkeley spline notes, Pedro 3.0.2 pinned BezierCurve, Road Runner 1.0.1 Builders.kt, Profiles.kt and Actions.kt. Exact Road Runner spline builder uses chord-scaled endpoint tangents, zero second-derivative inputs and arc-length reparameterization; distinguish geometry from physical time. SDK12 Javadoc direct retrieval not all verified, no unqualified firmware claims.
- Publication preview matched all authored Global hashes; independent readback matched 60 body hashes (Global+InfotronX RO/EN) and 45 current/source-snapshot/source-hash flags. No backup artifact.
- Desktop public guest browser: all 15 nodes in both language versions had exactly expected authored headings and 559 KaTeX expressions per language, zero errors. Four real keyboard link activations demonstrated tangent→continuity→Bézier subdivision in both RO and EN with correct target hash and heading focus. EN restored; not every exact link was clicked.

## Progress and next step

76/183 distinct nodes now have scoped Master Audit II editorial passes (61 before B14, 15 new); 0/183 closed under complete acceptance standard. 1317 cumulative section keys. B15 parallel lanes: color/HuskyLens/OpenCV, Limelight validity and pan prediction, camera/AprilTag/navigation types/vision lifecycle, coordinator vision–odometry fusion. Private/authenticated Team, mobile/pointer, auxiliary resource and actual physical/SDK execution verification remain open; complete wider cross-site acceptance before closing the Goal.

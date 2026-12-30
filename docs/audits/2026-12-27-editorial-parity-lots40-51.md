# EN/RO editorial parity — Lots 40–51 cumulative tracker

2026-12-27. Continuation of [Lots 37–39](2026-12-25-editorial-parity-lots37-39.md), which reported 32/183 published lesson bodies. This record reconciles the private backups from Lots 40–50 and the new Lot 51 against the live Global database: all 50 expected Global English body hashes and all 50 Romanian source hashes matched. These are editorially reviewed lesson bodies, not a measure of whole-site localization.

| Lot | Lessons | Global IDs |
|---:|---:|---|
| 40 | 3 | 999510, 999548, 999550 |
| 41 | 3 | 999506, 999512, 999520 |
| 42 | 3 | 999517, 999518, 999523 |
| 43 | 3 | 999535, 999537, 999538 |
| 44 | 5 | 999532, 999533, 999534, 999536, 999539 |
| 45 | 5 | 999499, 999500, 999504, 999524, 999527 |
| 46 | 5 | 999489, 999492, 999494, 999498, 999543 |
| 47 | 5 | 999496, 999515, 999516, 999526, 999544 |
| 48 | 5 | 999686, 999687, 999688, 999693, 999694 |
| 49 | 5 | 999620, 999621, 999623, 999625, 999628 |
| 50 | 5 | 999592, 999619, 999629, 999680, 999689 |
| 51 | 3 | 999497, 999541, 999542 |

**Progress through Lot 51: 82/183 lesson bodies revised and published (44.8%); 101 remaining at that checkpoint.** The count is 32 previously recorded + 50 verified here, with no duplicate IDs among Lots 40–51. Other UI text, auxiliary content, titles/metadata, and application-wide semantic parity are separate work.

## Lot 51 — Pedro Pathing

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
|---:|---|---:|---:|---:|---:|
| 999497 | Pedro Pathing — Follower, Foresight and tuning | 10555 | 8049 | 10831 | 10825 |
| 999541 | Pedro 3 Deep Dive — Follower, Foresight and architecture | 13731 | 7951 | 13780 | 13653 |
| 999542 | Pedro 3 Constraints — velocity, acceleration, braking and endpoints | 12258 | 7198 | 12547 | 12477 |

Manually translated all 369 non-empty text fragments, preserving 889 HTML/inline and displayed math tokens exactly, including embedded asset markup and link destinations. Numeric-token review found only two equivalent translations of Romanian repeated-interval syntax (“din 20 în 20 ms” → “every 20 ms”). Checked exact pre-write Global Romanian and English hashes, exact three imported InfotronX mappings and prior translated bodies. Single guarded transaction published all three Global English bodies and their three corresponding InfotronX English bodies. Independent readback matched all three intended Global English hashes, confirmed all six Romanian body hashes remained unchanged, and confirmed the team English body hashes changed while source hashes remained unchanged. Remapped team embeds and internal links within the transaction. No title, code asset, media asset, permission or schema changes.

Private backup: `FTC_Atlas_Lot51_Translation_Backup.zip` (SQL and before/after JSON); retain for restoration/audit, do not rerun without review. Database readback and structural checks passed; no new browser rendering, code compilation, or physical hardware testing was performed for this translation-only lot.

Next: continue semantic parity audit of remaining lessons, prioritizing incomplete beginner/control bodies and related prerequisite sequences. Future Ideas remain separate from this publication.


## Lot 52 — Motor velocity, step-response and motion profiles (published with Lot 53)

2026-12-27. Three additional complete English lesson-body revisions prepared from the current Romanian sources.

| Global ID | Lesson | RO characters | Previous Global EN | Prepared Global EN |
|---:|---|---:|---:|---:|
| 999488 | FTC Motor Velocity — setVelocity(), REV PIDF and custom controller | 12945 | 7895 | 13022 |
| 999495 | Step Response & Tuning Lab — rise time, overshoot and settling | 11112 | 8444 | 11320 |
| 999519 | Motion Profiles — trapezoid, constraints and reference tracking | 13282 | 7634 | 13543 |

Translated 443 text fragments; 1060 HTML/math tokens matched exactly (including inline and displayed equations, embeds and link destinations). Numeric-token comparison passed after equivalent locale formatting. Guarded SQL and before/after JSON saved to private backup `FTC_Atlas_Lot52_Translation_Backup.zip`. Publication confirmation expired; independent readback confirmed unchanged old Global and InfotronX English hashes and unchanged Romanian/source hashes for all six bodies. At that checkpoint Lot 52 had not been published; the successful combined publication is recorded below. No new browser rendering, code compilation, or hardware testing performed.

At that checkpoint, published progress was **82/183 (44.8%)**, with three additional lesson bodies prepared.


## Lot 53 — IMU, Bulk Caching and Raw I/O

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
|---:|---|---:|---:|---:|---:|
| 999478 | IMU and robot orientation | 16016 | 9166 | 16091 | 16066 |
| 999491 | REV Lynx — Bulk Caching AUTO vs MANUAL | 11389 | 7947 | 11296 | 11286 |
| 999528 | FTC SDK Raw I/O — Analog, Digital, I²C and PWM | 12456 | 7990 | 12554 | 12534 |

Translated all 514 text fragments; 1230 HTML/math tokens preserved exactly, including all embeds and link destinations. Numeric-token comparison passed after equivalent locale formatting. Independently checked rendered-as-text paragraph and list spacing locally and embed counts. Private rollback/translation backup: `FTC_Atlas_Lot53_Translation_Backup.zip`. No new browser rendering, code compilation, or physical hardware testing.

### Combined publication of Lots 52 and 53

One guarded transaction published all six Global EN lesson bodies and six corresponding imported InfotronX EN bodies. The old English hash, Romanian body hash, exact imported team mapping and remapped source were guarded before the update. Independent readback matched all six intended Global English hashes, confirmed all twelve Romanian body hashes remained unchanged, all six InfotronX English bodies changed, and all six team English source hashes were unchanged. The transaction checked exact remapped team bodies. No schema, permissions, assets or titles changed. Lot 52 is no longer pending; neither saved patch should be rerun without review.

**Published progress through Lot 53: 88/183 (48.1%); 95 remaining at that checkpoint, zero pending from Lots 52–53.** Full-site semantic parity, auxiliary content and the Future Ideas rework remain separate work.


## Lot 54 — Robust PID, PI pole placement and DC motor modeling

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
|---:|---|---:|---:|---:|---:|
| 999487 | Robust PID — saturation, anti-windup and derivative filtering | 17823 | 10046 | 18186 | 18034 |
| 999627 | Pole placement — velocity PI gains | 10095 | 8156 | 10262 | 10178 |
| 999682 | From the DC motor to matrices and transfer functions | 10623 | 8669 | 10775 | 10656 |

Translated all 448 text fragments; 899 HTML/math tokens preserved exactly, including all embeds and link destinations. Numeric-token comparison passed after equivalent locale formatting. Locally checked representative paragraph and mathematical-token spacing; corrected one missing separator in English. Private rollback/translation backup: `FTC_Atlas_Lot54_Translation_Backup.zip`. Guarded transaction published all three Global EN lesson bodies and three corresponding InfotronX EN bodies; independent readback matched the three expected Global EN hashes and confirmed unchanged Romanian body hashes for all six documents, changed team EN bodies, and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, or physical hardware testing.

**Published progress through Lot 54: 91/183 (49.7%); 92 remaining at that checkpoint, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 55 — Localization, data association and pose graph optimization

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
|---:|---|---:|---:|---:|---:|
| 999562 | Localization vs Mapping vs SLAM | 8172 | 6803 | 8254 | 8227 |
| 999563 | Landmarks & Data Association | 10061 | 8307 | 10168 | 10100 |
| 999564 | Pose Graph & Loop Closure | 10281 | 8503 | 10558 | 10542 |

Translated all 233 text fragments, preserving 455 HTML/math tokens exactly, including all link destinations and four embeds. Numeric-token comparison passed after equivalent locale formatting. Locally checked representative paragraph and mathematical-token spacing. Private backup: `FTC_Atlas_Lot55_Translation_Backup.zip`. Guarded transaction published all three Global EN lesson bodies and three matching InfotronX EN bodies; independent readback matched all three intended Global English hashes, all six unchanged Romanian hashes, three changed InfotronX English bodies, and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, or physical hardware testing.

**Published progress through Lot 55: 94/183 (51.4%); 89 remaining at that checkpoint, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 56 — Vision fusion, SLAM integration, kinematics and offline simulation

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
|---:|---|---:|---:|---:|---:|
| 999556 | Vision Fusion — latency, gating and Mahalanobis distance | 6592 | 6062 | 6718 | 6701 |
| 999565 | SLAM in FTC | 10183 | 8770 | 10096 | 10081 |
| 999566 | Kinematics & Coordinate Transforms | 8849 | 7548 | 8935 | 8890 |
| 999569 | Simulation & Offline Testing — pure Java, replay and EOCV-Sim | 8362 | 8030 | 8403 | 8385 |

Translated 313 text fragments, preserving 756 HTML/math tokens exactly, including link destinations and six embeds. Numeric-token comparison passed after equivalent locale formatting. Locally checked representative paragraph and mathematical-token spacing; fixed one spacing issue. Editorial note: the Romanian offline-testing analogy says “motor de căutare” (search engine) in a bench/highway context. English uses “engine” as the apparent intended automotive analogy; leave the Romanian source intact in this translation-only lot and flag for the later editorial rework. Private backup: `FTC_Atlas_Lot56_Translation_Backup.zip`. Guarded transaction published all four Global EN bodies and four matching InfotronX EN bodies; independent readback matched the intended Global English hashes, all eight unchanged Romanian hashes, four changed InfotronX bodies, and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, or physical hardware testing.

**Current published progress: 98/183 (53.6%); 85 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 57 — Cubic Hermite splines, autonomous markers and Bézier tangents

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
|---:|---|---:|---:|---:|---:|
| 999622 | Cubic Hermite splines — positions and tangents | 4569 | 4081 | 4802 | 4761 |
| 999624 | Autonomous markers — time and distance | 4368 | 3766 | 4469 | 4454 |
| 999630 | Tangent of a Bézier curve | 4394 | 3857 | 4625 | 4584 |

Translated all 165 nonempty text fragments, preserving 229 protected HTML/math tokens exactly, including embedded markup and link destinations. Numeric-token comparison passed after equivalent locale formatting. Locally reviewed paragraph and mathematical-token spacing and corrected one missing separator in English. Private rollback/translation backup: `FTC_Atlas_Lot57_Translation_Backup.zip`. Guarded transaction published all three Global EN bodies and three matching InfotronX EN bodies; independent readback matched the intended Global English hashes, all six unchanged Romanian hashes, three changed InfotronX English bodies and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, or physical hardware testing.

**Published progress through Lot 57: 101/183 (55.2%); 82 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 58 — Mechanism FSMs, beam-break sensing, color classification and time-based EMA

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
|---:|---|---:|---:|---:|---:|
| 999570 | Mechanism State Machines — intake, transfer, jam and override | 5199 | 5166 | 5381 | 5379 |
| 999571 | Beam-break Projectile Detection — timing without guessing | 5547 | 5139 | 5696 | 5694 |
| 999594 | Color sensor mathematics — RGB, Euclidean, Manhattan and saturation | 7582 | 6641 | 7950 | 7934 |
| 999695 | First-order low-pass filter — EMA, physical time and frequency | 5428 | 5374 | 5439 | 5433 |

Translated all 293 nonempty text fragments, preserving 688 protected HTML/math tokens exactly, including embedded markup and link destinations. Numeric-token comparison passed after equivalent locale formatting. Locally reviewed paragraph and mathematical-token spacing and corrected one missing separator in English. Private rollback/translation backup: `FTC_Atlas_Lot58_Translation_Backup.zip`. Guarded transaction published all four Global EN bodies and four matching InfotronX EN bodies; independent readback matched the intended Global English hashes, all eight unchanged Romanian hashes, four changed InfotronX English bodies and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, or physical hardware testing.

**Published progress through Lot 58: 105/183 (57.4%); 78 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 59 — State-space control, LQR and MPC

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
|---:|---|---:|---:|---:|---:|
| 999557 | State-Space Control — x, A, B, C, D | 10132 | 8757 | 10445 | 10362 |
| 999558 | LQR — optimal control with Q and R | 9616 | 8293 | 9853 | 9822 |
| 999559 | MPC — Model Predictive Control with constraints | 10045 | 8639 | 10321 | 10316 |

Translated all 284 nonempty text fragments, preserving 521 of 522 protected HTML/math tokens exactly, including embedded markup and link destinations. One MPC formula's text-only subscript label was localized from Romanian "pași" to English "steps"; mathematical structure and numerical values remain identical. Numeric-token comparison passed after equivalent locale formatting. Locally reviewed paragraph and mathematical-token spacing and corrected one missing separator in English. Private rollback/translation backup: `FTC_Atlas_Lot59_Translation_Backup.zip`. Guarded transaction published all three Global EN bodies and three matching InfotronX EN bodies; independent readback matched the intended Global English hashes, all six unchanged Romanian hashes, three changed InfotronX English bodies and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, or physical hardware testing.

**Published progress through Lot 59: 108/183 (59.0%); 75 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 60 — System identification, controller comparison and first autonomous routine

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
|---:|---|---:|---:|---:|---:|
| 999560 | System Identification — obtain a model from data | 7979 | 7267 | 8273 | 8254 |
| 999561 | PID vs LQR vs MPC — when complexity is worthwhile | 9156 | 8000 | 9351 | 9205 |
| 999591 | First complete autonomous routine — Pedro, Road Runner and simulation | 10088 | 8777 | 10229 | 9972 |

Translated all 280 nonempty text fragments, preserving 556 of 558 protected HTML/math tokens exactly, including embedded markup and link destinations. Three text-only subscripts across two formulas in System Identification were localized ("aplicat", "baterie", "măsurat" → "applied", "battery", "measured"); mathematical structure and numerical values remain identical. Numeric-token comparison passed after equivalent locale formatting. Locally reviewed paragraph, code and mathematical-token spacing and corrected missing separators in English. Private rollback/translation backup: `FTC_Atlas_Lot60_Translation_Backup.zip`. Guarded transaction published all three Global EN bodies and three matching InfotronX EN bodies; independent readback matched the intended Global English hashes, all six unchanged Romanian hashes, three changed InfotronX English bodies and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, or physical hardware testing.

**Published progress through Lot 60: 111/183 (60.7%); 72 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 61 — Driver Station, electrostatic discharge and OpMode lifecycle

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
|---:|---|---:|---:|---:|---:|
| 999572 | Driver Station — states, E-STOP, warnings and errors | 10191 | 8043 | 10430 | 10413 |
| 999575 | ESD in FTC — effects, prevention and diagnosis | 10416 | 8791 | 10553 | 10534 |
| 999577 | Stopping, restarting and resuming an FTC program | 11289 | 8767 | 11144 | 11099 |

Translated all 316 nonempty text fragments, preserving 730 protected HTML/math tokens exactly, including all seven embeds and link destinations. Numeric-token comparison passed. Locally checked inline-code and mathematical-token spacing. Preserved distinctions between symptoms and diagnoses, cooperative stopping, source/data validity and explicit rearming. Private rollback/translation backup: `FTC_Atlas_Lot61_Translation_Backup.zip`. Guarded transaction published all three Global EN bodies and three matching InfotronX EN bodies; independent readback matched the intended Global English hashes, all six unchanged Romanian hashes, three changed InfotronX English bodies and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, or physical hardware testing.

**Published progress through Lot 61: 114/183 (62.3%); 69 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 62 — Encoders, homing and mechanism limits

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
|---:|---|---:|---:|---:|---:|
| 999485 | Encoders in FTC — ticks, RPM, gear ratio and distance | 13118 | 9954 | 13553 | 13530 |
| 999576 | Homing and limits — zero, sensors and mechanisms | 11928 | 9862 | 12259 | 12214 |

Translated all 311 nonempty text fragments, preserving 770 of 775 protected HTML/math tokens exactly, including all ten embeds and link destinations. Five formula tokens were changed only to localize word labels and units (ref/wheel, wheel, theoretical, counts/wheel revolution, stop); mathematical structure and numerical values remain identical. Numeric-token comparison passed after equivalent locale formatting. Locally reviewed inline-code and mathematical-token spacing and corrected the missing separator after "quadrature". English describes the relative encoder losing its position reference on power cycle, rather than implying it inherently measures absolute position. Preserved distinctions between physical and numerical references, commanded stopping and measured stopping, debounce and reset, and horizontal versus gravity-loaded mechanisms. Private rollback/translation backup: `FTC_Atlas_Lot62_Translation_Backup.zip`. Guarded transaction published both Global EN bodies and both matching InfotronX EN bodies; independent readback matched the intended Global English hashes, all four unchanged Romanian hashes, two changed InfotronX English bodies and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, or physical hardware testing.

**Published progress through Lot 62: 116/183 (63.4%); 67 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 63 — Gamepad and Mecanum Drive

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999475 | Gamepad | 17,066 | 10,587 | 17,221 | 17,184 |
| 999479 | Mecanum Drive | 13,810 | 8,082 | 14,255 | 14,204 |

Translated all 459 nonempty text fragments, preserving 1,023 protected markup and math tokens exactly, including 19 existing embeds. Numerical literals matched on all fragments; inline-markup and math spacing were reviewed locally. Private rollback/translation backup: `FTC_Atlas_Lot63_Translation_Backup.zip`. Guarded transaction published both Global EN and matching team English; independent readback matched intended Global EN hashes, four unchanged Romanian hashes, two changed InfotronX EN bodies and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, or physical hardware testing.

**Published progress through Lot 63: 118/183 (64.5%); 65 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 64 — HardwareMap and Telemetry & Debugging

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999472 | HardwareMap and hardware configuration | 17,351 | 10,728 | 17,944 | 17,919 |
| 999476 | Telemetry and debugging in FTC | 16,576 | 9,140 | 16,789 | 16,755 |

Translated all 516 nonempty text fragments, preserving 1,114 of 1,115 protected HTML/math tokens exactly, including all 19 embeds and link destinations. One formula token was localized solely to translate the word label (right wheel); the mapping and numerical values are unchanged. Numeric-token comparison passed and inline-code and formula spacing were reviewed locally. Preserved distinctions between logical names, configured ports and physical wiring; telemetry transmission vs event detection; and the safety limitations of breakpoints on real hardware. Existing skipped section numbering in HardwareMap is retained for later bilingual editorial rework. Private rollback/translation backup: `FTC_Atlas_Lot64_Translation_Backup.zip`. Guarded transaction published both Global EN and matching InfotronX EN bodies; independent readback matched both intended Global EN hashes, all four unchanged Romanian hashes, two changed InfotronX EN bodies and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, or physical hardware testing.

**Published progress through Lot 64: 120/183 (65.6%); 63 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 65 — FTC Code Architecture and State Machines

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999480 | FTC code architecture — hardware classes and subsystems | 17,887 | 11,815 | 18,228 | 18,178 |
| 999481 | State machines in FTC | 16,059 | 9,687 | 16,528 | 16,476 |

Translated all 602 nonempty text fragments, preserving 1,391 of 1,392 protected HTML/math tokens exactly, including all 17 embeds and link destinations. One displayed equation was changed only to localize two text-only timing subscripts; the formulas and numerical values are unchanged. The inline HoodPair Java example was preserved byte-for-byte, including indentation. Numeric-token comparison passed and inline-code and formula spacing were reviewed locally. Preserved distinctions between ownership and mapping, sequential servo commands versus atomic updates, fixed timing windows versus minimum duration, target requests versus measured confirmation, and explicit fault/recovery behavior. Private rollback/translation backup: `FTC_Atlas_Lot65_Translation_Backup.zip`. Guarded transaction published both Global EN and matching InfotronX EN bodies; independent readback matched both intended Global EN hashes, all four unchanged Romanian hashes, two changed InfotronX EN bodies and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, or physical hardware testing.

**Published progress through Lot 65: 122/183 (66.7%); 61 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 66 — OpModes and DC Motors

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999471 | OpModes in FTC | 21,694 | 13,397 | 22,009 | 21,876 |
| 999473 | DC motors in FTC | 20,491 | 12,863 | 21,019 | 20,916 |

Translated all 649 nonempty text fragments, preserving 1,364 protected HTML/math tokens exactly, including all 20 embeds and link destinations. Numeric-token comparison passed after equivalent locale formatting. Inline-code and mathematical-token spacing were reviewed locally and two missing English word separators corrected. Preserved distinctions between cooperative lifecycle stopping and blocked loops, timer expiration and command execution, commanded power and measured velocity, logical encoder zero versus homing, BRAKE versus active position holding, and illustrative current alerts versus an actual protective response. Private rollback/translation backup: `FTC_Atlas_Lot66_Translation_Backup.zip`. Guarded transaction published both Global EN and matching InfotronX EN bodies; independent readback matched both intended Global EN hashes, all four unchanged Romanian hashes, two changed InfotronX EN bodies and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, or physical hardware testing.

**Published progress through Lot 66: 124/183 (67.8%); 59 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 67 — Servos and Sensors

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999474 | Servos in FTC | 28,785 | 24,385 | 29,787 | 29,700 |
| 999477 | Sensors in FTC | 20,144 | 12,792 | 20,800 | 20,669 |

Translated all 574 nonempty text fragments, preserving 1,358 of 1,359 protected HTML/math tokens exactly, including all 18 embeds and link destinations. One formula token was localized solely to translate the travel-time subscript; the calculation is unchanged. Numeric-token comparison passed after equivalent locale formatting, and inline-code and formula spacing were reviewed locally. Preserved distinctions between commanded and measured position, timing versus feedback confirmation, servo mode and firmware capabilities, Servo Hub power and signal behavior, raw measurements and interpretation, calibration versus validation, and UNKNOWN versus ABSENT. Existing product documentation references and version-dependent caveats are retained; their current external specifications were not re-audited in this translation-only lot. Private rollback/translation backup: `FTC_Atlas_Lot67_Translation_Backup.zip`. Guarded transaction published both Global EN and matching InfotronX EN bodies; independent readback matched both intended Global EN hashes, all four unchanged Romanian hashes, two changed InfotronX EN bodies and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, or physical hardware testing.

**Published progress through Lot 67: 126/183 (68.9%); 57 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 68 — PID and GitHub PR Workflow

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999482 | PID in FTC — feedback, error and P/I/D | 20,759 | 12,910 | 21,473 | 21,305 |
| 999513 | GitHub PR Workflow — branches, review, merge and rollback | 14,617 | 9,538 | 14,694 | 14,648 |

Translated all 435 nonempty text fragments, preserving 984 of 986 protected HTML/math tokens exactly, including all 13 embeds and link destinations. Two formula tokens were changed only to localize word labels (applied and has unit); the mathematical content is unchanged. The three multiline Git command blocks were preserved byte-for-byte; source command placeholders and branch names were retained for consistency with the examples and explained in English. Numeric-token comparison passed after equivalent locale formatting. Inline-code and formula spacing were reviewed locally and two missing English separators corrected. Preserved distinctions between gain dimensions, saturation and anti-windup, derivative on error versus measurement, illustrative calculations versus tuning, compilation versus integration testing, and source revert versus APK rollback. Private rollback/translation backup: `FTC_Atlas_Lot68_Translation_Backup.zip`. Guarded transaction published both Global EN and matching InfotronX EN bodies; independent readback matched both intended Global EN hashes, all four unchanged Romanian hashes, two changed InfotronX EN bodies and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, Git tutorial command execution, or physical hardware testing.

**Published progress through Lot 68: 128/183 (69.9%); 55 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 69 — Gradle & Maven and Threads & Concurrency

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999531 | Gradle & Maven in FTC — group, artifact, version and transitive dependencies | 16,090 | 13,272 | 16,392 | 16,292 |
| 999547 | Threads in FTC — concurrency, scheduling and actual cost | 15,267 | 11,353 | 15,372 | 15,326 |

Translated all 326 nonempty text fragments, preserving 801 of 802 protected HTML/math tokens exactly, including all six embeds and link destinations. One formula token was localized solely to translate the result-age subscript; the equation is unchanged. All four multiline command examples retain exact executable lines and layout; only the explanatory first lines of two text examples were translated. Numeric-token comparison passed and inline-code and formula spacing were reviewed locally. Clarified that duplicate-class investigation identifies the package provider and uses dependencyInsight for the artifact, consistent with the source's later module-not-class explanation. Preserved distinctions between compile and runtime classpaths, build/install/runtime verification, artifact identity and signing, thread ownership and cooperative cancellation, and queue delay versus computation time and age at use. Private rollback/translation backup: `FTC_Atlas_Lot69_Translation_Backup.zip`. Guarded transaction published both Global EN and matching InfotronX EN bodies; independent readback matched both intended Global EN hashes, all four unchanged Romanian hashes, two changed InfotronX EN bodies and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, Gradle/ADB tutorial command execution, or physical hardware testing.

**Published progress through Lot 69: 130/183 (71.0%); 53 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 70 — Power Diagnostics and LynxModule Deep Dive

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999490 | Power Diagnostics — battery sag, current and brownout | 24,763 | 21,976 | 24,994 | 24,904 |
| 999529 | LynxModule Deep Dive — hubs, RS-485 and bulk I/O | 17,385 | 13,406 | 17,520 | 17,476 |

Translated all 383 nonempty text fragments, preserving 992 protected HTML/math tokens exactly, including all eight embeds and link destinations. Numeric-token comparison passed after equivalent locale formatting. Inline-code and formula spacing were reviewed locally and one missing English word separator corrected. Preserved distinctions between open-circuit and loaded voltage, individual motor current versus total current, observations and root-cause evidence, communication and power paths, per-Hub cache coherence versus simultaneous measurement, and physical recovery versus message disappearance. Electrical inspection and testing safety caveats retained. Existing skipped section numbering in CSE-05 is retained for later bilingual editorial rework. Product/firmware specifications and external documentation were not re-audited in this translation-only lot. Private rollback/translation backup: `FTC_Atlas_Lot70_Translation_Backup.zip`. Guarded transaction published both Global EN and matching InfotronX EN bodies; independent readback matched both intended Global EN hashes, all four unchanged Romanian hashes, two changed InfotronX EN bodies and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, or physical hardware testing.

**Published progress through Lot 70: 132/183 (72.1%); 51 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 71 — Axon MAX MK2 and Runtime Safety & Watchdogs

2026-12-28.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999511 | Axon MAX MK2 & Programmer MK2 | 24009 | 20468 | 24511 | 24490 |
| 999514 | Runtime Safety & Watchdogs | 24011 | 19359 | 23726 | 23706 |

Translated all 495 nonempty text fragments, preserving all 1,253 protected HTML/math tokens exactly, including all 10 code embeds and link destinations. Numeric-token comparison passed after reviewing the equivalent Romanian repetition “din 20 în 20 ms” rendered as “every 20 ms.” Inline-code and formula spacing were reviewed locally. Restored the complete structure, learning outcomes, prerequisites, diagnostics, fresh-feedback confirmation, programmer compatibility and configuration workflows, watchdog timing and cooperative execution limitations, preventive maintenance, FMEA and match protocols. Product/firmware specifications and external documentation were not re-audited in this translation-only lot. Private rollback/translation backup: `FTC_Atlas_Lot71_Translation_Backup.zip`. Guarded transaction published both Global EN and matching InfotronX EN bodies; independent readback matched both intended Global EN hashes, all four unchanged Romanian hashes, two changed InfotronX EN bodies and unchanged team source hashes. No schema, permission, asset or title changes. No new browser rendering, code compilation, or physical hardware testing.

**Published progress through Lot 71: 134/183 (73.2%); 49 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 72 — FTC slides, active intake and flywheel configurations (prepared, publication pending)

2026-12-29.

| Global ID | Lesson | RO characters | Previous Global EN | Prepared Global EN |
| --- | --- | ---: | ---: | ---: |
| 999730 | FTC Slides — MiSUMI, Viper, string and belt | 10,602 | 9,401 | 11,012 |
| 999731 | Claws, active intake and sorting | 7,633 | 6,594 | 7,623 |
| 999734 | Flywheel, hood and turret — mechanical configurations | 9,158 | 6,928 | 9,089 |

Translated all 138 nonempty text fragments and preserved all 418 protected HTML/math tokens exactly, including all eight media embeds and 35 link destinations. Numeric-token comparison passed after equivalent locale formatting. Preserved lift transmission geometry, stage displacement and retention caveats; claw and sorting geometry, uncertainty and guarded testing; fixed/adjustable hood, common and independent shafts, turret gearing and mechanical calibration. Existing product and season-rule claims were translated as supplied, not re-audited. No new browser rendering or physical hardware testing.

Guarded SQL and before/after JSON saved to private rollback/translation backup `FTC_Atlas_Lot72_Translation_Backup.zip`. Both attempts to publish returned an expired confirmation. Independent database readback after the second attempt confirmed that all three Global EN bodies, all three InfotronX EN bodies, all six RO bodies and the three team source hashes were unchanged. Do not mark the lot published until the guarded transaction and independent readback succeed.

**Published progress: 134/183 (73.2%); 49 remaining, including three prepared nodes pending publication.** With the pending lot published, the count will become 137/183 (74.9%; 46 remaining). Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 73 — Gears & PTO, Custom Drivetrain and BIOBUZZ Field

2026-12-29.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999729 | Gears, belt profiles and PTO | 7,628 | 6,750 | 7,822 | 7,717 |
| 999732 | Custom drivetrain — H-frame, stiffness and vibration | 6,911 | 6,193 | 7,018 | 6,940 |
| 999733 | BIOBUZZ field — assembly, tolerances and autonomous testing | 8,729 | 6,688 | 8,861 | 8,755 |

Translated all 103 nonempty text fragments and preserved all 286 protected HTML/math tokens exactly, including all three media embeds and 27 link destinations. Numeric-token comparison passed after equivalent locale formatting. Preserved distinctions among transmission ratio, efficiency, gear and belt compatibility, PTO engagement and state confirmation; H-shaped frame versus H-drive, load transfer, structural stiffness and vibration diagnosis; official field dimensions versus controlled practice variation, clearance and repeatable field-measurement handoff. Existing product and season-rule claims were translated as supplied, not independently re-audited. No new browser rendering or physical hardware testing. Private rollback/translation backup: `FTC_Atlas_Lot73_Translation_Backup.zip` (Lot 73 before/after JSON and guarded SQL, plus the combined publication SQL).

### Combined publication of Lots 72 and 73

The previously pending Lot 72 and prepared Lot 73 were published in one guarded transaction after the exact imported InfotronX mappings, prior Global EN hashes and RO hashes were checked. All six Global EN and matching InfotronX EN bodies were updated; internal links and embeds were remapped for the team. Independent readback matched all six intended Global EN hashes, confirmed all twelve RO hashes unchanged, six changed team EN bodies, and unchanged team source hashes. No schema, permission, asset or title changes.

| Previously pending Lot 72 | New Global EN characters | New InfotronX EN characters |
| --- | ---: | ---: |
| 999730 | 11,012 | 10,882 |
| 999731 | 7,623 | 7,466 |
| 999734 | 9,089 | 8,958 |

**Published progress through Lot 73: 140/183 (76.5%); 43 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 74 — Cable Ties & Adhesives, Cable Workshop and Industrial Materials

2026-12-29.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999726 | Cable ties, adhesives and the robot cart | 7,848 | 6,871 | 8,061 | 7,956 |
| 999727 | Cable workshop — crimping, soldering and verification | 6,811 | 6,051 | 6,850 | 6,796 |
| 999728 | Industrial materials and structural fabrication | 7,672 | 6,798 | 7,620 | 7,542 |

Translated all 122 nonempty text fragments and preserved all 355 protected HTML/math tokens exactly, including all three media embeds and 19 link destinations. Numeric-token comparison passed after equivalent locale formatting. Preserved distinctions between fastening retention and electrical insulation, shear and peel, nominal wheel load and uneven load distribution; crimping, soldering and strain relief, conductor pinout and unpowered checks; material grade and geometry, second moment of area and load direction, process-specific manufacturing conditions and comparative tests. Clarified that the rectangular section comparison doubles mass per unit length, consistent with constant material and width. Existing product, seasonal-rule and process claims were translated as supplied, not independently re-audited. No new browser rendering or physical testing. Private rollback/translation backup: `FTC_Atlas_Lot74_Translation_Backup.zip`.

One guarded transaction published all three Global EN lesson bodies and three corresponding InfotronX EN bodies. Independent readback matched all three intended Global EN hashes, confirmed all six RO hashes unchanged, three changed team EN bodies, and unchanged team source hashes. No schema, permission, asset or title changes.

**Published progress through Lot 74: 143/183 (78.1%); 40 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 75 — Calipers, Measurement & Tolerances, Screws & Fastening

2026-12-30.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999708 | Calipers, measurement and tolerances | 12,596 | 13,314 | 13,043 | 12,991 |
| 999709 | Screws, nuts, washers and tightening | 16,221 | 15,348 | 16,264 | 16,159 |

Translated all 173 nonempty text fragments and preserved all 439 protected HTML/math tokens exactly, including all six embeds and 26 link destinations. Numeric-token comparison passed after equivalent locale formatting. Preserved measurement references, instrument resolution versus repeatability/accuracy, diametral clearance, uncertainty near acceptance limits, runout and its reference conditions, thread and fastener geometry, preload versus tightening torque, thread engagement, retention and controlled load-test caveats. Clarified that the small spread rather than the mean describes closeness of repeated readings; source RO remains unchanged. Existing product and process claims were translated as supplied, not independently re-audited. No new browser rendering or physical testing. Private rollback/translation backup: `FTC_Atlas_Lot75_Translation_Backup.zip`.

One guarded transaction published both Global EN lesson bodies and matching InfotronX EN bodies. Independent readback matched both intended Global EN hashes, confirmed all four RO hashes unchanged, both team EN bodies changed, and unchanged team source hashes. No schema, permission, asset or title changes.

**Published progress through Lot 75: 145/183 (79.2%); 38 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 76 — FTC Workshop, goBILDA & REV DUO Mechanical Components

2026-12-30.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999707 | FTC workshop — tools, safety and budget | 20,345 | 18,982 | 20,007 | 19,902 |
| 999711 | goBILDA, REV DUO and FTC mechanical components | 21,727 | 19,153 | 21,312 | 21,128 |

Translated all 299 nonempty text fragments and preserved all 802 protected HTML/math tokens exactly, including all 12 embeds and 68 link destinations. Numeric-token comparison passed after equivalent locale formatting. Preserved workshop safety and stored-energy caveats, tool access and drive-recess distinctions, dated Romanian reference prices (not fresh shopping advice), stock/repair inventory, modular part interfaces and load paths, axial retention versus torque transmission, servo modes, gearing and RPM/TPS conversions. Existing product, seasonal-rule and pricing claims were translated as supplied, not independently re-audited. No new browser rendering or physical testing. Private rollback/translation backup: `FTC_Atlas_Lot76_Translation_Backup.zip`.

One guarded transaction published both Global EN lesson bodies and matching InfotronX EN bodies. Independent readback matched both intended Global EN hashes, confirmed all four RO hashes unchanged, both team EN bodies changed, and unchanged team source hashes. No schema, permission, asset or title changes.

**Published progress through Lot 76: 147/183 (80.3%); 36 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 77 — Shafts & Transmissions, Drivetrain & Mechanism Design

2026-12-30.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999713 | Shafts, bearings, gears, belts and chain | 18,653 | 16,316 | 18,485 | 18,354 |
| 999715 | Drivetrain, arm, lift and intake — mechanical design | 22,777 | 19,413 | 22,269 | 22,112 |

Translated all 211 nonempty text fragments and preserved all 536 protected HTML/math tokens exactly, including all ten media embeds and 49 link destinations. Numeric-token comparison passed after equivalent locale formatting. Preserved distinct torque, support and retention paths, input–output encoder placement, transmission ratios and efficiency at the operating point, backlash, belt wrap and length assumptions, controlled mechanism experiments, mecanum wheel conventions, stability margins, center-of-mass calculations and safety constraints. Independently recalculated the illustrated mecanum result [0,20,10,10] rad/s, belt length 323.65 mm, arm torque 2.69 N·m, center-of-mass coordinates, tipping acceleration estimates and scale-derived coordinate; numerical results matched. Localized front/rear force labels in the plain-text scale equation without changing its mathematical structure. Existing product/season-rule claims were translated as supplied, not independently re-audited. No new browser rendering or physical testing. Private rollback/translation backup: `FTC_Atlas_Lot77_Translation_Backup.zip`.

One guarded transaction published both Global EN lesson bodies and matching InfotronX EN bodies. Independent readback matched both intended Global EN hashes, confirmed all four RO hashes unchanged, both team EN bodies changed, and unchanged team source hashes. No schema, permission, asset or title changes.

**Published progress through Lot 77: 149/183 (81.4%); 34 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 78 — Parametric CAD and CAD Assemblies (prepared, pending publication)

2026-12-30.

| Global ID | Lesson | RO characters | Previous Global EN | Prepared Global EN |
| --- | --- | ---: | ---: | ---: |
| 999712 | Parametric CAD — drawing the first plate from a datum | 23,769 | 20,904 | 24,045 |
| 999714 | CAD assemblies — motion, collisions, and access | 20,682 | 18,190 | 21,133 |

Translated all 318 nonempty text fragments, preserving 817 protected HTML tokens exactly, including all 8 embeds and 57 link destinations. Numeric-token comparison passed after equivalent locale formatting. Independently checked pitch, slot length, worst-case clearance and axial stack calculations. Existing product/season-rule claims were translated as supplied, not independently re-audited. No new browser rendering or physical testing. Private rollback/translation backup: `FTC_Atlas_Lot78_Translation_Backup.zip`.

The guarded transaction returned an expired confirmation. Independent readback confirmed unchanged Global and InfotronX EN and RO content hashes and unchanged team source hashes. No publication or schema, permission, asset or title changes. The prepared SQL remains ready for a later authorized publication alongside the next lot.

**Published progress: 149/183 (81.4%); 34 remaining, including 2 prepared and pending. Prepared or published: 151/183 (82.5%).** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 79 — Sheet Metal, 3D Printing and Manufacturing Handover

2026-12-30.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999710 | Sheet metal, extrusions, printed plastic, and manufacturing | 21,660 | 19,467 | 21,924 | 21,794 |
| 999716 | From CAD to the workshop — drawing, BOM, and first article | 16,371 | 17,266 | 16,704 | 16,652 |

Translated all 256 nonempty text fragments, preserving 674 protected HTML tokens exactly, including all 6 embeds and 47 link destinations. Numeric-token comparison passed after equivalent locale formatting. Independently checked worst-case clearance, centered tray clearance, and BOM pack surplus calculations. Preserved process-specific safety caveats, layer orientation and fit, slicer profiles, datums, manufacturing revision control, first-article inspection, and distinctions between installed and ordered quantities. Existing product, material, and season-rule claims were translated as supplied, not independently re-audited; the Romanian source's informal PETG alias is retained for later terminology review. No new browser rendering or physical testing. Private rollback/translation backup: `FTC_Atlas_Lot79_Translation_Backup.zip` (Lot 79 before/after JSON and guarded SQL plus the combined publication SQL).

### Combined publication of Lots 78 and 79

Previously pending Lot 78 and Lot 79 were published in one guarded transaction after verification of the exact imported InfotronX mappings and prior Global EN/RO bodies. All four Global EN bodies and all corresponding InfotronX EN bodies updated; internal links and embeds were remapped for the team. Independent readback matched all four intended Global EN hashes, confirmed all eight Romanian hashes unchanged, all four team English bodies changed, and all four team source hashes unchanged. No schema, permission, asset or title changes.

| Previously pending Lot 78 | New Global EN characters | New InfotronX EN characters |
| --- | ---: | ---: |
| 999712 | 24,045 | 23,993 |
| 999714 | 21,133 | 21,000 |

**Published progress through Lot 79: 153/183 (83.6%); 30 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 80 — PR, Portfolio, Communication, Visual Identity, Media and Outreach (prepared, pending publication)

2026-12-30.

| Global ID | Lesson | RO characters | Previous Global EN | Prepared Global EN |
| --- | --- | ---: | ---: | ---: |
| 999764 | PR in FTC — roles, calendar, and coordination with departments | 4,383 | 4,170 | 4,379 |
| 999765 | Team journal and FTC portfolio — structure, evidence, and awards | 4,936 | 4,580 | 4,970 |
| 999766 | Clear communication — diction, conversation, presentation, and interview | 4,209 | 4,111 | 4,647 |
| 999767 | PR design — identity, journal, booth, shirts, and stickers | 5,427 | 4,847 | 5,341 |
| 999768 | FTC photo and video — filming, editing, captions, and export | 4,263 | 3,932 | 4,259 |
| 999769 | Social media and outreach — hashtags, trends, memes, and impact | 4,271 | 3,860 | 4,165 |

Translated all 232 nonempty text fragments, preserving 541 protected HTML tokens exactly, including one embed and 28 link destinations. Numeric-token comparison passed, and the sample portfolio page allocation sums to 15. Retained Romanian-specific grammatical and pronunciation examples with English explanations where helpful; localized the placeholder team hashtag. Preserved distinctions between verified evidence and claims, event-edition rules and editorial recommendations, rights and consent, account privacy, and outcome metrics versus views. Existing edition-specific claims were translated as supplied, not independently re-audited. No new browser rendering or external platform testing.

Private rollback/translation backup: `FTC_Atlas_Lot80_Translation_Backup.zip`. Publication call was interrupted; independent database readback confirmed unchanged Global and InfotronX EN and RO body hashes and unchanged team source hashes for all six nodes. No database changes were applied. Prepared patch remains available for a later authorized publication.

**Published progress: 153/183 (83.6%); 30 remaining, including 6 prepared and pending. Prepared or published: 159/183 (86.9%).** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 81 — Fundraising, Sponsor Communications, CRM and Agreements

2026-12-30.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999770 | FTC fundraising — needs, sponsors, and types of collaboration | 4,302 | 4,080 | 4,495 | 4,443 |
| 999771 | Sponsor calls and emails — script, follow-up, and rejection | 4,679 | 4,335 | 4,717 | 4,717 |
| 999772 | Sponsor CRM — Excel, statuses, and the next action | 4,164 | 3,871 | 4,363 | 4,363 |
| 999773 | Contracts and sponsor relations — clauses, obligations, and reporting | 4,517 | 4,197 | 4,820 | 4,820 |

Translated all 158 nonempty text fragments, preserving 420 protected HTML tokens exactly, including all 10 link destinations. Numeric-token comparison passed. Preserved Romanian workbook labels alongside English glosses, RON currency, region-specific legal and tax references and the distinction between operational categories and legal forms of support. Kept professional contact, consent, accounting, privacy, and authorized-representation caveats. Legal and tax statements translated from the existing Romanian source, not a new verification of applicable law; the existing instructions to consult the institution and its advisers remain intact. No new browser rendering or workbook testing. Private rollback/translation backup: `FTC_Atlas_Lot81_Translation_Backup.zip` (Lot 81 before/after JSON and guarded SQL plus the combined publication SQL).

### Combined publication of Lots 80 and 81

Previously pending Lot 80 and Lot 81 were published in one guarded transaction after verification of the exact imported InfotronX mappings and prior Global EN/RO bodies. All ten Global EN bodies and all corresponding InfotronX EN bodies updated; internal links and embeds were remapped for the team. Independent readback matched all ten intended Global EN hashes, confirmed all twenty Romanian hashes unchanged, all ten team EN bodies changed, and all ten team source hashes unchanged. No schema, permission, asset or title changes.

| Previously pending Lot 80 | New Global EN characters | New InfotronX EN characters |
| --- | ---: | ---: |
| 999764 | 4,379 | 4,223 |
| 999765 | 4,970 | 4,866 |
| 999766 | 4,647 | 4,621 |
| 999767 | 5,341 | 5,315 |
| 999768 | 4,259 | 4,233 |
| 999769 | 4,165 | 4,139 |

**Published progress through Lot 81: 163/183 (89.1%); 20 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 82 — Programming, CAD/Mechanical, PR and FR Journals

2026-12-30.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999774 | Programming journal — revisions, tests, and decisions | 3,234 | 3,013 | 3,361 | 3,335 |
| 999775 | CAD and mechanical journal — prototypes, dimensions, and manufacturing | 3,183 | 3,074 | 3,387 | 3,361 |
| 999776 | PR journal — materials, events, and evidence of impact | 2,934 | 2,837 | 3,067 | 3,041 |
| 999777 | FR journal — discussions, decisions, and relationship handover | 3,323 | 3,061 | 3,500 | 3,448 |

Translated all 129 nonempty text fragments, preserving 324 protected HTML tokens exactly, including all 10 link destinations. Numeric-token comparison passed. Preserved distinctions between hypothesis, measurement, test conditions and decision; modeled/manufactured/assembled/tested status; attendance versus distinct individuals and educational outcomes; verified receipt, sponsorship commitments and handover. Consistent cross-reference terminology with Lots 80–81. No new browser rendering or downloadable template testing. Edition-specific references retained as supplied. Private rollback/translation backup: `FTC_Atlas_Lot82_Translation_Backup.zip`.

One guarded transaction published all four Global EN bodies and their corresponding InfotronX EN bodies. Independent readback matched all four intended Global EN hashes, confirmed all eight Romanian hashes unchanged, four changed team EN bodies, and unchanged team source hashes. No schema, permission, asset or title changes.

**Published progress through Lot 82: 167/183 (91.3%); 16 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 83 — Driver Hub and Print Display Systems (prepared, pending publication)

2026-12-30.

| Global ID | Lesson | RO characters | Previous Global EN | Prepared Global EN |
| --- | --- | ---: | ---: | ---: |
| 999573 | Driver Hub — startup, battery, USB, and recovery | 18,153 | 16,547 | 18,161 |
| 999779 | Banners, posters, and display systems — dimensions, vectorization, and QR codes for print | 14,403 | 12,795 | 14,322 |

Translated all 270 nonempty text fragments, preserving 654 protected HTML tokens exactly, including all 3 embeds and 31 link destinations. Numeric-token comparison passed after equivalent locale formatting. Independently checked physical-unit conversion, area, effective print resolution, scaled PPI, QR module geometry, and telemetry update-frequency arithmetic. Corrected two inline-code spacing issues in the translation. Preserved distinctions between device startup, application failure, USB/gamepad assignment, DS–RC connectivity and robot-side voltage; normal shutdown, hard reboot and factory reset; catalog examples versus standards; vector and raster geometry, actual print size and QR quiet zone. Existing product/season-rule claims and dated catalog references translated as supplied, not independently re-audited. No new hardware, browser rendering, print, or QR scan validation. Private rollback/translation backup: `FTC_Atlas_Lot83_Translation_Backup.zip`.

The guarded transaction returned an expired confirmation. Independent readback confirmed unchanged Global and InfotronX EN and RO body hashes and unchanged team source hashes. No publication or schema, permission, asset or title changes. The prepared SQL remains ready for a later authorized publication alongside the next lot.

**Published progress: 167/183 (91.3%); 16 remaining, including 2 prepared and pending. Prepared or published: 169/183 (92.3%).** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 84 — Introduction to FTC Programming and Java Fundamentals

2026-12-30.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999032 | Introduction to FTC programming | 22,081 | 20,239 | 21,996 | 21,928 |
| 999470 | Java fundamentals for FTC | 21,846 | 20,849 | 21,787 | 21,692 |

Translated all 787 nonempty text fragments, preserving 1,546 protected HTML tokens exactly, including all 22 embeds and 25 link destinations. Preserved the multiline DeployCheck.java listing exactly. Numeric-token comparison passed after equivalent locale formatting. Corrected inline spacing and clarified that double represents floating-point numbers and that null is a reference value, rather than describing primitive doubles as exact real numbers or objects themselves as null. Preserved the distinction between language, IDE, SDK, Gradle and deployment; object/reference identity and value semantics; source compatibility versus Gradle JDK; Java/robot hardware channel ownership. Existing software version and season claims were translated as supplied, not independently re-audited. No new browser rendering, code compilation, or physical hardware testing. Future engineering-philosophy introduction remains a separate authorized rework rather than an untracked change to the Romanian source. Private rollback/translation backup: `FTC_Atlas_Lot84_Translation_Backup.zip` (Lot 84 before/after JSON and guarded SQL plus the combined publication SQL).

### Combined publication of Lots 83 and 84

Previously pending Lot 83 and Lot 84 were published in one guarded transaction after verification of the exact imported InfotronX mappings and prior Global EN/RO bodies. All four Global EN bodies and all corresponding InfotronX EN bodies updated; internal links and embeds were remapped for the team. Independent readback matched all four intended Global EN hashes, confirmed all eight Romanian hashes unchanged, all four team EN bodies changed, and all four team source hashes unchanged. No schema, permission, asset or title changes.

| Previously pending Lot 83 | New Global EN characters | New InfotronX EN characters |
| --- | ---: | ---: |
| 999573 | 18,161 | 18,117 |
| 999779 | 14,322 | 14,296 |

**Published progress through Lot 84: 171/183 (93.4%); 12 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 85 — Competition Manual and FTC Match (prepared, publication pending)

2026-12-30.

| Global ID | Lesson | RO characters | Previous Global EN | Prepared Global EN |
| --- | --- | ---: | ---: | ---: |
| 999584 | Competition Manual / Game Manual | 23,422 | 12,682 | 23,211 |
| 999587 | How an FTC Match Works | 24,416 | 14,609 | 24,503 |

Translated all 695 nonempty text fragments, preserving 1,520 protected HTML/math tokens exactly, including two embeds and all 24 link destinations. Numeric-token comparison, inline-boundary review, preformatted line-break preservation, and ZIP integrity checks passed. Existing versioned season rules and claims were translated as supplied, not independently re-audited. No new browser rendering or physical testing. Private rollback/translation backup: `FTC_Atlas_Lot85_Translation_Backup.zip`.

The guarded transaction's confirmation expired; independent readback verified that both Global EN and matching InfotronX EN bodies, both Global/InfotronX RO body pairs, and both team source hashes remained unchanged. No database changes were made by Lot 85. Prepared Global English MD5 hashes: 999584 `c1d86b90314d56eda70533ac85b4cd08`; 999587 `63f524a800d5cf985fcb6e6773d88944`. Preserve the guarded backup for the next authorized publication batch; do not mark as published before successful readback.

**Published progress: 171/183 (93.4%); prepared: 173/183 (94.5%); 2 pending publication, 10 still to prepare.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 86 — FTC Robot and BIOBUZZ 2026–2027

2026-12-30.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999585 | The FTC Robot | 28,492 | 14,620 | 28,402 | 28,236 |
| 999589 | BIOBUZZ 2026–2027 | 31,525 | 20,150 | 31,418 | 31,360 |

Translated all 926 nonempty text fragments, preserving 1,990 protected HTML/math tokens exactly, including all nine embeds and 35 link destinations. Numeric-token comparison, inline-boundary review, line-break preservation, and ZIP integrity checks passed. Preserved distinctions between power and data paths, logical port mappings, mechanism design and interdisciplinary handoffs, the torque/work/power and drum-radius examples, match versus ranking points, and the dated TU00–TU12 season update register. Existing season rules, technical claims and numerical approximations were translated as supplied, not independently re-audited; mathematical notation/introduction and rule freshness remain for the later audit. No new browser rendering or physical testing. Private rollback/translation backup: `FTC_Atlas_Lot86_Translation_Backup.zip` (Lot 86 before/after JSON and guarded SQL plus combined publication SQL).

### Combined publication of Lots 85 and 86

Previously pending Lot 85 and Lot 86 were published in one guarded transaction after verification of the exact imported InfotronX mappings and prior Global EN/RO bodies. All four Global EN bodies and all corresponding InfotronX EN bodies updated; internal links and embeds were remapped for the team. Independent readback matched all four intended Global EN hashes, confirmed all eight Romanian hashes unchanged, all four team EN bodies changed, and all four team source hashes unchanged. No schema, permission, asset or title changes.

| Previously pending Lot 85 | New Global EN characters | New InfotronX EN characters |
| --- | ---: | ---: |
| 999584 | 23,211 | 23,115 |
| 999587 | 24,503 | 24,455 |

**Published progress through Lot 86: 175/183 (95.6%); 8 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 87 — Introduction to FIRST and FTC Events & Competitions

2026-12-31.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999030 | Introduction to FIRST | 33,610 | 19,546 | 32,772 | 32,452 |
| 999588 | FTC Events & Competitions | 41,507 | 23,100 | 40,960 | 40,858 |

Translated all 944 nonempty text fragments, preserving 2,102 protected HTML/math tokens exactly, including one embed and all 46 link destinations. Numeric-token comparison passed after the equivalent repeated-interval syntax “din 10 în 10 minute” → “every 10 minutes”; inline-boundary review, line-break preservation, and ZIP integrity checks passed. Preserved Romanian local-program context, Core Values, student ownership, interdisciplinary handoffs, documentation and account access guidance, season archive, event types, judging versus robot performance, safety and event processes, and the fictional archived DECODE advancement example. As prior records mentioned an intentional InfotronX variation in the event checklist, compared the current team Romanian bodies after removing HTML tags: both matched their Global text exactly, and both saved source snapshots matched; the transaction additionally checked the exact remapped imported bodies before writing. Existing eligibility, season-rule, and event claims were translated as supplied, not independently re-audited. No new browser rendering or physical event testing. Future engineering-philosophy introduction remains a separate rework. Private rollback/translation backup: `FTC_Atlas_Lot87_Translation_Backup.zip`.

One guarded transaction published both Global EN lesson bodies and matching InfotronX EN bodies. Independent readback matched both intended Global EN hashes, confirmed all four RO hashes unchanged, both team EN bodies changed, and unchanged team source hashes. No schema, permission, asset or title changes.

**Published progress through Lot 87: 177/183 (96.7%); 6 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 88 — FTC Hardware Wiring and FTC Dashboard

2026-12-31.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999483 | FTC hardware wiring and connections | 29,725 | 19,978 | 29,733 | 29,544 |
| 999484 | FTC Dashboard | 42,688 | 32,744 | 42,358 | 42,307 |

Translated all 965 nonempty text fragments, preserving 2,183 protected HTML/math tokens exactly, including all 22 embeds and 64 link destinations. Numeric-token comparison, inline-boundary review, line-break preservation, and ZIP integrity checks passed. Preserved all five inline multiline Java listings exactly except for translation of one Romanian comment, which leaves executable code unchanged. Preserved wiring and power/signal/data distinctions, hub port and channel limits, independent encoder test, CSE-02 internal architecture, live tuning and visibility concepts, peak-window telemetry example, field coordinate frames, season image provenance, and synthetic Field View examples. Existing hardware ratings, software versions, URLs, and dated validation claims translated as supplied, not independently re-audited; no new browser rendering, code compilation, or physical hardware testing. Private rollback/translation backup: `FTC_Atlas_Lot88_Translation_Backup.zip`.

One guarded transaction published both Global EN lesson bodies and matching InfotronX EN bodies. Independent readback matched both intended Global EN hashes, confirmed all four RO hashes unchanged, both team EN bodies changed, and unchanged team source hashes. No schema, permission, asset or title changes.

**Published progress through Lot 88: 179/183 (97.8%); 4 remaining, zero pending.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 89 — FTC Control System

2026-12-31.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999586 | FTC Control System | 46,021 | 35,155 | 46,163 | 46,053 |

Translated all 591 nonempty text fragments, preserving 1,312 protected HTML/math tokens exactly, including all 50 H2/H3 headings, six tables, 137 list items, 26 link destinations, and 15 inline code elements. Numerical-token comparison, inline-boundary review, exact line-break preservation and ZIP integrity checks passed. Preserved hardware/communication/configuration distinctions, the troubleshooting and handover procedure, CSE-01 command path and encoder calculation, CSE-11 firmware/OS/SDK/version inventory, and CSE-29 version-conditioned LED catalog. Existing technical claims, versions and references were translated as supplied, not independently re-audited. No new browser rendering or physical hardware validation. Private rollback/translation backup: `FTC_Atlas_Lot89_Translation_Backup.zip`.

One guarded transaction published Global EN and the matching InfotronX EN body. Independent database readback matched the intended Global English hash, both unchanged Romanian hashes, the changed InfotronX English body and unchanged team source hash. No schema, permission, asset or title changes.

### Unique-ID reconciliation

Reconciled the 32 earlier reviewed IDs (15 in the local controls/electricity/math/architecture SQL patches, three in Lot 33, one in Lot 34, two in Lot 35, three in Lot 36 and eight in Lots 37–39) against the 147 distinct IDs in Lots 40–88 backup records. The one overlap is 999695 (First-order low-pass / EMA), present in the early controls patch and Lot 58. Thus the previous cumulative arithmetic overstated the distinct count by one: 178 through Lot 88, now 179 through Lot 89. This is a count correction, not a deletion or loss of published content.

Remaining IDs matched against the complete 183-node Global inventory: 999469 (Android Studio), 999493 (REV Hardware Client), 999530 (RobotLog & Match Diagnostics), 999574 (FTC communications).

**Published progress through Lot 89: 179/183 (97.8%); four distinct remaining, zero pending publication.** Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 90 — Android Studio for FTC

2026-12-31.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999469 | Android Studio for FTC — interface and workflow | 48,850 | 44,591 | 48,970 | 48,720 |

Translated all 601 nonempty text fragments, preserving 1,301 protected HTML/math tokens exactly, including all 52 H2/H3 headings, five tables, 130 list items, 45 link destinations, 15 embed occurrences and 42 code elements. All seven multiline listings were copied byte-for-byte; other command literals were retained. Numeric-token comparison, inline-boundary review, exact line-break preservation and ZIP integrity checks passed. Preserved project/navigation/refactor/build/deploy workflows, target identity checks, USB and wireless ADB distinctions, Gradle cache/wrapper safety, CSE-08 developer options and diagnostic evidence, CSE-21 platform-tools/PATH/shell/server concepts, and conditional version/device caveats. Technical claims and source links translated as supplied, not independently re-audited. No new browser rendering, live ADB or robot hardware testing. Private rollback/translation backup: `FTC_Atlas_Lot90_Translation_Backup.zip`.

One guarded transaction published Global EN and its matching InfotronX EN body. Independent database readback matched the intended Global English hash, both unchanged Romanian hashes, changed InfotronX English body and unchanged team source hash. No schema, permission, asset or title changes.

**Published progress through Lot 90: 180/183 (98.4%); three distinct remaining, zero pending publication.** Remaining: 999493 REV Hardware Client, 999530 RobotLog & Match Diagnostics, 999574 FTC communications. Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 91 — RobotLog & Match Diagnostics

2026-12-31.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999530 | RobotLog & Match Diagnostics | 54,829 | 51,651 | 55,241 | 55,008 |

Translated all 494 nonempty text fragments, preserving 1,149 protected HTML/math tokens exactly, including all 64 H2/H3 headings, ten tables, 40 list items, 48 link destinations, five embed occurrences and 19 inline code elements. Four multiline code/log examples retained their original commands and log output; only the Romanian explanatory first lines of three were translated. Numeric-token comparison, inline-boundary review, exact line-break preservation and ZIP integrity checks passed. Preserved exception logging, first-fault provenance, synthetic event sequencing and time quantization, DS/RC clock limitations, CSE-10 boot/process/service/crash/ANR distinctions, CSE-19 server lifecycle and bind diagnostics, CSE-22 Logcat and exception-chain interpretation, CSE-31 controlled recovery, CSE-33 public case studies and RCA limitations. Technical claims, version conditions and source links translated as supplied, not independently re-audited. No new browser rendering, live ADB or robot hardware testing. Private rollback/translation backup: `FTC_Atlas_Lot91_Translation_Backup.zip`.

One guarded transaction published Global EN and its matching InfotronX EN body. Independent database readback matched the intended Global English hash, both unchanged Romanian hashes, changed InfotronX English body and unchanged team source hash. No schema, permission, asset or title changes.

**Published progress through Lot 91: 181/183 (98.9%); two distinct remaining, zero pending publication.** Remaining: 999493 REV Hardware Client, 999574 FTC communications. Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 92 — FTC Communications

2026-12-31.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999574 | FTC Communications — Wi-Fi, ping, disconnections and diagnostics | 59,044 | 57,292 | 59,398 | 59,246 |

Translated all 451 nonempty text fragments, preserving 984 protected HTML/math tokens exactly, including all 61 H2/H3 headings, seven tables, 23 list items, 54 link destinations, two embed occurrences and 18 inline code elements. Numerical-token comparison, inline-boundary review, exact line-break preservation and ZIP integrity checks passed. Preserved distinctions among local loop time, data age and round-trip ping; the synthetic sample-sequence and missing-data examples; CSE-16 IP/ARP/DHCP/TCP/UDP/HTTP/WebSocket concepts; CSE-17 documented access-point configuration and recovery; CSE-18 band/channel/RTT/jitter/loss metrics; CSE-20 controlled diagnostic methodology; and CSE-32 communication recovery across Wi-Fi, RS485 and I2C. Existing version-specific technical claims, source links and reset procedures were translated as supplied, not independently re-audited. No new browser rendering, network scans, radio measurements, resets or physical robot testing. Private rollback/translation backup: `FTC_Atlas_Lot92_Translation_Backup.zip`.

One guarded transaction published Global EN and its matching InfotronX EN body. Independent database readback matched the intended Global English hash, both unchanged Romanian hashes, changed InfotronX English body and unchanged team source hash. No schema, permission, asset or title changes.

**Published progress through Lot 92: 182/183 (99.5%); one distinct remaining, zero pending publication.** Remaining: 999493 REV Hardware Client. Full-site semantic parity, auxiliary content and Future Ideas remain separate work.


## Lot 93 — REV Hardware Client

2026-12-31.

| Global ID | Lesson | RO characters | Previous Global EN | New Global EN | New InfotronX EN |
| --- | --- | ---: | ---: | ---: | ---: |
| 999493 | REV Hardware Client — firmware, logs, backup and diagnostics | 86,359 | 85,698 | 85,267 | 85,113 |

Translated all 706 nonempty text fragments, preserving 1,748 protected HTML/math tokens exactly, 92 H2/H3 headings (22 H2, 70 H3), 17 tables, 60 list items, 58 links, five embeds and three code elements, including two multiline preformatted listings. Localized one human-readable annotation in a listing without changing the command syntax. Numerical tokens, exact line-break count, inline boundaries and ZIP integrity checked. Preserved distinctions between RHC1/RHC2, DUO/ION, OS/firmware, and verified backups versus tested restorations. Existing technical claims, version references and links translated as supplied, not independently re-audited. No new browser rendering, live ADB or physical hardware testing. Private rollback/translation backup: `FTC_Atlas_Lot93_Translation_Backup.zip`.

One guarded transaction published Global EN and matching InfotronX EN. Independent readback matched the intended Global English hash, both unchanged Romanian hashes, changed InfotronX English body and unchanged team source hash. No schema, permission, asset or title changes.

**Published editorial-revision coverage through Lot 93: 183/183 (100%); zero remaining, zero pending publication.**

### End-of-phase roster verification

- Live Global inventory: 183 distinct nodes; no unexpected, duplicate or absent IDs. All 183 have nonempty Global English bodies, corresponding nonempty InfotronX English bodies and a populated team English source hash (presence check, not a new equivalence proof).
- Coverage reconciliation: 152 unique IDs in locally retained Lot 40–93 backups + 32 earlier reviewed IDs − one overlap (999695) = 183. All 152 locally available pairs of post-revision Global EN hashes and original Global RO hashes matched the current database, with zero drift. The other 31 IDs are supported by earlier recorded editorial work and live presence, not a new comparison with unavailable historical hash snapshots.
- Current Global lesson-body totals: 2,313,300 RO and 2,335,205 EN characters, including markup.

This closes the lesson-body editorial-revision phase, not a claim of exhaustive semantic correctness, site-wide UI/auxiliary translation parity, rendered-math validity or technical/hardware revalidation. Future Ideas remain separate: audit-first mathematics/physics notation and progressive theory, interdisciplinary engineering philosophy, cross-linked canonical concepts, library documentation and public SEO/private team protection.

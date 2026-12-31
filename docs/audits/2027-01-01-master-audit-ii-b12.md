# Master Audit II · B12 — motors, encoders and shooter engineering

1 January 2027. **Published; scoped editorial and public desktop reader pass, full acceptance remains open.** Three parallel agents plus coordinator; guarded update of Global and exact source-linked InfotronX copies. No ZIP backup as requested.

## Scope and evidence

| Global | InfotronX source-linked node | Editorial scope | New keys | KaTeX RO / EN |
| --- | ---: | --- | ---: | ---: |
| 999473 | 17 | FTC DC motor API: logical direction, modes, command/readback vs motion, current and safe stop. | 35 | 12 / 12 |
| 999485 | 29 | Encoder count/shaft conventions, signed displacement, velocity-window quantization, resolution and SDK range. | 26 | 33 / 33 |
| 999488 | 32 | FTC motor velocity control ownership and source-scoped mode/API semantics. | 24 | 8 / 8 |
| 999506 | 51 | Two independent contact velocities, translation and spin inverse, ratio and shared shaft coupling. | 14 | 7 / 7 |
| 999507 | 53 | Flywheel characterization model, static/dynamic fit, excitation, timestamps and validation. | 15 | 15 / 15 |
| 999508 | 54 | Recovery measurement and first-order response model, band entry and confirmation, observation windows. | 16 | 8 / 8 |
| 999509 | 55 | READY tolerance/hold/hysteresis, shared predicate, sampling, freshness and measurement limits. | 14 | 18 / 18 |
| 999510 | 56 | Shot timing finite-state structure, bounded queue, nonblocking cadence, deadline and event provenance. | 16 | 23 / 23 |
| 999520 | 66 | Geometric interference, contact compliance, dynamic gap, contact duration and mechanical experiments. | 13 | 23 / 23 |
| 999521 | 67 | Flywheel rotational inertia, energy drop, torque, angular impulse and reflected inertia. | 17 | 50 / 50 |
| 999680 | 225 | Brushed DC motor magnetic torque, dipole, commutation and rotational energy. | 13 | 21 / 21 |
| 999682 | 227 | Coupled electrical–mechanical model, state matrices, Laplace transfer functions, poles and order reduction. | 17 | 88 / 88 |
| 999683 | 228 | Oriented magnetic flux, inductance, Faraday sign, RL dynamics, back EMF and ideal conversion identity. | 14 | 37 / 37 |
| 999689 | 234 | FTCLib 2.1.1 PIDFController actual state, period, setter order, integration bounds and output contract. | 7 | 25 / 25 |

- 14 newly scoped Global nodes (both RO and EN), 14 exact InfotronX source-linked rows; 241 new stable headings, 785 cumulative. 60,696 words across final 28 language bodies, including preserved material, not a new-word count.
- Existing code/media/interactive embeds and underlying link destinations preserved. No new unsolved exercises; original explanations and optional learning resource links preserved, prior explicit verification prompts made into worked explanations where applicable. No graph changes, new nodes, code/media alterations, RLS or permission changes.
- 736/736 strict KaTeX 0.19.1 expressions, identical paired formula sequences after decimal normalization and one localized shots/s label. 81 exact target pairs: 48 prior destinations independently verified in both live languages, 33 intra-lot. Strict HTML stack, unique bilingual anchors, embed order and link parity passed.
- 250 numerical/logic assertions passed: agents 55 motor/API, 50 motor physics, 87 flywheel; coordinator 58 compliance, geometric effects, sampled READY, cadence, deadline and event examples. The gate replay is a logical mirror, not execution of Java; all example data hypothetical.
- Source review: FTC FIRST motor modes, encoders and PIDF; REV encoder specs and shooter prototype; FTCLib PIDFController source at exact v2.1.1; OpenRC-Turbo source commit 63035e7b37b2b27e9516538a7f35649fb6105f34 and RobotCore 11.1.0/11.0.0 contract docs, OpenStax University Physics, WPILib feedforward, Oracle nanoTime, Road Runner Actions, NIST blocked experiments. SDK 12.0.0 Hardware/Gamepad Javadoc and UMich CTMS direct URLs not retrieved; retained with caveats; implementation-specific assertions are expressly scoped to checked versions, not unverified firmware. Original code snippets inspected where relevant (READY, ShotCoordinator, compression helper, motor API), no Java compile, simulator or hardware validation.
- Transaction preview exact and independent readback matched 56 body hashes and 42 source-current/source snapshot/source hash checks across 14 rows. No new ZIP or backup artifact.
- Desktop public guest browser: all 14 nodes in both language versions displayed matching heading counts and 368 formulas per language, zero KaTeX errors. Exact keyboard link navigation confirmed flywheel physics→mechanical compression→dual contact model in both RO and EN, four actual activations with exact heading focus; language toggle preserved deep link and EN restored. Not all 81 target links clicked.

## Progress and next step

46/183 distinct nodes now have scoped Master Audit II editorial passes (32 before B12, 14 new); 0/183 closed under complete acceptance standard. 785 stable section keys. B13 parallel lanes underway: power/current/hardware/ESD, runtime and data validity, mechanism states/beam break/homing, with coordinator runtime safety, calibration and alternative control. Private/authenticated Team, mobile/pointer, auxiliary resource and physical/runtime verification remain open; complete broader cross-site acceptance before closing the Goal.

# FTC reference configuration — worksheet

Generic CSE-15 template. Enter verified values only; use “unknown”, “not covered” or “not performed” where appropriate. Do not include passwords, tokens, signing keys or private logs in the public copy.

## Identity and scope

- Baseline ID:
- Date, time and time zone:
- Product/model and internal identifier:
- Operator/reviewer:
- Purpose of the test:
- Functions verified:
- Functions not verified:
- Changes from the previous baseline:

## Source and build

- Environment: Android Studio / Blocks / OnBot Java:
- Repository and full commit:
- Tag and resolved commit:
- Working-tree state (modified/untracked/clean; relevant ignored files):
- FTC SDK release:
- Build tools/JDK/Gradle wrapper and the files defining them:
- Libraries and resolved versions:
- Build identifier reported by the application:
- Retained APK, provenance and SHA-256:
- Build method:
- Confirmed installation method and target:

## Version matrix

| Component | Product/module | Version | Source of value | Verification date |
| --- | --- | --- | --- | --- |
| Control Hub OS | | unknown | | |
| Driver Hub OS | | unknown | | |
| Hub firmware | each module separately | unknown | | |
| Robot Controller | | unknown | | |
| Driver Station | | unknown | | |
| FTC SDK | | unknown | | |
| RHC1/RHC2 | generation + build + channel | unknown | | |
| Dashboard | | unknown | | |
| Panels | if present; exact variant | unknown | | |
| Other libraries | | unknown | | |

## Files and backup coverage

| Category | File/archive | Export method | Integrity checked | Supported restoration | Limitations |
| --- | --- | --- | --- | --- | --- |
| Active hardware configuration | | | not performed | | |
| Android Studio project | | Git + other required resources | not performed | | |
| Blocks / OnBot Java | if present | | not performed | | |
| Team APK | | | not performed | | |
| RC/DS logs | | | not performed | not restored as control state | |
| Calibrations / models / assets | | | not performed | | |
| Peripheral profiles | model + version | | not performed | | |

- Archive opens and CRC verification:
- Expected/present/missing file list:
- Archive SHA-256 and manifest location:
- Independent copy and readback verification:
- Categories not covered:
- Sensitive data stored separately:
- Offline availability verified on the service computer:

## Robot configuration

- Active hardware file:
- Module / port / name mapping:
- Topology and hardware revision:
- Calibrations and units:
- Network settings required for recovery (without password):
- Private location of access instructions:
- Runtime settings requiring explicit export:

## Recovery plan

- Event justifying rollback:
- Current state saved before restoration:
- Components to restore:
- Official procedure for the product and version:
- Data that may be overwritten:
- Compatibility conditions:
- Step order:
- Power and mechanical preparation:
- Stop/escalation condition:
- Functions verified after recovery:

## Evidence and acceptance

| Test | Conditions | Expected | Observed | Evidence | Status |
| --- | --- | --- | --- | --- | --- |
| Version readout | | | | | not performed |
| Active configuration | | | | | not performed |
| RC/DS communication | | | | | not performed |
| Intended function | | | | | not performed |
| Restoration to a suitable target | | | | | not performed |

- Backup integrity: unchecked / checked:
- Restoration: not performed / performed, conditions:
- Functional validation: not performed / partial / exact coverage:
- Remaining issues:
- Decision on use, with limitations:

A tag or hash does not certify operation. A valid archive does not prove restoration compatibility. Keep each level of evidence separate.

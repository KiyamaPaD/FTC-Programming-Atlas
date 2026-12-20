# Stable workspace language defaults and FIRST update archive

The shared v2 language resolver defaults to English independently of browser locale and legacy v1 preferences. InfotronX (ftc-main, team 1, infotronx-19119) defaults to Romanian. Manual choices are stored per workspace, keeping Global and other teams independent. All three language consumers use one resolver. EN precedes RO in the selector. Workspace changes reconcile the language once; delayed authenticated context loading does not repeatedly change the locale. Private deep-link login keeps its destination context; unavailable team contexts persist a stable Global section.

The main UI translation registry previously loaded only the first 1000 rows and missed newer entities. Metadata now loads in ordered pages; full lesson bodies remain lazy, including editor requests. Study and autonomy pages use the same language preference and have a language selector; existing untranslated study content is part of the pending parity work.

FIRST Announcements contains 15 historical entries: TU00 plus TU01–TU14. Entries have manually written equivalent Romanian/English summaries, original publication dates, and season-specific archive links. TU14 is pinned as the latest edition verified on 20 December 2026. TU11 and TU13 explicitly contain no manual changes. TU00 retains its PDF publication date and mentions the later v2 index revision. The season-specific PDFs were opened and reviewed; several season-neutral links returned old DECODE files, so they were not used.

Sources: https://ftc-resources.firstinspires.org/ftc/archive/2027/game and its tu-00 through tu-14 documents. These short summaries are navigation aids, not substitute rule interpretations. Current consolidated manual and official Q&A remain authoritative.

The 183 existing Global English bodies were not overwritten. A structural screening found substantial parity gaps; exact counts are in parity-screening.json. Offline machine translation drafts were rejected after producing incorrect engineering terms, changed numbers and hallucinated prose. They are not committed or published. Complete semantic parity and full study-content localization are pending editorial translation. No claim of full EN/RO equivalence is made by this release.

Validation: 172 repository tests and v163 release/mobile build checks. The announcement migration passed a rollback dry run before application. Existing private table policies, team content, read markers and InfotronX Romanian documentation are unchanged.

Live review confirmed v162 English default, English announcements for all 15 entries, EN/RO selector order and manual Romanian preference surviving navigation without a lang query. EN was restored after the test. A follow-up removes summary duplication in announcement bodies and supplies missing navigation/accessibility labels; runtime v163.

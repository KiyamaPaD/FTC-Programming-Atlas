# PR / FR foundation - Romanian edition

The user's PR/FR brief is implemented as 14 original Global lessons: six PR, four FR, and four separate department journals. English titles are supplied for navigation; English lesson bodies and English working templates are the next editorial stage. Romanian is intentionally published first. This is a foundation, not a claim that every PR, legal or fundraising topic is exhausted.

| Key | Topic |
| --- | --- |
| pr01 | Roles, calendar and department coordination |
| pr02 | Internal notebook versus judged portfolio, criteria and evidence |
| pr03 | Conversations, diction, Romanian pronunciation, presentations |
| pr04 | Design, tools, graphics tablets, pit/shirts/stickers and print handoff |
| pr05 | Photo/video capture, editing, captions and export |
| pr06 | Relevant hashtags, trends, respectful memes and measured outreach |
| fr01 | Needs, sponsor research and collaboration forms |
| fr02 | Calls, professional hours, email, objections and stopping contact |
| fr03 | Excel CRM, status, follow-up, cash versus in-kind and obligations |
| fr04 | Agreements, clauses, authorized signatories and reporting |
| jprog | Programming journal |
| jcad | CAD/mechanics journal |
| jpr | PR journal |
| jfr | FR journal |

## Working resources

`downloads/pr-fr/FTC-Atlas-Kit-PR-FR-RO.zip` contains a blank Excel CRM, four journal templates, a design brief, a collaboration discussion sheet, an original editable page-layout SVG/PNG and a standalone call/email script. Real sponsor contact data is not included. No email, call or sponsor outreach was sent as part of this publication.

The CRM has 200 prepared rows per register, 13 status choices, filterable tables, frozen identifiers, editable cash fields in RON, and live status/next-action calculations. Monetary fields are not treated as in-kind totals. Extensions must update the table, validation and formula ranges together. Font/style, formula and worksheet-order checks passed. Live tests changed an input to a due follow-up, then a stop-contact status and restored the blank template. No desktop Excel compatibility certification is claimed.

## Sources and editorial limits

FIRST Awards TU06 and current season resources were checked on 19 December 2026. Season-specific rules are identified as such; example portfolio page allocations and call windows are editorial suggestions. Pronunciation is sourced to DOOM3. Romanian sponsorship basics cite the official consolidated Law 32/1994; no universal tax percentage, ready-to-sign contract or unreviewed tax benefit is offered. TikTok guidance points to current discovery tools and does not promise hashtag reach. Tool functions are based on the official Lightshot, Adobe, Canva and Blackmagic documentation. Original teaching text, templates and page illustration were authored for Atlas.

## Build

1. Copy `scripts/pr-fr/build_crm.mjs` into a temporary working directory with access to the primary-runtime artifact-tool dependency. Set `ATLAS_PR_FR_OUTPUT` to an absolute output directory and run with the primary-runtime Node binary. Apply the spreadsheet formatter/checks documented in the authoring environment.
2. Set the same `ATLAS_PR_FR_OUTPUT` and run `python scripts/pr-fr/prepare_publication.py`. It rebuilds the Romanian HTML sources and package, using Inkscape for the original SVG preview.
3. Review the generated additive SQL migration before applying it. Database-generated identifiers are resolved at runtime. A complete rollback dry run passed before publishing. Do not rerun an already applied migration; its duplicate checks deliberately stop accidental duplication.

Next: English body translation, keeping the Romanian pronunciation section clearly marked as language-specific and Romanian contract guidance explicitly jurisdiction-specific.

## Extensie pentru materiale fizice

PR07 completează lecția de design cu bannere, afișe, roll-up-uri, spider, vectorizare, dimensiuni fizice și QR pentru print. Include un [mini-kit separat](../../downloads/pr-fr/print/FTC-Atlas-Print-PR-RO.zip), fără modificarea kitului inițial. Lotul are acum 15 lecții RO de tradus în EN. Generare: `build_print_kit.py` și `extend_print_curriculum.py`; publicarea incrementală are propria migrare și propria verificare a lecției de bază.

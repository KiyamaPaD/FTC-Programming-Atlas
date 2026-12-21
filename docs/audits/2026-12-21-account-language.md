# Account language and team bilingual editing (v165 candidate)

Global and other Team Atlas workspaces default to English; InfotronX defaults to Romanian. Explicit language selection is stored per authenticated account and workspace in Supabase Auth user metadata (not authorization data). Guest preferences remain local. The English node editor writes only the EN translation. Existing translated English documents remain visible with a stale-source notice. The source-version hash is not a semantic translation review.

Database verification, 2026-12-21: InfotronX 183/183 seeded EN bodies, 443 EN snippet titles, 152 EN media titles. Exact Romanian source and remapped embeds were verified in a rollback transaction before publication. Eleven complete English lesson translations were applied during the previous session. The remaining shorter English texts, study-lab prose, team roadmap/taxonomy and other UI strings still require editorial parity work. No full semantic parity claim.

The seed in scripts/seed-infotronx-en-20261221.sql is a guarded, point-in-time operational script for the verified 183 records. It preserves prior nonempty EN text. Do not apply to a different dataset without reviewing a fresh dry run. The asset metadata migration is already applied to the live database. Existing project permissions are unchanged.

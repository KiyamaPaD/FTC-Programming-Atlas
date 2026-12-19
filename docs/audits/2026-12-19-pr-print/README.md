# PR physical print extension - 19 December 2026

The existing design lesson (999767) covered print and QR only briefly. Added one dedicated Romanian lesson, PR07, rather than duplicate the general design introduction. It covers flexible/mesh banners, roll-up, X-banner, spider/pop-up walls, textile frames, posters, physical sizes, assembled footprint, transport, composition density, vector/raster and trace workflows, effective ppi and scaling, QR quiet zones and destination control, and printer handoff.

Examples distinguish visible graphic size from overall structure/footprint. Product dimensions are dated catalogue examples, not standards or purchase recommendations. A 3x3 pop-up label is not assumed to mean metres. Paper formats and commercial examples link to primary Adobe, Pixartprinting and HelloPrint sources; tracing links to Adobe and the Inkscape manual; QR geometry links to DENSO WAVE.

Original editable A3 (297x420 mm) and roll-up (850x2000 mm) SVG composition grids, a normalized preview, production brief and ZIP are in `downloads/pr-fr/print/`. Neither grid contains bleed, cassette allowance, holes, seams or supplier certification. QR zones are explicitly placeholders; no working QR or physical scan test is claimed. SVG physical dimensions/viewBoxes and worked ppi/QR arithmetic were checked. Preview and rendered A3 inspected visually. No third-party artwork copied.

The additive data migration inserts one new node and its media, adds an English navigation title, and appends one continuation link to the existing RO design lesson under a before-hash guard. Existing English bodies remain unchanged. The English content queue now includes 15 PR/FR lessons. Generation is separate from the frozen initial PR/FR batch: run `build_print_kit.py`, `extend_print_curriculum.py`, then `prepare_print_migration.py` with `ATLAS_PRINT_BEFORE` pointing to a fresh DB snapshot. Initial migrations must not be rerun against published data.

## Publication evidence

Source commit `f7d8dd3780fb3d1c3e08fe6d62464184204e1cc5`; applied migration `pr_print_banners_posters_vectorization_qr_ro`. New public node 999779, preview media 553. Exact post-read comparison verified the complete new lesson and the existing design lesson's appended link. Hashes are recorded in `published-hashes.json`; public asset byte checks in `live-assets.json`.

Browser verified the Romanian heading, both specification tables, the download links, resolved placeholders and loaded 1200-pixel preview. No horizontal document overflow on the inspected viewport. This is a digital layout/resource check, not a physical print or QR scan validation.

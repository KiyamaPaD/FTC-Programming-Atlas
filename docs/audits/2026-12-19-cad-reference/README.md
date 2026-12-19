# CAD/mechanics deliverable closure - 19 December 2026

The two scoped gaps from the CAD inventory are addressed without adding lessons:

- Five original diagrams, each with separate Romanian and English artwork, integrated into nodes 999726, 999727, 999728, 999732 and 999733. The field diagram illustrates a one-axis clearance calculation and explicitly is not official BIOBUZZ geometry. Actual top-view resources remain linked from DCS Robotics and FIRST.
- Original downloadable reference package integrated into nodes 999712, 999714 and 999716: editable FreeCAD plate/spacer, static four-solid layout, STEP, STL, DXF, bilingual nominal PDF/SVG/PNG drawing, BOM, RO/EN instructions, generation source, validation reports and SHA-256 manifest. The model implements the existing 60 x 28 x 4 mm reference; the separate 80 x 40 mm introductory example remains independent.

## Verification

FreeCAD 1.0 produced fully constrained sketches and regenerated Pitch 32 -> 48 -> 32 mm; the saved native plate reopened successfully. Both STEP parts were reimported and volume checked. Independent CadQuery/OCP parsing confirmed valid STEP solids, dimensions and analytic volumes; ezdxf parsed four outline lines and two correctly located circles. Binary STL parsing confirmed two uses per undirected edge, positive oriented volume and less than 0.3% volume error. The four-solid layout has zero positive-volume pairwise interference. Drawing PNG and rendered PDF were visually inspected.

The native documents are FCStd, not Fusion or SOLIDWORKS native files. The layout has no mates, fasteners or motion model. Material, manufacturing tolerances and fabrication acceptance are unspecified. No hardware manufacture, fit or load testing is claimed. Downloads are public repository-hosted links, not fictitious Supabase bucket attachments; atlas_node_files is unchanged.

The data migration inserts 13 media rows (10 language editions plus three shared bilingual drawing previews), with English title/caption translations, and updates 8 RO + 8 EN documents. Generated media IDs are captured dynamically. All 16 document mutations have before-hash guards. The complete SQL transaction passed a rollback dry run before publication. Archived rollback contains the original public documents; it must only be used after checking that no subsequent editor changes would be overwritten.

Source and SVG generation: `scripts/cad/`. Public files: `downloads/cad-mechanical/reference-v1/` and `downloads/cad-mechanical/FTC-Atlas-CAD-Reference-v1.zip`. Original illustrations: `img/tutorials/cad-mechanical/`. Geometry and artwork are CC0-1.0. No third-party image was republished.

## Publication evidence

Published commit `7f6dd31dddf867d929ca582203248c345a8f8195`, Netlify production deploy `6b26588a49d73c81a648ece4` ready; GitHub Actions run `50474859135` succeeded. Applied Supabase migration `cad_reference_and_localized_mechanical_visuals`. Post-read comparison matched all 16 intended documents exactly after generated media-ID substitution; see `published-hashes.json`.

All 32 unique public download/image files returned matching byte content and SHA-256; see `live-assets.json`. ZIP CRC and every internal manifest checksum passed. Browser verified the new crimp diagram in Romanian, switched to English and confirmed the English artwork, then verified the parametric CAD lesson's package links and loaded drawing preview. These inspected pages had no horizontal document overflow and zero `.katex-error` elements. This is representative browser inspection, not an exhaustive mobile or CAD-application interoperability certification.

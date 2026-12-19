# FTC Atlas CAD Reference v1 - Revision A

Original educational reference geometry, CC0-1.0. All dimensions in millimetres.

## Files and dimensions

- `plate-60x28.FCStd`: editable FreeCAD 1.0 source. Parameters spreadsheet, fully constrained rectangular outline, Pad, fully constrained hole sketch, through Pocket. Length 60, Width 28, Thickness 4, Pitch 32, Hole 4.5 mm.
- `spacer-8x8.FCStd`: editable FreeCAD source, concentric constrained circles and Pad. OD 8, bore 4.5, height 8 mm.
- Matching STEP solid and STL mesh exports for each part.
- `static-layout.FCStd` and `.step`: four positioned solids: two plates and two spacers. Lower plate z=0..4, spacers z=4..12, upper plate z=12..16. No motion constraints or fasteners; this is a static reference layout.
- `plate-profile-mm.dxf`: R12 outline with four LINE entities and two CIRCLE entities. Coordinates are millimetres. R12 importers may ask for units: select mm and measure the 60 mm edge.
- `nominal-drawing.pdf`, `.svg`, `.png`: bilingual nominal drawing; do not measure screen or paper scale. Material, manufacturing process and tolerances are deliberately unspecified. This is not a released production drawing.
- `bom.csv`: two original reference parts, quantity two each. No claimed supplier SKU or fastener selection.
- `validation.json`: FreeCAD generation, STEP round-trip and regeneration checks.
- `interop-validation.json`: separate CadQuery/OCP STEP parsing, analytic volumes, STL edge closure/orientation/volume and ezdxf geometry checks.
- `build_reference.py` and `verify_exports.py`: regeneration and neutral-export verification source. They are optional scripts, not macros required to open the models.

## Open and edit

Open the plate FCStd in FreeCAD, expand Parameters and change B4 (Pitch) from 32 mm to 48 mm. Recompute the document. Hole centres move from (14,14)/(46,14) to (6,14)/(54,14), keeping the plate unchanged. Return Pitch to 32 mm for Revision A. Edit B1/B2/B3/B5 for the other parameters; invalid combinations can fail or cut through an edge. Generated exports and the static layout are snapshots and do not update merely because a source file was edited. Regenerate and revise the drawing/BOM together.

The lesson also includes an independent 80 x 40 x 3 mm introductory example. This package implements the later 60 x 28 x 4 mm reference, with a lower-left datum. Its hole coordinates are equivalent to x=-16/+16, y=0 in a centred sketch. It does not claim compatibility with a supplier hole pattern.

Import STEP into Fusion, SOLIDWORKS or Onshape for solid geometry. The FreeCAD feature tree, spreadsheet and assembly mates are not transferred by STEP. No native F3D, SLDPRT or SLDASM is included. Import STL into a slicer as millimetres; confirm 60 x 28 x 4 mm for the plate. A closed mesh is not a validated print profile.

## Rebuild

In the repository: `freecadcmd scripts/cad/build_reference.py`. In the unpacked package: `freecadcmd build_reference.py`. FreeCAD 1.0 command-line runtime was used; Python-module locations in the script are Debian defaults and may need adapting elsewhere. The script writes into the package directory, so preserve your edited source before rebuilding. To run the separate parser: Python 3 with CadQuery 2.7.0 and ezdxf 1.4.5, then `python verify_exports.py`. Exact tool versions used are recorded in the verification report.

## Validation scope

Both part sketches are fully constrained. The 32-to-48 mm pitch revision regenerated successfully and was restored. Each exported part STEP is one valid solid; the layout is four valid solids with zero positive-volume pairwise interference. STL edge counts close and orientation produces positive volume. CAD/mesh/drawing nominal dimensions agree. No load rating, material approval, print, machining, assembled fit or motion simulation was performed. Select material, tolerances, fastening and process for the actual application.

Original assets may be reused and modified under https://creativecommons.org/publicdomain/zero/1.0/ . FreeCAD documentation: https://www.freecad.org/features/ .

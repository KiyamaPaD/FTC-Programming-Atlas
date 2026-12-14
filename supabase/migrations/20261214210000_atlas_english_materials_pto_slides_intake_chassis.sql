-- English localization for industrial materials, gears and PTO, linear slides, intake and chassis.
begin;
do $validate_sources$
begin
 if exists (
  select 1 from (values
   (999728, '276ef3c246c207f1b0a47bd33e206076'),
   (999729, 'bf1fe66f2b2add475db4cba72d71e52f'),
   (999730, 'd66c62c905d2ae38aaea2996b39cfe13'),
   (999731, 'c96d8f7c7b6628972178ec6af16fe33c'),
   (999732, '47bd451ce168765d07b680ed7a12ad43')
  ) as expected(id,hash)
  left join public.atlas_nodes n on n.project_id='ftc-main' and n.id=expected.id
  where md5(n.content) is distinct from expected.hash
 ) then raise exception 'A Romanian source in the materials and mechanisms cohort has changed';
 end if;
end
$validate_sources$;
insert into public.atlas_translations
 (project_id,entity_type,entity_id,field_name,language,value,content_format)
select 'ftc-main','node',translated.id,'content','en',translated.content,'html'
from (values
 (999728, $english$
<h2>Industrial materials and structural manufacturing</h2><p>Select materials and processes from loads, geometry and testing.</p>
<h3>Materials for structures, guides and wiring</h3>
<table><thead><tr><th>Material and form</th><th>Applications</th><th>Drawing information</th></tr></thead><tbody>
<tr><td>Aluminium extrusion, sheet and plate</td><td>Frame rails, channels, sidewalls, custom plates and bent components. Alloy and temper affect machining and forming.</td><td>Exact stock alloy and temper, thickness, orientation, process-dependent bend radius, datum-based dimensions and edge finish.</td></tr>
<tr><td>Structural steel, stainless steel, sheet and shaft stock</td><td>Fasteners, thin loaded components, shafts and wear parts depending on grade. Steel differs from elemental iron; workshop shorthand may call steel “iron”.</td><td>Grade, thickness, corrosion protection, relevant galvanic compatibility and specified treatment.</td></tr>
<tr><td>Copper, brass and bronze</td><td>Copper conductors and documented thermal applications, brass inserts or components, and selected bronze bushings.</td><td>Conductor cross-section and insulation, component alloy family, contact and mating-material compatibility.</td></tr>
<tr><td>Polycarbonate, UHMW-PE, acetal and HDPE</td><td>Guards, ramps and guides. Polycarbonate can provide impact-resistant panels; UHMW and acetal may suit sliding applications.</td><td>Thickness, fastening geometry, load and machining compatibility. Consider mechanical retention for low-adhesion materials.</td></tr>
<tr><td>Plywood, composites and sandwich panels</td><td>Templates, crates, prototypes and reinforcement where process and rules permit.</td><td>Panel type, thickness, orientation and process. Fibre, dust and resin work requires appropriate workshop procedures and protection.</td></tr>
</tbody></table>
<p>For an aluminium sidewall, compare equal mass in a flat plate against a flanged or ribbed section. Consider material distance from the neutral axis for the relevant bending direction. A sheet that resonates like a membrane may have a shape and supports amplifying oscillation. Investigate shortening its unsupported span with a cross-member, moving fasteners or adding a stiffener after checking loads. First establish whether excitation instead comes from a rotor or bearing.</p>
<p>Processes include mechanical cutting and drilling, CNC machining, laser or waterjet cutting, bending, and bolted, riveted or welded joints where the workshop can execute and validate them. MIG/MAG and TIG are arc-welding processes; shielded-electrode welding is another arc process. Resistance spot welding uses electrical resistance and pressure between compatible sheets. Selection depends on material, thickness, access and rules. Obtain training and qualified work for a welded FTC frame. Compare demountable mechanically fastened plates for prototypes. Final dimensions, expansion limits and permitted components must be checked against the Competition Manual and inspection checklist.</p>
<h4>Documentation and related lessons</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/custom-manufacturing/materials-guide.html">GM0 · materials guide</a></li>
<li><a href="https://gm0.org/en/latest/docs/custom-manufacturing/machining.html">GM0 · machining</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · BIOBUZZ manual and updates</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999707">FTC workshop: tools, safety and budget</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999715">Chassis, arm, lift and intake design</a></li>
</ul>
<h3>Comparative sidewall test</h3>
<p>Draw two variants within one envelope: a flat plate and a flanged or ribbed version compatible with workshop equipment. Mark attachments, motor position and test-force location. Weigh both and measure displacement under the same approved load, then measure recovery after unloading. If the requirement concerns lateral contact, an in-plane load alone does not test the relevant stiffness. Preserve the actual robot loading direction.</p>
<p>For an ideal rectangular section, the second moment of area about the centroidal axis parallel to its width is I = b·h³/12. Doubling h in the bending direction, with material and width fixed, multiplies I by eight and section mass by two. At equal mass, a flange redistributes material and can change stiffness without that same mass penalty. Real behaviour depends on load direction, fasteners, surface condition, holes and assembly play. Open and closed sections can respond very differently to torsion.</p>
<h3>Manufacturing sheet before ordering</h3>
<ol>
<li>Specify exact material and condition, thickness, drawing revision and first-article validator. Similar-looking stock can change bend behaviour and achievable tolerances.</li>
<li>Discuss internal bend radii, minimum hole sizes, edge distances, tolerances, deburring and datums with the workshop. Include a reference dimension for checking export scale.</li>
<li>Inspect the first article on the unpowered assembly with service tools available. Compare mass, fit, stiffness and screw-head support. Check edges near cables and preserve an inspection photograph.</li>
</ol>
<p>For an exercise, make one ramp in polycarbonate and one in a suitable available engineering material. Hold geometry and loading constant. Observe fastening, object friction and wear marks after the same tests. Explain which property decided the choice and what must be revalidated after a supplier change. Use workshop drawings and process documentation for specialist operations.</p>
<h3>Steel or aluminium brackets; engineering-plastic guides</h3>
<p>Compare mass, displacement under a defined load, manufacturing lead time, operation count and fastener access. A steel bracket may use a smaller section where loads and processing permit. A wider aluminium plate may offer another mass/stiffness combination. For a game-object guide, compare friction and marks after identical passages. Where both materials qualify, availability and replacement effort may decide the competition revision.</p>
<p>Identify contacting material pairs. A bushing, washer and screw have different duties from the surrounding panel. On a two-screw mount, inspect whether the head indents soft sheet or holes change shape after servicing. A properly supported washer distributes load as designed; a mechanical insert can help repeated disassembly. Compare the joint before and after approved cycles and retain observations in final inspection.</p>
<p><a href="https://ftcprogrammingatlas.com/node/999710">Return to the foundation lesson</a></p>
$english$),
 (999729, $english$
<h2>Gears, belt profiles and PTO</h2><p>Identify compatible families and verify reduction and PTO engagement.</p>
<h3>Gear and belt families</h3>
<table><thead><tr><th>Family</th><th>Applications</th><th>Assembly requirements</th></tr></thead><tbody>
<tr><td>Spur and helical gears</td><td>Parallel shafts. Helical engagement progresses along the tooth and generates axial force.</td><td>Module or diametral pitch, pressure angle, centre distance, backlash and helix geometry where relevant.</td></tr>
<tr><td>Bevel gear, worm set, rack and ring gear</td><td>Intersecting axes for matched bevel sets, crossed axes and reduction for worms, rotation-to-translation for racks, or turret/planetary ring applications.</td><td>Matched components, bearing positions, axial loads, travel contact and stopping arrangements. Worm self-locking depends on product and conditions.</td></tr>
<tr><td>Planetary set and simple idler</td><td>A compact gearbox uses sun, planets, ring and carrier. A simple idler redirects an external gear train.</td><td>Identify fixed member, input and output in a planetary set. A simple idler leaves ratio magnitude determined by the input/output tooth counts.</td></tr>
<tr><td>Trapezoidal, curvilinear and double-sided timing belts</td><td>XL/L, T/AT, HTD and Gates PowerGrip GT families have specific profiles. Double-sided belts drive from both faces only where the complete system supports it.</td><td>Pitch, full profile, width, reinforcement, minimum bend radius, flanges and compatibility catalogue. Equal pitch does not establish profile compatibility. For FTC products labelled “GT2 2 mm”, use the matched component SKUs.</td></tr>
<tr><td>Flat, round and friction V-belts</td><td>Conveyors, compliant intakes and friction drives where slip is acceptable.</td><td>Grip, tension, tracking, operating diameter and loaded deviation. Friction belts can slip; inadequately retained timing belts can skip teeth.</td></tr>
</tbody></table>
<p>Using input/output convention, a 3:1 reduction converts 900 rpm input into an ideal 300 rpm output. Estimated output torque multiplies input torque by ratio and efficiency. At 0.40 N·m and efficiency 0.85, output is approximately 1.02 N·m. Two stages of 3:1 and 2:1 multiply both ratios and their respective efficiencies. Select capacity from the actual configuration rather than a tooth-profile photograph. A reversing lift and a soft conveyor impose different requirements.</p>
<h3>PTO: one actuator, two mechanical operating modes</h3>
<p>Power take-off transfers torque to another subsystem, for example from a drivetrain to an allowed mechanism. Designs can use dog clutches, sliding gears or another coupling sized for the duty. Some isolate an output; others deliberately keep multiple outputs active. Draw every output state. Specify engagement geometry, axial alignment, shifting forces, retention and power-loss behaviour. Model disengaged, transition and confirmed-engaged states.</p>
<p>For a two-ratio teaching assembly, begin unloaded and stop in a controlled manner before changing mode as required by its design. Confirmation senses the coupling mechanism's position. A servo command does not prove tooth engagement. Record sensor placement, interlocks, switching conditions and recovery from intermediate engagement. Check the current Competition Manual for actuators, limits and permitted operation. A gearbox fitting a motor still requires load, duty-cycle and backlash verification.</p>
<h4>Reference image</h4>
<div data-atlas-embed="media" data-atlas-id="516"></div>
<h4>Documentation and related lessons</h4><ul>
<li><a href="https://www.gates.com/content/dam/gates/home/knowledge-center/resource-library/operating-manuals/preventive-maintenance-manual-en.pdf">Gates · identifying belt profiles</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/gears.html">GM0 · gears</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html">GM0 · belts</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · BIOBUZZ manual and updates</a></li>
<li><a href="https://creativecommons.org/licenses/by-nc/2.0/">Game Manual 0 image license</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999714">CAD assemblies: mates, travel and interference</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999711">goBILDA, REV DUO and FTC mechanical components</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999521">Flywheel Physics: inertia, energy and ball force</a></li>
</ul>
<h3>Transmission interface sheet</h3>
<p>Draw motor, internal gearbox, shaft, external stage and mechanism in order. Record ratio, direction and calculation shaft at each stage. If motor data already describes gearbox-output speed, feed that directly into the external-stage calculation without dividing by the internal ratio again. For a conventional spur gear, pitch diameter is m·z. Module-1 gears with 20 and 40 teeth have 20 and 40 mm pitch diameters and a nominal 30 mm centre distance for a standard unshifted pair. Compatibility also includes pressure angle and profile. Use the manufacturer drawing for installation adjustment.</p>
<p>For belts record pitch, profile, width, tooth count, length, centre distance and lateral retention. For bevel gears record matched pair, axis orientation and mounting distances. For chain record pitch, alignment and connecting-link retention. Measure reversal play throughout. With power isolated and components supported, mark input/output references and gently reverse applied torque under the workshop procedure. Locate motion before it reaches the output. Play at one joint differs from centre-distance variation across a flexible frame.</p>
<h3>PTO state table for mechanics and software</h3>
<p>Create a matrix of engagement command, confirmed state, powered actuator and authorized output. In the disengaged state, isolate the secondary output according to the design. During transition, remove torque transfer using the designed procedure; elapsed time alone is not confirmation. The engaged state needs observable evidence. In an approved guarded bench test, stop the coupling short of its intended position and confirm that it remains in transition and output activation stays blocked.</p>
<p>Measure coupling axial play, engagement depth and obstacle clearance. If engagement cannot occur under the present load, define a documented unloading state. Hand over initial state, switching sequence, sensor, power-loss action and recovery steps. Check final envelope and removal without disturbing central chassis datums.</p>
<p><strong>Replication exercise.</strong> Give a teammate pulley specifications and a route photograph. Ask them to identify the driver, calculate ratio and show the tension adjustment. Add a reference arrow if direction depends on viewing side. After changing a stage, verify both speed and direction. Equal tooth count does not guarantee equal shaft interface or occupied width.</p>
<p><a href="https://ftcprogrammingatlas.com/node/999713">Return to the foundation lesson</a></p>
$english$),
 (999730, $english$
<h2>FTC linear slides: MiSUMI, Viper, string and belt</h2><p>Compare guides, reconstruct the drive route and inspect the lift in both directions.</p>
<h3>MiSUMI, REV and Viper: select guidance, then actuation</h3>
<p>The guide carries loads and defines direction. String, belt or lead screw generates movement. Select these functions separately. Telescopic drawer slides have specific travel and mounting regions; linear rails and carriages have load, play and moment ratings dependent on block and orientation. MiSUMI supplies many families, so identify the exact model. FTC lifts may use spaced drawer slides, REV extrusion guides, goBILDA Viper Slides, linear carriages or nested tubes. Model and orientation determine supported loads, extension and fastener clearance.</p>
<p>For two uprights, measure parallelism at bottom, middle and top, testing each side before installing the common cross-member. A member requiring lateral force to align its holes can preload the guides. With an offset load, left/right differences may increase with height. Record both positions and cable access. Provide designed mechanical stops, software limits and homing tied to physical position. Identify what prevents a fall after power loss or a broken drive line. Belts and string transmit force; power-loss retention needs separate validation.</p>
<h3>Continuous rigging and separate cascade lines</h3>
<p>Label the fixed base S0 and moving stages S1, S2 and S3. In the illustrated continuous arrangement, the extension line leaves the spool, passes over the base's upper pulley, travels down to the first stage's lower pulley, then up its upper pulley and onwards according to the selected diagram. The final anchor completes the route. Retraction uses the chosen return routing and a dedicated return line or mechanism as specified. Gravity may help vertically, but a robot tilts and guides can have unequal friction. Identify every pulley as base-fixed or stage-mounted.</p>
<p>In cascade rigging, the main spool line drives the first stage. A separate line anchors to the fixed base, passes over a pulley attached to stage one and anchors to stage two. Repeat the appropriate linkage for additional stages. Each secondary line has its own length and anchors. Name all points and identify shortening segments. First use a representative line with supported stages and no power. Label extension, return and left/right before installing approved material and checking terminations. Synthetic cord may require a specified mechanical termination. Knots and small-radius edges can reduce strength or slip, especially with smooth fibres; validate the actual termination.</p>
<h3>Tensioning, limits and failure modes</h3>
<table><thead><tr><th>Implementation</th><th>Possible advantage</th><th>Measurements before competition</th></tr></thead><tbody>
<tr><td>String with grooved spool or controlled winding</td><td>Low mass and selectable spool diameter; potentially fast motion for a suitable load.</td><td>Stretch, anchor slip, orderly winding, changing effective radius with layers and line tension at reversal.</td></tr>
<tr><td>Loop or clamped-end timing belt</td><td>Defined pitch and repeatability with correct clamps, pulleys and tension. Rated reinforced construction can carry its documented load.</td><td>Tooth compatibility, clamp profile, wrap, flange contact, reversal drag and mount stiffness.</td></tr>
<tr><td>Lead screw or rack and pinion</td><td>Rigid transmission or predictable travel geometry for selected applications. Speed, efficiency and self-locking depend on product and load.</td><td>Backlash, axial load, specified lubrication, alignment, stopped-state retention and end protection.</td></tr>
</tbody></table>
<p>A slotted pulley mount is adjusted and then clamped. An eccentric changes position without a long slot. A screw adjuster moves a mount controllably and may use a locknut. A spring arm can accommodate small variations on the appropriate branch only after geometry and loading are checked. In reversing systems the tight branch can change, so test both directions and travel ends. Excess tension loads bearings, reduces efficiency and may bend plates. Mark the initial position and use the supplier method. Separate extension and return string and inspect crossing loops. For belts check each idler's contact side, centre distance and tooth skipping at reversal.</p>
<p><strong>Why some string lifts are faster.</strong> At 300 rpm with a 12 mm spool radius, line speed is approximately 0.377 m/s. At the same angular speed, a 20-tooth pulley with 2 mm pitch gives 0.200 m/s. In a 1:1 model with equal 0.60 N·m output torque, spool line force is about 50 N and belt force about 94 N. These results follow from effective radii. Changing diameters or ratios can reverse the comparison. For cascade lifts, distinguish line movement, platform movement, losses and branch loads.</p>
<p><strong>Test deliverable.</strong> Begin with unpowered travel and supported stages. Measure positions at 25%, 50%, 75% and near the end, then approach those positions in reverse. Under an approved load, change one factor: rigging, belt or chain configuration, spool, tension or stiffness. Record time, reversal play, noise, wear and pit replacement procedure. Remove visibly damaged, tangled or missing-tooth components from use pending workshop inspection.</p>
<h4>Reference images</h4>
<div data-atlas-embed="media" data-atlas-id="517"></div>
<div data-atlas-embed="media" data-atlas-id="518"></div>
<div data-atlas-embed="media" data-atlas-id="519"></div>
<div data-atlas-embed="media" data-atlas-id="520"></div>
<h4>Documentation and related lessons</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/linear-motion-guide/rigging.html">GM0 · continuous/cascade rigging and tensioning</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/linear-motion-guide/drawer-slides.html">GM0 · telescopic slides and MiSUMI</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/linear-motion-guide/extrusion-slides.html">GM0 · extrusion slides</a></li>
<li><a href="https://www.gobilda.com/4-stage-viper-slide-kit-belt-driven-336mm-slides/">goBILDA · four-stage belt-driven Viper, 336 mm slides</a></li>
<li><a href="https://www.gobilda.com/content/user_manuals/3210-0002-0004_assembly_instructions.min.pdf">goBILDA · string-driven Viper instructions</a></li>
<li><a href="https://www.gobilda.com/content/user_manuals/3210-0004-0004_assembly_instructions.min.pdf">goBILDA · belt-driven Viper instructions, SKU 3210-0004-0004, 240 mm slides</a></li>
<li><a href="https://www.youtube.com/watch?v=TRyI8FNifdA">goBILDA · Viper assembly demonstration</a></li>
<li><a href="https://creativecommons.org/licenses/by-nc/2.0/">Game Manual 0 image license</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999715">Chassis, arm, lift and intake design</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999713">Shafts, bearings, gears, belts and chain</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999711">goBILDA, REV DUO and FTC mechanical components</a></li>
</ul>
<p><strong>Match the manual to the kit.</strong> The linked belt-driven product uses 336 mm slides, while the linked 3210-0004-0004 assembly PDF is for 240 mm slides. These are different variants. Use each as a reference for its identified model and obtain the exact installed kit's instructions before assembly; do not transfer belt lengths, hardware quantities or travel between them.</p>
<h3>Reconstruct routing from line length</h3>
<p>Let y1 and y2 denote absolute vertical stage positions. For a secondary line running from a fixed base up over an S1-mounted pulley and down to an S2 anchor, variable length is approximately 2y1 − y2 while both segments stay on the assumed side of the pulley. Pulley radius and fixed anchor offsets add constants in this model. An inextensible line therefore gives Δy2 ≈ 2Δy1. If S1 rises 100 mm, S2 rises 200 mm relative to the base or 100 mm relative to S1. Confusing relative with absolute height can produce an apparent travel error. Mark both references in photographs. Derive the relation again for the actual topology, particularly with another pulley side or a moving tensioner.</p>
<h3>Commissioning a two-guide lift</h3>
<ol>
<li>With lift secured and power disconnected, measure guide spacing at three heights. Inspect seating faces and repeat after installing the cross-member. Mark the tensioner's initial setting.</li>
<li>Draw routing on a photograph and name every anchor. Film supported manual travel without payload under the workshop procedure. At reversal, inspect slack branches and potential screw contact first.</li>
<li>In the controlled test, record left/right height, motor position, battery voltage and elapsed time at matching locations. Repeat the side difference under approved load. Establish limits on this actual mechanism with the workshop.</li>
<li>Noise at the same physical position regardless of speed suggests inspecting slide geometry, cable contact and flanges. Reversal noise at varying positions suggests inspecting return-line play and tensioner movement.</li>
</ol>
<p><strong>Programming handover.</strong> Supply limit locations, positive direction and encoder-count versus actual-height measurements. Increasing winding diameter from 20 to 24 mm increases line travel per turn by 20%. A linear conversion calibrated at the bottom can misreport upper height. Maintain constant effective radius through design or calibrate at multiple positions and verify both directions. Record tester and revalidation conditions after replacing cord or belt.</p>
<p><a href="https://ftcprogrammingatlas.com/node/999714">Return to the foundation lesson</a></p><p><a href="https://ftcprogrammingatlas.com/node/999729">Gears, belt profiles and PTO</a></p>
$english$),
 (999731, $english$
<h2>Claws, active intakes and sorting</h2><p>Calculate claw opening and test acquisition using a matrix of entries.</p>
<h3>Claw angles, levers and travel-end geometry</h3>
<p>Begin with the game object and three realistic entries: centred, laterally offset and rotated. Draw the claw pivot, approach direction, approved mechanical stop and complete finger envelope. For two ideal symmetric fingers of effective length ℓ sharing an origin, each opened by θ from the symmetry axis, tip separation is 2ℓ sin θ. With ℓ = 45 mm and a desired 70 mm gap, θ = arcsin(70/90) ≈ 51.1° on each side. With separated pivots, include their spacing with the sign appropriate to finger orientation. Measure between actual contact surfaces: finger bodies, pads and object shape change contact.</p>
<p>Torque equals force times perpendicular moment arm. A 20 mm horn with a 25 N linkage force produces 0.50 N·m at 90°, 0.25 N·m at 30° and nearly zero when aligned. Near dead centre, a linkage may have high mechanical advantage in one direction, little useful travel or poor return. A first-class lever places the pivot between effort and load; second-class places load between pivot and effort; third-class places effort between pivot and load. Apply the same geometry to a claw, lifting arm or four-bar linkage. A two-hole horn permits comparison of lever arms; preserve the contact point and inspect every position.</p>
<h3>Active intakes, sorting and guides</h3>
<table><thead><tr><th>Mechanism</th><th>Function</th><th>Checks</th></tr></thead><tbody>
<tr><td>Elastic bands, flexible tubing, foam rollers and boot/kicker paddles</td><td>Conform to object shape and feed a ramp. Some wheels or paddles contact the object over only part of a revolution.</td><td>Offset-entry contact, compression, snagging, consumable replacement and stored tension after stopping.</td></tr>
<tr><td>Gecko, REV or other compliant wheels, grippy solid wheels and opposed rollers</td><td>Contact depends on diameter, hardness, surface and width. Softer wheels can accommodate position variation.</td><td>Wear, loaded deformation, effective diameter and transfer speed. Gecko and Boot Wheel are distinct goBILDA product names with different models and dimensions.</td></tr>
<tr><td>Conveyor, mechanical tube, funnel and small elevator</td><td>Transport by mechanical contact or guidance. Progressive sidewalls can centre an object before detection; tubes can guide round objects.</td><td>Bend clearance, jam points, second-object passage and removal access.</td></tr>
<tr><td>Passive sorter</td><td>Slots, gravity ramps, selective widths, stops or flexible fingers respond to geometry.</td><td>Overlapping size ranges, orientation, entry speed and recoverable rejection.</td></tr>
<tr><td>Active sorter</td><td>Colour/distance sensing combined with gates, servos, diverters, indexed supports or reversing rollers.</td><td>Sensor-to-actuator timing, closely spaced objects, reverse operation and recovery for unknown classification.</td></tr>
</tbody></table>
<p>Calling an intake a “vacuum cleaner” can be a metaphor for rollers pulling an object into a channel. In the linked BIOBUZZ construction section (TU08), R801 restricts pneumatic actuation, vacuum generation and high-speed airflow, with specified exceptions such as manufacturer-sealed closed-air devices. Check the edition applicable to the event. A tube with rollers and ramps is a separate mechanical-transport concept requiring its own rules assessment. For a jam before a gate, film from above and mark first contact. A steeper ramp may centre quickly but slow or turn the object. Compare two ramp angles while retaining width, surface, speed and entry positions. A mapped test is more informative than one successful passage.</p>
<h4>Reference images</h4>
<div data-atlas-embed="media" data-atlas-id="521"></div>
<div data-atlas-embed="media" data-atlas-id="522"></div>
<h4>Documentation and related lessons</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/active-intake/types-of-intakes.html">GM0 · active intake types</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/passive-intake-claw.html">GM0 · claws</a></li>
<li><a href="https://www.gobilda.com/intake-wheels/">goBILDA · intake wheels and Boot Wheel</a></li>
<li><a href="https://www.gobilda.com/gripforce-gecko-wheel-14mm-bore-72mm-diameter-30a-durometer/">goBILDA · GripForce Gecko</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · BIOBUZZ manual and updates</a></li>
<li><a href="https://creativecommons.org/licenses/by-nc/2.0/">Game Manual 0 image license</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999714">CAD assemblies: mates, travel and interference</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999711">goBILDA, REV DUO and FTC mechanical components</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999521">Flywheel Physics: inertia, energy and ball force</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999716">From CAD to the workshop: drawings, BOM and first article</a></li>
</ul>
<h3>Laboratory: nine entries and two revisions</h3>
<p>Set an origin at the intake mouth. Mark centred, 30 mm left and 30 mm right object positions. At each, test −15°, 0° and +15° orientations where meaningful. For a sphere, vary approach direction instead of the object's own orientation. Keep surface, feed depth and motor setting fixed. Define success beforehand: entry into the guide, passage through detection, secure retention and transfer without intervention. Three repeats per condition provide a more useful matrix than a single attempt.</p>
<p>Use one ramp geometry in revision A. In B change only its angle, keeping wheels and settings. Record first contact, jam location, time to sensor and rebound. For weaker left entry, inspect the left guide and roller wear. Swap components only under an approved procedure and observe whether the fault follows the component or frame.</p>
<h3>Calibrate the claw against the object</h3>
<p>Sketch pivots, contact surfaces and near-dead-centre positions. With 45 mm fingers, check adequate open clearance and actual contact as the claw closes. Measure physical angle at three servo commands and repeat under load. If greater pressure ejects the object, contact-face angles may be responsible. A small pad-face change can redirect force inward, but validate on the real object with pinch points protected.</p>
<p>For spring-return grippers, identify the elastic element and opening at which energy is stored. For two servos, compare individually approved operation with combined operation. A horn installed one spline tooth ahead can preload the mechanism at rest. Record neutral position, travel ends, margins and second-object entry behaviour.</p>
<h3>Sorting under uncertainty</h3>
<p>Reserve states for unknown readings and objects too close together. If detection arrives after the decision point, move the sensor or slow that transfer segment and measure again. Passive sorting can remain ambiguous because of object tolerances and approach geometry. Record conditions yielding separation, mechanical configuration, sensor revision and jam recovery. Give teammates both top and side views of the object path.</p>
<p><a href="https://ftcprogrammingatlas.com/node/999715">Return to the foundation lesson</a></p><p><a href="https://ftcprogrammingatlas.com/node/999732">Custom chassis: H-frame, stiffness and vibration</a></p>
$english$),
 (999732, $english$
<h2>Custom chassis: H-frame, stiffness and vibration</h2><p>Design chassis interfaces and measure stiffness, centre of mass and deviations.</p>
<h3>Kit chassis, H-frame and custom structure</h3>
<p>A rectangle with two rails and two cross-members provides clear references for four wheels. An H-shaped frame with a rearward cross-member can leave the intake mouth open. Moving that member changes support positions, torsional stiffness and component volumes. Centre-of-mass effects depend on its mass and everything moved with it. Shifting a 0.40 kg member backward by 120 mm on an 11 kg robot moves total centre of mass back about 4.36 mm with everything else fixed. Battery and lift placement may matter more. Distinguish an H-shaped structural frame from H-drive, a drive configuration.</p>
<p>Begin with the manual's starting envelope and orientation. Reserve wheel, battery, electronics, mechanism and service volumes, then establish reference axes. Check rotor envelopes, tool projection, object paths and bearing support. Before tightening upper structure, measure diagonals and loaded ground clearance. For a vibrating sidewall, identify excitation first: motor, belt, unbalanced wheel or loose joint. A wide thin panel may benefit from a flange, rib, closer attachment or cross-member shortening its span. Preserve compliance where function requires it.</p>
<p><strong>Vibration diagnosis.</strong> Film a wall reference mark from a fixed camera. Compare the same command with the full transmission and an approved isolated-subassembly test. Relate suspected frequencies to speed: 1,500 rpm equals 25 revolutions per second, and twice-per-revolution excitation can appear near 50 Hz. A narrow-band amplitude peak warrants resonance investigation. Inspect fasteners, spacers, alignment and balance using manufacturer procedures. Do not force through vibration by increasing speed. Repeat under the same load and determine whether a revision reduces displacement or merely shifts its frequency.</p>
<h3>Four requirements for the reference drawing</h3>
<p>First locate wheel centres and mounting faces. Add the intake envelope in retracted and extended states. Model the actual battery and its removal path, then close the inspection-state overall envelope. These volumes prevent cross-members occupying an object or connector path. Section every wheel attachment and identify the spacer controlling track width. A custom plate needs specified thickness, material, holes, wrench access and complete bearing support.</p>
<h3>Dynamic load-transfer example</h3>
<p>For a simplified level-ground chassis, vertical load transfer between axles under longitudinal acceleration a is of order m·a·h/L, where h is centre-of-mass height and L wheelbase. With m = 11 kg, a = 1.5 m/s², h = 0.25 m and L = 0.36 m, approximately 11.46 N transfers from front to rear during forward acceleration. Braking reverses it. Flex, rollers and moving payloads alter distribution. Separate static reactions from dynamic test conditions. Use the estimate to identify unloading risks and approved checks below tipping limits.</p>
<p>When comparing stiffness against mass, measure frame deformation with the same method. Mark every corner and apply the approved bench load. A rearward cross-member may preserve the intake opening while an L-shaped plate or gusset provides local reinforcement. Retain drawings and photographs of both configurations. Explain the load path from motor to sidewall and cross-members.</p>
<h3>Conditions for noise and vibration tests</h3>
<p>Record surface, payload, battery condition, rotor revision, fasteners and observed interval. Inspect play and retention without power first. Preserve camera position and wall reference for comparisons. Low-frame-rate video can alias vibration and show a misleading apparent frequency. Quantitative diagnosis requires an appropriate measurement instrument and rotational-speed data.</p>
<p><strong>Handover.</strong> Supply wheel geometry, coordinate frame, usable chassis dimensions, loaded ground clearance, positive directions and moving cable/mechanism zones. Identify service access and motor replacement time. After moving a cross-member or battery, recheck all-wheel contact and any disturbed localization reference. Report centre-of-mass change using the same starting configuration and datum for both measurements.</p>
<h3>Check geometry after disassembly and reassembly</h3>
<p>Measure diagonals between marked references with battery and subsystems in the documented positions. Ask a teammate to remove and reinstall the cross-member from the drawing, then repeat measurements. Changed values indicate a need to inspect locating faces and hole clearance. A correctly oriented corner plate can improve repeated positioning. Where adjustment is intended, define a return reference and mark it in the instructions. Assembly error and load-induced torsion are different observations.</p>
<p>Compare two cable routes to each motor. For a shorter route, check connector access during wheel removal. For a service loop, inspect contact with mecanum rollers or cross-members when the robot tilts. Measure loaded clearance in both variants. Finish with one image showing width, wheelbase, diagonal references and battery access. Ask another student to reproduce the inspection and identify dimensions relevant to programming.</p>
<h4>Documentation</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/drivetrains/index.html">GM0 · drivetrains and chassis</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/design-tradeoffs.html">GM0 · design tradeoffs</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · season resources</a></li>
</ul>
<p><a href="https://ftcprogrammingatlas.com/node/999715">Return to the foundation lesson</a></p><p><a href="https://ftcprogrammingatlas.com/node/999731">Claws, active intakes and sorting</a></p><p><a href="https://ftcprogrammingatlas.com/node/999733">BIOBUZZ field: assembly, tolerances and autonomous testing</a></p>
$english$)

) as translated(id,content)
on conflict (project_id,entity_type,entity_id,field_name,language) do nothing;
with labels(kind,id,node_id,title,copy) as (values
 ('media',516,999729,$english$FTC gear arrangement$english$,$english$Follow the power path from input to output. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',517,999730,$english$Continuous rigging: retraction$english$,$english$Separate the return route from the extension route. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',518,999730,$english$Cascade rigging: extension$english$,$english$Follow the fixed anchor and moving pulley. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',519,999730,$english$Belt-driven lift: FTC 7236$english$,$english$Identify pulleys, guides and base attachment. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',520,999730,$english$String tensioner: FTC 13075$english$,$english$Observe position adjustment and end retention. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',521,999731,$english$Flexible-tube intake$english$,$english$Observe how flexible elements are distributed along the shaft. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',522,999731,$english$Compliant-wheel intake$english$,$english$Compare roller positions and acquisition region. Game Manual 0 · CC BY-NC 2.0.$english$)
)
insert into public.atlas_translations
 (project_id,entity_type,entity_id,field_name,language,value,content_format)
select 'ftc-main',l.kind,l.id,v.field,'en',v.value,'plain'
from labels l cross join lateral (values
 ('title',l.title),(case when l.kind='snippet' then 'description' else 'caption' end,l.copy)
) as v(field,value)
where (l.kind='snippet' and exists (
 select 1 from public.atlas_node_code_snippets s
 where s.project_id='ftc-main' and s.id=l.id and s.node_id=l.node_id
)) or (l.kind='media' and exists (
 select 1 from public.atlas_node_media m
 where m.project_id='ftc-main' and m.id=l.id and m.node_id=l.node_id
))
on conflict (project_id,entity_type,entity_id,field_name,language) do nothing;
commit;

-- English localization for CAD assemblies, mechanisms, manufacturing handover, ties and cable workshop.
begin;
do $validate_sources$
begin
 if exists (
  select 1 from (values
   (999714, 'd51f3349f2c5780560a20c2bb7731627'),
   (999715, 'c3d4a3561f846ad3a993b6315d261557'),
   (999716, '3eb4afd3a0b3dd338d460242e73e89cd'),
   (999726, 'ed9aaa86d3e2a41cebfec57764c3182d'),
   (999727, '291677bd769bad206ff9101134e3c2ec')
  ) as expected(id,hash)
  left join public.atlas_nodes n on n.project_id='ftc-main' and n.id=expected.id
  where md5(n.content) is distinct from expected.hash
 ) then raise exception 'A Romanian source in the assemblies and workshop cohort has changed';
 end if;
end
$validate_sources$;
insert into public.atlas_translations
 (project_id,entity_type,entity_id,field_name,language,value,content_format)
select 'ftc-main','node',translated.id,'content','en',translated.content,'html'
from (values
 (999714, $english$
<h2>CAD assemblies: motion, collisions and access</h2>
<p>A free rigid part has six degrees of freedom: three translations and three rotations. A mate describes permitted relative motion between components. Anchor the chassis at the origin, position components correctly and choose relationships reflecting their mechanical function. Import supplier geometry by exact SKU, confirm dimensions and orientation, and simplify details that do not affect the design checks.</p>
<table><thead><tr><th>Relationship</th><th>Remaining freedom</th><th>Example</th></tr></thead><tbody>
<tr><td>Fastened</td><td>No relative motion.</td><td>A bolted chassis plate represented as rigidly connected.</td></tr>
<tr><td>Revolute</td><td>Rotation about one axis.</td><td>A bearing-supported arm with useful travel limits. The mate axis must match the physical pivot.</td></tr>
<tr><td>Slider</td><td>Translation along one direction.</td><td>A guided lift stage with component-validated minimum and maximum travel.</td></tr>
<tr><td>Cylindrical</td><td>Rotation and translation along the same axis.</td><td>A shaft in a guide where axial sliding is actually permitted. Model retention when axial motion must be prevented.</td></tr>
</tbody></table>
<p>Check the volume swept between positions against neighbouring parts and cables. Inspect intermediate angles and locations of closest approach. Separately check starting envelope, applicable season expansion limits, connector space, tool access and battery or motor removal. An assembly can clear both travel ends and still strike a cross-member halfway through.</p>
<p><strong>Revision calculation.</strong> A nominal 2 mm gap with closing deviations of 0.5 and 0.4 mm leaves 1.1 mm in a worst-case calculation, before flex, play and cables. If the requirement is 1.5 mm minimum, revise geometry or process. Identify the source of each deviation and inspect the physical assembly.</p>
<p><strong>Exercise.</strong> Assemble a bracket, shaft, two bearings, collar and arm. Show an exploded view, both travel ends and an intermediate position. Draw the caliper-jaw and wrench approach. Ask a teammate to identify a collision or inaccessible component using these views.</p>
<p><a href="https://cad.onshape.com/help/Content/Assembly/mates.htm">Onshape · mate types</a> · <a href="https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html">Game Manual 0 · robot modelling</a> · <a href="https://ftcprogrammingatlas.com/node/999716">Release a manufacturing revision</a></p>
<h3>Gallery and demonstrations</h3>
<div data-atlas-embed="media" data-atlas-id="471"></div>
<div data-atlas-embed="media" data-atlas-id="472"></div>
<div data-atlas-embed="media" data-atlas-id="473"></div>
<h3>Build the assembly explicitly from its base</h3>
<p>Start with the reference plate from the CAD lesson. Add a simplified profile with a checked interface. Keep shaft, arm, retention and representative cables as separate components. Name the fixed object representing the robot origin. Orientation must remain understandable to programming: show forward, robot left and the positive direction of measured rotation. If the mechanical datum is 20 mm above the localization reference, record the transformation explicitly.</p>
<p>Reserve shared interfaces for collaborative subassemblies. The arm team receives its pivot axis, mounting faces and permitted occupied space. Chassis designers receive loads and attachment requirements. Simplified models retain the geometry needed to check those interfaces. A wheel may become an envelope cylinder; electronics may become a main body plus connector volumes. Retain the SKU and revision link. When substituting components, update the interface deliberately and inspect dependent designs.</p>
<h3>Assembly relationships in three applications</h3>
<ol>
<li><strong>Onshape.</strong> Insert the agreed component versions. Fix the base and place mate connectors at mechanically meaningful locations. Use Fastened for rigid connections, Revolute for a pivot and Slider for a linear guide. Orient connector axes, set limits from requirements and geometry, and animate one mate to see which components follow.</li>
<li><strong>Fusion.</strong> Organize bodies into components before creating their relationships. Ground the reference component and choose Joint or As-Built Joint for the geometric arrangement. Select motion type and limits. Inspect motion and references when positioning imported components. A rigid body and an articulated component have different roles.</li>
<li><strong>SOLIDWORKS.</strong> Fix the first component or reference stable planes. For a concentric pivot, constrain axial translation while retaining intended rotation. Use an angle-limit relationship documented for the installed version. Identify floating components and unintended sliding when dragging the assembly.</li>
</ol>
<p>Several relationships can redundantly constrain an already fixed bracket and become incompatible after an edit. Diagnose by suppressing one relationship at a time and observing returning freedoms. Motion should match physical possibilities. A model rotating about the wrong axis can falsely appear clear at every simulated position. Measure the axis on model and robot from the same datums.</p>
<h3>Check interference at the beginning, middle and end</h3>
<p>Open a side view for arm-to-profile clearance, a top view for cable access and a pivot section for play, shaft shoulder and spacers. Begin with relevant neighbours, then include all plausible collision sources. Simplified screw threads may produce intended intersections inside mating holes. Document every accepted intersection and its reason. Treat collisions with connectors, cross-members and installation envelopes separately.</p>
<p>Suppose arm clearance is 4 mm when lowered and 5 mm when raised but only 0.7 mm midway. Pivot play permits 0.4 mm approach and cross-member installation error another 0.5 mm in the same direction. If both extremes occur, the projected margin is −0.2 mm before flex. Schedule physical measurement at that position. If real angles differ from CAD, relate the observed view and sensor reference to the assembly geometry.</p>
<p>Cables can initially be represented by a swept volume or simplified envelope. Obtain connector dimensions and disconnecting space from actual components and instructions. Check fully retracted, extended and likely edge-contact positions. A cable contact accepted geometrically might occupy the finger space needed for service. Represent a wrench handle or socket where access is particularly restrictive.</p>
<h3>Two-hour project: support, pivot and limits</h3>
<ol>
<li>Spend ten minutes sketching interfaces: pivot height, shaft size, assembly width, angle limits, cable supports and COTS components. Select two physical inspection dimensions.</li>
<li>Import exact available components and check three drawing dimensions. Wrong units can leave a model visually self-consistent. Comparing with a known dimension catches this before the rest of the design follows it.</li>
<li>Assemble using the chosen software workflow. Drag the model and identify the relationship governing each movement. Isolate the mechanism to verify its single intended freedom, then restore cross-members, battery and connector volumes.</li>
<li>Inspect at least five positions through travel, or use a documented continuous check where available. Sample more closely near the minimum gap. For each angle, identify the measured surface pair and minimum spacing. Apply relevant signed deviations.</li>
<li>Create an exploded view and actual installation sequence. Ask a teammate to explain collar and shaft removal, identifying the first released component. Validate with real parts under the workshop's servicing procedure, beginning without power.</li>
<li>Revise from observations. Record measured differences, responsibility and recheck timing. Give programming the physical limit, validated command limit, sign and zero reference.</li>
</ol>
<p><strong>Diagnosis exercise.</strong> Adding the opposite bearing appears to lock the mechanism. First inspect the two axes. One concentric relationship may preserve rotation; two misoriented connections can position parts unexpectedly. After repairing the mates, inspect physical alignment separately. CAD can show coincident nominal axes while manufacturing and mounting errors misalign the real bearings. Use the same dimensions for both checks.</p>
<h3>Complete case: replacing an installed motor</h3>
<p>The motor is installed before the final cross-member. Once wiring is complete, that member blocks motor extraction. Treat removal as another motion to check. Model the installed position, the point where the shaft leaves its coupling and the approach to the obstruction. Add hand or wrench space. An exploded view with freely separated parts can hide this problem. Show the real sequence and exactly what is loosened.</p>
<p>Compare moving the cross-member, providing an approved service opening or removing a larger module. Record replacement time, affected components and reference faces that may be disturbed. Removing a sensor-support strap can change camera orientation. Re-measure the transform after installation or use a documented locating feature. Explain which integration measurements programming must reconfirm.</p>
<p>A top-down design can derive cross-members and brackets from common planes and axes, preserving interfaces when the envelope changes. Mutual references between subassemblies risk circular dependencies. Centralize important shared references and direct dependencies one way. For replaceable COTS components, maintain the critical envelope interface and exact SKU-linked geometry. Explain what happens to attachment holes when the product code changes.</p>
<h3>Cables, tolerances and tightening sequence</h3>
<p>Section the bearing region. Measure support spacing and the stack between the selected faces. Supports at 28.0 ± 0.2 mm and a stack of 27.7 ± 0.15 mm give minimum axial clearance 27.8 − 27.85 = −0.05 mm and maximum 28.2 − 27.55 = 0.65 mm. Show where both extremes occur. Identify axial load reaction, actual seating faces and adjustments that avoid unintended preload in a component requiring another mounting condition.</p>
<p>Route a representative fixed-side cable and moving-side cable using realistic attachment points. One route may approach a rough edge at full extension; another may become taut near the pivot halfway through travel. Use an appropriate bend-radius envelope and actual connector volume. Photograph matching positions on the robot. Comparing the pictures with CAD reveals missing geometry.</p>
<p><strong>Independent check.</strong> Give a student who did not create the model three views. Ask them to demonstrate motor removal, cable attachment and the measurement required after reconnecting the sensor. If they propose another extraction direction, trace it and assess whether it shortens the procedure. Save measured running clearance and service time. Pass only a reconstructible revision, supported by its files and parts list, to manufacturing.</p>
<h3>Changing a bearing family</h3>
<p>A replacement bearing may retain inside diameter but change outside diameter or width. Compare the reference seating face and axial stack before substitution. Place old and new models together and inspect width, flanges and free shaft rotation after tightening. Recheck wheel position because axial displacement can reduce frame clearance or shift the belt plane. Consult the manufacturer's installation instructions.</p>
<p>Ask the team to identify two dimensions propagated into other subassemblies and update their records. Dependent assemblies receive a revised model only when the relevant version is updated. Recheck the complete robot at important travel positions with neighbouring components represented. Before and after images should use the same plane and direction. Record the new component code, revised stack and inspection result.</p>
<p>In the final inspection view, mark the instrument and contact points used to confirm the physical assembly dimension.</p>
<h3>Sources and working references</h3><ul>
<li><a href="https://cad.onshape.com/help/Content/Assembly/mates.htm">Onshape · mates</a></li>
<li><a href="https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html">GM0 · chassis assembly</a></li>
</ul><h4>Image attribution</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html">Complete CAD drivetrain assembly · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html">Drivetrain module in the model · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
<li><a href="https://www.youtube.com/watch?v=EjxB3MKf9iI">FTC 18225 · CAD workshop on YouTube</a></li>
</ul>
<h3>Control Hub, Expansion Hub and battery mounts</h3>
<p>Official drawings show four M3 clearance mounting holes on both REV Control Hub REV-31-1595 and Expansion Hub REV-31-1153. These housing attachment holes work with a threaded standoff or a nut on the support plate. Select the driver for the purchased screw head: a typical M3 ISO 4762 socket head uses a 2.5 mm hex driver, while a common M3 ISO 7380 button head uses 2 mm. Confirm the exact screw specification. Use each Hub's own hole pattern and a checked 100% template. Select suitable screw length and support, with torque and orientation defined by documentation and workshop procedure. A standoff-mounted plate can keep port markings visible and connectors accessible.</p>
<ol>
<li>Import exact geometry or use the drawing to locate all four hole axes. Check envelope and orientation. Model plugged-in connectors, disconnection space, button, LED, USB and RS485 access as applicable.</li>
<li>A printed support can position electronics and cables. Check stiffness and complete washer support. Keep the manufacturer's ventilation surfaces and spaces clear. Do not use the Hub housing as a chassis cross-member or route battery or lift loads through it.</li>
<li>Check screw heads, long tools and cables through mechanism travel. Secure the harness to a fixed structural member so bending and pulling loads do not reach the connector. Photograph ports and attachment from the same side.</li>
<li>A battery mount needs a base, longitudinal and lateral stops, vertical retention and replacement access. REV publishes the 41-1166 battery-plate drawing. For a printed variant, validate material, layer orientation at anchors, retention for the design load and edge protection. The battery must leave by the planned path without bending its connector. Begin with an envelope mock-up or disconnected battery under the workshop procedure.</li>
<li>With power isolated and chassis supported, check whether battery or electronics can shift in relevant directions. Inspect retention for the documented robot conditions. Photograph stops and disconnect access. List screws, washers, spacers, restraints and service duration in the BOM.</li>
</ol>
<h4>Documentation and related lessons</h4><ul>
<li><a href="https://revrobotics.eu/content/docs/REV-31-1595-UM.pdf#page=34">REV Control Hub · dimensions</a></li>
<li><a href="https://revrobotics.ca/content/docs/REV-31-1153-GS.pdf#page=24">REV Expansion Hub · dimensions</a></li>
<li><a href="https://www.revrobotics.com/content/docs/REV-41-1166-DR.pdf">REV · battery plate 41-1166 drawing</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999711">goBILDA, REV DUO and FTC mechanical components</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999710">Sheet metal, profiles, 3D printing and manufacturing</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999483">FTC hardware wiring and connections</a></li>
</ul>
<h3>Further workshops</h3><ul><li><a href="https://ftcprogrammingatlas.com/node/999730">FTC linear slides: MiSUMI, Viper, string and belt</a></li></ul>
<h3>Competition check</h3><p>Before leaving the pit, validate fasteners, mechanisms and cables on the assembled robot.</p><p><a href="https://ftcprogrammingatlas.com/node/999588">Open the assembly and pit checklist.</a></p>
$english$),
 (999715, $english$
<h2>Chassis, arm, lift and intake: design from requirements</h2>
<p>Express a function as a test: “raise a 0.8 kg load to the required height and lower it under control for ten repetitions.” Separate cycle time, accuracy and success rate. Choose the mechanism from geometry, space and resources, then choose its motor from the operating point.</p>
<table><thead><tr><th>Mechanism</th><th>Checks before assembly</th><th>Useful test</th></tr></thead><tbody>
<tr><td>Chassis</td><td>Diagonals, flatness, wheel position and torsional stiffness. Battery and other heavy parts affect centre of mass.</td><td>Confirm wheel contact and repeatable driving with the complete loaded robot.</td></tr>
<tr><td>Rotating arm</td><td>Worst-angle torque, centre of mass, stops, cables and swept volume.</td><td>Measure end displacement horizontally with and without load. A 0.8 kg payload at 0.30 m alone creates about 2.35 N·m static torque.</td></tr>
<tr><td>Linear lift</td><td>Rail parallelism, overhung loads, stage play, guidance and service access.</td><td>Compare current and speed unloaded and loaded. Binding at one repeatable location calls for a geometry check before tuning.</td></tr>
<tr><td>Intake and guide</td><td>Angled entry, two objects arriving together and load variation. Retain rule-compliant jam-clearing access.</td><td>Record twenty entries from defined positions: successes, duration and each jam type.</td></tr>
<tr><td>Parallelogram and linkages</td><td>Pivot positions, poor mechanical advantage, play and full swept envelope.</td><td>Trace the end effector at several angles. A component can clear both ends and enter the chassis midway.</td></tr>
</tbody></table>
<p><strong>Understanding stability.</strong> Mark the wheel support polygon and project the centre of mass onto the ground. Approaching an edge reduces static margin. Acceleration, braking and contact add dynamic effects, so validate representative loads and trajectories. Compare actual cycle duration at accelerations the drive team can control, rather than evaluating lift speed alone.</p>
<p><strong>Project.</strong> Compare two transmission ratios on one mechanism or two battery positions on one chassis. Hold other geometry fixed. Define criteria first, run the same sequence and document benefits, costs and the resulting decision in Atlas or the engineering record.</p>
<p><a href="https://gm0.org/ro/latest/docs/common-mechanisms/drivetrains/index.html">Game Manual 0 · drivetrains</a> · <a href="https://gm0.org/en/latest/docs/common-mechanisms/linkages.html">Game Manual 0 · linkages</a> · <a href="https://ftcprogrammingatlas.com/node/999712">Model the mechanism in CAD</a></p>
<h3>Gallery and demonstrations</h3>
<div data-atlas-embed="media" data-atlas-id="474"></div>
<div data-atlas-embed="media" data-atlas-id="475"></div>
<div data-atlas-embed="media" data-atlas-id="476"></div>
<h3>Convert match strategy into mechanical requirements</h3>
<p>Begin with a field sequence: drive, acquire, lift, position and return. For every action specify location, permitted game-object dimensions, duration, potential jams and the driver's recovery action. Sketch environmental limits and consult the official season rules before defining envelopes and extensions. Write measurable requirements. “Fast lift” can become a 250 mm stroke repeated ten times with a defined load and team-selected time limit. After prototyping, record final position in two coordinates and the spread across attempts.</p>
<h3>Chassis: the geometry supporting every subsystem</h3>
<p>Replacing a cross-member changes more than mass. It can shift the battery mount, sensor offset and cable route. Reserve volumes for each department and establish shared datums. Before adding every upper assembly, inspect frame diagonals, wheel contact and fastener access. For mecanum, use the manufacturer's wheel-orientation diagram and then check actual movement and motor signs in an approved test.</p>
<p>Plan mass distribution in working configurations. A loaded extended lift can raise and shift the centre of mass compared with its retracted state. On a level stationary robot, its projection inside the support polygon is relevant to static balance. Motion adds inertia, deformation and real contact conditions. Unloading wheels can change odometry and driver response. Use a design approximation first, then establish operating limits through physical validation.</p>
<h3>Arm: torque, geometry and cable route</h3>
<p>Consider a 0.35 m arm carrying 0.60 kg at its end. Horizontally, payload gravity torque is approximately 0.60 × 9.81 × 0.35 = 2.06 N·m. An additional 0.40 kg arm with its centre of mass 0.16 m from the pivot contributes approximately 0.63 N·m. The illustrated static requirement totals about 2.69 N·m. Motor selection also accounts for acceleration, friction, efficiency, current limits and thermal conditions. Use motor data and representative testing to establish sustainable performance.</p>
<p>Draw the rotation sector and crossing cables. Put the robot into a servicing orientation only after supporting assemblies according to workshop procedure. A representative cable reveals required length, fixed anchors and the flexible region. A loop sufficient at the lower end can become taut midway; an oversized loop can enter the transmission. Actual connector and clip positions matter as much as the arm's CAD outline.</p>
<h3>Lift, intake and transfer</h3>
<ul>
<li><strong>Sliding lift.</strong> Both guides must preserve geometry under lateral load. Position bearings and guiding regions as specified. Compare left/right position near the bottom, middle and top. Load-dependent differences call for stiffness and synchronization checks before increasing power.</li>
<li><strong>Drum-driven lift.</strong> At constant radius, one turn winds approximately 2πr. A 12 mm radius gives about 75.4 mm in a simple arrangement. Additional winding layers increase effective radius and alter travel per revolution. Reeving also changes the relationship. Draw the actual route and measure across the whole stroke.</li>
<li><strong>Compliant intake.</strong> Design for the permitted object and entry variation. Test documented lateral positions and orientations. Record compression and observed force. If acquisition works only centrally, an upstream ramp or guide may solve the problem without a speed change.</li>
<li><strong>Transfer.</strong> Show transitions, relative speeds and possible contact between objects. Distinguish entry failure, internal jamming and sensor-detection symptoms. Film one slow controlled passage from the side before drawing conclusions from rapid sequences.</li>
</ul>
<h3>Two-session project: mock-up to decision</h3>
<ol>
<li>Select a simple practice task, such as raising a light object to a measured position. Mark references, obstacles and limits. Define how motion ends at a limit, including stopping the test from the approved operating area.</li>
<li>Build a cardboard or profile envelope mock-up. Film unloaded starting, middle and final positions. Check hand, battery and connector access. For an intake, mark at least three entry directions and two lateral offsets on a grid.</li>
<li>Compare two concepts under identical conditions. For an arm, vary length or pivot position while retaining the load. For a lift, compare guide load paths. Score time, mass, reliability and service, explaining the weights assigned.</li>
<li>Build the approved assembly with suitable limits and guards, beginning with an unpowered inspection. Before activation, mechanical students show programming physical travel, positive direction and sensor limit states.</li>
<li>Record position, load, time and observations for every attempt. Ten repetitions reveal variation under those conditions. If two variables change together, identify a distinct revision and perform a separating test before assigning a cause.</li>
<li>Hand over the assembly and documents, including datum photograph, payload mass, measured command limits and play. Geometry changes require conversion and autonomous/control assumptions to be checked again.</li>
</ol>
<p><strong>Team question.</strong> A lift repeats well unloaded but develops greater left-side error under load. Propose three explanations and a separating observation for each. Frame diagonals can reveal twist; disagreement between a sensor and physical reference can reveal mounting or transmission error; error increasing with height can indicate changing geometry or unequal stage travel. Change one factor and repeat under the same conditions.</p>
<h3>Case study: what “works ten times” means</h3>
<p>Prepare ten acquisition trials. Define success beforehand: for example, the object reaches the sensor zone within an agreed duration, stays there and the robot repeats without mechanical reset. Select two lateral positions and two relevant orientations at each. Distribute trials and record their order. Ten central trials check one condition repeatedly; they do not establish edge-entry performance. Run separate controlled tests for those conditions.</p>
<p>Record the initial arm position, opening, documented battery condition and assembly revision. Describe symptoms before interpreting causes. “The object hits the left guide halfway through” is more useful than “missed.” If roller motion starts late, compare command time, measured speed and physical motion in video. Include a visible synchronization cue and consistent distance references.</p>
<p>Suppose a rigid guide succeeds in eight of ten attempts, with both failures on left entry. A moving guide succeeds in nine but traps one object internally. Evaluate match recovery: immediately retrying entry has a different cost from a ten-second jam. Choose an additional recovery test. Keep weighted decision scores separate from raw observations and do not treat these small samples as universal reliability estimates.</p>
<h3>A four-bar linkage on a bench mock-up</h3>
<p>Two arms arranged as a parallelogram can preserve a moving plate's orientation. Draw pivots in one plane and measure fixed-axis separation and moving-plate pivot separation. Ideal opposite sides have equal lengths. Within its permitted motion branch, the moving plate can retain its orientation relative to the base. Real geometry introduces aligned positions, branch changes or neighbour collisions. Inspect intermediate positions before finalizing lengths.</p>
<p>Use workshop-prepared parts or manufacture a demonstration mock-up by its approved method. Assemble with suitable fasteners and test without power. Mark an angle indicator on the plate and film perpendicular to the linkage plane. Record lower, middle and upper orientation, then repeat with the approved load. Differences can indicate flex, play or asymmetric assembly; relate the measurement to the visible location of deformation.</p>
<p><strong>Driver handover.</strong> Explain the acquisition region, sensor meaning and observable jam state. Test an agreed recovery behaviour. Record situations requiring a stop. Practise in an authorized area, confirm season restrictions and retain actual cycle times with their conditions. Geometry changes may require driver instructions to be revised. Document rapid replacement and the spare reproducing the same mounting datum.</p>
<h3>Inspection before integration</h3>
<p>Inspect four interfaces: frame attachment, power and wiring, object contact and travel limits. At each, identify the installed physical revision and measured positions. If battery access requires a special arm position, document the state and approved method. Test distinct service and match-start configurations, including the applicable envelope. Identify changes that can move a limit sensor so programming repeats calibration after service.</p>
<p>Show the driver one photograph of a healthy mechanism and one of a displaced guide. Ask for the observable symptom and the instructed stopping action. Preserve test observations alongside results so future revisions can be evaluated under comparable conditions.</p>
<h3>Sources and working references</h3><ul>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · game resources and rules</a></li>
<li><a href="https://ftc18225.nw1robotics.org/resources">FTC 18225 · mechanical guide</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/drivetrains/holonomic.html">Mecanum chassis · FTC 731 · Game Manual 0</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/active-intake/types-of-intakes.html">Compliant-roller intake · FTC 11115 · Game Manual 0</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/arms.html">Pivot arm · goBILDA example · Game Manual 0</a></li>
</ul><h4>Image attribution</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/drivetrains/holonomic.html">Mecanum chassis · FTC 731 · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/active-intake/types-of-intakes.html">Compliant-roller intake · FTC 11115 · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/arms.html">Pivot arm · goBILDA example · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
</ul>
<h3>Mecanum: why sideways motion is possible</h3>
<p>The usual FTC mecanum arrangement has oblique rollers at approximately 45°. At ground contact, a roller permits approximately free motion perpendicular to its axis in the contact plane, while driven force acts predominantly in the constrained rolling direction. The transmitted force has longitudinal and lateral components. An X arrangement requires two roller handednesses. For forward travel, lateral components cancel. For strafing, selected reversals cancel longitudinal components. For rotation, forces produce a moment about the centre. Identify each wheel using the manufacturer's diagram before validating software signs.</p>
<p>Use robot x forward, y left and positive yaw counterclockwise viewed from above. Positive wheel angular speed contributes to forward motion. For the documented X arrangement, let r be effective radius and k = L + W, with L and W the longitudinal and transverse half-spacings. Ideal FL, FR, RL and RR speeds are respectively (vx − vy − kΩ)/r, (vx + vy + kΩ)/r, (vx + vy − kΩ)/r and (vx − vy + kΩ)/r. These assume a centred frame and symmetric wheel geometry. Configured motor direction can differ from physical wheel sign.</p>
<p>For r = 0.048 m, k = 0.32 m, vx = 0.48 m/s, vy = 0.24 m/s and Ω = 0.75 rad/s, wheel speeds are approximately [0, 20, 10, 10] rad/s. With a 16 rad/s ceiling, multiply every command by 0.8 to preserve proportions: [0, 16, 8, 8]. Inverse forward speed is r(FL+FR+RL+RR)/4; leftward speed is r(−FL+FR+RL−RR)/4; yaw rate is r(−FL+FR−RL+RR)/(4k). Validate one axis at a time. Slip, roller compression, friction and mass distribution alter real motion. Measure forward, lateral and rotational travel on the same carpet, preserving requested and observed distances separately. Direction-specific calibration need not transfer to another direction.</p>
<h3>Centre of gravity and chassis stability</h3>
<p>In approximately uniform gravity, use centre of mass for the equivalent location of weight. Each coordinate is a mass-weighted average. An 8 kg chassis at x = 0, a 1 kg battery at x = −0.15 m and a 2 kg mechanism moving from x = 0.04 to x = 0.25 m shift the total centre from −0.0064 to +0.0318 m. The whole-robot shift is about 38 mm although the mechanism moved 210 mm. Compute y and z similarly for retracted and extended states, including payload and mounting hardware.</p>
<p>On level ground, the weight projection must remain inside the support polygon for static balance. A simplified rigid-body tipping estimate is g·d/h, where d is horizontal distance to the tipping edge and h is centre-of-mass height. At d = 0.10 m and h = 0.30 m, it gives approximately 3.27 m/s². At d = 0.07 m and h = 0.42 m, it gives about 1.64 m/s². This is a limiting model estimate, not a test command. Impacts, flex, wheel unloading, direction changes and slip change behaviour. Begin with static measurements and approved tests below the estimated limit.</p>
<p>Longitudinal centre position can be estimated from front and rear scale readings at equal platform height. Relative to the rear axle, x = D·F_front/(F_front+F_rear), where D is axle spacing. Kilogram readings work when proportional to forces. At D = 0.36 m, front 5.0 kg and rear 6.0 kg give x ≈ 0.164 m. Repeat static measurements in raised configurations using approved support. A low battery and lightweight extension can reduce load transfer, while retaining battery access and restraint in all directions.</p>
<h3>Active intakes, passive intakes and claws</h3>
<p>Active intakes drive rollers, paddles, compliant wheels, belts or conveyors to receive and move an object. Passive arrangements use funnels, flexible leaves, guides or contact-opening claws retained by elastic or mechanical action. A servo-actuated claw is an active gripper even if its entry-centering geometry is passive. Test orientation, left/right entry, relative speed, grip and jam recovery. On a two-finger claw, mark the pivot and observe the changing perpendicular force arm as it closes. Soft pads can improve contact while increasing position variation. Test retention at approved accelerations and observe sideways escape or deeper displacement.</p>
<p>For active intake tests, use three lateral offsets and three entry angles, recording time to sensor and jam type. Compare compliant wheels, paddles, conveyors and guided claws using the same game object, positions and procedure. Include second-object entry, escape from a claw and early sensor detection before secure gripping. Give programming observable states, detection signals and actual mechanical limits.</p>
<h4>Reference images</h4>
<div data-atlas-embed="media" data-atlas-id="503"></div>
<div data-atlas-embed="media" data-atlas-id="504"></div>
<h4>Documentation and related lessons</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/software/concepts/kinematics.html">GM0 · mecanum kinematics</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/active-intake/types-of-intakes.html">GM0 · active intake types</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/passive-intake-claw.html">GM0 · claws and passive intakes</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/drivetrains/holonomic.html">Image source · mecanum wheel orientation</a></li>
<li><a href="https://creativecommons.org/licenses/by-nc/2.0/">Game Manual 0 image license</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999714">CAD assemblies: mates, travel and interference</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999713">Shafts, bearings, gears, belts and chain</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999521">Flywheel Physics: inertia, energy and ball force</a></li>
</ul>
<h3>Further workshops</h3><ul><li><a href="https://ftcprogrammingatlas.com/node/999731">Claws, active intake and sorting</a></li><li><a href="https://ftcprogrammingatlas.com/node/999732">Custom chassis: H-frame, stiffness and vibration</a></li></ul>
$english$),
 (999716, $english$
<h2>From CAD to the workshop: drawings, BOM and first article</h2>
<p>The workshop needs to know what to make, which material to use, which revision applies and which datum controls inspection. A minimum package contains the revision-controlled assembly, dimensioned drawing, requested manufacturing export and bill of materials. STL describes a triangular mesh, STEP transfers solid geometry, DXF can represent a planar contour and PDF retains drawings and notes. Confirm units, conventions and formats with the manufacturer.</p>
<table><thead><tr><th>Document</th><th>Required information</th></tr></thead><tbody>
<tr><td>Part drawing</td><td>Views, material, thickness, datum-based dimensions, holes, threads, depths, relevant tolerances, deburring and revision.</td></tr>
<tr><td>Bill of Materials</td><td>Components per assembly, quantities, SKUs, approved alternatives, suppliers and notes. State whether a pack contains one, four or ten pieces.</td></tr>
<tr><td>Manufacturing file</td><td>Confirmed units, closed contours where required and correct orientation. Its revision must match the drawing.</td></tr>
<tr><td>Inspection plan</td><td>First-article measurements, instruments, tolerances and the actual assembly fit test.</td></tr>
</tbody></table>
<h3>An end-to-end project for two students</h3>
<ol>
<li>Design an adjustable sensor bracket for a kit profile. Select a reference face and measure both mounting patterns.</li>
<li>Model a simple version, checking adjustment travel and connector space. Decide which dimension remains fixed when the bracket changes.</li>
<li>Produce a full-scale template and verify its printed dimensions. After physical fit checks, release revision A, manufacture one part and measure it before a batch.</li>
<li>Document fit, screw access and sensor position after repeated installation. Investigate whether a misplaced hole comes from the datum, template, workholding or process.</li>
<li>Save revision B with reason, result and test date. Install the approved component and give programming the measured sensor position.</li>
</ol>
<p><strong>Tolerance stack example.</strong> A 30.0 ± 0.2 mm opening must accept a 29.7 ± 0.2 mm part. Minimum opening is 29.8 mm and maximum part is 29.9 mm, producing 0.1 mm interference in the worst case. A 29.5 ± 0.2 mm part instead gives 0.1 mm minimum clearance in this calculation. Decide whether this covers installation, burrs and other deviations. Dimension holes from a common datum where they must match a COTS component.</p>
<p>Before an event, review the official manual and inspection checklist with the team's internal inspector. Show relevant robot dimensions and configurations with checked materials and components. Retain the applicable rule link. Kit guides and CAD models explain assembly; season eligibility comes from official season documents.</p>
<p><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · construction rules and season resources</a> · <a href="https://ftc-resources.firstinspires.org/ftc/team">FIRST · inspection checklist</a> · <a href="https://ftcprogrammingatlas.com/node/999708">Review first-article measurement</a></p>
<h3>Gallery and demonstrations</h3>
<div data-atlas-embed="media" data-atlas-id="477"></div>
<h3>A manufacturing sheet must answer practical decisions</h3>
<p>For a sensor plate, the workshop must recognize mounting face, outline, holes, spacing, fit tolerances and material. Assembly also needs sensor orientation, fastener codes and cable checks. Programming needs installed position and axis directions. Put information at the appropriate document level: the part drawing defines manufacture; the assembly drawing defines installation and checks afterward. Explain which decision each note supports so the recipient does not have to infer a critical requirement from a photograph.</p>
<h3>From model to dimensioned page</h3>
<p>Begin with a main view showing holes and outline. Add a side view for thickness and sections for blind recesses, bores or countersinks. Agree functional datums with the person measuring the part. A seating face might be A, a straight edge B and an end C. Show projection convention, units, identifier and revision. Ask the workshop which drawing standard and dimensions it requires. A PDF is convenient for people; confirm the actual CAM exchange format separately.</p>
<p>For the 60 × 28 × 4 mm bracket, changing origin from the centre to the lower-left corner places holes at x = 14 and 46 mm and y = 14 mm. Centre spacing remains 32 mm. Confirm that this datum reflects installation. If a dowel locates the bracket, referencing the other hole to its axis may be more functional. Avoid controlling the same distance through incompatible chains. A clearly identified reference dimension can improve readability without adding another driving requirement.</p>
<p>Calculate a fit in its actual direction. An example tray has 50.00 ± 0.10 mm internal width and a plate has width 49.60 ± 0.12 mm. Minimum total clearance is 49.90 − 49.72 = 0.18 mm. Equal centering would provide 0.09 mm on each side, but a floating plate can leave nearly zero on one side. If a cable needs left-side space, locate the plate with a feature or change geometry. Relate tolerances to the operating requirement.</p>
<h3>Handing the package to the workshop</h3>
<ol>
<li>Save the native revision and generate the PDF from that model. Open it independently and inspect dimensions, names and unreadable regions. A printed template needs a verifiable scale line.</li>
<li>Export requested files. For DXF, check destination units, agreed layers, continuous contours and orientation. For STEP, inspect the solid and reference dimension after reimport. For meshes, verify discretization and scale in the slicer.</li>
<li>Build the BOM with separate per-product quantity, product count, consumables and spare allowance. Record SKU, material, source and approved substitutes. A substituted fastener may alter head geometry, so validate the interface.</li>
<li>Create a first-article sheet listing nominal value, limits, instrument, method and result. For left/right components, establish whether they are identical, mirrored or merely reversed during installation. Mark orientation on drawing and packaging.</li>
<li>Handover is complete when the workshop confirms it can produce that revision. Put agreed requirements into the same drawing version. Record responsibility for changes and which exports must be regenerated.</li>
</ol>
<h3>First article and acceptance</h3>
<p>Measure the first part before batch production. Inspect mounting face, thickness, holes, required flatness and edge condition. Record instruments and conditions. With the robot stopped and prepared for servicing, test insertion order and tool access. For borderline dimensions, use the workshop's decision rule and suitable measurement, recording who approved the result. Perform a complete removal when serviceability is an acceptance criterion.</p>
<p>Choose documented adjustment, remanufacture or redesign from the identified cause. Hole mismatch can result from template scaling, the wrong datum or reversed assembly. Enlarging a hole simply to make it fit may change sensor position on every service cycle. Repeat using a checked template and correct the repeatable cause first. For an approved adjustment, identify the physical revision and photograph the modification before installation.</p>
<h3>Final project in three handovers</h3>
<ol>
<li><strong>Design.</strong> Choose a demonstration sensor, measure its pattern and record connector geometry. Sketch a bracket from common datums. Define clearance and plug-access acceptance criteria. Ask a teammate to reconstruct the sketch from the written references.</li>
<li><strong>Manufacturing.</strong> Create the parametric component and access-aware assembly. Produce drawing, BOM and template or manufacturing export. Agree the process with the workshop and make one part. Photograph the physical fit with references visible from the same side.</li>
<li><strong>Integration.</strong> Inspect the first part, install the sensor and measure its robot-relative offset. Give programming values with units and signs. Record deviations from design in the mechanical sheet and validate integration data again.</li>
</ol>
<p><strong>Portfolio revision story.</strong> Preserve measurable before/after evidence: “Revision A required lifting the cross-member to unplug the sensor; revision B relocated the bracket and permitted replacement in 42 seconds under the same conditions.” Attach drawing and service photograph, inspector, fastener type and fit result. The team can then explain the observed problem, decision, experiment and measurement limitations.</p>
<h3>Two BOM examples and their implications</h3>
<p>Two sensor mounts each need one plate, two screws, two nuts and one spacer. Installed totals are two plates, four screws, four nuts and two spacers. One complete spare raises requirements to three, six, six and three respectively. With screws supplied ten per pack, one pack leaves four beyond that requirement. Separate installed quantities from ordered quantities. If a neighbouring joint uses another length, check bag labels and drawing. “M4” alone does not distinguish the required fasteners.</p>
<p>For external manufacture, include reusable team-owned components in the assembly BOM. The supplier may make the plate while the team installs inserts or fasteners using an approved procedure. State incoming and post-installation inspections separately. Measure a face before it becomes covered. Specify the condition to which the drawing applies and whether a surface treatment changes thickness or fit at a critical interface.</p>
<h3>Moving a revision from A to B</h3>
<p>A first part differs from its reference bracket by 1 mm. Break down the assumptions: drawing dimension, export scale, workholding and assembly orientation. Two measurements from the same face may distinguish part error from reference error. When editing the drawing, record the reason and the physical component tested. Regenerate current manufacturing exports from the same revision and preserve the previous version clearly for comparison.</p>
<p>Track installed parts and remaining stock. Revision A may remain a mock-up while revision B goes on the robot. Put a readable revision mark where geometry and workshop rules permit. Associate its physical identifier with the installed location. Distinguish mirrored left/right parts with clear names and images. A photograph matching the drawing orientation reduces comparisons between unintentionally reversed views.</p>
<h3>Laboratory audit: another person makes the first part</h3>
<p>Give the files to someone other than their author and record every clarification stop. Check missing units, dimensions or notes. Import DXF and inspect the declared scale feature. Check a STEP solid and an independent dimension. Measure printed templates in two directions before transferring hole centres. Ask the recipient to show how limits are interpreted and where the instrument contacts. Incorporate findings before releasing all parts for manufacture.</p>
<p>The final record contains name, batch code, two views, three measurements and a fit test. If acceptance calls for no observable play, define the method and agreed limit. Include repeatability after removal and reinstallation. Send the measured final sensor position to the shared programming document with date, orientation, units and revision. Handover is reproducible when another member can find the files, rebuild and measure from the same references.</p>
<h3>Practical case: manufacturing dimensions and functional dimensions</h3>
<p>A small plate has a rounded access corner, two mounting holes and a front-side visual mark. Hole spacing controls attachment; the rounded corner may control connector access. Test them independently. For mounting, use the mating component and tightening sequence. For the corner, inspect plug envelopes during insertion and removal. A photograph in the opening plane shows the closest approach. Attach this evidence to the assembly drawing because the result depends on neighbouring components.</p>
<p>If the workshop requests a manufacturing change, ask which face changes and whether the functional value survives. Preserve interface-protecting dimensions and tolerances and obtain team agreement on permitted geometry. On receipt, confirm the file actually used and retain both workshop measurement and the installed photograph in the stated orientation. This pair helps locate a discrepancy in the next part.</p>
<p>For a rejected part, mark the out-of-limit feature and retain a repeated measurement. Interpret the result with the workshop before ordering another batch. A failed component remains useful evidence when its identity, measurement method and relevant revision are preserved.</p>
<h3>Reading the inspection sheet together</h3>
<p>During handover, read one row aloud from requirement to result. Identify the physical face used as the datum, the feature being measured, the instrument and the permitted interval. Then point to the matching feature on the installed assembly. For the bracket, distinguish a hole coordinate measured from the left edge from the distance between its two centres. Those values describe related geometry but can answer different inspection questions. A fit check confirms the tested combination of parts; preserve the individual dimensions so a later replacement can be compared before installation. If the instrument cannot reach a feature after assembly, identify the earlier stage at which its measurement must be recorded. Save that result with the same revision and orientation used by the final assembly photograph.</p>
<h3>Sources and working references</h3><ul>
<li><a href="https://ftcprogrammingatlas.com/downloads/cad-mechanical/bom-si-revizii.csv">BOM and revisions CSV template</a></li>
<li><a href="https://ftcprogrammingatlas.com/downloads/cad-mechanical/suport-60x28.svg">Full-scale SVG template</a></li>
<li><a href="https://ftcprogrammingatlas.com/downloads/cad-mechanical/fisa-masuratori.csv">Measurement CSV sheet</a></li>
<li><a href="https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html">Dimensioned chassis-plate drawing · Game Manual 0</a></li>
</ul><h4>Image attribution</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html">Dimensioned chassis-plate drawing · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
</ul>
<h3>Further workshops</h3><ul><li><a href="https://ftcprogrammingatlas.com/node/999733">BIOBUZZ field: assembly, tolerances and autonomous testing</a></li></ul>
<h3>Inventory of CAD files and manufacturing exports</h3>
<p>For every part and subassembly record revision, native file or link, relevant STEP/DXF/3MF exports, units, material, print profile, quantity, mating component and validator. Tie drawing, export and BOM row to one revision. Distinguish prototype, work in progress, manufacturing release and physically inspected status.</p>
<p>For sensor mount R02, a teammate should find the native model, locate the millimetre STEP, measure the reference dimension and identify the mating component. After the first article, record its result, final file location and installation approver. Keep the older revision identifiable so changes remain explainable and nobody starts from an ambiguous export.</p>
<p><a href="https://ftcprogrammingatlas.com/downloads/competition/inventar-cad.csv">Download the CAD inventory CSV template</a>.</p>
$english$),
 (999726, $english$
<h2>Cable ties, adhesives and the robot cart</h2><p>Identify fastening consumables, design cable routes and inspect the loaded transport cart.</p>
<h3>Tape, adhesives and cable ties</h3>
<table><thead><tr><th>Consumable</th><th>Applications</th><th>Checks after installation</th></tr></thead><tbody>
<tr><td>Masking, cloth, reinforced single-sided and electrical insulation tape</td><td>Temporary marking, labels, protection or fastening appropriate to the product. Electrical tape provides insulation only where rated for the circuit. Masking tape helps with templates.</td><td>Clean compatible surfaces, temperature, residue, edge abrasion and consequences of lifting tape. Exposed-conductor repairs require documented insulation and mechanical retention.</td></tr>
<tr><td>Thin double-sided tape, foam tape and VHB-type tape</td><td>Light attachments, local damping or applications supported by product data. Foam can accommodate small deviations while changing joint thickness and stiffness.</td><td>Surface materials, specified application pressure and time, peel and shear resistance, and supplementary retention where needed.</td></tr>
<tr><td>Cyanoacrylate, epoxy and flexible adhesive</td><td>Compatible close-fitting joints, data-supported epoxy applications or flexible connections.</td><td>Compatibility, preparation, mixing/dosing, impact behaviour, protection and removal instructions. Avoid skin and eye contact. Cyanoacrylate can react strongly with materials such as cotton.</td></tr>
<tr><td>Standard, reusable or coloured nylon cable tie</td><td>Harness retention, group identification and repeat access with releasable designs. Example widths include 2.5, 3.6, 4.8 and 7.6 mm, selected with length and rated load from product data.</td><td>Allow space for insulation and replacement. Retain the route without crushing cable, loading connectors or violating bend radius.</td></tr>
<tr><td>Push-mount tie, screw mount, adhesive base, P-clip and hook-and-loop strap</td><td>Separate a harness from an edge, provide removable attachment or hold a service loop. A screw mount carries load differently from an adhesive base.</td><td>Installation access, surface compatibility and pull-out resistance. Protect nearby edges. Metal ties need specified cable protection and attention to sharp edges.</td></tr>
</tbody></table>
<p>Measure harness circumference at the selected location and compare the tie's specified bundle range. Keep its head outside moving-part paths. Feed a conventional tie in the direction engaging the ratchet, tighten without indenting insulation and trim its tail with flush cutters. A dedicated tensioning/cutting tool can control tension where specified. Inspect visually before an unpowered handling check. A traction battery requires a designed mount restraining all relevant directions with load-appropriate retention.</p>
<h3>Robot crate and transport cart</h3>
<p>Measure the transport configuration, including its tallest installed component. Design a reinforced plywood crate or metal frame with secured panels and protected edges. Select casters for total loaded mass and uneven distribution. Two fixed and two swivel casters handle differently from four swivels; provide suitable parking brakes. Use a ramp or low platform only when load and geometry permit controlled transfer. Follow event routes and available spaces.</p>
<p>Support the chassis inside the crate while leaving turret, lift and connectors unloaded. Use designed restraint points and isolate power by the team's procedure. Store batteries and consumables according to transport and event requirements. Provide handles, team identification, sticker space and an accessible lid. Weigh the loaded crate, check thresholds, turns and brakes, and identify who handles lifting. A pit cart and driver console have distinct roles in the manual.</p>
<h4>Documentation and related lessons</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/tools-list.html">GM0 · tools</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · BIOBUZZ manual and updates</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999483">FTC hardware wiring and connections</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999710">Sheet metal, profiles, 3D printing and manufacturing</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999716">From CAD to the workshop: drawings, BOM and first article</a></li>
</ul>
<h3>Route the harness through four zones</h3>
<p>Separate connector, fixed anchor, moving region and exit anchor. At the connector retain a service loop permitting unplugging without pulling wires. A fixed support should transmit loads into the chassis and keep cable clear of profile edges. Check moving-region length at the beginning, middle and end of travel. Label the exit and its support. A tie directly at a bending location concentrates strain; move the anchor onto a fixed region and recheck travel.</p>
<p>Use a representative cable and two suitable tie widths, such as 2.5 and 4.8 mm. Inspect insulation indentation, access for cutting a tie without damaging conductors and possible harness migration into the transmission. For adhesive bases compare cure or dwell requirements and surface condition with product instructions. Evaluate a screw-mounted support for repeated loading. Photograph the inspection point. For an adhesive-mounted panel component, assess in-plane shear and corner peeling under approved laboratory conditions: in-plane strength does not establish peel resistance.</p>
<h3>Draw the cart before selecting casters</h3>
<p>Show robot footprint and wall clearances, with pulling and lifting points avoiding mechanisms. A 35 kg loaded crate on four equally loaded wheels would impose 8.75 kg per wheel ideally. Uneven ground and load placement can shift weight onto fewer wheels. Compare design loading and mounting with caster specifications, including obstacles and braking. Keep heavy loads low in the validated configuration and restrain them to the crate structure.</p>
<p><strong>Team handover.</strong> Attach an internal sheet showing total mass, supports, insertion direction and maximum mechanism envelope. Show cable and accessory storage; reserve exterior identification and sticker areas. Rehearse a short bench-to-field return trip with the robot in transport condition. Check turning clearance, brakes and whether unloading tempts anyone to lift a component that was never designed as a handle.</p>
<p><a href="https://ftcprogrammingatlas.com/node/999707">Return to the foundation lesson</a></p>
$english$),
 (999727, $english$
<h2>Cable workshop: crimping, soldering and inspection</h2><p>Prepare, inspect and document a sample cable before integration.</p>
<h3>Cutting, stripping, crimping and soldering</h3>
<p>The tool for fitting many terminals is a <strong>crimper</strong>. A wire stripper removes insulation and cable cutters cut conductors. Before work, identify circuit, connector, length, wire size and terminal type. Check the current event manual. The source's <strong>BIOBUZZ TU12</strong> examples identify R609 for wire sizes, R610 for specified bus colours, R612 for restrictions on custom circuitry in critical paths and R613 for peripheral power sources. These edition-specific references require checking against the manual applicable to the event, together with device and cable rules. Prefer approved cables and extensions where available. For batteries and main power paths, start with approved parts and diagrams; do not open the battery pack.</p>
<table><thead><tr><th>Tool</th><th>Operation</th><th>Inspection detail</th></tr></thead><tbody>
<tr><td>Diagonal cutters, cable cutters and flush cutters</td><td>Cut conductors within tool capacity. Flush cutters can trim tie tails near the head.</td><td>A cut without severe deformation or exposed sharp ends. Keep delicate cutters separate from hard-wire tools.</td></tr>
<tr><td>Gauge-selecting or automatic stripper</td><td>Remove insulation without cutting copper strands.</td><td>AWG/mm² range, specified stripping depth and length, intact strands.</td></tr>
<tr><td>Crimper with contact-specific die</td><td>Form open-barrel conductor and insulation wings, or compress an insulated terminal, ferrule or splice according to its design.</td><td>Exact die, contact and wire size; orientation, insertion and specified retention test. Small-contact, insulated-terminal and ferrule dies perform different jobs.</td></tr>
<tr><td>Combination, straight long-nose or bent-nose pliers</td><td>Hold components and reach restricted locations.</td><td>Pressure on connector housings. Use the manufacturer's extraction tool for pins and approved dies for crimps.</td></tr>
<tr><td>Temperature-controlled iron, stand, tweezers, magnifier and fume extraction</td><td>Soft-solder permitted terminals or conductors using an appropriate station, tip and alloy.</td><td>Workpiece power isolated, source extraction, insulation and strain relief. The source's E507 event example specifies permitted electric tools and prohibits flame; verify the applicable edition.</td></tr>
</tbody></table>
<h3>Two teaching joints and the complete route</h3>
<ol>
<li>With battery disconnected and the assembly protected, prepare a sample conductor using documented wire and terminal. Cut squarely and strip the prescribed length. If strands are nicked or broken, cut back and repeat. Identify the conductor crimp and insulation-support crimp separately.</li>
<li>Crimp with the specified die. Inspect wings, strands and orientation and perform the prescribed sample retention test. Follow housing-locking instructions and confirm the inserted contact remains retained.</li>
<li>For a permitted soldered teaching circuit, secure conductors and plan suitable heat-shrink insulation before joining. Use an electric iron and source extraction according to workshop procedure. Provide mechanical support, especially near bending regions. Soft solder fills a heated connection without melting the base copper as welding does. Follow connector-specific methods for approved power connectors. Corrosive plumbing flux has a different purpose from electronics flux.</li>
<li>Before connection, check every path for continuity and absence of unintended pin connections. Confirm pinout, polarity, colours and labels at both ends. Secure the harness to the frame, preserve a service loop and protect rubbing regions.</li>
</ol>
<p>Documented options include crimped terminals, crimp splices with appropriate insulation, detachable connectors, permitted soldered terminals or joints, and manufacturer-built cable assemblies. MIG/MAG, TIG, electrode arc welding, spot welding, brazing and soft soldering are different processes. Structural or specialist fabrication methods do not define the appropriate electronics connection. At events use only operations and tools permitted by FIRST and the venue.</p>
<h4>Documentation and related lessons</h4><ul>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · BIOBUZZ manual and updates</a></li>
<li><a href="https://www.hse.gov.uk/PuBns/indg249.htm">HSE · solder-flux fume exposure control</a></li>
<li><a href="https://gm0.org/en/latest/docs/power-and-electronics/connectors-and-wires.html">GM0 · connectors and wires</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999707">FTC workshop: tools, safety and budget</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999584">Competition Manual / Game Manual</a></li>
</ul>
<h3>Create the cable sheet before picking up tools</h3>
<p>Draw connector views consistently with their keys visible, numbering pins from the manufacturer's drawing. Record ends A and B, length, each wire's colour and size, connector family and robot route. The mating-face view and wire-entry view appear mirrored relative to one another. Confirm the interpretation twice using a disconnected sample. Compare an approved extension with a new joint by added contacts, service space, compatibility and manual requirements.</p>
<p>Record pin-to-pin continuity, absence of adjacent-pin shorts, housing retention and labels at both ends. If continuity disappears when the sample is gently flexed, investigate broken strands near a rigid exit and repeat controlled movement. A tight tie beside the connector can concentrate fatigue. Provide a service loop, edge protection and full-travel routing inspection before power is applied.</p>
<h3>Laboratory: sample cable and routing test</h3>
<ol>
<li>Build a short sample using documented material and terminals. One person reads specifications and selects the die; another checks orientation and conductor condition. Photograph the contact and record its specified strip length.</li>
<li>Inspect without power. If a terminal backs out, check locking and crimp envelope. Before electrical measurement on the robot, confirm circuit state with the mentor and select the appropriate instrument.</li>
<li>Route the sample along a profile and past a pivot. Mark fixed and moving regions. Compare both sides through permitted mechanical states with the robot prepared for servicing.</li>
</ol>
<p><strong>Handover.</strong> Provide a readable diagram, sample cable, pinout, continuity results and attachment photograph. A changed wire or terminal requires new documentation checks; do not assume the previous die still applies. Before event work, confirm current rules and use the workshop's protection and extraction arrangements.</p>
<p><a href="https://ftcprogrammingatlas.com/node/999483">Return to the foundation lesson</a></p><p><a href="https://ftcprogrammingatlas.com/node/999726">Cable ties, adhesives and the robot cart</a></p>
$english$)

) as translated(id,content)
on conflict (project_id,entity_type,entity_id,field_name,language) do nothing;
with labels(kind,id,node_id,title,copy) as (values
 ('media',471,999714,$english$Complete CAD drivetrain assembly$english$,$english$Follow plate and wheel positions and the service-removal path. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',472,999714,$english$Drivetrain module in the model$english$,$english$Identify attachment faces and neighbours occupying removal space. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',473,999714,$english$FTC 18225: CAD workshop$english$,$english$A team workflow example. Compare its modelling choices with your assembly.$english$),
 ('media',474,999715,$english$Mecanum chassis: FTC 731$english$,$english$Compare frame geometry and wheel access. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',475,999715,$english$Compliant-roller intake: FTC 11115$english$,$english$Follow the guide shape and acquisition region. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',476,999715,$english$Pivot arm: goBILDA example$english$,$english$Locate the pivot, load application point and travel region. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',503,999715,$english$Mecanum wheel orientation diagram$english$,$english$Compare the four roller positions. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',504,999715,$english$FTC claw: gripping example$english$,$english$Follow the finger pivots and object-contact faces. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',477,999716,$english$Dimensioned chassis-plate drawing$english$,$english$Identify measurement datums and hole spacing. Game Manual 0 · CC BY-NC 2.0.$english$)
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

-- English localization for fasteners, manufacturing, mechanical kits, parametric CAD and transmissions.
begin;
do $validate_sources$
begin
 if exists (
  select 1 from (values
   (999709, '5f58369c67c4a64f97a6885ffce8c306'),
   (999710, '2576582450083cc91fb3f77d73c3ebcd'),
   (999711, 'fcdb97bbb2f88324331ad350395f58f3'),
   (999712, 'f03bb84e8e46c9d7716d7f2b7ac4c9a6'),
   (999713, 'c841556e2a111c9a05f4dba8a1526ff2')
  ) as expected(id,hash)
  left join public.atlas_nodes n on n.project_id='ftc-main' and n.id=expected.id
  where md5(n.content) is distinct from expected.hash
 ) then raise exception 'A Romanian source in the fasteners, CAD and transmissions cohort has changed';
 end if;
end
$validate_sources$;
insert into public.atlas_translations
 (project_id,entity_type,entity_id,field_name,language,value,content_format)
select 'ftc-main','node',translated.id,'content','en',translated.content,'html'
from (values
 (999709, $english$
<h2>Screws, nuts and washers perform different jobs</h2>
<p>Tightening a screw into a thread stretches its body slightly and compresses the parts between its head and the nut or threaded component. This initial force is called <strong>preload</strong>. Imagine pressing two plates together before trying to slide them sideways. Greater clamping force increases resistance to sliding within the limits of the surfaces and components. If the external load exceeds the available friction, the screw may bear against the hole walls. Accurate location may require a shoulder, a dowel or a guiding feature. Identify which feature locates the assembly and which feature holds it together.</p>
<table><thead><tr><th>Component</th><th>Purpose</th><th>Checks</th></tr></thead><tbody>
<tr><td>Socket head, button head or countersunk screw</td><td>Tool access, a low profile or a head flush with the surface.</td><td>A countersunk head needs a matching recess and sufficient material beneath it. A small head can press too heavily into plastic.</td></tr>
<tr><td>Plain nut or locking nut</td><td>A nut supplies the thread for a clearance hole. A nylon insert or another locking system increases resistance to rotation.</td><td>Engage the active thread and locking region as specified. Replace a nut whose locking action has deteriorated.</td></tr>
<tr><td>Flat or large-diameter washer</td><td>Spreads load and protects the surface. It can bridge a slot when its size and stiffness are suitable.</td><td>A wide washer can reduce indentation in soft material. A flat washer alone does not lock the thread.</td></tr>
<tr><td>Spacer or standoff</td><td>A spacer sets a distance; a standoff may have threads at one or both ends.</td><td>Length, stiffness and contact with the intended faces. An improvised washer stack can make a dimension difficult to reproduce.</td></tr>
<tr><td>Set screw or clamping hub</td><td>A set screw presses locally against a shaft. A clamping hub grips around its circumference.</td><td>Shaft profile, any specified flat, driver access and component instructions.</td></tr>
<tr><td>Threaded insert or captive nut</td><td>Supports repeated disassembly in weak material or where access is limited.</td><td>The manufacturer's installation geometry, support in the material and resistance to pull-out or rotation.</td></tr>
</tbody></table>
<h3>Reading M4 × 0.7 × 12 and choosing the length</h3>
<p>M4 denotes a nominal diameter of 4 mm, 0.7 mm is the pitch and 12 mm is the nominal length. For projecting heads, length is usually measured from beneath the head. For countersunk screws it generally includes the head. Check the product drawing. A metric screw and a nearby imperial size may initially engage and then bind. Do not force them together: compare both diameter and pitch.</p>
<p>Add the thicknesses of the parts, washers and nut, or the required engagement in the threaded component. In a teaching example, two plates of 2 and 3 mm, two 0.8 mm washers and a 4 mm nut consume 10.6 mm. A 12 mm screw theoretically leaves 1.4 mm beyond that stack, before checking the actual geometry and locking insert. In a blind hole, check usable depth as well. A screw can bottom out and feel tight while leaving the part loose.</p>
<h3>Tightening and diagnosing a joint</h3>
<p>Use the supplier's torque for the actual material, screw, thread and assembly condition. A table for a steel screw in a steel nut cannot simply be applied to tapped aluminium, printed plastic or a hub. Much of the applied torque is spent overcoming friction. Lubrication and thread treatments can substantially change preload. If documentation is missing, ask the workshop to establish a validation method on sample parts before using a critical joint.</p>
<ul><li><strong>It keeps turning:</strong> the nut may be turning with the screw, the thread may be stripped or the insert may have come loose. Disassemble, inspect and replace the damaged threaded component or insert.</li><li><strong>It binds on the first turn:</strong> check alignment, pitch and burrs. Start the thread by hand.</li><li><strong>It feels tight but still has play:</strong> investigate bottoming, distorted parts, a washer sinking into a slot, a set screw on the wrong shaft profile or an excessively long spacer.</li><li><strong>It loosens after running:</strong> examine movement between the parts, then the recommended retention method and witness marks. After inspection, mark the relative positions of the head and component so rotation can be detected later.</li></ul>
<p><strong>Bench exercise.</strong> Compare a through-hole joint with a nut against a tapped blind-hole joint. Select lengths using a caliper and show how to distinguish a properly clamped joint from a screw that has reached the bottom.</p>
<p><a href="https://www.bossard.com/global-en/knowledge-hub/resources/technical-information/preload-and-tightening-torque/">Bossard · preload, tightening torque and friction</a> · <a href="https://ftcprogrammingatlas.com/node/999711">Fasteners and components in FTC kits</a></p>
<h3>Gallery and demonstrations</h3>
<div data-atlas-embed="media" data-atlas-id="451"></div>
<div data-atlas-embed="media" data-atlas-id="452"></div>
<div data-atlas-embed="media" data-atlas-id="453"></div>
<div data-atlas-embed="media" data-atlas-id="454"></div>
<h3>Through fastening and fastening into a component</h3>
<p>On an FTC structure, the same screw length may engage a metal nut, a factory-threaded bracket or an insert installed in plastic. With a through fastener you can inspect what protrudes beyond the nut, but need access to hold that nut. With a blind thread in a block, the outer surface can remain clear, while usable engagement ends before the bottom of the drilled hole. With an insert, the connection between insert and plastic matters too. Easy engagement helps confirm thread compatibility. Joint strength still requires documentation and testing at the intended load.</p>
<p>A thread has a major diameter, minor diameter and pitch. The major diameter measured on a real screw can be slightly below nominal. Pitch is the axial distance between corresponding points on adjacent turns. Imperial threads often use threads per inch, or TPI. At 32 TPI, pitch is 25.4 ÷ 32 = 0.79375 mm. This is close enough to some metric values to invite mistakes, so use a suitable thread gauge and the component drawing. Label shared storage by diameter, pitch, length, head style and ordering code.</p>
<h3>Calculate length before assembly</h3>
<p>Consider a demonstration joint with a 2.0 mm front plate, a 3.0 mm rear strap and one 0.8 mm washer. The stack reaches 5.8 mm from beneath the head to the nut face. A 12 mm screw leaves 6.2 mm for the nut and protrusion. For an example nut height of 4.0 mm, the remaining protrusion is 2.2 mm. Check whether a cable passes through this space, whether the actual nut is taller and whether sufficient thread reaches its active locking region. A partially threaded screw may instead place its plain shank inside the nut. Read the drawing and inspect the physical sample.</p>
<p>A blind hole has a different length budget. A 10 mm screw through 4 mm of material and a 1 mm washer enters nominally 5 mm. Suppose the drawing specifies only 4 mm of usable thread before the incomplete region. The screw may bottom out or bind before compressing the part. Resolve this with an approved length and confirmed engagement. Adding arbitrary washers can consume tool clearance and change the support beneath the head.</p>
<h3>Read the evidence in a disassembled joint</h3>
<p>A polished patch around a hole can indicate rubbing or movement. An elongated hole after testing suggests load was carried against its edge. An indentation beneath a washer in plastic indicates high local pressure or deformation over time. Check whether the assembly moved and whether the external load followed the intended path. Photograph the evidence before cleaning or replacing anything. A displaced witness mark indicates relative rotation, but a screw without visible rotation can still lose clamp force through settling, deformation or thread damage.</p>
<p>For a specified torque, read the exact instruction, thread condition, instrument range and tightening sequence. Dry assembly, lubrication and adhesive can alter the relationship between applied torque and axial force. Select chemical thread retention for material compatibility and intended disassembly, following the manufacturer and workshop instructions. Some plastics are sensitive to particular products. Where a locking nut is specified, respect the required engagement and reuse policy. Handle torque is not a direct measurement of preload without an appropriate model and calibration.</p>
<h3>Laboratory: two inspected joints</h3>
<ol>
<li>Select two plates and four approved fasteners. Begin with a through-hole arrangement accessible from both sides. Draw the static test load and its application point. Agree the test limit for the components and equipment with the mentor.</li>
<li>Create an assembly sheet listing every layer thickness. In photographs identify the supporting washer, nut face and tool approach direction. Confirm that the screw starts by hand without cross-threading.</li>
<li>Assemble the first variant according to its documentation and add witness marks. Record the distance between two reference features. Apply the same approved manual check to the second variant. Keep subjective feel separate from measured observations.</li>
<li>If movement occurs, disassemble using the workshop procedure, preserve orientation and inspect beneath heads and around holes. Location may come from a stop, two holes, a dowel or a seating face. Draw a proposed change and explain how it changes the load path.</li>
<li>For the second test, use a workshop-prepared blind-hole bracket. Measure accessible depth and consult the drawing for the fully formed thread region. Calculate the available screw lengths and explain which can provide engagement and end clearance together.</li>
<li>Hand the assembly, tools and instructions to a teammate. Ask them to identify a possible assembly mistake from the drawing and show a non-damaging detection method. For visually identical screws, retain the ordering code and storage location.</li>
</ol>
<h3>A joint on a robot that repeatedly meets the field</h3>
<p>A joint can appear satisfactory after one manual movement. A chassis repeatedly brakes, changes direction and reverses its loads. Prepare a controlled load test with protected hazard zones and nobody in the motion path. Compare initial play with play after testing. Use a photograph with a scale and a reference that reproduces the measurement position. If four screws improve a bracket, investigate why: perhaps the resisting fasteners are farther apart, a stiffer region is engaged or a backing plate prevents local deformation. Record the cause supported by observation.</p>
<p><strong>Calculation exercise.</strong> Two screws are 16 mm apart and an idealized bracket moment is 1.6 N·m. Modelling only a pair of opposing concentrated forces gives a magnitude of 1.6 ÷ 0.016 = 100 N for each force. At 32 mm separation, the same model gives 50 N. A real joint distributes load through face contact and the screws also carry tightening loads. This example explains the importance of placement; capacity requires the material, edge distances, real loads and failure modes to be checked.</p>
<p><strong>Workshop question.</strong> A printed cover is removed frequently and protects a vulnerable connector. Compare a captive nut, a manufacturer-recommended insert and a screw directly into plastic. Discuss service cycles, access and the risk of dropping small components into the assembly. Arrange a test so cover loading does not reach the connector and removal remains possible without pulling the cable.</p>
<h3>Different hole functions on one drawing</h3>
<p>Draw three cross-sections on a sample strip: a clearance hole with screw and nut, a threaded component with usable depth, and a recess for a head or washer. Dimension each using the manufacturer's information and process plan. Observe which surfaces stop the screw. A counterbore must retain a shoulder supporting the head. A countersunk head requires its angle and height to be considered together.</p>
<p>Where a threaded section lies in a shear plane, its contact and section differ from a plain shank. Critical fasteners are sized using the manufacturer's information and material data. For an introductory exercise, place a CAD section through the shear plane and identify the screw region present there. Explain whether the mechanism produces transverse loading or predominantly relies on friction between compressed faces.</p>
<p>For tapped holes, consult the exact pitch and process table. Hole preparation depends on thread and method; tapping aluminium and installing an insert require different instructions. Show the drilled bottom and process allowance separately from usable thread. Inspect with a suitable gauge or reference part and enough light to detect chips and damaged threads.</p>
<p>For handover, give a teammate mixed components and the sectional drawings. They select each fastener, show where the tool is held and measure the remaining engagement after passing through the stack. If a nut sits behind a cross-member, include that installed member and the actual wrench approach in the check.</p>
<h3>Sources and working references</h3><ul>
<li><a href="https://www.bossard.com/global-en/knowledge-hub/resources/technical-information/preload-and-tightening-torque/">Bossard · technical information</a></li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/fastener-guide.html">Socket head screw · Game Manual 0</a></li>
</ul><h4>Image attribution</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/fastener-guide.html">Socket head screw · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/fastener-guide.html">Locking nut · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/fastener-guide.html">Countersunk screw · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/fastener-guide.html">Slot nut · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
</ul>
<h3>FTC fastener catalogue</h3>
<table><thead><tr><th>Family</th><th>Applications</th><th>BOM information</th></tr></thead><tbody>
<tr><td>Socket, button and flange heads</td><td>Socket heads for deeper driver engagement, button heads for low clearance, flanges for the contact specified by the drawing.</td><td>Thread, length, head standard, material, drive and tool clearance.</td></tr>
<tr><td>Countersunk, external hex and cross-recess heads</td><td>Flush surfaces with suitable support, wrench or socket access, or the supplied manufacturer's fastener.</td><td>Countersink angle, hex across-flats size and exact PH/PZ or other drive standard.</td></tr>
<tr><td>Set screw, shoulder screw and dowel</td><td>Specified shaft retention, location by a smooth shoulder or repeatable alignment of faces.</td><td>Tip shape, shoulder diameter and length, fits, contact region and retention.</td></tr>
<tr><td>Sheet/plastic screw, machine thread and insert</td><td>Direct fastening into the intended geometry, threaded metal connections or repeated servicing.</td><td>Manufacturer's hole size, length, base material and validation method.</td></tr>
<tr><td>Hex, flange, locking, captive and T-slot nuts; rivet nuts</td><td>General access, load distribution, rotation resistance or one-sided installation as designed.</td><td>Pitch, height, across-flats size, engagement, slot geometry and installation tool.</td></tr>
<tr><td>Flat washer, wide washer, shim, spacer and standoff</td><td>Load distribution, fine axial adjustment, separation or fastening through an integrated thread.</td><td>Inside/outside diameter, thickness or length, internal/external threads and contacting parts.</td></tr>
</tbody></table>
<p><strong>M3 clearance</strong> on a drawing describes a through-hole for an M3-family screw. An M3 tapped hole is a different interface, and M3 alone does not identify the drive. The REV Color Sensor V3 has two clearance mounting holes at 32 mm centres. Select the mounting screw and driver from the purchased screw head. Very small screws visible underneath the housing are separate components. The consulted drawing does not identify their drive or size, so mark those service details unconfirmed until the manufacturer responds. Apply the same distinction to servos, motors and other sensors.</p>
<h4>Documentation and related lessons</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/fastener-guide.html">GM0 · fasteners</a></li>
<li><a href="https://www.bossard.com/global-en/knowledge-hub/resources/technical-information/preload-and-tightening-torque/">Bossard · torque and preload</a></li>
<li><a href="https://www.revrobotics.com/content/docs/REV-31-1557-DR.pdf">REV · Color Sensor V3 drawing</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999707">FTC workshop: tools, safety and budget</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999711">goBILDA, REV DUO and FTC mechanical components</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999477">FTC sensors</a></li>
</ul>
$english$),
 (999710, $english$
<h2>Sheet metal, structural profiles, printed plastic and manufacturing</h2>
<p>Sheet material is thin relative to its other dimensions. Steel and aluminium sheets behave differently according to alloy, condition and thickness. A structural profile repeats a cross-section along its length. Bending a flange along a plate edge moves material away from the neutral axis and can increase stiffness in the relevant direction without increasing thickness everywhere. Start with the load path and geometry before selecting a manufacturing process.</p>
<table><thead><tr><th>Material and form</th><th>Robot application</th><th>Question before manufacturing</th></tr></thead><tbody>
<tr><td>Aluminium profile</td><td>Chassis, cross-members, arms and lightweight reinforcement.</td><td>Where does the load enter and how does it reach the other parts? Can a cross-member be replaced without dismantling the robot?</td></tr>
<tr><td>Aluminium or steel sheet</td><td>Plates, bent brackets and mounting surfaces. Steel may justify its mass locally through stiffness or wear requirements.</td><td>Which alloy and thickness are required? How do holes, bend radius, edges and flatness affect performance?</td></tr>
<tr><td>Polycarbonate</td><td>Guards, guides and visible prototypes.</td><td>Where do washers press and where can deformation begin? Allow for installation and thermal movement.</td></tr>
<tr><td>3D-printed component</td><td>Spacers, sensor mounts, guides and templates; selected functional parts after appropriate testing.</td><td>Does loading separate layers? Can screw pressure deform the plastic over time? What happens with heat and repeated loading?</td></tr>
</tbody></table>
<h3>When to cut, drill or change the process</h3>
<p>For a single part, a kit component or marking template may provide enough precision. For repeated plates, compare fixtures, CNC cutting and external manufacturing. Ask the supplier about achievable tolerances, accepted materials, internal corner radii and drawing requirements. A sheet-metal flat pattern depends on bend radius, tooling, thickness and bend compensation. Make a small bending sample before committing to a batch. For printed holes and inserts, test coupons with several dimensions using the final orientation and material.</p>
<p><strong>Why deburr?</strong> Burrs can cut cables, prevent faces seating flat and alter measurements. Inspect visually and test the finished part against a reference component. The workshop defines equipment, workholding and protection for the material. Clamp work for drilling. Stop machinery according to its instructions before measuring, adjusting or removing chips.</p>
<p><strong>Decision example.</strong> A sensor bracket flexed in testing. Compare a version with a bent flange against a kit angle bracket. Film end displacement under the same force and measure replacement time. Then move the cable through the mechanism's travel to check that reinforcement has not blocked its route.</p>
<p><a href="https://gm0.org/en/latest/docs/design-skills/cad.html">Game Manual 0 · design and manufacturing models</a> · <a href="https://www.osha.gov/etools/woodworking/production/machines-tools/drill-press">OSHA · drill-press workholding</a> · <a href="https://ftcprogrammingatlas.com/node/999716">Manufacturing drawings and the first part</a></p>
<h3>Gallery and demonstrations</h3>
<div data-atlas-embed="media" data-atlas-id="455"></div>
<div data-atlas-embed="media" data-atlas-id="456"></div>
<div data-atlas-embed="media" data-atlas-id="457"></div>
<div data-atlas-embed="media" data-atlas-id="458"></div>
<h3>Select the process from the part's requirements</h3>
<p>Imagine one sensor mount in three forms. A correctly designed aluminium plate can provide a rigid mounting interface and many service cycles. A printed mount can follow a housing shape and incorporate cable guides, making revisions convenient. A cardboard template checks access and dimensions with little investment. Start with the template for a geometry check. For the final part, evaluate loads, temperature, impacts, flatness and what must be replaceable in the pit.</p>
<p>Sheet material means an alloy, thickness and process. Two silver-looking pieces can respond differently to bending; assembled stiffness also depends strongly on geometry. A flange or rib increases stiffness in a particular direction. Compare equal material mass in a flat plate and an open profile. Ask the workshop for realistic tolerances, minimum process radius, exact material and a sample. Show bend direction and reference faces on the drawing. Follow the workshop's machine training, workholding, protection and chip-removal procedure.</p>
<h3>FDM printing and the slicer workflow</h3>
<p>An FDM printer deposits tracks of molten material. Bonds between tracks and layers depend on material, profile, geometry and process. Draw the force on the component and identify where it tends to separate layers. A vertical thin tab loaded in bending near its base may fail along a horizontal plane. A different orientation may allow perimeter paths to follow the loaded region. Test two orientations of the same geometry and measure displacement under controlled conditions. Select the orientation that meets stiffness and contact-quality requirements.</p>
<p>The workflow is to model a solid, export STL or 3MF as required, select printer and material profiles, orient the part and inspect every critical region in Preview before manufacturing. After cooling, measure holes and faces, perform a controlled fit check and record the result. Retain the native model and reproducible slicer project. STL carries the discretized shape; a slicer project may also retain orientation and settings, depending on format and application.</p>
<h3>Open and enclosed printers: compare using your parts</h3>
<table><thead><tr><th>Model</th><th>Construction</th><th>Practical comparison</th></tr></thead><tbody>
<tr><td>Bambu Lab A1 mini</td><td>Open moving-bed printer; nominal 180 × 180 × 180 mm volume.</td><td>Sensor brackets, templates and prototype spacers. Place the longest part on the virtual bed, including any required margin.</td></tr>
<tr><td>Original Prusa MINI+</td><td>Compact moving-bed printer, open in its basic configuration; an enclosure option also exists.</td><td>Check consumables, calibration and handing a PrusaSlicer profile to another student.</td></tr>
<tr><td>Bambu Lab P1S</td><td>Enclosed P1-series model.</td><td>Compare medium-part workflows and materials approved for the exact configuration. Check requirements before abrasive filaments.</td></tr>
<tr><td>Bambu Lab X1 Carbon</td><td>Enclosed X1-series model; manufacturing ended according to the manufacturer's announcement.</td><td>A workshop may already own one. Compare maintenance and replacement-part availability when evaluating another machine.</td></tr>
<tr><td>Bambu Lab X2D</td><td>Officially documented main and auxiliary extrusion systems with different roles.</td><td>Determine whether the project needs different support material or mainly produces simple parts.</td></tr>
</tbody></table>
<p>The name “X2C” in the original discussion was treated as a possible model-name mix-up. Use official X2D or X1 Carbon information and read the label on the school's actual unit. These examples support comparison rather than establish a purchasing ranking. For an open moving-bed printer, measure the table and the physical travel needed in front and behind. Retain the manufacturer's service clearance. An enclosure can help some processes and separate people from moving parts, while particle and vapour exposure controls must be planned for the room, material and laboratory procedure. NIOSH describes source controls and practices for schools and makerspaces.</p>
<h3>Materials: read the actual spool data</h3>
<ul><li><strong>PLA:</strong> useful for templates and geometric prototypes under suitable conditions. Evaluate deformation under load and temperature before robot use, especially near motors or during hot transport.</li><li><strong>PETG:</strong> a candidate for test parts and selected brackets. Test bridges, stringing and fastener contact. Settings depend on the exact material and printer.</li><li><strong>TPU:</strong> suitable for selected flexible applications. Select hardness and profile from its data. Confirm feed-path compatibility and measure both free dimensions and dimensions under a defined load.</li><li><strong>ABS, ASA and engineering materials:</strong> check printer compatibility, temperature control and workshop exposure measures. Filled filaments may need abrasion-resistant components and specified storage. Choose them for a demonstrated requirement.</li></ul>
<h3>Practical course: coupon, prototype and validation</h3>
<ol>
<li>Create a coupon with four holes around the target size and four readable labels. Use small variations appropriate to the process. Place it on the bed and check units, bounds and layers.</li>
<li>Select a workshop-validated profile and known material. Inspect hole outlines, thin walls, layer connections and supports in Preview. Save the project with printer and revision identifiers. Establish operating boundaries, protection and supervision.</li>
<li>Print one sample. After cooling, measure the holes and test the real screw. Check shape, orientation and first-layer burrs before deciding on compensation.</li>
<li>Revise the fit from observations and print the bracket in two orientations. Support both identically, apply the approved load and measure displacement at the same point. Measure again after unloading.</li>
<li>Compare with sheet material or another feasible process. Record total time, tolerance importance and service time. Decide which version belongs on the robot and which remains a prototype spare.</li>
</ol>
<p><strong>Handover.</strong> Supply the native file, slicer export, saved project, photographs of orientation, first article and installation, plus a hole-measurement table. Ask a teammate to reproduce the slicing configuration with the chosen profile. If Preview reveals missing regions or inaccessible supports, revise the geometry and instructions. Mark untested loads and temperatures as unknown.</p>
<h3>Slicer workshop: questions before printing</h3>
<p>Begin with the face that controls location on the robot. A face printed flat may offer repeatable seating on a profile. Check whether the first layer expands the outline locally. A chamfer or documented compensation may improve a fit. For a horizontal hole, inspect the top of its circular profile. A modified shape, temporary support or different orientation may improve the result; verify the choice with a coupon.</p>
<p>Choose wall count and inspect the actual section around the screw. In a thin plate, walls can occupy almost the whole cross-section, leaving infill percentage with little effect there. In a taller volume, inspect support for top layers, infill direction and boundaries. Compare settings using the same spool and machine under known conditions. Weigh the cooled sample and compare mass with displacement in the stiffness test. Keep a simple experiment record.</p>
<p>Inspect seams and transitions where the nozzle changes section. A surface mark may matter in a locating recess, while an inaccessible cosmetic defect may be acceptable if process and strength requirements are met. Check that supports can actually be removed. An open section or two-piece design may make an otherwise hidden cavity inspectable. Include the fasteners and inserts of a multipart assembly in the BOM.</p>
<p>Compare estimated time with elapsed production time, including preparation, cooling and measurement. A nominal 30-minute print can occupy an hour of workshop workflow. For eight identical parts, consider the consequences of one detaching after printing starts. The workshop decides how failures are handled and when smaller batches are preferable. Preserve bed positions when investigating differences across a build plate.</p>
<h3>Exercise: choose between three processes</h3>
<p>You must deliver a guide in five days. One version holds a cable, another supports a sensor and a third receives repeated accidental field contact. Compare cardboard, thermoforming or cutting in suitable material, and FDM where appropriate. For each option identify a geometry test, a stiffness test and a removal check. Keep two revisions with one controlled change so the observed effect can be explained.</p>
<p>The deliverable is a process choice with reasons and the required materials and machines. For external manufacture, attach a drawing and prototype measurements using the same references as incoming inspection. Before sending, check material identification and overall dimensions. After testing, update actual duration, consumption and critical dimensions in the production record.</p>
<p><strong>Consumption record.</strong> Log the material, colour or batch when relevant, elapsed time, mass and bed location. If the build plate changes, record the adhesion check. If a part fits cold but loses position under representative conditions, retain both measurements and reported temperatures. Change only the variable being investigated, then repeat with identical geometry and loading.</p>
<h3>Sources and working references</h3><ul>
<li><a href="https://www.cdc.gov/niosh/docs/2024-103/">NIOSH · printing in schools and makerspaces</a></li>
<li><a href="https://cdn1.bambulab.com/documentation/quick-start-f507128172bdf/Quick%20start%20guide%20-%20A1%20mini-EN.pdf">Bambu Lab · A1 mini guide</a></li>
<li><a href="https://bambulab-us.myshopify.com/products/p1s">Bambu Lab · P1S</a></li>
<li><a href="https://blog.bambulab.com/two-extruders-one-purpose-what-is-x2d-direct-drive-extrusion-and-auxiliary-extrusion/">Bambu Lab · X2D extrusion systems</a></li>
<li><a href="https://blog.bambulab.com/the-x1-series-is-eol-the-standard-it-set-will-remain-forever/">Bambu Lab · X1 manufacturing announcement</a></li>
<li><a href="https://www.prusa3d.com/en/product/original-prusa-mini-semi-assembled-printer/">Original Prusa MINI+ · details</a></li>
<li><a href="https://gm0.org/en/latest/docs/custom-manufacturing/3d-printing.html">GM0 · 3D printing</a></li>
<li><a href="https://commons.wikimedia.org/wiki/File:DG_%E6%9D%B1%E8%8E%9E_DongGuan_%E5%8D%97%E5%9F%8E%E5%8D%80_Nancheng_%E9%B4%BB%E7%A6%8F%E8%B7%AF_HongFu_Road_%E6%9D%B1%E8%8E%9E%E4%BA%AC%E6%9D%B1%E5%95%86%E5%A0%B4_JD_Mall_Electronics_Showroom_3D_printers_December_2024_R12S_06_%28cropped%29.jpg">Bambu Lab A1 mini · NAS 238 WMMNO · Wikimedia crop</a></li>
</ul><h4>Image attribution</h4><ul>
<li><a href="https://commons.wikimedia.org/wiki/File:DG_%E6%9D%B1%E8%8E%9E_DongGuan_%E5%8D%97%E5%9F%8E%E5%8D%80_Nancheng_%E9%B4%BB%E7%A6%8F%E8%B7%AF_HongFu_Road_%E6%9D%B1%E8%8E%9E%E4%BA%AC%E6%9D%B1%E5%95%86%E5%A0%B4_JD_Mall_Electronics_Showroom_3D_printers_December_2024_R12S_06_%28cropped%29.jpg">Bambu Lab A1 mini · NAS 238 WMMNO · Wikimedia crop</a> · <a href="https://creativecommons.org/licenses/by-sa/4.0/">license</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/custom-manufacturing/3d-printing.html">Part split for printing · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/custom-manufacturing/3d-printing.html">Printed part after assembly · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
<li><a href="https://www.youtube.com/watch?v=ANH4Ir29lh0">A1 mini · setup, slicing and first print on YouTube</a></li>
</ul>
<h3>FDM materials and the property that decides the application</h3>
<table><thead><tr><th>Filament family</th><th>FTC trial</th><th>What a coupon reveals</th></tr></thead><tbody>
<tr><td>PLA, PLA Tough and impact formulations</td><td>Templates, mock-ups and prototypes; commercial formulations differ.</td><td>Flatness, hole error, flex and behaviour at the anticipated temperature.</td></tr>
<tr><td>PETG, sometimes called “PTG”, and PCTG</td><td>Guides, test mounts and selected guards.</td><td>Deformation near screws, layer bonding, hole quality and bridging.</td></tr>
<tr><td>ABS and ASA</td><td>Housings and brackets evaluated for temperature; ASA is sometimes selected for UV exposure.</td><td>Shrinkage, corner lifting and cooled dimensions. Select printer and exposure controls from the data and workshop procedure.</td></tr>
<tr><td>TPU and TPE</td><td>Flexible intake elements, pads, guards and prototype belts; Shore A describes hardness.</td><td>Force versus deformation, recovery, wear and pitch retention under tension. Shore hardness alone does not establish tooth durability.</td></tr>
<tr><td>PA, PA-CF, PA-GF and PET-CF</td><td>Candidate functional parts after checking purpose and profile availability. Short fibres can increase specified stiffness without making a print isotropic.</td><td>Moisture, layer direction, impact brittleness, tolerances and nozzle/feed compatibility.</td></tr>
<tr><td>PC and PC blends</td><td>Temperature and impact trials with a suitable printer, bed and enclosure.</td><td>Dimensional stability and layer adhesion for the exact formulation.</td></tr>
<tr><td>PP, HIPS, PVA/BVOH and support materials</td><td>Selected flexible or support applications with verified adhesion and material compatibility.</td><td>Distortion, compatibility, drying, support removal and repeatability.</td></tr>
</tbody></table>
<p>Record the exact brand and formulation before comparing spools. Heat-deflection behaviour, tensile strength, elongation, specimen orientation and moisture condition describe different properties. With the same bench fixture, approved load and lever arm, compare two orientations. Record loaded displacement, residual displacement and cracks after repetition. Near a motor or battery, evaluate deformation under actual operating conditions using the workshop procedure. The Prusa guide and spool data provide starting points for selecting a profile.</p>
<h4>Documentation and related lessons</h4><ul>
<li><a href="https://help.prusa3d.com/filament-material-guide">Prusa · filament guide</a></li>
<li><a href="https://gm0.org/en/latest/docs/custom-manufacturing/3d-printing.html">GM0 · 3D printing</a></li>
<li><a href="https://www.cdc.gov/niosh/docs/2024-103/">NIOSH · schools and makerspaces</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999713">Shafts, bearings, gears, belts and chain</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999714">CAD assemblies: mates, travel and interference</a></li>
</ul>
<h3>Further workshops</h3><ul><li><a href="https://ftcprogrammingatlas.com/node/999728">Industrial materials and structural manufacturing</a></li></ul>
<h3>From CAD file to installed part: FDM printing instructions</h3>
<ol>
<li><strong>Prepare the model.</strong> Save the revision, export 3MF or STL and identify a control dimension. Decide which bodies are printed separately and assembled later.</li>
<li><strong>Open the slicer.</strong> Select the exact printer, nozzle diameter, plate and installed filament. In Bambu Studio select the machine, plate and spool configurations. In PrusaSlicer select <strong>Printer</strong>, <strong>Filament</strong> and <strong>Print settings</strong>. Reconfirm all profiles when opening someone else's 3MF.</li>
<li><strong>Check scale.</strong> Compare a known side against the drawing in millimetres. Always confirm STL's unit convention. After rotation, XYZ bounds describe the oriented envelope, so measure the relevant feature direction.</li>
<li><strong>Orient the part.</strong> Consider stability, mounting faces and load direction. Inspect horizontal holes, bridges, the bottom layer and support access. Add supports and brim when required by geometry and profile. Check flat seating and material around mounting screws.</li>
<li><strong>Choose a validated working profile.</strong> Check perimeters, layer height, material around holes and loaded regions. Follow spool data, ventilation requirements and workshop controls. Save the slicer project with the part revision.</li>
<li><strong>Slice and inspect Preview.</strong> Use <strong>Slice Plate</strong> in Bambu Studio or <strong>Slice now</strong> in PrusaSlicer. Inspect the first layer, narrow gaps, thin walls, supports and top surfaces. If a rib disappears or a hole closes, correct the model or profile and slice again.</li>
<li><strong>Send to the correct machine.</strong> Prepare the cool plate according to its instructions. Confirm that physical nozzle, material and plate match the project. Use the connected Bambu <strong>Print Plate</strong> workflow or the approved compatible local export. In PrusaSlicer use <strong>Export G-code</strong> or a configured compatible transfer. Recheck machine and part before starting.</li>
<li><strong>Observe the first layer.</strong> Check adhesion and line shape without touching moving or hot parts. Stop through the machine controls for detachment, material collecting around the nozzle or displaced work. Follow the workshop's recovery procedure.</li>
<li><strong>Cool, measure and fit the first article.</strong> Remove it using the plate's recommended method. Check flatness, width, thickness, hole size and spacing. On an assembly prepared for servicing, inspect fastener, cable and moving-part access. Record material, profile, orientation and revision. Print a new sample after a change before making the batch.</li>
</ol>
<p><strong>Troubleshooting example.</strong> A nominal 4.5 mm hole measures 4.2 mm while a 60 mm side is correct. The error is local. Inspect first-layer burrs, hole orientation and Preview contours. Measure several positions and print a hole-size coupon to calibrate the fit. Scaling the whole component would also change its 32 mm hole spacing.</p>
<ul>
<li><a href="https://help.prusa3d.com/article/first-print-with-prusaslicer-2-9_1753">Prusa · first print with PrusaSlicer</a></li>
<li><a href="https://csm.bblcdn.com/hub/4668d0ca43994ff3bff4b37f1a65c2e7.pdf#page=46">Bambu Lab · starting a print from Bambu Studio</a></li>
</ul>
<p><a href="https://ftcprogrammingatlas.com/node/999712">Continue with CAD formats and conversion steps.</a></p>
$english$),
 (999711, $english$
<h2>goBILDA, REV DUO and the components on the bench</h2>
<p>A kit supplies a dimensional system. Compatibility means matching holes, shafts, seating faces and assembly space. A team can combine systems when an appropriate interface exists and the components meet the season's requirements. Follow the mechanical interfaces through the complete assembly rather than matching only one diameter.</p>
<table><thead><tr><th>Feature</th><th>goBILDA</th><th>REV DUO</th></tr></thead><tbody>
<tr><td>Structure</td><td>Products such as 1120 U-Channel, plates and brackets with repeatable hole patterns. Download the exact SKU drawing before designing a plate.</td><td>15 mm slotted extrusion with repositionable mounts. Documentation describes M3 hex-head screws in the slot.</td></tr>
<tr><td>Fasteners</td><td>M4 appears in many components. Distinguish clearance holes from tapped holes.</td><td>Ecosystem-specific M3 fastening. Orient the head correctly and preserve wrench access.</td></tr>
<tr><td>Shafts and transmission</td><td>Products for 8 mm REX shafts. Match the particular rounded profile explicitly across shafts, hubs and bearings.</td><td>5 mm hex is common in DUO. Check shaft, bearing, hub and sprocket or pulley together.</td></tr>
<tr><td>First assembly</td><td>The <a href="https://www.gobilda.com/ftc-starter-kit-2026-2027-season/">2026–2027 FTC Starter Kit</a> provides its specific parts list and documentation.</td><td>The <a href="https://docs.revrobotics.com/duo-build/ftc-starter-kit-chain-drivetrain">REV chain drivetrain guide</a> shows components and assembly order.</td></tr>
</tbody></table>
<h3>Component dictionary with examples</h3>
<ul><li><strong>U-channel:</strong> three faces in one component, used as a cross-member or support. A <strong>plate</strong> is flat and can connect components on a common face.</li><li><strong>Gusset and angle bracket:</strong> reinforce a joint and spread its fasteners farther apart. A single attachment point may allow pivoting.</li><li><strong>Shaft:</strong> supports or transmits rotation. A <strong>hub</strong> connects it to a wheel, pulley, arm or disc. A <strong>coupling</strong> joins shafts and must match their sizes, profiles and permitted misalignment.</li><li><strong>Bearing:</strong> guides rotation using rolling elements. A <strong>bushing</strong> uses sliding contact. Support the component and locate the load according to its documentation.</li><li><strong>Shaft collar, E-clip and spacer:</strong> control position along the shaft. A bearing can guide rotation while still allowing axial migration if retention is missing.</li><li><strong>Sprocket:</strong> works with chain. A <strong>timing pulley</strong> works with the corresponding belt profile. A <strong>gear</strong> meshes directly with another gear. Similar outside diameters do not establish compatibility.</li></ul>
<p><strong>Combining kits.</strong> To attach REV extrusion to a goBILDA frame, draw an adapter plate with both patterns, end access and wrench clearance. If holes are too close, reposition the adapter or change its geometry. Print a 1:1 template before manufacturing and verify its scale against the physical components.</p>
<p>Choose an ecosystem using existing stock, spare parts, tools and supply lead time. Compare inventories and documentation for REV, goBILDA, Studica, AndyMark, TETRIX and custom manufacture. Validate critical components against the applicable season manual, including construction, allowed parts, dimensions and inspection requirements.</p>
<p><a href="https://gm0.org/ro/latest/docs/hardware-components/kit-and-hardware-guide/">Game Manual 0 · kit guide</a> · <a href="https://docs.revrobotics.com/duo-build/structure/intro/15mm-extrusion">REV · 15 mm extrusion</a> · <a href="https://www.gobilda.com/8mm-rex-shaft-starter-pack/">goBILDA · REX shafts</a> · <a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · season manual</a> · <a href="https://ftcprogrammingatlas.com/node/999713">Choose a transmission</a></p>
<h3>Gallery and demonstrations</h3>
<div data-atlas-embed="media" data-atlas-id="459"></div>
<div data-atlas-embed="media" data-atlas-id="460"></div>
<div data-atlas-embed="media" data-atlas-id="461"></div>
<div data-atlas-embed="media" data-atlas-id="462"></div>
<div data-atlas-embed="media" data-atlas-id="463"></div>
<h3>Reading a modular system</h3>
<p>A mechanical ecosystem defines hole positions, shaft retention, motor placement and mounting planes. Before buying, trace a simple load path: wheel to shaft, shaft to bearings, bearings to mounts, mounts to chassis. Identify the exact parts between those stages. A catalogue becomes easier to use when turned into an interface map. For each connection, describe geometry, thread, dimension, tolerance and tool approach.</p>
<h3>goBILDA: channel, hole patterns and shaft families</h3>
<p>Perforated channel offers repeatable locations for brackets and plates. Consult the complete SKU drawing because series, hole placement and channel shape determine bearing and fastener clearance. Common FTC families include metric patterns with 16 mm references or subdivisions at certain interfaces, and REX shaft components. Check every interface separately. The mounting pattern, bore shape and outside seating diameter solve different problems.</p>
<p>Open a channel drawing beside a bearing-mount drawing and identify the face locating the bearing. Add the exact shaft and hub drawings. For a round-bore bearing with a profiled shaft, the shaft's supported region and the recommended arrangement matter. A torque-transmitting hex or REX interface must also match its mating component. A collar establishes axial position; a drive hub transmits torque under specified conditions. Keep SKU and revision for every component in the BOM.</p>
<h3>REV DUO: slotted extrusion and compact interfaces</h3>
<p>REV extrusion can allow adjustment along its length with the correct fastener arrangement. Perforated and slotted structures offer different positioning methods. A perforated channel offers discrete locations unless a slot is designed. Extrusion allows movement within a slot, while physical references help reproduce a position. Document how nuts or fasteners enter, remaining travel after end caps are installed and which side needs tool access. DUO documentation includes structure specifications and complete assembly guides.</p>
<p>Do not infer compatibility between 5 mm REV hex shafts and goBILDA components from one shared screw size. Compare shaft profile, bearing support, installed width, axial seating and frame attachment. A shaft sliding through a component by hand does not establish torque capacity or satisfactory support in use. A meaningful test checks rotation, play and retained position after loading.</p>
<h3>AndyMark, Studica, TETRIX and mixed solutions</h3>
<p>AndyMark supplies FTC products and field components. Studica and Pitsco TETRIX have their own families. The season manual determines robot eligibility. A component from a general robotics catalogue still requires verification for its season and function. If three kits already exist in the workshop, start from available mounts, quickly replenished consumables, duplicate spares and public documentation. Consider the tools carried to the pit. Label arrangements needing two similar but different wrench sizes.</p>
<p>Design an adapter only after checking both full-scale templates and contact faces. Dimension both patterns from common datums. Closely adjacent holes may leave insufficient material. An adjustment slot needs appropriate washers and clamping surfaces. Turning a two-part connection into a four-part stack changes stiffness and how nuts are held. Evaluate the combined assembly before accepting the adapter.</p>
<h3>Laboratory: a wheel support in two ecosystems</h3>
<ol>
<li>Select a wheel, shaft and two bearings from a documented system. Record name, code and reference dimensions from each drawing. Explain its support and the feature controlling axial movement.</li>
<li>Draw a simple cross-section with the fixed face, shaft and rotating components identified. Measure available width and compare it with catalogue shaft length.</li>
<li>Select an alternative frame, such as REV extrusion. Preserve the first physical version while checking templates. Design an intermediate plate and photograph the full-scale overlay.</li>
<li>Distinguish installed quantity from pack quantity. Four arms with two spacers each require eight spacers. Four per pack means two packs for assembly; list the spare allowance separately.</li>
<li>With power isolated, check manual rotation and the planned shaft-removal direction. Bring a wrench to every fastener and identify access hidden by the adapter. Record service clearance in CAD.</li>
<li>Hand over both versions with mass, disassembly time and the hardest component to replace. For a prototype, availability may dominate. In an integrated robot, service access can determine the whole frame layout.</li>
</ol>
<p><strong>Ordering check.</strong> “8 mm bearing” is incomplete: width, outside diameter, flange and mounting conditions remain unspecified. A stock bearing may fit the shaft but fail to fit the plate seat. Record inside diameter, outside diameter, width, SKU, relevant shielding and orientation. Attach the drawing and check every dimension when changing suppliers.</p>
<p><strong>Diagnosis exercise.</strong> A new wheel module sits 2 mm farther outward. The old drawing used a generic spacer. Check bearing model and collar position, measuring from the fixed chassis face. Correct the component controlling that dimension. Moving an unrelated support might restore track width while creating another collision.</p>
<h3>Drawing workshop: five components in one section</h3>
<p>Search first by function. A motor mount fixes the stationary housing. A pillow block locates a bearing relative to the frame. A shaft collar limits axial movement as specified. A spacer establishes separation. A hub connects a wheel or pulley to a shaft when designed to transmit torque. Similar curved bodies with two screws can perform different jobs; decide from the installation drawing.</p>
<p>Create a sheet for each item: ordering code, interface on one side, interface on the other and dimensions that change the assembly if another family is substituted. A 10 mm spacer with the wrong bore retains its length but cannot accept the screw. Equal-width bearings can have different outside diameters. A motor adapter with the same hole spacing but different thickness shifts the sprocket position.</p>
<p>For a motor, compare front and sectional views. The front identifies diameters and attachment pattern; the section shows shaft projection, usable shaft length and housing clearance. Add connector volume and the cable exit path. Pins facing a chassis wall may require repositioning the motor. A checked full-scale template and a physical connector mock-up expose this before assembly.</p>
<h3>Procurement exercise: two routes</h3>
<p>Route A retains the existing channel and adds bearings, collars and fasteners. Route B reuses team extrusion and buys an adapter and missing tools. Calculate requirements for a complete module and a spare. Record pack counts, supplier-reported lead times, stock already available and dimensions dependent on custom parts. Purchased sets may already leave spare components after assembly. Include the effort of verifying look-alike parts with different SKUs.</p>
<p>Ask another person to recreate the BOM from the exploded drawing. They check that every callout identifies a component and all paired parts are present. An intake rotor may have end bearings, internal spacers and a collar visible only in the final photograph. Missing that collar delays assembly after the frame is built. Review the list before ordering.</p>
<p>Define two first-assembly training outcomes. For slotted extrusion, a student demonstrates fastener insertion and repeatable positioning with a ruler. For modular channel, they identify locating holes and holes retained for access. Handover is complete when the team can rebuild the module from the documents, identified stock and specified tools.</p>
<p><strong>Incoming inspection.</strong> Compare the product with the catalogue image, quantity, SKU and critical dimension. Check whether fasteners are included. Record date, inspector and stock location. Retain a label photograph for the next order.</p>
<h3>Sources and working references</h3><ul>
<li><a href="https://ftc-resources.firstinspires.org/ftc/team">FIRST · team resources</a></li>
<li><a href="https://docs.revrobotics.com/docs/duo/help-and-how-to/build-guides">REV · DUO build guides</a></li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/index.html">GM0 · mechanical kits</a></li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/gobilda.html">goBILDA channel · Game Manual 0</a></li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/rev-robotics.html">REV DUO extrusion · Game Manual 0</a></li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/tetrix.html">TETRIX channel · Game Manual 0</a></li>
</ul><h4>Image attribution</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/gobilda.html">goBILDA channel · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/rev-robotics.html">REV DUO extrusion · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/tetrix.html">TETRIX channel · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
<li><a href="https://www.youtube.com/watch?v=VEsEABpYYUg">goBILDA · FTC StarterBot Base BIOBUZZ on YouTube</a></li>
<li><a href="https://www.youtube.com/watch?v=Azqc3gvZ0LM">REV Robotics · Starter Bot BIOBUZZ on YouTube</a></li>
</ul>
<h3>Mechanical catalogue: beams, plates, mounts, spacers and hubs</h3>
<table><thead><tr><th>Component</th><th>Robot function</th><th>Interface checks</th></tr></thead><tbody>
<tr><td>Beam, U-channel, rectangular tube, slotted profile, plate and gusset</td><td>Carry loads, provide mechanism space, resist torsion, allow adjustment or reinforce a corner according to geometry.</td><td>Width, height, thickness, hole pitch and orientation, internal access, datum planes and assembled stiffness.</td></tr>
<tr><td>Side, front or remote-shaft servo mount; ServoBlock</td><td>Supports the housing. A documented bearing-supported shaft can route lateral arm loads into the frame. Some ServoBlocks have Axon MINI variants.</td><td>Servo model, mounting tabs, driver depth, spline, centre screw, shaft support and cable access.</td></tr>
<tr><td>Short/long horn, perforated disc and clamping horn</td><td>Transfers rotation to an arm or linkage. Ideally perpendicular loading gives 40 N from 0.8 N·m at 20 mm, or 20 N at 40 mm.</td><td>Spline, centre screw and end-of-travel geometry. A larger attachment radius increases travel for a given angle.</td></tr>
<tr><td>Clamping, set-screw, flange and hex/REX hubs</td><td>Attach a wheel or pulley to a shaft through clamping, local pressure, mounting patterns or profile engagement.</td><td>Exact bore/profile, pattern, axial position, allowed torque and wrench access.</td></tr>
<tr><td>Idler bearing hub, collar, coupling, plain spacer and threaded standoff</td><td>Relative rotation, axial retention, shaft connection, separation or threaded fastening.</td><td>Identify rotating and stationary parts, face stack, threads and service dimensions.</td></tr>
</tbody></table>
<h3>REV, goBILDA and Axon servos</h3>
<p>The REV Smart Robot Servo family has manufacturer-documented operating configurations. goBILDA's 2000 series includes dual-mode servos with speed and torque variants; the distinct 2000-0025-0502 example provides five turns in its positional mode. Compare the exact SKU before selecting a horn. Axon MAX+ and MINI+ are archived products sometimes called “MK1” informally. MAX MK2 and MINI MK2 have their own documentation, three-pin PWM connections and separate analogue output where provided. Use the label and product-specific programmer. For paired hood servos, mark direction, neutral position and actual attachment spacing. Check installed angles, travel margins and whether the arms oppose each other under load.</p>
<p>A positional servo closes a local position loop. A servo configured for continuous rotation interprets commands according to that mode. A separate analogue signal can provide a physical measurement when voltage range is compatible and calibration is performed on the robot. An arm directly attached to a horn can load the output sideways. Measure with the housing rigidly fixed and external support checked before attributing error to tuning.</p>
<h3>Geared DC motors</h3>
<p>REV HD Hex with UltraPlanetary illustrates a modular planetary gearbox. goBILDA Yellow Jacket variants provide documented gearbox ratios. REV Core Hex illustrates how output geometry changes packaging. Other arrangements include spur gears, right-angle reduction, external transmission and direct coupling. Compare shaft shape, flange, fasteners, usable projection, loaded current and speed, encoder and cable path. Total reduction multiplies stage ratios. Encoder counts specified at the motor shaft must be converted through internal and external reductions. Counts already specified at gearbox output need only downstream stages. Confirm by measuring one physical revolution.</p>
<h4>Reference images</h4>
<div data-atlas-embed="media" data-atlas-id="499"></div>
<div data-atlas-embed="media" data-atlas-id="500"></div>
<div data-atlas-embed="media" data-atlas-id="501"></div>
<h4>Documentation and related lessons</h4><ul>
<li><a href="https://www.gobilda.com/servoblocks">goBILDA · ServoBlocks</a></li>
<li><a href="https://www.gobilda.com/2000-series-5-turn-dual-mode-servo-25-2-torque/">goBILDA · 2000-series servo example</a></li>
<li><a href="https://docs.revrobotics.com/ion-build/motion/servos/smart-robot-servo">REV · Smart Robot Servo</a></li>
<li><a href="https://www.revrobotics.com/rev-41-1600/">REV · HD Hex UltraPlanetary</a></li>
<li><a href="https://docs.axon-robotics.com/archive/max">Axon · archived MAX+</a></li>
<li><a href="https://docs.axon-robotics.com/servos/max.md">Axon · MAX MK2</a></li>
<li><a href="https://docs.axon-robotics.com/servos/mini.md">Axon · MINI MK2</a></li>
<li><a href="https://gm0.org/en/latest/docs/power-and-electronics/motor-guide/motor-glossary.html">GM0 · motor families</a></li>
<li><a href="https://gm0.org/en/latest/docs/power-and-electronics/servo-guide/usage-tips.html">Image source · ServoBlock and horn</a></li>
<li><a href="https://creativecommons.org/licenses/by-nc/2.0/">Game Manual 0 image license</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999714">CAD assemblies: mates, travel and interference</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999483">FTC hardware wiring and connections</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999713">Shafts, bearings, gears, belts and chain</a></li>
</ul>
<h3>Motors, wheels and BOM units</h3>
<p>RPM means revolutions per minute; TPS means encoder ticks per second. Conversion depends on the measured shaft and ticks per revolution under the actual SDK/counting configuration. At 560 ticks per measured revolution, 1,400 TPS equals 150 rpm. A downstream 2:1 reduction gives an ideal 75 rpm output. With 28 motor-shaft ticks and an actual 19.2:1 internal ratio, gearbox output corresponds to 537.6 ticks per revolution before another stage. This fractional value expresses the average ratio. Confirm the quadrature edge-counting convention. No-load speed, loaded speed, current and stall torque describe different operating conditions.</p>
<p>Distinguish brushed DC motors with separate encoders, planetary and spur gearmotors, right-angle outputs, brushless motors with documented controllers, and positional or continuous servos. Season eligibility is specific to model and accepted configuration. Record a feedback servo by model, spline, supply, range and any analogue signal. Preserve component mass, permitted speed and service access to screws, wiring and gearbox.</p>
<p>Traction wheels provide longitudinal grip; omni wheels use rollers for easier lateral motion; mecanum wheels use angled rollers for omnidirectional driving. Compliant and Gecko wheels are often considered for intakes. Boot wheels, paddles, foam and elastic elements have different contact, compression and wear behaviour. Passive odometry wheels measure local travel without driving the robot. Guide rollers, flanges and casters have other functions. In a flywheel distinguish contact wheel, inertia disc, hub and driven rotor. Mass, radius, eccentricity, surface and rated speed matter for each. A compliant wheel qualified for a slow intake requires separate qualification for fast rotation.</p>
<p><strong>Navigable inventory.</strong> Use goBILDA Motion, Structure, Hardware, Wheels, Servos and Linear Motion sections, and REV DUO structure, motion and control documentation. Record SKU, family, function, drawing, CAD model, material, interface, tool, mating part and approved alternatives. A column simply labelled “hub” can confuse a drive hub with a Control Hub: name function and interface explicitly. Manufacturer catalogues index product families that change over time.</p>
<h4>Documentation and related lessons</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/power-and-electronics/motor-guide/motor-glossary.html">GM0 · motor catalogue</a></li>
<li><a href="https://www.gobilda.com/">goBILDA · component catalogue</a></li>
<li><a href="https://docs.revrobotics.com/docs/duo/help-and-how-to/build-guides">REV · DUO catalogue and guides</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · BIOBUZZ manual and updates</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999713">Shafts, bearings, gears, belts and chain</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999715">Chassis, arm, lift and intake design</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999483">FTC hardware wiring and connections</a></li>
</ul>
$english$),
 (999712, $english$
<h2>Parametric CAD: a first plate built from a datum</h2>
<p>CAD means computer-aided design. Model design intent: which face remains the reference, which distance must survive a dimension change and which component must fit the assembly. Use Onshape, Autodesk Fusion or the team's chosen CAD package. Educational plans depend on eligibility. Also check who can view files under the selected plan, especially where team designs need to remain private.</p>
<ol>
<li><strong>Parameters.</strong> The first example plate is 80 × 40 × 3 mm. Its demonstration clearance holes are Ø4.5 mm, centred at (12, 12) and (68, 12) mm from the reference corner. For an actual component, confirm clearance requirements and process capability.</li>
<li><strong>Sketch.</strong> Put the origin at the workshop's reference corner. Constrain sides horizontally and vertically. Dimension width, height, hole positions and diameters.</li>
<li><strong>Intent.</strong> If both end margins must remain 12 mm, dimension the second hole from the right edge or express its position as width − 12. If holes must fit an existing channel, preserve their centre spacing instead.</li>
<li><strong>Solid.</strong> Extrude 3 mm and use a Hole feature or material-removal extrusion for through-holes. Add fillets or chamfers for their function and chosen process.</li>
<li><strong>Change test.</strong> Increase width to 90 mm. With constant end margins, the second centre moves to x = 78 mm while the first stays at x = 12 mm. With a fixed 56 mm pattern, centres can remain x = 12 and x = 68.</li>
</ol>
<p><strong>Why a sketch moves or becomes redundant.</strong> An under-constrained sketch retains degrees of freedom: a line can still move or rotate. Redundant constraints impose a relationship through multiple paths. Length 80, two margins of 12 and centre spacing 56 already close the same dimension chain. Make a calculated dimension a reference and retain driving dimensions for actual requirements.</p>
<p><strong>Exercise.</strong> Derive two plate versions: fixed margins and fixed hole spacing. Save a revision, change width and hand over fully defined sketches. Explain whether each revised plate still fits the existing profile.</p>
<p><a href="https://gm0.org/en/latest/docs/design-skills/cad.html">Game Manual 0 · FTC CAD</a> · <a href="https://www.onshape.com/en/education/plans?content_download_source=Onshape_blog">Onshape · education plans</a> · <a href="https://www.autodesk.com/support/technical/article/caas/sfdcarticles/sfdcarticles/Is-there-a-free-version-of-Autodesk-Fusion.html">Autodesk · Fusion access</a> · <a href="https://ftcprogrammingatlas.com/node/999714">Place components in an assembly</a></p>
<h3>Gallery and demonstrations</h3>
<div data-atlas-embed="media" data-atlas-id="464"></div>
<div data-atlas-embed="media" data-atlas-id="465"></div>
<div data-atlas-embed="media" data-atlas-id="466"></div>
<h3>Choose a route from the required deliverable</h3>
<p>The following sessions use a different demonstration bracket, 60 × 28 × 4 mm. Place the origin at its face centre, with two holes at x = −16 and x = +16 mm on the centreline. Demonstration hole diameter is 4.5 mm. An actual robot uses approved clearance and process tolerances. Hole spacing is a 32 mm parameter that can change to 48 mm. The aim is to edit one value, regenerate and show that symmetry survives. Choose a main authoring route and compare learning workflows using this same project.</p>
<table><thead><tr><th>Application</th><th>Role</th><th>Evidence or resource</th></tr></thead><tbody>
<tr><td>Onshape</td><td>Constrained sketches, parts, assemblies and collaborative revisions in a browser.</td><td>FTC 18225 publishes introductions and tutorials; Sounder Bots demonstrates an Onshape claw workflow.</td></tr>
<tr><td>Autodesk Fusion</td><td>Parametric modelling, components, drawings and manufacturing workflows.</td><td>Autodesk courses and this lesson's exercise. Confirm team licence conditions.</td></tr>
<tr><td>SOLIDWORKS</td><td>Parametric parts, assemblies with mates and dimensioned drawings.</td><td>Dassault Systèmes publishes a robot tutorial with an assembly file and instructions.</td></tr>
<tr><td>Blender</td><td>Meshes, volume studies, presentation, animation and visual checks.</td><td>The Blender manual covers meshes, units and modifiers. Use the dimensioned solid model when the process requires STEP or a technical drawing.</td></tr>
<tr><td>FreeCAD</td><td>Local parametric sketch and part authoring.</td><td>Sketcher and Part Design documentation. Repeat the same exercise and inspect exports.</td></tr>
</tbody></table>
<p>These are documented examples rather than a survey of tool prevalence across FTC. A team video establishes that team's published workflow. For an internal choice, test parallel editing, revision recovery, STEP export and access from the team's actual devices.</p>
<h3>Session 1: the bracket sketch in Fusion</h3>
<ol>
<li>Create a design in millimetres, save it and work inside a dedicated component. Define Length = 60 mm, Width = 28 mm, Thickness = 4 mm, Pitch = 32 mm and Hole = 4.5 mm. Give parameters names another student can find.</li>
<li>Start a sketch on XY. Create an origin-centred rectangle and dimension its sides using Length and Width. Check whether it can translate. Add the appropriate geometric constraint if position is free. Let parameters describe intended changes.</li>
<li>Extrude the profile by Thickness. Create the hole sketch on the top face using construction geometry. Constrain centre spacing to Pitch and the midpoint to the origin. Make diameters equal and apply Hole.</li>
<li>Cut through and add fillets where required. Name the features. Change Pitch to 48, measure the result and restore 32. Inspect remaining edge material in both revisions and save the version used by the assembly.</li>
</ol>
<h3>Session 2: the same intent in SOLIDWORKS and Onshape</h3>
<ol>
<li>In SOLIDWORKS select MMGS, sketch on Top Plane and create a Center Rectangle at the origin. Use Smart Dimension and suitable relations. If geometry still moves, inspect relations before applying an arbitrary full lock.</li>
<li>Use Extruded Boss/Base for thickness. Create through-cuts or Hole Wizard features for the chosen standard. Locate centres through symmetry and dimensions. After a spacing change, rebuild and inspect drawings for overridden dimensions.</li>
<li>In Onshape create a document and Part Studio using millimetres. Use Sketch dimensions and constraints, then Extrude. Define variables before the features using them. Check shared access and identify versions that must remain fixed.</li>
<li>Recreate the holes with the same origin and Extrude Remove or a suitable hole feature. Create a version at Pitch = 32 and test 48 in the workspace. Compare dimensions, faces and imported geometry after the change.</li>
</ol>
<h3>Session 3: Blender and the handover route</h3>
<p>In Blender configure units and verify a known-size reference object. Build the exercise volume, position cutting cylinders by coordinates and use the documented Boolean Difference workflow. Keep an editable copy before applying modifiers. Inspect normals, object scale, open edges and geometry in the destination application. Export the required mesh and measure the expected 60 mm in the slicer. For presentation, animate assembly or export a useful image. For this exercise's manufacturing revision, create STEP and drawing from the reference solid CAD model.</p>
<p>In FreeCAD use Sketcher, a Part Design body, Pad and a through-all Pocket. Use parameters or a linked Spreadsheet for shared dimensions and check how changes propagate. An imported STEP without the original history may require remodelling from a base sketch. Supplier models can still provide accurate envelope and placement information without exposing their original sketches.</p>
<h3>Diagnosing a broken model</h3>
<p>When a feature cannot find a face after an edit, investigate the first error in the tree because later features may depend on it. A stable datum plane may be a better reference than an edge created by a fillet. If the sketch becomes over-constrained, check whether symmetry and another dimension already imply the distance. Explain what may vary and what must remain fixed. For handover, a teammate changes Pitch from 32 to 48, measures it, checks the envelope and exports a new STEP using the same units. Record successful edits and changes requiring redesign.</p>
<h3>Session 4: slots, parameters and controlled variants</h3>
<p>Save a copy of the base part. Replace one attachment with a slot allowing x-direction adjustment, keeping the round hole anchored to the datum. Control the slot's nominal centre, width and separation between semicircle centres. For a conventional rounded slot, overall length equals centre separation plus width. A 6 mm centre separation and 4.5 mm width give 10.5 mm overall length. State which length is dimensioned and evaluate travel for the actual screw.</p>
<p>Measure the outside diameter of a stock washer and model a simple representation. Check that it remains fully supported near the edge. Adjustment travel must coexist with adequate edge material. Use a reference dimension to show how the minimum margin changes as the slot widens. Material and thickness must meet the mechanical requirement. Successful regeneration alone does not establish tolerance or load capacity.</p>
<p>In Fusion, constrain the slot sketch to parameters. In SOLIDWORKS, use a slot entity or tangent arcs and lines with equivalent intent. In Onshape, compare the installed slot tool with constrained construction from arcs and lines. In FreeCAD, verify tangency and symmetry explicitly. In Blender, preserve the Boolean operand and measure the exported result in the production application. Compare thickness, length, width, centre spacing and remaining material around the slot.</p>
<h3>Session 5: supplier component, export and handover</h3>
<p>Import a real profile from the chosen catalogue. Name it with its SKU, retain the public source and record file date and revision. Measure a known dimension and check which holes or markings the simplified geometry omits. A teammate's model must represent the actual inventory variant. Confirm physical dimensions and model identity before redesigning a bracket around a discrepancy.</p>
<p>Add a dimensioned view of the bracket. Test 48 mm spacing and confirm that the drawing updates. Open the exported STEP in a separate document and measure again. Compare a print export in the slicer. Include an oriented view identifying the face seating against the profile. Capture both 32 and 48 mm versions using the same reference features.</p>
<h3>Team exercise and modelling audit</h3>
<p>Two students model the same requirement in different applications. After individual work, compare workflows: parameter changes, assembly creation and documentation may take different amounts of effort. Record where tutorials, permissions, installation or teammate support were needed. Exchange STEP files while retaining native models for revision questions. Measure imported geometry and inspect remaining sketch freedom. Explain which feature could fail after a thickness change and how it would be repaired.</p>
<p>The exercise is complete when a new student can enter one revised requirement, generate a drawing, open the export and demonstrate the changed dimension before manufacturing. Record time, workshop-accepted formats and the team's primary workflow. Public documentation should link the course and show the student's own result. This makes the comparison repeatable when software or licences change.</p>
<h3>Two checks at every revision</h3>
<p>First check scale: export a separate 20 mm square using the workshop format and measure it in the recipient's application. Investigate export and import units if the result differs substantially. Repeat until readings agree. Then check orientation: temporarily mark one template corner and follow it through drawing and printing. Use the final part code and oriented view in the production document.</p>
<p>Symmetrical holes can hide mirroring until an asymmetric connector is added. Check an asymmetric feature before acceptance. For teaching, retain starting and final versions and a short explanation of the edited parameter. Another student should be able to reproduce the exercise using the same reference dimensions.</p>
<h3>Sources and working references</h3><ul>
<li><a href="https://www.autodesk.com/learn/ondemand/collection/self-paced-learning-for-fusion">Autodesk · self-paced Fusion course</a></li>
<li><a href="https://blogs.solidworks.com/products/solidworks/robot-cad-tutorial-in-solidworks/">SOLIDWORKS · robot CAD tutorial</a></li>
<li><a href="https://www.onshape.com/en/education/student-resources">Onshape · courses and FIRST resources</a></li>
<li><a href="https://docs.blender.org/manual/en/latest/modeling/meshes/introduction.html">Blender · meshes</a></li>
<li><a href="https://wiki.freecad.org/Sketcher_Workbench">FreeCAD · Sketcher</a></li>
<li><a href="https://www.youtube.com/playlist?list=PLQD2HEVsKM40Z0YShgfN8nUfw7niadZKQ">FTC 18225 · FTC introduction playlist</a></li>
<li><a href="https://www.youtube.com/playlist?list=PLwES-SbpsnxyNKoHTASy8uXqNDRqoQ4TD">FIRST Washington · Onshape CAD playlist</a></li>
<li><a href="https://ftcprogrammingatlas.com/downloads/cad-mechanical/suport-60x28.svg">60 × 28 mm bracket template in SVG</a></li>
<li><a href="https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html">Side-plate CAD model · Game Manual 0</a></li>
</ul><h4>Image attribution</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html">Side-plate CAD model · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
<li><a href="https://www.youtube.com/watch?v=DxhDoqblqRQ">Sounder Bots · CAD Essentials for FTC on YouTube</a></li>
<li><a href="https://www.youtube.com/watch?v=UUPNkN4GC7E">FTC 18225 · Introduction to Onshape on YouTube</a></li>
</ul>
<h3>Fusion, Blender and SOLIDWORKS files: what to send</h3>
<table><thead><tr><th>File</th><th>What it retains</th><th>Recipient or purpose</th></tr></thead><tbody>
<tr><td>Fusion <code>.f3d</code>, <code>.f3z</code></td><td>Native design. F3D is a design without archived external dependencies; F3Z packages a distributed design with external references. History follows the saved design.</td><td>A Fusion editor. For assemblies, open the exported copy and verify linked components.</td></tr>
<tr><td>SOLIDWORKS <code>.sldprt</code>, <code>.sldasm</code>, <code>.slddrw</code></td><td>Part, assembly and drawing. The latter two can reference other files. <strong>Pack and Go</strong> collects relevant documents and references.</td><td>A native editor. Send the complete package and confirm version compatibility.</td></tr>
<tr><td>Blender <code>.blend</code></td><td>Native scene, objects, meshes, modifiers, materials and other data. Share external resources and libraries as needed.</td><td>Scene, mesh or rendering editor. Export the selected part for slicing.</td></tr>
<tr><td><code>.step</code> / <code>.stp</code></td><td>CAD exchange for surfaces and solids to the extent supported by exporter and importer.</td><td>Fusion/SOLIDWORKS exchange, suppliers and assembly integration. Native feature history, parameters and mates do not transfer as such.</td></tr>
<tr><td><code>.stl</code></td><td>Triangular mesh without a declared length unit.</td><td>Slicing and mesh exchange. Confirm millimetre scale using a known dimension.</td></tr>
<tr><td><code>.3mf</code></td><td>Additive-manufacturing format with units. CAD exports may contain the model; slicer projects may additionally contain orientation, plates and application settings.</td><td>Supported slicers or print-project handover. Recheck profiles in another application.</td></tr>
<tr><td><code>.obj</code>, <code>.fbx</code>, <code>.glb</code></td><td>Mesh and other scene information depending on the format.</td><td>Visualization, portfolio and rendering. For printing, confirm slicer support and measure exported geometry.</td></tr>
<tr><td><code>.dxf</code>, <code>.pdf</code></td><td>2D contours or human-readable dimensioned drawings.</td><td>Cutting and inspection. Confirm units, 1:1 scale, closed contours and workshop conventions.</td></tr>
<tr><td><code>.gcode</code> and printer job files</td><td>Instructions or packages produced after slicing for a particular printer configuration.</td><td>The selected compatible printer. Re-slice for a different configuration.</td></tr>
</tbody></table>
<h3>Conversions step by step</h3>
<ol>
<li><strong>Fusion to SOLIDWORKS or a supplier.</strong> Save the native revision. Use <strong>File → Export → STEP</strong> where available. Open the STEP in SOLIDWORKS and verify the imported solid or assembly. For the reverse route, use SOLIDWORKS <strong>Save As → STEP</strong> and import into Fusion. Compare a dimension, component count and datum position.</li>
<li><strong>Fusion to a printer.</strong> Right-click the intended body or component in the Browser and use <strong>Save as Mesh</strong>. Select 3MF or STL, millimetres where available and mesh quality preserving holes and radii. Inspect the result in the slicer.</li>
<li><strong>SOLIDWORKS to a printer.</strong> Open the part or assembly and use <strong>File → Save As</strong>, selecting 3MF or STL. In <strong>Options</strong>, check units, mesh quality and included components. Export separately printed parts individually and inspect the plate.</li>
<li><strong>Blender to a printer.</strong> Keep the native file. Check dimensions, scale, open surfaces and normals. Select only the required object and use <strong>File → Export → STL</strong> with selection export in the installed interface. Verify evaluated modifiers in the export and measure a known side in the slicer. Correct unit errors at the source.</li>
<li><strong>CAD to Blender and back.</strong> For rendering, export a supported mesh while retaining STEP or native CAD separately. Standard Blender works with meshes and does not provide core native STEP conversion like a parametric CAD package. If only STL or a Blender scene remains, use it as a reference to remodel features and check dimensions. Converting a mesh into a faceted body does not recover sketches or history.</li>
</ol>
<p><strong>Quick Atlas check.</strong> Export the 60 × 28 × 4 mm bracket and open it in the destination application. Confirm 60 mm length, 32 mm centre spacing and 4 mm thickness. If a length reads 0.06 or 60,000 mm, investigate units before scaling. Keep native file, working export and shared revision in their names.</p>
<h4>Documentation</h4><ul>
<li><a href="https://help.autodesk.com/view/fusion360/ENU/?caas=caas%2Fsfdcarticles%2Fsfdcarticles%2FExport-format-options-for-Fusion-360.html">Autodesk · Fusion export formats</a></li>
<li><a href="https://www.autodesk.com/support/technical/article/caas/sfdcarticles/sfdcarticles/How-to-export-an-STL-file-from-Fusion-360.html">Autodesk · STL/3MF export</a></li>
<li><a href="https://help.solidworks.com/2025/english/solidworks/sldworks/t_exporting_3D_print_files.htm">SOLIDWORKS · 3D-print export</a></li>
<li><a href="https://docs.blender.org/manual/en/latest/files/import_export/index.html">Blender · import/export formats</a></li>
</ul>
<p><a href="https://ftcprogrammingatlas.com/node/999710">Continue with printing and first-article inspection.</a></p>
$english$),
 (999713, $english$
<h2>From motor to wheel: shafts and transmissions</h2>
<p>Trace three paths through a mechanism. Torque travels from the motor to the load. Forces return through shafts, bearings, plates and chassis. Shoulders, spacers, retaining clips or collars maintain each component's position. Torque can be transmitted correctly while a shaft still migrates sideways because axial retention is missing. Identify these functions separately in a drawing.</p>
<table><thead><tr><th>Transmission</th><th>Useful features</th><th>Faults to investigate</th></tr></thead><tbody>
<tr><td>Direct drive</td><td>Few parts and a simple response; may include a coupling and independently supported shaft.</td><td>Excess radial loading on a gearbox shaft or alignment damaged by forced assembly.</td></tr>
<tr><td>Gears</td><td>Transfer motion between nearby axes. A simple external pair reverses rotation.</td><td>Incompatible module or diametral pitch, incorrect centre distance, insufficient backlash or skipping under load.</td></tr>
<tr><td>Timing belt</td><td>Spaced shafts and smooth running with suitable profile and tension.</td><td>Match belt and pulley tooth profile and pitch. Excess tension loads bearings; insufficient tension can allow tooth skipping.</td></tr>
<tr><td>Chain and sprockets</td><td>Flexible routing between separated shafts, including dimension-changing prototypes.</td><td>Pitch, alignment, length, wear, adjustment and inspection access. Guard the engagement region.</td></tr>
</tbody></table>
<p>Define reduction ratio i as input speed divided by output speed. A 15-tooth driver and 45-tooth driven component give i = 3. At 300 rpm input, output is 100 rpm. Ideal torque triples; actual output torque is approximately input torque × 3 × operating-point efficiency. At a 0.048 m wheel radius, 100 rpm corresponds to approximately 0.503 m/s peripheral speed. Ground travel also depends on slip and deformation.</p>
<p><strong>Shaft support.</strong> An overhung shaft places load away from its support. A 30 N force at 50 mm creates a 1.5 N·m moment; at 20 mm the same force creates 0.6 N·m. Moving the wheel toward a bearing or supporting it on both sides can reduce deflection. If tightening the frame makes rotation stiff, investigate bearing coaxiality. Confirm that spacers touch their intended bearing rings without rubbing against relatively moving parts.</p>
<p><strong>The motor runs but the wheel does not.</strong> Put reference marks on shaft and hub and observe a controlled test. Relative movement indicates a connection problem. If both turn but output hesitates at reversal, measure lost motion through gearbox, teeth and remaining transmission. If unloaded movement is already stiff, inspect alignment and tension first. Locate where motion is lost and correct one cause at a time.</p>
<p><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/index.html">Game Manual 0 · transmission comparison</a> · <a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html">Belts</a> · <a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/chain.html">Chains</a> · <a href="https://ftcprogrammingatlas.com/node/999715">Apply a transmission to a mechanism</a></p>
<h3>Gallery and demonstrations</h3>
<div data-atlas-embed="media" data-atlas-id="467"></div>
<div data-atlas-embed="media" data-atlas-id="468"></div>
<div data-atlas-embed="media" data-atlas-id="469"></div>
<div data-atlas-embed="media" data-atlas-id="470"></div>
<h3>Follow the connection from motor shaft to load</h3>
<p>A transmission has an input, output and components maintaining geometry. A motor might turn a pinion, which turns a driven gear, whose hub connects to a shaft in two bearings. A moving bearing mount changes tooth engagement. A slipping hub allows the motor encoder to report input motion while output slows. Draw the encoder location explicitly. Measuring input and measuring the actual arm output provide different information.</p>
<p>Mark torque-transmitting parts first: matching shaft profiles, keys or specified hubs can establish this connection. Separately mark axial retention. Then show bearing reaction directions, seating faces and distances from the wheel. A long unsupported span can bend. Investigate with a static test observing end play and support displacement. Measure at the component and frame separately to distinguish their contributions.</p>
<h3>Transmission ratios and calculation order</h3>
<p>A timing-belt stage with an 18-tooth driver and 54-tooth driven pulley gives i = 54 ÷ 18 = 3. At a 300 rpm input operating point, ideal output speed is 100 rpm. Ideal torque multiplies by three. If input torque is 0.40 N·m at that speed and estimated efficiency is 0.85, estimated output torque is 0.40 × 3 × 0.85 = 1.02 N·m. Document the motor-data source. A motor curve provides matched torque-speed operating points; stall torque and no-load speed occur in different states.</p>
<p>Add a 20-to-40-tooth second stage. Total reduction is 3 × 2 = 6 and ideal output speed at 300 rpm becomes 50 rpm. With stage efficiencies 0.85 and 0.90, combined efficiency is approximately 0.765. Identify where the first stage drives the second and which components share a rigid shaft. Each external gear mesh reverses direction; two successive meshes restore the original direction. A simple idler changes mesh routing/direction without changing the driver-to-output ratio magnitude. Two different gears rigidly fixed to an intermediate shaft form a compound stage requiring both ratios.</p>
<h3>Choose a transmission for geometry and maintenance</h3>
<ul>
<li><strong>Gears.</strong> Check module or declared pitch, compatible profile, face width, centre distance and backlash. For standard unshifted external metric gears, a first centre-distance estimate is m × (z1 + z2) ÷ 2. Use the actual pair drawing and manufacturer's instructions. Small centre-distance changes alter contact.</li>
<li><strong>Timing belt.</strong> Match pitch and tooth profile with both pulleys. Check width, face alignment, adjustment space, small-pulley wrap and the tensioning method. Outside diameter differs from pitch diameter. Check belt replacement after the side plate is installed.</li>
<li><strong>Chain and sprockets.</strong> Choose chain family, pitch and sprockets together. Identify the connecting link and its installation procedure. Determine length and adjustment for the actual arrangement. Check lateral alignment and guarding. A loaded chain can retain mechanical energy after electrical power is removed.</li>
<li><strong>Right-angle gearing.</strong> Changes the shaft direction when packaging requires it. Supports must preserve specified positioning and carry the component reactions. Show mounting datums and any axial force requiring dedicated retention.</li>
<li><strong>Coupling or direct attachment.</strong> Few parts can be useful when motor speed, load and support are appropriate. Check allowed radial and axial loads. A flexible coupling accommodates only its documented misalignment limits; bearings still support the mechanism.</li>
</ul>
<h3>Laboratory: from friction checks to controlled testing</h3>
<ol>
<li>Build a short bench transmission using documented parts. Establish nominal positions and mark each pulley or gear. Confirm dimensions, rotation direction and attachment adjustment from the instructions.</li>
<li>With energy isolated and components supported, turn the input by hand. Count input revolutions per output revolution. If reversal produces delayed output movement, measure the lost angle and inspect hubs, teeth and supports in sequence.</li>
<li>Where comparable reference faces exist, use a straightedge near the pulley faces. Use the supplier drawing to determine the measurement surfaces. Correct alignment before changing tension. A laterally forced belt can wear its flange despite apparently reasonable tension.</li>
<li>Photograph the mechanism and service locations. Use the recommended tensioning method. Supports must remain rigid while adjusting and fasteners accessible in the final position. Recheck centre distance after tightening.</li>
<li>Run the workshop-approved bench test with suitable guarding and load. Record input and output speed in the same operating state, relevant temperature and load-dependent noise. Stop and inspect if parts move, teeth bind or unexpected marks appear.</li>
<li>Give programming the actual ratio and encoder position. With 560 ticks per measured-shaft revolution and downstream reduction of three, one ideal output revolution corresponds to 1680 ticks under that counting convention. Verify physical count and sign before writing conversions.</li>
</ol>
<p><strong>Travel calculation.</strong> A wheel with effective diameter 96 mm has geometric circumference approximately 301.6 mm. At 100 rpm, no-slip speed is approximately 0.503 m/s. Compression, rollers and slip change field travel. Repeat tests over a measured distance, recording robot mass and surface because bench and carpet results can differ.</p>
<p><strong>Check understanding.</strong> Provide three photographs showing shaft, bearing and collar. Ask a teammate to identify each function, then predict direction, speed and where backlash should be measured on a marked schematic. After testing, identify which calculation assumption failed and which observation demonstrates it.</p>
<h3>Adjustment project: two motor mounting arrangements</h3>
<p>Use a test plate, two documented pulleys and a compatible belt. One version locates the motor in round holes; another uses slots along the line of centres. Define permitted adjustment and conditions at both ends. At a slot end, check the load-carrying face and complete washer support. Choose a nominal position within the feasible interval. Check whether both screws must be released together and whether adjustment marks remain visible after installation.</p>
<p>An 18-tooth pulley with 120° geometric wrap contains 18 × 120 ÷ 360 = 6 tooth pitches along that arc. At 180°, it contains nine. Actual effective engagement also depends on alignment, tension and tooth entry/exit. This compares geometry rather than establishes a load rating. Use manufacturer information for capacity. An idler changes both wrap geometry and support loads; its position and belt-contact side must match specifications.</p>
<p>Record centre distance, slot position and belt condition in the test plan. If tightening immediately makes motion stiff, inspect changed centre distance and alignment. Adjust one variable at a time. Compare tension states using the same pulleys and lateral guiding arrangement, following the supplier's method. Measure loaded speed and inspect belt-edge marks after the assembly is safely stopped.</p>
<h3>Backlash and lost position</h3>
<p>Imagine commanding a pivot to 37°. Approaching from one side gives a physical reading of 36°; approaching from the other gives 38°, while the internal encoder reports the same count. Inspect mechanics first. Mark input and output of each stage and observe which starts moving first at reversal. Multiple stages can accumulate effects referred to the output. Record units, position and direction. An unloaded test helps investigate; representative load shows whether the effect matters in use.</p>
<p>For shaft alignment, compare the fully assembled condition with a correctly supported manual alignment inspection under the workshop procedure, without operating a loose assembly. Look for forced shaft insertion, nonparallel bearing planes and spacers preventing correct seating. Axial contact with the wrong ring can create drag. Assembly references let you restore position while preserving the original evidence.</p>
<p><strong>Data handover.</strong> Provide rotation direction, ratio, encoder location, reversal scatter and loaded speed in one table. Mark measurement locations in photographs. Approach three targets from both directions. If only one region differs, locate the responsible stage using observations. Programming can then validate physical position and decide whether mechanical repair is needed before controller tuning. Include replacement codes and procedures for consumables.</p>
<h3>Reversal comparison on a test arm</h3>
<p>Use a retracted position, a middle position and a position near a controlled travel end. Mark all three on the frame. At each, measure input movement before output begins after reversal under approved bench conditions. Record unloaded and representative-load measurements using the same references. Angle-dependent play may indicate an eccentric component, moving pulley or adjustment changing over travel. Preserve a photograph showing force direction. A teammate can repeat the same regional test after replacing a component and compare the affected segment directly.</p>
<h3>Sources and working references</h3><ul>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/index.html">GM0 · transmissions</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html">Timing belt and pulley · Game Manual 0</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/gears.html">Meshing gears · Game Manual 0</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/chain.html">Chain sprocket · Game Manual 0</a></li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/kit-glossary.html">Shaft collar · Game Manual 0</a></li>
</ul><h4>Image attribution</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html">Timing belt and pulley · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/gears.html">Meshing gears · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/chain.html">Chain sprocket · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/kit-glossary.html">Shaft collar · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">license</a>.</li>
</ul>
<h3>Printed belt, commercial belt and printed pulley</h3>
<p>A commercial timing belt's construction maintains its pitch. Polyurethane belts can use continuous reinforcement with different cord types and geometries; other elastomer constructions use different reinforcement. Body hardness, cord stiffness and tooth wear resistance are separate properties. Select for tension, temperature, speed, minimum bending radius, contamination and pulley system. The Gates HTD5 information relates profile, pitch and declared construction. Open-ended, welded-loop and endless products can have different ratings and applications.</p>
<p>A TPU-printed strip can serve as a slow intake, soft conveyor or concept trial. For synchronous transmission, FDM can introduce stretching, variable pitch, a local seam and direction-dependent strength. A critical drivetrain or high-speed flywheel starts from documented, sized components qualified by the workshop. Printing a pulley for a slow test is a separate choice from printing the belt. Check tooth geometry, concentricity, shaft retention and wear. PETG or ABS can be candidates for supports and trial pulleys when design and testing justify them. A rigid material's hardness does not automatically suit a repeatedly bending loop.</p>
<h3>Belt ratio, length and motor mount</h3>
<p>For common pitch p and z teeth, pitch diameter is p × z / π. At 3 mm pitch, 20- and 60-tooth pulleys have pitch diameters approximately 19.10 and 57.30 mm. Reduction is 60 / 20 = 3, giving an ideal 300 rpm output from 900 rpm input. An approximate open two-pulley belt length is L ≈ 2C + π(D + d)/2 + (D − d)²/(4C), where C is centre distance and D and d are pitch diameters. At C = 100 mm, L is approximately 323.65 mm, or about 108 pitches of 3 mm. Check available commercial lengths, exact geometry and installation/tension adjustment. This approximation excludes idlers.</p>
<p>In CAD use a motor slot along the centre line, an eccentric mount or an idler designed for its belt-contact side. Check small-pulley wrap, shaft parallelism, flanges, washer support at slot ends and belt removal. Use a rigid base and the specified tensioning method. For an isolated, supported hand-rotation check, mark the initial position. If tensioning twists the motor mount, measure displacement and the envelope rather than increasing tension further. An incorrectly sized or incorrectly placed idler can damage the belt.</p>
<h3>Bevel gears and changes of shaft direction</h3>
<p>A bevel gear has conical tooth geometry. The goBILDA 3204-0002-0002 example has a 14-tooth pinion and 28-tooth driven gear. Driving the pinion gives a 2:1 reduction and changes the axis direction. Position both using the matched-pair drawing. Check mounting distances, axis angle, backlash, radial and axial support and collar access. Bevel gears, worm sets, spur gears and pulley pairs have different geometry and reactions. Select mating gears by compatible module or pitch, profile, width, geometry and material.</p>
<h4>Reference image</h4>
<div data-atlas-embed="media" data-atlas-id="502"></div>
<h4>Documentation and related lessons</h4><ul>
<li><a href="https://www.gates.com/content/dam/documents-library/catalogs/thermoplastic-polyurethane-belt-catalogue-en.pdf">Gates · polyurethane timing-belt catalogue</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html">GM0 · timing belts</a></li>
<li><a href="https://www.gobilda.com/2-1-ratio-bevel-gear-set-8mm-rex-bore-pinion-gear/">goBILDA · 14:28 bevel gear set</a></li>
<li><a href="https://creativecommons.org/licenses/by-nc/2.0/">Game Manual 0 image license</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999710">Sheet metal, profiles, 3D printing and manufacturing</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999711">goBILDA, REV DUO and FTC mechanical components</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999521">Flywheel Physics: inertia, energy and ball force</a></li>
</ul>
<h3>Further workshops</h3><ul><li><a href="https://ftcprogrammingatlas.com/node/999729">Gears, belt profiles and PTO</a></li></ul>
$english$)

) as translated(id,content)
on conflict (project_id,entity_type,entity_id,field_name,language) do nothing;
with labels(kind,id,node_id,title,copy) as (values
 ('media',451,999709,$english$Socket head screw$english$,$english$Check axial access for the hex driver. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',452,999709,$english$Locking nut$english$,$english$Observe the insert at the end of the nut. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',453,999709,$english$Countersunk screw$english$,$english$Identify the surface that must match the recess. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',454,999709,$english$Slot nut$english$,$english$Inspect the shape of the section entering the profile. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',455,999710,$english$Bambu Lab A1 mini$english$,$english$An open moving-bed printer example. Photo: NAS 238 WMMNO · Wikimedia crop · CC BY-SA 4.0.$english$),
 ('media',456,999710,$english$Part split for printing$english$,$english$Observe the shapes printed as separate sections. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',457,999710,$english$Printed part after assembly$english$,$english$Check that fasteners remain accessible after joining. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',458,999710,$english$A1 mini: setup, slicing and first print$english$,$english$Independent video guide. Use the official manual for procedures specific to your machine variant.$english$),
 ('media',459,999711,$english$goBILDA channel$english$,$english$Identify the faces and hole patterns locating the mount. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',460,999711,$english$REV DUO extrusion$english$,$english$Follow the slot profile and fastener insertion direction. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',461,999711,$english$TETRIX channel$english$,$english$Compare the pictured interface with the families discussed in the lesson. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',462,999711,$english$goBILDA: FTC StarterBot Base BIOBUZZ$english$,$english$Identify the base assembly steps and check access to fasteners.$english$),
 ('media',463,999711,$english$REV Robotics: Starter Bot BIOBUZZ$english$,$english$Compare the frame and subassembly positions with the base in the other video.$english$),
 ('media',499,999711,$english$ServoBlock and horn$english$,$english$Identify shaft support and mounting faces. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',500,999711,$english$REV UltraPlanetary motor and gearbox$english$,$english$Inspect the motor flange and reduction module. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',501,999711,$english$goBILDA Yellow Jacket motor$english$,$english$Identify shaft, gearbox and encoder section. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',464,999712,$english$Side-plate CAD model$english$,$english$Identify the outline, reference features and functional holes. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',465,999712,$english$Sounder Bots: CAD Essentials for FTC$english$,$english$Follow the first component and reproduce the step in your own model.$english$),
 ('media',466,999712,$english$FTC 18225: Introduction to Onshape$english$,$english$Use the tutorial after establishing units and the first component's shape.$english$),
 ('media',467,999713,$english$Timing belt and pulley$english$,$english$Follow the tooth profile and inspect edge alignment. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',468,999713,$english$Meshing gears$english$,$english$Inspect the contact region and centre distance. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',469,999713,$english$Chain sprocket$english$,$english$Distinguish sprocket teeth from a belt pulley. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',470,999713,$english$Shaft collar$english$,$english$Identify the axial retention component. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',502,999713,$english$Belt wrap around pulleys$english$,$english$Follow the contact arc on the smaller pulley. Game Manual 0 · CC BY-NC 2.0.$english$)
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

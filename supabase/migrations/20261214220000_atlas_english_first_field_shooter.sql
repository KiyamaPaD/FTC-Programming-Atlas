-- English localization for industrial materials, gears and PTO, linear slides, intake and chassis.
begin;
do $validate_sources$
begin
 if exists (
  select 1 from (values
   (999030, 'f800c83c03c9dfe5aad7be4af5275972'),
   (999733, '2f66e95ac07764d9f2bc0cb77d3be036'),
   (999734, '2c415d02217cc2561185662b18fc54fa')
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
 (999030, $english$
<h2>What is FIRST?</h2>
<p>FIRST stands for <em>For Inspiration and Recognition of Science and Technology</em>. Founded in 1989 by inventor Dean Kamen, it is an international robotics and STEM education community built around making science, technology and engineering as engaging and visible as sport.</p>
<p>The robot connects design, programming, testing, communication, documentation, teamwork and resource planning. Progress also means understanding a problem, helping another person and improving an earlier solution. You do not need to arrive as a robotics expert: learning by doing is the purpose.</p>
<h2>Where FTC fits</h2>
<ul><li>FIRST LEGO League introduces STEM and teamwork through LEGO-based activities.</li><li>FIRST Tech Challenge teams design, build and program robots for a new annual game.</li><li>FIRST Robotics Competition integrates larger robots and teams with engineering, strategy and organization.</li></ul>
<p>This Atlas focuses on FTC. FIRST describes its audience broadly around ages 12–18; regional eligibility must be checked separately. Teams work with mentors but develop their own solutions. The same game can produce very different robots because design involves priorities, tradeoffs and iteration.</p>
<h2>More Than Robots</h2>
<p>Engineering includes CAD, fabrication, electronics, TeleOp, autonomous operation, vision, localization, control and reliability. Competition work includes reading rules, strategy, scouting, driver practice and adaptation. Team operations include documentation, judging, outreach, branding, sponsorship and internal organization. These responsibilities connect into one project.</p>
<h2>Core Values</h2>
<ul><li><strong>Discovery:</strong> explore new ideas and skills; uncertainty is a starting point for learning.</li><li><strong>Innovation:</strong> combine creativity and persistence; prototype and revise.</li><li><strong>Impact:</strong> use learning to help teams, younger students and the wider community.</li><li><strong>Inclusion:</strong> respect differences and make room for different contributions.</li><li><strong>Teamwork:</strong> connect individual work into a coherent system.</li><li><strong>Fun:</strong> preserve enjoyment in building, competing and discovering despite an intense season.</li></ul>
<h2>Gracious Professionalism and Coopertition</h2>
<p>High performance and respect belong together. Compete seriously while respecting volunteers, officials and other teams. Help with a spare part, explain a discovery, take responsibility for mistakes and do quality work even without supervision. Coopertition combines cooperation with competition: today's opponent may be tomorrow's alliance partner. Helping others raises the standard of the competition.</p>
<h2>The season cycle</h2>
<ol><li>Read the game and distinguish rules from assumptions.</li><li>Choose measurable priorities rather than optimizing everything.</li><li>Prototype before committing to a final design.</li><li>Develop hardware and software together.</li><li>Test beyond one successful attempt.</li><li>Measure, revise and repeat.</li><li>Compete and observe situations the workshop missed.</li><li>Learn after the event and continue development.</li></ol>
<p>Communication, outreach, sponsorship, judging and organization continue alongside robot work.</p>
<h3>Three different event results</h3>
<table><thead><tr><th>Result</th><th>Question answered</th></tr></thead><tbody><tr><td>Qualification ranking</td><td>Where did the team rank after qualification matches?</td></tr><tr><td>Awards list</td><td>What recognition did the team receive?</td></tr><tr><td>Advancement result</td><td>Which eligible teams receive available places at the next level?</td></tr></tbody></table>
<p>In the archived DECODE TU32 example, equal advancement totals can be separated first by judged-award points. A higher-ranked team may already be qualified, allowing places to pass to the next eligible teams. Try both situations in the linked simulator. For your event, use its season, official advancement information and actual allocation. Record the result separately from what the team learned.</p>
<h2>Student ownership</h2>
<p>Mentors teach, supervise, ask questions and help avoid dangerous or expensive mistakes. Students must understand the robot, code and decisions they present. A student should explain the chosen solution, alternatives tested and next improvement. Ask why, document discoveries, test assumptions, teach teammates, respect all roles and leave the project easier for the next person to use.</p>
<h2>A first season in Romania</h2>
<p>Students can begin with their school's team or the Nație Prin Educație team map, arrange a workshop visit or gather a new group. A school should establish supervised space, an adult responsible for access, realistic working hours, purchasing and travel procedures, and inventory handover between generations.</p>
<h3>Three separate registration confirmations</h3>
<ol><li><strong>Local eligibility:</strong> the source's Romanian guide describes 5–15 high-school students aged 13–18 affiliated with a Romanian educational institution, usually a high school. It recommends two or three mentors, including a teacher. Confirm mixed-school membership and the current local rules with Nație.</li><li><strong>Programme registration:</strong> begin through the organizer's team account and form. The source guide describes a usual July 1–October 1 window and confirmation beginning October 1; these are guide examples, not current guaranteed deadlines. Use the season announcement. Ask about late entry or prepare for the following rookie season. FIRST guidance calls for two adult lead coaches; confirm how local contacts, team number, FIRST Dashboard and season documents connect. Elsewhere, use the regional programme partner.</li><li><strong>Event registration:</strong> confirm event acceptance, deadlines, roster, transport and required documents separately. Logistics should have the event confirmation available at check-in while keeping personal forms access-controlled.</li></ol>
<p>Budget reusable components, consumables, test materials, transport and event costs separately. Identify spending authority and inventory ownership. The source guide describes limited rookie grants, including conditions relating to a school's first team. Check the current call and prepare a viable budget before relying on support.</p>
<h3>Functions and deliverables</h3>
<p>A department can be a stable group or one student's responsibility with a backup. Organize around what must work by the first event.</p>
<table><thead><tr><th>Function</th><th>Work</th><th>Handover</th></tr></thead><tbody>
<tr><td>Strategy and scouting</td><td>Study game tradeoffs, cycles, errors and alliance compatibility.</td><td>Measurable priorities, relevant rules and match-usefulness tests.</td></tr>
<tr><td>CAD</td><td>Model travel, fasteners, tolerances, service and cables.</td><td>Revision-controlled assembly, BOM and dimensions; distinguish proposed and measured geometry.</td></tr>
<tr><td>Manufacturing and mechanics</td><td>Build, align, maintain and investigate play, friction, flex and vibration.</td><td>Installed assembly, measured deviations, spares and removal instructions; notify CAD, wiring and software.</td></tr>
<tr><td>Electronics</td><td>Power, hubs, devices, wiring, connector access and signals through travel.</td><td>Inventory, labelled port map, device types, positions and reading directions.</td></tr>
<tr><td>Software and control</td><td>TeleOp, autonomous routines, subsystems, sensing, control and tools.</td><td>Tested release, controls, configuration, calibration and operating instructions; report mechanical limitations.</td></tr>
<tr><td>Testing and integration</td><td>Test the complete robot consistently between revisions.</td><td>Configuration, conditions, successes, faults and acceptance decision; responsibility may rotate.</td></tr>
<tr><td>Drive team and pit</td><td>Practise starts, alliance coordination and repeatable actions; prepare tools and repairs.</td><td>Match feedback and intervention log. Check official drive-team composition in the season manual.</td></tr>
<tr><td>Management, logistics and finance</td><td>Calendar, tasks, stock, travel, budget and school/organizer contact.</td><td>Confirmed deadlines, approved budget, inventory and primary/backup owners.</td></tr>
<tr><td>Communication, outreach and partnerships</td><td>Demonstrations, recruitment, collaboration and approved public communication.</td><td>Calendar, approved materials and measured outcomes, including participant learning.</td></tr>
<tr><td>Documentation and presentation</td><td>Collect sketches, data and decisions; prepare the portfolio and explanations.</td><td>Evidence-linked records meeting edition/event requirements. Each student records their own work from the start.</td></tr>
</tbody></table>
<h3>Three ways to group the work</h3>
<table><thead><tr><th>Structure</th><th>Suitable context</th><th>Clarify</th></tr></thead><tbody>
<tr><td>Hardware, Control, Organization</td><td>A small team with overlapping responsibilities.</td><td>Owners for wiring and code, a backup able to perform both basic checks, and driving-practice responsibility.</td></tr>
<tr><td>Mechanical Engineering, Electronics, Software, Operations</td><td>Parallel mechanisms and enough device changes to justify dedicated electronics.</td><td>One port map and robot revision. Software participates in sensor selection; CAD reserves electronics and cable space early.</td></tr>
<tr><td>Separate CAD/workshop and electronics/software</td><td>Enough independent work and explicit manufacturing/integration revisions.</td><td>Who releases manufacture, validates assemblies and approves the next test. Mechanism owners follow issues through to working hardware.</td></tr>
</tbody></table>
<p>Cross-functional subsystem groups are another option: a lift group can include design, assembly, electronics and control students while specialty coordinators maintain shared conventions. It delivers a complete demonstrable lift.</p>
<p>Separate roles when drawings block fabrication, repeated rewiring forces programmers to reconstruct configuration, or only one person can diagnose a critical system. A real backup repeats the task independently. If two coordinators can block one change, identify decision, execution and validation authority and obtain user feedback.</p>
<p><strong>Exercise:</strong> six students must deliver reliable driving and one game task. Choose three groups and assign CAD, assembly, electronics, code, driving and logistics. Name executor, backup and Friday's evidence. After adding three members, explain which bottleneck a new separation resolves and what handover it creates.</p>
<h3>Weekly work tracking</h3>
<table><thead><tr><th>Tool</th><th>Purpose</th><th>Example</th></tr></thead><tbody>
<tr><td>WhatsApp</td><td>Quick logistics; team and parent groups serve different purposes.</td><td>Meeting time, departure or room change.</td></tr>
<tr><td>Discord</td><td>Searchable discussion with announcements, technical channels, tests and newcomer questions.</td><td>Link a discussion to its task, video and log.</td></tr>
<tr><td>Trello, GitHub Projects or internal app</td><td>One task list: to do, in progress, review, done. Maintain access, backups and exports for custom apps.</td><td>Battery mount; Ana; Thursday; internal inspection and unpowered fit test.</td></tr>
<tr><td>Shared folder and Git</td><td>Schedules, budget, portfolio, test evidence and owned CAD/code releases.</td><td>A test note identifies CAD, firmware revision and measurements.</td></tr>
<tr><td>Instagram and TikTok</td><td>Approved recruitment, progress, outreach and partner thanks.</td><td>A clip shows a problem, experiment and measured result.</td></tr>
</tbody></table>
<p>At the weekly meeting, owners show what is finished, what blocks progress and what will be checked next. A sensor relocation discussed in chat becomes a task with cause, CAD owner, reading-test owner and acceptance criterion.</p>
<p>Agree institutional ownership of recovery addresses, publishing access and season-end handover. Use two-factor authentication and individual roles where available, and obtain applicable image permissions. Keep private contacts, forms, internal discussions and detailed travel plans restricted. Follow Youth Protection guidance online and in person, use visible adult–student communication channels and avoid private one-to-one contact. For harassment or safety concerns, support the affected person and involve an appropriate trusted adult, institution or official FIRST channel. For ordinary work mistakes, examine facts and improve the process: record the measurement before resetting the robot.</p>
<h3>Learn from previous seasons</h3>
<table><thead><tr><th>Season</th><th>Game task</th><th>Engineering lesson</th></tr></thead><tbody>
<tr><td>2021–2022 FREIGHT FRENZY</td><td>Transport freight and place it at different levels.</td><td>Stability with elevated or overhung loads.</td></tr>
<tr><td>2022–2023 POWERPLAY</td><td>Place cones on junctions.</td><td>Lift stiffness and driver alignment corrections.</td></tr>
<tr><td>2023–2024 CENTERSTAGE</td><td>Place pixels on the backdrop in scoring formations.</td><td>Object position and orientation throughout transfer.</td></tr>
<tr><td>2024–2025 INTO THE DEEP</td><td>Distinct sample/specimen tasks.</td><td>Cycle-time and hardware cost of another function.</td></tr>
<tr><td>2025–2026 DECODE</td><td>Artifacts, GOAL scoring and MOTIF matching.</td><td>Object ordering versus collection rate.</td></tr>
<tr><td>2026–2027 BIOBUZZ</td><td>POLLEN, NECTAR, HIVE and FLOWERS.</td><td>Changing alliance roles as scoring opportunities change.</td></tr>
</tbody></table>
<p>Use archived animation, manual and clarifications alongside FTC Events results. Extract a design principle and check current rules before reusing a mechanism. In Atlas, follow Competition Manual, the FTC robot, Control System, match, first event and BIOBUZZ lessons.</p>
<h2>Using the Atlas</h2>
<p>Universal lessons cover FTC, seasons, manuals, events, awards and FIRST values. Department paths cover Programming, CAD &amp; Mechanical, Fundraising and Public Relations. Follow the logical path and return to documentation when an actual problem needs it; memorizing the whole Atlas is unnecessary.</p>
<h3>Where documents, code and decisions belong</h3>
<table><thead><tr><th>Location</th><th>Content</th><th>Finding the current version</th></tr></thead><tbody>
<tr><td>Google Drive, Docs and Sheets</td><td>Notebook, minutes, inventories, results and presentations.</td><td>Team folder, link index, document owner, history and permissions.</td></tr>
<tr><td>GitHub</td><td>Robot code, README, issues, PRs and release records.</td><td>Commit/tag/PR plus tested robot and validator; link validated CAD exports.</td></tr>
<tr><td>Discord or WhatsApp Community</td><td>Announcements, discussions and questions.</td><td>Pin the authoritative document; record decisions there with author, date and next action.</td></tr>
<tr><td>Native CAD project</td><td>Editable models and manufacturing revisions.</td><td>Shared revision across BOM, drawing and STEP; identify print material and validated profile.</td></tr>
</tbody></table>
<p>Create an entry page linking code, CAD, notebook, inventory, checklist and task board, with primary and backup owners. Chat decisions update working documents. Publish only material intended for public access.</p>
<h3>Brainstorming after kickoff</h3>
<ol><li>Read geometry, scoring, object-count and team-position rules; assign open questions.</li><li>Generate match strategies before selecting mechanisms. Each student sketches independently.</li><li>Compare impact, feasibility, time, risk, service and parts. Scores support discussion; retain assumptions that could change the ranking.</li><li>Select two or three inexpensive hypothesis tests with measure, deadline, acceptance and dependencies.</li><li>Prototype, preserve results and explain decisions. Revisit comparisons after game, component or constraint changes.</li></ol>
<p>Future PR inventories can cover cameras, media and branding with approval workflows. Fundraising can track sponsor materials, outreach and commitments with suitable access. A common record is item, owner, location, state, last inspection and next action. Mentors guide; students own understanding and decisions. Discovery, Innovation, Impact, Inclusion, Teamwork and Fun remain the shared foundation.</p>

<h3>References, resources and related lessons</h3><ul>
<li><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ftc-advancement-slots">Atlas related resource · reference 1</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999588">Atlas related resource · reference 2</a></li>
<li><a href="https://ftc-events.firstinspires.org/">ftc-events.firstinspires.org · reference 3</a></li>
<li><a href="https://www.natie.ro/teams/">www.natie.ro · reference 4</a></li>
<li><a href="https://www.natie.ro/resources/get-started/">www.natie.ro · reference 5</a></li>
<li><a href="https://natie.ro/resources/season-materials/">natie.ro · reference 6</a></li>
<li><a href="https://help.firstinspires.org/s/article/How-can-I-start-a-new-team?language=en_US">help.firstinspires.org · reference 7</a></li>
<li><a href="https://www.natie.ro/about/contact-us/">www.natie.ro · reference 8</a></li>
<li><a href="https://natie.ro/api/files/public/10">natie.ro · reference 9</a></li>
<li><a href="https://www.firstinspires.org/resources/library/ftc/team-management-resources">www.firstinspires.org · reference 10</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999585">Atlas related resource · reference 11</a></li>
<li><a href="https://www.firstinspires.org/hubfs/web/about/policy/FIRST-YPP-ProgramGuide.pdf">www.firstinspires.org · reference 12</a></li>
<li><a href="https://natie.ro/api/files/public/10">natie.ro · reference 13</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/team">ftc-resources.firstinspires.org · reference 14</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999584">Atlas related resource · reference 15</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999585">Atlas related resource · reference 16</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999586">Atlas related resource · reference 17</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999587">Atlas related resource · reference 18</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999588">Atlas related resource · reference 19</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999589">Atlas related resource · reference 20</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/archive">ftc-resources.firstinspires.org · reference 21</a></li>
<li><a href="https://ftc-events.firstinspires.org/seasons">ftc-events.firstinspires.org · reference 22</a></li>
<li><a href="https://www.firstinspires.org/about">www.firstinspires.org · reference 23</a></li>
<li><a href="https://www.firstinspires.org/programs/ftc/">www.firstinspires.org · reference 24</a></li>
<li><a href="https://support.google.com/drive/answer/2409045">support.google.com · reference 25</a></li>
<li><a href="https://docs.github.com/en/get-started/using-github/github-flow">docs.github.com · reference 26</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999586">Atlas related resource · reference 27</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999707">Atlas related resource · reference 28</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999716">Atlas related resource · reference 29</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999587">Atlas related resource · reference 30</a></li>
</ul>
$english$),
 (999733, $english$
<h2>BIOBUZZ field: assembly, tolerances and autonomous testing</h2>
<p>Build from FIRST documents and hand measured geometry to autonomous developers. Freeze document revisions first: Initial Field Element Assembly Guide, Event Field Setup Guide, Field Acceptance Checklist, Field Reset Guide, Field Mitigation Guide and Competition Manual have different purposes. Record revision, date and audience-facing orientation. Begin practice-field assembly at nominal dimensions.</p>
<ol><li>Identify A1–F6, tile joints, inner perimeter face and audience position from official diagrams. Assemble tiles and perimeter using the prescribed anchors or straps on a clean, level floor.</li><li>Build elements in drawing order and preserve markings and orientation. Locate HIVE, FLOWERS and CELLS from specified references. Distinguish wall interior, tile seam and tape edge; retain the ruler datum when changing sides.</li><li>Inspect AprilTag order, orientation and condition. Use appropriate tape measure, level, square or plumb line. Have two people read long dimensions and record the measurement face in a reference photograph.</li><li>Complete acceptance measurements and functional checks, including HIVE procedures. Correct failures according to the guide and remeasure before autonomous calibration. At events follow field staff procedures.</li></ol>
<h3>Source-edition tolerances</h3>
<p>The source cites Competition Manual TU12's general ±1 inch tolerance, approximately ±2.5 cm, while controlled characteristics have their own limits. Its Field Acceptance Checklist 26–27.3 examples are upper FLOWER opening height 21.5 ±0.25 inches, lower CELL opening edge in the upright position 53.5 ±0.50 inches, and LOADING ZONE width 11 ±0.125 inches. These are edition-specific examples; verify applicable documents. Preserve their original units and measurement methods. The respective limits are 21.25/21.75, 53.00/54.00 and 10.875/11.125 inches. Measure LOADING ZONE from the inner wall to the far tape edge as specified.</p>
<p>Begin with nominal runs, then introduce controlled near/far test cases only where the setup permits the relevant variation. An approaching obstacle may be the difficult stopping case; a farther object may be the difficult acquisition case. For heavy elements, simulate variation in test coordinates, starting pose or a separate envelope mock-up. Preserve official field structures, tags and markings at their prescribed nominal setup rather than creating arbitrary physical difficulty.</p>
<p>A teaching dimension of 100 ±2.5 cm gives tests at 97.5, 100 and 102.5 cm along its relevant axis. Corner combinations make sense only if both independent deviations are permitted simultaneously. Vertical and lateral changes have different effects. Compute minimum clearance against the actual robot contour and extension state. A route working only at one memorized pose needs diagnosis using measured geometry, localization and improved margins.</p>
<p>Handover includes coordinate frame, origin, units, start poses, measurement method, field revision and observed geometry. Log final x/y/heading error, minimum obstacle distance, intervention and success. Keep robot load and carpet comparable and test both useful orientations to separate field error from localization and slip.</p>
<h3>Nominal–minimum–maximum as an experiment</h3>
<p>Separate documented nominal, observed value and deliberately introduced variation. Photograph the origin and displacement direction. Moving an element sideways by 10 mm and moving the robot oppositely by 10 mm are relatively equivalent only at the interface being analysed. Turns, walls and AprilTag observations can respond differently elsewhere. State what the test isolates.</p>
<p>For a nominal 42 mm gap, a teaching obstacle deviation of 25 mm toward the robot leaves 17 mm before localization error. Another 12 mm error in the same direction leaves 5 mm. During turning, the closest robot feature can change. Use the actual characteristic's tolerance, compare nominal and permitted controlled cases, and record results in the CSV.</p>
<h3>Field handover record</h3>
<p>Mechanics supplies an oriented plan, references, measurements, element inventory and acceptance adjustments. Programming records route revision, coordinate signs, localization state, initial pose and outcome. Record why a manual reset was needed. After rebuilding the field, recheck perimeter and start lines, then elements relevant to the route. Investigate document, component and measurement method before compensating a rejected dimension in code.</p>
<p>Run nominal, nearest-limit and farthest-limit cases with the same robot revision, preserving elapsed time, repeatability and minimum clearance. For side-dependent results, inspect axis signs, datums, tag locations and traction systematically. Supply repeatable discrepancies with photographs and raw data. Controlled pose cases or separate mock-ups can provide variation while the field itself remains nominal.</p>

<h3>References, resources and related lessons</h3><ul>
<li><a href="https://ftc-resources.firstinspires.org/ftc/field">ftc-resources.firstinspires.org · reference 1</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/field/initialfieldguide">ftc-resources.firstinspires.org · reference 2</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/field/eventfieldguide">ftc-resources.firstinspires.org · reference 3</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/field/field-check">ftc-resources.firstinspires.org · reference 4</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">ftc-resources.firstinspires.org · reference 5</a></li>
<li><a href="https://ftcprogrammingatlas.com/downloads/cad-mechanical/biobuzz-field-test-matrix.csv">Atlas related resource · reference 6</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999584">Atlas related resource · reference 7</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999715">Atlas related resource · reference 8</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999716">Atlas related resource · reference 9</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999732">Atlas related resource · reference 10</a></li>
</ul>
$english$),
 (999734, $english$
<h2>Flywheel, hood and turret: mechanical configurations</h2><p>Compare FTC architectures, calibrate geometry and document travel limits.</p>
<table><thead><tr><th>Architecture</th><th>Object path</th><th>Mechanical checks</th></tr></thead><tbody>
<tr><td>One motor, one driven shaft, fixed or servo-adjusted hood</td><td>The wheel drives the object along a guide; hood geometry defines its guided exit.</td><td>Concentricity, bearings, gap at several positions, stiffness and exit tangent.</td></tr>
<tr><td>Two motors on one common front shaft, rear hood</td><td>Both contribute through their transmissions. A common-shaft encoder measures output speed; individual monitoring reveals load differences.</td><td>Matching effective ratios and mechanical direction, alignment, load sharing, temperature and battery voltage.</td></tr>
<tr><td>Two motors driving successive front/rear stages</td><td>The first stage acquires and guides; the second continues contact.</td><td>Transition, contact speeds, compression and timing of a second object. Measure each shaft independently.</td></tr>
<tr><td>Opposed left/right wheels with separate motors</td><td>Accelerate toward the exit; different contact speeds can create approximately vertical-axis spin. Top/bottom wheels produce a different spin-axis orientation.</td><td>Symmetry, vertical guidance, local gap, centering, lateral stiffness and plate deformation.</td></tr>
</tbody></table>
<p>Laterally mounted motors may drive one shaft or separate wheels. Draw each shaft, contacted wheel and tangent direction. Opposed shafts can require opposite mechanical rotation while both contact surfaces act along the intended exit direction. Use permitted objects, guarding, collection and workshop-approved conditions. Account for pinch points, residual inertia and rule-defined envelopes.</p>
<h3>Hood angle: geometry and calibration</h3>
<p>A fixed hood may be a continuous arc or segmented guide. A compliant passive hood yields under load; its position depends on that load. A servo hood can use a pivot/linkage, synchronized supports or toothed sector. Servo and hood angles may relate nonlinearly. Estimate the object's local exit-path tangent from two nearby centre positions: Δx = 35 mm and Δz = 20 mm give atan2(20,35) ≈ 29.7°. Slip and flex remain outside this geometric estimate; measure actual exit separately.</p>
<p>In CAD inspect pivot, linkage, attachment and travel. At each position check wheel clearance, part spacing and proximity to linkage dead centre. Changing angle and gap together changes two experimental variables. Define an angle datum and record command, measured angle and entry/middle/exit gaps. With two servos, establish installed zero offsets and inspect mutual loading. A longer horn increases travel for a given rotation and reduces ideal linear force at the same torque.</p>
<h3>Active belt or ring-gear turret</h3>
<p>An active turret rotates the assembly through a timing-belt arrangement or pinion and ring gear. A chassis-fixed shooter can still have an adjustable hood. A 15-tooth pinion driving a 120-tooth ring gives 8:1 reduction: eight ideal pinion turns per ring revolution. Combine actual ratio with encoder counts for angle conversion. Reversal play, ring runout and frame flex affect real measurements. Hood-sector ratio uses pitch diameters or equivalent full-circle tooth counts; the sector limits the available engagement range.</p>
<p>Mechanical tensioning maintains belt engagement; active angle control closes a different loop. Provide an appropriate ring support, alignment and backlash checks in both directions. Inspect reference, physical stop, software limit and cable loop through rotation. Programming needs sign, units, limits and sensor-loss behaviour. Reversal may change the tight belt branch, so inspect tensioning in both directions and at travel ends.</p>
<h3>Bench calibration before integration</h3>
<p>Use a side photograph and rigid angle reference. With power isolated, identify physical stops, cable approach and hood/plate proximity to the rotor. Keep test positions inside the approved range. Mark path checkpoints. Different angles at the same command when approached oppositely suggest play, deformation or mounting movement. Keep wheel speed zero for geometry inspection; perform dynamic validation separately with the workshop procedure and guarding.</p>
<p>Record servo command, mechanical angle, three gaps, approach direction and result. Confirm that returning to an angle also restores the gap. For a common-shaft two-motor design, log battery voltage and each motor's current in the approved test: similar speeds can conceal different loading. Independent shafts require both speed measurements; unequal recovery can also alter object spin.</p>
<h3>Compare fixed and adjustable hoods fairly</h3>
<p>Keep game object, references and operating conditions constant. Record who fed it and whether entry was centred. Added turret mass changes centre of mass and reversal response. A large ring increases reduction, but small angular play remains visible at its rim: 1° at 140 mm radius corresponds to about 2.44 mm local tangential movement. Measure backlash in both directions from the same reference.</p>
<p><strong>Programming handover:</strong> identify motor encoder and physical angle measurement separately. Check cable-limited turrets at intermediate positions. Supply reference signal, physical and command limits, hood range and positions where identical angles produce different clearance. Preserve the revision's calibration table even after command curves change. Retain reproducible practice-field conditions.</p>
<div data-atlas-embed="media" data-atlas-id="514"></div>
<div data-atlas-embed="media" data-atlas-id="515"></div>

<h3>References, resources and related lessons</h3><ul>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/turrets/index.html">gm0.org · reference 1</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html">gm0.org · reference 2</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">ftc-resources.firstinspires.org · reference 3</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/turrets/full-turret.html">gm0.org · reference 4</a></li>
<li><a href="https://creativecommons.org/licenses/by-nc/2.0/">creativecommons.org · reference 5</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999713">Atlas related resource · reference 6</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999715">Atlas related resource · reference 7</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999714">Atlas related resource · reference 8</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999521">Atlas related resource · reference 9</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999729">Atlas related resource · reference 10</a></li>
</ul>
$english$)

) as translated(id,content)
on conflict (project_id,entity_type,entity_id,field_name,language) do nothing;
with labels(kind,id,node_id,title,copy) as (values
 ('media',514,999734,$english$FTC 18219 turret example$english$,$english$Identify the base and rotating assembly. Game Manual 0 · CC BY-NC 2.0.$english$),
 ('media',515,999734,$english$Turret bearing stack$english$,$english$Follow the support load path. Game Manual 0 · CC BY-NC 2.0.$english$)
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
insert into public.atlas_translations(project_id,entity_type,entity_id,field_name,language,value,content_format) values
('ftc-main','snippet',2216,'title','en','Slothboard with FTC SDK excluded','plain'),
('ftc-main','snippet',2216,'description','en','EXAMPLE TEXT/CONFIG — Project-specific configuration when the project controls the SDK and the dependency graph confirms the need. Add to the existing dependencies block; remove the direct vanilla dependency when choosing Slothboard and inspect all transitive paths. Road Runner versions are README examples, not an upgrade recommendation.','plain'),
('ftc-main','snippet',2217,'title','en','Road Runner without vanilla Dashboard','plain'),
('ftc-main','snippet',2217,'description','en','EXAMPLE TEXT/CONFIG — Sloth-recommended pattern when Slothboard supplies Dashboard. Add to the existing dependencies block; remove the direct vanilla dependency when choosing Slothboard and inspect all transitive paths. Road Runner versions are README examples, not an upgrade recommendation.','plain')
on conflict(project_id,entity_type,entity_id,field_name,language) do nothing;
commit;

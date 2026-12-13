-- English localization for homing, lifecycle and FTC foundations.
begin;
do $validate_sources$
begin
 if exists (
  select 1 from (values
   (999576, 'ddfc49750628828756669bd23d7b161e'),
   (999577, '0834834f1f10d0224d5b7dcc420ad51e'),
   (999584, 'a0e097f0dde481c3dc46e11bf948f28c'),
   (999585, '53a73e802efe623c4282a65d177973e1'),
   (999586, 'c49db7174d13cdd801c8f412c0fa0192')
  ) as expected(id,hash)
  left join public.atlas_nodes n on n.project_id='ftc-main' and n.id=expected.id
  where md5(n.content) is distinct from expected.hash
 ) then raise exception 'A Romanian source in the homing and foundations cohort has changed';
 end if;
end
$validate_sources$;
insert into public.atlas_translations
 (project_id,entity_type,entity_id,field_name,language,value,content_format)
select 'ftc-main','node',translated.id,'content','en',translated.content,'html'
from (values
 (999576, $english$
<article data-atlas-ops="operations-v1">
<h2>Homing and limits: zero, sensors and mechanisms</h2>
<p>Homing establishes mechanism position relative to a physical reference. An incremental encoder measures relative displacement; its startup value does not automatically identify distance from a travel endpoint. Resetting it changes the numeric origin at the current position, without moving the mechanism to a reference. <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/DcMotor.RunMode.html" target="_blank" rel="noopener noreferrer">[S10]</a></p>
<h2>Prerequisites</h2><ul><li>FTC DC motors.</li><li>Sensors.</li><li>State machines.</li></ul>
<h2>Separate three concepts</h2>
<table><thead><tr><th>Concept</th><th>Definition</th><th>Limitation</th></tr></thead><tbody><tr><td>Physical reference</td><td>Position identified by a sensor or known mechanical reference</td><td>Mounting, repeatability and approach direction matter</td></tr><tr><td>Numeric zero</td><td>Software coordinate origin</td><td>Can be established at an incorrect physical location</td></tr><tr><td>Soft limit</td><td>Command restriction using estimated position</td><td>Cannot correctly protect with invalid origin or encoder data</td></tr></tbody></table>
<p>A mechanical stop is not a limit sensor. It can withstand some load without reporting position. Current thresholds can detect contact in certain designs but depend on transmission, friction, load and supply; they are not universal reference substitutes.</p>
<h2>Signs are part of the algorithm</h2>
<p>This example models a horizontal axis. Positive power moves away from the sensor and increases encoder position. Zero is the lower limit and allowed positions are positive. Reconcile actual motor and encoder signs before use: changing only a controller sign can invert protection.</p>
<p>Physical conversion includes where ticks/revolution are specified, gearing and geometry. Illustratively, 560 ticks per output-shaft revolution with 40 mm travel/revolution gives 14 ticks/mm; 700 ticks means 50 mm from zero. If ticks refer to a shaft before gearing, conversion changes. Do not copy another robot's limits.</p>
<h2>Electrical and logical signals</h2>
<p>REV Touch Sensor uses channel N+1 and active-low electrical signaling. TouchSensor.isPressed() expresses pressed directly. Raw DigitalChannel levels need separate interpretation. A physical digital connector carries two channels, so the configured logical channel matters. <a href="https://docs.revrobotics.com/rev-crossover-products/sensors/touch-sensor/specs" target="_blank" rel="noopener noreferrer">[S11]</a> <a href="https://docs.revrobotics.com/duo-control/sensors/digital" target="_blank" rel="noopener noreferrer">[S12]</a></p>
<p>The example removes motion toward the sensor on first contact. Debounce then decides when stable contact permits zeroing, rather than deliberately driving into the stop throughout confirmation.</p>
<h2>State machine</h2>
<table><thead><tr><th>State</th><th>Action</th><th>Exit</th></tr></thead><tbody><tr><td>UNHOMED</td><td>No normal motion; await explicit homing</td><td>RELEASING if initially pressed, otherwise SEEKING</td></tr><tr><td>RELEASING</td><td>Move slowly away from initial contact</td><td>SEEKING after stable release; FAULT on deadline</td></tr><tr><td>SEEKING</td><td>Approach slowly and stop at contact</td><td>READY and one encoder-reset pulse after confirmation</td></tr><tr><td>READY</td><td>Permit bounded commands after arming</td><td>FAULT for position contradictions; UNHOMED on cancellation</td></tr><tr><td>FAULT</td><td>Zero command for this horizontal model</td><td>New explicit request can start another homing trial</td></tr></tbody></table>
<p>Total time and maximum travel protect against different faults. A motionless encoder defeats the travel check, but time can still expire if code runs. A stuck-pressed switch must not instantly pass releasing. One algorithm cannot reliably identify every plausible false sensor signal.</p>
<div data-atlas-embed="code" data-atlas-id="2273"></div>
<h3>Separate first contact from origin confirmation</h3>
<p>Switch bounce can briefly alternate levels. Remove motion toward contact at the first pressed sample, then require an uninterrupted observed stable window. The table uses logical pressed status, after converting active-low input.</p>
<table><thead><tr><th>Time</th><th>Logical sensor</th><th>Command</th><th>Confirmation</th></tr></thead><tbody><tr><td>100 ms</td><td>Pressed</td><td>Zero</td><td>Window starts</td></tr><tr><td>120 ms</td><td>Released</td><td>Seeking resumes in this model</td><td>Window resets</td></tr><tr><td>160 ms</td><td>Pressed</td><td>Zero</td><td>New window starts</td></tr><tr><td>220 ms</td><td>Pressed</td><td>Zero</td><td>60 ms observed contact; zero permitted</td></tr></tbody></table>
<p>At 20 ms sampling, contact is also observed at 180 and 200 ms. If resuming seeking after release is unsuitable for a particular axis, enter fault instead. The lab permits resumption and can inject STOP on the confirmation iteration. Physical movement can continue after command removal. Assess reference repeatability with repeated measured stops, encoder data and an independent reference.</p>
<h3>Estimate distance between detection and physical stop</h3>
<p>For approach speed v, reaction latency L and constant braking magnitude b, reaction travel is vL and braking travel is average velocity v/2 times stopping time v/b:</p>
<p>\[d_{\mathrm{stop}}\approx vL+\frac{v^2}{2b}.\]</p>
<p>With v=0.05 m/s, L=0.04 s and b=0.5 m/s², reaction is 2 mm and braking 2.5 mm: 4.5 mm total under these assumptions, excluding backlash and load variation. The 60 ms window authorizes zero; it is not extra commanded travel toward the switch. Check search deadline and travel bound separately.</p>
<p><strong>Practice.</strong> How does doubling speed change stopping distance? Why does confirmation begin at 160 ms rather than the first 100 ms pulse?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=homing-contact-priority">Compare raw contact, command and reset</a> · <a href="https://ftcprogrammingatlas.com/node/999570">Check STOP versus confirmation priority</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/android_studios.pdf#page=200">FIRST programming documentation</a></p>
<h2>SDK integration</h2>
<p>HomingAxis is pure logic producing commands from observations. Its FTC adapter reads switch and encoder once per iteration, resets only when zeroEncoder is emitted, then restores a running mode. Keep public-class filenames and package consistent. <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/DcMotor.RunMode.html" target="_blank" rel="noopener noreferrer">[S10]</a></p>
<div data-atlas-embed="code" data-atlas-id="2274"></div>
<p>The OpMode is @Disabled because signs, limits and hardware names are illustrative. It requires NeutralRearmGate from Gamepad. X starts homing only from neutral; after success, manual motion requires neutral and a new A press. B cancels reference and action. Homing does not begin in INIT; STOP exits the loop.</p>
<h2>Outside this model</h2>
<p>A vertical axis can fall at zero power. BRAKE electrically resists motion but does not guarantee static load holding. Counterbalance, mechanical brake, gearing and control policy belong to the mechanism design. This is explicitly a horizontal example.</p>
<p>Two coupled motors require a policy for side-to-side disagreement. One switch does not establish both sides' alignment. External and motor encoders may use different origins and units; RUN_TO_POSITION uses its own motor coordinates. Resetting another position source does not align them automatically.</p>
<p>After restart, supply loss or a fault invalidating position, a surviving static homed=true cannot establish a valid physical reference. If that relationship is unjustified, position reference is unknown.</p>
<h2>Official sources</h2><ul><li>[S10] <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/DcMotor.RunMode.html" target="_blank" rel="noopener noreferrer">FTC RobotCore 12.0.0 motor modes</a></li><li>[S11] <a href="https://docs.revrobotics.com/rev-crossover-products/sensors/touch-sensor/specs" target="_blank" rel="noopener noreferrer">REV Touch Sensor specifications</a></li><li>[S12] <a href="https://docs.revrobotics.com/duo-control/sensors/digital" target="_blank" rel="noopener noreferrer">REV digital sensors</a></li></ul>
<section><h2>Before hardware: dependencies and tests</h2><div data-atlas-embed="media" data-atlas-id="328" contenteditable="false"></div><p><a href="https://www.revrobotics.com/rev-31-1425/" target="_blank" rel="noopener noreferrer">Image source: REV Touch Sensor wiring and port pairs</a></p>
<table><thead><tr><th>File</th><th>Source</th><th>Role</th></tr></thead><tbody><tr><td>HomingAxis.java</td><td>This lesson</td><td>SDK-independent FSM</td></tr><tr><td>AtlasHomingOpMode.java</td><td>This lesson; use the declared class name</td><td>@Disabled horizontal-axis adapter</td></tr><tr><td>NeutralRearmGate.java</td><td><a href="https://ftcprogrammingatlas.com/node/999475" target="_blank" rel="noopener noreferrer">Gamepad</a></td><td>Permission and rearming in the same atlasdocs package</td></tr></tbody></table>
<ol><li>If initially pressed, release then seek slowly; do not assume immediate zero.</li><li>Stop on raw contact before debounce confirmation; zero once afterward.</li><li>Simulate timeout and excessive travel: retain FAULT without automatic resumption.</li><li>Check limit rejection and explicit rearming.</li></ol><p>Calibrate signs, power, travel and timeout on the actual mechanism. Photograph released and pressed switch positions with reference and wiring visible. Do not extrapolate this horizontal model to a gravity-loaded lift.</p></section>
</article>
$english$),
 (999577, $english$
<article data-atlas-ops="operations-v1">
<h2>Stopping, restarting and resuming an FTC program</h2>
<p>Lifecycle defines resource creation, active execution and termination. Correct START behavior is insufficient: STOP can arrive before START, INIT can throw, and an action can lose a required resource. Give each transition explicit meaning.</p>
<h2>Prerequisites</h2><ul><li>FTC OpModes.</li><li>Hardware classes and subsystem architecture.</li></ul>
<h2>INIT, START and STOP in LinearOpMode</h2>
<p>runOpMode() begins in INIT. waitForStart() waits for START or stop-related interruption; check isStopRequested() afterward. Active loops use opModeIsActive(), while initialization loops may use opModeInInit(). A local running flag has no automatic relationship to STOP. <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/eventloop/opmode/LinearOpMode.html" target="_blank" rel="noopener noreferrer">[S13]</a></p>
<table><thead><tr><th>Phase</th><th>Responsibility</th><th>Typical mistake</th></tr></thead><tbody><tr><td>INIT</td><td>Mapping, configuration, initial state and readiness</td><td>Starting a match action early</td></tr><tr><td>START</td><td>New time origin and explicit motion permission</td><td>Timing includes the INIT wait</td></tr><tr><td>RUNNING</td><td>Short steps with lifecycle and action checks</td><td>Inner loop ignores stop</td></tr><tr><td>STOP/exit</td><td>Cancel, apply mechanism-appropriate outputs and release owned resources</td><td>Cleanup only on normal completion</td></tr></tbody></table>
<h2>STOP is a request rather than an arbitrary code jump</h2>
<p>requestOpModeStop() requests termination. It does not replace return when the current method must exit or instantly interrupt every I/O call. Code must reach a stop-aware condition and permit termination. <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/eventloop/opmode/LinearOpMode.html" target="_blank" rel="noopener noreferrer">[S13]</a></p>
<p>If invalid data triggers STOP followed by five motor commands, the request does not automatically skip those commands. An abandon branch must also end that action's control flow using the appropriate transition or return.</p>
<h2>Cleanup after partial initialization</h2>
<p>Initialization may fail after mapping one device but before others. Initialize resource references to null and clean up only acquired resources. finally runs on ordinary exits, returns and exception propagation; power loss, process termination and permanent thread blockage are outside that guarantee. <a href="https://docs.oracle.com/javase/tutorial/essential/exceptions/finally.html" target="_blank" rel="noopener noreferrer">[S14]</a></p>
<div data-atlas-embed="code" data-atlas-id="2275"></div>
<p>The @Disabled example uses NeutralRearmGate and an illustrative motor. A permits motion only after neutral and a fresh press; B revokes permission. Exceptions are logged then rethrown, retaining SDK context instead of continuing incomplete control. Adapt hardware before enabling.</p>
<p>One failed resource close must not prevent attempts to close others. Follow ownership: stop command producers before releasing resources they use. A subsystem must not arbitrarily close borrowed resources.</p>
<h2>Interruption and threads</h2>
<p>Java interruption is cooperative. Do not swallow InterruptedException and resume the loop. If propagation is impossible, restore Thread.currentThread().interrupt() and terminate the operation. Restoring the flag without exiting a faulty loop does not fix its design. <a href="https://docs.oracle.com/javase/tutorial/essential/concurrency/interrupt.html" target="_blank" rel="noopener noreferrer">[S17]</a></p>
<div data-atlas-embed="code" data-atlas-id="2276"></div>
<p>Workers need owners and bounded lifetimes. shutdownNow() requests interruption, not forced termination of arbitrary code. It does not justify parallel writers to the same hardware. Unbounded Future.get() can block the thread responsible for noticing STOP.</p>
<h2>What each restart level changes</h2>
<table><thead><tr><th>Operation</th><th>Meaning</th></tr></thead><tbody><tr><td>New OpMode instance</td><td>Instance fields rebuilt; static state can live longer</td></tr><tr><td>Restart Robot</td><td>Robot-side application reinitialization, not necessarily Android reboot</td></tr><tr><td>Application restart</td><td>Process and resource lifetime change</td></tr><tr><td>Hardware power cycle</td><td>References, transient configuration and position knowledge can become invalid</td></tr></tbody></table>
<p>Static variables are unreliable persistence: they may survive OpModes in one process and disappear when it restarts. Singletons retaining DcMotor, OpMode or Android context can retain old sessions. Persistent configuration differs from live hardware objects.</p>
<h2>Resuming requires valid context</h2>
<p>An old target may use an invalid coordinate frame; an automatic sequence may expect a piece no longer held. Cancel old intent, queues and targets rather than merely setting power to zero temporarily.</p>
<p>Explicit rearming separates resource recovery from operator intent. A new action may need controller-integral reset, mechanism homing or a fresh vision frame. The consuming subsystem defines its prerequisites.</p>
<h2>Official sources</h2><ul><li>[S13] <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/eventloop/opmode/LinearOpMode.html" target="_blank" rel="noopener noreferrer">FTC LinearOpMode</a></li><li>[S14] <a href="https://docs.oracle.com/javase/tutorial/essential/exceptions/finally.html" target="_blank" rel="noopener noreferrer">Oracle Java finally</a></li><li>[S17] <a href="https://docs.oracle.com/javase/tutorial/essential/concurrency/interrupt.html" target="_blank" rel="noopener noreferrer">Oracle Java interrupts</a></li></ul>
<section><h3>Data recovered: did motion permission recover?</h3>
<p>An action loses a required heartbeat. Its owner records the fault, applies appropriate stopping and invalidates intent. The operator still holds the button. On recovery that held button remains old intent. Checking only validData &amp;&amp; buttonHeld can restart motion immediately.</p>
<table><thead><tr><th>Simulation time</th><th>Owner observes</th><th>Rearm policy</th></tr></thead><tbody><tr><td>140 ms</td><td>Watchdog expired; button held</td><td>Revoke permission and action</td></tr><tr><td>240 ms</td><td>Data valid; still held</td><td>Remain stopped</td></tr><tr><td>280 ms</td><td>Valid data; released</td><td>Enable detection of a new press; no motion</td></tr><tr><td>340 ms</td><td>Fresh press and valid prerequisites</td><td>May accept a new action</td></tr></tbody></table>
<p>Neutral must be observed after recovery. Release and repress between samples do not qualify if software sees only held. Expiry after neutral revokes eligibility and requires neutral again after the next recovery. STOP follows OpMode lifecycle. Same-session sensor recovery and a new INIT→START remain distinct transitions.</p>
<p>Rebuild any required target, position reference or observation. Validate delayed worker results against current session, revision and age in the owner before commands. Bench logs should include stop reason, first valid sample, neutral observation and first new command: their order explains permission.</p>
<p><strong>Practice.</strong> Release at 200 ms, repress at 220 ms, data recovery at 240 ms: what must still be observed? What if STOP arrives at 330 ms?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=watchdog-rearm">Compare explicit rearm with automatic resumption</a> · <a href="https://ftcprogrammingatlas.com/node/999514">Calculate observable watchdog expiry</a> · <a href="https://ftc-resources.firstinspires.org/ftc/archive/2026/team/robot-troubleshooting#page=37">FIRST cooperative OpMode stopping</a></p>
<h2>Lifecycle protocol: STOP before START</h2>
<table><thead><tr><th>Test</th><th>Expected result</th></tr></thead><tbody><tr><td>INIT→STOP without START</td><td>No active control loop; cleanup runs</td></tr><tr><td>START while arm button held</td><td>No accidental arming; release and repress required</td></tr><tr><td>Permission withdrawn during action</td><td>Owner cancels commands, targets and queues</td></tr><tr><td>Restart then resume</td><td>Revalidate hardware and data before new commands</td></tr></tbody></table>
<p>AtlasLifecycleOpMode requires NeutralRearmGate.java from <a href="https://ftcprogrammingatlas.com/node/999475" target="_blank" rel="noopener noreferrer">Gamepad</a> in atlasdocs. Start tests with disconnected or appropriately supported actuators. finally handles ordinary exits and propagated exceptions, without guaranteeing execution after power loss or Android process termination.</p></section>
</article>
$english$),
 (999584, $english$
<h2>The manual is the authority</h2>
<p>“It was legal last year,” “another team did it” and “someone on Discord said so” do not replace official documentation. The Competition Manual defines eligibility, inspection, event procedures, awards, arena, gameplay, construction, tournaments and terminology.</p>
<p>Older seasons often use Game Manual, including Part 1 and Part 2. FIRST's consolidated Competition Manual serves the same regulatory role. When Atlas, a teammate, mentor, video or post conflicts with updated official FIRST documentation, consult and follow the official source. Atlas explains and connects that source rather than replacing it.</p>
<h2>The 2026–2027 official resource set: dated source snapshot</h2>
<p>The Romanian source records a <strong>5 December 2026 snapshot</strong>: BIOBUZZ full manual TU12, published 3 December, with matching full PDF and HTML. Individual sections retain their own revisions: §10 Game Details TU10, §11 Game Rules TU12 and §12 Robot Construction Rules TU08. These are historical references, not a claim about the latest edition whenever this lesson is read. DECODE examples below use its archived season.</p>
<table><thead><tr><th>Need</th><th>Open</th><th>Record for the team</th></tr></thead><tbody><tr><td>What scores, when and under which conditions</td><td>Manual §§8–11 and glossary</td><td>Exact condition, phase, figure and exception</td></tr><tr><td>Robot legality and inspection</td><td>§3, §12 and inspection checklist</td><td>Rule, measurement or part number and verification evidence</td></tr><tr><td>Clarification or edition change</td><td>Team Q&amp;A, applicable manual and Combined Team Update</td><td>Answer ID, edition and affected task; follow official instructions for unresolved questions</td></tr><tr><td>Field dimensions and assembly</td><td>Playing Field Resources, §9 drawings, assembly and mitigation guides</td><td>Datum, units, tolerance and CAD revision</td></tr><tr><td>Judging, awards or advancement</td><td>§6, §4, §§13–15 and event page</td><td>Event type, submissions and allocated places</td></tr><tr><td>Affiliation, calendar and local documents</td><td>Nație Prin Educație or local partner</td><td>Local requirements, deadline and organizer confirmation</td></tr></tbody></table>
<p><strong>Revision exercise.</strong> A kickoff field dimension was used in team CAD. Compare figure 9-10 after TU01 with that model. Revise drawing and test fixture together. Record date, TU, rule/figure, affected projects, owner and verification, including “no impact” findings.</p>
<p><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST manual, Q&amp;A and season resources</a> · <a href="https://ftc-resources.firstinspires.org/ftc/game/tu-combined">Combined update register</a> · <a href="https://ftcprogrammingatlas.com/node/999589">Atlas BIOBUZZ TU00–TU12 timeline</a></p>
<h2>Learn navigation rather than memorizing everything</h2>
<p>The manual is large and changes. Learn relevant rule families, definitions, exceptions, revision history and how to separate rule text from interpretation. When an edge case is unresolved, know where to search next.</p>
<h2>Manual organization</h2>
<p>Structure can change by season. Typical topics include introduction, eligibility and inspection, advancement, event rules, awards, game overview, arena, scoring details, game rules, construction, tournament or league play, and glossary. Identify the problem category before searching random words.</p>
<ul><li>Robot legality: construction and inspection.</li><li>Match behavior: game rules.</li><li>Scoring: game details and game rules.</li><li>Event conduct: event rules.</li><li>Rankings and playoffs: tournament or league sections.</li><li>Awards: awards section.</li><li>Unfamiliar defined term: glossary.</li></ul>
<h2>Rule families</h2>
<h3>G: game rules</h3><p>Match behavior, game-element interaction, contact, penalties and special gameplay situations.</p>
<h3>R: robot construction</h3><p>Components, control system, energy, actuators, construction and safety. Technical performance does not compensate for an illegal mechanism.</p>
<h3>I: inspection and eligibility</h3><p>Working hardware still needs to satisfy official entry and inspection requirements.</p>
<h3>E: event rules</h3><p>Event procedures and conduct.</p>
<h3>T: tournament rules</h3><p>Scheduling, rankings, playoffs and competition procedures. Other families include A for awards and L for league play. Prefixes orient the reader; use the actual season's organization.</p>
<h2>Glossary definitions matter</h2>
<p>Ordinary synonyms can have distinct technical meanings. Find the rule, identify its defined terms, read those definitions, reread the rule and only then conclude. This often resolves apparent disagreement.</p>
<h2>Read the entire rule</h2>
<ol><li>Read full text, not just a title or screenshot.</li><li>Check defined terms.</li><li>Read neighboring rules.</li><li>Find exceptions.</li><li>Check penalties.</li><li>Check Team Updates.</li><li>Search Q&amp;A if ambiguity remains.</li></ol>
<p>Words such as must, may, only, except, unless and must not can change interpretation substantially.</p>
<h2>Examples and pictures are not automatically new rules</h2>
<p>Illustrations explain cases, but do not infer a new requirement from an isolated image. Identify the official text permitting, prohibiting or defining the situation. A video screenshot alone does not finish the investigation.</p>
<h2>Game Animation introduces the game</h2>
<p>Animation quickly explains field and objectives; the updated manual defines requirements. If they appear inconsistent, investigate official text.</p>
<h2>Team Updates change the manual</h2>
<p>Kickoff documents can change before Championship. FIRST publishes corrections and clarifications through Team Updates. The source also contains an older TU02 example; treat it as an illustration of revision changes, not a competing current-version statement.</p>
<h3>Before an event</h3><ul><li>Check the latest applicable manual.</li><li>Read relevant updates.</li><li>Review rules affecting mechanisms and strategy.</li><li>Check important Q&amp;A cases.</li><li>Do not rely on an old local PDF without checking its revision.</li></ul>
<h2>Official Team Q&amp;A</h2>
<p>Search existing questions on gameplay, rules, judging, advancement, construction and setup before submitting. Read answers with the updated manual; clarifications can lead to formal updates.</p>
<h3>Ask a precise question</h3>
<p>Replace “can we do this?” with a specified configuration and situation tied to a rule and definition. Search relevant terms and existing answers, cite the rule and include every detail that could affect the result.</p>
<h2>Competition Manual AI assistance</h2>
<p>The source identifies FIRST's Competition Manual AI Chatbot on Game &amp; Season Resources as a navigation aid. Use it to locate component rules, sections and search terms, then open the official source and verify edition and wording. A persuasive chatbot answer does not establish legality or inspection compliance.</p>
<h2>FTC documentation extends beyond the manual</h2>
<h3>Playing Field Resources</h3><p>Use Initial Field Element Assembly Guide, Event Field Setup Guide, Field Acceptance Checklist, Field Mitigation Guide, Field Reset Guide and official CAD for assembly and setup questions.</p>
<h3>Event guides</h3><p>Tournament Guide, Event Technical Checklist, Field Operations Guide, Referee Tablet Guide, Judging Process Guide and judging question banks explain event operation. They help scrimmage organizers and volunteers understand work beyond team play.</p>
<h3>FTC Live, networking and event software</h3><p>Separate guides cover FTC Live setup and networking, FIRST Event Portal (formerly FTC Scoring), teams and coaches, regional/league management, official events and Wi-Fi planning. Scoring-software problems may need those documents rather than construction rules.</p>
<h3>Volunteer manuals</h3><p>Role-specific materials cover Control System Advisor, Event Director, Field Supervisor, FIRST Technical Advisor, referees, judges and advisors, robot inspectors, scorekeepers and volunteer coordinators. Competition is a coordinated system with distinct documentation for each responsibility.</p>
<h2>Choose the appropriate source</h2>
<ul><li>Gameplay: Competition Manual.</li><li>Robot legality: manual and inspection resources.</li><li>Field elements: field resources.</li><li>Rule edge cases: manual, updates and Q&amp;A.</li><li>Fast section discovery: AI navigation followed by source verification.</li><li>Tournament organization: event guides.</li><li>Event network and scoring: FTC Live/Event Portal documentation.</li><li>Volunteer responsibilities: that role's manual.</li></ul>
<h2>Translations help understanding</h2>
<p>The source notes unofficial translations, including Romanian, on FIRST's season page. For consequential interpretation, verify updated official English. Words such as contact, control, possess, may and must can carry precise meaning.</p>
<h2>A practical team workflow</h2>
<ol><li>Specify the mechanism exactly.</li><li>Identify rule family and relevant rules.</li><li>Check definitions.</li><li>Read exceptions and penalties.</li><li>Verify edition and updates.</li><li>Search Q&amp;A if unresolved.</li><li>Keep rule numbers with the conclusion.</li></ol>
<h3>Check an archived scoring example</h3>
<p>Use <strong>DECODE 2025–2026 TU32</strong>, not assumed future rules. Ask when AUTO PATTERN is evaluated if pieces stop ten seconds after AUTO ends.</p>
<ol><li>Section 10.4 gives an eight-second standard AUTO-to-TELEOP interval in that edition.</li><li>Section 10.5 B chooses the earlier of piece rest and TELEOP start. With rest at ten and TELEOP at eight seconds, evaluation is eight seconds after AUTO.</li><li>Section 15.2.2 gives the Championship exception of fifteen seconds; the same rest time makes evaluation ten seconds after AUTO.</li><li>Record season, revision, event type, sections and observed facts. Repeat the investigation with the applicable manual for a future event.</li></ol>
<p><strong>Practice.</strong> What additional information is missing if someone cites section 10.4 alone?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=decode-scoring-checkpoints">Compare evaluation times</a> · <a href="https://ftcprogrammingatlas.com/node/999587">Separate match clocks</a> · <a href="https://ftc-resources.firstinspires.org/ftc/archive/2026/game/cm-html/DECODE_Competition_Manual_TU32.htm">FIRST archived DECODE TU32</a></p>
<h2>Atlas and official authority</h2>
<p>Atlas explains and connects official material without copying the entire manual into a potentially stale replacement. Official documentation remains authoritative.</p>
<h2>Remember</h2><ul><li>Know rule families and definitions.</li><li>Check updates and applicable Q&amp;A.</li><li>Use animation and AI for orientation, then verify text.</li><li>Choose field, event, software and volunteer resources for their own subjects.</li><li>Use current official English for important interpretation.</li></ul>
<h2>Official resources</h2><ul><li><a href="https://ftc-resources.firstinspires.org/ftc/game" target="_blank" rel="noopener noreferrer">Current Game &amp; Season Resources</a>: manual, updates and season tools.</li><li><a href="https://ftc-resources.firstinspires.org/ftc/field" target="_blank" rel="noopener noreferrer">Playing Field Resources</a>: setup, reset, CAD and assembly.</li><li><a href="https://ftc-resources.firstinspires.org/ftc/event" target="_blank" rel="noopener noreferrer">Event Resources</a>: tournaments, judging, FTC Live and Event Portal.</li><li><a href="https://ftc-resources.firstinspires.org/ftc/volunteer" target="_blank" rel="noopener noreferrer">Volunteer Resources</a>: manuals and training.</li><li><a href="https://ftc-resources.firstinspires.org/ftc" target="_blank" rel="noopener noreferrer">FTC Resources Home</a>.</li></ul>
<h3>Mechanical and CAD handoff before competition</h3>
<p>Use the manual for robot limits, starting configuration, expansion, actuators, wiring, materials and event rules. Use applicable official CAD, assembly/setup guides and field acceptance checks for geometry. Record rule and revision on drawings and verify feature-specific tolerances. Apply relevant battery, cart and pit-tool procedures. Preserve service clearance and mechanism position; train autonomous routines at nominal geometry and permitted variations. The field lesson supplies measurement sheets and checklist examples.</p>
<h4>Related documentation and lessons</h4><ul><li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST BIOBUZZ manual and updates</a></li><li><a href="https://ftc-resources.firstinspires.org/ftc/field">Official field resources</a></li><li><a href="https://ftcprogrammingatlas.com/node/999716">CAD to workshop: drawings, BOM and first part</a></li><li><a href="https://ftcprogrammingatlas.com/node/999715">Chassis, arm, lift and intake design</a></li></ul>
<h3>Competition-day checklists</h3><p><a href="https://ftcprogrammingatlas.com/node/999588">See practical assembly and programming checklists in FTC events.</a></p>
$english$),
 (999585, $english$
<h2>What is an FTC robot?</h2><div data-atlas-embed="media" data-atlas-id="362"></div>
<p>An FTC robot is more than a chassis and motors: it is a team-built electromechanical system for the season game, including power, communication, control and motion. Structure, drivetrain, mechanisms, motors, servos, Control Hub, optional Expansion Hub, battery, sensors, encoders, cameras, wiring and software must work together.</p>
<p>An excellent intake cannot compensate for power loss, autonomous code cannot rescue a loose cable, and speed is unhelpful without controllability. Design a system rather than a collection of parts.</p>
<h2>1. Structure and chassis</h2>
<p>The chassis supports drivetrain, electronics and mechanisms and carries match loads. It needs rigidity, repair access, adaptable construction, accessible electronics, compliance with season size limits and a manageable center of gravity. Aluminum profiles, plates, sheet metal, printed parts and commercial components can be combined; choose architecture for the intended function.</p>
<h2>2. Drivetrain</h2>
<p>Motors, wheels, shafts, bearings, gearing/chains/belts or direct drive and supporting structure create motion. Mecanum permits translation, strafing and rotation, but tank, omni and custom designs can suit other priorities. Choose for game tasks, handling, reliability and team resources rather than popularity.</p>
<h2>3. Game mechanisms</h2>
<p>A mechanism collects, transfers, lifts, positions or interacts with a game element. Common functional names include intake, transfer, lift/elevator, arm, outtake/deposit, claw/gripper and extension. They are descriptive concepts rather than compulsory official categories.</p>
<h3>Start with function</h3><p>Specify the required movement from X to Y and repeatability before selecting motors and servos. Available parts should not be the only definition of the task.</p>
<h2>4. Motors</h2><div data-atlas-embed="media" data-atlas-id="363"></div>
<p>Motors commonly provide continuous rotation for drivetrain, lifts, intakes, arms and flywheels. Encoders measure rotation, supporting speed, position and distance estimates. The feedback loop is request, command, physical movement, encoder observation and comparison. Position control, PID and localization build on that loop.</p>
<h2>5. Servos</h2><div data-atlas-embed="media" data-atlas-id="364"></div>
<p>Servos commonly position compact mechanisms such as claws, wrists, gates, linkages and transfer devices. Continuous-rotation variants exist, but differ conceptually from positional servos and ordinary DC motors. Choose using torque, speed, travel, control, power supply and function.</p>
<h2>6. Control Hub and Expansion Hub</h2><div data-atlas-embed="media" data-atlas-id="365"></div><div data-atlas-embed="media" data-atlas-id="366"></div>
<p>REV Control Hub combines the computer running Robot Controller with hardware interfaces for motors, servos, sensors, compatible USB cameras and other permitted devices. Expansion Hub adds ports; it does not run the team's main Robot Controller program in this usual architecture. The next control-system lesson connects DS, RC, gamepads, networking and OpModes.</p>
<h3>Trace power and data separately</h3>
<p>In the described FIRST configuration, XT30 supplies 12 V and RS-485 carries interhub data. A powered module can still fail to respond without data.</p>
<table><thead><tr><th>Path</th><th>Connects</th><th>Evidence</th></tr></thead><tbody><tr><td>XT30</td><td>Robot supply to module power input</td><td>Trace the physical path and interpret its indicator using REV guidance</td></tr><tr><td>RS-485</td><td>Control Hub communication port to Expansion Hub</td><td>Check whether RC currently detects the powered module</td></tr><tr><td>Motor port</td><td>Actuator to one hub and port</td><td>Record, for example, Expansion Hub motor 0; Control Hub motor 0 is another channel</td></tr></tbody></table>
<p>Compare saved configuration with actual actuator location. A saved Expansion Hub entry can remain even when the module is currently absent. Power down before modifying interhub wiring according to FIRST's procedure.</p>
<p><strong>Practice.</strong> What separately demonstrates Expansion Hub power and functional data communication?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=control-hub-link-isolation">Compare power and data paths</a> · <a href="https://ftcprogrammingatlas.com/node/999586">Continue with layered diagnosis</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/control_system.pdf#page=110">FIRST connecting Expansion Hub</a></p>
<h2>7. Battery and power</h2><div data-atlas-embed="media" data-atlas-id="367"></div>
<p>A rechargeable 12 V robot battery supplies the control system and actuators through the applicable distribution and approved devices. Trace battery to main distribution, then hub power and actuator/sensor supply. Even good mechanics and software can lose operation through depleted or degraded batteries, loose connectors, damaged wires, poor contacts, simultaneous current demand or snagged cabling. A sufficiently deep supply sag can interrupt power or communication: brownout.</p>
<h2>8. Wiring is designed, not added at the end</h2>
<p>Route outside pinch and moving zones, support heavy connectors, retain battery/hub access and label similar connections. Provide enough joint travel slack without letting cables enter wheels or gears. Make pit diagnosis quick. Intermittent “usually works” wiring is not a competition-quality result.</p>
<h2>9. Sensors and feedback</h2>
<p>Encoders, IMUs, distance/color/touch sensors, cameras, odometry modules and other season-permitted devices provide information. They do not independently decide robot behavior. Physical state is measured, transported into software, interpreted and converted into actuator commands. Precise autonomous mechanisms depend on reliable feedback.</p>
<h2>10. Cameras and vision</h2>
<p>Cameras support game-element or AprilTag detection, autonomous decisions, alignment and debugging. Compatible UVC and other permitted systems depend on configuration and season. The camera is the sensor; detection, pose estimation and action selection remain software tasks.</p>
<h2>11. Hardware Configuration</h2><div data-atlas-embed="media" data-atlas-id="368"></div>
<p>The hub does not infer that motor 0 means frontLeft. Connect the device, assign its logical name in configuration and request that name through hardwareMap. Physical port, saved configuration, logical name and code must agree. Moving wiring without updating configuration can look like a programming bug.</p>
<h2>12. Subsystems</h2>
<p>Drivetrain, intake, transfer, lift, outtake and vision can each own mechanics, actuators, sensors, code, states and operating conditions. These boundaries help all departments discuss the same robot functions, rather than only organizing programmers.</p>
<h2>13. Dimensions and robot legality</h2>
<p>Consult the applicable Robot Construction Rules for starting size, expansion, components, actuators, electrical system, materials, mechanisms, operator console and inspection.</p>
<h3>Season-specific example from the Romanian source</h3>
<p>The source's BIOBUZZ 2026–2027 example identifies R102's 18×18×18 in starting cube, approximately 45.70 cm per side, and R105's general 18×24×29 in expansion envelope. It also notes no explicit weight limit in that example. These are season-specific source references rather than reusable limits for future games: verify the applicable manual revision before design. Weight still affects current demand, handling, transport and performance.</p>
<h2>Turn a formula into a mechanical decision</h2>
<p>Define a measurable function: lift 1.2 kg through 0.40 m without tipping or exceeding the test's current limits. Set acceptance criteria and check speed, accuracy, rigidity and repair time separately. Gearing changes require joint command and encoder-conversion review.</p>
<table><thead><tr><th>Concept</th><th>Mechanical question</th><th>Bench verification</th></tr></thead><tbody><tr><td>Vectors and geometry</td><td>Where is center-of-mass projection relative to wheel support polygon?</td><td>Compare stowed and extended configurations. Edge proximity reduces static margin; acceleration and terrain change dynamic behavior</td></tr><tr><td>Torque and lever arm</td><td>What joint torque does payload create?</td><td>A horizontal 0.25 m lever with 1.2 kg gives 1.2×9.81×0.25≈2.94 N·m from payload alone; add arm mass, friction and acceleration</td></tr><tr><td>Energy and power</td><td>What work does lifting require?</td><td>1.2×9.81×0.40≈4.71 J; over 0.8 s, useful average mechanical power≈5.89 W. Electrical input also covers losses</td></tr><tr><td>Measurement statistics</td><td>Does it repeatedly work?</td><td>Record success, cycle time, collisions and conditions; compare matching trials and known battery/load conditions</td></tr></tbody></table>
<p>Use dimensioned drawing, simple model, supervised low-energy test, measurements, decision and retest. Keep CAD, BOM, program revision and results together so another teammate can rebuild and verify.</p>
<p><a href="https://ftcprogrammingatlas.com/node/999592">FTC control mathematics</a> · <a href="https://ftcprogrammingatlas.com/node/999521">Rotational inertia and energy</a> · <a href="https://ftcprogrammingatlas.com/node/999586">Prepare the control system for its first test</a></p>
<h3>Handoff across CAD, assembly, electronics and software</h3>
<p>Changing effective drum radius from 12 to 15 mm changes constant-radius travel per revolution from about 75.4 to 94.2 mm. That is 25% more travel and 25% more drum torque for equal cable force. Cable layers, slip and backlash can alter actual travel. Update CAD, mechanism records and code calibration together.</p>
<table><thead><tr><th>Owner</th><th>Check before handoff</th><th>Evidence</th></tr></thead><tbody><tr><td>CAD</td><td>Drum revision, fasteners, travel, wiring clearance and neighboring mechanisms</td><td>Revisioned assembly, dimensions, proposed travel and replaced parts</td></tr><tr><td>Assembly</td><td>Actually installed part, measured travel, play, alignment and changes from drawing</td><td>Installed revision, mm measurements and binding notes</td></tr><tr><td>Electronics</td><td>Motor, encoder and home-sensor ports; cable routing across travel</td><td>Revisioned port map and physical sensor-to-telemetry test</td></tr><tr><td>Software</td><td>Ticks/mm, signs and limits from real measurements; position error, reversal and stopping</td><td>Code revision paired with mechanical revision, measurements and thresholds</td></tr><tr><td>Integration and driving</td><td>Repeat matching before/after trials and assess game-task benefit</td><td>Both result sets, remaining failures and retain/revert decision</td></tr></tbody></table>
<p>Choose trial count and success criteria first: for example, ten returns to a height without mechanical contact and usable driver behavior. Record CAD, installed component, hub configuration and code. If tape measurement disagrees with telemetry, compare the conversion model with observed travel first.</p>
<p><a href="https://ftcprogrammingatlas.com/node/999030">Team roles and working models</a> · <a href="https://ftcprogrammingatlas.com/node/999586">Driver handoff</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/robot_building/wiring_guide/wiring-guide.html">FIRST robot wiring guide</a></p>
<h2>14. Inspection mindset</h2>
<p>Check legality during idea, prototype and final design, then self-inspect before event inspection using official checklists. Inspection does not transfer the team's compliance responsibility to inspectors.</p>
<h2>15. What makes a robot effective?</h2>
<h3>Reliability and consistency</h3><p>Repeat actions without breakage, jams or disconnections across realistic conditions, rather than only one ideal demonstration.</p>
<h3>Serviceability, simplicity and modularity</h3><p>Reach failed parts between matches. Every added mechanism creates wiring, code, failure modes and maintenance. Replace subsystems without rebuilding everything where practical.</p>
<h3>Stability, wiring and testability</h3><p>A suitable center of gravity improves handling. Wiring must survive impacts, vibration and mechanism travel. Test subsystems independently and isolate failures. A simple reliable action can beat a spectacular mechanism working six times out of ten.</p>
<h2>16. Common first-robot mistakes</h2>
<ul><li>Starting CAD before understanding the game.</li><li>Selecting visually impressive mechanisms without a task.</li><li>Leaving no service or wiring space.</li><li>Allowing neighboring mechanisms to collide.</li><li>High center of gravity, ignored tolerances and flexible parts.</li><li>Designing only for ideal conditions.</li><li>Poor battery/main-switch access.</li><li>Separate hardware and software projects without integration.</li><li>Testing whether it works once instead of repeatedly.</li></ul>
<h2>17. Hardware and software are one system</h2>
<p>Lift oscillation can involve gains, friction, flex, encoder mounting, battery, gearing or several together. Ask what is observed before assigning a department.</p>
<h2>Complete model</h2>
<ol><li>Driver or autonomous requests an action.</li><li>Software decides commands.</li><li>Control Hub interfaces with hardware.</li><li>Actuators create motion.</li><li>Sensors return feedback.</li><li>Robot interacts with field and game elements.</li><li>The 12 V supply sustains it.</li></ol>
<h2>Remember</h2><p>Robot architecture, wiring, serviceability, physical feedback and code form one electromechanical system. Hardware Configuration connects physical ports with names. Verify legality from design onward. Optimize for fast, repeatable, reliable game functions rather than complexity.</p>
<h2>Official resources</h2><ul><li><a href="https://ftc-docs.firstinspires.org/en/latest/control_hard_compon/index.html" target="_blank" rel="noopener noreferrer">FTC hardware component overview</a></li><li><a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/control_system_intro/The-FTC-Control-System.html" target="_blank" rel="noopener noreferrer">Control-system introduction</a></li><li><a href="https://ftc-docs.firstinspires.org/en/latest/robot_building/wiring_guide/wiring-guide.html" target="_blank" rel="noopener noreferrer">Robot wiring guide</a></li><li><a href="https://ftc-resources.firstinspires.org/ftc/game" target="_blank" rel="noopener noreferrer">Applicable construction rules</a></li></ul>
<p><strong>Next:</strong> FTC Control System explains how these components communicate.</p>
$english$),
 (999586, $english$
<h2>What is the FTC Control System?</h2>
<p>The control system combines devices and applications allowing drivers and code to control the robot. Robot Controller runs on the robot and interfaces with hardware. Driver Station selects, initializes, starts and stops programs and receives status. In the Control Hub/Driver Hub architecture described here, Control Hub runs RC and Driver Hub runs DS.</p>
<p>The command path is gamepad input, DS transport, RC program, hub hardware interface and physical motion.</p>
<h2>1. Robot Controller</h2>
<p>RC executes OpModes, communicates wirelessly with DS and interfaces with motors, servos, sensors and optional Expansion Hub. Control Hub is the bridge between team software and the physical robot.</p>
<h2>2. Control Hub</h2>
<p>REV Control Hub combines an Android computer with motor, servo, digital, analog, I²C, USB and compatible-module interfaces. Device types require appropriate ports; physical wiring and logical configuration must agree.</p>
<h2>3. Expansion Hub</h2>
<p>Expansion Hub adds compatible actuator and sensor ports when one Control Hub is insufficient. In the usual architecture it extends hardware rather than replacing the Control Hub computer. RC communicates through the interhub link; configuration describes devices on both modules.</p>
<h2>4. Driver Station</h2>
<p>DS shows connectivity and system information, selects and initializes OpModes, starts/stops execution, reads assigned gamepads, displays telemetry and provides configuration/diagnostic access. The source distinguishes officially supported Control Hub/Driver Hub equipment from any phone configuration whose applicable legality, testing and troubleshooting must be checked separately. Do not equate historical availability with current supported setup.</p>
<h2>5. Driver Hub</h2>
<p>Driver Hub is the operator Android device designed for DS, with USB-A gamepad ports rather than phone OTG adapters. It runs Driver Station, not the robot's TeamCode. Control Hub belongs on the robot; Driver Hub belongs with operators.</p>
<h2>6. Gamepads</h2>
<p>The source describes up to two wired gamepads, with applicable models and conditions defined by the season manual. gamepad1 and gamepad2 commonly divide driving and mechanism responsibilities. Verify DS assignment after reconnecting a controller; physical USB connection alone does not establish its slot.</p>
<h2>7. DS–RC communication</h2>
<p>Control Hub acts as a wireless access point. On boot it creates its network; DS connects, pairs with the intended RC, exchanges commands/status, delivers gamepad values to OpMode and receives telemetry. Lost communication removes operator control even when code and mechanics otherwise function.</p>
<h3>Control Hub versus older phone-based systems</h3>
<p>Control Hub uses an access-point architecture. FTC documentation describes Wi-Fi Direct for older phone RC configurations. The practical rookie distinction is that DS joins the network created by Control Hub.</p>
<h2>8. Pairing</h2>
<p>Pair with the intended Robot Controller, especially where several hubs or teams share a workshop. DS provides pairing-method and target selection; the standard hub setup selects Control Hub and the correct robot.</p>
<h2>9. Hardware Configuration</h2>
<p>Configuration gives hardware identity and logical names. A motor connected to port 0 can be named frontLeft; RC stores that mapping, and code requests <code>hardwareMap.get(DcMotor.class, "frontLeft")</code>. Understand the chain from physical component to port, configuration, name and code before memorizing syntax. Mismatched names can fail INIT.</p>
<h2>10. Configuration lives on RC</h2>
<p>RC must retain configuration because it controls hardware, although connected DS can edit it remotely. A scan can discover Control Hub and correctly connected Expansion Hub modules. Saved expectations differ from present detection.</p>
<h2>11. OpModes</h2>
<p>An OpMode is selectable FTC program code available on RC. DS receives its list; the driver selects, presses INIT, then START, and eventually STOP. Exact iterative/LinearOpMode semantics are covered in programming lessons. The key distinction is execution on RC, selection and lifecycle control from DS.</p>
<h2>12. AUTO and TELEOP</h2>
<p>AUTO executes programmed behavior without human robot-control input. TELEOP code reads gamepads and converts requests into commands. Match timing and period rules belong to the separate match lesson.</p>
<h2>13. Telemetry</h2>
<p>RC can return encoder positions, sensor states, targets, debug messages, subsystem status and autonomous progress over the wireless link to DS. This is a useful first diagnostic tool before advanced interfaces such as FTC Dashboard.</p>
<h2>14. Application versions</h2>
<p>RC and DS evolve with the SDK. The source cites FIRST's recommendation to match major and minor versions because some communication protocols are incompatible. Team code can remain unchanged while mismatched device versions cause failure. Test updates through reconnect, configuration and a complete robot trial; avoid major competition-morning changes without time and reason.</p>
<h2>15. Firmware and Android OS</h2>
<p>Control Hub OS, hub firmware, RC/SDK and DS are separate versioned components. Check official compatibility and relevant fixes, then retest after changes.</p>
<h2>16. Self Inspect</h2>
<p>Self Inspect provides a snapshot of device names, connection/Wi-Fi state, versions and settings. It supports diagnosis without replacing the applicable Competition Manual or inspection checklist.</p>
<h2>17. Operator console</h2>
<p>Driver Hub, gamepads and mounting form the operator console. Design for rigidity, transport, organization, strain relief, protected USB connectors and rapid placement, subject to season rules. A pulled USB cable can remove a controller at a critical moment.</p>
<h2>18. Follow one stick input</h2>
<ol><li>Gamepad measures position.</li><li>DS reads it.</li><li>Wireless transport reaches RC.</li><li>OpMode reads gamepad1/2.</li><li>Code calculates drivetrain commands.</li><li>Hub interfaces issue motor commands.</li><li>Motors move the robot.</li><li>Sensors return feedback.</li><li>Telemetry reports useful state to DS.</li></ol>
<h2>19. Troubleshoot by layers</h2>
<ol><li>Power: do RC and DS have supply?</li><li>Wireless: is DS on the intended robot network?</li><li>Pairing: is the intended RC selected?</li><li>Applications: are versions compatible?</li><li>Configuration: is the correct hardware profile active?</li><li>Hardware: are cables and ports correct?</li><li>OpMode: is it listed and does INIT succeed?</li><li>Gamepads: are they connected and assigned?</li><li>Code: investigate behavior using that evidence.</li></ol>
<p>Many apparent programming failures are supply, USB, configuration or connection issues. Avoid random code edits before identifying the affected layer.</p>
<h3>Isolate no-response without changing code</h3>
<p>DS connects to the correct Control Hub but Expansion Hub is absent from detection. DS connectivity has passed; separate module supply, interhub data and configuration.</p>
<ol><li>Record connected RC identity and active configuration: a saved profile expresses expected wiring.</li><li>Interpret the Expansion Hub indicator for its model/version. If power indication is absent, inspect supply before renaming devices.</li><li>If powered, compare present discovery with configuration and inspect RS-485 with robot power off. Absence justifies investigation of that branch without proving one specific cable or module fault.</li><li>If both modules are detected, trace actuator, hub, port, device type and hardwareMap name before rewriting behavior.</li></ol>
<p>During DS disconnection its display is not current evidence about RS-485. Use a contemporaneous local log or reconnect and repeat. A post-reconnect observation describes the later state.</p>
<p><strong>Practice.</strong> What additional observation distinguishes missing module power from a missing data link when both hide the module from discovery?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=control-hub-link-isolation">Try absent power and absent data</a> · <a href="https://ftcprogrammingatlas.com/node/999585">Trace physical robot paths</a> · <a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/expansion-hub-troubleshooting">REV Expansion Hub troubleshooting</a></p>
<h2>Workshop-to-driver handoff</h2>
<p>Create a startup sheet a newcomer can follow: active profile, RC/DS and code revisions, motor/encoder ports, physical signs and stopping conditions. For sensors include units, observed range and evidence of disconnection or stale data.</p>
<ol><li><strong>Power off:</strong> inspect battery/switch retention, routing, pinch points and moving parts. Prepare a supervised test area with accessible stopping.</li><li><strong>After boot:</strong> verify pairing, active profile and resting telemetry against known physical states such as released and pressed switch.</li><li><strong>First motion:</strong> test one subsystem at low command on suitable support; record request and physical result. Repeat after motor reversal, transmission or wiring changes.</li><li><strong>Handoff:</strong> driver demonstrates OpMode start/stop, recognizes errors and identifies the tested build. Retain the last passing configuration and code.</li></ol>
<p><strong>Exercise.</strong> Motor rotates but encoder stays constant. Draw power and encoder paths separately. In a suitable test state, check physical port, software name, connector and units; confirm low-speed shaft motion changes readings before controller calibration.</p>
<p><a href="https://ftc-docs.firstinspires.org/">FTC configuration and operation documentation</a> · <a href="https://ftc-resources.firstinspires.org/ftc/team">FIRST inspection and troubleshooting</a> · <a href="https://ftcprogrammingatlas.com/node/999585">Robot architecture</a></p>
<h2>20. Common mistakes</h2>
<ul><li>DS paired with another hub.</li><li>Incompatible RC/DS versions.</li><li>Wrong or inactive configuration.</li><li>Name mismatch or moved devices without profile updates.</li><li>Unassigned controllers and loose USB.</li><li>Incorrect Expansion Hub connections.</li><li>Updates without complete retesting.</li><li>Debugging code before checking supply and connectivity.</li></ul>
<h2>21. Final mental model</h2>
<p>Gamepads provide requests; DS/Driver Hub handles the operator interface and communication; wireless transports data; RC/Control Hub runs code; configuration identifies devices; Expansion Hub adds ports; actuators move; sensors report; telemetry returns information. Learn these responsibilities rather than memorizing menus.</p>
<h2>Remember</h2><p>Selection and execution happen on different sides of the link. Match physical ports to logical names, assign gamepads, maintain compatible versions and troubleshoot from power and connections through configuration and hardware into software.</p>
<h2>Official resources</h2><ul><li><a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/control_system_intro/The-FTC-Control-System.html" target="_blank" rel="noopener noreferrer">FTC control-system introduction</a></li><li><a href="https://ftc-docs.firstinspires.org/en/latest/control_hard_compon/ds_components/index.html" target="_blank" rel="noopener noreferrer">Driver Station overview</a></li><li><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/configuring/getting_started/getting-started.html" target="_blank" rel="noopener noreferrer">Hardware configuration</a></li><li><a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/wifi_technology/wifi-technology.html" target="_blank" rel="noopener noreferrer">Wi-Fi technology</a></li><li><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/self_inspect/new-self-inspect.html" target="_blank" rel="noopener noreferrer">Self Inspect</a></li></ul>
<p><strong>Next:</strong> how an FTC match uses the robot and control system.</p>
<h3>Programming department inventory</h3>
<p>Before an event, map equipment, configuration and code. Record each hub, motor, encoder, servo, sensor, gamepad and spare cable: model, configured name, port/location, owner and test status. Include repository, validated tag/commit, approved configuration export, calibration profile and restoration instructions. Mark faults as pending inspection or out of service with next action. Keep access and backups in team storage; the inventory contains references rather than passwords or tokens.</p>
<p>For leftFront record both motor and encoder ports, confirmed direction and tested build. Update inventory, configuration where needed and match checklist together after hardware changes. Have another teammate locate the last passing build solely from the inventory.</p>
<p><a href="https://ftcprogrammingatlas.com/downloads/competition/inventar-programare.csv">Download the programming inventory CSV template</a>.</p>
<p><a href="https://ftcprogrammingatlas.com/node/999513">Prepare and track the build in GitHub.</a></p>
$english$)

) as translated(id,content)
on conflict (project_id,entity_type,entity_id,field_name,language) do nothing;
with labels(kind,id,node_id,title,copy) as (values
 ('snippet',2273,999576,$english$HomingAxis: nonblocking logic and limits$english$,$english$Complete HomingAxis.java class. Horizontal-axis model with illustrative directions and limits.$english$),
 ('snippet',2274,999576,$english$AtlasHomingOpMode: sensor, motor and lifecycle$english$,$english$Complete @Disabled AtlasHomingOpMode.java. Requires HomingAxis.java and NeutralRearmGate.java in the same atlasdocs package; the latter comes from Gamepad. Hardware names axis and axisHome. Exclusively an example for a calibrated horizontal axis.$english$),
 ('snippet',2275,999577,$english$AtlasLifecycleOpMode: INIT, START, arming and finally$english$,$english$Complete @Disabled AtlasLifecycleOpMode.java. Requires NeutralRearmGate.java from Gamepad in the same atlasdocs package. Hardware name demoMotor; check the actuator name before enabling.$english$),
 ('snippet',2276,999577,$english$Cooperative interruption: Java fragment$english$,$english$Worker-method fragment requiring the article's context and imports. Intended for a void method; not a complete robot action.$english$),
 ('media',328,999576,$english$REV Touch Sensor: wiring and port pairs$english$,$english$REV Robotics wiring for REV-31-1425. On a connector labeled N/N+1, the sensor uses the second channel, N+1. Confirm configuration and pressed/released states before homing. Source: https://www.revrobotics.com/rev-31-1425/$english$),
 ('media',362,999585,$english$FTC robot system overview$english$,$english$Overview of FTC hubs, supply, motors, servos and sensors, showing how the robot's components connect.$english$),
 ('media',363,999585,$english$FTC motor example$english$,$english$Motor mounted in a test rig, illustrating the actuator, transmission and output shaft.$english$),
 ('media',364,999585,$english$FTC servo example$english$,$english$Basic servo-to-hub connection, showing the three-wire connector and servo ports for rookie recognition.$english$),
 ('media',365,999585,$english$REV Control Hub$english$,$english$The robot's main FTC controller runs Robot Controller and connects much of the hardware.$english$),
 ('media',366,999585,$english$REV Expansion Hub$english$,$english$An additional hub supplying more motor, servo and sensor ports.$english$),
 ('media',367,999585,$english$FTC robot battery$english$,$english$The robot's 12 V battery supplies hubs, motors, servos and much of the electrical system.$english$),
 ('media',368,999585,$english$Hardware configuration example$english$,$english$REV Color/Range sensor configuration connects a physical component, hub port and code-visible logical name.$english$)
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

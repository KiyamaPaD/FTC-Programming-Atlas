-- English localization for matches, events, BIOBUZZ, autonomous and control mathematics.
begin;
do $validate_sources$
begin
 if exists (
  select 1 from (values
   (999587, 'e4104fdda2901f7c5a2fb706c88b9fb2'),
   (999588, '77ee4077c3c4b58faa6ab22c2cf89089'),
   (999589, '36ba54b3859135d3ea73b5c0e4e24855'),
   (999591, 'e11e677db6ea9c496607860e892b0417'),
   (999592, 'b7ef493973f77826283df61d493b53aa')
  ) as expected(id,hash)
  left join public.atlas_nodes n on n.project_id='ftc-main' and n.id=expected.id
  where md5(n.content) is distinct from expected.hash
 ) then raise exception 'A Romanian source in the matches and mathematics cohort has changed';
 end if;
end
$validate_sources$;
insert into public.atlas_translations
 (project_id,entity_type,entity_id,field_name,language,value,content_format)
select 'ftc-main','node',translated.id,'content','en',translated.content,'html'
from (values
 (999587, $english$
<h2>What is an FTC match?</h2>
<p>A <strong>MATCH</strong> brings the robot, programming, drivers and team preparation together on the field. Two alliances compete: Red and Blue, normally two teams each, with up to four robots. You also play alongside a partner whose robot may be completely different. Alliance coordination can matter as much as your individual robot.</p>
<blockquote><p>A match starts in the queue, continues through field setup and ends after the result and any questions have been resolved.</p></blockquote>
<p><strong>Season reference:</strong> the BIOBUZZ examples below retain the lesson's TU12 reference. They explain that edition; check the manual and updates applicable to your event.</p>
<h2>See a game in motion first</h2>
<p>Watch the official Game Animation to connect the terminology to a real game. Use the Competition Manual to decide rules questions.</p>
<div data-atlas-embed="media" data-atlas-id="369"></div>
<h2>1. Alliances</h2>
<p>Before playing, agree on each starting position, AUTO route, priority elements and zones, possible intersections, who yields and the fallback if a robot cannot perform its normal routine. A short conversation in the queue can prevent a major conflict.</p>
<h2>2. DRIVE TEAM</h2>
<p>The BIOBUZZ reference defines a DRIVE TEAM of up to four people from the same team responsible for that match. The season manual defines roles and eligibility, including drivers/operators and the coach. Event rules determine access to competition areas. Membership of the team alone does not grant field access.</p>
<h2>3. Queue</h2>
<p>Arrive when called with the robot powered or prepared as instructed, battery checked, Driver Station ready, gamepads connected, required OpModes available, partner identified, AUTO discussed and game-specific setup prepared legally. Queue time is poor time for an SDK update, full rebuild or experimental repair. Bring a configuration you have already tested.</p>
<h2>4. Pre-MATCH setup</h2>
<p>Enter only when field personnel allow it. Place the robot in its legal Starting Configuration and starting location, position permitted elements, confirm the Driver Station–Robot Controller connection, select Autonomous, initialize when allowed and return to the designated area. Ask field personnel or a referee if you are unsure whether touching or changing something is permitted.</p>
<h2>5. Autonomous — AUTO</h2>
<p>In the referenced BIOBUZZ format, AUTO lasts <strong>30 seconds</strong> without driver control or input. The program performs movement, detection, collection, scoring and positioning. This is why localization, encoders, vision and control loops matter.</p>
<h3>Autonomous means more than driving forward</h3>
<p>A useful routine is repeatable, compatible with the partner, tolerant of small starting variations and legal under AUTO rules. BIOBUZZ includes restrictions on interference with the opposing alliance during AUTO. Physical reach does not establish permission.</p>
<h2>6. AUTO → TELEOP transition</h2>
<p>The BIOBUZZ example has an <strong>8-second transition</strong>. The manual permits specified Driver Station operations to stop or initialize OpModes while restricting robot movement. Even INIT code can cause a rules problem if it moves the robot during a period when movement is prohibited.</p>
<h2>7. TELEOP</h2>
<p>The referenced TELEOP lasts <strong>two minutes</strong>. The control chain is <strong>gamepad → Driver Station → Robot Controller → OpMode → motors/servos → robot</strong>. Performance depends on precise control, visibility, command ergonomics, helpful automation, mechanism reliability, avoiding penalties and coordination with the partner.</p>
<h2>8. Is there always an End Game?</h2>
<p>No. Many seasons have special objectives in the last seconds, commonly called End Game. Every season need not define a separate official period with that name. BIOBUZZ includes changes with 60 seconds remaining, while its match structure is AUTO, transition and TELEOP. Use the season's own terminology.</p>
<h2>9. FIELD and ARENA</h2>
<p>The FIELD is the physical playing surface and infrastructure. ARENA may describe the wider collection of game equipment. Depending on the season, expect walls, scoring structures, game elements, starting and loading areas, moving elements and visual markers/AprilTags. The official Field Walkthrough connects these definitions to their locations.</p>
<div data-atlas-embed="media" data-atlas-id="370"></div>
<h2>10. Scoring</h2>
<p>Scoring can include different AUTO/TELEOP values, bonuses, achievements, ownership, multipliers, simultaneous conditions and Ranking Points distinct from raw match points. Separate what earns points, what helps ranking, what produces penalties and when each achievement is evaluated.</p>
<h3>The signal, element criterion and evaluation can occur at different times</h3>
<p>For a paper replay of <strong>archived DECODE TU32</strong>, let 0 s be the end of AUTO. One element meets the CLASSIFIED or OVERFLOW scoring criterion at 4 s. All elements stop at 10 s. In the standard example, TELEOP starts at 8 s.</p>
<table><thead><tr><th>Observation</th><th>Time after AUTO</th><th>Interpretation in this example</th></tr></thead><tbody>
<tr><td>An element meets the criterion.</td><td>4 s</td><td>Under §10.5.A, its evaluation may assign the result to AUTO because the criterion was met before TELEOP.</td></tr>
<tr><td>TELEOP starts.</td><td>8 s</td><td>Under part B, AUTO PATTERN is evaluated now because the elements have not all come to rest.</td></tr>
<tr><td>All elements stop.</td><td>10 s</td><td>The standard AUTO PATTERN evaluation point has already passed.</td></tr>
</tbody></table>
<p>Log the command time, the time the element satisfies its criterion and the evaluation point separately. This example concerns DECODE evaluation criteria only; robot operation, penalties and the final score require their own rules.</p>
<p><strong>Exercise.</strong> If the element meets its criterion exactly when TELEOP starts, does it meet the requirement “before TELEOP”? What changes at FIRST Championship with the same observations?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=decode-scoring-checkpoints">Move the times in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999584">Follow the manual and Championship exception</a></p>
<h2>11. Live score and final score</h2>
<p>The live display can still change after referee evaluation, penalties, checks of settled scoring states and scorekeeper/Head Referee corrections. The official result is the one published after that process.</p>
<h2>12. Fouls and penalties</h2>
<p>The manual defines consequences including verbal warnings, MINOR FOUL, MAJOR FOUL, YELLOW CARD, RED CARD, DISABLEMENT and DISQUALIFICATION where applicable. Severity varies, and repeated or STRATEGIC actions can escalate. Drivers need to know when continuing an action creates a rules risk.</p>
<h2>13. Referees</h2>
<p>Referees observe the match and apply game rules; the Head Referee has additional interpretation and administration responsibilities. They monitor interactions, protected areas, possession/control, scoring, timing, DRIVE TEAM conduct and escalation simultaneously. Use the question procedure when you disagree with a decision.</p>
<h2>14. Asking a question after a match</h2>
<p>Use the authorized person, place and time limit defined by the manual. Stay calm, describe the concrete situation, identify the relevant rule and request clarification respectfully. Several members speaking over officials does not help.</p>
<h2>15. Stop means stop</h2>
<p>End movement as required by the season. The BIOBUZZ reference prohibits powered movement after TELEOP until the Head Referee or designee permits retrieval. Make the end of control clear, following the Driver Station procedure.</p>
<h2>16. After the match</h2>
<p>Wait for permission before entering, even after the timer reaches zero. Retrieve the robot, leave without obstructing reset, check it, record problems, review the official result when available and prepare for the next match.</p>
<h2>17. Preparation in the pit</h2>
<p>Check battery, critical fasteners, mechanisms and wiring. Power up early, confirm the required OpModes and selected AUTO, check gamepads and talk with the alliance partner. Avoid unnecessary untested changes. Much of match reliability is earned before reaching the field.</p>
<h2>18. Common rookie mistakes</h2>
<ul><li>Arriving late or skipping the alliance AUTO conversation.</li><li>Selecting the wrong OpMode, leaving a gamepad unassigned or using a depleted battery.</li><li>Missing protected-area rules or confusing the live score with the final result.</li><li>Continuing control after the end or entering before permission.</li><li>Arguing from memory without checking the rule.</li><li>Optimizing your own robot while ignoring your partner.</li></ul>
<h2>19. BIOBUZZ match structure example</h2>
<p>The referenced format is <strong>pre-MATCH setup → 30 s AUTO → 8 s transition → 2:00 TELEOP → post-MATCH reset</strong>. Robots collect POLLEN and NECTAR and interact with FLOWERS, HIVES and CELLS. These details belong to the season; alliance coordination, setup, scoring and post-match procedures remain useful concepts across seasons.</p>
<h2>Alliance coordination throughout the match</h2>
<p>Agree on starting positions, routes, resources and yielding before entering. Prepare a fallback for a partner unable to execute its normal program. For BIOBUZZ, discuss roles both early in TELEOP and in the final minute.</p>
<table><thead><tr><th>When</th><th>What to communicate</th><th>Example</th></tr></thead><tbody>
<tr><td>Queue</td><td>A plan that can be repeated in a few seconds.</td><td>“We start here and stay in this lane. If your route conflicts, we use the short version.”</td></tr>
<tr><td>During the match</td><td>Brief updates on robot state, space and next actions.</td><td>“Yielding the entrance” or “Switching to fallback.” Follow official field signals.</td></tr>
<tr><td>After the match</td><td>Facts, a hypothesis and a check.</td><td>“It stopped after the second cycle. We will check the log before changing configuration. Keep the short route for the next match.”</td></tr>
</tbody></table>
<p>For a referee question, prepare the match number, phase, observation and rule for the authorized representative. Request clarification of the criterion and remain respectful even if the decision stands. Report safety issues to field personnel immediately.</p>
<p><strong>Scouting exercise.</strong> Observe three public matches. Record starting position, successful actions out of attempts, cycle time and one alliance adaptation. Compare like criteria while retaining context. Three observations support a strategy hypothesis with visible uncertainty.</p>
<p><a href="https://ftc-events.firstinspires.org/">FTC Events · schedules and scores</a> · <a href="https://ftcprogrammingatlas.com/node/999589">Atlas · BIOBUZZ rules and phases</a></p>
<h2>20. Final mental model</h2>
<ol><li>Pit readiness: check the robot.</li><li>Queue: arrive and coordinate.</li><li>Field setup: place and connect correctly.</li><li>AUTO: run without driver input.</li><li>Transition: switch under the applicable rules.</li><li>TELEOP: drivers control the robot.</li><li>Final timing: apply season-specific conditions.</li><li>Stop: end movement as required.</li><li>Scoring: officials finalize the result.</li><li>Recovery and reset: retrieve the robot when permitted.</li></ol>
<h2>Remember</h2>
<p>A standard match has two alliances of two teams. The BIOBUZZ example has 30 s AUTO, an 8 s transition and 2 min TELEOP. AUTO has no driver input; TELEOP uses the DS–RC control chain. An official End Game is not universal. Penalties and post-match evaluation can change the result. Follow referee procedures and retrieval permission. Pit preparation and partner communication are part of performance.</p>
<h2>Official resources</h2>
<ul><li><a href="https://www.firstinspires.org/programs/ftc/game-and-season">FIRST — FTC Game &amp; Season</a></li><li><a href="https://ftc-resources.firstinspires.org/ftc/game">Competition Manual and Team Updates</a></li><li><a href="https://www.youtube.com/watch?v=sUH3z5a5S9I">BIOBUZZ Official Game Animation</a></li><li><a href="https://www.youtube.com/watch?v=47X9sYnPijw">BIOBUZZ Official Field Walkthrough</a></li></ul>
<p><strong>Next:</strong> Events &amp; competitions: pits, inspection, judging, qualifications, rankings, playoffs, awards and advancement.</p>
<h3>Selecting drivers, coach and human player</h3>
<p>Use the season's roles and eligibility. BIOBUZZ TU12 lists one drive coach and a shared total of up to three students in driver and human-player roles. Check match-specific area rules. The following are team organization suggestions.</p>
<table><thead><tr><th>Role</th><th>Starting point</th><th>How to assess fit</th></tr></thead><tbody>
<tr><td>Two drivers</td><td>Try one assembly student and one programmer; one drives, the other operates mechanisms. Assign by the pair's abilities.</td><td>Record both assignments, communication and responses to jams. Document the gamepad mapping.</td></tr>
<tr><td>One driver</td><td>Start with a student who knows the competition robot and practices regularly. Select using repeated results.</td><td>Test simultaneous driving and mechanism use, precision and recovery, including the final seconds.</td></tr>
<tr><td>Drive coach</td><td>Choose someone who knows the manual and strategy and gives short, calm instructions.</td><td>Practice time calls, priorities, field position and rules/penalty scenarios.</td></tr>
<tr><td>Human player</td><td>Look for speed, dexterity and precision within the permitted zone and sequence.</td><td>Count correct feeds, mistakes and elapsed time over a repeatable series. Test driver coordination and stopping at the signal.</td></tr>
</tbody></table>
<h3>Equal trials on a practice obstacle course</h3>
<ol><li>Build a slalom with soft markers, a strafe lane, a marked stopping zone and a complete pickup–delivery cycle. Keep people clear and use obstacles only in practice.</li><li>Set scoring in advance: for example, 5 points per full cycle, 3 for stopping in the zone and −2 for touching a marker. Use time as a tiebreaker. Give everyone equal familiarization.</li><li>Run three scored trials each, with the same robot configuration, gamepad and comparable battery conditions. Alternate candidate order. For pairs, swap roles and measure pair performance.</li><li>In the last trial introduce one controlled incident, such as a missed pickup. Record correct stopping or redirection, recovery time, points, contacts and communication errors.</li><li>Select primary drivers and a reserve from repeated results, consistency and communication. Repeat when a new mechanism changes important commands. Run a full match simulation with coach and human player before competition.</li></ol>
<p><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · season manual and DRIVE TEAM roles</a></p>
$english$),
 (999588, $english$
<h2>What is an FTC event?</h2>
<p>An event brings together the robot, programming, drivers, documentation, judging, collaboration and working under pressure. Matches, repairs, pit interviews, inspection, schedule changes and queue calls can happen simultaneously. Behind that activity is a recognizable structure: check-in/load-in, pit setup, inspection, judging, practice where offered, qualifications, rankings, Alliance Selection, playoffs, awards and advancement where available. Event type and region determine which parts apply.</p>
<p>The image shows match play at an FTC event.</p>
<div data-atlas-embed="media" data-atlas-id="371"></div>
<p><strong>Reference scope:</strong> season-specific examples retain the source lesson's BIOBUZZ/TU12 context. DECODE calculations are explicitly archived examples. Confirm the rules, local procedures and schedule applicable to your event.</p>
<h2>1. FTC Romania — the competition pathway</h2>
<p><strong>Asociația Nație Prin Educație (NPE)</strong> coordinates FTC in Romania. It introduced the program locally in 2016 and manages local event arrangements and the competition relationship with teams. A venue, FTC field and several teams alone do not establish an official event: official status comes through NPE/FIRST approval and integration.</p>
<h3>The broad route</h3>
<ol><li>Scrimmages and preparation events.</li><li>Meets.</li><li>Regional stages / League Tournaments.</li><li>Romania Championship.</li><li>FIRST Championship and/or Premier Events, depending on season allocations.</li></ol>
<p>Structure, event counts and advancement places can change each season. Earlier seasons had roughly four large regional areas. As the program grew, regional events became more distributed. As a historical example, NPE planned 7–8 regional stages of about 30 teams in 2025–2026; the final calendar had seven. This is context rather than a permanent quota.</p>
<h3>Unofficial meet or scrimmage</h3>
<p>Use a preparation event to test on a field, train drivers, learn queueing and match procedures, try scoring and collaborate. Its results do not automatically count towards official rankings or advancement.</p>
<h3>Official meet</h3>
<p>An official meet operates under NPE/FIRST requirements such as approval, inspection, official scoring infrastructure and trained referees. In league structures its results may contribute to later positioning; check the season's calculation.</p>
<h3>Volunteering at meets</h3>
<p>Teams, mentors, alumni and other volunteers can support inspection, refereeing, scorekeeping, queueing, field reset, announcing and operational roles. Key positions require appropriate training, certification and sometimes age or experience qualifications, especially Head Referee. Community organization still requires professional treatment of official roles.</p>
<h3>Is there judging at meets?</h3>
<p>In the Romanian structure described here, meets primarily provide matches, inspection and event experience. The full structured judging and judged awards normally belong to regional and national events. Informal feedback from experienced judges or alumni does not itself constitute official judging.</p>
<h3>Regional stage</h3>
<p>Expect allocated regional teams, inspection, interviews, qualifications, rankings, Alliance Selection, playoffs, judged awards and a limited number of places at the national championship. Prepare early enough to explain your work naturally and answer follow-up questions.</p>
<h3>National championship and beyond</h3>
<p>Teams qualifying from earlier stages meet stronger opposition and greater logistical pressure. The national event may use divisions and procedures or awards that differ from regional stages. International opportunities include FIRST Championship and Premier Events, including European events when available. “European or World Championship” is not a guaranteed pair of fixed routes: allocations and criteria are published season by season. Larger events demand stronger driving, scouting, documentation and logistics as well as a capable robot.</p>
<h2>1B. General FTC event types</h2>
<ul><li><strong>Scrimmage / Practice Event:</strong> testing, driving, reliability, queue and pit practice; do not assume advancement status.</li><li><strong>League Meet:</strong> primarily qualification match play. The Tournament Guide describes meets without the full judging, Alliance Selection, playoffs and awards ceremony of a League Tournament.</li><li><strong>Qualifier / League Tournament:</strong> inspection, judging, qualifications, rankings, Alliance Selection, playoffs and awards, with advancement where specified.</li><li><strong>Regional Championship:</strong> qualified teams and a familiar structure at a more competitive level.</li><li><strong>Premier Events / FIRST Championship:</strong> additional event-specific formats; FIRST Championship has divisions and a dedicated manual section.</li></ul>
<p>Check regional official information and FTC Events for event type and advancement.</p>
<h2>Plan a first Romanian event from confirmation to review</h2>
<p>Start from the local calendar and your team's confirmation. Record local and FIRST event types, check-in time and place, documents, portfolio submission where applicable and advancement conditions. Ask the organizer if the event name leaves its type ambiguous. The DECODE calculations below remain archival.</p>
<table><thead><tr><th>When</th><th>Owner</th><th>Evidence of completion</th></tr></thead><tbody>
<tr><td>After confirmation</td><td>Mentor and logistics lead</td><td>Shared schedule, equipment list, documents and transport. Keep personal contacts and forms in restricted access.</td></tr>
<tr><td>One week before</td><td>Mechanical, control and driving students</td><td>Mock inspection against the official checklist; practice match with queue, start, stop, reset and battery change.</td></tr>
<tr><td>One day before</td><td>Pit and judging leads</td><td>Box inventories, robot in the checked configuration, tested code revision and compliant portfolio.</td></tr>
<tr><td>Event day</td><td>Schedule coordinator and backup</td><td>Visible inspection, judging, queue and break plan, updated when the organizer announces changes.</td></tr>
<tr><td>Afterwards</td><td>The team</td><td>Three evidence-based observations, one priority problem, a named test owner and a deadline.</td></tr>
</tbody></table>
<p><strong>Portfolio and continuity.</strong> For major decisions retain the problem, two plausible options, criteria, data and student contributions. For example, compare two mechanism configurations over 20 attempts each under the same load and explain the choice. Select evidence relevant to a judge's question. Finish the season by handing over inventories, file access, partner lists and unresolved problems to the next generation.</p>
<p><a href="https://www.natie.ro/events/">Nație · local calendar</a> · <a href="https://ftc-events.firstinspires.org/">FTC Events · official results</a> · <a href="https://ftcprogrammingatlas.com/node/999584">Atlas · eligibility, judging and advancement references</a></p>
<h2>2. Before the event</h2>
<p>During the preceding 1–3 days, check the manual and Team Updates, event schedule, address, check-in, interview slot, inspection requirements, portfolio instructions, batteries, DS/Control Hub/gamepads, spare parts/tools, roster, administration and transport. Inspection or judging can precede a general check-in deadline, so read the actual schedule.</p>
<p>Keep late changes controlled. Repair what is necessary, but an untested improvement can be less useful than a slightly simpler robot whose behavior you know.</p>
<h2>3. Load-in and check-in</h2>
<ol><li>Find team check-in and confirm your pit assignment.</li><li>Move equipment without obstructing access and set up the pit.</li><li>Review the day's schedule immediately.</li><li>Locate inspection, judging, practice and competition fields.</li><li>Power up early enough to diagnose unexpected problems.</li></ol>
<p>Use safe, professional load-in procedures and help other teams when possible.</p>
<h2>4. The pit</h2>
<p>The pit is your repair, charging, collaboration, follow-up interview and preparation base. Make it safe, organized, usable under pressure and identifiable by team number.</p>
<p>In the referenced BIOBUZZ Event Rules, use only permitted hours and your allocated space, keep aisles/exits clear, and follow restrictions on tools, aerosols and hazardous activities; brazing and welding are prohibited. The event director can impose venue-specific restrictions.</p>
<h3>Wireless matters</h3>
<p>Follow event restrictions on team-created 2.4/5 GHz networks, hotspots, access points, Bluetooth devices and interference. Do not connect to FIRST or another team's network without authorization. Phones, wireless cameras, smart TVs and R/C devices can create issues. Wireless is part of the competition's control infrastructure.</p>
<h2>5. Robot Inspection</h2>
<p>Pass inspection before qualification or playoff matches. Present the robot, every configuration/component to be used, Operator Console and control system. Inspection checks baseline safety and competition requirements; inspectors help identify what needs correcting.</p>
<p>At least one student must attend under the referenced requirements. Bring students able to explain mechanics, electronics, control, Starting Configuration and mechanism activation. Perform self-inspection beforehand. Driver Station Self Inspect is an aid alongside the official checklist and manual.</p>
<h3>Re-inspection</h3>
<p>Some changes during an event require re-inspection before further qualifications/playoffs. Ask an inspector before the next match if a significant change leaves you unsure.</p>
<h2>6. Judging</h2>
<p>Judging evaluates criteria distinct from match results. Ranking first does not automatically earn a judged award, and field problems do not by themselves determine every award's eligibility. The referenced process requires an Initial Interview for Team Judged Awards and a portfolio for specified awards. It may include portfolio review, pit follow-ups, deliberations and award selection.</p>
<h3>Evidence and student understanding</h3>
<p>Judges use permitted event evidence and published criteria. Reputation from earlier years, social-media impressions, tournament ranking, match penalties or other impermissible outside information should not replace that process.</p>
<p>Students should explain what they built, why they selected a solution, what failed, what they changed, what they learned and their actual contributions. Preparation helps, while real understanding supports unexpected follow-ups.</p>
<h3>Regional and national interviews</h3>
<p>Practice early. Nervousness, a short hesitation or searching for words is different from lacking knowledge. Give sincere, relevant, clear answers grounded in student work.</p>
<p>Judges can return to the pit to clarify an answer, review a portfolio section, inspect the robot, speak with different students or explore award criteria. Leave capable representatives who know where colleagues are. Some Romanian events identify judges with yellow shirts; apparel varies, so do not treat color as a universal rule. Maintain authentic professionalism throughout the day. A dedicated judging lesson can develop interview flow, difficult questions and award preparation further.</p>
<h2>7. Practice field</h2>
<p>Use limited practice time to resolve a specific issue: surface-dependent behavior, alignment, driver feel, starting pose, real game elements or problems difficult to reproduce in the pit. A full 30-second AUTO is unnecessary when the immediate issue is a claw servo. Share the field and respect time limits.</p>
<h3>Know correct field setup</h3>
<p>A reversed or displaced element, wrong distance or different setup can affect autonomous routes, vision, AprilTag alignment, element contact, scoring and driving, including differences between practice and competition fields. Know the Field Setup Guide. Compare suspected problems with official documentation and report them to Field Staff, FTA or Head Referee as appropriate. Request a check calmly; do not enter or alter the field yourself.</p>
<h2>8. Qualification matches</h2>
<p>Qualifications determine ranking under the season rules. Partners and opponents change according to the schedule. Be ready to cooperate with a strong robot, a rookie, an incompatible strategy, a recently repaired partner or a partner unable to play. The referenced BIOBUZZ qualification results also contribute to Advancement Points.</p>
<h2>9. Rankings</h2>
<p>Ranking is not simply total match points. Check Ranking Point definitions, ordering, tiebreakers and any inclusion of League Meet results. Use the applicable season's Tournament section.</p>
<h2>10. Alliance Selection</h2>
<p>Playoff alliances form after qualifications. Scouting considers reliability, AUTO compatibility, positioning, consistent cycles, complementary capabilities and communication across the day.</p>
<p>The referenced BIOBUZZ rule requires each team to send <strong>one or two student representatives</strong>; absence makes the team ineligible for playoffs. Check the schedule before leaving after the last qualification match.</p>
<h2>11. Playoffs</h2>
<p>The referenced format uses a double-elimination bracket. Stable alliances can coordinate more deeply, while failures and repair time become costly. Prioritize battery management and quick, verified repairs. Alliance count and exact bracket structure depend on the event.</p>
<h2>12. Awards</h2>
<p>The source season lists Inspire, Think, Connect, Reach, Sustain, Design, Innovate, Control and Judges' Choice among Team Judged Awards. Availability and places vary with event size and rules. Tournament Alliance Awards recognize winning/finalist alliances separately. Individual recognitions include FIRST Leadership Award and other officially defined event awards. Understand each award's own criteria.</p>
<h2>13. Advancement</h2>
<p>Advancement means qualifying for the next competition level. The referenced BIOBUZZ system combines Team Judged Awards, Playoff Advancement, Alliance Selection results and Qualification Phase Performance. Section 4 defines sorting and tiebreakers. Allocation varies by event and region; consult the Program Delivery Partner and FTC Events. A match win or award alone does not establish who advances.</p>
<h3>From ranking and awards to a slot</h3>
<p>This fictional example follows archived <strong>DECODE 2025–2026 TU32 §4.1</strong>. Qualification points are already calculated from positions; the Alliance Selection contribution is counted once per team.</p>
<table><thead><tr><th>Team</th><th>Qualifications</th><th>Selection</th><th>Playoff</th><th>Judged award</th><th>Total</th></tr></thead><tbody>
<tr><td>A</td><td>16</td><td>20</td><td>10</td><td>6</td><td>52</td></tr>
<tr><td>B</td><td>14</td><td>18</td><td>20</td><td>0</td><td>52</td></tr>
<tr><td>C</td><td>15</td><td>19</td><td>40</td><td>0</td><td>74</td></tr>
</tbody></table>
<p>Sort by total: C leads with 74. A and B have 52; the first tiebreaker in table 4-2 places A ahead because of its 6 award points. With one slot and C eligible, C advances. If C already advanced, A receives it. With two slots and C eligible, C and A each receive one.</p>
<p>At a real event check official allocation, eligibility and published results. If the first tiebreaker does not resolve a tie, apply the rest of the relevant table. This simulator uses three relevant teams and combinations resolved by the first tiebreaker.</p>
<p><strong>Exercise.</strong> Set A's award contribution to 0, retain one slot and mark C already qualified. Who advances and by how many points?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ftc-advancement-slots">Change awards, slots and C's status</a> · <a href="https://ftcprogrammingatlas.com/node/999030">Review the three kinds of results</a> · <a href="https://ftc-resources.firstinspires.org/ftc/archive/2026/game/cm-html/DECODE_Competition_Manual_TU32.htm">FIRST · DECODE TU32 tables 4-1 and 4-2</a></p>
<h2>14. FTC Events</h2>
<p>FTC Events provides official event information and results: team lists, schedules, qualification results, rankings, brackets, awards, advancement and event history where available. Prefer the official entry to forwarded screenshots.</p>
<h2>15. Volunteers</h2>
<p>Roles include Event Director, FTA, Head Referee/referees, Lead Robot Inspector/inspectors, Judge Advisor/judges, scorekeeper, Field Supervisor/reset, queuers, Pit Admin, emcee/game announcer and Volunteer Coordinator. Each has a different responsibility. Direct technical, inspection, judging and game-rule questions to the appropriate role.</p>
<h2>16. A departmental pre-match checklist</h2>
<p>Keep it short, repeatable and owned by named people.</p>
<h3>Programming</h3>
<ul><li>DS connected to the correct robot; Control/Expansion Hubs online.</li><li>Correct hardware configuration, starting-position AUTO and available TeleOp.</li><li>Correct gamepad1/gamepad2 assignments.</li><li>Critical mechanisms checked and telemetry free of obvious errors.</li><li>Known tested build installed; AUTO discussed with partner.</li></ul>
<h3>Assembly / mechanical</h3>
<ul><li>Critical fasteners checked; wheels and mechanisms move freely.</li><li>No cracked or bent parts; intake, lift, arm and outtake function.</li><li>Game-specific attachments fitted and legal Starting Configuration.</li><li>No dangerous hanging parts; critical spares accessible.</li></ul>
<h3>Electronics where separate</h3>
<ul><li>Battery checked/charged and main power connectors secure.</li><li>Stable hub power; USB, sensor and encoder plugs seated.</li><li>Cables clear of wheels, chains, belts and slides, with no strained connectors.</li><li>Driver Hub and gamepad cables secure.</li></ul>
<p>Assign an owner: assuming “someone checked the battery” leaves room for nobody to check it. Turn recurring tasks into an actual checklist.</p>
<h2>16B. Practical habits that preserve an event</h2>
<ul><li>Display the schedule and designate someone to monitor timing.</li><li>Keep an owner aware of robot location, battery, repairs, queue readiness and unresolved problems.</li><li>Talk with neighboring teams and help with parts or knowledge when feasible.</li><li>Avoid unnecessary SDK, firmware or OS changes at competition. Leave time for full regression testing when an update is required.</li><li>Use the proper decision-question procedure: calm description, rule number and clear question.</li><li>Share practice-field time and keep tools/batteries out of aisles.</li></ul>
<h2>17. Field notes and unwritten habits</h2>
<p>Leave someone capable of representing the team in the pit for follow-ups. Professional conduct continues outside formal interviews. Know field geometry and report suspected setup problems. After a match, immediately record match number, battery, approximate time, subsystem, observation and preceding changes.</p>
<p>Change one diagnostic variable at a time: changing cable, PID, motor and branch together hides what fixed the fault. Label and track batteries; poor power can resemble software bugs, hub resets or weak mechanisms. Treat volunteers professionally regardless of shirt color.</p>
<p>Team reliability includes timely queueing, correct battery, complete repairs, AUTO selection, gamepad assignment and an organized pit. A strong robot plus a repeatable team process produces more repeatable performance.</p>
<p>Arrive early, speak with partners, retain facts before forgetting them, keep interview representatives available, make spares easy to find and attend Alliance Selection even if you do not expect to be picked. These field notes can grow with documented experience.</p>
<h2>18. Event-morning checklist</h2>
<p>Robot; Driver Hub/DS; gamepads; charged robot batteries and charger; spare cables and USB adapters; tools and spare hardware; physical portfolio if required; team schedule; inspection checklist; offline manual; water/personal supplies; and a clear assignment for judging, inspection and queue.</p>
<h2>19. Final mental model</h2>
<ol><li>Arrive: check-in and pit.</li><li>Become eligible: inspection and administration.</li><li>Present student work: judging.</li><li>Compete: qualifications.</li><li>Adapt: repairs, scouting and partner communication.</li><li>Form playoff alliances.</li><li>Compete in playoffs.</li><li>Awards.</li><li>Advance when results and allocation permit.</li><li>Learn: document changes for the next event.</li></ol>
<h2>Remember</h2>
<p>Event formats vary. Inspection, interviews and match performance have distinct roles. Follow pit and wireless rules. Use the current ranking and advancement procedures and official results. Organization, timing and reliability are competition skills alongside programming and mechanics.</p>
<h2>Official resources</h2>
<ul><li><a href="https://natieprineducatie.ro/">Nație Prin Educație</a> · FTC Romania.</li><li><a href="https://natieprineducatie.ro/meets/">FTC Romania — Meets</a></li><li><a href="https://natieprineducatie.ro/events/">FTC Romania — Events</a></li><li><a href="https://ftc-resources.firstinspires.org/ftc/event">FTC Event Resources</a> · Tournament Guide, Judging Process Guide, FTC Live, Event Portal, inspection resources and templates.</li><li><a href="https://ftc-events.firstinspires.org/">FTC Events</a> · schedules, teams, rankings, results, awards and advancement.</li><li><a href="https://ftc-resources.firstinspires.org/ftc/game">Competition Manual</a> · inspection, advancement, event rules, awards and tournament procedures.</li><li><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/self_inspect/new-self-inspect.html">FTC Docs — Self Inspect</a></li><li><a href="https://ftc-docs.firstinspires.org/en/latest/faq/faqs.html">FTC Docs — Team FAQs</a></li></ul>
<p><strong>Next:</strong> FIRST → manual → robot → control system → match → event leads to the season-specific BIOBUZZ lesson.</p>
<h3>FTC pre-match checklist</h3>
<p>Mechanical and programming checks can run in parallel in the pit. Use the same tested physical configuration; tick a box only after confirmation and repeat affected checks after an intervention.</p>
<h3>Assembly and pit</h3>
<h4>Battery and power</h4>
<ul><li>☐ Measure the battery. Replace it if it fails the team's threshold, is damaged, overheated or has a loose connector.</li><li>☐ Confirm the approved battery's specified fuse is present, intact, correctly rated and accessible for inspection. Check a firm connection through the working, accessible main switch.</li><li>☐ Check battery retention in every direction and prepare a charged, sound spare.</li></ul>
<h4>Structure and mechanisms</h4>
<ul><li>☐ Check wheel/hub fasteners, battery mounts and impact-loaded mechanisms. Follow the team's procedure for unpowered wheel and mechanism checks.</li><li>☐ Inspect belts, chains, slides and stops. Verify the applicable size envelope in the correct Starting Configuration.</li><li>☐ Check edges, loose parts, cable-tie ends and anything that might contact the field or another mechanism.</li></ul>
<h4>Cables and hubs</h4>
<ul><li>☐ Check hub mounting, fully seated plugs, encoders and service loops across the allowed travel.</li><li>☐ Keep cables clear of wheels, belts, chains and pinch points. If using an approved grounding strap, check installation against the season manual.</li></ul>
<h3>Programming and pre-match</h3>
<h4>Software and configuration</h4>
<ul><li>☐ Confirm tested revision, active configuration and hardware names matching code. Review telemetry errors.</li><li>☐ Prepare the starting pose, correct alliance/side AUTO and the intended TeleOp.</li><li>☐ Check INIT and mechanism starting state in an authorized area. After Emergency Stop or Restart Robot, investigate the cause and reconfirm connection, configuration, telemetry and safe INIT state.</li></ul>
<h4>Sensors and localization</h4>
<ul><li>☐ Verify valid sensor state, pose/orientation, correct direction during a permitted test motion and fresh camera/localization data.</li><li>☐ Present a test object and confirm color or state in telemetry. Check the illumination LED only when the chosen mode uses it.</li></ul>
<h4>Driver Station and gamepads</h4>
<ul><li>☐ Approved DS/Driver Hub connected to the correct robot; gamepads recognized and correctly assigned.</li><li>☐ Test a brief command and stop in an authorized area. Check rumble if used. Drivers confirm Autonomous → TeleOp order.</li></ul>
<p><a href="https://ftc-resources.firstinspires.org/ftc/team">FIRST · official inspection checklist</a> · <a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · season manual</a> · <a href="https://ftcprogrammingatlas.com/downloads/competition/ftc-pre-match-checklists.html">Printable competition checklist</a></p>
<h3>Selection and training before competition</h3><p><a href="https://ftcprogrammingatlas.com/node/999587">Selection trials for drivers, coach and human player</a></p><p><a href="https://ftcprogrammingatlas.com/node/999030">Working sources and departmental inventories</a></p>
$english$),
 (999589, $english$
<h2>BIOBUZZ — the 2026–2027 FTC game</h2>
<p><strong>BIOBUZZ™ presented by RTX</strong> is the game described in this lesson for the 2026–2027 FIRST CANOPY season. Its central loop is <strong>collect → launch into the HIVE → produce TIPS → unlock NECTAR → control FLOWERS → park</strong>.</p>
<p>The HIVE changes state, NECTAR is limited and color-specific, FLOWER ownership can change, and the final 60 seconds change the available actions. Build a mental model of these relationships, then use the manual to resolve the actual rules.</p>
<blockquote><p><strong>This lesson's reference is BIOBUZZ Competition Manual TU12, published December 3, 2026.</strong> The season register below retains its December 5, 2026 snapshot. Check the edition and updates applicable to your event. Under the referenced §1.7.3, a Team Update published after an event's drivers' meeting does not apply to that event.</p></blockquote>
<h2>First: see the game in motion</h2>
<p>The official animation connects terminology to field locations. Use it for an overview; use the manual for rules decisions.</p>
<div data-atlas-embed="media" data-atlas-id="372"></div>
<h2>1. The central idea</h2>
<p>Red and Blue alliances normally contain two teams each. Robots manipulate <strong>POLLEN</strong>, smaller yellow balls available to both alliances, and <strong>NECTAR</strong>, larger red or blue balls belonging to the matching alliance.</p>
<ul><li><strong>HIVE:</strong> launch elements into its upward-facing CELL to produce a TIP.</li><li><strong>FLOWERS:</strong> place POLLEN and, in the final part of the match, NECTAR for bonuses and ownership.</li><li><strong>GARDEN / ROBOT achievements:</strong> GARDEN elements, LEAVE and PARK.</li></ul>
<p>These objectives interact: HIVE TIPS unlock NECTAR, which becomes important for FLOWERS.</p>
<h2>2. The field map</h2>
<p>The FTC field is approximately <strong>12 ft × 12 ft</strong>, or 3.66 m × 3.66 m. Identify the central HIVE Structure, red and blue HIVES with two CELLS each, four perimeter FLOWERS, color-specific GARDENS, LOADING ZONES for legal NECTAR introduction and PARK, and the DRIVE TEAM ALLIANCE AREAS.</p>
<p>Locate these features before designing paths or mechanisms. The official Field Walkthrough helps connect the map to the physical game.</p>
<div data-atlas-embed="media" data-atlas-id="373"></div>
<h2>3. HIVE — a driver of the game</h2>
<p>Each alliance's HIVE is bistable: one CELL faces up and the other down. Sufficient legally introduced weight in the upward CELL tips it into the other stable state. Under §10.5.1, a TIP counts after the stable-state transition and contact of the damper in the new position with the frame.</p>
<p>In the TU12 reference, a TIP earns <strong>20 MATCH points</strong>, contributes to POLLINATOR achievements and permits introduction of one additional alliance NECTAR before the final 60 seconds. HIVE scoring therefore also releases another strategic resource.</p>
<h2>4. POLLEN and NECTAR</h2>
<h3>POLLEN</h3>
<p>The referenced setup has <strong>40 yellow POLLEN</strong>, shared between FLOWERS, GARDENS and robots. Each present robot must start in contact with exactly its four allocated POLLEN. They may be in/on the robot or on tiles touching it, entirely on its alliance side. See §10.3.1 and G304.G.</p>
<h3>NECTAR</h3>
<p>The standard setup has <strong>8 red and 8 blue NECTAR</strong>. Some begin in the HIVE CELLS; five per alliance begin in its ALLIANCE AREA and must be introduced legally. Their color, control and timing rules make them a separate resource.</p>
<h2>5. Introducing NECTAR onto the field</h2>
<p>Initially the five reserves cannot all be introduced at once. Each alliance HIVE TIP permits one NECTAR introduction. At <strong>60 seconds or less remaining</strong>, all remaining reserves may be introduced.</p>
<p>A DRIVE TEAM member of the relevant alliance introduces it through the LOADING ZONE. It must contact the TILE in that zone before a robot or another field element. The loop is TIP → unlock NECTAR → introduce legally → use it → repeat.</p>
<h2>6. FLOWERS and ownership</h2>
<p>There are four FLOWERS. The intended interaction is insertion of POLLEN/NECTAR through the top and removal of <strong>only POLLEN</strong> through the lower opening. NECTAR cannot be removed through the bottom.</p>
<p>An element scores when at least partly in the manual/CAD-defined scoring volume. The lowest relevant NECTAR can determine the <strong>5-point Bottom NECTAR Bonus</strong>. The highest scoring colored NECTAR determines the <strong>FLOWER Owner</strong>.</p>
<p>The owning alliance receives points for all legally scoring POLLEN and NECTAR in that FLOWER, regardless of who originally placed them. Ownership makes the entire stack a contested objective.</p>
<h2>7. The 60-second threshold</h2>
<p>NECTAR may not enter a FLOWER scoring volume before the final <strong>60 seconds</strong>.</p>
<ul><li><strong>More than 60 s remaining:</strong> build HIVE/GARDEN scoring, collect, unlock resources and position.</li><li><strong>60 s or less:</strong> use NECTAR placement and ownership, and introduce remaining reserves.</li></ul>
<p>Use the official main field timer as the threshold reference. A software reminder helps preparation but does not replace that signal.</p>
<h2>8. GARDEN — a simpler fallback</h2>
<p>A POLLEN or NECTAR at least partly in a GARDEN can earn <strong>1 point</strong> for that GARDEN's alliance. The GARDEN is not a protected zone; opponents may interact with elements under the game rules. This offers a simpler scoring path for robots still developing HIVE or FLOWER capabilities.</p>
<h2>9. LEAVE and PARK</h2>
<ul><li><strong>LEAVE:</strong> in AUTO, cease contact with the perimeter wall: 3 points.</li><li><strong>AUTO PARK:</strong> PARK in the LOADING ZONE at AUTO evaluation: 5 points.</li><li><strong>TELEOP PARK:</strong> PARK at the end of the match: 5 points.</li></ul>
<p>These also contribute to SWARM RP.</p>
<h2>10. Scoring reference</h2>
<ul><li>LEAVE: 3 points.</li><li>AUTO PARK: 5 points.</li><li>TELEOP PARK: 5 points.</li><li>HIVE TIP: 20 points.</li><li>POLLEN/NECTAR remaining in a CELL at final evaluation: 2 points per element.</li><li>Bottom NECTAR Bonus: 5 points.</li><li>Element in an owned FLOWER: 2 points per element.</li><li>Element in a GARDEN: 1 point per element.</li></ul>
<p>Notice the scale: a TIP is valuable; ownership can transfer a whole stack's value; GARDEN scores less per element but can be easier; LEAVE/PARK matter for RP as well as raw points.</p>
<h2>11. Ranking Points</h2>
<p>Qualification strategy includes achievement RPs as well as match points. TU12 table 10-3 lists the following thresholds for <strong>Regional Championships</strong> and <strong>All Other Events</strong>, subject to the Premier Event exception. Table 10-2 separately assigns win/tie RP.</p>
<ul><li><strong>SWARM:</strong> 1 RP for at least 16 combined alliance LEAVE + PARK points.</li><li><strong>POLLINATOR 1:</strong> 1 RP for at least 4 HIVE TIPS.</li><li><strong>POLLINATOR 2:</strong> another 1 RP for at least 7 HIVE TIPS.</li><li><strong>WIN:</strong> 3 RP.</li><li><strong>TIE:</strong> 1 RP.</li></ul>
<p>FIRST Championship thresholds remain TBA in TU12. Premier Event organizers may set their own. Record the event category before using a threshold.</p>
<h3>SWARM example</h3>
<p>Two robots each achieving LEAVE and AUTO PARK produce \(2\cdot(3+5)=16\,\text{points}\). At an event with threshold 16, they can earn SWARM in AUTO. TELEOP PARK adds scoring and can provide redundancy when AUTO underperforms.</p>
<h2>12. A BIOBUZZ match timeline</h2>
<h3>Pre-MATCH</h3><p>Place robots and elements under the official setup: 40 POLLEN and 16 NECTAR distributed among the field, HIVES, ALLIANCE AREAS and preloads.</p>
<h3>0:00–0:30 — AUTO</h3><p>Without driver input, pursue LEAVE, AUTO PARK, POLLEN collection, HIVE TIPS and positioning for TELEOP.</p>
<h3>Eight-second transition</h3><p>Prepare TELEOP under §10.4. Under §10.5, a TIP completed before TELEOP starts belongs to AUTO. Transition actions can still incur penalties. Read operation procedures and scoring criteria together.</p>
<h3>2:00–1:00 remaining — early TELEOP</h3><p>Drivers operate the robot and continue the HIVE loop, unlocking NECTAR through TIPS.</p>
<h3>1:00–0:00 — final minute</h3><p>NECTAR may enter FLOWERS, all reserves may enter the field and ownership can be contested. Retain time for TELEOP PARK.</p>
<h2>13. CONTROL at most four elements</h2>
<p>A robot may not CONTROL more than <strong>four SCORING ELEMENTS simultaneously</strong>. Incidental contact with a fifth does not necessarily meet the same criterion or consequence as deliberate control: read CONTROL, STRATEGIC and the full rule. Design intake/storage so legal behavior occurs naturally. Storage that readily swallows 7–8 balls creates preventable risk.</p>
<h2>14. Opponent NECTAR</h2>
<p>Do not CONTROL the opposing alliance's NECTAR. Incidental traffic contact differs from collecting, carrying or deliberately retaining it. Make both mechanism behavior and strategy clearly compatible with the rule.</p>
<h2>15. Elements released by a HIVE</h2>
<p>A robot must not catch or redirect a released element before it contacts something other than that robot. Wide open intakes, upper surfaces and net-like structures can create ambiguous situations. Choose geometry that makes compliance observable.</p>
<h2>16. Intended HIVE and FLOWER interactions</h2>
<p><strong>HIVE:</strong> produce TIPS by LAUNCHING elements into the upward-facing CELL. Pushing, striking or manipulating the HIVE is not an alternative tipping method.</p>
<p><strong>FLOWER:</strong> insert through the top; remove only POLLEN through the bottom. G417/G418 illustrate why strategies need to respect the element's intended interaction.</p>
<h2>17. Spirit of the rule</h2>
<p>The referenced BIOBUZZ manual emphasizes intended gameplay and the spirit of rules, with good-faith judgement for strategies contrary to that intent. Ask both what the wording says and whether a proposed interaction fits its purpose. If a design depends on a narrow interpretation, consult the official Q&amp;A or appropriate event clarification process before committing the robot architecture.</p>
<h3>STRATEGIC</h3>
<p>The glossary uses STRATEGIC for actions intended to gain a competitive advantage. In some rules, that distinction can change the consequence substantially, including escalation from a warning to MAJOR FOUL and YELLOW CARD.</p>
<h2>18. Recognize penalties</h2>
<ul><li>MINOR FOUL: 5 points to the opponent.</li><li>MAJOR FOUL: 20 points to the opponent.</li><li>YELLOW CARD: competitive disciplinary warning that can combine with another yellow into a red.</li><li>RED CARD: DISQUALIFICATION for the relevant match.</li></ul>
<p>A MAJOR FOUL has the same point scale as a HIVE TIP. A mechanism regularly earning both can cancel its own scoring advantage.</p>
<h3>Rules to locate quickly</h3>
<ul><li><strong>G407:</strong> maximum four controlled elements.</li><li><strong>G408:</strong> opponent NECTAR control.</li><li><strong>G409:</strong> catching/redirecting HIVE-released elements before another contact; STRATEGIC conduct changes the sanction.</li><li><strong>G410:</strong> NECTAR enters FLOWERS only in the final 60 s.</li><li><strong>G411:</strong> restriction on denying opponents access to more than eight elements; TU12 clarifies permitted ordinary offensive play.</li><li><strong>G417:</strong> HIVE interaction through launching into the upward CELL.</li><li><strong>G418:</strong> intended FLOWER entry/exit.</li><li><strong>G419/G420:</strong> contact gameplay, with serious escalation for strategic damage, tipping or entanglement.</li><li><strong>G426/G427:</strong> reserve introduction timing and LOADING ZONE procedure.</li></ul>
<p>Use this list to identify which full rule to open, rather than as a replacement for the manual.</p>
<h2>19. Robot design implications</h2>
<ul><li>Handle two ball sizes and real manufacturing variation.</li><li>Control capacity naturally within the four-element limit.</li><li>Build repeatable launching and HIVE/FLOWER alignment.</li><li>Place into FLOWERS legally from above; optionally collect POLLEN from below.</li><li>Prepare for contact and avoid geometry that catches falling HIVE elements.</li></ul>
<p>A robot need not perform every objective. Two consistent capabilities may contribute more alliance value than six unreliable mechanisms.</p>
<h2>20. Programming implications</h2>
<p>Develop repeatable localized AUTO routes, HIVE/FLOWER pose estimation, launcher control, intake–storage–launch/place state machines, capacity tracking, readiness feedback and 60-second driver reminders. Prepare compatible AUTO variants for partners. HIVE AprilTag clusters and official tag artwork support vision, but still require calibration, geometry and control; use tags when they add measurable value.</p>
<h2>21. A rookie progression</h2>
<ol><li>Drive reliably.</li><li>Achieve LEAVE and PARK.</li><li>Collect and move POLLEN.</li><li>Score simply and repeatedly.</li><li>Launch consistently into the HIVE.</li><li>Automate a cycle.</li><li>Add FLOWER capability.</li><li>Optimize RP and alliance value.</li></ol>
<p>A capability working nine times in ten is often more useful at an event than a higher-ceiling action working three times in ten. Compare actual match value and failure costs.</p>
<h2>22. Common early mistakes</h2>
<ul><li>Designing from animation alone or ignoring Team Updates.</li><li>Ignoring size variation or relying on software alone to correct oversized storage.</li><li>Treating opponent NECTAR as neutral, tipping mechanically or placing NECTAR in FLOWERS too early.</li><li>Forgetting PARK, RPs or partner compatibility while chasing cycles.</li><li>Skipping tests with real variable/deformed balls.</li><li>Assuming the competition field matches the practice field to the millimeter.</li></ul>
<h2>23. Explain the game to a new member</h2>
<p>POLLEN is neutral; NECTAR is alliance-specific. Score HIVE TIPS to earn points and unlock NECTAR. In the final minute, place NECTAR into FLOWERS. The highest qualifying colored NECTAR determines ownership and the owner receives the FLOWER's element value. GARDENS offer simpler element scoring. LEAVE/PARK contribute to SWARM and TIPS to POLLINATOR. Strategy includes Ranking Points as well as the match score.</p>
<h2>Remember</h2>
<p>In this TU12 reference: 30 s AUTO, 8 s transition and 2 min TELEOP; TIP = 20; owned FLOWER element = 2; GARDEN element = 1; LEAVE = 3; AUTO/TELEOP PARK = 5 each. Control at most four elements and no opponent NECTAR. FLOWER NECTAR entry opens at 60 s. Standard RP thresholds are SWARM 16 and POLLINATOR 4/7 TIPS; verify Premier Event/Championship categories separately. Intended gameplay matters, and a MAJOR FOUL gives the opponent 20 points.</p>
<h3>Rules exercise at 61 s and 60 s</h3>
<p>Your alliance has one unused NECTAR introduction unlocked by a TIP. A DRIVE TEAM member wants to introduce a reserve through the LOADING ZONE, while the robot wants to place another NECTAR into a FLOWER.</p>
<table><thead><tr><th>Check</th><th>61 s on the main field timer</th><th>60 s on the main field timer</th></tr></thead><tbody>
<tr><td>Reserve entry onto FIELD, G426/G427</td><td>Use the introduction unlocked by that TIP, following the procedure.</td><td>Introduce all remaining reserves, following the same procedure.</td></tr>
<tr><td>NECTAR in FLOWER scoring volume, G410/G418</td><td>Entry is premature and incurs a MAJOR FOUL per NECTAR.</td><td>Insert through the top while meeting FLOWER requirements.</td></tr>
</tbody></table>
<p>Record the rule, manual edition and driver signal on the strategy sheet. Software alerts can help preparation; the main field display is the threshold reference. Read §10.5.2 separately for scoring criteria.</p>
<p><a href="https://ftc-resources.firstinspires.org/ftc/game/cm-html/BIOBUZZ%20Competition%20Manual%20-%20TU12.htm">FIRST · Competition Manual TU12</a> · <a href="https://ftc-resources.firstinspires.org/ftc/game/tu-12">FIRST · Team Update 12</a></p>
<h2>BIOBUZZ season register — TU00 through TU12</h2>
<p><strong>Source snapshot checked December 5, 2026; reference TU12.</strong> The register identifies changes that should trigger a team check. Open the original update for remaining changes and marked text. TU00 is the kickoff retrospective; TU01–TU12 are the twelve subsequent numbered updates.</p>
<table><thead><tr><th>Update</th><th>Change or clarification</th><th>Team review</th></tr></thead><tbody>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-00">TU00</a> · kickoff Sep 12, v2 Sep 17</td><td>Reorganization from DECODE/preview, intended gameplay, STRATEGIC, Competition Integrity Contract and BIOBUZZ requirements.</td><td>Map requirements to new rules and flag reused assumptions from the previous season.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-01">TU01</a> · Sep 17</td><td>HIVE lower dimension in fig. 9-10, card wording, G204 example and Question Box procedure.</td><td>Check field diagrams and who requests post-match clarification.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-02">TU02</a> · Sep 24</td><td>Expanded sanction examples, G420 robot interaction and drive-team rules including G426.</td><td>Practice console roles and reserve introduction scenarios.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-03">TU03</a> · Oct 1</td><td>Outreach terminology, judging links and starting-robot preparation.</td><td>Update the pre-match sheet and outreach documentation.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-04">TU04</a> · Oct 8</td><td>Judging resources, sanction escalation document and audio signals in §9.11.</td><td>Practice recognizing sounds and checking the timer reference.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-05">TU05</a> · Oct 15</td><td>Field reset, limits/control under G407–G408 and R403 robot-number wording.</td><td>Test element entry/exit cases and robot identification.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-06">TU06</a> · Oct 22</td><td>Inspection checklist, Digital Animation Award, field documents and G401–G402 AUTO rules.</td><td>Assign console access and plan routes that avoid disrupting opponent AUTO.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-07">TU07</a> · Oct 29</td><td>G304 four-POLLEN preloads and placement; G412/G419 sanctions and examples.</td><td>Rehearse complete field setup, including allocated preloads.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-08">TU08</a> · Nov 5</td><td>G405 deliberate ejection distinctions, R612 electrical interfaces and T402 declaring a robot DISABLED.</td><td>Review power-path legality and stopping procedure.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-09">TU09</a> · Nov 12</td><td>Field Mitigation Guide and intermediate G411 revision.</td><td>Update fixtures and use TU12 G411 for decisions in this snapshot.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-10">TU10</a> · Nov 19</td><td>Table 10-3 RCMP thresholds: SWARM 16, POLLINATOR 4 and 7; Championship TBA.</td><td>Record event category alongside RP calculations and check Premier Event thresholds.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-11">TU11</a> · Nov 26</td><td>No manual changes that week.</td><td>Mark the revision read.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-12">TU12</a> · Dec 3</td><td>G411 opponent access to more than eight elements, sanction and ordinary offensive-play examples.</td><td>Compare ordinary scoring with restricting access by accumulating elements in an area; read full examples and sanction.</td></tr>
</tbody></table>
<p><strong>Integration exercise.</strong> Choose one update affecting two departments. For G304, mechanics checks preload location/contact; programming checks absence of movement after initialization; drivers rehearse placement. Document setup from every used start with rule, edition and result.</p>
<p><a href="https://ftc-resources.firstinspires.org/ftc/game/cm-html/BIOBUZZ%20Competition%20Manual%20-%20TU12.htm">FIRST · TU12 HTML manual</a> · <a href="https://ftc-resources.firstinspires.org/ftc/game/tu-combined">FIRST · combined update history</a> · <a href="https://ftcprogrammingatlas.com/node/999584">Atlas · checking a rule</a></p>
<h2>Official resources</h2>
<ul><li><a href="https://ftc-resources.firstinspires.org/ftc/archive/2027/game">BIOBUZZ Game &amp; Season Materials</a> · manual, updates, Q&amp;A and season resources.</li><li><a href="https://ftc-resources.firstinspires.org/ftc/archive/2027/field">BIOBUZZ Playing Field Resources</a> · CAD, setup, reset and AprilTags.</li><li><a href="https://www.firstinspires.org/programs/ftc/game-and-season">FIRST Tech Challenge — Game &amp; Season</a></li><li><a href="https://www.youtube.com/watch?v=sUH3z5a5S9I">BIOBUZZ Official Game Animation</a></li><li><a href="https://www.youtube.com/watch?v=47X9sYnPijw">BIOBUZZ Official Field Walkthrough</a></li></ul>
<p><strong>Next:</strong> from the Universal foundation, branch into Programming, Mechanical, Electronics, Strategy and team documentation.</p>
<h3>Team organization</h3><p><a href="https://ftcprogrammingatlas.com/node/999030">Team documents, post-kickoff brainstorming and inventory templates</a></p>
$english$),
 (999591, $english$
<h2>Your first verifiable autonomous routine</h2>
<p>Start on a marker, drive 24 in to a checkpoint, stop, then strafe 12 in to parking while keeping the initial orientation. Choose a clear space that also accommodates the robot's dimensions. This exercise assumes the drivetrain and localization have already been configured and tested.</p>
<h3>Related lessons</h3><ul><li><a href="https://ftcprogrammingatlas.com/node/999625">Path, heading and trajectory</a></li><li><a href="https://ftcprogrammingatlas.com/node/999620">Bézier curves in Pedro</a></li><li><a href="https://ftcprogrammingatlas.com/node/999622">Hermite splines in Road Runner</a></li></ul>
<h3>1. Draw the route and record the origin</h3>
<table><thead><tr><th>Point</th><th>Pedro Visualizer \((x,y,\theta)\)</th><th>Road Runner / MeepMeep \((x,y,\theta)\)</th></tr></thead><tbody>
<tr><td>A — START</td><td>\((36,24,0^\circ)\)</td><td>\((0,0,0)\)</td></tr>
<tr><td>B — checkpoint</td><td>\((60,24,0^\circ)\)</td><td>\((24,0,0)\)</td></tr>
<tr><td>C — PARK</td><td>\((60,36,0^\circ)\)</td><td>\((24,12,0)\)</td></tr>
</tbody></table>
<p>Linear coordinates are inches. Road Runner uses radians for heading and places the origin at START in this exercise. Mark A, B and C with tape and verify your configuration's \(+X\), \(+Y\) and \(0^\circ\) directions. B → C changes travel direction; the robot's front keeps pointing as it did at A.</p>
<h3>2. Preview in Pedro Pathing Visualizer</h3>
<ol><li>Open <a href="https://visualizer.pedropathing.com/">Pedro Pathing Visualizer</a>, set A and create two line segments to B and C.</li><li>Use constant \(0^\circ\) heading on both. Watch the robot symbol on B → C. Temporarily change to tangent heading to compare the arrow, then restore constant heading.</li><li>Run the preview and inspect the corner at B. The lesson uses two separate commands with a \(0.35\,\mathrm{s}\) pause. Use the drawing's coordinates in Java and check the API if using generated code. This example targets Pedro 3.0.2.</li></ol>
<p>In the OpMode, <code>follow(path)</code> starts a segment once and <code>update()</code> runs repeatedly. When <code>isBusy()</code> becomes false, check the estimated position. <a href="https://ftcprogrammingatlas.com/node/999542">Pedro 3 Constraints</a> explains internal completion criteria, timeout and physical accuracy.</p>
<div data-atlas-embed="code" data-atlas-id="2302" contenteditable="false"></div>
<h3>3. Preview in MeepMeep for Road Runner 1.0.x</h3>
<p>Use <a href="https://github.com/acmerobotics/MeepMeep">MeepMeep for Road Runner 1.0</a>. Create or reuse a desktop Java module with the Gradle <code>application</code> plugin, repository <code>https://maven.brott.dev/</code> and dependency <code>com.acmerobotics.roadrunner:MeepMeep:0.1.7</code>. Place the class under <code>src/main/java/org/firstinspires/ftc/meepmeeptesting/</code> in that module. Set the main class to <code>org.firstinspires.ftc.meepmeeptesting.AtlasFirstAutoMeepMeep</code> and run the module's <code>run</code> task or the IDE's main-method action.</p>
<p>The preview executes <code>strafeToConstantHeading</code>, <code>waitSeconds(0.35)</code> and another <code>strafeToConstantHeading</code>. Check point order and constant orientation during strafing. <code>setConstraints</code> controls simulation; actual timing and error depend on the robot's localization and configuration. The preview pauses after the first planned segment.</p>
<div data-atlas-embed="code" data-atlas-id="2304" contenteditable="false"></div>
<p>The robot example builds two separate <code>Action</code>s and checks each result. The second action starts from the planned checkpoint, while the localizer retains its measured estimate. The intermediate check limits the accepted departure error.</p>
<div data-atlas-embed="code" data-atlas-id="2303" contenteditable="false"></div>
<h3>4. Confirm arrival before continuing</h3>
<p><strong>INIT → START → drive to B → check → wait at B → check again → drive to C → check → STOP.</strong> Both examples use exercise tolerances of 2 in and \(10^\circ\), plus an external 4 s limit per segment. Adjust from robot measurements. If the robot slips outside tolerance during the pause at B, it must not depart for C. STOP, timeout or a failed check aborts the route and stops the drivetrain.</p>
<p>For estimated pose \((x,y,\theta)\) and target \((x_t,y_t,\theta_t)\), check distance and the shortest heading difference:</p>
<p>\[e_p=\sqrt{(x-x_t)^2+(y-y_t)^2},\qquad e_\theta=\operatorname{atan2}\!\big(\sin(\theta-\theta_t),\cos(\theta-\theta_t)\big).\]</p>
<p>Against target \((24,0,0)\), estimate \((23,1,5^\circ)\) gives \(e_p=\sqrt{2}\,\mathrm{in}\) and heading error \(5^\circ\), passing both checks. Localization drift can make an estimate pass while the physical robot misses the marker. Compare telemetry with the floor tape.</p>
<h3>5. Robot trials</h3>
<ol><li>Add only your chosen library's OpMode to TeamCode under the project's package. Use your configured <code>Constants.create(hardwareMap)</code> factory or tuned <code>MecanumDrive</code>. Examples remain <code>@Disabled</code>; enable after checking configuration and test space.</li><li>Run A → B first with conservative speed limits in clear space. Compare target, estimated pose and tape. Then record the full route with all markers and the pause visible.</li><li>Test stopping. Press STOP during the first segment in a controlled trial. In another trial, temporarily shorten timeout and confirm B → C never starts and telemetry reports why.</li></ol>
<p>Keep a screenshot from each visualizer and the physical recording. For B and C, record estimated pose, physical deviation and exit reason. Continue to <a href="https://ftcprogrammingatlas.com/node/999498">Autonomous → TeleOp Pose Handoff</a> to reuse the final pose.</p>
<p>In Atlas: <a href="https://ftcprogrammingatlas.com/node/999497">Pedro Pathing</a> · <a href="https://ftcprogrammingatlas.com/node/999544">Road Runner 1.0.x</a> · <a href="https://ftcprogrammingatlas.com/node/999569">Simulation &amp; Offline Testing</a> · <a href="https://ftcprogrammingatlas.com/node/999481">FTC state machines</a>.</p>
<h3>6. Replay the checkpoint decision offline</h3>
<p>A preview shows an ideal route. For the decision test, follow the first 24 in and treat B as a result requiring confirmation. When the follower finishes, save exit reason, estimated pose and time. Only after position and heading pass does the 0.35 s pause start. Check again afterwards before sending the command to C.</p>
<table><thead><tr><th>Trial</th><th>Observation</th><th>Routine decision</th></tr></thead><tbody>
<tr><td>Arrival within deadline</td><td>Position and heading pass before and after the pause.</td><td>Start B → C once.</td></tr>
<tr><td>Follower finishes too far from B</td><td>Internal state is complete, but measured error is excessive.</td><td>Stop at B and log the deviation.</td></tr>
<tr><td>Deadline exceeded</td><td>The segment has not completed validly in time.</td><td>End the attempt without B → C.</td></tr>
<tr><td>Slip during the pause</td><td>The first check passes and the second fails.</td><td>Abort before the lateral segment.</td></tr>
</tbody></table>
<p>Use a one-axis calculation model to check the external deadline. The segment is 24 in. Motion begins after 0.40 s at an idealized 9 in/s and stops at B. Arrival is \(0.40+24/9\approx3.07\,\mathrm{s}\). A 4 s deadline allows arrival; after the pause, parking can be commanded at about 3.42 s. With a 2.80 s deadline, travel at expiry is \(9(2.80-0.40)=21.60\,\mathrm{in}\). The route stops without starting the second segment.</p>
<p>The lab simplifies confirmation to measurement after stopping exactly at B. The robot code checks pose and heading, while the physical test also compares with the marker. Log segment start, scheduled marker time, estimated threshold crossing and actual command to C separately. Reset states and marker requests for each new autonomous run so a stale request cannot start a mechanism in the next trial.</p>
<p><strong>Exercise.</strong> With the same delay at 8 in/s, what minimum deadline permits arrival at B in this model? If time is sufficient but the robot slips 3 in sideways during the pause, which log branch should appear?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=autonomy-checkpoint">Replay arrival and expiry in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999624">Compare marker time, displacement and confirmation</a></p>
<p>Documentation: <a href="https://pedropathing.com/docs/pathing/guide/auto-usage">Pedro · Autonomous Usage</a> · <a href="https://github.com/Pedro-Pathing/Quickstart">Pedro · Quickstart</a> · <a href="https://rr.brott.dev/docs/v1-0/actions/">Road Runner · Actions</a> · <a href="https://github.com/acmerobotics/road-runner-quickstart">Road Runner · Quickstart</a> · <a href="https://github.com/acmerobotics/MeepMeep">MeepMeep for Road Runner 1.0</a>.</p>
$english$),
 (999592, $english$
<h2>Mathematics for FTC control: from a graph to PID</h2>
<p>You want a wheel at 1200 TPS and the encoder reports 1100 TPS. Ask: how far are we from the target now, how long has that difference persisted, and how quickly is it disappearing? These questions lead to P, I and D.</p>
<h2>1. Read the axes and include units</h2>
<p>The horizontal axis is time \(t\) in seconds; the vertical axis is speed \(y(t)\) in ticks per second. The point \((0.4,1100)\) means 1100 TPS at 0.4 s. With 28 ticks per revolution of the measured shaft, 1120 TPS is \(1120/28=40\) revolutions per second, or 2400 RPM. Apply the transmission ratio if the encoder and flywheel are on different shafts.</p>
<div data-atlas-embed="media" data-atlas-id="374" contenteditable="false"></div>
<h2>2. Error has a sign</h2>
<p>Let the target be \(r\), the measurement \(y\), and the error \(e=r-y\). At 1100 TPS the error is +100 TPS; at 1250 TPS it is −50 TPS. The magnitude \(|e|\) gives distance from the target; the sign gives correction direction. Using only \(|e|\) in the command loses that direction.</p>
<h2>3. A derivative measures rate of change</h2>
<p>Speed rises from 1000 TPS at 0.2 s to 1100 TPS at 0.4 s: +100 TPS in 0.2 s, a slope of +500 TPS/s. With a fixed target of 1200 TPS, error falls from 200 to 100, a slope of −500 TPS/s.</p>
<p>\[\frac{\Delta y}{\Delta t}=\frac{1100-1000}{0.4-0.2}=500\ \mathrm{TPS/s}\]</p>
<p>Bring the segment endpoints closer. If the slopes approach a limit as the interval approaches zero, that limit is the derivative. A controller receives samples at finite intervals and estimates it from readings. A change of only 2 TPS over 0.02 s becomes 100 TPS/s, so noise can create a large D term even at nearly uniform speed.</p>
<h2>4. An integral accumulates error times time</h2>
<p>An error of 100 TPS for 0.2 s contributes \(100\cdot0.2=20\ \mathrm{TPS\cdot s}\). Another 0.2 s at −50 TPS adds −10, leaving 10. Persistent error accumulates; area below the axis subtracts.</p>
<p>\[A_k=A_{k-1}+e_k\Delta t_k\qquad\longrightarrow\qquad A(t)=\int_0^t e(s)\,ds\]</p>
<p>Rectangles approximate the integral; the integral is the limit as the pieces become finer. Measure \(\Delta t\) in seconds at each Java loop iteration. For the same constant error over one second, 50 steps of 20 ms and 100 steps of 10 ms must accumulate the same area.</p>
<h3>Reading the integral and reconstructing the formula</h3>
<p>Ask how much signed error has accumulated from the beginning until now. Over a short approximately constant piece, multiply error by duration, then add all contributions. The two 0.2 s pieces give 0 + 20 − 10 = 10 TPS·s, equivalent to 10 ticks in this model.</p>
<table><thead><tr><th>Notation in \(A(t)=\int_0^t e(s)\,ds\)</th><th>Reading the graph</th></tr></thead><tbody>
<tr><td>\(0\) and \(t\)</td><td>Start and end on the time axis, for example \(t=0.4\) s.</td></tr>
<tr><td>\(s\) and \(e(s)\)</td><td>\(s\) is the time variable traversing the interval; \(e(s)\) is the signed error height in TPS at that time.</td></tr>
<tr><td>\(ds\)</td><td>Identifies time as the integration variable. A finite rectangle has width \(\Delta s\), measured in seconds.</td></tr>
<tr><td>\(\int\) and \(A(t)\)</td><td>The integral sign represents the limit of sums as widths approach zero; \(A(t)\) is accumulation through \(t\).</td></tr>
</tbody></table>
<p>At step \(k\), read \(e_k\) and measure \(\Delta t_k\) since the previous reading. This lesson uses the value at the end of the piece, giving \(A_k=A_{k-1}+e_k\Delta t_k\). The lab uses the beginning value to reveal the effect of rectangle choice. For a continuous function, both converge to the same integral.</p>
<p><strong>Think before calculating.</strong> Reversing the bounds changes the signed accumulation from 10 to −10. The geometric area of both rectangles remains 30 TPS·s. Explain the role of signs.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=formulas&amp;entry=definite-integral">Definite integral reference</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=definite-integral-rectangles">Move the bounds and compare rectangles in the lab</a></p>
<h2>5. Calculate one PID iteration by hand</h2>
<p>Use error 200 TPS at 0.2 s and 100 TPS at 0.4 s. Suppose accumulated signed area at 0.2 s is 30 TPS·s. A right-end rectangle adds \(100\cdot0.2=20\) TPS·s, so A becomes 50 TPS·s. Estimated error slope is −500 TPS/s. The three inputs have different units, while every contribution must produce a command fraction.</p>
<table><thead><tr><th>Term</th><th>Value this step</th><th>Illustrative gain</th><th>Contribution</th></tr></thead><tbody>
<tr><td>P</td><td>+100 TPS</td><td>0.002 command/TPS</td><td>+0.20</td></tr>
<tr><td>I</td><td>+50 TPS·s</td><td>0.001 command/(TPS·s)</td><td>+0.05</td></tr>
<tr><td>D</td><td>−500 TPS/s</td><td>0.0001 command/(TPS/s)</td><td>−0.05</td></tr>
</tbody></table>
<p>The sum is 0.20 before feedforward and limiting. D reduces the command although speed remains below target because the error is already disappearing quickly. These gains belong to this example's units and conventions. Entering 200 ms as the number 200 where seconds are expected makes area 1000 times too large and slope 1000 times too small.</p>
<p><strong>What if timestamps repeat?</strong> Do not divide by zero. First determine whether an observation is new in the correct time domain. Equal speed values can still be distinct valid measurements; timestamps distinguish them. The first reading has no previous pair for a derivative estimate.</p>
<p><strong>Extra exercise.</strong> If the second target rises to 1300 TPS while speed is 1100 TPS, error becomes 200 TPS. The classical error derivative between these readings becomes zero, while measured speed still rises by 100 TPS. This illustrates the difference between differentiating error and using the negative derivative of measurement. <a href="https://ftcprogrammingatlas.com/node/999689">The FTCLib example</a> explains that implementation's convention.</p>
<h2>6. Check before moving to PIDF</h2>
<p><strong>Question.</strong> With a fixed target, speed rises from 800 to 860 TPS in 0.03 s. What sign does the error derivative have? If error is 40 TPS for 0.25 s, how much does the integral increase?</p>
<p><strong>Answer.</strong> The derivative is \(-60/0.03=-2000\) TPS/s. The integral increases by \(40\cdot0.25=10\) TPS·s. Record time, target and speed in FTC Dashboard and repeat these calculations over a short interval.</p>
<h3>Continue along the mathematics path</h3>
<ul><li><a href="https://ftcprogrammingatlas.com/node/999684">Functions of several variables</a></li><li><a href="https://ftcprogrammingatlas.com/node/999687">Differential equations</a></li><li><a href="https://ftcprogrammingatlas.com/study-library.html?view=formulas">Formula library</a></li></ul>
$english$)

) as translated(id,content)
on conflict (project_id,entity_type,entity_id,field_name,language) do nothing;
with labels(kind,id,node_id,title,copy) as (values
 ('media',369,999587,$english$BIOBUZZ presented by RTX — Game Animation$english$,$english$Official FIRST Tech Challenge animation for the 2026–2027 season. Use it for the game overview, then check the Competition Manual for rules.$english$),
 ('media',370,999587,$english$BIOBUZZ presented by RTX — Field Walkthrough$english$,$english$Official FIRST Tech Challenge field walkthrough: field, game elements and visual context for BIOBUZZ.$english$),
 ('media',371,999588,$english$[FTC Events] Match play at an FTC event$english$,$english$Official FTC Docs image of match play. An FTC event also includes pits, inspection, judging, queueing, qualifications, playoffs and awards running alongside matches.$english$),
 ('media',372,999589,$english$[BIOBUZZ] Official Game Animation$english$,$english$Official FIRST Tech Challenge animation for BIOBUZZ presented by RTX. Useful for the overview; the Competition Manual remains the rules reference.$english$),
 ('media',373,999589,$english$[BIOBUZZ] Official Field Walkthrough$english$,$english$Official BIOBUZZ field walkthrough: element positions, HIVE, FLOWERS, zones and physical game context.$english$),
 ('snippet',2302,999591,$english$AtlasFirstPedroAuto.java$english$,$english$TeamCode · Pedro 3.0.2 · two segments with estimated-pose checks$english$),
 ('snippet',2304,999591,$english$AtlasFirstAutoMeepMeep.java$english$,$english$Desktop JVM · MeepMeep 0.1.7 · preview the route and pause$english$),
 ('snippet',2303,999591,$english$AtlasFirstRoadRunnerAuto.java$english$,$english$TeamCode · Road Runner 1.0.1 · requires a configured and tuned MecanumDrive$english$),
 ('media',374,999592,$english$From samples to slope$english$,$english$Between 0.2 and 0.4 s, speed rises by 100 TPS over 0.2 s. The slope is +500 TPS/s.$english$)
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

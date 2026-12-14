-- English localization for FTCLib PIDF state, anti-windup methods and Limelight pan tracking.
begin;
do $validate_sources$
begin
 if exists (
  select 1 from (values
   (999689, 'e661ccc982ba4d7cd581ccf49761ad50'),
   (999690, 'e8ccf3295626f3df5fdeca16703f8775'),
   (999691, 'd4295321508060a78223f30afa892984'),
   (999692, '6f5ae914858fbeee9210134032a4dcef'),
   (999693, '9432b96b3e2d865866fb91fa8270998c')
  ) as expected(id,hash)
  left join public.atlas_nodes n on n.project_id='ftc-main' and n.id=expected.id
  where md5(n.content) is distinct from expected.hash
 ) then raise exception 'A Romanian source in the PIDF and pan tracking cohort has changed';
 end if;
end
$validate_sources$;
insert into public.atlas_translations
 (project_id,entity_type,entity_id,field_name,language,value,content_format)
select 'ftc-main','node',translated.id,'content','en',translated.content,'html'
from (values
 (999689, $english$
<h2>The same PIDF name can describe different loops</h2>
<p>FTCLib's Java object computes a numerical output; the caller assigns its meaning and destination. The Hub's velocity controller instead receives a speed target in firmware. A FTCLib result of 0.25 may mean duty cycle in one implementation, whereas <code>setVelocity(0.25)</code> requests 0.25 ticks/s. Sharing the Java type <code>double</code> does not make units compatible.</p>
<h3>What is accumulated and differentiated?</h3>
<p>Version 2.1.1 uses error \(e=r-y\) and seconds from a monotonic clock between <code>calculate</code> calls. <code>getPeriod()</code> returns that interval. The first call after initialization/reset has zero interval; the derivative stays zero when the interval magnitude does not exceed 1 μs.</p>
<p>Each step accumulates \(S\leftarrow S+e\Delta t\), then clips S to its configured bounds, default −1 and +1. <code>setIntegrationBounds()</code> changes bounds on S before multiplication by \(K_I\). For error in TPS, S is measured in ticks.</p>
<p>Output is \(K_Pe+K_IS+K_D\dot e+K_Fr\). <code>setPIDF()</code> changes gains while retaining state. <code>clearTotalError()</code> clears accumulated area only. <code>reset()</code> clears area, the dedicated stored previous-error field and the timing timestamp. Exposed errors can retain old values until another calculation.</p>
<h3>The important two-argument case</h3>
<p><code>calculate(y)</code> uses the stored target. <code>calculate(y,r)</code> first calls the target setter, which recalculates error from the last available measurement. The internal <code>calculate(y)</code> then saves that value as previous error and compares it with error from the new measurement.</p>
<p>If both measurements are 1500 TPS and target rises to 2000, both errors in that internal difference are 500 TPS. D is zero in that call while P and F change immediately. Reading <code>getVelocityError()</code> between setter and calculation can expose an intermediate value based on the old period, including an invalid value when period is zero.</p>
<p><code>getPositionError()</code> is process error and <code>getVelocityError()</code> its derivative, potentially TPS/s in a velocity loop. <code>setTolerance(p,v)</code> sets magnitude thresholds; <code>atSetPoint()</code> uses strict comparisons. Defaults are 0.05 and infinity in the respective units. Add a minimum confirmation duration and timestamp validation when the mechanism must remain settled before acting.</p>
<h3>Test before moving the mechanism</h3>
<p>Use numerical measurements with constant target, a reference step and a loop pause. Declare output units before connecting to the SDK. In a cascade, an outer position loop can produce desired TPS for an inner speed loop. Overlapping controllers for the same quantity require separate analysis.</p>
<h3>Follow the numerical contributions</h3>
<p>Assume speed in TPS and output in duty. Target is 1500; previous/current measurements are 1400/1420 over 0.02 s. Errors are 100/80 TPS. Measured-speed slope is \(+1000\,\mathrm{TPS/s}\), while fixed-target error slope is \(-1000\,\mathrm{TPS/s}\). The latter enters D.</p>
<p>With \(K_P=0.002\), \(K_D=0.00002\), \(K_F=0.0004\) in compatible units, contributions are +0.16, −0.02 and +0.60. If \(K_I=0.01\) and clipped stored area is 1 tick, I adds 0.01 for total output 0.75. F multiplies target rather than error and can still supply 0.60 at zero error.</p>
<p><strong>When the target also changes.</strong> Let r change 1500→1530 while y changes 1400→1420 in 20 ms. Classical inter-iteration errors change 100→110, giving +500 TPS/s. FTCLib 2.1.1 <code>calculate(1420,1530)</code> first computes 1530−1400=130 TPS; its internal derivative is \((110-130)/0.02=-1000\,\mathrm{TPS/s}\). Thus D responds to this measurement change while P/F immediately use the new target.</p>
<h3>Where does iteration duration come from?</h3>
<p>A 100 ms interval instead of 20 ms turns the same −20 TPS error change into −200 TPS/s. At error 80 TPS, accumulated area is then 8 rather than 1.6 ticks before clipping. Call the controller once for each intended sample, retain the instance between iterations and log its period. Recreating it in the loop loses area and history.</p>
<h3>Follow the complete chain to the motor</h3>
<p>For a software speed loop producing duty: read encoder speed, calculate, limit under the mechanism's contract and send through the appropriate motor mode. A cascaded position loop may instead output TPS. Sending duty 0.75 as a 0.75 TPS target changes the physical request; sending a 1500 TPS target as duty requests far beyond the normalized range.</p>
<p><strong>Small bench-independent test.</strong> Start I at zero, hold measurement constant and call <code>calculate(measurement,setpoint)</code> for two targets. Compare P/D/F with these predictions. Then change only measurement to isolate D from a reference step.</p>
<p><strong>Check.</strong> With accumulated area clipped to ±10 ticks and \(K_I=0.02\) duty/tick, what is maximum I contribution? What does target-multiplied \(K_F\) do at zero error?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999488">setPower and setVelocity semantics</a> · <a href="https://ftcprogrammingatlas.com/node/999523">Derivative kick in the ideal formula</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=derivative">D lab</a></p>
$english$),
 (999690, $english$
<h2>Feedback about the controller's own command</h2>
<p>If a controller requests 1.3 but the actuator can execute only 1, the −0.3 difference describes the clipped request. Feed this difference back to reduce the integral state during saturation: this is back-calculation.</p>
<h3>A controlled echo of the difference</h3>
<p>Store \(I_u\) in command units. Without saturation, \(\dot I_u=K_Ie\). Add a term that vanishes when the request is executable:</p>
<p>\[\dot I_u=K_Ie+K_{aw}(u_f-u_b).\]</p>
<p>Here \(K_{aw}\) is in s⁻¹ so both terms are command per second. Temporarily hold P/F/D and the limit fixed, and ignore \(K_Ie\) to isolate tracking. With \(u_b=c+I_u\), this becomes \(\dot I_u=-K_{aw}(I_u-(u_f-c))\). The excess decays exponentially with time constant \(1/K_{aw}\) while these assumptions hold.</p>
<p>For \(K_{aw}=5\,\mathrm{s^{-1}}\), residual \(u_f-u_b=-0.3\), \(K_Ie=0.4\,\mathrm{s^{-1}}\) and 20 ms step, Euler increment is \(0.02(0.4-1.5)=-0.022\). Saturation drains I faster than error increases it. With voltage compensation, convert executed command back into I's units before subtracting.</p>
<h3>Java correction from the executed command</h3>
<div data-atlas-embed="code" data-atlas-id="2317"></div>
<h3>When does a larger gain become a problem?</h3>
<p>The local Euler drain model has factor \(1-K_{aw}\Delta t\). Negative factors alternate; magnitudes at least one generally do not converge. This local calculation does not establish full-loop stability. Pauses, variable update frequency and downstream limits still matter.</p>
<h3>Draining I even with zero error</h3>
<p>Suppose e=0, P/D=0, F=0.90 and I=0.30. Raw request is 1.20 with limit 1. Conditional integration has zero error increment and retains I=0.30. Back-calculation with Kaw=5 gives slope −1 command unit/s from residual −0.20. After 20 ms, I=0.28; next excess is 0.18 and drainage slows.</p>
<p>For c=0.90 and limit 1, the simplified equilibrium is I=0.10. Discrete factor \(1-5\cdot0.02=0.9\) reduces initial excess 0.20 to \(0.20\cdot0.9^{10}\approx0.070\) after 0.2 s, leaving I≈0.17. Applied output can stay at 1 while the raw request approaches it. Log both to observe the drainage.</p>
<h3>Loop time is part of tuning</h3>
<p>At Kaw=20 s⁻¹ and 0.01 s, factor 0.8 gives smooth decay. A delayed 0.08 s update gives −0.6, potentially crossing the local equilibrium. Decide how to handle unusually long steps. The Java example rejects updates when \(K_{aw}\Delta t\geq1\), a conservative choice stricter than the local convergence interval. A real application can treat a pause as a separate state and reinitialize under known conditions.</p>
<p>Compare fixed clamping, conditional integration and back-calculation on the same step. Record time spent at maximum after the target becomes achievable again. A larger Kaw helps only while numerical integration and the rest of the loop support it.</p>
<p><strong>Check.</strong> What correction remains when \(u_f=u_b\)? At 0.02 s and Kaw=60 s⁻¹, is the local factor positive or negative?</p>
<h3>Feedforward and power limits after PI</h3>
<p>A flywheel PI requests 2 V and feedforward adds 7 V. At battery 10 V, total 9 V corresponds to ideal duty 0.90. A software ceiling 0.80 reduces equivalent command to 8 V, estimated from final duty and that iteration's battery reading. Unmeasured internal limits make software telemetry only an approximation of physical execution.</p>
<p>If tracking PI alone, subtract the same 7 V feedforward from final 8 V: PI received 1 of its requested 2 V. Comparing totals gives the same residual:</p>
<p>\[(8-7)-2=8-(7+2)=-1\,\mathrm V.\]</p>
<p>With Kaw=5 s⁻¹, \(K_Ie=2\,\mathrm{V/s}\), and 0.02 s, I changes by \((2+5(-1))0.02=-0.06\,\mathrm V\). Comparing final 8 V directly against PI's 2 V would incorrectly create a positive correction.</p>
<p>This identity requires consistent treatment of feedforward on both sides. If boost or soft start changes the sum, define tracked terms and limit locations. Log battery voltage, total request in V, duty before/after limiting, equivalent executed voltage and I.</p>
<p><strong>Exercise.</strong> Keep a 9 V request and 0.80 duty ceiling. What residual results at battery 12 V? What if the ceiling becomes 0.70?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999487">Robust PID comparison</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=formulas&amp;entry=anti-windup">Anti-windup formula reference</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pid">Try Kaw in the simulator</a></p>
$english$),
 (999691, $english$
<h2>Put the limit in meaningful units</h2>
<p>A discrete PID accumulates area eΔt while measurement stays below target. If the target is unreachable and the actuator is already limited, area can keep increasing and demand a large command even after the target changes.</p>
<h3>Limit before or after multiplication?</h3>
<p>Store \(S=\int e\,dt\), with \(I_u=K_IS\), or directly store command contribution \(I_u\leftarrow I_u+K_Ie\Delta t\). For error TPS and duty output, S is ticks and Ki is duty/tick. To enforce \(|I_u|\leq0.25\) at Ki=0.005, bound S by 50 ticks. Doubling Ki without reducing S's bound permits contribution 0.50. Command-unit storage makes the goal directly readable in telemetry.</p>
<h3>Java integral-contribution clamping</h3>
<div data-atlas-embed="code" data-atlas-id="2318"></div>
<h3>What remains unresolved?</h3>
<p>A 0.25 bound is local to I. If P+F already contribute 0.95 and the actuator maximum is 1, only 0.05 remains usable. Fixed clamping limits accumulation without ensuring quick drainage when total limits change. A one-way mechanism can use asymmetric I bounds.</p>
<p>Validate error, dt and gain before updating \(I_u\leftarrow\operatorname{clip}(I_u+K_Ie\Delta t,I_{min},I_{max})\). Log I, raw command and executed command separately. Decide whether an independent operating regime retains or resets state. Enabling/disabling terms during tuning can create command jumps.</p>
<h3>Write the first three iterations</h3>
<p>For constant 100 TPS error, 0.02 s and Ki=0.01 duty/tick, each step adds 2 ticks to S and 0.02 duty to I. From zero, contributions are 0.02, 0.04, 0.06. Jumping straight to 0.25 because error is large would be a different control rule.</p>
<p>With I limit 0.05, the sequence is 0.02, 0.04, 0.05 and remains there for further positive error. If error becomes −100 TPS, the next −0.02 increment gives I=0.03. Clamping retains useful memory and allows it to return inside the interval. Resetting at every saturation would also erase compensation for friction or steady load.</p>
<h3>Compare bounds on the same step</h3>
<p>If P+F=0.86 and maximum=1, usable I is 0.14. An internal 0.25 bound permits raw request 1.11 while the actuator receives 1. If P+F later fall to 0.68, retained I immediately gives 0.93. Recovery can remain slow despite bounded integration. Conversely, an insufficient bound in another regime can leave steady-state error.</p>
<h3>Observe P, I, F and applied output separately</h3>
<p>Hold target and maximum output fixed while comparing two I limits. Plot error and I, plus raw/applied command. Flat I at its bound with persistent error helps distinguish a tight bound from another integration gate. The Java class limits in output units: +0.02 means two duty percentage points even if error is TPS.</p>
<p><strong>Check.</strong> If S stays bounded by 50 ticks and Ki becomes 0.002, what is maximum contribution? Why do integral and actuator bounds have distinct roles?</p>
<h3>What does a Dashboard gain change do?</h3>
<p>Near target, stored S=30 ticks at Ki=0.005 contributes 0.15 duty. Doubling Ki to 0.010 while retaining S gives 0.30 immediately. An I cap of 0.25 changes the jump to 0.15→0.25, even at zero current error. The source is multiplying old memory by a new gain.</p>
<p>To preserve 0.15 contribution when storing area, use \(S_{\mathrm{new}}=I_{u,\mathrm{old}}/K_{I,\mathrm{new}}\), here 15 ticks. When storing contribution directly, keep 0.15 and apply new Ki only to future increments; memory then represents commands accumulated under their historical gains.</p>
<p>A new 0.10 maximum still forces at least a 0.05 decrease. Ki=0 makes the rescaling formula unavailable. Disabling/re-enabling I needs an explicit state policy, such as reset for comparable tuning sessions. A bumpless disable also needs a policy for the rest of the command.</p>
<p>Change one parameter near target and log gain, bound, state, I contribution and raw command. A jump exactly at the gain write can then be distinguished from gradual response to error.</p>
<p><strong>Exercise.</strong> What area preserves 0.12 duty at new Ki=0.004 duty/tick? What happens with a new 0.08 duty bound?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999692">Conditional integration</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pid">Compare three methods on the same plant</a></p>
$english$),
 (999692, $english$
<h2>Stop integration only when it deepens saturation</h2>
<p>At maximum actuator command, more I cannot increase delivered voltage. An opposite I increment can help leave saturation. Blocking every saturated update can prevent exactly the drainage you need.</p>
<h3>The sign rule</h3>
<p>Let \(u_b\) be raw command and \(u_f\) limited command, in the same units. Proposed increment is \(\Delta I=K_Ie\Delta t\). At upper saturation, \(u_b-u_f&gt;0\): reject positive increments and allow negative ones. At lower saturation, \(u_b-u_f&lt;0\): reject negative increments and allow positive ones. Unified rejection condition:</p>
<p>\[(u_b-u_f)\Delta I&gt;0.\]</p>
<p>At equality, a candidate-command check can prevent crossing the limit in this step. For limits [0,1], raw 1.18 clips to 1: block +0.03 and allow −0.03 even if the next raw request remains above 1. At raw −0.2 with applied 0, +0.03 helps recovery.</p>
<h3>Java implementation</h3>
<div data-atlas-embed="code" data-atlas-id="2319"></div>
<h3>Compare at the correct stage</h3>
<p>Voltage compensation, boost or soft start after the observed limiter can make an intermediate comparison misleading. Compare after relevant limits and in matching units. For voltage-domain PI and final duty output, multiply duty by valid battery voltage before comparing. An inaccessible internal driver limit may require a documented approximation.</p>
<p>In simulation, keep the same target/parameters and compare time to leave saturation once the target becomes achievable. Changing other parameters at the same time no longer isolates the method.</p>
<h3>Track increment direction</h3>
<p>Raw 1.12 with maximum 1 has excess +0.12. Proposed +0.04 would give 1.16, so reject it. Proposed −0.04 gives 1.08; the actuator may still receive 1, but one third of the excess is removed. Three such steps reach 1 if other terms stay fixed.</p>
<p>At lower bound 0 and raw −0.10, +0.03 improves the request to −0.07. Implementing only the upper-bound case would mishandle a one-way motor near zero. Compare actual ΔI rather than guessing from a variable name such as <code>velocityError</code>.</p>
<h3>Choose the update order</h3>
<p>One clear order computes command with beginning-of-step I, limits it, then uses the residual to decide next-step I. At an exact boundary, this may admit one increment beyond the internal limit; the next step sees the excess. Another version checks a candidate command first. Document the order and reproduce it in tests: first-step behavior can differ.</p>
<p>The Java example receives requested/executed values without assuming a limiter implementation. For raw 11 V, battery 10 V and duty maximum 0.8, equivalent applied output is about 8 V, not 0.8 V. Test \((11-8)\Delta I&gt;0\). Log both commands before interpreting a blocked update.</p>
<p><strong>Check.</strong> With raw −0.3, ΔI=−0.05 and minimum 0, does the rule accept? Why does ΔI's sign matter, rather than only error's sign?</p>
<h3>Three iterations at the boundary</h3>
<p>For output [0,1], P+D+F=0.90 and I=0.10 give raw 1.00. Positive error proposes +0.04 each step.</p>
<table><thead><tr><th>Step</th><th>Check current command</th><th>Check candidate command</th></tr></thead><tbody>
<tr><td>1</td><td>Current excess is zero: accept, I=0.14.</td><td>Candidate 0.90+0.14=1.04 exceeds maximum: retain I=0.10.</td></tr>
<tr><td>2</td><td>Excess +0.04: reject, retain I=0.14.</td><td>Candidate still exceeds maximum: retain I=0.10.</td></tr>
<tr><td>3: reversed error, increment −0.02</td><td>Allow recovery: I=0.12.</td><td>Candidate 0.98 fits: I=0.08.</td></tr>
</tbody></table>
<p>Actuator output limiting remains active regardless of update order. The table shows I after each decision. The class accepting raw and already-limited commands matches the middle column. Known limits allow candidate testing; changing external limits require observable values from the actual command chain.</p>
<p>A large increment can cross both limits: raw −0.10 plus +1.20 becomes 1.10. The current-command sign test sees recovery from the lower limit while missing the new upper excess. With known fixed limits, a distinct partial-step variant could accept only +1.10 to reach the upper boundary. Handle long pauses and step size before relying on such rules.</p>
<p><strong>Exercise.</strong> Repeat the first two rows starting exactly at 0 with increment −0.04. What changes in row three for increment +0.02?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999690">Back-calculation</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pid">Anti-windup simulator</a></p>
$english$),
 (999693, $english$
<h2>A tag left of center gives an angular measurement</h2>
<p>On an FTC test stand, a pan mechanism can turn a camera to keep a fixed AprilTag centered. Verify detection with a stationary camera first. Choose an AprilTag pipeline and explicit target ID. Move the mount slightly and check that logged image error decreases. Sign calibration connects camera and motor conventions.</p>
<h3>What does the API provide?</h3>
<p>Configure <code>Limelight3A</code> in hardwareMap, select with <code>pipelineSwitch()</code> and start polling with <code>start()</code>. <code>getLatestResult()</code> gives the latest available result. Check null, <code>isValid()</code>, observation age and identity.</p>
<p>For multiple tags, extract the desired fiducial ID's result using the installed SDK Javadoc. General-result <code>getTx()</code> is horizontal offset in degrees for the pipeline-selected target. Do not assign it to another ID merely present in the image. Call <code>stop()</code> when the OpMode ends.</p>
<h3>Start with P that reduces error</h3>
<p>Define signed error e in radians so positive command reduces positive error. An outer P loop can request mount speed \(\omega_{ref}=K_Pe\) in rad/s. At e=10°≈0.1745 rad and \(K_P=2\,\mathrm{s^{-1}}\), request is 0.349 rad/s. For 560 ticks per mount-axis revolution after gearing, this is \(0.349\cdot560/(2\pi)\approx31.1\) TPS. Convert to the actual encoder's scale. A P producing duty directly uses different gain units and goes to normalized motor command.</p>
<p>PD can add damping if the mechanism repeatedly crosses image center. Use velocity coherent with the loop; camera-offset differentiation can amplify noise and combine camera rotation with base motion. Begin with P and inspect friction, backlash and latency. A persistent small offset also warrants checks of resolution, friction and limits.</p>
<h3>When observations become invalid</h3>
<p>Log tracking, missing-observation and mechanical-limit states. Missing ID or stale frame requests zero speed; resume after a new valid observation. Limits override tracking. Compare image error and detection-loss time for a fixed tag and a slowly moving tag.</p>
<h3>Draw the frames first</h3>
<p>Identify chassis-forward, mount angle relative to chassis and the camera's optical axis. A sideways mounting rotation means an image-centered tag can remain several degrees off the mechanical direction. A fixed camera mounting bias is a constant frame offset; changing the physical mount changes calibration.</p>
<h3>Test signs before automatic tracking</h3>
<p>With a fixed marker and, for example, an 8° offset magnitude, move the mount manually toward it. Confirm the magnitude approaches zero and note encoder direction. Establish an internal sign convention where correction reduces error. If a brief test command moves the marker farther from center, stop and check motor and measurement signs before tuning gains.</p>
<h3>Separate noise, backlash and delay</h3>
<p>If a fixed marker's offset varies from −0.4° to +0.4°, a 0.1° tolerance may reverse commands every frame. A deadband covering measured variation reduces chatter. For persistent error beyond it, inspect encoder response to small commands: friction may prevent motion. If the encoder moves but the image responds only after reversal and several degrees, investigate backlash or latency. Log offset, command, encoder angle and frame times together.</p>
<h3>Make transitions explicit</h3>
<p>Tracking uses fresh observations of the chosen ID. Detection loss uses the stand's defined zero command. At a limit, block motion deeper into it. Resume only on a new valid frame and review controller state; a derivative against a one-second-old frame mixes motion with missing-data time. Test covered tag, reappearance and replacement with another ID separately, recording state-change times and outputs.</p>
<h3>Put camera and encoder on one timeline</h3>
<p>For an open-loop measurement trial, fix a tag on a wall and rotate the camera manually. The arriving image describes capture-time orientation; the encoder now may report another angle. Adding them can make the fixed marker appear to move.</p>
<p>Use a shared angular sign convention. Let \(q_c\) be mount angle at capture, o optical mounting offset and \(e_c\) image offset converted into that convention after the sign test. On a planar stand rotating effectively about its optical center, marker bearing is:</p>
<p>\[\theta_{\mathrm{marker}}=\operatorname{wrap}(q_c+o+e_c).\]</p>
<p>Capture encoder 10°, mounting offset 2° and image offset +8° give bearing 20°. Substituting current encoder 16° instead gives 26° for the same marker. At 60°/s, 100 ms accounts for this 6° difference.</p>
<p>Keep encoder angles with host timestamps. After clock conversion, locate samples bracketing capture. Over a short nearly uniform rotation, interpolate along the shortest angular arc. Samples 9° at 0.98 s and 11° at 1.02 s give 10° at 1.00 s. If capture is outside history, mark the pair unaligned.</p>
<p>With estimated latency, repeat at two speeds and both directions to see whether residual sign follows rotation. Optical-center translation while panning can also change bearing, especially near the tag.</p>
<p><strong>Exercise.</strong> For \(q_c=16^\circ\), \(q_{\mathrm{now}}=10^\circ\), \(o=2^\circ\), \(e_c=2^\circ\), what bearing follows from aligned observations? What does using the current encoder give?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999553">Latency in a complementary filter</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=complementary-heading-delay">Compare stale and transported observations</a></p>
<p><strong>Check.</strong> What happens when an incorrect sign makes error grow? Why are two frames with the same timestamp not two observations?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999694">Frame latency</a> · <a href="https://ftcprogrammingatlas.com/node/999488">Internal velocity control</a> · <a href="https://ftcprogrammingatlas.com/node/999503">AprilTag geometry</a></p>
$english$)

) as translated(id,content)
on conflict (project_id,entity_type,entity_id,field_name,language) do nothing;
with labels(kind,id,node_id,title,copy) as (values
 ('snippet',2317,999690,$english$Back-calculation integrator in command units$english$,$english$JAVA MODEL — call after calculating raw and effective commands. Reset when entering an independent operating regime. Locally compiled and executed; no robot validation.$english$),
 ('snippet',2318,999691,$english$Integral contribution clamping in actuator units$english$,$english$JAVA MODEL — accepts integral contribution, Ki·e·dt increment and I bounds. Validate dt in the calling loop. Locally tested; no robot validation.$english$),
 ('snippet',2319,999692,$english$Java conditional integration rule$english$,$english$JAVA MODEL — accepts raw and executed commands in matching units. Calculate I increments only for valid samples and accepted dt. Locally tested; no robot validation.$english$)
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

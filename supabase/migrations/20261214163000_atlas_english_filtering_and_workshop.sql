-- English localization for camera latency, EMA, matrix Kalman, workshop tools and measurement.
begin;
do $validate_sources$
begin
 if exists (
  select 1 from (values
   (999694, '14d75cae6a3e79e6e6eb56011674d6ae'),
   (999695, 'bcccd387bf5ae78c68551425e99a4d27'),
   (999696, '6060301729e534a966672426809ec8a2'),
   (999707, 'cffa89d882c6834dcbb7177146c1337f'),
   (999708, '0c600e7010e8d054a2ad280d3040869d')
  ) as expected(id,hash)
  left join public.atlas_nodes n on n.project_id='ftc-main' and n.id=expected.id
  where md5(n.content) is distinct from expected.hash
 ) then raise exception 'A Romanian source in the filtering and workshop cohort has changed';
 end if;
end
$validate_sources$;
insert into public.atlas_translations
 (project_id,entity_type,entity_id,field_name,language,value,content_format)
select 'ftc-main','node',translated.id,'content','en',translated.content,'html'
from (values
 (999694, $english$
<h2>The camera shows where the marker was tens of milliseconds ago</h2>
<p>At 90°/s, a pan mechanism turns 5.4° in 60 ms. A tag centered in an old frame may be off-center now. Reading the latest result at 100 Hz does not make the camera produce 100 frames/s.</p>
<h3>Record each value's time and frame</h3>
<p>Keep separate columns for Java loop time, frame identifier/capture timestamp and reported latency components. Consult the installed version's Javadoc for meaning and clock domain. Camera-local timestamps and Control Hub <code>System.nanoTime()</code> have different origins; direct subtraction does not give age. Use a measured clock offset or reconstruct an approximate local event time from reception and known delays. Avoid subtracting the same latency stage twice.</p>
<p>If capture-time relative angle was +8° and the mount subsequently turned +5.4° toward the fixed tag, with no translation, current error is approximately +2.6°. For a moving base, first transform the observation from camera to base using capture-time pan angle and camera extrinsics. A field position additionally requires the base-to-field transform at that time. A panning camera has angle-dependent extrinsics.</p>
<h3>Start with extrapolation, then a model-based filter</h3>
<p>First use encoder velocity to extrapolate, comparing raw and transported error on one log. An angle–velocity state model can also estimate relative tag velocity. Kalman predicts between frames and corrects only on distinct observations, with measurement variance reflecting detection quality. Estimates derived from shared data may have correlated errors: two estimates using the same IMU are not independent observations.</p>
<p>After a brief detection loss, prediction can remain useful for telemetry while uncertainty grows. Keep the physical motion decision separate from displaying an estimate. Replay missing frames and known-speed rotations, comparing RMS and maximum error. Constant-velocity prediction can fail during abrupt reversals, especially through long gaps.</p>
<h3>Four moments in a frame's life</h3>
<p>The camera captures, the pipeline processes, the result reaches the Hub, and Java consumes it. On a hypothetical common timeline: capture at 1.000 s, arrival at 1.045 s, consumption at 1.060 s. At 90°/s, the 15 ms since reception means 1.35°; age since capture means 5.4°. A newly received result can describe an older image.</p>
<p>FTC SDK 11.0.0 <code>LLResult</code> exposes Hub timestamp, staleness and latency methods. Read their meanings and verify logged intervals before combining values.</p>
<p><a href="https://javadoc.io/static/org.firstinspires.ftc/Hardware/11.0.0/com/qualcomm/hardware/limelightvision/LLResult.html">FTC SDK 11.0.0 · LLResult Javadoc</a></p>
<h3>Interpolate pan angle at capture</h3>
<p>Encoder samples 20° at 0.98 s and 24° at 1.02 s bracket capture at 1.00 s. Nearly uniform motion gives 22°. With image offset +8° and zero mounting offset, capture-time base-frame bearing is 30°. If the mount is now at 27° and the base stayed fixed, transported error is +3°. Current-speed extrapolation can differ if the mount accelerated.</p>
<h3>When is one subtraction enough?</h3>
<p>An additional 10° chassis rotation changes base-frame bearing by another 10° even for a field-fixed marker. Translation changes bearing and range too. Subtracting mount motion alone assumes a stationary base. For general motion, transform at capture and reproject with current pose. Use shortest-arc angular differences: +179° and −179° are 2° apart, although ordinary subtraction has magnitude 358°.</p>
<h3>A delayed frame can help once</h3>
<p>For a 50 Hz estimator and 10 Hz camera, one result may persist across several loop iterations. Predict as time advances, but correct only once per new observation. Equal angles can belong to distinct frames; use reliable frame identity/capture markers and document source-reset handling.</p>
<table><thead><tr><th>Logged situation</th><th>Estimator action</th></tr></thead><tbody>
<tr><td>New frame, capture inside retained history</td><td>Correct state/covariance at capture, then replay evolution to now.</td></tr>
<tr><td>The same frame is read again</td><td>Predict only; its information has already been used.</td></tr>
<tr><td>New frame older than retained history</td><td>Mark too old for this history-based method.</td></tr>
<tr><td>Frame older than a corrected one but still in history</td><td>Insert chronologically and reprocess later events if supported; otherwise log rejection under the declared policy.</td></tr>
</tbody></table>
<p>At 45°/s, a frame captured 80 ms ago is separated by 3.6° of rotation. Treating it as current mixes estimator error with intervening motion. The lab compares filters using the same frames/model, differing in correction time.</p>
<p><strong>Exercise.</strong> After reconnection, frame numbering restarts. What session information distinguishes new frames from old duplicates?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=kalman-camera">Compare filter errors</a> · <a href="https://ftcprogrammingatlas.com/node/999555">Replay a trajectory in an EKF</a></p>
<p><a href="https://docs.wpilib.org/en/latest/docs/software/advanced-controls/state-space/state-space-pose-estimators.html">WPILib · pose fusion and latency compensation</a></p>
<h3>Compare methods on one replay</h3>
<p>Record one series of frames, timestamps and mount angles. Compare latest-observation hold, encoder-history transport and model estimation. At near-constant speed, look for systematic latency error; at reversals/gaps, inspect maximum error and rejected-frame counts. Use synchronized reference measurements or simulator ground truth. Reusing the same delayed value as prediction and reference hides the issue.</p>
<p><strong>Check.</strong> At 180°/s over 30 ms, what angle is traveled? How do repeated uses of one frame appear in a log?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999696">Two-state estimator mathematics</a> · <a href="https://ftcprogrammingatlas.com/node/999556">Latency and gating in fusion</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=kalman-camera">Simulate latency and missing observations</a></p>
$english$),
 (999695, $english$
<h2>Do seven samples always span the same duration?</h2>
<p>Seven samples span 60 ms at 10 ms spacing and 300 ms at 50 ms spacing, measured between first and last. With jitter, a sample-count window stretches and contracts. To specify response speed in seconds, choose a time constant.</p>
<h3>Derive the coefficient</h3>
<p>Use \(T\dot y_f+y_f=y\), with T in seconds and matching signal units. Treat y as constant during a step. Then \(e_f=y_f-y\) obeys \(\dot e_f=-e_f/T\), retaining fraction \(e^{-\Delta t/T}\). Thus \(y_f\leftarrow y_f+\alpha(y-y_f)\), where \(\alpha=1-e^{-\Delta t/T}\). From a reference coefficient instead, new memory fraction is \((1-\alpha_{ref})^{\Delta t/\Delta t_{ref}}\).</p>
<p>For T=0.1 s, 10 and 30 ms give α≈0.095 and 0.259. With input 100 constant over the full 40 ms and initial zero, the two updates give about 32.97, equal to one 40 ms update under the same assumption. On the robot, use sample timestamps to define the represented interval and handle missing samples/runtime pauses separately.</p>
<h3>Java time-based EMA</h3>
<div data-atlas-embed="code" data-atlas-id="2320"></div>
<h3>Which frequencies pass?</h3>
<p>Laplace with zero initial state gives \(H(s)=1/(Ts+1)\). For angular frequency ω, gain magnitude is \(1/\sqrt{1+(T\omega)^2}\). At \(\omega=1/T\), amplitude is \(1/\sqrt2\) of input and \(f_c=1/(2\pi T)\). Higher frequencies are attenuated and phase lags. This continuous model guides T selection; discretization and sampling constrain what appears in data, especially near Nyquist.</p>
<p>In flywheel logs, identify load events independently. Measure dip amplitude and filter delay against raw samples, checking that useful events remain visible alongside noise reduction. Isolated outliers may favor a median filter; clean raw measurements provide the fastest response.</p>
<h3>The same 100 ms with different update counts</h3>
<p>Start at zero with input 100 and T=0.10 s. Ten 10 ms steps and two 50 ms steps both give \(100(1-e^{-1})\approx63.2\). After one time constant, about 63% of the initial gap is covered. After five, less than 1% remains for constant input.</p>
<p>With fixed α=0.1 per iteration, ten steps give approximately 65.1 while two give only 19. The same parameter responds much more slowly in seconds when calls are less frequent. Read 1−α as surviving error fraction per update. Dynamic α multiplies those fractions so the exponent contains total elapsed time.</p>
<h3>Read a frequency plot at two points</h3>
<p>For T=0.10 s, cutoff is about 1.59 Hz. A 100-amplitude sinusoid there has steady-state amplitude about 71 in the continuous model. At roughly 15.9 Hz, gain is \(1/\sqrt{101}\approx0.10\). Useful motion in the noise band is attenuated too; a minimum can appear later or shallower and affect threshold detection.</p>
<p>Use time between samples actually admitted to the filter. Updating five times on one camera frame at 100 Hz differs from filtering distinct 20 Hz frames. Begin with T short enough to preserve the event, then compare amplitude/delay under matched conditions. Use the jitter simulator and change one parameter at a time.</p>
<h3>Where the formula ends and the sensor contract begins</h3>
<p><code>TimeBasedEma</code>'s first call initializes state, including dt=0. Afterwards zero/negative dt is an error, and NaN/infinity are rejected. A long interval is mathematically valid only if the declared input can represent the whole interval as constant. A communication gap may violate that assumption. For READY or control, use linked <code>VelocityEma</code>, which distinguishes fresh, duplicate, stale and invalid samples.</p>
<p><strong>Check.</strong> What happens to α when dt doubles? Why cannot a low-pass filter after sampling recover an aliased signal?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999522">FTC EMA and the freshness contract</a></p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=formulas&amp;entry=ema">EMA formula reference</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=filters">Compare SMA, EMA and median</a></p>
$english$),
 (999696, $english$
<h2>Estimate what the sensor does not measure directly</h2>
<p>A camera occasionally measures an angle. Between images, an angular-velocity estimate propagates it. Observations at different times can also indirectly correct velocity; covariance provides the connection.</p>
<h3>State and two noise types</h3>
<p>State \(x=(\theta,\omega)^T\) contains radians and rad/s. Approximately constant velocity over Δt gives \(A=\begin{bmatrix}1&amp;\Delta t\\0&amp;1\end{bmatrix}\). Known angular acceleration held through the step uses \(B=(\Delta t^2/2,\Delta t)^T\). Camera measures angle only, so \(C=[1\ \ 0]\).</p>
<p>The 2×2 covariance P has error variances on its diagonal and angle–velocity covariance off-diagonal. Q models uncertainty added by dynamics per step. Measurement covariance R is 1×1 here, in rad².</p>
<h3>Where do the relations come from?</h3>
<p>Apply A and B to the state estimate. Known input cancels from error propagation. Taking the expected outer product gives \(P^-=APA^T+Q\) for process noise uncorrelated with previous error:</p>
<p>\[\begin{aligned}\hat x^-&amp;=A\hat x+Bu\\P^-&amp;=APA^T+Q\\\nu&amp;=z-C\hat x^-\\S&amp;=CP^-C^T+R.\end{aligned}\]</p>
<p>Innovation ν is the discrepancy observable by the sensor. Corrected error \((I-KC)e^- - Kv\), with measurement noise v, has covariance equal to the sum of those terms' covariances for uncorrelated errors. Minimizing its trace gives \(KS=P^-C^T\). Solve a linear system in S, using Cholesky when appropriate, rather than forming an inverse in general. One scalar measurement reduces to division.</p>
<p>\[\begin{aligned}K&amp;=P^-C^TS^{-1}\\\hat x^+&amp;=\hat x^-+K\nu.\end{aligned}\]</p>
<p>At the optimal gain in exact arithmetic, simplified \(P^+=(I-KC)P^-\) equals Joseph form, which explicitly retains the sum of two covariances:</p>
<p>\[P^+=(I-KC)P^-(I-KC)^T+KRK^T.\]</p>
<h3>A small numerical example</h3>
<p>Take P⁻ rows (0.04,0.02), (0.02,0.09), each entry in its corresponding units. With R=0.01 rad², S=0.05 rad² and K=(0.8,0.4 s⁻¹). Innovation 0.10 rad adds 0.08 rad to angle and 0.04 rad/s to velocity. Nonzero covariance lets the camera influence velocity.</p>
<p>Without a new observation, retain prediction and P⁻. For delayed-frame replay, correct at capture and repeat subsequent predictions. Periodic angles need shortest-arc innovations and consistent conventions.</p>
<h3>How can angle observations reveal velocity?</h3>
<p>Frames at 10° and 14°, separated by 0.1 s, suggest 40°/s if precise. Even 1° error per frame strongly affects that difference, especially at shorter intervals. Kalman keeps velocity explicitly and uses it to predict angle, correcting both according to their correlated uncertainties.</p>
<p>Prediction itself creates the correlation. At Δt=0.1 s, start with diagonal P₁₁=0.04 rad² and P₂₂=0.09 rad²/s², ignoring Q only for this calculation. Predicted angle error contains Δt times velocity error, giving \(P^-_{11}=0.04+0.1^2\cdot0.09=0.0409\) and \(P^-_{12}=0.1\cdot0.09=0.009\). An overly high predicted velocity also pushes predicted angle high.</p>
<h3>A complete observation update</h3>
<p>Initial angle 0.20 rad and velocity 0.50 rad/s predict 0.25 rad and 0.50 rad/s after 0.1 s. Camera reading 0.30 rad gives innovation +0.05 rad. With R=0.01, S=0.0509; gains are \(0.0409/0.0509\approx0.804\) and \(0.009/0.0509\approx0.177\,\mathrm{s^{-1}}\). Updated state is approximately 0.290 rad and 0.509 rad/s. Angle variance becomes approximately \((1-0.804)0.0409=0.0080\,\mathrm{rad}^2\). The same observation produces differently dimensioned corrections.</p>
<h3>Connection to a fixed-gain observer</h3>
<p>A State Space observer and Kalman both use measurement minus predicted output. The observer chooses gain through error poles \(A_d-LC\); this Kalman update computes \(K_k\) from estimated covariance and measurement noise at observation time.</p>
<p>Order matters. Correction at k based on \(y_k-C\hat x_{k|k-1}\) contributes \(A_dK_k(y_k-C\hat x_{k|k-1})\) to the next prediction. Under the one-equation next-prediction observer convention, equivalent gain is \(L=A_dK_k\) for that step. Compare gains at matching calculation stages.</p>
<p><strong>Exercise.</strong> If a lift's current-state correction adds 0.02 m and 0.10 m/s, how much does it change predicted position another 0.1 s later?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999557">Derive the fixed-gain observer</a></p>
<h3>Build Q from unknown acceleration</h3>
<p>An unmodeled acceleration between frames affects angle and velocity together. Let zero-mean acceleration deviation \(w_k\) have variance \(\sigma_a^2\), constant within a step and independent between steps. Over duration h, deviations are \((h^2/2)w_k\) in angle and hwₖ in velocity. Taking the expected outer product yields:</p>
<p>\[Q=\sigma_a^2\begin{bmatrix}h^4/4&amp;h^3/2\\h^3/2&amp;h^2\end{bmatrix}.\]</p>
<p>For h=0.1 s and σₐ=0.8 rad/s², added angle variance is 0.000016 rad², covariance 0.00032 rad²/s and velocity variance 0.0064 rad²/s². Doubling h under that assumption multiplies them by 16, 8 and 4. Integrated continuous white noise uses another formula; choose the noise model before rescaling Q with time.</p>
<p><strong>Exercise.</strong> At fixed h, what happens to Q if acceleration standard deviation halves? What fixed-angle experiment could estimate R in rad²?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999554">Estimate R from a fixed reference</a></p>
<h3>When do Q, R and P grow?</h3>
<p>Q represents motion unexplained between frames: frequently changing speed needs more freedom than a constant-velocity model. R describes camera variability; a stationary tag's angle variance gives a starting estimate in matching units. A single R approximates distance-dependent noise. P is current estimation uncertainty, propagated by prediction and augmented by Q; valid frames can reduce informed directions.</p>
<p>Hold motion fixed and vary missing-frame duration in the lab. Watch angle variance grow and prediction depart from truth during reversals. Small P does not guarantee small physical error under bias, repeated-frame reuse or falsely independent shared sensor data.</p>
<p><strong>Check.</strong> What is velocity gain if angle–velocity covariance is zero? Why must a faster loop not correct five times with one camera frame?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999555">Extend to EKF</a> · <a href="https://ftcprogrammingatlas.com/node/999694">Timestamp and extrapolation</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=kalman">Scalar Kalman lab</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=kalman-camera">Angle–velocity lab</a></p>
$english$),
 (999707, $english$
<h2>The FTC workshop — choose tools by operation</h2>
<p>Start on a practice assembly: identify two threads, measure a plate, join two profiles and diagnose a loose connection. Learn who owns the tools, where nonconforming parts go and how a robot is handed over. Before intervention, stop the robot, disconnect power and support moving assemblies. Springs, tensioned belts and a raised lift can retain energy after power-off.</p>
<table><thead><tr><th>Operation</th><th>Tools and purpose</th><th>FTC example</th></tr></thead><tbody>
<tr><td>Layout and measurement</td><td>Fine marker, steel rule, square, tape measure, caliper and thread gauges. A center punch marks a future hole in suitable material.</td><td>Check whether two brackets' holes have the same edge offset.</td></tr>
<tr><td>Assembly</td><td>Straight hex keys, long hex bits, open-end/socket wrenches, small ratchet and suitable retaining-ring pliers.</td><td>Hold the rear nut with a socket while turning the screw. Confirm full bit engagement in recessed heads.</td></tr>
<tr><td>Workholding</td><td>Bench vise, sheet clamps and soft jaws.</td><td>Secure profile before cutting; support thin plate so the vise does not bend it.</td></tr>
<tr><td>Cutting and finishing</td><td>Metal saw, handled file, deburring tool, abrasive paper and chip brush.</td><td>Finish a shortened profile's edge so it cannot cut cable insulation.</td></tr>
<tr><td>Drilling and threading</td><td>Drill, material-appropriate bits, tap/holder, workholding and a drill press where available.</td><td>Clearance and tapping holes need different diameters, selected from the thread and fit tables.</td></tr>
</tbody></table>
<h3>Electric screwdriver, drill and impact driver</h3>
<p>A manual screwdriver gives useful feedback when a thread first engages. An electric driver saves time on repeated long screws. Start the first turns by hand, then use low speed and a low clutch setting for rundown where available. Finish tightening according to assembly specifications. Clutch numbers are settings, not universal N·m values; actual torque depends on tool and operating conditions. A drill is heavier and can apply substantially more torque. An impact driver delivers impulses that can quickly damage small screws or aluminum threads.</p>
<p><strong>Three causes of “spinning without tightening”.</strong> Clicking with a stopped bit may be the clutch releasing. A turning bit with a stationary screw suggests wrong bit size or damaged recess. A screw turning without bringing parts together may have a rotating nut or stripped thread. Stop and diagnose manually before increasing the setting.</p>
<h3>A demonstration bench-tool budget</h3>
<p><strong>Historical source snapshot: Romanian listings checked December 5, 2026.</strong> Prices below reproduce that snapshot for one item each, excluding shipping; they are not newly checked offers. Store and availability can differ. The mentor selects protective equipment suited to the operation and product markings. Secure workpieces, tie back hair and keep gloves, jewelry and loose clothing away from rotating machinery. Use machinery only after training under workshop procedures.</p>
<table><thead><tr><th>Product</th><th>Snapshot price</th><th>Selection context</th></tr></thead><tbody>
<tr><td><a href="https://www.dedeman.ro/ro/set-7-chei-hexagonale-dupu-4210-1-5-8-mm/p/7014403">Dupu 4210 hex-key set</a></td><td>19.99 lei</td><td>A basic set; compare included sizes with the kit, especially imperial screws.</td></tr>
<tr><td><a href="https://www.dedeman.ro/ro/subler-mecanic-lumytools-lt15110-inox-scala-0-150-mm-precizie-0-02-mm/-m/p/7003719">Lumytools LT15110 mechanical caliper, 150 mm</a></td><td>74.90 lei</td><td>Outside, inside and depth measurement. Alternative: <a href="https://www.dedeman.ro/ro/subler-digital-lumytools-lt15240-inox-scala-0-150-mm-precizie-0-02-mm/-m/p/7005003">LT15240 digital</a>, listed at 161 lei.</td></tr>
<tr><td><a href="https://www.dedeman.ro/ro/ochelari-de-protectie-easy-touch-policarbonat-incolor/p/1074558">Easy Touch protective glasses</a></td><td>8.66 lei</td><td>Per-person price reference; confirm declared protection against the actual hazard.</td></tr>
<tr><td><a href="https://www.dedeman.ro/ro/pila-pentru-metal-plata-semifina-mob-0900200201-200-mm/p/7004417">MOB flat file, 200 mm</a></td><td>28.60 lei</td><td>Edges and finishing; check whether a separate handle is needed.</td></tr>
<tr><td><a href="https://www.dedeman.ro/ro/minifierastrau-pentru-taiere-universala-pilana-hh-01-300-mm/p/1051350">Pilana HH-01 mini saw</a></td><td>17.01 lei</td><td>Occasional cuts; frequent work needs an appropriate rigid frame, blade and access.</td></tr>
<tr><td><a href="https://www.dedeman.ro/ro/menghina-de-banc-holzer-109/1289-100-mm/p/1074762">Holzer 109/1289 bench vise, 100 mm</a></td><td>144.99 lei</td><td>If the bench lacks one; inspect mounting and jaw protection.</td></tr>
<tr><td><a href="https://www.dedeman.ro/ro/surubelnita-electrica-skil-sd1e2714vl-cu-1-acumulator-4-v-mandrina-hexagon-1/4-240-rpm-cu-accesorii/p/1117199">SKIL SD1E2714VL electric screwdriver</a></td><td>124.90 lei</td><td>Optional for repeated assembly. Its 1/4″ holder describes bit shank, not the screw's required tip.</td></tr>
</tbody></table>
<p>The first five references total <strong>149.16 lei</strong>; adding the vise gives <strong>294.15 lei</strong>, and the electric screwdriver gives <strong>419.05 lei</strong>. This demonstration basket serves one bench and includes one pair of glasses. A real budget also depends on student count, existing equipment, handles, bits, fixtures and consumables. Borrow rarely needed tools from the school workshop first; duplicate frequently used hex keys and sockets.</p>
<p><a href="https://gm0.org/en/latest/docs/hardware-components/tools-list.html">Game Manual 0 · tool list</a> · <a href="https://www.osha.gov/etools/woodworking/production/machines-tools/drill-press">OSHA · drill-press work</a> · <a href="https://ftcprogrammingatlas.com/node/999708">Continue with part measurement</a></p>
<h3>Gallery and demonstrations</h3>
<div data-atlas-embed="media" data-atlas-id="447"></div>
<div data-atlas-embed="media" data-atlas-id="448"></div>
<h3>First lab: prepare the bench and kit</h3>
<p>Use a short profile, two joining plates, kit screws, two nuts and a spacer. Build a corner that returns to the desired angle after disassembly/reassembly. Arrange a parts tray, clean measuring area and clear working edge. One student operates; another follows instructions, records measurements and can call a stop. Swap roles for the second build. Learn repeatable handover before optimizing speed.</p>
<p>On the robot, perform a normal stop, then disconnect under the workshop procedure. Separately identify where parts could fall, arms could return and tension remains. Support assemblies stably with suitable supports and clear access. A turret's hazard area includes the interface between rotating and fixed structure. A lift includes upper stages, cord and counterweight. A newcomer should identify these locations before receiving a tool.</p>
<h3>What belongs in each drawer?</h3>
<ul>
<li><strong>Frequent assembly:</strong> straight hex ends for tightening, ball ends for angled access within manufacturer limits, short/deep sockets, extensions, small ratchet, ring wrenches, suitable bits and a precision handle. Deep sockets reach nuts on protruding screws; a ring wrench can fit where a socket's outer diameter hits plate.</li>
<li><strong>Workholding:</strong> securely mounted vise, soft jaws, positioning clamps, screw clamps for controlled holding, parallel supports and protective material. Ensure rigidity, full tool-path clearance and support for the piece being separated.</li>
<li><strong>Layout/inspection:</strong> machinist's square, steel rule, tape measure, caliper, suitable micrometer, feeler gauges, metric/imperial pitch gauges, light and removable marker. Backlighting a square can reveal a gap, followed by a measurement method suited to the tolerance.</li>
<li><strong>Drilling/finishing:</strong> bits matched to material/diameter, supported depth stops where applicable, deburrer, handled flat/round files, chip brush, taps and holder. Include deburring when commissioning workshop work: a rough edge can hide beneath a cable tie.</li>
<li><strong>Cables/maintenance:</strong> wire stripper, crimper with connector-specific dies, flush cable-tie cutter, labels and terminal boxes. Separate consumables from mechanical stock and follow connector documentation. Retaining-ring pliers and cable-tie cutters serve different jobs.</li>
<li><strong>Special checks:</strong> a suitable low-range torque wrench when specifications and instrument verification are available; a dial indicator on a rigid stand for rotating variation; a dedicated puller when geometry permits. Borrow and obtain training before adopting these tools routinely.</li>
</ul>
<h3>Check access before ordering a tool</h3>
<p>For a screw inside a profile, prepare the robot for intervention and measure axial clearance with a straight tool. Sketch the handle's swept circle. Can it rotate through 60°, or only 10°? If a crossmember blocks the handle, consider axial bit access or revising screw orientation. For an inaccessible nut, compare captive nuts, a verified threaded plate and an access hole. Visibility alone does not establish serviceability.</p>
<p>During initial turns, the head should remain aligned, the tool fully seated and the screw easy to start by hand. With an electric driver check direction, finger pinch points and bit travel. Stop powered rundown near seating. Practice distinguishing clutch release, bit cam-out and a nut turning with the screw: similar sounds can signal different corrective actions.</p>
<h3>A guided one-hour workshop</h3>
<ol>
<li><strong>Preparation — ten minutes.</strong> Sort by function and label clean, inspection and discard areas. Photograph tools in use order. Find specifications for two actual screw sizes and show the difference between tip size and holder shank size.</li>
<li><strong>Dry assembly — ten minutes.</strong> Position profiles and plate. Start every screw by hand. Place the square and identify whether its reference face touches a channel or plate edge. Annotate nut-holding location and hex-key approach.</li>
<li><strong>Controlled assembly — fifteen minutes.</strong> Draw fasteners down gradually while keeping the square seated. Use the approved tightening procedure. Measure edge location, photograph check order, then disassemble. Retain the data as the second operator's reference.</li>
<li><strong>Repeat — fifteen minutes.</strong> Swap roles. Follow written instructions and record time. Explain any tool substitution by access advantage. Compare final geometry and record extra supports or clamp changes needed.</li>
<li><strong>Handover — ten minutes.</strong> Clean tools and return sizes to their locations. Record missing/worn items and isolate suspect parts. Prepare a small repeat-assembly kit with the two most-used keys, tray and your corner drawing so a third student can repeat it.</li>
</ol>
<h3>Pit kit versus bench equipment</h3>
<p>Build a pit kit around approved event operations. Start with three real repairs: accessible bracket tightening, wheel replacement and spacer replacement. Label each operation's tools, fasteners and spares. Rehearse without guessing what is missing and check event rules first. If replacing one part requires removing three assemblies, record that dependency in design review and replacement instructions.</p>
<p>Track consumable availability and tool condition. A seven-key set may contain only one size used daily, so a second full set provides just one spare of that size. For two benches, individual critical sizes may supplement a shared full set. Reuse finished-edge offcuts for practice; use known parts for tested joints and mark damaged threads.</p>
<h3>Five workshop symptoms</h3>
<ul>
<li>A bit barely enters a marked head: inspect debris, exact size and axial access. Forcing a near-size tool can round the recess and create an extraction task.</li>
<li>A profile moves under force: stop and revise support. Mark clamp position and tool path. Appropriate supports reduce twisting and make possible movement more predictable.</li>
<li>A caliper gives three values: clean the work area, check burrs and realign. If variation persists at the same locations, describe its distribution before averaging.</li>
<li>Shared tools leave multiple assemblies open: use revision-labeled trays, complete an operation, then hand over tool and assembly together.</li>
<li>Protection or access prevents positioning: ask the mentor for suitable workholding/method. Beginners can use pre-prepared parts instead of performing the machine operation.</li>
</ul>
<p><strong>Individual check.</strong> Explain ball-end access versus straight-end final engagement. Draw two tool approaches with robot clearances. Select three consumables from counted upcoming operations. During handover, have your partner read instructions and point to the stop condition if the workpiece moves. Revise until both identify the same location and tool.</p>
<h3>Sources and working references</h3>
<ul><li><a href="https://gm0.org/en/latest/docs/hardware-components/tools-list.html">Game Manual 0 · tool inventory</a></li><li><a href="https://www.osha.gov/etools/woodworking/production/machines-tools/drill-press">OSHA · drill press</a></li><li><a href="https://commons.wikimedia.org/wiki/File:Repair_tool_kit.jpg">Drill, wrench and plier kit · Wilfredor</a></li><li><a href="https://commons.wikimedia.org/wiki/File:Bench_Vice.jpg">Bench vise · SamuelDutta</a></li></ul>
<h4>Image attribution</h4>
<ul><li><a href="https://commons.wikimedia.org/wiki/File:Repair_tool_kit.jpg">Tool kit · Wilfredor</a> · <a href="https://creativecommons.org/licenses/by-sa/4.0/">CC BY-SA 4.0 license</a>.</li><li><a href="https://commons.wikimedia.org/wiki/File:Bench_Vice.jpg">Bench vise · SamuelDutta</a> · <a href="https://creativecommons.org/licenses/by-sa/4.0/">CC BY-SA 4.0 license</a>.</li></ul>
<h3>Hex keys, bits, wrenches and saws: selecting from the kit</h3>
<table><thead><tr><th>Tool</th><th>Variants and use</th><th>Check first</th></tr></thead><tbody>
<tr><td>L-shaped Allen key</td><td>The long end reaches channels; engaging the short end makes the long arm a lever. Straight ends engage through the recess; ball ends permit angled access within specified limits.</td><td>Recess type, clearance and engagement depth. Tighten with suitable full engagement and the assembly specification.</td></tr>
<tr><td>T-handle, screwdriver handle, 1/4″ bit</td><td>T-handles help repetitive turning; precision handles help small screws. Short/long bits and extensions change access. Holders may use magnets, balls, clips or friction; some tips retain steel screws.</td><td>A 1/4″ size often describes the shank, while the tip is metric/imperial as required. Magnets depend on material and can collect chips.</td></tr>
<tr><td>Metric and SAE hex keys</td><td>Keep kits separate. Common metric examples: 1.5, 2, 2.5, 3, 4 mm. Imperial examples: 1/16″=1.5875 mm, 3/32″=2.38125 mm, 7/64″=2.778125 mm, 1/8″=3.175 mm.</td><td>Near sizes can mislead. Use screw specifications. An ISO 4762 M3 socket-head screw typically uses 2.5 mm; an ISO 7380 M3 button head typically uses 2 mm. Exact head/product matters.</td></tr>
<tr><td>Adjustable, open-end, ring and combination wrench</td><td>Adjustable versions vary in jaw length, opening and head thickness. Open-end approaches sideways; ring surrounds the nut; combination offers both. Serrated pipe wrenches have another purpose and can mark parts.</td><td>Use the exact opening for small nuts/repeated tightening and contact opposing flat faces.</td></tr>
<tr><td>Ratchets and sockets</td><td>1/4″ drives suit many small jobs; 3/8″ and 1/2″ cover other ranges. Options include stubby/flex-head/fine-tooth ratchets, ratcheting screwdrivers/ring spanners and calibrated torque handles. Sockets may be deep/shallow and six-/twelve-point.</td><td>Square-drive size differs from socket opening. Check tool range, swing angle and nut recess.</td></tr>
<tr><td>Screwdrivers and recesses</td><td>Slotted, Phillips PH, Pozidriv PZ, specified JIS, Torx T, security Torx, Robertson square and internal hex. Round/button/countersunk describes head shape; recess identifies the driving tool.</td><td>Record exact tip designation, such as PH1 or T10. Similar cross-shaped tips require matching standard and full seating.</td></tr>
<tr><td>Drill, drill press and bits</td><td>Material-specific twist bits, suitable sheet-metal step drills, countersinks for compatible heads and reamers for precise finishing. Wood, metal and masonry geometries differ; read diameter and specifications.</td><td>Secure work with the appropriate fixture. Keep hands, gloves and loose clothing clear of rotation. Workshop procedures set protection and operating parameters.</td></tr>
<tr><td>Abrasives, files and deburrers</td><td>Within the same grading system P80/P120 remove more material than P220. A block supports flat sanding. Flat/round files suit different contours; deburrers remove sharp edges.</td><td>Protect electronics from dust/chips. Use material-appropriate capture/cleaning and verify final dimensions.</td></tr>
<tr><td>Other service tools</td><td>Suitable metal saw/blade, soft-jaw vise, internal/external circlip pliers, long-nose pliers, flush tie cutters, tap/handle, pitch gauge, square and witness marker.</td><td>Record operation and part. General-purpose pliers on a small screw recess can damage both part and finish.</td></tr>
</tbody></table>
<p><strong>Inventory trial.</strong> Lay out ten known screws with socket, button or countersunk heads and different recesses. Record diameter/pitch, nominal length, head, bit, nut tool, application and source. Identify an SAE key without forcing it into a robot fastener. For an unknown recess, begin with light, magnification and an identical test part.</p>
<h4>Reference images</h4>
<div data-atlas-embed="media" data-atlas-id="497"></div>
<div data-atlas-embed="media" data-atlas-id="498"></div>
<h4>Documentation and related lessons</h4>
<ul><li><a href="https://gm0.org/en/latest/docs/hardware-components/tools-list.html">Game Manual 0 · tools</a></li><li><a href="https://www.osha.gov/etools/woodworking/production/machines-tools/drill-press">OSHA · drill press</a></li><li><a href="https://commons.wikimedia.org/wiki/File:Alan_Key.jpg">L-shaped hex key image source</a></li><li><a href="https://commons.wikimedia.org/wiki/File:Tap_and_T-wrench.jpg">Tap and T-handle image source</a></li><li><a href="https://ftcprogrammingatlas.com/node/999709">Screws, nuts, washers and tightening</a></li><li><a href="https://ftcprogrammingatlas.com/node/999477">FTC sensors</a></li></ul>
<h3>Further workshops</h3><ul><li><a href="https://ftcprogrammingatlas.com/node/999726">Cable ties, adhesives and the robot cart</a></li></ul>
<h3>Mechanical inventory and pit stock</h3>
<p>Separate installed robot parts from available stock. Count mounted/reserved items, usable spares, repair items and borrowed tools. Record family, size, SKU, quantity, box, owner and minimum stock. M3×10 and M3×12 need distinct rows. Add interfaces/profiles for bearings, belts and hubs, and mark items unavailable pending inspection.</p>
<p>For 20 screws, eight installed and twelve boxed, twelve are free if all are usable. Two nonconforming screws reduce usable stock to ten; remove damaged items from assembly stock. Keep a short pit-spare list with locations. Recount after competition and hand the replenishment list to the next owner.</p>
<p><a href="https://ftcprogrammingatlas.com/downloads/competition/inventar-mecanica.csv">Download the mechanical inventory CSV template</a>.</p>
$english$),
 (999708, $english$
<h2>Calipers and measurements that become CAD geometry</h2>
<p>A caliper measures external dimensions, internal dimensions, steps and depths. Large jaws serve outside measurements, small jaws serve inside measurements, and the extending rod measures depth. A rule is useful for profile length; calipers distinguish a 6 mm shaft from 1/4″, or 6.35 mm. When tolerance demands exceed a caliper's capability, choose a suitable micrometer or gauge.</p>
<ol><li>Clean contact surfaces, close jaws gently and check zero. Confirm millimeters on a digital instrument.</li><li>Select the right contacts and align with the dimension. Angled contact changes readings; excessive force deforms plastic.</li><li>Repeat in different positions. On a shaft, compare two orientations and two sections, investigating ovality, burrs or technique if readings vary.</li><li>Record drawing nominal, readings, instrument and conclusion: for example, “nominal 8 mm; 7.98/7.99/7.99 mm.” Check specified tolerance before rejecting.</li></ol>
<h3>Vernier, resolution and tolerance</h3>
<p>On a 0.02 mm vernier caliper, the main-scale mark immediately left of vernier zero gives whole millimeters. Main reading 12 mm plus aligned vernier division 17 gives 12+17×0.02=12.34 mm. A digital display reads directly. The last displayed increment describes resolution; fit verification also needs instrument accuracy information and appropriate technique.</p>
<table><thead><tr><th>Case</th><th>Check</th></tr></thead><tbody>
<tr><td>Equal-diameter hole centers</td><td>Measure diameter D and far-edge span E along the centerline. Center distance is E−D: 21.3−5.3=16.0 mm. For unequal diameters subtract their radii's sum.</td></tr>
<tr><td>7.98 mm shaft in 8.05 mm bore</td><td>Diametral clearance 0.07 mm; ideal concentric radial difference 0.035 mm. Actual fit also depends on both parts' drawing requirements and deviations.</td></tr>
<tr><td>Clearance hole versus M4 thread</td><td>Similar diameters can have different functions. Use a pitch gauge and known mating reference. A caliper alone only suggests diameter.</td></tr>
<tr><td>Nominal rectangular frame</td><td>Compare sides, corners and diagonals from consistent references. Unequal diagonals in a frame with parallel opposite sides indicate skew.</td></tr>
</tbody></table>
<p><strong>Workshop trial.</strong> Measure three spacers, sheet thickness and a blind hole's depth. Compare two holes from the same reference edge. Submit nominal, three readings, deviation and a photograph showing the measurement location.</p>
<p><a href="https://gm0.org/en/latest/docs/hardware-components/tools-list.html">Game Manual 0 · workshop instruments</a> · <a href="https://ftcprogrammingatlas.com/node/999709">Choose the screw and joint</a> · <a href="https://ftcprogrammingatlas.com/node/999712">Dimension the part in CAD</a></p>
<h3>Gallery and demonstrations</h3>
<div data-atlas-embed="media" data-atlas-id="449"></div>
<div data-atlas-embed="media" data-atlas-id="450"></div>
<h3>First decide what you are measuring</h3>
<p>Suppose an aluminum plate has four holes and a sensor uses two. Asking only “what size is the plate?” can produce ten numbers without a usable drawing. State the decision first. Sensor placement needs its mounting face, dimensional origin and locating hole centers. Screw length needs local thickness and rear clearance. Choose the instrument for dimension, tolerance, access and contact geometry.</p>
<p>Place the part on a stable face and identify three references. A is the face contacting the profile; B is the long edge following it; C is the left end in a drawn viewing orientation. Identify the upper side. A coordinate such as x=26 mm is useful only if a colleague can place zero where you did. If a rough-cut edge does not locate the assembly but a pin does, the pin axis may be the appropriate reference. Keep an annotated photograph and compare the description with the real mounting.</p>
<h3>Instruments and reading errors</h3>
<ul>
<li>A tape measure or steel rule checks overall size, approximate crossmember position and printed-template scale. View graduations perpendicularly. If an end is worn, verify the reference or measure between known graduations.</li>
<li>A square reveals visible face-angle deviations. Seat its reference face completely. A hidden burr under the stock can imitate a bad corner. Where the geometry permits, reverse the square and see whether the discrepancy follows the instrument.</li>
<li>Calipers measure accessible edges, holes, steps and moderate depths. Seat external jaws stably without force. Internal contacts should span a diameter, not a shorter off-center chord.</li>
<li>An outside micrometer checks thickness/diameter when its range and capability suit the requirement. Use manufacturer-specified measuring force, support the instrument and let the part stabilize at measurement temperature. Rotate the part to check orientation dependence.</li>
<li>Feeler gauges measure accessible gaps. A go/no-go gauge can decide a stated limit. A kit drill shank can roughly check a hole, but its actual diameter and the improvised method have their own uncertainty.</li>
<li>A dial indicator on a rigid support observes variation during rotation. Its reading includes part geometry, centering and mounting. Clean contacts and remount to investigate the source.</li>
</ul>
<h3>Separate the reading from the acceptance decision</h3>
<p>Drawing requirement 40.00±0.15 mm defines limits 39.85 and 40.15 mm. Readings 40.07, 40.08 and 40.07 mm have mean about 40.073 mm and describe repeatability in this trial. They show how closely measurements agree, not whether all share a bias. Check with an appropriate reference. Close to a limit, use the workshop's decision rule: 40.14 mm can be inconclusive if relevant uncertainty exceeds the remaining 0.01 mm margin.</p>
<p>Resolution is the smallest indicated increment. Repeatability is spread under similar conditions. Instrument accuracy specifications include range, measurement mode and sometimes temperature. Sub-tenth differences may matter little for cardboard prototypes but greatly for bearing assemblies. Resolve tolerance questions using the drawing and a method whose error sources the workshop understands.</p>
<h3>Coordinates from a practice plate</h3>
<p>Hole diameters 4.25 and 4.29 mm with 20.26 mm between opposite far edges along their centerline give center spacing 20.26−(4.25+4.29)/2=15.99 mm. This assumes aligned contacts. For irregular cutouts, use suitable pins or an optical/coordinate method as appropriate.</p>
<p>From C to the near edge of the first hole, suppose the reading is 9.88 mm. Add its radius 2.125 mm to estimate x≈12.01 mm. If holes are perfectly collinear, the second is approximately x=28.00 mm. Also measure from B. Values y=10.02 and 10.37 reveal a lateral centerline component. The final drawing should express design intent, mounting requirements and allowed deviations; check the nominal dimensions of the component being mounted.</p>
<h3>Lab: turn raw readings into a verifiable part</h3>
<ol>
<li>Choose a simple component with two holes and a connector. Look for an official drawing/3D model first. Keep datasheet dimensions and workshop measurements in separate columns, retaining the source of each dimension.</li>
<li>Prepare the robot for intervention and select mounting face A and two coordinate directions. Place the practice part on a clean surface. Take a perpendicular photograph, with a rule for context and arrows marking references.</li>
<li>Check zero and record the instrument. Measure thickness at three locations and record their coordinates. Separately repeat one measurement three times with tool reseating. Spatial thickness variation and measurement repeatability answer different questions.</li>
<li>Map holes, compare with specifications and list discrepancies above the trial's chosen threshold. Ask a teammate to repeat without knowing your result. Compare locations and references before comparing numbers.</li>
<li>Draw the connector/cable envelope: plug-body length, insertion direction and unplugging access. Perfect hole dimensions do not rescue a design whose plug hits a neighboring plate. Keep this envelope as CAD assembly-check geometry.</li>
<li>Compare a full-scale template with the physical part. First check a control dimension such as 60 mm, horizontally and vertically if scaling is suspect. Record screw passage and whether the assembly tightens in its required position.</li>
<li>Deliver a dated sheet with orientation, sources, units, instrument, photographs and result. For disputed dimensions, explain why they matter to mounting. Preserve original readings when revising CAD because hardware and model may change at different times.</li>
</ol>
<h3>Worked exercises</h3>
<p><strong>Shaft and bearing.</strong> Shaft range 7.96–7.99 mm and mating bore range 8.01–8.04 mm give ideal minimum diametral clearance 8.01−7.99=0.02 mm and maximum 8.04−7.96=0.08 mm. Two-support alignment adds another requirement. A shaft may fit each support separately yet bind when their axes are offset. Inspect support alignment during assembly.</p>
<p><strong>Ramp and clearance.</strong> A threshold is 9.6 mm at its center and 10.2 mm at a corner. The loaded robot has 10.0 mm clearance near its plate and less near a crossmember. Report each reading with location. Evaluate the contact route and most restrictive point; repeat in the same orientation/surface after changing wheels or ride height.</p>
<p><strong>Short statistical diagnosis.</strong> Four batch parts measure 3.16, 3.15, 3.14 and 3.24 mm. Check the last for a burr, changed instrument orientation or different batch. Repeat without deleting the original value. A useful explanation identifies a verifiable observation, who confirmed it and the result after changing the method.</p>
<p><strong>Completion criterion.</strong> Give another person the sheet and component and ask them to reconstruct both centers using the same method. Compare before premature rounding and point to the actual references. Similar coordinates with different origins still require an oriented view and arrows. If uncertainty is too large for the tolerance, declare the need for a better instrument/process and repeat the check.</p>
<h3>Investigating a shaft that runs out</h3>
<p>Ask whether the accessible surface position changes as the shaft is rotated manually in its assembly. Calipers in two orientations inspect diameter; an indicator at a fixed location measures variation relative to that reference. Mount it according to instructions on the fixed frame, with its probe aligned to the quantity of interest. Prepare the mechanism for intervention and rotate manually, marking observed high/low positions. Their difference is total indicated variation in that setup.</p>
<p>Repeat after cleaning contact surfaces and after changing orientation or support as the assembly allows. A maximum following the shaft's witness mark suggests a different source from one following a support location. Check bearing play with controlled radial displacement within test conditions. Record magnitude, probe distance from bearing and repeatability. A longer lever arm from the support can amplify end displacement.</p>
<p>For example, four readings relative to zero are +0.04, −0.01, −0.05 and +0.02 mm. Their observed range is 0.09 mm. Four samples can miss a true extremum, so rotate slowly through the full turn and watch the indicator. If documented tolerance is 0.08 mm under that configuration, observed results justify investigation. Without a drawing and reference method, an acceptance criterion is still needed.</p>
<p>Keep a photograph of the measuring setup. Two students can obtain different values through probe placement or support differences. Compare only after confirming direction, position and contact conditions. The same principle applies to odometry-wheel offset and plate thickness: a number needs its measurement geometry.</p>
<h3>A repeatable measurement handover</h3>
<p>Before leaving the bench, show the next student the clean contact faces, the chosen zero reference and the exact instrument contact locations. Ask them to identify which measurements describe the part and which test the method. Three thicknesses at different positions may reveal a tapered plate; three reseated readings at one position test repeatability. Combining them into one unexplained average would hide that distinction.</p>
<p>Keep nominal values separate from raw observations. A nominal dimension can come from an official drawing even when a prototype reading differs slightly. Record the discrepancy and the applicable tolerance rather than silently replacing the drawing with one measurement. For inaccessible geometry, explain what was actually contacted and which assumption connects that reading to the desired dimension. If the assumption cannot be checked, leave the dimension unresolved instead of reporting unwarranted precision.</p>
<p>At the final review, have a teammate point out face A, edge B and end C on both the physical part and the CAD view. Confirm units, orientation and connector access. This makes the measurement sheet usable for rebuilding the assembly, checking a replacement and investigating later differences between the model and hardware.</p>
<h3>Check the calculation before rounding</h3>
<p>Revisit the unequal-hole example as a handover calculation. The measured far-edge span includes both radii as well as center spacing. Add the diameters first, divide by two to obtain the radii sum, then subtract from the span. Keep the unrounded intermediate result in the worksheet. The first-hole coordinate similarly adds the measured near-edge distance and that hole's own radius. These operations answer different questions: center spacing versus a coordinate relative to C.</p>
<p>Before copying either result into CAD, ask whether the two measurements were taken along the same intended axis. A lateral offset between holes means a projected coordinate difference and the full center-to-center distance are different quantities. Record both x and y when needed. The worksheet should let a reader recover the geometry, not merely repeat arithmetic. If a rounded result looks exactly like a familiar nominal spacing, compare it with the manufacturer's drawing rather than assuming that numerical resemblance proves the intended dimension.</p>
<h3>Sources and working files</h3>
<ul><li><a href="https://ftcprogrammingatlas.com/downloads/cad-mechanical/fisa-masuratori.csv">Measurement CSV worksheet</a></li><li><a href="https://commons.wikimedia.org/wiki/File:Messschieber_digital.jpg">Digital caliper · Strahlehans</a></li></ul>
<h4>Image attribution</h4>
<ul><li><a href="https://commons.wikimedia.org/wiki/File:Messschieber_digital.jpg">Digital caliper · Strahlehans</a> · <a href="https://creativecommons.org/licenses/by-sa/3.0/">CC BY-SA 3.0 license</a>.</li><li><a href="https://www.youtube.com/watch?v=kOhVFZDPITE">Mitutoyo · reading an inch vernier on YouTube</a></li></ul>
$english$)

) as translated(id,content)
on conflict (project_id,entity_type,entity_id,field_name,language) do nothing;
with labels(kind,id,node_id,title,copy) as (values
 ('snippet',2320,999695,$english$EMA coefficient derived from physical time$english$,$english$JAVA NUMERICAL MODEL — TimeBasedEma.java. For validated samples. dt=0 is allowed at initialization; invalid later intervals throw. Long pauses are accepted only under the constant-input interval model. For FTC control, use VelocityEma and its freshness contract.$english$),
 ('media',447,999707,$english$Drill, wrench and plier kit$english$,$english$Identify the bit, extension and cable pliers. Photo: Wilfredor · CC BY-SA 4.0.$english$),
 ('media',448,999707,$english$Bench vise$english$,$english$Compare jaw opening and profile support. Photo: SamuelDutta · CC BY-SA 4.0.$english$),
 ('media',497,999707,$english$L-shaped hex key$english$,$english$Compare the long and short arms. Richard Wheeler (Zephyris) · CC BY-SA 3.0. License available at the source.$english$),
 ('media',498,999707,$english$Tap and T-handle$english$,$english$Identify the threading tool and holder. Omegatron · CC BY-SA 3.0. License available at the source.$english$),
 ('media',449,999708,$english$Digital caliper$english$,$english$Identify outside jaws, inside jaws and depth rod. Photo: Strahlehans · CC BY-SA 3.0.$english$),
 ('media',450,999708,$english$Mitutoyo · Reading an inch vernier$english$,$english$Follow graduation alignment. The lesson exercise uses a metric vernier.$english$)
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

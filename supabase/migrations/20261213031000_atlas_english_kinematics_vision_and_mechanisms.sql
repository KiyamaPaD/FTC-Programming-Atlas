-- English localization for kinematics, camera lifecycle, replay and mechanism state machines.
begin;

do $validate_sources$
begin
  if exists (
    select 1
    from (values
      (999566, '3a86e77f393a6b938f147b3c88d96b31'),
      (999567, '744ed2bab52ed1d9080f649a6aeec4e1'),
      (999568, '1b03335db92f6f865e8ef878ac68b87c'),
      (999569, 'f015e32df5438d12fe5c20e35c042215'),
      (999570, '1643945ccafe354e3155049af8a7e33f')
    ) as expected(id, hash)
    left join public.atlas_nodes n on n.project_id = 'ftc-main' and n.id = expected.id
    where md5(n.content) is distinct from expected.hash
  ) then
    raise exception 'A Romanian source in the kinematics and vision cohort has changed';
  end if;
end
$validate_sources$;

insert into public.atlas_translations
  (project_id, entity_type, entity_id, field_name, language, value, content_format)
select 'ftc-main', 'node', translated.id, 'content', 'en', translated.content, 'html'
from (values
  (999566, $english$
<h2>Kinematics and coordinate transforms: forward, inverse, robot-centric and field-centric</h2>
<p>Kinematics converts robot motion into wheel motion and back. Coordinate transforms express the same motion in another frame. Together they connect field-centric driving, odometry and path following.</p>
<h2>A vector is not a point</h2>
<p>A vector such as “move 1 m north” has direction and length without a position origin. A point such as (1,2) m also depends on frame origin. Changing frames rotates vectors; it rotates and translates points. A velocity does not receive the 72-inch offset used to move a field origin.</p>
<p>Use robot forward positive, left positive and counterclockwise heading positive. Robot-to-field is R(θ); field-to-robot is R(−θ). Cosine describes how much forward motion remains along X; sine describes its Y contribution.</p>
<table><thead><tr><th>Transform</th><th>First component</th><th>Second component</th></tr></thead><tbody><tr><td>Robot to field</td><td>\(X=f\cos\theta-l\sin\theta\)</td><td>\(Y=f\sin\theta+l\cos\theta\)</td></tr><tr><td>Field to robot</td><td>\(f=X\cos\theta+Y\sin\theta\)</td><td>\(l=-X\sin\theta+Y\cos\theta\)</td></tr></tbody></table>
<h3>Field-to-robot transform</h3><p>FrameTransforms.java rotates vectors by −heading without translation. pointToOtherFrame rotates a point by angle, then adds origin (tx,ty). Use common units, radians, forward/left axes and positive CCW.</p><div data-atlas-embed="code" data-atlas-id="2136" contenteditable="false"></div>
<h2>Examples to verify without a robot</h2>
<p>At θ=90°, the robot faces field +Y. Field request (1,0) becomes f=0,l=−1: exactly robot-right in this convention. At 180°, it becomes f=−1,l=0: backward.</p>
<p>Rotation preserves length: \(X^2+Y^2=f^2+l^2\). A round trip should recover the original vector within numerical error. These properties catch signs and degree/radian mistakes before motors are powered.</p>
<h2>Inverse kinematics: body motion to four wheels</h2>
<p>For X-configured mecanum, name wheels FL, FR, BL, BR and define positive peripheral velocity as contributing forward. f and l are m/s; ω is rad/s. Let k=L+W be chassis half-length plus half-width in m:</p>
<table><thead><tr><th>Wheel</th><th>Peripheral velocity (m/s)</th></tr></thead><tbody><tr><td>FL</td><td>f−l−kω</td></tr><tr><td>FR</td><td>f+l+kω</td></tr><tr><td>BL</td><td>f+l−kω</td></tr><tr><td>BR</td><td>f−l+kω</td></tr></tbody></table>
<p>kω has units m/s, matching translation. For f=1,l=0.2,ω=0.5,k=0.30, kω=0.15 m/s and wheel requests are [0.65,1.35,1.05,0.95] m/s. Divide by wheel radius for angular speed; encoder and transmission conversion are also needed for TPS.</p>
<p>Configure motor direction so electrical signs match this definition. Explicitly convert formulas using right-positive axes before combining them with this left-positive convention.</p>
<h2>Forward kinematics and command normalization</h2>
<p>\[f=\frac{v_{\mathrm{FL}}+v_{\mathrm{FR}}+v_{\mathrm{BL}}+v_{\mathrm{BR}}}{4},\quad l=\frac{-v_{\mathrm{FL}}+v_{\mathrm{FR}}+v_{\mathrm{BL}}-v_{\mathrm{BR}}}{4},\quad \omega=\frac{-v_{\mathrm{FL}}+v_{\mathrm{FR}}-v_{\mathrm{BL}}+v_{\mathrm{BR}}}{4k}.\]</p>
<p>The previous wheel values recover 1 m/s,0.2 m/s,0.5 rad/s. Real mecanum slip and anisotropy limit this ideal model.</p>
<p>Separately, a dimensionless power mixer may produce [1.4,0.7,−0.7,0]. Dividing all values by \(\max(1,\max_i|u_i|)=1.4\) gives [1,0.5,−0.5,0], preserving ratios. Individual clipping gives [1,0.7,−0.7,0], changing the requested motion. Normalization preserves mathematical command proportions, without guaranteeing proportional physical speed.</p>
<h3>Mecanum kinematics and normalization</h3><p>MecanumKinematics.java uses X-configured wheels, FL/FR/BL/BR order, forward-positive peripheral speed in m/s, ω in rad/s and k=half-length+half-width in m. NormalizePowers is separate and accepts dimensionless commands only. Configure electrical directions at the boundary. The model omits slip.</p><div data-atlas-embed="code" data-atlas-id="2137" contenteditable="false"></div>
<h2>SDK, Pedro and Dashboard: define conversions at the boundary</h2>
<p>An SDK Pose2D can carry any origin and axes chosen by its producer. Its type name alone does not determine conversion. Pedro 3 commonly uses inches and a field-corner origin; heading zero faces +X and CCW is positive. Pinpoint may already be configured in that frame.</p>
<p>Pedro documentation illustrates this conversion from a particular centered FTC frame, using inches:</p>
<p>\[x_P=y_F+72,\qquad y_P=72-x_F,\qquad\theta_P=\theta_F-\pi/2.\]</p>
<p>Center (0,0) becomes (72,72). Verify origin and orientation assumptions before applying it. Do not convert an already-Pedro pose again. A centered Dashboard overlay has a different contract. Use one conversion function tested on known points and cardinal headings. Retain unit, frame and tracked rigid point in metadata.</p>
<h3>Why heading error rotates the field-centric command</h3>
<p>Hold the stick toward field +X. If actual heading is 90°, that is robot-right. If software thinks heading is zero, it commands forward, physically toward field +Y: a 90° deviation.</p>
<p>Let field stick vector be d, estimated heading \(\hat\theta\) and actual heading θ. Software rotates by \(R(-\hat\theta)\); physical motion rotates back by \(R(\theta)\). Planar rotations compose by adding angles:</p>
<p>\[d_{\mathrm{executed}}=R(\theta)R(-\hat\theta)d=R(\theta-\hat\theta)d.\]</p>
<p>In the ideal model, norm stays unchanged. Actual heading 100° with estimate 90° and unit +X request gives (cos10°,sin10°)≈(0.985,0.174). A 24 in translation along that direction has unwanted +Y component \(24\sin10^\circ\approx4.17\,\mathrm{in}\). Slip, saturation and rotation during motion can change the physical result.</p>
<h3>Why origin and position errors affect a fixed target</h3>
<p>A stick provides vector d directly. A target q and estimated position \(\hat p\) require d=q−\(\hat p\) first. A shared origin offset cancels. A stale Auto position after physical motion does not: even correct heading rotates a vector constructed from the wrong position.</p>
<p>The lab separates these effects. Its first plot starts the navigation vector at physical position; its second starts stick vectors at their origin. Compare zero heading error, then correct position with 10° heading error. Both use +X right and +Y up, although screen axes may have different scales. Read angle relationships from the mathematical model.</p>
<p><strong>Practice.</strong> Actual heading is 25° and estimated heading 40°: to which side of +X does motion deviate? Add (72,72) to both points in q−p and show what happens to direction.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pose-handoff-frames">Compare vectors in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999498">Check the data retained from Auto</a></p>
<h2>Mini-lab: measure before changing</h2><ol><li>Test (1,0) at 0°,90°,180°,−90°, including norm and round trip.</li><li>Test inverse-to-forward for pure translation, strafe and rotation.</li><li>Check wheel order and directions physically before field-centric driving.</li><li>For field conversion, verify center and two distinct points, rather than one starting pose.</li></ol>
<h2>Check axis signs on the robot</h2>
<p>Move forward and left in separate trials. Record which coordinate increases, then repeat at 90° heading. The field-direction change reveals where rotation belongs.</p>
<h2>Sources and further study</h2><ul><li><a href="https://pedropathing.com/docs/pathing/reference/coordinates" target="_blank" rel="noopener noreferrer">Pedro coordinates and illustrated conversion</a></li><li><a href="https://github.com/Pedro-Pathing/PedroPathing/blob/v3.0.2/revhub/src/main/java/com/pedropathing/revhub/drivetrains/Mecanum.java" target="_blank" rel="noopener noreferrer">Pedro 3.0.2 mixer convention and source</a></li><li><a href="https://ftcprogrammingatlas.com/node/999489" target="_blank" rel="noopener noreferrer">Odometry and motion integration</a></li></ul>
$english$),
  (999567, $english$
<h2>AprilTag clusters and SDK 12.0: single versus cluster detections</h2>
<p>SDK 12.0 separates single-tag and cluster detections. This affects code and geometric meaning: a cluster can report an origin defined for the assembly, rather than a sticker center. Handle both detection types explicitly.</p>
<h2>1. What is a cluster?</h2>
<p>A cluster groups tags with known geometric relationships. Several visible tags can contribute to one assembly estimate. Like multiple markers on one rigid object, some can remain useful when another is occluded.</p>
<p>In BIOBUZZ documentation, the reported origin can be an opening center located off every tag. Read the cluster definition before using ftcPose for aiming. Four visible members do not imply four separate navigation targets.</p>
<h2>2. Common and type-specific fields</h2>
<table><thead><tr><th>Type</th><th>Relevant fields</th><th>Purpose</th></tr></thead><tbody><tr><td>AprilTagDetection</td><td>ftcPose, rawPose, robotPose, frameAcquisitionNanoTime, distanceUnit</td><td>Geometry and observation time</td></tr><tr><td>AprilTagSingleDetection</td><td>id, hamming, decisionMargin, corners, center, metadata</td><td>Individual tag identity and decoding information</td></tr><tr><td>AprilTagClusterDetection</td><td>percentClusterFound, metadata</td><td>Assembly identity and member coverage</td></tr></tbody></table>
<p>Old code reading detection.id or detection.metadata from the base class needs more than an import change. Check instanceof, cast to the correct type and access its fields. DetectionIdentity includes actual branches for both types.</p>
<p>percentClusterFound is member coverage. A value of 50% is not a 50% probability of correct pose. Complete coverage can still have weak geometry, blur or calibration error. For singles, decisionMargin and hamming describe decoding rather than full position uncertainty.</p>
<h3>SDK 12 detection type guard</h3><p>DetectionIdentity.java handles both SDK 12 subtypes. Cluster coverage is the percentage of members found, rather than confidence that position is correct.</p><div data-atlas-embed="code" data-atlas-id="2168" contenteditable="false"></div>
<h2>3. Map, identity and moving targets</h2>
<p>Verify the tag library for the chosen SDK and season. An ID may belong to a defined cluster; metadata names describe logical targets. Build alliance and target filters from current data rather than assuming a name's first character has the same meaning in every game.</p>
<p>Target usability can depend on orientation. Season documentation can interpret cluster roll relative to the camera. This depends on mounting and game mechanics; a season threshold is not a universal target validator.</p>
<p>If a tag support moves or rotates, it is not a fixed global landmark without a model of its current pose. Relative aiming may still be useful when global relocalization is unjustified. Check robotPose availability and metadata assumptions instead of assuming it is valid for every cluster.</p>
<h2>4. A new frame versus another read of the same list</h2>
<p>getDetections can return the same analysis across loops. getFreshDetections returns null when no new analysis exists; an empty list can represent a new frame without detections. Those cases mean different things: no new information versus no target in this analysis.</p>
<p>AprilTagFreshFrames tracks frame timestamps to avoid repeat consumption. Two clusters in one frame share camera, calibration and capture time; do not assume statistical independence. Select a representative measurement or model correlations before fusion.</p>
<h3>Consume each AprilTag frame once</h3><p>AprilTagFreshFrames.java distinguishes null from an empty detection list. Targets sharing a timestamp belong to one frame and are not automatically independent observations. Create a new instance when rebuilding the camera.</p><div data-atlas-embed="code" data-atlas-id="2289" contenteditable="false"></div>
<h2>From the sticker to the intended aiming point</h2>
<p>Imagine stickers left and right of an opening. Aiming at the visible sticker changes direction when one becomes covered. A cluster has a defined assembly origin that the SDK can report using any detected member. Multiple members of one cluster in a frame produce one cluster detection from AprilTagProcessor.getDetections(). Even one visible member of a defined cluster is represented through that cluster.</p>
<h3>Calculate the sticker aiming error</h3>
<p>In an ideal overhead view, use lateral x positive right and forward y positive ahead of a horizontal camera. Opening is at (0,2.00) m; one sticker at (0.20,2.00) m. These are illustrative dimensions. Our right-positive angle is:</p>
<p>\[\beta_{\mathrm{right}}=\operatorname{atan2}(x,y).\]</p>
<p>The ratio is 0.20/2.00=0.10. Sticker angle is about 5.71°, while opening angle is zero. The symmetric left sticker reverses the sign. This formula deliberately uses the stated convention. Check ftcPose.bearing's actual sign with known left/right displacement before connecting feedback.</p>
<p>For a rotated support, the sticker-to-cluster offset belongs to the support frame. Rotate it into camera coordinates before adding it. Otherwise a support-local horizontal offset incorrectly stays on the same camera axis as the support turns. If ftcPose already reports the cluster origin, applying that offset again moves the aiming point twice.</p>
<h3>Identity, geometry and freshness</h3>
<p>For SDK 12.0 processor results, singles use id; check metadata and ftcPose availability before interpreting geometry. FIRST documents metadata for returned clusters. Its name identifies the logical target; visible-member percentage describes observation conditions. Two clusters can appear in one frame: control must select the intended target and validate its geometry.</p>
<p>Log capture time for every consumed result. Two reads containing the same cluster do not prove two consecutive captured frames. After a pause or reconnect, confirmation needs new observations in the current session. A turret can aim relatively at a moving target while that target's global map position remains unknown.</p>
<p><strong>Practice.</strong> With the same 20 cm lateral offset at 1 m forward distance, what is the sticker angle? How many cluster detections result from three members of one assembly and one member of another?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999568">Measure observation age at the controller</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=vision-frame-age">Try the frame freshness simulator</a></p>
<h2>Robot mini-lab</h2><ol><li>Test a single tag and a known cluster; check subtype handling and names.</li><li>Occlude cluster members and monitor coverage, geometry and stability without treating coverage as confidence.</li><li>Read one analysis repeatedly and verify one estimator consumption.</li><li>Identify the reported origin on the target photograph.</li></ol>
<h2>Documentation and further study</h2><ul><li><a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-apriltag-clusters/tech-tip-apriltag-clusters.html" target="_blank" rel="noopener noreferrer">FIRST clusters and SDK 12 migration</a></li><li><a href="https://ftc-docs.firstinspires.org/en/latest/apriltag/vision_portal/apriltag_pose/apriltag-pose.html" target="_blank" rel="noopener noreferrer">Cluster pose</a></li><li><a href="https://repo.maven.apache.org/maven2/org/firstinspires/ftc/Vision/12.0.0/Vision-12.0.0-sources.jar" target="_blank" rel="noopener noreferrer">Actual Vision SDK 12.0.0 classes</a></li></ul>
<h2>Cluster: the target's logical reference</h2><div data-atlas-embed="media" data-atlas-id="345" contenteditable="false"></div>
<p>FIRST FTC Docs screenshot for BIOBUZZ. RED AUDIENCE labels describe target/cluster geometry; its defined origin can be the opening center rather than a sticker center. Verify metadata definition and orientation. <a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-apriltag-clusters/tech-tip-apriltag-clusters.html" target="_blank" rel="noopener noreferrer">Official source</a></p>
$english$),
  (999568, $english$
<h2>Vision performance and camera lifecycle: FPS, resolution, decimation and CPU</h2>
<p>Evaluate vision as part of the robot, rather than only preview smoothness. Camera, USB, processing, motion control and telemetry share resources. Seek sufficiently fresh, accurate information without destabilizing other tasks.</p>
<h2>1. Four levels of resource reduction</h2>
<table><thead><tr><th>Action</th><th>Reduces</th><th>What remains</th></tr></thead><tbody><tr><td>Stop LiveView</td><td>Local preview display cost</td><td>Capture and processors can continue</td></tr><tr><td>Disable a processor</td><td>That processor's computation</td><td>Camera and other processors can continue</td></tr><tr><td>Stop streaming</td><td>Stream capture and transport</td><td>Portal can remain open for resumption</td></tr><tr><td>close</td><td>Ends portal session and releases its resources</td><td>The same object cannot resume</td></tr></tbody></table>
<p>DS Camera Stream and LiveView are different mechanisms; identify which display a control affects. If vision is only needed during INIT, retain the confirmed decision and disable its processor or close the camera appropriately. Do not keep treating the last result as current.</p>
<h3>Disable processing after a decision</h3><p>VisionAfterDecision.java serves a one-time detection requirement. Retain the confirmed result and decision time in robot strategy before disabling its processor.</p><div data-atlas-embed="code" data-atlas-id="2171" contenteditable="false"></div>
<h3>Close vision when finished</h3><p>VisionOwner.java uses one owner and closes in finally; for FreshColorProcessor use processor::close. A closed portal cannot resume. Do not release an input Mat owned by the framework.</p><div data-atlas-embed="code" data-atlas-id="2172" contenteditable="false"></div>
<h2>2. Resolution, FPS, exposure and decimation</h2>
<p>320×240=76,800 pixels; 640×480=307,200, four times as many. Processing need not cost exactly four times as much, but often increases. Higher resolution can help small distant tags at the expense of latency and resources.</p>
<p>Longer exposure increases brightness but can create motion blur and limit frame rate. Test exposure and gain on the field. AprilTag decimation reduces detector work but can lose small or distant tags. Measure the tradeoff at actual operating distances.</p>
<p>Stream format changes USB traffic and decoding cost. Compression saves bandwidth but requires decoding. Two cameras can have different limits from one. Use supported resolutions and formats, and verify calibration at the working resolution.</p>
<h2>3. Metrics that matter</h2>
<table><thead><tr><th>Metric</th><th>Meaning</th><th>Use</th></tr></thead><tbody><tr><td>VisionPortal FPS</td><td>Processed frames/s reported by getFps()</td><td>Compare with fresh observations consumed by control</td></tr><tr><td>Distinct frame rate</td><td>New frame timestamps reaching the consumer</td><td>Expose repeated analyses and unproductive polling</td></tr><tr><td>Observation age</td><td>Age of information when used</td><td>Gate control and relocalization</td></tr><tr><td>Loop p95 and maximum</td><td>Slow-tail duration and worst observed iteration</td><td>A spike can harm tracking despite a good average</td></tr><tr><td>Detection accuracy</td><td>False positives and negatives on labeled scenes</td><td>Higher FPS with more errors is not progress</td></tr><tr><td>CPU, memory and USB</td><td>Resource use and sustained stability</td><td>Long runs with all mechanisms active</td></tr></tbody></table>
<p>At 30 FPS, frames are about 33 ms apart. At 60 in/s, a robot travels almost 2 in between frames before additional latency. Odometry should update more frequently during path following; vision corrections do not justify blocking control until the next image.</p>
<h2>4. Transitions and ownership</h2>
<p>The portal passes through opening, ready, streaming, stopping and closing. stopStreaming/resumeStreaming can wait for transitions; documentation warns about blocking. Schedule transitions in a pause or dedicated test. Do not invoke them every loop while a button stays held.</p>
<p>Use one portal owner and close in finally. Do not recreate portals for every state or release processor buffers while camera callbacks use them. After close, start a new portal session and reset associated timestamps and decisions.</p>
<h2>Same output FPS, different observation ages</h2>
<p>A webcam supplies one image every 33.3 ms while an application worker needs 100 ms per analysis. A FIFO worker repeatedly takes the oldest waiting image. Results arrive steadily but describe an increasingly old scene. This is an idealized model for a custom worker, rather than a claim about VisionPortal's internal queue policy.</p>
<p>Let t_c be capture, t_s analysis start and t_u controller consumption time, on one monotonic clock. The lab consumes results immediately at completion:</p>
<p>\[t_u-t_c=(t_s-t_c)+(t_u-t_s).\]</p>
<p>At 30 FPS input and 100 ms analysis, the worker finishes 10 frames/s. After 2 s, the latest FIFO result can originate at about 0.633 s, giving age 1.367 s. Selecting the newest available capture at each analysis start and dropping older pending frames still yields 10 analyses/s. With exactly aligned periods, age stays 100 ms. Misaligned regular periods add between zero and one capture period of waiting.</p>
<h3>How much motion fits inside latency?</h3>
<p>At constant v=1.50 m/s, age a=0.10 s places the observation 15 cm behind along the travel direction. If timing mismatch alone may contribute at most e=0.06 m, the idealized budget is:</p>
<p>\[a_{\max}=e/v=0.04\,\mathrm s=40\,\mathrm{ms}.\]</p>
<p>Even the freshest result above exceeds that budget. Measure whether faster processing meets it, or update at capture time and propagate to the present with a sufficiently good model and history. For a rotating turret, use angular speed and angular tolerance in consistent units.</p>
<h3>Measure after changing one camera setting</h3>
<ol><li>On the same scene, measure VisionPortal.getFps(), consumed new-observation rate, consumption age and loop p95 separately. FIRST defines getFps() as the portal's processed-frame rate. Age exposes the risk of using old information.</li><li>For a fresh detection, log capture, consumption and session. Calculate age only for comparable clocks. An empty detection list has no per-detection timestamp; if statistics must include tag-free frames, use a frame-level source such as a VisionProcessor capture argument and identify the processor measured.</li><li>Repeat at distance, in motion and under different lighting. Track no-detection frames, wrong responses and reactivation time. Require a fresh observation after streaming resumes before reactivating corrections.</li></ol>
<p><strong>Practice.</strong> With 25 ms processing and 30 FPS input, should a queue grow if no other delays exist? At 120°/s, what angular mismatch comes from an 80 ms observation?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=vision-frame-age">Compare queue policies</a> · <a href="https://ftcprogrammingatlas.com/node/999567">Understand the position reported by a cluster</a></p>
<h2>Robot mini-lab</h2><ol><li>Measure 60 s with vision off, one processor and all processors, using identical motion.</li><li>Compare two resolutions at the same distances and scenes, including movement.</li><li>Log loop p95, maximum and observation age alongside FPS.</li><li>Repeat OpMode start/stop and verify camera release and rejection of old data after restart.</li></ol>
<h2>Documentation and further study</h2><ul><li><a href="https://ftc-docs.firstinspires.org/en/latest/apriltag/vision_portal/visionportal_cpu_and_bandwidth/visionportal-cpu-and-bandwidth.html" target="_blank" rel="noopener noreferrer">FIRST CPU and bandwidth</a></li><li><a href="https://ftc-docs.firstinspires.org/en/latest/apriltag/vision_portal/visionportal_overview/visionportal-overview.html" target="_blank" rel="noopener noreferrer">VisionPortal lifecycle</a></li><li><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/configuring/configuring_external_webcam/configuring-external-webcam.html" target="_blank" rel="noopener noreferrer">Webcam configuration</a></li><li><a href="https://repo.maven.apache.org/maven2/org/firstinspires/ftc/Vision/12.0.0/Vision-12.0.0-sources.jar" target="_blank" rel="noopener noreferrer">Exact Vision SDK 12.0.0 source</a></li></ul>
$english$),
  (999569, $english$
<article data-atlas-rewrite="deep-v2" data-atlas-clean="strict-v6">
<h2>Simulation and offline testing: pure Java, replay and EOCV-Sim</h2>
<p>Robot time is expensive. Test mathematics, state machines and vision pipelines away from the robot whenever possible, rather than waiting for the Control Hub for every logic bug.</p>
<blockquote><p><strong>Intuition:</strong> Try a changed algorithm on a bench and recorded inputs before relying on it in motion.</p></blockquote>
<h2>Learning goals</h2><ul><li>Separate pure logic from hardware.</li><li>Test transforms and controllers.</li><li>Replay CSV and logs.</li><li>Understand desktop vision simulation.</li><li>Recognize what simulation cannot validate.</li></ul>
<h2>Prerequisites</h2><ul><li>Experimentation and reproducibility: CSV, A/B/A and utility OpModes.</li><li>FTC code architecture: hardware classes and subsystems.</li></ul>
<h2>1. Pure functions</h2>
<p>Transforms, unit conversions, filters and state-transition logic can use known inputs on a laptop. Separating hardware from mathematics makes tests easier.</p>
<h2>2. Replay</h2>
<p>Record sensor streams and run another algorithm on the same captured data. This enables exact input comparisons without another physical run for each variant.</p>
<h2>3. EOCV-Sim</h2>
<p>Community OpenCV simulators can test pipelines on images and videos without a Control Hub. Check version and pipeline compatibility.</p>
<h2>4. Path visualizers</h2>
<p>Pedro and Road Runner visualization and tuning tools help check geometry and trajectory logic. They do not establish wheel-slip or mechanical behavior.</p>
<h2>5. Limits</h2>
<p>Simulation does not validate real I²C timing, brownouts, backlash, friction, camera exposure or mechanics. Hardware integration needs robot testing before final acceptance.</p>
<h2>Terms and units</h2>
<table><thead><tr><th>Term</th><th>Meaning</th></tr></thead><tbody><tr><td>Pure function</td><td>Output determined by input without hardware or hidden state</td></tr><tr><td>Replay</td><td>Run an algorithm on recorded data</td></tr><tr><td>Simulator</td><td>Software modeling part of a system</td></tr><tr><td>Integration test</td><td>Check interaction with the actual framework or hardware</td></tr></tbody></table>
<h2>Worked hypothetical example</h2>
<p>With 2,000 rows of (timestamp,rawVelocity), compare EMA τ=0.05 and 0.10 on exactly the same data and measure lag and noise without running the flywheel twice.</p>
<h2>Practical example</h2><div data-atlas-embed="code" data-atlas-id="2175"></div>
<h2>Second example: replay</h2><div data-atlas-embed="code" data-atlas-id="2176"></div>
<h2>Diagnosis: symptom, cause, check and remedy</h2>
<table><thead><tr><th>Symptom</th><th>Likely cause</th><th>Check</th><th>Remedy</th></tr></thead><tbody><tr><td>Tests pass but the robot fails</td><td>Missing physical or framework behavior</td><td>Integration tests</td><td>Respect the test's scope</td></tr><tr><td>Replay differs from live behavior</td><td>Timing or preprocessing mismatch</td><td>Raw-data provenance</td><td>Log raw inputs before transforms</td></tr><tr><td>Perfect simulation, poor field result</td><td>Mechanics or slip</td><td>Robot validation</td><td>Calibrate the model</td></tr></tbody></table>
<h2>Mini-lab protocol</h2><ol><li>Extract mathematics into a class without HardwareMap.</li><li>Write 5–10 edge cases.</li><li>Record a real dataset.</li><li>Replay two variants.</li><li>Validate on the robot.</li><li>Attach test and replay evidence to the PR.</li></ol>
<h2>Limits on conclusions</h2><ul><li>Simulation alone does not validate a hardware feature.</li><li>Ideal noise alone is insufficient to evaluate robustness.</li><li>Avoid mocks so complicated that they introduce their own replicated bugs.</li></ul>
<h2>What to record</h2><ul><li>Offline tests validate logic; robot trials validate physical behavior.</li><li>Replay compares captured inputs, without automatically reconstructing a different closed-loop experiment.</li></ul>
<h2>Original sources and further reading</h2><ul><li><strong>Community:</strong> <a href="https://gm0.org/en/latest/docs/software/tutorials/vision.html">GM0 computer vision</a> discusses simulation and the EasyOpenCV ecosystem.</li><li><strong>Library:</strong> <a href="https://rr.brott.dev/">Road Runner documentation</a> covers tooling, visualization and tuning.</li><li><strong>Library:</strong> <a href="https://pedropathing.com/docs/pathing/tuning">Pedro tuning</a> covers robot-hosted AutoTune and validation.</li></ul>
<h2>Recap</h2><p>Offline testing saves robot time and improves reproducibility. Test independent logic first, then validate integration and physics.</p>
<h2>Check your understanding</h2><ol><li>Which bugs are particularly suitable for replay?</li><li>What cannot a path visualizer validate?</li><li>Why retain raw data?</li></ol>
<h2>Practice</h2><p>Choose a filter or controller and build a replay tool using real CSV data.</p><p><strong>Next:</strong> advanced frameworks/tooling or mechanisms.</p>
<section><h2>Two desktop programs with known results</h2>
<p>AtlasFieldTransformDemo checks rotation without the SDK. AtlasReplayDemo reads time and velocity CSV, then filters with recorded intervals. The first value initializes the filter. Duplicate or decreasing timestamps and nonfinite values are explicit errors.</p>
<table><thead><tr><th>Input</th><th>Expected behavior</th></tr></thead><tbody><tr><td>(1,0), heading +π/2</td><td>(0,−1) in the declared convention</td></tr><tr><td>Constant velocity</td><td>Constant output</td></tr><tr><td>Velocity step</td><td>Gradual approach, without proving lower ground-truth error</td></tr><tr><td>NaN or repeated timestamp</td><td>Rejection rather than conversion to zero</td></tr></tbody></table>
<p>Running a different controller on old measurements is offline analysis. Had it commanded the robot, motion and subsequent measurements would differ. Predicting that needs a plant model or another experiment. For vision, <a href="https://github.com/deltacv/VisionBench" target="_blank" rel="noopener noreferrer">VisionBench, formerly EOCV-Sim</a> can run desktop pipelines. Check pipeline and OpenCV versions and camera configuration. The screenshot below is historical EOCV-Sim 3.8.3, rather than a guaranteed view of the latest interface.</p></section>
<section><h3>Compare transitions as well as final state</h3>
<p>Start with a pending action. READY emits START only while it remains pending. CANCEL invalidates it and leaves it inactive. This state machine can record outputs without hardware.</p>
<table><thead><tr><th>Replay order</th><th>Transitions or effects</th><th>START count</th><th>Final state</th></tr></thead><tbody><tr><td>CANCEL then READY</td><td>Cancel; READY is no longer eligible</td><td>0</td><td>Inactive</td></tr><tr><td>READY then CANCEL</td><td>Start, then cancel</td><td>1</td><td>Inactive</td></tr></tbody></table>
<p>Reset initial state and configuration for every replay. Process the owner's sequence order and supply logged times without sleep or the laptop's current clock. Equal-time entries need distinct sequence numbers to determine order. Duplicate or missing sequences, or inconsistent duration time within a session, require marking the replay incomplete or rejecting it according to capture format. Event names cannot reconstruct physical ordering.</p>
<p>Assert no START after cancellation and compare the complete transition list. Also test READY before CANCEL and expect START→CANCEL. Iteration grouping may be part of replay input when activation depends on several loops. Output comparison reproduces logic on captured inputs; actual startup mechanics needs a separate test.</p>
<p><strong>Practice.</strong> READY and cancellation both occur at 65 ms, but cancellation has the smaller sequence number. Which executes first? Which assertion exposes a transient start despite an inactive final state?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=replay-event-order">Compare both event replays</a> · <a href="https://ftcprogrammingatlas.com/node/999530">Record enough data for reproducibility</a></p>
<h2>Practical verification source</h2><ul><li><a href="https://docs.deltacv.org/visionbench" target="_blank" rel="noopener noreferrer">VisionBench desktop vision documentation</a></li></ul></section>
<section><h2>Desktop vision: historical EOCV-Sim 3.8.3 example</h2><div data-atlas-embed="media" data-atlas-id="335" contenteditable="false"></div><p><a href="https://github.com/deltacv/VisionBench" target="_blank" rel="noopener noreferrer">Screenshot source and complete instructions</a></p></section>
</article>
<p>Atlas practice: <a href="https://ftcprogrammingatlas.com/node/999591">Your first complete autonomous routine</a>: two segments, a checkpoint and parking using Pedro Visualizer or MeepMeep.</p>
$english$),
  (999570, $english$
<article data-atlas-rewrite="deep-v2" data-atlas-clean="strict-v6">
<h2>Mechanism state machines: intake, transfer, jams and override</h2>
<p>Mechanisms have more than on/off behavior: an intake can be IDLE, INTAKE, HOLD, FEED, REVERSE, JAM_RECOVERY or FAULT. Scattered conditions make transitions difficult to reason about.</p>
<blockquote><p><strong>Intuition:</strong> Like an automatic transmission, each state follows explicit rules rather than shifting arbitrarily when two buttons are held.</p></blockquote>
<h2>Learning goals</h2><ul><li>Model explicit states.</li><li>Define transitions and entry actions.</li><li>Separate operator requests from hardware output.</li><li>Implement override with enforced limits.</li><li>Log state transitions.</li></ul>
<h2>Prerequisites</h2><ul><li>FTC state machines.</li><li>Intake jam detection and recovery.</li><li>Shooter-to-transfer timing and nonblocking shot cadence.</li></ul>
<h2>1. State versus request</h2>
<p>Gamepad input creates requests; the state machine decides output. This prevents a button handler from directly overwriting jam recovery's motor command.</p>
<h2>2. Entry actions</h2>
<p>On entry, retain stateStartNs and establish state outputs. Check exit conditions on each loop. Resolve the final state before committing hardware output, as described below.</p>
<h2>3. Priority</h2>
<p>Define priorities explicitly: for example, fault or emergency stop above manual override, then automation and idle. They must follow the state model rather than accidental if-statement order.</p>
<h2>4. Logging</h2>
<p>Record OLD_STATE→NEW_STATE and reason, so a transition into JAM_REVERSE can be explained afterward.</p>
<h2>Terms and units</h2>
<table><thead><tr><th>Term</th><th>Meaning</th></tr></thead><tbody><tr><td>State</td><td>Discrete subsystem mode</td></tr><tr><td>Transition</td><td>State change</td></tr><tr><td>Entry action</td><td>Action performed upon entering a state</td></tr><tr><td>Override</td><td>Operator takes control according to defined rules</td></tr><tr><td>Transition reason</td><td>Explicit cause of a state change</td></tr></tbody></table>
<h2>Worked hypothetical example</h2>
<p>INTAKE→JAM_STOP after high current persists for 150 ms. JAM_STOP→JAM_REVERSE after 80 ms. JAM_REVERSE→RETRY after 250 ms, then FORWARD after 200 ms. Once attempts are exhausted, the next jam produces FAULT. All durations are illustrative.</p>
<h2>Practical example</h2><div data-atlas-embed="code" data-atlas-id="2189"></div>
<h2>Second example: architecture</h2><div data-atlas-embed="code" data-atlas-id="2190"></div>
<h2>Diagnosis: symptom, cause, check and remedy</h2>
<table><thead><tr><th>Symptom</th><th>Likely cause</th><th>Check</th><th>Remedy</th></tr></thead><tbody><tr><td>Conflicting motor commands</td><td>Multiple writers</td><td>Search setPower calls</td><td>One output owner</td></tr><tr><td>Immediate FAULT transition</td><td>Transition condition</td><td>Transition logs</td><td>Correct the condition</td></tr><tr><td>Override leaves a motor running</td><td>Missing exit behavior</td><td>State timeline</td><td>Defined safeStop behavior</td></tr></tbody></table>
<h2>Mini-lab protocol</h2><ol><li>Draw states and transitions.</li><li>Give every edge a reason.</li><li>Establish one output owner.</li><li>Simulate gamepad and jam events.</li><li>Log 100 transitions.</li><li>Test stop and restart from every state.</li></ol>
<h2>Limits on design</h2><ul><li>Avoid twelve states for a mechanism with two behaviors.</li><li>Do not block while waiting inside a state.</li><li>Override must preserve safety invariants.</li></ul>
<h2>What to record</h2><ul><li>Requests do not write hardware directly.</li><li>Transition logs include reasons.</li><li>Each actuator has one owner.</li></ul>
<h2>Original sources and further reading</h2><ul><li><strong>Library:</strong> <a href="https://rr.brott.dev/docs/v1-0/actions/">Road Runner Actions</a> demonstrate cooperative stateful behavior.</li></ul>
<h2>Recap</h2><p>An explicit state, one output owner and transitions with reasons make mechanism behavior observable and testable.</p>
<h2>Check your understanding</h2><ol><li>Why should a gamepad request avoid directly writing motor power?</li><li>What does a transition reason add?</li><li>Which has priority: fault or override?</li></ol>
<h2>Practice</h2><p>Draw a real intake state diagram and identify outputs with two writers.</p><p><strong>Next:</strong> beam-break projectile detection.</p>
<h3>Decide priority when two events share an iteration</h3>
<p>A homing contact can reach confirmation duration while the operator cancels. Two independent if statements might first reset encoder origin and then stop the motor. Final power is zero, but coordinates have already changed. Stopping power and changing origin are distinct effects.</p>
<p>The lab policy first cancels motion and reset requests when STOP is active. Otherwise validate inputs and limits, then determine transitions and effects from one measurement snapshot. Log both motor command and one-shot events:</p>
<table><thead><tr><th>Inputs this iteration</th><th>Axis command</th><th>Zero-reference event</th></tr></thead><tbody><tr><td>Contact during seeking, confirmation not complete</td><td>Zero</td><td>None</td></tr><tr><td>Contact stable long enough, no cancellation</td><td>Zero</td><td>One reference event</td></tr><tr><td>Confirmable contact and STOP together</td><td>Zero</td><td>None</td></tr><tr><td>Contact remains pressed after confirmation</td><td>Zero in this diagnostic</td><td>None</td></tr></tbody></table>
<p>Test simultaneous inputs explicitly. A test checking only zero output would also pass the incorrect implementation. Assert reset emission and final state separately. If the adapter cannot complete origin change, the application must not mark coordinates valid merely because logic requested reset. A new homing request starts a new trial with its own timing.</p>
<p>On a stationary stand, record sample time, input sequence, state, command and zero event around transitions. Distinguish a confirmation blocked by policy from one never observed.</p>
<p><strong>Practice.</strong> If STOP arrives one iteration after confirmation, which completed effect can remain? What log evidence distinguishes the event orders?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=homing-contact-priority">Test simultaneous contact and STOP</a> · <a href="https://ftcprogrammingatlas.com/node/999576">Calculate the homing contact window</a></p>
<h2>Priorities, transitions and one hardware write</h2>
<p>At cycle start, read inputs and requests. Resolve fault/STOP, mechanical permission, then automation and authorized override. Determine final state, calculate output and only then write it. Writing FORWARD before processing jam adds a cycle of outdated command.</p>
<p>setState(next,reason,now) changes entry time only when next differs from current state. Holding the same button must not continuously restart a state timer. Measure durations from one nowNs; never sleep within a transition.</p>
<p>FAULT outranks override. The driver may request stop or an allowed reset, but manual control cannot bypass a mechanical limit. On disable, inform both FSM and actuator. Cutting only output can let an old internal timer resume an inappropriate state after enable.</p>
<p>The Intake Jam lesson's complete JamRecovery model can be tested without a motor by injecting time, enable, jam, sample validity and stop. Identical cycles produce identical state/output. Test STOP in every state, rejected reset while enabled, retry exhaustion and invalid samples.</p>
<p>A useful capture pairs video with time, OLD→NEW, reason, requested and applied outputs. Requested-versus-applied differences identify the interlock responsible for the final command.</p>
</article>
$english$)
) as translated(id, content)
on conflict (project_id, entity_type, entity_id, field_name, language) do nothing;

with labels(kind, id, node_id, title, copy) as (values
  ('snippet', 2136, 999566, $english$Field-to-robot transform$english$, $english$Complete FrameTransforms.java file. fieldToRobot rotates a vector by negative heading without translation. pointToOtherFrame rotates a point by angle, then adds origin (tx,ty). Forward/left axes, CCW positive, common units and radians.$english$),
  ('snippet', 2137, 999566, $english$Mecanum kinematics and normalization$english$, $english$Complete MecanumKinematics.java file. X-configured wheels in FL/FR/BL/BR order, forward-positive peripheral speed in m/s, omega in rad/s, and k=half-length+half-width in m. NormalizePowers is separate for dimensionless commands. Configure electrical directions at the boundary; ideal model without slip.$english$),
  ('snippet', 2168, 999567, $english$SDK 12 detection type guard$english$, $english$DetectionIdentity.java handles both SDK 12 subtypes. Cluster coverage is the percentage of members found, rather than a probability that position is correct.$english$),
  ('snippet', 2289, 999567, $english$Consume each AprilTag frame once$english$, $english$AprilTagFreshFrames.java distinguishes null (no new frame) from an empty list (a frame without accepted detections). Targets sharing a timestamp belong to one frame and are not automatically statistically independent. Create a new instance when rebuilding the camera.$english$),
  ('snippet', 2171, 999568, $english$Disable processing after a decision$english$, $english$VisionAfterDecision.java serves a one-time detection requirement. Retain the confirmed result and decision time in robot strategy before disabling its processor.$english$),
  ('snippet', 2172, 999568, $english$Close vision when finished$english$, $english$VisionOwner.java uses one owner and closes in finally; for FreshColorProcessor use processor::close. A closed portal cannot resume. Do not release an input Mat owned by the framework.$english$),
  ('snippet', 2175, 999569, $english$Desktop field transform test$english$, $english$Complete desktop AtlasFieldTransformDemo.java, Java 8 without FTC SDK. +X right, +Y forward, CCW heading positive; rotate the vector by negative heading. Compile with javac AtlasFieldTransformDemo.java and run java AtlasFieldTransformDemo. It is not a TeamCode OpMode.$english$),
  ('snippet', 2176, 999569, $english$Replay recorded sample timing$english$, $english$Complete desktop AtlasReplayDemo.java. Compile with javac AtlasReplayDemo.java; run java AtlasReplayDemo input.csv. Strict two-column numeric CSV: timestamp in seconds and velocity in ticks/s, without text cells. No argument uses synthetic data. Use recorded intervals, not computer execution speed. Reject duplicate/decreasing times and NaN/Infinity.$english$),
  ('snippet', 2189, 999570, $english$State transition helper$english$, $english$Method fragment for the FSM class with State enum, state and stateStartNs fields, and RobotLog import. Reentering the same state does not reset its timer. Transitions do not write hardware; calculate output from final state after fault, stop and request arbitration.$english$),
  ('snippet', 2190, 999570, $english$State output ownership$english$, $english$Loop fragment; the complete FSM is JamRecovery.java in the Intake Jam lesson. enabled, permit, stopRequested, faultLatched and sampleFresh come from owner arbitration. Override requests go through the FSM rather than another setPower writer. When permit becomes false, disable or stop the FSM too so an old timer cannot continue.$english$),
  ('media', 345, 999567, $english$Cluster: the target's logical reference$english$, $english$FIRST FTC Docs screenshot for BIOBUZZ. RED AUDIENCE labels describe target/cluster geometry; its defined origin can be an opening center rather than a sticker center. Verify metadata definition and orientation. Source: https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-apriltag-clusters/tech-tip-apriltag-clusters.html$english$),
  ('media', 335, 999569, $english$Desktop vision: historical EOCV-Sim 3.8.3 example$english$, $english$Historical screenshot from deltacv/VisionBench, formerly EOCV-Sim, showing input, pipeline, telemetry and tunables. It does not identify the latest version or measure the InfotronX robot. Source: https://github.com/deltacv/VisionBench$english$)
)
insert into public.atlas_translations
  (project_id, entity_type, entity_id, field_name, language, value, content_format)
select 'ftc-main', labels.kind, labels.id, translated.field, 'en', translated.value, 'plain'
from labels
cross join lateral (values ('title', labels.title),
  (case when labels.kind = 'snippet' then 'description' else 'caption' end, labels.copy)
) as translated(field, value)
where (labels.kind = 'snippet' and exists (
  select 1 from public.atlas_node_code_snippets s
  where s.project_id = 'ftc-main' and s.id = labels.id and s.node_id = labels.node_id
)) or (labels.kind = 'media' and exists (
  select 1 from public.atlas_node_media m
  where m.project_id = 'ftc-main' and m.id = labels.id and m.node_id = labels.node_id
))
on conflict (project_id, entity_type, entity_id, field_name, language) do nothing;

commit;

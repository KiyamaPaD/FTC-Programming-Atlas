-- English localization for acquisition, diagnostics, experimentation, and step response.
begin;

do $validate_sources$
begin
  if exists (
    select 1
    from (values
      (999491, '7fe4c1dc4c6fc90c703c9d8eb684277c'),
      (999492, '9c3f3c819e45bb4f982f5e1af8bfe3d7'),
      (999493, 'ded954f3d06c2b6fc680d421a31eb3c0'),
      (999494, 'ae236d7381aadfceb2ac32d23ffd1bbd'),
      (999495, '2af588771b93737bea6fcacf506e4330')
    ) as expected(id, hash)
    left join public.atlas_nodes n on n.project_id = 'ftc-main' and n.id = expected.id
    where md5(n.content) is distinct from expected.hash
  ) then
    raise exception 'A Romanian source in the acquisition and experiments cohort has changed';
  end if;
end
$validate_sources$;

insert into public.atlas_translations
  (project_id, entity_type, entity_id, field_name, language, value, content_format)
select 'ftc-main', 'node', translated.id, 'content', 'en', translated.content, 'html'
from (values
  (999491, $english$
<h2>REV Lynx — Bulk Caching AUTO vs MANUAL</h2>
<p>Reading eight encoders and several sensors in a loop costs bus transactions as well as CPU time. A bulk read lets the hub return a group of values together. Think of requesting one folder instead of sending someone out for each sheet. Reusing the folder helps until the contents are out of date.</p>
<p>After this lesson, you can compare AUTO and MANUAL, put <code>clearBulkCache()</code> in the correct place, identify stale data, and measure whether the change improved loop timing. Review FTC Runtime and the encoder lesson first.</p>
<h2>1. What Lynx does</h2>
<p>The Control Hub and Expansion Hub use the Lynx hardware and firmware system. Several eligible reads can share one bulk response. The bulk cache is the SDK’s temporary copy of that response. A stale value is an old observation that the code is still using.</p>
<h2>2. AUTO</h2>
<p>In the SDK 12 behavior discussed here, AUTO can invalidate its cache when an eligible command repeats within the same cache cycle. AUTO is a practical default. The SDK cannot infer the boundaries of your own logical loop.</p>
<h2>3. MANUAL</h2>
<p>Give one part of TeamCode ownership of the read phase. Invalidate each managed hub before reading the inputs, then pass the resulting snapshots to the rest of the code. The first eligible read after invalidation requests a new package for that hub. An omitted invalidation can leave every following read on that hub looking numerically valid while repeating old data.</p>
<h3>Track each hub’s acquisition</h3>
<p>Take a simulated 20 ms loop. Both hubs last acquired data at 60 ms. Hub A continues refreshing. Hub B misses four refreshes. Treat acquisitions as instantaneous for this example.</p>
<table><thead><tr><th>Iteration (ms)</th><th>Last A acquisition (ms)</th><th>Last B acquisition (ms)</th><th>B sample age (ms)</th></tr></thead><tbody><tr><td>80</td><td>80</td><td>60</td><td>20</td></tr><tr><td>100</td><td>100</td><td>60</td><td>40</td></tr><tr><td>120</td><td>120</td><td>60</td><td>60</td></tr><tr><td>140</td><td>140</td><td>60</td><td>80</td></tr><tr><td>160</td><td>160</td><td>160</td><td>0</td></tr></tbody></table>
<p>Two wheels moving forward at the same speed can appear to disagree. Odometry can infer a turn while B is stuck at 60 ms, then change abruptly when B catches up. Log the loop index and each hub’s acquisition sequence separately. If all you have is the time of the software call, record that limitation explicitly.</p>
<p><strong>Practice.</strong> What would odometry show if both hubs stopped refreshing? What motion would be missed? When the robot is stationary, which metadata can demonstrate that fresh packages are still arriving?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=bulk-cache-freshness">Simulate a missed refresh on one hub</a> · <a href="https://ftcprogrammingatlas.com/node/999492">Calculate when a sample expires</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/Hardware/10.2.0/com/qualcomm/hardware/lynx/LynxModule.BulkCachingMode.html">FTC Hardware 10.2.0 · BulkCachingMode</a></p>
<h2>4. Build a coherent snapshot</h2>
<p>Read eligible inputs together, form per-hub snapshots, compute outputs, then write them. Multiple values from one hub can share a response. Two hubs make two acquisitions with potentially different times, even inside one logical loop. Check failures for inputs used critically.</p>
<h2>5. Measure the timing and verify the readings</h2>
<p>Hold telemetry frequency, camera configuration and read sequence fixed when comparing AUTO and MANUAL. Track period mean, p95, maximum and read count. Measure read-phase duration separately from the period between loop starts. Restore prior modes in <code>finally</code>.</p>
<table><thead><tr><th>Term</th><th>Meaning</th></tr></thead><tbody><tr><td>Bulk read</td><td>Several values returned in one aggregated transaction</td></tr><tr><td>Cache</td><td>Temporary copy of values already read</td></tr><tr><td>Stale</td><td>An observation that has exceeded the allowed age</td></tr><tr><td>AUTO</td><td>The SDK manages cache invalidation</td></tr><tr><td>MANUAL</td><td>TeamCode explicitly chooses when to invalidate</td></tr></tbody></table>
<p><strong>Hypothetical calculation.</strong> If three subsystems each request four encoders, there are 12 requests at the Java level. Eligible reads can reuse the bulk package. Skip the next cycle’s clear in MANUAL and all 12 may return the previous package.</p>
<h3>Initialize and clear MANUAL caching</h3><div data-atlas-embed="code" data-atlas-id="2148"></div>
<h3>Time the read phase</h3><div data-atlas-embed="code" data-atlas-id="2149"></div>
<table><thead><tr><th>Symptom</th><th>Likely cause</th><th>Check</th><th>Action</th></tr></thead><tbody><tr><td>Encoder freezes for several loops</td><td>Missed invalidation</td><td>Log cache mode and acquisition sequence</td><td>Clear at the start of the cycle</td></tr><tr><td>MANUAL does not improve timing</td><td>Bottleneck elsewhere</td><td>Profile separate phases</td><td>Keep the simpler mode if timing is equivalent</td></tr><tr><td>Subsystem observations disagree</td><td>Different acquisition times or inconsistent cache ownership</td><td>Inspect the read phase</td><td>Distribute snapshots from a single owner</td></tr><tr><td>Several subsystems clear the same cache</td><td>Fragmented ownership</td><td>Find each call to clearBulkCache</td><td>Put invalidation in one place</td></tr></tbody></table>
<h3>Run the comparison</h3><ol><li>Record 30 seconds of loop timing in AUTO.</li><li>Record the read sequence and count.</li><li>Switch to MANUAL in the central read phase.</li><li>Repeat under the same conditions.</li><li>Move the encoders and confirm that all expected observations update.</li><li>Compare mean, p95 and maximum. Keep the mode that meets the timing and correctness requirements with clear ownership.</li></ol>
<p><strong>Check your understanding.</strong> Which omission can freeze a measurement? Why can coherent observations help odometry? Which timing statistics would you show to support a claimed improvement?</p>
<ul><li><a href="https://docs.revrobotics.com/duo-control/programming/using-bulk-read">REV — Using Bulk Read</a></li><li><a href="https://javadoc.io/doc/org.firstinspires.ftc/Hardware/12.0.0">FTC Hardware 12 Javadocs</a></li></ul>
<h2>What goes into the cache?</h2>
<p>Eligible inputs include encoder values and selected digital and analog data. ADC-backed battery voltage and motor current in the reference implementation and I²C transactions can use separate commands. OFF bypasses this reuse for eligible reads, although an individual SDK operation may still use a bulk-format reply. <code>getBulkData()</code> explicitly requests fresh bulk data and clears the cache. Repeated calls in separate subsystems can undo the traffic savings.</p>
<p><a href="https://javadoc.io/static/org.firstinspires.ftc/Hardware/12.0.0/com/qualcomm/hardware/lynx/LynxModule.html" target="_blank" rel="noopener noreferrer">SDK 12 — LynxModule</a></p>
<h3>AUTO bulk caching</h3><p>Complete SDK 12 passive diagnostic. Turn the free shafts by hand. The utility restores previous caching modes and records software read times.</p><div data-atlas-embed="code" data-atlas-id="1990" contenteditable="false"></div>
<h3>MANUAL caching with one clear per hub</h3><p>Complete SDK 12 passive diagnostic. One owner clears each hub before the reads and restores all prior modes in <code>finally</code>.</p><div data-atlas-embed="code" data-atlas-id="1991" contenteditable="false"></div>
<h3>Loop timing monitor</h3><p>Complete Java file. A separate flag marks initialization because <code>System.nanoTime()</code> may be negative. Exclude nonpositive intervals, reset at START and report windows of 100 observations alongside tail timing metrics.</p><div data-atlas-embed="code" data-atlas-id="1992" contenteditable="false"></div>
<h3>Model the number of requests</h3><p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=bulk-timing">Bulk reading and latency simulator</a></p><p>Count transactions outside the bulk package separately. If a localization library owns its cache, inspect that ownership before adding another clear. With the same workload, compare the distribution and peak of loop periods.</p>
$english$),
  (999492, $english$
<h2>Data Validity &amp; Freshness — null, NaN, and stale data</h2>
<p>A thermometer can display yesterday’s 22°C without a visible fault. A robot can likewise receive a value that fits its Java type and still make a bad control decision. Check whether the observation exists, whether its value is finite, whether it is fresh enough, and whether it is physically plausible. Review telemetry and FTC Runtime first.</p>
<h2>1. null</h2><p>A null reference means an object is absent. Decide beforehand what the mechanism should do when that input is missing. Depending on the task, it can stop, switch sensors or hold a previously valid value for a defined interval.</p>
<h2>2. NaN and infinity</h2><p><code>Double.isFinite()</code> rejects both infinities and NaN. Check before the number enters the calculation so invalid values cannot propagate through PID, pose or telemetry. A numeric zero may also be an uninitialized default, so record acquisition status separately.</p>
<h2>3. Freshness</h2><p>A stationary encoder can return the same value on two fresh reads. The same value can also come from a cache while the encoder is moving. Record the value and its acquisition time as different fields.</p>
<h3>Compute age from the acquisition</h3>
<p>Use the same monotonic clock for the acquisition time \(t_{\mathrm{acq}}\) and the control decision time \(t_{\mathrm{now}}\). A simple inclusive deadline accepts the observation when:</p>
<p>\[a=t_{\mathrm{now}}-t_{\mathrm{acq}},\qquad 0\le a\le T_{\max}.\]</p>
<p>A package captured at 60 ms is 40 ms old at 100 ms and 60 ms old at 120 ms. At a 40 ms limit, the first read passes and the second expires. In <code>FreshDouble</code>, call <code>update</code> with the acquisition time of a confirmed new reading. Preserve that same time whenever the observation is reused.</p>
<h3>Pick a deadline from the error budget</h3>
<p>With speed bounded by \(v_{\max}\), the robot can travel at most \(v_{\max}a\) while the sample ages. Allocate \(\Delta x_{\max}\) to this source of position error:</p>
<p>\[T_{\max}=\frac{\Delta x_{\max}}{v_{\max}},\qquad v_{\max}>0.\]</p>
<p>With a 6 cm allowance and a speed of 1.5 m/s, \(0.06/1.5=0.04\,\mathrm{s}=40\,\mathrm{ms}\). Allow separately for measurement error, slip and heading. Unknown acquisition time leaves the actual age unknown. <strong>Practice.</strong> Recompute the limit at 3 m/s. Two fresh observations have equal positions and different timestamps. Which timestamp belongs to the newer observation?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=bulk-cache-freshness">Compare the age limit with the sample age</a> · <a href="https://ftcprogrammingatlas.com/node/999491">See how Lynx can reuse a package</a> · <a href="https://docs.oracle.com/javase/8/docs/api/java/lang/System.html#nanoTime--">Java · System.nanoTime</a></p>
<h2>4. Plausibility</h2><p>Check semantic limits that fit the sensor and task, such as feasible velocity, field boundaries, a minimum usable detection size and plausible changes in heading.</p>
<h2>5. Fallback</h2><p>Specify the response to a rejected sample before a match. You can ignore a frame, use odometry, stop a mechanism or hold the last command for a limited time. Log the rejection reason and check how the system recovers.</p>
<table><thead><tr><th>Term</th><th>Meaning</th></tr></thead><tbody><tr><td>Finite</td><td>A number other than NaN and either infinity</td></tr><tr><td>Freshness</td><td>How recently the observation was obtained</td></tr><tr><td>Plausibility gate</td><td>A test against physical or task-specific limits</td></tr><tr><td>Fallback</td><td>The chosen behavior when the measurement gate fails</td></tr></tbody></table>
<p><strong>Hypothetical vision example.</strong> A pose captured at 10.000 s reaches the control decision at 10.180 s. The age is 180 ms. At 2 m/s the robot can travel 0.36 m in that time, so applying the pose at the current time can cause a large correction.</p>
<h3>Finite and fresh measurement guard</h3><div data-atlas-embed="code" data-atlas-id="2150"></div>
<h3>Telemetry for rejection reasons</h3><div data-atlas-embed="code" data-atlas-id="2151"></div>
<table><thead><tr><th>Symptom</th><th>Possible cause</th><th>Check</th><th>Action</th></tr></thead><tbody><tr><td>Occasional control jump</td><td>Nonfinite measurement or glitch</td><td>Raw data plus finite check</td><td>Reject invalid samples</td></tr><tr><td>Vision pulls the estimate backward</td><td>Old frame</td><td>Timing and latency</td><td>Apply an age gate or account for delay</td></tr><tr><td>Constant value</td><td>Rest or a stale cache</td><td>Acquisition sequence and time</td><td>Use the fallback if validity or freshness fails</td></tr><tr><td>Impossible pose</td><td>Incorrect transform or outlier</td><td>Field bounds and difference from the prediction</td><td>Gate the result</td></tr></tbody></table>
<h3>Exercise the failure cases</h3><ol><li>Define the validity, freshness and plausibility requirements for each input.</li><li>Inject NaN, null and stale data into test code.</li><li>Check the fallback while the robot is stationary.</li><li>Count rejections by reason.</li><li>Test recovery when readings become valid again.</li></ol>
<p><strong>Practice.</strong> Implement a <code>ValidMeasurement&lt;T&gt;</code> wrapper with value, timestamp and reason or freshness state. Explain why zero can be misleading, how to choose max age and what you would log for each rejection. Give every fallback a clear condition for release.</p>
<ul><li><a href="https://ftc-docs.firstinspires.org/en/latest/apriltag/vision_portal/visionportal_cpu_and_bandwidth/visionportal-cpu-and-bandwidth.html">FIRST — VisionPortal CPU and Bandwidth</a></li><li><a href="https://pedropathing.com/docs/pathing/guide/debugging">Pedro Pathing — Debugging</a></li></ul>
<h2>Validate the same observation you will use</h2>
<table><thead><tr><th>Case</th><th>Decision</th></tr></thead><tbody><tr><td>Observation received with timestamp zero</td><td>Potentially valid. Track receipt using a flag.</td></tr><tr><td>Future timestamp or negative maximum age</td><td>Reject.</td></tr><tr><td>NaN limits or minimum greater than maximum</td><td>Reject the policy.</td></tr><tr><td>Valid LLResult with nonfinite tx/ty</td><td>Reject for tx/ty-based control.</td></tr></tbody></table>
<p>Use the exact <code>LLResult</code> accepted by <code>getFreshTarget()</code>. In SDK 12, <code>getStaleness()</code> is based on local wall-clock time and receipt of the result. Full capture-to-use age includes more stages. Keep <code>getControlHubTimeStampNanos()</code> and <code>System.nanoTime()</code> in separate clock domains.</p>
<h3>Fresh numeric measurement</h3><p>The helper accepts same-clock acquisition time, distinguishes a zero timestamp from absence, and returns <code>Long.MAX_VALUE</code> for future or missing samples.</p><div data-atlas-embed="code" data-atlas-id="1993" contenteditable="false"></div>
<h3>Valid and fresh Limelight result</h3><p>Retain the accepted result instance. Validate pose separately if you need it.</p><div data-atlas-embed="code" data-atlas-id="1994" contenteditable="false"></div>
<h3>Fail-safe measurement gate</h3><p>Pass a measurement to the controller when it is finite, in range and sufficiently recent.</p><div data-atlas-embed="code" data-atlas-id="1995" contenteditable="false"></div>
<ul><li><a href="https://javadoc.io/static/org.firstinspires.ftc/Hardware/12.0.0/com/qualcomm/hardware/limelightvision/LLResult.html" target="_blank" rel="noopener noreferrer">FTC SDK 12 — LLResult</a></li><li><a href="https://docs.oracle.com/javase/8/docs/api/java/lang/System.html#nanoTime--" target="_blank" rel="noopener noreferrer">Java — System.nanoTime</a></li></ul>
$english$),
  (999493, $english$
<h2>REV Hardware Client — firmware, logs, backup, and diagnostics</h2>
<p>REV Hardware Client is the service tool for supported devices and their software, configuration and logs. Android Studio is where you build TeamCode. Git records the source history. Keeping those roles straight helps locate the cause when the robot changes behavior after an update.</p>
<p>Review FTC hardware wiring and RobotLog first. By the end you can record a version matrix, preserve incident evidence and test a single component change.</p>
<h2>1. Firmware and TeamCode</h2><p>Firmware runs inside devices such as the hubs. TeamCode runs under the Robot Controller app. A firmware or compatibility change can affect the robot even when its TeamCode commit stays the same. Record each component independently.</p>
<h2>2. Logs</h2><p>After an incident, export the logs while you know the relevant time window. Record the approximate time, OpMode, battery, device and action that preceded the fault. Preserve both the relevant excerpt and the original log.</p>
<h2>3. Backup and configuration</h2><p>Use the supported backup and export functions and inspect the resulting archive. Keep the TeamCode source and its release versions in Git.</p>
<h2>4. Plan and verify an update</h2><p>Schedule updates with enough time to test. Record the SDK or RC app, DS app, both operating systems, each hub firmware and relevant library versions. Run the same short hardware test after each supported change.</p>
<h3>Separate the Driver Hub OS and Driver Station app</h3>
<p>Record the two component versions before and after changes. Retain the same Robot Controller version and TeamCode commit, gamepad, USB port and test procedure. Changing the cable introduces another variable.</p>
<table><thead><tr><th>Trial</th><th>Driver Hub OS</th><th>Driver Station app</th><th>Hypothetical outcome</th></tr></thead><tbody><tr><td>1 · Baseline</td><td>Old</td><td>Old</td><td>Fail</td></tr><tr><td>2 · OS alone</td><td>New</td><td>Old</td><td>Pass</td></tr><tr><td>3 · App alone</td><td>Old</td><td>New</td><td>Untested</td></tr><tr><td>4 · Both</td><td>New</td><td>New</td><td>Pass</td></tr></tbody></table>
<p>Trial 2 shows that the OS update was sufficient for this test with the old app under the recorded conditions. Trial 3 leaves open whether the app update alone would have been sufficient. With only trials 1 and 4, the results would also fit an app effect or an interaction between components.</p>
<p>Check that the manufacturer supports the intermediate combination. Leave unsupported or unavailable combinations untested and limit the conclusions to trials you can run. For intermittent outcomes keep each attempt with its conditions.</p>
<p><strong>Practice.</strong> Suppose trials 2 and 3 both fail and trial 4 passes. Which combinations can you describe as passing? How does a different USB port in trial 4 affect the comparison?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=driver-hub-update-matrix">Compare the complete matrix with a simultaneous update</a> · <a href="https://ftcprogrammingatlas.com/node/999573">Review the gamepad test procedure</a> · <a href="https://docs.revrobotics.com/rev-hardware-client/duo/driver-hub/update">REV — Individual updates in Hardware Client</a></p>
<table><thead><tr><th>Term</th><th>Meaning</th></tr></thead><tbody><tr><td>Firmware</td><td>Software inside the device</td></tr><tr><td>Robot Controller app</td><td>The robot’s Android runtime</td></tr><tr><td>TeamCode</td><td>The team’s robot program</td></tr><tr><td>Log</td><td>Timestamped record of runtime events</td></tr></tbody></table>
<h3>Version matrix template</h3><p>Fill in the component versions and TeamCode commit for each incident.</p><div data-atlas-embed="code" data-atlas-id="2152"></div>
<table><thead><tr><th>Symptom</th><th>Possible cause</th><th>Check</th><th>Action</th></tr></thead><tbody><tr><td>Unexplained crash</td><td>Firmware, app or runtime</td><td>Client logs and RobotLog</td><td>Correlate timestamps</td></tr><tr><td>Robot changes behavior after an update</td><td>Compatibility or component regression</td><td>Version matrix and repeatable test</td><td>Use a manufacturer-supported recovery path and retest</td></tr><tr><td>Configuration unavailable</td><td>Missing backup</td><td>Check the exported archive</td><td>Restore through the supported procedure</td></tr></tbody></table>
<h3>Work through an incident</h3><ol><li>Record versions and collect the incident logs.</li><li>Export a backup where supported.</li><li>Change a single component.</li><li>Run the hardware smoke test.</li><li>Save the new logs and commit reference.</li><li>Repeat the relevant test before closing the incident.</li></ol>
<p><strong>Check your understanding.</strong> Which changes can affect the robot without a TeamCode commit? Why include a version matrix? When is an update poorly timed? Create an incident template with the matrix, incident time and log path.</p>
<ul><li><a href="https://docs.revrobotics.com/rev-hardware-client">REV Hardware Client</a></li><li><a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/using_log_files/using-log-files.html">FIRST — Using Log Files</a></li></ul>
<h2>Build a hub inventory and diagnostic snapshot</h2>
<p>Save the matrix and backup before changing versions. Follow the vendor’s supported recovery path if downgrade is needed. Check wiring and measurements even when the warning list is empty.</p><div data-atlas-embed="media" data-atlas-id="329" contenteditable="false"></div>
<p><a href="https://docs.revrobotics.com/rev-hardware-client/duo/control-hub/restore" target="_blank" rel="noopener noreferrer">Image source — REV Hardware Client backup confirmation</a></p><p>The screenshot lists files handled by the illustrated client version. Verify what your archive includes. Restore can overwrite files, so start diagnosis by gathering evidence.</p>
<h3>Hub firmware inventory</h3><p>Lists Lynx modules, addresses, firmware versions and connection information through the FTC SDK.</p><div data-atlas-embed="code" data-atlas-id="1996" contenteditable="false"></div>
<h3>Hub warning snapshot</h3><p>Shows warnings exposed through <code>LynxModule</code>. Use it alongside Log Viewer and Self-Inspect as appropriate.</p><div data-atlas-embed="code" data-atlas-id="1997" contenteditable="false"></div>
<h3>Hub electrical snapshot</h3><p>Reads input voltage, current and temperature for each Lynx module.</p><div data-atlas-embed="code" data-atlas-id="1998" contenteditable="false"></div>
$english$),
  (999494, $english$
<h2>Experimentation &amp; Reproducibility — CSV, A/B/A, and Utility OpModes</h2>
<p>When six configurations look good, run a comparison another teammate could repeat. Define the outcome before looking at the data, hold the conditions fixed and keep enough evidence to reconstruct the test. Review telemetry and the step-response lesson to choose your measurements.</p>
<h2>1. Write a hypothesis</h2><p>For example, changing one setting should shorten settling time while keeping overshoot below a named limit. Put units, tolerance and success criteria in the protocol.</p>
<h2>2. Control the other variables</h2><p>Use the same battery condition, load, mechanism, distance and game piece. Record changes that might also explain the result.</p>
<h2>3. Compare A/B/A</h2><p>Run configuration A first, then B, then A again. A1 and A2 are separate blocks using configuration A. A changed A2 can reveal drift, battery or temperature effects. Matching A blocks support a comparison while still leaving some order effects possible.</p>
<h2>4. Use focused Utility OpModes</h2><p>Use a small test OpMode, such as <code>TestShooterRecovery</code>, <code>TestPinpointSpin</code> or <code>TestVisionLatency</code>. Isolating the measurement limits unrelated actions and makes the sequence easier to repeat.</p>
<h3>Compare loop overruns across A/B/A</h3>
<p>To test whether less frequent telemetry reduces clusters of delays, specify the workload, run duration, observations and period budget first. Change only telemetry frequency. Record any missing samples because missing rows can break a measured streak.</p>
<p>For each run, keep the total count, mean, p95, maximum, fraction over budget and longest consecutive overrun streak. Here the nearest-rank p95 uses \(j=\lceil0.95N\rceil\) in ascending order. With 100 periods, read the 95th value. Document the convention, since some tools interpolate. Sort a copy and preserve the original order for streaks.</p>
<table><thead><tr><th>Synthetic run</th><th>Mean</th><th>p95</th><th>Maximum</th><th>Over 20 ms</th><th>Longest streak</th></tr></thead><tbody><tr><td>A1</td><td>8.8 ms</td><td>8 ms</td><td>28 ms</td><td>4/100</td><td>4</td></tr><tr><td>B</td><td>8.8 ms</td><td>8 ms</td><td>28 ms</td><td>4/100</td><td>1</td></tr><tr><td>A2</td><td>8.8 ms</td><td>8 ms</td><td>28 ms</td><td>4/100</td><td>4</td></tr></tbody></table>
<p>Only clustering changes here. Real comparisons require repeated runs and consistent thresholds. One run containing 100 periods is one run. Summarize the outcomes by block and investigate order effects if A2 already resembles B.</p>
<p>Use <code>run_id,block,loop_index,elapsed_ms,period_ms,missing_samples</code>. Keep the plot axes and budget consistent. If correlating overruns with telemetry, log scheduled updates on the same clock.</p>
<p><strong>Practice.</strong> What would you report if p95 fell in B and its longest streak increased? What can sorted periods tell you about the order of delays?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=loop-overrun-clusters">See what disappears when sample order is lost</a> · <a href="https://ftcprogrammingatlas.com/node/999524">Measure loop period and overrun streaks</a> · <a href="https://itl.nist.gov/div898/handbook/prc/section2/prc262.htm">NIST — Ranks and percentiles</a></p>
<h2>5. Capture CSV with timestamps</h2><p>Use a bounded buffer and write after the trial or on a suitable separate path. Report dropped samples. Name unit-bearing columns and use a monotonic time reference for elapsed times.</p>
<table><thead><tr><th>Term</th><th>Meaning</th></tr></thead><tbody><tr><td>Baseline</td><td>Reference configuration</td></tr><tr><td>Independent variable</td><td>What you deliberately change</td></tr><tr><td>Outcome metric</td><td>What you measure</td></tr><tr><td>Confounder</td><td>Another change that can explain the outcome</td></tr><tr><td>A/B/A</td><td>Baseline, variant, return to baseline</td></tr></tbody></table>
<p><strong>Hypothetical recovery test.</strong> A1 at \(P=0.10\) gives a median of 0.38 s. B at \(P=0.12\) gives 0.29 s. A2 gives 0.40 s. B is worth investigating. Include counts and spreads before drawing a conclusion. If A2 gives 0.25 s, inspect the battery or mechanism before attributing the change to the gain.</p>
<h3>Timestamped sample object</h3><div data-atlas-embed="code" data-atlas-id="2153"></div>
<h3>Record the conditions at the start</h3><div data-atlas-embed="code" data-atlas-id="2154"></div>
<table><thead><tr><th>Symptom</th><th>Possible cause</th><th>Check</th><th>Action</th></tr></thead><tbody><tr><td>B looks better once</td><td>Chance or noise</td><td>Repeated runs</td><td>Compare distributions</td></tr><tr><td>A2 differs from A1</td><td>Confounding change</td><td>Battery, temperature and mechanics</td><td>Record the change and repeat as needed</td></tr><tr><td>CSV has gaps</td><td>Blocking I/O or dropped samples</td><td>Loop timing and buffer count</td><td>Move file writes out of the control loop</td></tr><tr><td>Version unknown</td><td>Missing provenance</td><td>Commit and config ID</td><td>Include them with the data</td></tr></tbody></table>
<h3>Plan a repeatable test</h3><ol><li>Write the hypothesis and measures.</li><li>Save the reference configuration.</li><li>Run at least five baseline trials.</li><li>Test B in the same conditions.</li><li>Restore A.</li><li>Plot the outcomes and summarize median and range.</li><li>Keep data, versions, failures and any exclusions specified by the protocol.</li></ol>
<p><strong>Practice.</strong> Design an A/B/A experiment for transfer delay. Specify CSV columns before running it and explain what an unexpected A2 would imply. Use a measure of variability and count failures as well as successes.</p>
<ul><li><a href="https://rr.brott.dev/docs/v1-0/tuning">Road Runner — Tuning</a></li><li><a href="https://pedropathing.com/docs/pathing/faq">Pedro Pathing — Troubleshooting</a></li></ul>
<h2>Lab with 15 comparable trials</h2>
<p>Run five trials per block with the same recovery-time definition. The sequence keeps A and B configurations distinct from the A1, B and A2 block labels.</p>
<table><thead><tr><th>Stage</th><th>Record</th><th>Verify</th></tr></thead><tbody><tr><td>Before</td><td>Commit, configuration, battery, load, recovery threshold</td><td>One deliberate setting change</td></tr><tr><td>During</td><td>Monotonic time, target and measured ticks/s, output, V, A, events</td><td>Units, valid samples and actual rate</td></tr><tr><td>After</td><td>Median, spread, trial count and failures</td><td>How closely A2 repeats A1</td></tr></tbody></table>
<p>Report buffer losses. Sequential reads can have different acquisition times. Keep a plot with common axes and a photograph showing the setup so someone else can reconstruct it.</p><p><a href="https://docs.oracle.com/javase/8/docs/api/java/lang/System.html#nanoTime--" target="_blank" rel="noopener noreferrer">Java 8 — Monotonic nanoTime clock</a></p>
<h3>Experiment sample record</h3><p>The Java 8 example preserves nonfinite values as invalid markers, escapes the CSV condition field and documents speed in ticks/s.</p><div data-atlas-embed="code" data-atlas-id="1999" contenteditable="false"></div>
<h3>A/B/A trial sequencer</h3><p>Use it to label trials. The operator applies and checks the configuration. <code>advance()</code> returns false after the last trial.</p><div data-atlas-embed="code" data-atlas-id="2000" contenteditable="false"></div>
<h3>Utility OpMode for a supported motor</h3><p>The SDK 12 example is disabled by default. Secure the horizontal mechanism. A enables hold-to-run after release, and BACK stops the test. The 0.25 power is illustrative. <code>RUN_WITHOUT_ENCODER</code> permits speed measurement with open-loop motor command. Check travel and temperature separately.</p><div data-atlas-embed="code" data-atlas-id="2001" contenteditable="false"></div>
$english$),
  (999495, $english$
<h2>Step Response &amp; Tuning Lab — rise time, overshoot, and settling</h2>
<p>A repeatable step test lets you compare how quickly a mechanism responds, how far it passes the target and how steadily it holds it. Review PID, FTC Dashboard and experimental design before running the test.</p>
<h2>1. Apply a step</h2><p>Start from a stable condition, then change the target quickly. A flywheel test might go from 0 to 1,500 ticks/s or from 1,400 to 1,600. A lift can move from a low position to a higher one within its safe travel.</p>
<h2>2. Rise time</h2><p>Measure the elapsed time between specified response thresholds, commonly 10% and 90% of the change. Declare the convention before testing.</p>
<h2>3. Overshoot</h2><p>Measure the largest excursion beyond the target in the direction of the step. Report it in measurement units or as a percentage of step amplitude.</p>
<h2>4. Settling time</h2><p>Report the first entry after which the response stays in the defined tolerance band for the required observed interval. State the band and how long you observed.</p>
<h2>5. Steady-state error</h2><p>Estimate the error after the transient. A persistent offset can point to friction, insufficient feedforward or a justified need for integral action.</p>
<h2>6. Repeat under controlled conditions</h2><p>Battery, temperature and load can change the outcome. Repeat the step and report the distribution.</p>
<table><thead><tr><th>Measure</th><th>Meaning</th></tr></thead><tbody><tr><td>Step</td><td>Sudden target change</td></tr><tr><td>Rise time</td><td>Time between two progress thresholds</td></tr><tr><td>Overshoot</td><td>Largest excursion past the target</td></tr><tr><td>Settling time</td><td>Entry time associated with staying in tolerance</td></tr><tr><td>Steady-state error</td><td>Error in the settled regime</td></tr></tbody></table>
<p><strong>Hypothetical step.</strong> Raise the target from 1,000 to 1,500 ticks/s. Thresholds are 1,050 and 1,450. Crossings at 0.08 s and 0.31 s give \(t_{\mathrm{rise}}=0.31-0.08=0.23\,\mathrm{s}\). A peak at 1,560 gives \(\frac{1560-1500}{1500-1000}\cdot100\%=12\%\).</p>
<h3>Save a row for every step-response sample</h3><div data-atlas-embed="code" data-atlas-id="2130"></div>
<h3>Detect settling in the loop</h3><div data-atlas-embed="code" data-atlas-id="2131"></div>
<table><thead><tr><th>Symptom</th><th>Possible cause</th><th>Check</th><th>Action</th></tr></thead><tbody><tr><td>Fast rise and high overshoot</td><td>Aggressive commands or too little damping</td><td>P, feedforward and output near target</td><td>Review damping, profile and constraints</td></tr><tr><td>Noisy graph</td><td>Sampling, telemetry or sensor noise</td><td>Raw and filtered values, loop period</td><td>Fix the measurement chain before tuning</td></tr><tr><td>Settling varies between trials</td><td>Battery, mechanics or conditions</td><td>Voltage, temperature and load</td><td>Hold conditions fixed</td></tr><tr><td>Good metrics and poor task result</td><td>Metrics omit task disturbances</td><td>Test with robot task conditions</td><td>Include real load and disturbances</td></tr></tbody></table>
<h3>Run the experiment</h3><ol><li>Define the initial and final targets and settling band.</li><li>Log timestamp, target, measurement, applied output and voltage at minimum.</li><li>Run at least five comparable trials for each configuration.</li><li>Compute rise time, overshoot, settling, and final-window error.</li><li>Change a single setting, then return to A to check whether its results repeat.</li></ol>
<p><strong>Check your understanding.</strong> Why must settling account for later exits? What could confound an A/B comparison? Explain why the step amplitude is the denominator for percentage overshoot. Run five identical tests and report the mean and maximum for rise time and overshoot. Use task-specific tests as well for 2D path following.</p>
<ul><li><a href="https://rr.brott.dev/docs/v1-0/tuning">Road Runner — Tuning</a></li><li><a href="https://gm0.org/en/latest/docs/software/concepts/control-loops.html">Game Manual 0 — Control Loops</a></li></ul>
<h2>Measure upward and downward steps consistently</h2>
<p>Let \(y_0\) be initial output and \(r_1\) the final target. For nonzero \(\Delta=r_1-y_0\), use \(q=(y-y_0)/\Delta\). Progress starts at 0 and approaches 1 in either direction. Rise time is \(t(q=0.9)-t(q=0.1)\) using the declared crossing convention.</p>
<p>For a downward step from 1,500 to 1,000 ticks/s, the 10% and 90% thresholds are 1,450 and 1,050. A minimum of 940 is a 60 ticks/s excursion, or 12% of the 500 ticks/s step. The general formula is \(\mathrm{Overshoot}\,[\%]=100\max(0,\max_t q(t)-1)\).</p>
<p>Suppose the response enters the band at 0.40 s and the hold is 0.20 s. At 0.60 s you can confirm the 0.40 s entry. A later exit at 0.70 s invalidates that confirmation. READY expresses an online condition for the task. Experimental settling is conditional on the observed time span.</p>
<p>Average target minus measurement over a predeclared late window and report the spread. If there is drift or continued oscillation, describe it. The example tracker interpolates between bracketing samples and returns NaN for rise time if the initial sample has already passed a needed threshold. A NaN, unordered time or gap longer than 250 ms invalidates its trial.</p>
<p>Plot target and measured speed in ticks/s against time. On aligned plots include requested command, applied command and voltage. Mark the step and any disturbance. Retain failed trials, load, voltage and sample loss.</p>
<h3>Calculate metrics from the same six samples</h3>
<p>This synthetic response begins at 1,000 TPS. The target is 1,500 TPS and \(q=(y-1000)/500\). The 1,050 and 1,450 TPS thresholds lie between samples. Linear interpolation estimates each crossing.</p>
<table><thead><tr><th>Time (s)</th><th>Speed (TPS)</th><th>Progress q</th></tr></thead><tbody><tr><td>0.000</td><td>1,000</td><td>0.00</td></tr><tr><td>0.070</td><td>1,100</td><td>0.20</td></tr><tr><td>0.250</td><td>1,400</td><td>0.80</td></tr><tr><td>0.400</td><td>1,550</td><td>1.10</td></tr><tr><td>0.500</td><td>1,490</td><td>0.98</td></tr><tr><td>0.625</td><td>1,505</td><td>1.01</td></tr></tbody></table>
<p>The 10% crossing is midway between the first two samples at 0.035 s. The 90% crossing is one third of the way from \(q=0.80\) to \(q=1.10\), at \(0.250+(0.400-0.250)/3=0.300\) s. Rise time is \(0.300-0.035=0.265\) s. The largest observed sample is 50 TPS over target, or 10%. An unsampled peak can be higher.</p>
<p>For a ±30 TPS band, the 0.400 s sample is outside. At 0.625 s the first subsequent in-band sample, from 0.500 s, has passed a 0.125 s hold on the observed data. Report 0.500 s as confirmed entry under these sampling assumptions. Sparse data can miss excursions.</p>
<p><code>riseTime()</code> interpolates crossings. <code>overshootPercent()</code> uses the sampled peak. <code>getSettleTime()</code> reports the first sample of the confirmed observed stay. Each metric has a different sensitivity to missing or irregular samples.</p>
<p><strong>Practice.</strong> Remove the 0.400 s sample. Find the observed peak and estimate the 90% crossing again. Which crossing is unknown if the recording starts at 1,100 TPS?</p><p><a href="https://ftcprogrammingatlas.com/node/999627">See how the same poles can give different overshoot</a></p>
<h3>Repeatable step target</h3><p>The pure helper uses seconds since trial START. <code>hasStepped</code> is a persistent state after the change. Track the rising edge separately for an event marker.</p><div data-atlas-embed="code" data-atlas-id="2002" contenteditable="false"></div>
<h3>Dashboard step-response packet</h3><p>The source records compilation with FTC Dashboard 0.6.0. Set <code>stepEvent</code> on the change iteration and limit the send rate. Save CSV separately and specify units in the protocol.</p><div data-atlas-embed="code" data-atlas-id="2003" contenteditable="false"></div>
<h3>Step-response metrics tracker</h3><p>Recreate the tracker for each trial. It accepts both step directions and requires increasing times with gaps of at most 0.25 s. Settling remains conditional on the data observed so far.</p><div data-atlas-embed="code" data-atlas-id="2004" contenteditable="false"></div>
<h3>Three damping regimes</h3><div data-atlas-embed="media" data-atlas-id="338" contenteditable="false"></div><p>The WPILib illustration plots position in metres against time in seconds. Orange is underdamped, green is overdamped, red is critically damped and blue is the target. The comparison describes the illustrated model. <a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/introduction/introduction-to-pid.html" target="_blank" rel="noopener noreferrer">WPILib source and explanation</a></p>
<h3>Explore pole placement</h3><p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=poles">Second-order system simulator</a></p>
$english$)
) as translated(id, content)
on conflict (project_id, entity_type, entity_id, field_name, language) do nothing;

with labels(kind, id, field, value) as (
  values
  ('snippet', 1990, 'title', $english$AUTO bulk caching$english$),
  ('snippet', 1990, 'description', $english$Complete SDK 12 passive diagnostic, BulkCacheAuto.java. Rotate free shafts by hand. Restores previous modes in finally. Timestamps measure software reads. AUTO can use multiple acquisitions in one iteration.$english$),
  ('snippet', 1991, 'title', $english$MANUAL caching — clear once per hardware loop$english$),
  ('snippet', 1991, 'description', $english$Complete SDK 12 passive diagnostic, BulkCacheManual.java. Rotate free shafts by hand. Clears each hub once before reads. Restores previous modes in finally. Each timestamp is a software read time.$english$),
  ('snippet', 1992, 'title', $english$Loop timing monitor$english$),
  ('snippet', 1992, 'description', $english$Complete LoopTimingMonitor.java. A separate initialization flag supports negative nanoTime values. Excludes nonpositive durations, consumes each 100-sample window and resets at START. Report maximum and p95 separately.$english$),
  ('snippet', 1993, 'title', $english$Fresh numeric measurement$english$),
  ('snippet', 1993, 'description', $english$Complete diagnostics/FreshDouble.java. Pass the original acquisition time from the same monotonic clock as nowNs. Zero is a valid timestamp. getAgeMs returns Long.MAX_VALUE for absent or future samples.$english$),
  ('snippet', 1994, 'title', $english$Valid and fresh Limelight result$english$),
  ('snippet', 1994, 'description', $english$Complete LimelightValidity.java. Reuse the LLResult from getFreshTarget(). Checks tx and ty. Validate pose separately. SDK 12 staleness measures time since local receipt using wall-clock time.$english$),
  ('snippet', 1995, 'title', $english$Fail-safe measurement gate$english$),
  ('snippet', 1995, 'description', $english$Complete MeasurementGate.java. Accepts finite, in-range measurements within the freshness limit.$english$),
  ('snippet', 1996, 'title', $english$Hub firmware inventory$english$),
  ('snippet', 1996, 'description', $english$Complete HubFirmwareInventory.java. Lists Lynx modules, addresses, firmware versions and connection information through the SDK.$english$),
  ('snippet', 1997, 'title', $english$Hub warning snapshot$english$),
  ('snippet', 1997, 'description', $english$Complete HubWarningSnapshot.java. Displays LynxModule warnings. Log Viewer and Self-Inspect provide additional diagnostics.$english$),
  ('snippet', 1998, 'title', $english$Hub electrical snapshot$english$),
  ('snippet', 1998, 'description', $english$Complete HubElectricalSnapshot.java. Reads input voltage, current and temperature for each Lynx module.$english$),
  ('snippet', 1999, 'title', $english$Experiment sample record$english$),
  ('snippet', 1999, 'description', $english$Complete experiments/ExperimentSample.java, Java 8. Units are ticks/s. Change CSV headers for other units. Preserve invalid sample markers and escape the condition field. Write to disk outside the control loop.$english$),
  ('snippet', 2000, 'title', $english$A/B/A trial sequencer$english$),
  ('snippet', 2000, 'description', $english$Complete experiments/AbaTrialSequencer.java. Defaults to five trials per block. A1 and A2 use the same A configuration. The operator applies and verifies it. advance() returns false after the last trial.$english$),
  ('snippet', 2001, 'title', $english$Utility OpMode — isolated hardware test$english$),
  ('snippet', 2001, 'description', $english$Complete MotorBaselineUtility.java, SDK 12, disabled by default. Secure the horizontal motor, use hold-to-run A after release and stop with BACK. Illustrative power is 0.25. RUN_WITHOUT_ENCODER allows open-loop speed measurement. Check limits and temperature separately.$english$),
  ('snippet', 2002, 'title', $english$Repeatable step target$english$),
  ('snippet', 2002, 'description', $english$Complete control/StepTarget.java. Pure function using seconds since START. hasStepped stays true after the step. Detect the change separately for a one-shot event.$english$),
  ('snippet', 2003, 'title', $english$Dashboard step-response packet$english$),
  ('snippet', 2003, 'description', $english$Complete control/StepResponseTelemetry.java. Source records compilation against FTC Dashboard 0.6.0. Supply the stepEvent on the transition and limit send rate. Export CSV separately and document units.$english$),
  ('snippet', 2004, 'title', $english$Step-response metrics tracker$english$),
  ('snippet', 2004, 'description', $english$Complete control/StepResponseMetrics.java. Supports both step directions and strictly increasing times with gaps of at most 0.25 seconds. Interpolates 10–90% crossings and reports the currently confirmed in-band entry. Recreate for each trial.$english$),
  ('snippet', 2130, 'title', $english$CSV step-response row$english$),
  ('snippet', 2130, 'description', $english$Complete StepCsv.java. Uses a locale-independent decimal point and unit-bearing headers. Keep NaN explicit. Buffer a bounded sample count and report losses on export after the trial.$english$),
  ('snippet', 2131, 'title', $english$Basic settling detector$english$),
  ('snippet', 2131, 'description', $english$Loop fragment using control.SettlingDetector. Owner supplies enabled and sampleFresh. Uses ticks/s and seconds. Reset after target changes. For two motors require both to report READY.$english$),
  ('snippet', 2148, 'title', $english$MANUAL bulk caching$english$),
  ('snippet', 2148, 'description', $english$INIT and early-loop fragment using List and LynxModule. Set the caching mode once and clear each managed hub before reads. The complete example restores modes in finally. Use one owner.$english$),
  ('snippet', 2149, 'title', $english$Time the hardware read phase$english$),
  ('snippet', 2149, 'description', $english$Loop fragment using the owner’s readAllSensors() and OpMode telemetry. Measures time spent on reads. Measure the period between loop starts separately. Per-hub acquisitions may occur at different times.$english$),
  ('snippet', 2150, 'title', $english$Finite and fresh measurement guard$english$),
  ('snippet', 2150, 'description', $english$Integration fragment. Set up the context and imports in the lesson. Check validity and time together.$english$),
  ('snippet', 2151, 'title', $english$Telemetry for rejection reasons$english$),
  ('snippet', 2151, 'description', $english$Integration fragment. Set up the context and imports in the lesson. Record why each sample was rejected.$english$),
  ('snippet', 2152, 'title', $english$Version matrix template$english$),
  ('snippet', 2152, 'description', $english$Incident report template. Record SDK/RC and DS versions, both operating systems, each hub’s firmware and the TeamCode commit.$english$),
  ('snippet', 2153, 'title', $english$Timestamped sample object$english$),
  ('snippet', 2153, 'description', $english$Complete Sample.java. Minimal sample model separate from ExperimentSample. Use the same nanoTime clock throughout and declare target and measurement units in the experiment header.$english$),
  ('snippet', 2154, 'title', $english$A/B/A trial note$english$),
  ('snippet', 2154, 'description', $english$OpMode fragment for the start of a trial. Map battery as a VoltageSensor. Store the starting value once. configId=A1 labels the first block of configuration A.$english$),
  ('media', 329, 'title', $english$REV Hardware Client — backup confirmed$english$),
  ('media', 329, 'caption', $english$REV screenshot showing the saved backup and included files for the illustrated version. Inspect the archive before restoring and keep Android Studio sources in Git. Source: https://docs.revrobotics.com/rev-hardware-client/duo/control-hub/restore$english$),
  ('media', 338, 'title', $english$Step response — three damping regimes$english$),
  ('media', 338, 'caption', $english$WPILib illustration of position in metres against time in seconds. Orange: underdamped. Green: overdamped. Red: critically damped. Blue: target. Source: https://docs.wpilib.org/en/stable/docs/software/advanced-controls/introduction/introduction-to-pid.html$english$)
)
insert into public.atlas_translations
  (project_id, entity_type, entity_id, field_name, language, value, content_format)
select 'ftc-main', labels.kind, labels.id, labels.field, 'en', labels.value, 'plain'
from labels
where (labels.kind = 'snippet' and exists (
  select 1 from public.atlas_node_code_snippets s
  where s.project_id = 'ftc-main' and s.id = labels.id and s.node_id between 999491 and 999495
)) or (labels.kind = 'media' and exists (
  select 1 from public.atlas_node_media m
  where m.project_id = 'ftc-main' and m.id = labels.id and m.node_id between 999491 and 999495
))
on conflict (project_id, entity_type, entity_id, field_name, language) do nothing;

commit;

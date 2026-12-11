-- Localize the next five beginner programming lessons in the public reader.
begin;

do $validate_sources$
begin
  if exists (
    select 1
    from (values
      (999476, 'e13f6b5d8ab56b362c3b87cd5848f097'),
      (999477, '6a534d478d3a17c3214b71f71114499c'),
      (999478, 'd8f3362c6d0050cbba70a0ce2afbe850'),
      (999479, 'a4334f004a142f74e00c5a2ae8596929'),
      (999480, '7e29f84a2af3bb78a61eea5c5d7d3333')
    ) as expected(id, hash)
    left join public.atlas_nodes n on n.project_id = 'ftc-main' and n.id = expected.id
    where md5(n.content) is distinct from expected.hash
  ) then
    raise exception 'A Romanian source in the telemetry and drivetrain cohort has changed';
  end if;
end
$validate_sources$;

insert into public.atlas_translations
  (project_id, entity_type, entity_id, field_name, language, value, content_format)
select 'ftc-main', 'node', translated.id, 'content', 'en', translated.content, 'html'
from (values
  (999476, $english$
<h2>Telemetry and Debugging in FTC</h2>

<p>Observe the robot before changing it. Driver Station telemetry shows selected live values to the drive team. Robot Controller logs preserve more technical evidence for investigation. Use both to see which input arrived, which branch ran, what was commanded, and what the sensor measured.</p>

<h2>1. Telemetry in LinearOpMode</h2>

<p>Add values with addData() or addLine(), then call telemetry.update(). The SDK limits how often frames are transmitted.</p>

<div data-atlas-embed="code" data-atlas-id="1889"></div>

<h2>2. Telemetry in iterative OpMode</h2>

<p>The iterative lifecycle normally handles the telemetry update at the end of regular callbacks such as loop() and init_loop(). Both examples use the same Telemetry API.</p>

<div data-atlas-embed="code" data-atlas-id="1890"></div>

<h2>3. addData()</h2>

<p>Use telemetry.addData("Heading deg", heading) with a caption that identifies the quantity and unit. Other useful labels include Lift ticks, Flywheel velocity, Robot state, and Loop time ms.</p>

<h2>4. Format numeric values</h2>

<p>Use a format string to show the precision needed for the decision. Displaying more decimal places does not make the measurement more precise.</p>

<div data-atlas-embed="code" data-atlas-id="1891"></div>

<h2>5. Group information with addLine()</h2>

<p>Group pose, mechanism state, and timing separately so the drive team can find them quickly.</p>

<div data-atlas-embed="code" data-atlas-id="1892"></div>

<h2>6. Auto-clear</h2>

<p>With auto-clear enabled, ordinary items are cleared when a frame is transmitted. An update() call still follows the transmission limit. Rebuild data for successive frames or retain Telemetry.Item handles explicitly with setAutoClear(false) when different parts of the program maintain different entries.</p>

<div data-atlas-embed="code" data-atlas-id="1893"></div>

<h2>7. Telemetry has a separate transmission cadence</h2>

<p>The loop can run faster than Driver Station refreshes. The API default transmission interval is 250 ms. setMsTransmissionInterval() adjusts the minimum, and using a smaller interval adds traffic.</p>

<div data-atlas-embed="code" data-atlas-id="1894"></div>

<h3>How do you know a short event occurred?</h3>

<p>Suppose the SDK sees A held from 65 to 90 ms. The robot observes a rising edge at 80 ms. A simulated display that refreshes at 0, 100, and 200 ms shows A released every time. A counter incremented where the edge is detected exposes the event.</p>

<table><thead><tr><th>Time</th><th>Control loop</th><th>Internal count</th><th>Simulated display</th></tr></thead><tbody><tr><td>60 ms</td><td>Released</td><td>0</td><td>No new frame</td></tr><tr><td>80 ms</td><td>Pressed, edge detected</td><td>1</td><td>No new frame</td></tr><tr><td>100 ms</td><td>Released</td><td>1</td><td>Released, count 1, last edge at 80 ms</td></tr></tbody></table>

<p>Update the count and elapsed time since START inside the ButtonEdge detection branch. Display “no press yet” until the first event. In LinearOpMode, call telemetry.update() as usual. Fixed frame timestamps are a simulator convention. Add a second counter for events actually accepted by the subsystem. If edge counts rise and acceptance does not, examine rules such as whether the mechanism is armed. A jump from 4 to 6 shows two detections, but the last-edge timestamp does not locate both. Use one timestamped log entry per event for that. If acceptance stays at 4, where in the decision path would you look?</p>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=gamepad-event-visibility">Compare display frames with observed edges</a> · <a href="https://ftcprogrammingatlas.com/node/999475">See when a press can be missed altogether</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/advanced.pdf#page=69">FIRST — telemetry transmission interval</a>.</p>

<h2>8. Choose values that answer a question</h2>

<p>Show the current state, target, measured position, requested power or speed, gamepad input, relevant sensor data, loop timing, and critical Boolean conditions as needed. A short readable display helps more than a long list of unrelated variables.</p>

<h2>9. Measure loop period</h2>

<p>ElapsedTime can measure elapsed time between iterations. If starting vision, adding logs, or running a calculation coincides with a longer period, measure that effect separately before blaming the network.</p>

<div data-atlas-embed="code" data-atlas-id="1895"></div>

<h2>10. Loop frequency varies</h2>

<p>Hardware I/O, vision, logging, math, garbage collection, and other work all affect iteration time. Use measured elapsed time instead of assuming that 100 iterations always equal a second.</p>

<h2>11. Telemetry log</h2>

<p>Use the telemetry log for discrete messages such as INIT complete, camera ready, state changed, target reached, or fallback activated.</p>

<div data-atlas-embed="code" data-atlas-id="1897"></div>

<h2>12. RobotLog</h2>

<p>Use RobotLog for technical messages recorded on Robot Controller. A consistent tag such as ATLAS_DEBUG makes them easy to find in Logcat.</p>

<div data-atlas-embed="code" data-atlas-id="1896"></div>

<h2>13. Log levels</h2>

<p>RobotLog.vv(), dd(), ii(), ww(), and ee() correspond to verbose, debug, info, warning, and error. Choose a severity matching what happened.</p>

<h2>14. Android Studio Logcat</h2>

<p>Connect the intended Controller device over USB or ADB, open Logcat, select that device, filter by your tag, and reproduce the issue. Read matching entries in timestamp order.</p>

<h2>15. Rate-limit repetitive logs</h2>

<p>Prefer events, faults, state transitions, and occasional summaries. Logging unchanged data in every iteration can obscure the evidence and add work.</p>

<div data-atlas-embed="code" data-atlas-id="1898"></div>

<h2>16. Persistent FTC logs</h2>

<p>The standard device paths documented by FIRST include /sdcard/ftcRobotControllerLog.txt and /sdcard/ftcDriverStationLog.txt. Shorter match logs are available under FIRST/matchlogs. Persistent files are useful for diagnosing a match after it ends.</p>

<h2>17. Record the incident time</h2>

<p>Note the approximate local time and check the device clock. This turns a long log into a focused time window and helps correlate Robot Controller and Driver Station events.</p>

<h2>18. Retrieve logs with ADB</h2>

<p>Use adb devices to verify the connected device. Use adb shell to inspect available paths and adb pull to copy the relevant log. Search the saved log by time, tag, or error text. ADB ships with Android SDK platform-tools.</p>

<h2>19. Breakpoints and the debugger</h2>

<p>A breakpoint pauses code and can leave actuators on their last command while you inspect variables. Use disconnected actuators or a supported test setup and keep STOP available. Telemetry and logs are usually less intrusive for active hardware.</p>

<h2>20. Debug with one hypothesis at a time</h2>

<p>Define the symptom. Identify the first stage where actual behavior differs from the expected behavior. Measure it, propose a cause, change one thing, retest, and keep the evidence for intermittent faults.</p>

<h2>21. When a motor does not move</h2>

<p>Trace active OpMode → expected input → state → computed command → sent command → encoder change. Then check the active hardware configuration, power, and connections. Log sent and measured values separately.</p>

<h2>22. When Autonomous seems stuck</h2>

<p>Record the state, target, pose or encoder count, state timer, exit condition, and whether the OpMode remains active. A state that never exits points you toward the exact guard to inspect.</p>

<h2>23. Common errors</h2>

<p>Check update() in linear code, transmission throttling, meaningful labels and units, and elapsed time. Avoid noisy logs, unsafe breakpoints, and changing several variables at once.</p>

<h2>24. Official references</h2>

<p><a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/latest/org/firstinspires/ftc/robotcore/external/Telemetry.html">FTC RobotCore — Telemetry</a> · <a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/latest/com/qualcomm/robotcore/util/RobotLog.html">FTC RobotCore — RobotLog</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/using_log_files/using-log-files.html">FIRST — troubleshooting with log files</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/troubleshooting_common_issues/troubleshooting-common-issues.html">FIRST — common control system issues</a>.</p>

<h2>Review</h2>

<p>Telemetry shows selected data to Driver Station. RobotLog and persistent files keep evidence. Separate the frequency of control from the rate of display updates. Continue with sensors to turn raw measurements into evidence the robot can act on.</p>

<h2>Lab: identify what you actually measured</h2>

<table><thead><tr><th>Field</th><th>Meaning</th><th>What needs a separate check</th></tr></thead><tbody><tr><td>motor.getPower()</td><td>Stored motor command</td><td>Speed or motion</td></tr><tr><td>getVelocity()</td><td>Encoder velocity in API units</td><td>Motion of the final mechanism without slip</td></tr><tr><td>Loop period</td><td>Time between starts of iterations</td><td>DS–RC ping or execution time alone</td></tr><tr><td>Telemetry update</td><td>Rate-limited display update</td><td>Arrival of a new packet for every call</td></tr></tbody></table>

<p>Run LoopTimingOpMode without actuators. The first iteration should not report an artificial frequency spike. Change only the telemetry interval and log it separately from measured loop period. Test a single debugging hypothesis and include units in both command and measurement. For persistent logs see <a href="https://ftcprogrammingatlas.com/node/999530" target="_blank" rel="noopener noreferrer">RobotLog and match diagnostics</a>.</p>

<h2>API reference for the examples</h2>

<p><a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/org/firstinspires/ftc/robotcore/external/Telemetry.html" target="_blank" rel="noopener noreferrer">FTC SDK 12 — Telemetry</a>.</p>
$english$),
  (999477, $english$
<h2>Sensors in FTC</h2>

<p>Actuators change the robot or its surroundings. Sensors provide measurements. The program interprets those measurements and decides how the robot should respond.</p>

<h2>1. Separate measurement, interpretation, and action</h2>

<p>A distance sensor reports 6.8 cm. The software may interpret less than 8 cm as a held game piece. A state machine decides what to do with that information. Each step has a distinct purpose and can be tested separately.</p>

<h2>2. DistanceSensor in LinearOpMode</h2>

<div data-atlas-embed="code" data-atlas-id="1959"></div>

<p>DistanceUnit lets you request centimeters, millimeters, meters, or inches explicitly.</p>

<h2>3. Include units in names and displays</h2>

<p>The value 10 could mean 10 cm or 10 inches. Use names like distanceCm and DETECT_CM and include units in telemetry and documentation.</p>

<h2>4. TouchSensor in iterative OpMode</h2>

<div data-atlas-embed="code" data-atlas-id="1960"></div>

<p>isPressed() conveys the switch state as an application-level Boolean. getValue() also offers a numeric representation.</p>

<h2>5. DigitalChannel for a raw pin</h2>

<div data-atlas-embed="code" data-atlas-id="1961"></div>

<p>Configure the channel as INPUT for this use. getState() reports an electrical logic level. An active-low device can report false when pressed. Verify both states on the real device.</p>

<h2>6. Digital input or TouchSensor</h2>

<p>Use TouchSensor.isPressed() for supported touch devices when you want the meaning of the switch state. DigitalChannel is useful for generic wiring or custom circuits where the software must interpret the pin level.</p>

<h2>7. AnalogInput</h2>

<div data-atlas-embed="code" data-atlas-id="1962"></div>

<p>getVoltage() reports measured voltage. getMaxVoltage() reports the channel's maximum. The sensor and calibration determine whether the measurement represents position, pressure, or something else.</p>

<h2>8. Calibrate an analog sensor</h2>

<p>Record raw voltage at known physical references, build a conversion, then validate it using other positions. Example endpoints of 0.80 V and 2.60 V belong to a particular setup.</p>

<h3>Check an independent midpoint</h3>

<p>Suppose an arm moves through 0° to 90°. With a linear model, the voltage increase from the low endpoint divided by the full span gives the travel fraction. Multiply it by 90° for the estimate:
\[
f=\frac{V-0.80\,\mathrm{V}}{2.60\,\mathrm{V}-0.80\,\mathrm{V}},\qquad \widehat\theta=90^\circ f .
\]
Here \(V\) is the voltage, \(f\) is dimensionless, and \(\widehat\theta\) is in degrees.</p>

<table><thead><tr><th>Synthetic test</th><th>Reference angle</th><th>Voltage</th><th>Estimate</th><th>Estimate − reference</th></tr></thead><tbody><tr><td>Calibration endpoint</td><td>0°</td><td>0.80 V</td><td>0°</td><td>0°</td></tr><tr><td>Independent check</td><td>45°</td><td>1.88 V</td><td>54°</td><td>+9°</td></tr><tr><td>Calibration endpoint</td><td>90°</td><td>2.60 V</td><td>90°</td><td>0°</td></tr></tbody></table>

<p>The line predicts 1.70 V at 45°. The observed 1.88 V gives \(1.08/1.80=0.60\), or 54°. This fails a 2° tolerance at the check position. Use more interior points to diagnose the cause. Take one sample per iteration and log referenceDeg, rawVolts, estimatedDeg, and residualDeg. Approach each stationary reference from both directions. A repeatable residual pattern suggests checking the mount or sensor response, differences by direction suggest backlash, and spread at a fixed reference helps quantify noise.</p>

<p>Check finite voltage, sufficient separation of the endpoint voltages, and the validated domain. A monotone and repeatable response may justify a piecewise-linear calibration. Keep independent validation points and validate separately before extrapolating. <strong>Practice:</strong> what estimate and signed error follow from 1.52 V at the 45° reference? What would a reverse approach test?</p>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=analog-calibration-validation">Check the tolerance in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999528">Explore analog-to-digital converter error</a> · <a href="https://docs.revrobotics.com/duo-control/sensors/analog">REV — analog sensors</a>.</p>

<h2>9. Color sensing</h2>

<div data-atlas-embed="code" data-atlas-id="1963"></div>

<p>NormalizedColorSensor reports normalized red, green, blue, and alpha. Validate on the actual object under the range of illumination, distance, gain, and material conditions. The largest component alone may be an unreliable classifier.</p>

<h2>10. Raw and normalized color</h2>

<p>ColorSensor exposes raw channels such as red() and alpha(). NormalizedColorSensor is useful when looking at relative intensity or ratios. Normalized RGBA values are not probabilities that sum to one.</p>

<h2>11. VoltageSensor</h2>

<div data-atlas-embed="code" data-atlas-id="1964"></div>

<p>The sample selects the least positive voltage among the reported sources. Use battery readings for telemetry, diagnosing inconsistent behavior, voltage compensation, and detecting a discharged battery. Check validity before relying on the reading.</p>

<h2>12. Keep raw readings separate from actuator commands</h2>

<div data-atlas-embed="code" data-atlas-id="1966"></div>

<p>Let readDistance() collect the value, a detector classify the observation, and the subsystem decide what to command. This makes threshold and hardware changes local.</p>

<h2>13. Noise near a threshold</h2>

<p>Values like 7.9, 8.1, 7.8, and 8.2 cm can repeatedly cross an 8 cm threshold while an object is nearly stationary.</p>

<h2>14. Hysteresis</h2>

<div data-atlas-embed="code" data-atlas-id="1965"></div>

<p>Enter PRESENT below 8 cm and remain there until the measurement exceeds 10 cm. Two thresholds make oscillation in the gap less likely to change the classification.</p>

<h2>15. Filtering</h2>

<p>Moving averages, median filters, low-pass filters, outlier rejection, and fusion trade responsiveness for different benefits. Start with a measured signal. A good threshold and hysteresis may be sufficient.</p>

<h2>16. Invalid readings</h2>

<p>Out-of-range targets, reflections, shaky wiring, ambient light, resets, or I²C issues can produce invalid data. Define acceptable readings and a response to invalid values before using measurements for critical behavior.</p>

<h2>17. Poll sensors deliberately</h2>

<p>Read each sensor when needed and share readings within an iteration when they must agree. Measure loop period before optimizing. A device read may cost more than checking a gamepad Boolean.</p>

<h2>18. Keep running while waiting for a sensor</h2>

<p>A sleep(500) pauses its thread. Poll while the OpMode stays responsive, using a timer, a state machine, edge detection, or a threshold with hysteresis.</p>

<h2>19. Sensors and mechanism safety</h2>

<p>A limit switch, distance reading, current alert, encoder limit, or battery monitor can help protect a mechanism. Consider suitable physical or electrical protections too, especially where a single sensor failure could cause damage.</p>

<h2>20. What comes next?</h2>

<p>The IMU lesson handles reference frames, orientation, angular velocity, resetYaw(), and drift. Vision devices and their pipelines have separate lessons.</p>

<h2>21. Common mistakes</h2>

<p>Verify active-low logic and measurement units. Calibrate on the mechanism, vary the lighting for color tests, reject invalid data, and measure loop timing before tuning polling or filtering.</p>

<h2>22. Official references</h2>

<p><a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/latest/com/qualcomm/robotcore/hardware/DistanceSensor.html">FTC RobotCore — DistanceSensor</a> · <a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/latest/com/qualcomm/robotcore/hardware/TouchSensor.html">TouchSensor</a> · <a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/latest/com/qualcomm/robotcore/hardware/DigitalChannel.html">DigitalChannel</a> · <a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/latest/com/qualcomm/robotcore/hardware/AnalogInput.html">AnalogInput</a> · <a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/latest/com/qualcomm/robotcore/hardware/NormalizedColorSensor.html">NormalizedColorSensor</a> · <a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/latest/com/qualcomm/robotcore/hardware/VoltageSensor.html">VoltageSensor</a>.</p>

<h2>Review</h2>

<p>Keep acquisition, interpretation, and action separate. Use explicit units, check validity, and test calibration at independent references. Both OpMode styles use the same sensor interfaces.</p>

<h2>Lab: PRESENT, ABSENT, and UNKNOWN</h2>

<div data-atlas-embed="media" data-atlas-id="321" contenteditable="false"></div>

<p><a href="https://www.revrobotics.com/rev-31-1557/" target="_blank" rel="noopener noreferrer">Image source — REV Color Sensor V3 wiring to the Control Hub</a>.</p>

<table><thead><tr><th>Reads in order</th><th>Expected result with the 8/10 cm thresholds</th></tr></thead><tbody><tr><td>7.9 cm</td><td>PRESENT</td></tr><tr><td>8.2 cm, then 9.8 cm</td><td>PRESENT within the hysteresis gap</td></tr><tr><td>10.1 cm</td><td>ABSENT</td></tr><tr><td>NaN, infinity, or nonpositive measurement</td><td>UNKNOWN</td></tr></tbody></table>

<p>Check the sensor's validated range. UNKNOWN means the reading gives no basis for saying the path is clear. The disabled SensorLogicExample requests CLOSED as its illustrative fallback. Verify the safe response for your own mechanism before enabling it. The analog voltage/maxVoltage ratio is not a calibrated angle. Record an image showing your mounting, hub port, and target distance alongside the threshold measurements. Continue with <a href="https://ftcprogrammingatlas.com/node/999492" target="_blank" rel="noopener noreferrer">Data Validity and Freshness</a>.</p>

<h3>REV sensors and indicators</h3>

<table><thead><tr><th>Device</th><th>Mounting and signal</th><th>Check on the mechanism</th></tr></thead><tbody>
<tr><td>Touch Sensor REV-31-1425</td><td>Digital contact, N+1 on the documented two-channel connector. Keep impact out of the switch body.</td><td>Test press, release, and free motion. Verify your mounting hardware and tool clearance.</td></tr>
<tr><td>Color Sensor V3 REV-31-1557</td><td>I²C. Keep the optical face clear. The REV drawing specifies M3 clearance holes with 32 mm center spacing.</td><td>Test at controlled distance and varying light. For selected mounting screws, M3 ISO 4762 typically uses a 2.5 mm hex key and ISO 7380 a 2 mm key. Verify case screws separately with the manufacturer.</td></tr>
<tr><td>2m Distance Sensor REV-31-1505</td><td>I²C time-of-flight. Check alignment, field of view, target reflectivity, and any guard in front of the sensor.</td><td>Compare matte, dark, and shiny material at known distances. Use the SKU drawing for the bracket.</td></tr>
<tr><td>Magnetic Limit Switch REV-31-1462</td><td>Active-low digital Hall sensor, with three detection regions in the REV documentation.</td><td>Check trigger and release with the actual magnet orientation and mounting. A physical stop handles the mechanical end of travel.</td></tr>
<tr><td>Digital LED Indicator REV-31-2010</td><td>Active-low digital outputs for red and green, with orange from the documented combination.</td><td>Test initial state and each channel. Blinkin and illuminated switches have their own wiring.</td></tr>
<tr><td>Axon MAX/MINI MK2 feedback</td><td>Three-wire servo command and separate analog feedback. Verify pinout, common ground, and supported voltage range.</td><td>Provide cable access and calibrate position on the mechanism.</td></tr></tbody></table>

<p>Keep the SKU, hole pattern, mounting fasteners, and tools in the mechanical record. Track enclosure screws separately and check with the manufacturer before opening an undocumented assembly. Check seasonal rules before modifying competition parts. Verify the margin between the measured trigger position and the physical end of travel.</p>

<p><a href="https://www.revrobotics.com/rev-31-1425/">REV Touch Sensor</a> · <a href="https://www.revrobotics.com/content/docs/REV-31-1557-DR.pdf">REV Color Sensor V3 drawing</a> · <a href="https://www.revrobotics.com/rev-31-1505/">REV 2m Distance Sensor</a> · <a href="https://www.revrobotics.com/rev-31-1462/">REV Magnetic Limit Switch</a> · <a href="https://docs.revrobotics.com/ion-control/accessories/digital-led-indicator">REV Digital LED Indicator</a> · <a href="https://docs.axon-robotics.com/servos/analog-output.md">Axon analog feedback</a> · <a href="https://ftcprogrammingatlas.com/node/999709">Fasteners</a> · <a href="https://ftcprogrammingatlas.com/node/999483">FTC hardware wiring</a> · <a href="https://ftcprogrammingatlas.com/node/999714">CAD assemblies and interference</a>.</p>
$english$),
  (999478, $english$
<h2>IMU and Robot Orientation</h2>

<p>The inertial measurement unit (IMU) reports robot orientation and angular velocity in robot axes. Heading supports field-centric drive, heading hold, turning, localization, and autonomous diagnostics. First tell the SDK how the hub is actually mounted.</p>

<h2>1. Robot coordinate system</h2>

<p>Viewed from the robot, +X points right, +Y points forward, and +Z points up. This right-handed coordinate system uses the right-hand rule for rotation signs.</p>

<h2>2. Yaw, pitch, and roll</h2>

<p>getRobotYawPitchRollAngles() returns yaw about Z, pitch about X (front/back tilt), and roll about Y (side tilt). Driving heading often means yaw. The angles are normalized around the ±180° boundary.</p>

<h2>3. IMU in LinearOpMode</h2>

<div data-atlas-embed="code" data-atlas-id="1899"></div>

<p>The sample assumes the REV logo faces up and the USB ports face forward. Adjust the declaration for the actual hub.</p>

<h2>4. IMU in iterative OpMode</h2>

<div data-atlas-embed="code" data-atlas-id="1900"></div>

<p>The same IMU API works in both OpMode styles. The phase of initialization and the method in which you read it are what change.</p>

<h2>5. RevHubOrientationOnRobot</h2>

<p>For an orthogonally mounted REV hub, specify the directions its logo and USB ports face. The SDK uses those directions to transform the hub measurement to robot axes.</p>

<h2>6. A differently mounted hub</h2>

<div data-atlas-embed="code" data-atlas-id="1901"></div>

<p>In this example the logo faces the robot's left and USB points up. Match the enums to your physical mounting.</p>

<h2>7. Verify each axis</h2>

<p>Initialize the robot while stationary and level. Turn it about Z and observe yaw. Raise the front to observe pitch and tilt it sideways to observe roll. Check axis and sign. If a simple tilt unexpectedly looks like heading change, inspect the hub orientation first.</p>

<h2>8. resetYaw()</h2>

<p>resetYaw() makes the current yaw reference zero. The button example calls it once per observed rising edge rather than on every iteration of a held press.</p>

<div data-atlas-embed="code" data-atlas-id="1902"></div>

<h2>9. Pitch and roll reference</h2>

<p>Pitch and roll use gravity as a reference. resetYaw() only changes the yaw reference.</p>

<h2>10. Yaw drift</h2>

<p>Yaw has no equivalent gravity reference for rotation on the floor and can drift. IMU heading can still be useful over FTC operating intervals. Advanced localization can fuse IMU readings with encoders, odometry, or other sources.</p>

<h2>11. Angular velocity</h2>

<div data-atlas-embed="code" data-atlas-id="1903"></div>

<p>Heading describes which way the robot points. Angular velocity describes how quickly it is turning. For rotation on the floor, the Z component is especially useful.</p>

<h2>12. Degrees and radians</h2>

<p>Request AngleUnit.DEGREES or AngleUnit.RADIANS explicitly. Degrees are often easier to read on Driver Station. Java trigonometry and many pathing interfaces expect radians.</p>

<h2>13. Wrap-around</h2>

<p>A yaw of 179° and target of −179° differ by −358° in raw subtraction. Their shortest signed angular difference is +2°.</p>

<h2>14. Normalize heading error</h2>

<div data-atlas-embed="code" data-atlas-id="1904"></div>

<p>Normalize target minus current heading before using a shortest-turn controller.</p>

<h3>Shortest heading error and accumulated rotation answer different questions</h3>

<p>A full revolution can end at the same displayed yaw. To recover net accumulated rotation, use consecutive samples. Let \(y_k\) be the measured yaw and \(s_k\) the accumulated signed rotation. Wrapping by multiples of 360° into \([-180^\circ,180^\circ)\) recovers the net change if valid consecutive samples differ in true rotation by strictly less than 180°:
\[
\Delta_k=\operatorname{wrap}_{180}(y_k-y_{k-1}),\qquad s_0=0,\qquad s_k=s_{k-1}+\Delta_k .
\]</p>

<table><thead><tr><th>Sample</th><th>Yaw (°)</th><th>Raw difference (°)</th><th>Wrapped difference (°)</th><th>Accumulated (°)</th></tr></thead><tbody><tr><td>0</td><td>170</td><td>—</td><td>—</td><td>0</td></tr><tr><td>1</td><td>179</td><td>9</td><td>9</td><td>9</td></tr><tr><td>2</td><td>−179</td><td>−358</td><td>2</td><td>11</td></tr><tr><td>3</td><td>−169</td><td>10</td><td>10</td><td>21</td></tr></tbody></table>

<p>Read yaw in degrees once per update. Wrap currentYaw minus previousYaw, add the result, then store the sample. The first sample starts the segment at zero. After resetYaw(), start a new segment because the reading can jump without movement.</p>

<p>Recheck the less-than-180° assumption after pauses or invalid values. For 10° followed by −150°, both −160° and +200° fit the readings alone. At 180° exactly, the direction is ambiguous. Log timestamps, wrapped readings, and the total, and compare against marks at quarter-turns on a level floor. Tilt and drift can affect this planar model. <strong>Practice:</strong> accumulate −170°, −179°, 179°, and 169°. Why might a controller still use shortest error when the accumulated display is above 360°?</p>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=contour">Compare wrapped yaw with continuous rotation</a> · <a href="https://ftcprogrammingatlas.com/node/999686">Relate rotation to an integral</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/imu/imu.html#read-imu-angles-basic">FIRST Universal IMU Interface</a>.</p>

<h2>15. Report the full orientation</h2>

<div data-atlas-embed="code" data-atlas-id="1905"></div>

<p>Test the sensor on its own before adding it to a driver-control or autonomous routine.</p>

<h2>16. Preserve yaw across OpModes</h2>

<p>An Autonomous-to-TeleOp transition can retain the yaw reference. Calls to resetYaw(), restarting the Robot Controller app, or Restart Robot can redefine or lose it. Avoid an automatic reset in TeleOp if it needs continuity.</p>

<div data-atlas-embed="code" data-atlas-id="1906"></div>

<h2>17. initialize() and resetYaw()</h2>

<p>initialize(parameters) configures the sensor and its mounting. resetYaw() changes the logical yaw zero. Use the mounting parameters to fix mixed axes.</p>

<h2>18. Default mounting</h2>

<p>The historical default for common REV integrated IMUs assumes logo up and USB forward. Declare the actual mounting explicitly.</p>

<h2>19. Internal and external IMUs</h2>

<p>IMU is a generic SDK interface. The way to describe mounting can differ for an external implementation. Check the device API.</p>

<h2>20. Gimbal lock and quaternions</h2>

<p>Yaw/pitch/roll is convenient for ordinary FTC use. getRobotOrientation() and getRobotOrientationAsQuaternion() expose other representations. Quaternions are useful for 3D rotations without the singularities of Euler coordinates.</p>

<h2>21. Position needs localization</h2>

<p>Orientation and angular velocity do not directly provide field X/Y or traveled distance. Use odometry, encoders, dead wheels, Pinpoint, vision, or a combination to estimate a pose.</p>

<h2>22. Applications to drivetrain control</h2>

<p>After verifying heading, use it for field-centric mecanum, heading lock, snap-to-angle, turn control, and autonomous correction.</p>

<h2>23. Common mistakes</h2>

<p>Check actual mounting, yaw versus tilt axes, unintended resets, units, wrap-around, and drift. Carrying yaw into TeleOp does not carry an absolute X/Y pose.</p>

<h2>24. Checklist for suspicious heading</h2>

<p>Verify the configured device and both facing directions. Rotate and tilt separately, inspect signs, look for unwanted resetYaw() calls, and confirm degrees or radians and boundary handling.</p>

<h2>25. Official references</h2>

<p><a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/latest/com/qualcomm/robotcore/hardware/IMU.html">FTC RobotCore — IMU</a> · <a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/latest/org/firstinspires/ftc/robotcore/external/navigation/YawPitchRollAngles.html">YawPitchRollAngles</a> · <a href="https://javadoc.io/doc/org.firstinspires.ftc/Hardware/latest/com/qualcomm/hardware/rev/RevHubOrientationOnRobot.html">RevHubOrientationOnRobot</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/imu/imu.html">FIRST — Universal IMU Interface</a>.</p>

<h2>Review</h2>

<p>Verify axes first. Use resetYaw() only to set a logical zero. Wrap heading error and accumulate rotation with different calculations. Next, use heading for field-centric mecanum.</p>

<h2>Bench check: mounting, initialization, and wrap-around</h2>

<div data-atlas-embed="media" data-atlas-id="322" contenteditable="false"></div>

<p><a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/imu/imu.html" target="_blank" rel="noopener noreferrer">Image source — logo UP, USB FORWARD</a>.</p>

<div data-atlas-embed="media" data-atlas-id="323" contenteditable="false"></div>

<p><a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/imu/imu.html" target="_blank" rel="noopener noreferrer">Image source — logo LEFT, USB UP</a>.</p>

<p>Positive yaw is counterclockwise when viewed from above. The SDK angles are normalized to \([-180^\circ,180^\circ)\). Keep the robot stationary for initialize() and handle a false initialization result. Check 0°, +90°, and −90° physically, then 179° to −179°. Verify that an Expansion Hub really includes an IMU: FIRST documents variants made after December 2021 without one. A yaw reset cannot repair bad mounting, drift, or invalid data.</p>
$english$),
  (999479, $english$
<h2>Mecanum Drive in FTC</h2>

<p>Four mecanum wheels let the robot move forward or backward, strafe sideways, and rotate together. Mixing converts two components of a translation vector and one turn command into four wheel commands.</p>

<h2>1. Sign convention</h2>

<p>Use \(y\) for forward, \(x\) for right strafe, and rotation for a clockwise turn command. Set y to -left_stick_y, x to left_stick_x, and rotation to right_stick_x. Negating stick Y makes the forward request positive.</p>

<h2>2. Robot-centric mecanum in LinearOpMode</h2>

<div data-atlas-embed="code" data-atlas-id="1907"></div>

<p>Forward follows the direction the chassis faces. If the chassis is sideways on the field, pushing forward moves it sideways relative to the field.</p>

<h2>3. Robot-centric mecanum in iterative OpMode</h2>

<div data-atlas-embed="code" data-atlas-id="1908"></div>

<p>Use the same mixing in the iterative lifecycle.</p>

<h2>4. Wheel mixing formula</h2>

<p>For this convention, \(u_{\mathrm{FL}}=y+x+\mathrm{rotation}\), \(u_{\mathrm{BL}}=y-x+\mathrm{rotation}\), \(u_{\mathrm{FR}}=y-x-\mathrm{rotation}\), and \(u_{\mathrm{BR}}=y+x-\mathrm{rotation}\). The signs reflect the geometry and arrangement of the rollers.</p>

<h2>5. Normalize all four commands</h2>

<p>Combining full forward, strafe, and rotation can exceed the permitted magnitude. Divide every output by the same \(\max(1,|y|+|x|+|\mathrm{rotation}|)\) to stay within range and preserve their ratios.</p>

<div data-atlas-embed="code" data-atlas-id="1911"></div>

<h2>6. Why individual clipping changes the mix</h2>

<p>Clipping 1.7 to 1.0 while leaving 0.8 unchanged changes their ratio. Common normalization keeps the relative contributions.</p>

<h2>7. Set motor directions for the actual build</h2>

<p>The examples reverse the left motors. Gearboxes and mounting determine what your build needs. Verify which wheel each motor drives and calibrate its direction before diagnosing mathematics.</p>

<h2>8. Test one movement at a time</h2>

<p>Start with robot-centric forward, backward, both strafe directions, and both turn directions. Then combine commands. Field-centric adds another transformation, so first make sure the base mixing works.</p>

<h2>9. Field-centric drive</h2>

<p>A stick direction is interpreted in the field frame. If the robot turns sideways, the code changes its local forward and strafe commands so it still travels in the requested field direction. Use a verified IMU heading.</p>

<h2>10. Field-centric mecanum in LinearOpMode</h2>

<div data-atlas-embed="code" data-atlas-id="1909"></div>

<p>Read stick axes and heading in radians. Rotate the translation request by negative heading, feed the new components into the regular mecanum mixer, and normalize.</p>

<h2>11. Why negative heading?</h2>

<p>Heading describes how the robot's axes have rotated relative to the field. Expressing a fixed field vector along those robot axes uses the inverse rotation.</p>

<h2>12. The two-dimensional rotation</h2>

<p>Use \(x_{\mathrm{rot}}=x\cos(-h)-y\sin(-h)\) and \(y_{\mathrm{rot}}=x\sin(-h)+y\cos(-h)\). This changes the coordinates of the translation vector.</p>

<h3>Why can field-forward become robot-right?</h3>

<p>Picture an arrow on the floor pointing along field +Y. Rotate the robot 90° counterclockwise from zero. Its front now points toward field −X and its right points toward field +Y. Following the arrow therefore requires right strafe.</p>

<p>For heading \(h\), the axes of robot-right and robot-forward expressed in the field frame are \((\cos h,\sin h)\) and \((-\sin h,\cos h)\). Project the field vector \(d_F=(d_x,d_y)\) onto the two unit axes:
\[
\begin{aligned}
d_{R,x}&amp;=d_x\cos h+d_y\sin h,\\
d_{R,y}&amp;=-d_x\sin h+d_y\cos h .
\end{aligned}
\]</p>

<p>For field input \((0,1)\), at \(+90^\circ\) the robot components are \((1,0)\). With no turn request, the wheel mix in FL, BL, FR, BR order is \((1,-1,-1,1)\), before any strafe compensation. At \(-90^\circ\) the local components are \((-1,0)\). These checks can expose the wrong heading sign. Math.sin() and Math.cos() require radians. A stick direction needs only the heading. To drive toward a fixed field point, first subtract the robot's field position from the target. <strong>Practice:</strong> what is the local vector at 180°? At +90°, what goes wrong if you rotate by +h?</p>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=field-robot-point-vector">Rotate the chassis in the simulator</a> · <a href="https://ftcprogrammingatlas.com/node/999527">Transform a field target into robot coordinates</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/imu/imu.html#read-imu-angles-basic">FIRST — IMU axes and signs</a>.</p>

<h2>13. Field-centric mecanum in iterative OpMode</h2>

<div data-atlas-embed="code" data-atlas-id="1910"></div>

<p>The example resets yaw once on a button edge, redefining the current front direction as zero.</p>

<h2>14. Reset heading intentionally</h2>

<div data-atlas-embed="code" data-atlas-id="1913"></div>

<p>A driver-selected zero can help after moving the robot, a small drift, or a reorientation before driving. Holding the button should not reset yaw every iteration.</p>

<h2>15. Field-centric depends on correct IMU mounting</h2>

<p>A wrongly declared hub can make forward commands go diagonally or change with tilt. Verify <a href="https://ftcprogrammingatlas.com/node/999478" target="_blank" rel="noopener noreferrer">IMU and Robot Orientation</a> first. Setting yaw zero does not fix incorrect axes.</p>

<h2>16. Slow mode</h2>

<div data-atlas-embed="code" data-atlas-id="1912"></div>

<p>Apply the slow-mode factor after mixing and common normalization. With y, x, and rotation all 1, normalized FL is 1 and a slow factor of 0.35 makes its command 0.35. Scaling the inputs first can allow the normalizer to cancel some of the requested reduction. Use held or toggle control according to driver preference.</p>

<h2>17. Shape the inputs</h2>

<p>Try a deadzone, cubic response, or separate turn scaling. Test with the driver before settling on values.</p>

<h2>18. Real strafing differs from the model</h2>

<p>Roller friction, weight distribution, chassis flex, battery voltage, and motor differences can move the robot off the ideal vector. Measure on your robot before choosing a strafe multiplier.</p>

<h2>19. Compare the driving modes</h2>

<h3>Robot-centric strengths</h3>

<p>Easy to reason about, independent of IMU heading, and a useful baseline for diagnosis.</p>

<h3>Field-centric strengths</h3>

<p>The driver's translation request follows the field axes even while the robot turns.</p>

<h3>Field-centric trade-offs</h3>

<p>Requires correct mounting and heading, inverse rotation, and a reliable zero reference.</p>

<h2>20. Choose with the driver</h2>

<p>Practise both modes in realistic tasks. Choose based on control and consistency.</p>

<h2>21. Debug telemetry</h2>

<div data-atlas-embed="code" data-atlas-id="1914"></div>

<p>Display x, y, turn input, heading, rotated x/y, and all four outputs. This shows where a sign or mapping diverges from the intended command.</p>

<h2>22. Debug checklist</h2>

<p>Verify wheel mapping, motor directions, pure robot-centric movements, common normalization, yaw sign, radians, inverse rotation, and intentional yaw resets.</p>

<h2>23. Common mistakes</h2>

<p>Look for a missing stick-Y negation, swapped motor names, independent clipping, degrees passed to Java trigonometry, the wrong rotation sign, or confusing clockwise stick rotation with counterclockwise yaw.</p>

<h2>24. Official references</h2>

<p><a href="https://github.com/FIRST-Tech-Challenge/FtcRobotController/blob/v12.0/FtcRobotController/src/main/java/org/firstinspires/ftc/robotcontroller/external/samples/BasicOmniOpMode_Linear.java" target="_blank" rel="noopener noreferrer">FIRST SDK 12 — BasicOmniOpMode_Linear</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/imu/imu.html">FIRST — Universal IMU Interface</a> · <a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/latest/com/qualcomm/robotcore/hardware/IMU.html">FTC RobotCore — IMU</a>.</p>

<h2>Review</h2>

<p>Use the same wheel mixer for both coordinate modes. Field-centric transforms the translation request before mixing. Normalize by one denominator and apply slow mode after it. Next, move the shared logic into subsystems.</p>

<h2>Lab: wheel arrangement, signs, and slow mode</h2>

<div data-atlas-embed="media" data-atlas-id="324" contenteditable="false"></div>

<p><a href="https://docs.revrobotics.com/duo-build/mecanum-drivetrain-v2/mecanum-wheel-setup-and-behavior" target="_blank" rel="noopener noreferrer">Image source — mecanum rollers arranged in an X, viewed from above</a>.</p>

<table><thead><tr><th>Request</th><th>FL</th><th>BL</th><th>FR</th><th>BR</th></tr></thead><tbody><tr><td>Forward</td><td>+</td><td>+</td><td>+</td><td>+</td></tr><tr><td>Right strafe</td><td>+</td><td>−</td><td>−</td><td>+</td></tr><tr><td>Clockwise turn</td><td>+</td><td>+</td><td>−</td><td>−</td></tr></tbody></table>

<p>Label the wheels and forward direction on a top-view photo. Support the chassis and check one motor at a time at low command. Check the pure movements before mixing. In the passive normalization example with all inputs 1, verify that no wheel magnitude exceeds 0.35 after slow mode. Verify field-forward at +90° and −90° without motion first. Keep the clockwise-positive stick convention separate from the IMU's counterclockwise-positive yaw.</p>
$english$),
  (999480, $english$
<h2>FTC Software Architecture — Hardware Classes and Subsystems</h2>

<p>One OpMode is convenient for a small test. As features grow, repeated hardware setup, button logic, mecanum math, lift control, and telemetry become harder to verify together. Let the OpMode coordinate the robot and give each mechanism a clear interface.</p>

<h2>1. Identify the duplication</h2>

<p>If MainTeleOp, AutoLeft, AutoRight, LiftTest, and DriverPractice each configure the same lift motor, encoder, braking, targets, and limits, changes require five edits. Centralize the mechanism behavior.</p>

<h2>2. Start with a hardware class</h2>

<div data-atlas-embed="code" data-atlas-id="1915"></div>

<p>A hardware class centralizes device names, motor directions, and setup. The OpModes become shorter and use consistent configuration.</p>

<h2>3. Pass HardwareMap through the constructor</h2>

<p>new RobotHardware(hardwareMap) passes in the SDK object from the OpMode. This is a simple form of dependency injection that keeps the class's inputs visible.</p>

<h2>4. Use the hardware class in LinearOpMode</h2>

<div data-atlas-embed="code" data-atlas-id="1916"></div>

<p>Create the hardware object once in INIT and reuse the configured references.</p>

<h2>5. Use it in iterative OpMode</h2>

<div data-atlas-embed="code" data-atlas-id="1917"></div>

<p>Create the object in init() for the iterative lifecycle.</p>

<h2>6. A hardware class is a starting point</h2>

<p>A centralized class can still expose robot.lift.setPower(...) to every caller. A subsystem can keep the hardware private and provide higher-level motions.</p>

<h2>7. Define a subsystem</h2>

<p>A subsystem is a class responsible for a mechanism or role, such as drive, lift, intake, claw, or shooter. Its API expresses useful operations for the rest of the program.</p>

<h2>8. DriveSubsystem</h2>

<div data-atlas-embed="code" data-atlas-id="1918"></div>

<p>The motors are private. The constructor maps them, and callers request driveRobotCentric(...). The mixing formula stays in one place.</p>

<h2>9. Encapsulation</h2>

<p>An operation such as lift.moveTo(...) expresses intent. A direct lift.motor.setPower(...) call asks the rest of the program to know how the lift is implemented.</p>

<h2>10. IntakeSubsystem</h2>

<div data-atlas-embed="code" data-atlas-id="1919"></div>

<p>Call intake(), outtake(), or stop() without depending on one particular motor or a demonstrative limit of 0.30. The subsystem can adapt those operations to a rebuilt intake.</p>

<h2>11. LiftSubsystem</h2>

<div data-atlas-embed="code" data-atlas-id="1920"></div>

<p>The subsystem owns the lift motor, encoder setup, important positions, RUN_TO_POSITION, and the associated status. Keep its initialization and limit checks with the mechanism.</p>

<h2>12. Keep a constant with its meaning</h2>

<p>If a target such as HIGH = 1450 belongs to the lift, define it with lift behavior. lift.moveTo(LiftSubsystem.HIGH, 0.25) makes the requested motion easier to understand. Calibrate values for the actual mechanism.</p>

<h2>13. Compose a TeleOp from subsystems</h2>

<div data-atlas-embed="code" data-atlas-id="1921"></div>

<p>The OpMode reads the gamepads and chooses intent. DriveSubsystem, IntakeSubsystem, and LiftSubsystem implement their own behavior.</p>

<h2>14. Keep operator inputs at the coordination layer</h2>

<p>An OpMode can pass gamepad2.right_trigger to intake.setPower(...). Then another caller can use the same intake without needing a gamepad object.</p>

<h2>15. Why this helps Autonomous</h2>

<div data-atlas-embed="code" data-atlas-id="1922"></div>

<p>Autonomous can use the same intake, moveTo, and getPosition methods with its own triggers. Shared hardware mapping and behavior stay in one place.</p>

<h2>16. Treat TeleOp and Autonomous as clients</h2>

<p>LiftSubsystem knows how to request and monitor a lift movement. TeleOp decides when the driver asks for HIGH. Autonomous decides when a sequence asks for HIGH.</p>

<h2>17. Avoid classes with no meaningful responsibility</h2>

<p>A helper hierarchy for one trivial calculation adds navigation and maintenance overhead. Create a class when it owns a recognizable behavior, state, or interface.</p>

<h2>18. Single Responsibility Principle</h2>

<p>Give drive, lift, and intake separate reasons to change. If DriveSubsystem also owns the claw, vision, and LEDs, review that boundary.</p>

<h2>19. Compare centralized hardware and subsystems</h2>

<h3>Central hardware class</h3>

<p>Offers simple centralized mapping and setup. It can grow into a large object that exposes too many hardware details.</p>

<h3>Subsystems</h3>

<p>Encapsulation makes responsibilities explicit and lets you reuse mechanism behavior. It takes some initial organization and introduces more files.</p>

<h2>20. A hybrid architecture</h2>

<p>RobotHardware can map devices once and pass references to subsystems. The OpModes can then use subsystem APIs. Choose the arrangement that fits the project and ensure each actuator has one writer.</p>

<h2>21. Avoid global static hardware references</h2>

<p>A public static motor adds global mutable state and hides dependencies. Create explicit objects and give them their required device references.</p>

<h2>22. Constructor injection</h2>

<p>A subsystem can take HardwareMap and do its own mapping, or receive a mapped motor, a home switch, and a clock. Both make the dependencies explicit.</p>

<h2>23. Create a subsystem once</h2>

<p>Build the instance during INIT. Reuse it for each loop to keep state and avoid repeating mapping and setup.</p>

<h2>24. Store mechanism state where it is owned</h2>

<p>A subsystem can own target, mode, homing status, piece detection, timers, or faults. Model transitions explicitly as complexity grows.</p>

<h2>25. Keep update() short and explicit</h2>

<p>Each loop calls subsystem.update() to read sensors, advance state, calculate an output, and send commands. A simple device may not need its own update function.</p>

<h3>Tune two servos in Dashboard with one command path</h3>

<p>Build the subsystem once with two separately mapped servo channels. Keep tuning targets in a class annotated with @Config. Read them once per loop and let the mechanism validate both before issuing either call.</p>

<pre><code>final class HoodPair {
    private final Servo left;
    private final Servo right;

    HoodPair(Servo left, Servo right) {
        this.left = left;
        this.right = right;
    }

    boolean applyTargets(double leftTarget, double rightTarget) {
        if (!inCommandRange(leftTarget) || !inCommandRange(rightTarget)) {
            return false;
        }
        left.setPosition(leftTarget);
        right.setPosition(rightTarget);
        return true;
    }

    private static boolean inCommandRange(double target) {
        return target &gt;= 0.0 &amp;&amp; target &lt;= 1.0;
    }
}</code></pre>

<p>The sample validates the normalized API range. Use calibrated mechanical limits for each servo on the robot. Report rejected values in telemetry and keep the previous commands. The two calls run in sequence. The method cannot guarantee simultaneous motion or rollback if the second call fails.</p>

<p>hood.applyTargets(HoodTuning.LEFT, HoodTuning.RIGHT) can be the only command path. LEFT and RIGHT are public static double fields in the @Config class. Choose between the tuning target and a gamepad preset before calling it. A later left.setPosition(0.50) overwrites the left command. Compare target, chosen source, physical channel, and call order. A late write on distinct channels affects only its channel. If both references resolve to channel A, channel B retains its previous command even after competing call sites are removed.</p>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=servo-command-ownership">Explore command ordering in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999470">Review Java reference identity</a> · <a href="https://acmerobotics.github.io/ftc-dashboard/features#configuration-variables">FTC Dashboard — Configuration Variables</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/10.3.0/com/qualcomm/robotcore/hardware/Servo.html">FTC SDK — Servo</a>.</p>

<h2>26. Name operations for their intent</h2>

<p>Use calls such as claw.open(), claw.close(), lift.goHigh(), and intake.stop() so the caller reads like a description of robot behavior.</p>

<h2>27. What belongs in an OpMode?</h2>

<p>Lifecycle, subsystem creation, operator input, high-level decisions, coordination, and telemetry about the whole robot.</p>

<h2>28. What belongs in a subsystem?</h2>

<p>Hardware and configuration for the mechanism, its constants and control methods, feedback, and internal state.</p>

<h2>29. General subsystems and FTCLib</h2>

<p>This lesson uses subsystem as a general design idea. FTCLib has its own command-based classes and lifecycle. You can implement the pattern in ordinary Java.</p>

<h2>30. Organize packages for findability</h2>

<p>A useful split may be teamcode/opmodes/teleop, teamcode/opmodes/auto, teamcode/subsystems, teamcode/util, and teamcode/constants. Make names predictable for the next contributor.</p>

<h2>31. Common architecture problems</h2>

<p>Watch for a giant OpMode, copied mappings or constants, public or static motors, unauthorized extra command paths, rebuilding objects every iteration, and abstraction that obscures a simple responsibility.</p>

<h2>32. Check whether the structure helps</h2>

<p>Change a configuration name or target in one place. Check that teleoperated and autonomous modes share lift behavior and that the intake can be tested without understanding the entire drivetrain. Read an OpMode aloud to see if its coordination is clear.</p>

<h2>Review</h2>

<p>Centralize setup, make dependencies explicit, and keep mechanism behavior private behind a clear interface. Next, use state machines for timers, transitions, and non-blocking sequences.</p>

<h2>Before moving: one owner, one reference, and a timeout</h2>

<p>RobotHardware and subsystem classes are alternative examples or can be combined with explicit ownership. Use their declared packages and import the subsystem classes into the OpMode.</p>

<table><thead><tr><th>File</th><th>Dependency or behavior</th></tr></thead><tbody><tr><td>RobotHardware</td><td>Maps motors and requests zero power. Sends no claw command in INIT.</td></tr><tr><td>DriveSubsystem / IntakeSubsystem</td><td>Verify device names and directions on the actual build. Commands are limited for demonstration.</td></tr><tr><td>LiftSubsystem</td><td>Uses lift and lift_home. Test on a horizontal or supported axis and call update every cycle.</td></tr><tr><td>SubsystemTeleOp / SubsystemAuto</td><td>Use the subsystem classes. Leave disabled until the bench setup is ready.</td></tr></tbody></table>

<p>Resetting an encoder sets a logical zero. For this test, put the unpowered mechanism at its physical reference, verify the switch, and confirm zero with a fresh command after stable contact. The example does not seek the end automatically. For that workflow, see <a href="https://ftcprogrammingatlas.com/node/999576" target="_blank" rel="noopener noreferrer">Homing, limits, and recovery</a>.</p>

<p>Verify that a request without reference is rejected, repeated requests do not extend the timeout, out-of-range targets report a fault, and STOP/cancel invalidates the reference. Zero power and BRAKE may be insufficient to support a vertical lift.</p>

<h2>Reference for the practical checks</h2>

<p><a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/DcMotor.html" target="_blank" rel="noopener noreferrer">FTC SDK 12 — DcMotor and encoder modes</a>.</p>
$english$)
) as translated(id, content)
on conflict (project_id, entity_type, entity_id, field_name, language) do nothing;

with labels(kind, id, node_id, title, copy) as (values
  ('media', 321, 999477, 'REV Color Sensor V3 on a Control Hub', 'I²C wiring example for REV-31-1557. Check the pinout and port. Four-pin connectors can carry different signals.'),
  ('media', 322, 999478, 'IMU mounting — logo UP, USB FORWARD', 'FIRST example with a marked forward direction. The orientation parameters must match the physical mounting.'),
  ('media', 323, 999478, 'IMU mounting — logo LEFT, USB UP', 'FIRST example of a sideways mount. Set RevHubOrientationOnRobot to match the mount before using resetYaw().'),
  ('media', 324, 999479, 'Mecanum roller X pattern from above', 'REV diagram. The roller diagonals form an X. L and R denote wheel type. Label motor positions separately.'),
  ('snippet', 1889, 999476, 'Telemetry in LinearOpMode', 'TelemetryLinear.java calls telemetry.update() explicitly after adding data.'),
  ('snippet', 1890, 999476, 'Telemetry in iterative OpMode', 'TelemetryIterative.java uses the SDK''s regular update at the end of loop() and init_loop().'),
  ('snippet', 1891, 999476, 'Formatted telemetry', 'FormattedTelemetry.java uses format strings with illustrative numbers.'),
  ('snippet', 1892, 999476, 'Telemetry lines and groups', 'TelemetryLines.java groups related entries with addLine().'),
  ('snippet', 1893, 999476, 'Persistent Telemetry.Item', 'PersistentTelemetry.java retains items using setAutoClear(false) and updates their values.'),
  ('snippet', 1894, 999476, 'Transmission interval', 'TelemetryInterval.java configures the rate-limited Driver Station display.'),
  ('snippet', 1895, 999476, 'Measure the loop period', 'LoopTimingOpMode.java excludes the first iteration. It measures start-to-start time, including waits.'),
  ('snippet', 1896, 999476, 'RobotLog and Logcat', 'RobotLogExample.java writes tagged messages to the Robot Controller logs and Logcat.'),
  ('snippet', 1897, 999476, 'Telemetry log', 'TelemetryLogExample.java adds to the Driver Station log area. Messages after STOP may not transmit. Use RobotLog for persistent evidence.'),
  ('snippet', 1898, 999476, 'Rate-limited logging', 'RateLimitedLog.java shows periodic or state-based logging instead of emitting identical messages every iteration.'),
  ('snippet', 1899, 999478, 'IMU in LinearOpMode', 'ImuLinear.java sets logo up and USB forward, then reads yaw, pitch, and roll.'),
  ('snippet', 1900, 999478, 'IMU in iterative OpMode', 'ImuIterative.java uses the same initialization and measurements in the iterative lifecycle.'),
  ('snippet', 1901, 999478, 'Alternate hub mounting', 'ImuMountingExample.java sets logo left and USB up.'),
  ('snippet', 1902, 999478, 'resetYaw() on a rising edge', 'ResetYawExample.java sets the logical heading to zero once per observed A press.'),
  ('snippet', 1903, 999478, 'Angular velocity', 'ImuAngularVelocity.java reads the instantaneous rates about X, Y, and Z.'),
  ('snippet', 1904, 999478, 'Heading error with wrap-around', 'HeadingErrorExample.java normalizes to [-180°,180°), uses −180° for the half-turn tie, and leaves NaN or infinite inputs invalid.'),
  ('snippet', 1905, 999478, 'Full orientation telemetry', 'ImuDashboard.java reports yaw, pitch, roll, and angular velocity in iterative OpMode.'),
  ('snippet', 1906, 999478, 'Keep yaw reference across OpModes', 'KeepYawReference.java avoids an automatic reset before the next OpMode.'),
  ('snippet', 1907, 999479, 'Robot-centric mecanum in LinearOpMode', 'MecanumRobotCentric.java mixes X, Y, and rotation and normalizes the result. Confirm motor names and directions. Support the chassis for first tests.'),
  ('snippet', 1908, 999479, 'Robot-centric mecanum in iterative OpMode', 'MecanumIterative.java uses the same mixing. Confirm motor names and directions with the chassis supported.'),
  ('snippet', 1909, 999479, 'Field-centric mecanum in LinearOpMode', 'MecanumFieldCentric.java rotates translation by negative heading. Verify wiring and directions on a supported chassis.'),
  ('snippet', 1910, 999479, 'Field-centric mecanum in iterative OpMode', 'FieldCentricIterative.java requires neutral sticks for an A-edge reset. An invalid heading requests STOP. Neutral commands do not establish that the robot has physically stopped.'),
  ('snippet', 1911, 999479, 'Why normalize wheel commands?', 'MecanumNormalization.java displays raw and normalized values without mapping or moving motors.'),
  ('snippet', 1912, 999479, 'Slow mode', 'MecanumSlowMode.java applies 0.35 after normalization. Each command stays within ±0.35, regardless of actual wheel speed.'),
  ('snippet', 1913, 999479, 'Driver heading reset', 'FieldHeadingReset.java assigns the robot''s current front direction to field-forward on an A edge.'),
  ('snippet', 1914, 999479, 'Mecanum debugging telemetry', 'MecanumDebug.java reports each input component and computed wheel command.'),
  ('snippet', 1915, 999480, 'RobotHardware — centralized mapping', 'RobotHardware.java maps devices in one place. Verify wiring and direction on a supported setup. A vertical lift needs its own control and limits.'),
  ('snippet', 1916, 999480, 'RobotHardware in LinearOpMode', 'HardwareClassLinear.java creates the hardware class once. Verify names and directions and support actuators for testing.'),
  ('snippet', 1917, 999480, 'RobotHardware in iterative OpMode', 'HardwareClassIterative.java uses the existing mapping class in the iterative lifecycle. Verify names and directions and support actuators for testing.'),
  ('snippet', 1918, 999480, 'DriveSubsystem', 'DriveSubsystem.java keeps motors private and exposes drive operations. Verify mappings and directions with the chassis supported.'),
  ('snippet', 1919, 999480, 'IntakeSubsystem', 'IntakeSubsystem.java hides the motor and its power settings. Verify the mapped device and direction with the mechanism supported.'),
  ('snippet', 1920, 999480, 'LiftSubsystem', 'subsystems/LiftSubsystem.java is for a horizontal or supported bench. update() observes lift_home. zeroAtHome() needs at least 50 ms of stable contact without commanded motion. It does not home automatically. Calibrate 0–1450 ticks, 15 ticks, 0.30, and 2.5 s. STOP and faults invalidate the reference.'),
  ('snippet', 1921, 999480, 'TeleOp composed of subsystems', 'Disabled SubsystemTeleOp.java uses all three subsystem classes. GP2 X confirms stable contact. D-pad requests use edges. BACK cancels lift and intake, and Driver Station STOP ends the OpMode. Use a supported or horizontal bench.'),
  ('snippet', 1922, 999480, 'Reuse subsystems in Autonomous', 'Disabled SubsystemAuto.java uses IntakeSubsystem and LiftSubsystem on a supported or horizontal bench. Confirm the physical reference with a fresh X in INIT. update() checks the timeout; BACK and STOP cancel.'),
  ('snippet', 1959, 999477, 'DistanceSensor in LinearOpMode', 'DistanceSensorExample.java reads distance in centimeters.'),
  ('snippet', 1960, 999477, 'TouchSensor in iterative OpMode', 'TouchSensorExample.java reports isPressed() in telemetry.'),
  ('snippet', 1961, 999477, 'DigitalChannel input', 'DigitalInputExample.java reads a generic digital input.'),
  ('snippet', 1962, 999477, 'AnalogInput in iterative OpMode', 'AnalogInputExample.java reads voltage and the ratio to the channel maximum. Invalid data stays NaN. The ratio neither calibrates an angle nor sets the safe voltage input.'),
  ('snippet', 1963, 999477, 'NormalizedColorSensor', 'NormalizedColorExample.java reads normalized RGBA.'),
  ('snippet', 1964, 999477, 'VoltageSensor', 'BatteryVoltageExample.java finds the lowest valid voltage reported by the available sensors.'),
  ('snippet', 1965, 999477, 'Threshold and hysteresis', 'DistanceHysteresis.java uses illustrative 8/10 cm thresholds. Invalid, nonpositive, and nonfinite readings yield UNKNOWN, which cannot confirm that no object is present.'),
  ('snippet', 1966, 999477, 'Separate measurement from logic', 'Disabled SensorLogicExample.java leaves position unchanged in INIT. Invalid readings request the example''s GATE_CLOSED fallback. Verify the safe behavior and calibrated positions for your mechanism.')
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

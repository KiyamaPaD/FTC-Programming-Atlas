-- English beginner programming cohort for the public reader.
begin;

do $validate_sources$
begin
  if exists (
    select 1
    from (values
      (999471, 'c34cc537ea3b0fdc05e99ddcc97c2c23'),
      (999472, '3d2a27391e1964785e8365e1f2e35404'),
      (999473, 'c76803aac844fbdef43874eb19c8de24'),
      (999474, '376e56c9505a1c916aafc4f10ba7a85b'),
      (999475, '6398a8ac57dc67546170253537a1c787')
    ) as expected(id, hash)
    left join public.atlas_nodes n on n.project_id = 'ftc-main' and n.id = expected.id
    where md5(n.content) is distinct from expected.hash
  ) then
    raise exception 'A Romanian source in the beginner programming cohort has changed';
  end if;
end
$validate_sources$;

insert into public.atlas_translations
  (project_id, entity_type, entity_id, field_name, language, value, content_format)
select 'ftc-main', 'node', translated.id, 'content', 'en', translated.content, 'html'
from (values
  (999471, $english$
<h2>OpModes in FTC</h2>

<p><strong>Before:</strong> <a href="https://ftcprogrammingatlas.com/node/999470" target="_blank" rel="noopener noreferrer">Java Basics for FTC</a>. <strong>Next:</strong> <a href="https://ftcprogrammingatlas.com/node/999483" target="_blank" rel="noopener noreferrer">Wiring FTC hardware</a>, then <a href="https://ftcprogrammingatlas.com/node/999472" target="_blank" rel="noopener noreferrer">HardwareMap</a>. <a href="https://ftcprogrammingatlas.com/node/999577" target="_blank" rel="noopener noreferrer">Stopping, restarting, and resuming</a> goes deeper into the lifecycle.</p>

<p>An OpMode is a program that the Robot Controller can load and run. Driver Station shows the available OpModes and lets you select one, initialize it, start it, and stop it. You write Java, and the FTC SDK provides the environment in which your program runs.</p>

<h2>1. What is an OpMode?</h2>

<p>An FTC program normally extends an SDK class instead of defining a standalone main() method. Extend LinearOpMode to write a linear OpMode, or extend OpMode directly to write an iterative OpMode. The SDK drives both models.</p>

<h2>2. @TeleOp and @Autonomous</h2>

<p>Extending a base class alone does not put your program in the Driver Station list. Use @TeleOp or @Autonomous to register it in the appropriate category. @Disabled keeps a test in the project but hides it from the list. The name and group parameters organize the registered programs.</p>

<div data-atlas-embed="code" data-atlas-id="1935"></div>

<h3>Read the example</h3>

<p>The class extends LinearOpMode, and @TeleOp identifies it as a TeleOp. The SDK calls runOpMode(). Initialization runs before waitForStart(). After START, execution continues, and opModeIsActive() controls the active loop.</p>

<h2>3. LinearOpMode</h2>

<p>Think of this model as a sequence: initialize hardware and variables, display pre-start information if needed, wait for START, run the main sequence or loop, and exit on stop. The same model is used for both driver-controlled and autonomous periods.</p>

<h2>4. Autonomous can use the same base class</h2>

<p>A linear Autonomous program also extends LinearOpMode. Its registration annotation is @Autonomous. A full autonomous routine can add motors, localization, trajectories, and sensors while keeping the same lifecycle.</p>

<div data-atlas-embed="code" data-atlas-id="1936"></div>

<h2>5. Lifecycle of a linear OpMode</h2>

<p>After selecting the program, press INIT. The SDK enters runOpMode() to perform setup. At waitForStart(), execution waits for START or a stop request. When the program is active after START, it can run its competition logic. STOP or normal completion ends the OpMode.</p>

<h3>Which button runs which code?</h3>

<table><thead><tr><th>Action</th><th>LinearOpMode</th><th>Iterative OpMode</th></tr></thead><tbody><tr><td>INIT</td><td>runOpMode() enters setup and reaches the wait.</td><td>init() runs, then init_loop() repeats.</td></tr><tr><td>START</td><td>Execution continues from waitForStart(). Check whether STOP was requested before proceeding.</td><td>start() runs, then loop() repeats.</td></tr><tr><td>STOP during INIT</td><td>Exit initialization without beginning the match action.</td><td>Initialization ends. Do not assume start() ran.</td></tr><tr><td>STOP during the run</td><td>The active loop checks its lifecycle condition and exits cooperatively.</td><td>Callbacks return promptly, and stop() provides the normal cleanup point.</td></tr></tbody></table>

<p>The screenshots show INIT and then the START triangle. The team number and configuration visible in the official example are illustrative.</p>

<div data-atlas-embed="media" data-atlas-id="314" contenteditable="false"></div>

<div data-atlas-embed="media" data-atlas-id="315" contenteditable="false"></div>

<p><a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/tutorial_specific/android_studio/creating_op_modes/Creating-and-Running-an-Op-Mode-%28Android-Studio%29.html" target="_blank" rel="noopener noreferrer">Screenshot source: FIRST — Creating and Running an OpMode</a>.</p>

<h2>6. waitForStart()</h2>

<p>waitForStart() suspends the linear OpMode thread until the program starts or receives a stop request. Use INIT for preparation. Reserve actions intended for the active match for the code after the wait, after checking the stop condition.</p>

<h2>7. opModeIsActive()</h2>

<p>Use this lifecycle condition for the active loop in a linear OpMode. A permanent while (true) loop will not respond to STOP on its own.</p>

<div data-atlas-embed="code" data-atlas-id="1941"></div>

<h2>8. What can run during INIT?</h2>

<p>Use opModeInInit() for repeated pre-start updates: display pose, inspect camera results, read a switch, select an option, or refresh telemetry. The condition expresses the lifecycle phase directly.</p>

<div data-atlas-embed="code" data-atlas-id="1938"></div>

<h2>9. idle() and sleep()</h2>

<p>idle() yields execution time briefly. sleep(milliseconds) pauses the linear OpMode thread for the requested duration, so other logic in that thread cannot run while it is paused. Use timers and a state machine when control and telemetry need to continue during a wait.</p>

<h2>10. Iterative OpMode</h2>

<p>In a class that extends OpMode directly, the FTC SDK calls your lifecycle methods. The program is structured around callbacks rather than a single runOpMode() method.</p>

<div data-atlas-embed="code" data-atlas-id="1937"></div>

<h2>11. Lifecycle of an iterative OpMode</h2>

<p>init() runs once on INIT. init_loop() can run repeatedly before START. start() runs once on START, loop() runs repeatedly during the active period, and stop() handles normal shutdown. init() and loop() are the essential callbacks, with the others available for their respective phases.</p>

<h3>A timer can expire between updates</h3>

<p>Suppose a test LED should turn on 100 ms after START. At 80 ms the loop finds it is too early. If the next iteration begins at 160 ms, that is the first time the code can issue the command. The previous output remains in effect while the loop is paused.</p>

<table><thead><tr><th>Time</th><th>Observation</th><th>Output</th></tr></thead><tbody><tr><td>80 ms</td><td>Last check before the pause.</td><td>Off.</td></tr><tr><td>100 ms</td><td>Deadline passes during the pause.</td><td>Still off.</td></tr><tr><td>160 ms</td><td>First check after the deadline.</td><td>The code can issue the ON command.</td></tr></tbody></table>

<p>In an iterative OpMode, take the time origin in start(). In a linear OpMode, take it after waitForStart() once active. Subtract two System.nanoTime() readings from the same clock. Use an elapsed-time comparison of at least the threshold: a sample can skip the exact instant. An OFF command can be delayed in the same way. Physical output can change later than the software decision because of the command transport and hardware response.</p>

<p>Test without actuators by logging both the planned deadline and the actual time the loop issues its command. The simulator skips iterations deliberately. A real state machine should keep processing controls and telemetry while waiting. If the threshold is 105 ms and checks occur at 100 and 120 ms, when can the command first be issued? Would an exact equality test work?</p>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=state-entry-vs-schedule">Move the first update after the pause</a> · <a href="https://ftcprogrammingatlas.com/node/999481">Choose the timer origin in a state machine</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/android_studios.pdf#page=189">FIRST — Running an OpMode</a>.</p>

<h2>12. Linear and iterative styles</h2>

<h3>When to choose LinearOpMode</h3>

<p>Use it when a top-to-bottom sequence is easier to read, such as a first autonomous routine. The start boundary and your own active loop are visible in one method.</p>

<h3>When to choose iterative OpMode</h3>

<p>Use it when your architecture fits explicit init, start, loop, and stop callbacks. The SDK repeatedly calls loop(). Either model can support an advanced project.</p>

<h2>13. Keep a test out of Driver Station with @Disabled</h2>

<p>Use @Disabled on tests that should stay in TeamCode but should not be selectable at an event. Remove the annotation when the test is ready to reappear.</p>

<div data-atlas-embed="code" data-atlas-id="1939"></div>

<h2>14. Choose a name and group</h2>

<p>name determines the displayed name and group organizes the list. Choose distinct names such as Main TeleOp, Blue Left Auto, Red Right Auto, Motor Test, and Vision Test. A list of test2, test2final, and test2finalREAL is difficult to navigate under pressure.</p>

<h2>15. Preselect a TeleOp</h2>

<p>The Autonomous annotation can use preselectTeleOp with the exact name of a registered TeleOp. Preselection helps you find the intended program after Autonomous. The drive team still follows the usual INIT and START procedure.</p>

<div data-atlas-embed="code" data-atlas-id="1940"></div>

<h2>16. What @Override checks</h2>

<p>@Override tells the compiler that a method should override one declared by the base class. It catches a misspelled name or incorrect signature. Examples include runOpMode() in LinearOpMode and init() and loop() in OpMode.</p>

<h2>17. What extends provides</h2>

<p>When MainTeleOp extends LinearOpMode, it inherits SDK facilities such as hardwareMap, telemetry, gamepad1, gamepad2, waitForStart(), opModeIsActive(), sleep(), and requestOpModeStop().</p>

<h2>18. Request STOP in code</h2>

<p>Use requestOpModeStop() to request that the program stop. Structure the surrounding loops to exit cleanly as well.</p>

<div data-atlas-embed="code" data-atlas-id="1942"></div>

<h2>19. Share code between TeleOp and Autonomous</h2>

<p>Both kinds of OpMode are Java programs. They serve different match roles and are registered differently. They can reuse the same hardware classes and subsystems instead of maintaining separate copies for MainTeleOp and Autonomous.</p>

<h2>20. Common beginner mistakes</h2>

<p>Check that the class extends the intended base, the override signature is correct, and the registration annotation is present. Remove @Disabled when the test should be visible. Keep match actions after START, use a lifecycle condition in every potentially long loop, and avoid long blocking sleeps where responsiveness matters. Use distinct names and share hardware logic between OpModes.</p>

<h2>21. Keep the lifecycle in view</h2>

<p>For linear OpModes, think INIT → runOpMode() → prepare → waitForStart() → active logic → STOP. For iterative OpModes, think INIT → init() and init_loop() → START → start() and loop() → stop().</p>

<h3>Where should a snippet go?</h3>

<p>A complete Java file includes the package, imports, and class. A fragment for runOpMode() belongs inside the existing method. Put one iteration of work in an iterative loop() callback so it can return. See the <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/tutorial_specific/android_studio/creating_op_modes/Creating-and-Running-an-Op-Mode-%28Android-Studio%29.html" target="_blank" rel="noopener noreferrer">FIRST walkthrough</a> and select the matching version in the <a href="https://javadoc.io/doc/org.firstinspires.ftc" target="_blank" rel="noopener noreferrer">SDK API documentation</a>.</p>

<h2>Review</h2>

<p>OpModes give the FTC SDK a program to run. Registration annotations determine how Driver Station lists it. LinearOpMode uses runOpMode(), waitForStart(), and phase-aware loops. Iterative OpMode uses explicit callbacks. Share subsystems across TeleOp and Autonomous.</p>

<h2>STOP before START and exiting nested loops</h2>

<p>INIT may end with STOP. A linear OpMode can use opModeInInit() for its pre-start loop. After waitForStart(), check isStopRequested() before beginning an action. <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/11.0.0/com/qualcomm/robotcore/eventloop/opmode/LinearOpMode.html" target="_blank" rel="noopener noreferrer">RobotCore LinearOpMode reference</a>.</p>

<p>A lifecycle-aware outer loop does not make an inner while (motor.isBusy()) safe. Check the lifecycle inside it too, or advance a state machine one step per iteration. Take the deadline from the moment the action starts. Resetting its timer every iteration prevents expiration, and a blocked loop cannot check its own timer. A local watchdog can protect only code that still gets a chance to run.</p>

<p>Iterative OpModes express the lifecycle through callbacks. SDK execution and its protections have evolved. Check the <a href="https://github.com/FIRST-Tech-Challenge/FtcRobotController" target="_blank" rel="noopener noreferrer">release notes</a> for the version in use before applying an old timeout assumption. Continue with stopping and restarting and with homing and limits for physical mechanism references.</p>

<h2>Official sources</h2>

<p><a href="https://github.com/FIRST-Tech-Challenge/FtcRobotController" target="_blank" rel="noopener noreferrer">FIRST — FTC SDK release notes</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/11.0.0/com/qualcomm/robotcore/eventloop/opmode/LinearOpMode.html" target="_blank" rel="noopener noreferrer">FTC RobotCore 11.0.0 — LinearOpMode</a>.</p>
$english$),
  (999472, $english$
<h2>HardwareMap and Hardware Configuration</h2>

<p>HardwareMap connects Java code to the devices in Robot Configuration. The cable and port identify where a device is plugged in. The active configuration associates that port with a model and name. The Java code requests the device by its configured name and API type.</p>

<h2>1. Separate the three layers</h2>

<p>First is the physical hardware: hub, port, cable, and device. Second is Robot Configuration, which describes the physical setup. Third is Java, where the OpMode uses the device. For example, connect a motor to Motor 0, name it left_drive in the configuration, and obtain it with hardwareMap.get(DcMotor.class, "left_drive"). All three layers must agree for the expected wheel to move.</p>

<h2>2. Robot Configuration</h2>

<p>The Robot Controller stores an active configuration that describes devices on the Control Hub and any Expansion Hub. Each entry identifies the hub, physical port, type or model, and logical name. You can manage the configuration through the Robot Controller and Driver Station workflow. Confirm the active configuration before editing Java.</p>

<h3>Read a configuration entry</h3>

<div data-atlas-embed="media" data-atlas-id="316" contenteditable="false"></div>

<p>The FIRST screenshot names the device on port 0 motorTest. Code would request hardwareMap.get(DcMotor.class, "motorTest"). Choose your actual motor model and save and activate the configuration. A successful lookup confirms the software entry. Checking the wiring confirms which device is connected to it.</p>

<h2>3. Request a device with hardwareMap</h2>

<p>hardwareMap is an SDK object available to each OpMode and populated from the active configuration. The first argument to get() is the Java type or interface. The second is the configured name.</p>

<div data-atlas-embed="code" data-atlas-id="1943"></div>

<h2>4. Use the exact configured name</h2>

<p>Names are case-sensitive. If the device does not exist under the requested name and type, get() throws an exception.</p>

<div data-atlas-embed="code" data-atlas-id="1950"></div>

<h3>Choose a naming convention</h3>

<p>Names such as front_left, front_right, back_left, back_right, lift, intake, claw, and distance_front make duties clear. snake_case is one team convention. Use consistent names and keep an inventory.</p>

<h2>5. Match the type to the device</h2>

<p>The name tells the SDK which device you mean. The type selects the API you can use. For example, DcMotor is for a motor, Servo for a positional servo, and DistanceSensor for an appropriate sensor interface. The name alone never determines the Java interface.</p>

<h2>6. Declare hardware fields and map them in INIT</h2>

<p>Store device references as fields when multiple methods need them. Assign each reference during initialization.</p>

<h3>LinearOpMode</h3>

<p>Call get() from runOpMode() before waitForStart().</p>

<div data-atlas-embed="code" data-atlas-id="1944"></div>

<h3>Iterative OpMode</h3>

<p>Call get() from init(). After START, the SDK repeatedly calls loop().</p>

<div data-atlas-embed="code" data-atlas-id="1945"></div>

<h2>7. Map once during INIT</h2>

<p>Looking up a device may initialize it on first use, which can take time. Map once and reuse the references. During the run, send commands, take sensor readings, and update robot logic as needed.</p>

<h2>8. Map a first motor</h2>

<p>This complete LinearOpMode belongs in TeamCode. Adapt the configured motor name to your setup. get() supplies the reference. The sample does not start the motor. Power, direction, zero-power behavior, modes, encoders, and DcMotorEx are covered in the motors lesson.</p>

<div data-atlas-embed="code" data-atlas-id="1946"></div>

<h2>9. Map a first servo</h2>

<p>In the iterative example the same HardwareMap mechanism provides the servo reference. The servo lesson covers direction, limits, and setPosition().</p>

<div data-atlas-embed="code" data-atlas-id="1947"></div>

<h2>10. Map several devices</h2>

<p>A larger robot may need many mappings in INIT. Each of the five configured devices in this complete example follows the same pattern.</p>

<div data-atlas-embed="code" data-atlas-id="1948"></div>

<h2>11. Confirm which configuration is active</h2>

<p>If the code asks for lift but a saved configuration calls it elevator, the SDK cannot infer a replacement. Check the active configuration, exact name, requested type, hub, and wired port. This is especially useful when a known program stops working after a configuration change.</p>

<h2>12. Distinguish the port from the logical name</h2>

<p>The configuration translates left_drive to a physical port. If you move the motor cable to a new port and update the configuration while preserving the same logical name, the Java lookup can stay the same.</p>

<h3>INIT succeeds but the other wheel moves</h3>

<p>Suppose left_drive is configured on Motor 0 and right_drive on Motor 1 on one hub. If the left wheel is wired to Motor 1 and the right wheel to Motor 0, a lookup for left_drive still returns the Motor 0 device. Sending a command to it moves the right wheel. The lookup succeeded, and the wiring did not match the configuration.</p>

<p>Let \(C\) map logical name \(n\) to a configured port, and let \(P\) map that port to the physically connected wheel. The commanded wheel \(r\) is
\[
r=P(C(n)).
\]
Here \(C(\texttt{left\_drive})=0\) and \(P(0)=\text{right}\). In practice the port identity also includes the hub. Motor 0 on a Control Hub and Motor 0 on an Expansion Hub are different channels.</p>

<table><thead><tr><th>Observation</th><th>Check first</th></tr></thead><tbody><tr><td>get() fails during INIT.</td><td>Active configuration, exact name, and requested type.</td></tr><tr><td>get() succeeds, but the opposite wheel moves.</td><td>The configured port and the motor power cable at that port.</td></tr><tr><td>The intended wheel moves backward.</td><td>After confirming the port, inspect the hardware orientation and setDirection().</td></tr></tbody></table>

<p>For diagnostics, after obtaining leftDrive as a DcMotor, add <code>telemetry.addData("left_drive", "%s, port %d", leftDrive.getController().getConnectionInfo(), leftDrive.getPortNumber());</code> in INIT. Repeat for the right motor. Compare the controller and port against the wiring labels. A supported chassis with freely moving wheels lets you check the physical output separately. If you swap both names and both power cables, which wheel now responds to left_drive? What port information would distinguish the double swap from the original setup?</p>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=motor-port-mapping">Swap the configured mapping and physical wiring independently in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999483">Check the encoder wiring path</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/DcMotor.html">FTC RobotCore 12.0.0 — DcMotor</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/configuring/configuring_dc_motor/configuring-dc-motor.html">FIRST — configuring a motor</a>.</p>

<h2>13. Changing a configured name</h2>

<p>Every lookup using an older name must be updated if Robot Configuration changes it. Treat names as the interface between wiring and code, and plan changes before competition.</p>

<h2>14. get() and tryGet()</h2>

<p>Use get() for required hardware so a missing component is discovered at INIT. tryGet() can return null for genuinely optional hardware. Keep configuration errors for required devices visible.</p>

<div data-atlas-embed="code" data-atlas-id="1949"></div>

<h2>15. Report the end of INIT with telemetry</h2>

<p>After mapping, report Hardware initialized. If the OpMode fails before that marker, look at mapping or earlier initialization. The linear and iterative examples put the same marker in their corresponding INIT phase.</p>

<h2>16. Diagnose a device-not-found error</h2>

<p>Compare the name passed to get() with the active configuration. Check case, underscores, spaces inside the name, the requested type, whether the device exists, and whether the hub and port match. SDK 12 trims whitespace at the ends of the requested name. Start with the error and configuration before changing your IDE setup.</p>

<h2>17. Separate build errors from configuration errors</h2>

<p>The compiler can check that DcMotor.class is a valid Java expression. The active robot must still provide a device of the expected type called left_drive. A successfully compiled app can fail when INIT tries to find a device.</p>

<h2>18. HardwareMap and your team's hardware classes</h2>

<p>HardwareMap comes from the SDK. Classes such as Robot, Hardware, Drive, Intake, and Lift belong to the team. A team class can receive a HardwareMap and use it internally.</p>

<h2>19. Share mappings across OpModes</h2>

<p>Direct calls in an OpMode are fine in small examples. Repeating the same fifteen lookups in MainTeleOp, BlueAuto, RedAuto, MotorTest, and VisionTest makes it easy for names to drift. Move repeated mapping into reusable hardware classes or subsystems as the project grows.</p>

<h2>20. Checklist before the first Run</h2>

<p>Confirm that the correct configuration is active, names and types agree, lookups occur in INIT, and telemetry reports successful initialization. Then test physical motion separately.</p>

<h3>Mini-lab: trace a cable to its Java name</h3>

<p>With the robot off, follow one cable to the hub and note its port. Match the exact name and model in the active configuration. Run a mapping-only sample and confirm Hardware initialized. In a separate test copy, intentionally change just the name, observe the error, and restore it. Save each complete class under its public class name. Put fragments inside the methods indicated in their captions.</p>

<h2>21. Official references</h2>

<p><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/index.html">FIRST — Hardware and Software Configuration</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/tutorial_specific/android_studio/creating_op_modes/Creating-and-Running-an-Op-Mode-%28Android-Studio%29.html">FIRST — Creating and Running an OpMode in Android Studio</a> · <a href="https://github.com/FIRST-Tech-Challenge/FtcRobotController">Official FTC Robot Controller repository</a>.</p>

<h2>Review</h2>

<p>HardwareMap uses the name and type from the active configuration. Map in runOpMode() before waitForStart() or in init() for iterative code. Use get() for essential devices and handle null when using tryGet() for optional ones. A successful build or lookup does not verify physical wiring. Next, use the mapped device to learn about DC motor commands, encoders, and run modes.</p>

<h3>Verification and image sources</h3>

<p><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/configuring/configuring_dc_motor/configuring-dc-motor.html" target="_blank" rel="noopener noreferrer">FIRST — motor configuration and screenshot</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/configuring/configuring_servo/configuring-servo.html" target="_blank" rel="noopener noreferrer">FIRST — servo configuration</a>.</p>
$english$),
  (999473, $english$
<h2>DC Motors in FTC</h2>

<p>HardwareMap identifies the motor. The DcMotor API sends commands to it. DcMotorEx adds supported features such as velocity, current sensing, target tolerance, and PIDF-related calls.</p>

<h3>Power and feedback use separate connections</h3>

<div data-atlas-embed="media" data-atlas-id="317" contenteditable="false"></div>

<p>Connect a motor's power and encoder leads to the corresponding port numbers when using its encoder for motor control. Secure the mechanism and keep the moving parts free for a first bench test. The illustrated 0.15 command does not promise a particular speed. Check <a href="https://ftcprogrammingatlas.com/node/999472" target="_blank" rel="noopener noreferrer">HardwareMap and Robot Configuration</a> first.</p>

<h2>1. A first motor in LinearOpMode</h2>

<p>The complete example maps the motor during INIT. After START, holding A applies power. Releasing A or exiting sends zero.</p>

<div data-atlas-embed="code" data-atlas-id="1862"></div>

<h2>2. The same motor in iterative OpMode</h2>

<p>Map in init(), update the command in loop(), and explicitly stop the actuator in stop(). The motor API is the same in both styles.</p>

<div data-atlas-embed="code" data-atlas-id="1863"></div>

<h2>3. setPower()</h2>

<p>The usual command range is -1.0 to 1.0. The sign selects the logical direction, zero requests zero power, and the magnitude expresses the command for the current run mode. A value of 0.5 does not guarantee half the maximum RPM. Load, battery voltage, friction, and the run mode all affect the outcome.</p>

<h2>4. getPower()</h2>

<p>getPower() reports the commanded value. For measured velocity use a supported DcMotorEx.getVelocity() call and functioning encoder feedback.</p>

<h2>5. Logical direction</h2>

<p>Motors mounted on opposite sides of a drivetrain may face opposite ways. Set FORWARD or REVERSE so a positive command means forward for both sides. Verify the sign on your own robot and avoid negating it again in unrelated code.</p>

<div data-atlas-embed="code" data-atlas-id="1864"></div>

<h2>6. ZeroPowerBehavior</h2>

<p>BRAKE electrically resists rotation at zero power and reduces coasting. FLOAT allows the mechanism to coast more freely. BRAKE supplies damping, not a closed-loop position hold. A lift may still fall under gravity. Support it while testing and use appropriate position control or mechanical support where needed.</p>

<div data-atlas-embed="code" data-atlas-id="1865"></div>

<h3>When BRAKE may help</h3>

<p>Use it when you need firmer stopping or less coasting, for example on a drivetrain or a supported arm test. Evaluate actual behavior near zero speed.</p>

<h3>When FLOAT may help</h3>

<p>A flywheel may coast down naturally, or a diagnostic may need to observe mechanics without electrical braking. Choose according to the mechanism.</p>

<h2>7. Encoders</h2>

<p>getCurrentPosition() returns the tick count. To convert ticks to wheel distance or an output angle, use encoder resolution, the gear ratio, wheel or spool size, and mechanism geometry.</p>

<h2>8. Run modes</h2>

<div data-atlas-embed="code" data-atlas-id="1866"></div>

<h3>STOP_AND_RESET_ENCODER</h3>

<p>Reset the current encoder position to logical zero. This does not find a physical limit or home the mechanism. Select the intended operating mode after resetting.</p>

<h3>RUN_WITHOUT_ENCODER</h3>

<p>This is the mode closest to open-loop power control. The hub does not use the encoder to regulate speed. You can still read the encoder count with getCurrentPosition().</p>

<h3>RUN_USING_ENCODER</h3>

<p>The supported controller uses encoder feedback to regulate velocity. Understand how the configured motor and firmware interpret setPower() in this mode. DcMotorEx also exposes an explicit velocity setpoint.</p>

<h3>RUN_TO_POSITION</h3>

<p>The controller uses position feedback to drive toward a target in encoder ticks.</p>

<h2>9. Read encoder position</h2>

<div data-atlas-embed="code" data-atlas-id="1867"></div>

<p>The example resets the encoder once in init(), restores RUN_WITHOUT_ENCODER, then reads the position in loop(). Repeated resets would erase the displacement you are trying to measure.</p>

<h3>Observe the command, motion, and reading separately</h3>

<p>Mark the shaft on a supported bench setup. In RUN_WITHOUT_ENCODER, setPower(0.20) sends a normalized command. The hub drives its power stage and motor current generates torque. Motion starts when available torque overcomes the load and friction. Separately, encoder transitions change the counter read by getCurrentPosition(). At low speed, two readings 20 ms apart can show the same count even if the shaft is moving between encoder transitions.</p>

<table><thead><tr><th>Observation</th><th>What to check</th></tr></thead><tbody><tr><td>Shaft turns visibly several times, but the count stays fixed.</td><td>Check encoder cable, port mapping, and freshness of readings.</td></tr><tr><td>The shaft moves slowly and ticks change in only some iterations.</td><td>Compare the first and last readings over a longer interval.</td></tr><tr><td>The motor turns, but the output shaft does not follow.</td><td>Check transmission attachment and which shaft the encoder measures.</td></tr><tr><td>A nonzero command produces no motion or ticks.</td><td>Stop and check power, port configuration, and mechanical binding.</td></tr></tbody></table>

<p>Log actual timestamps, position, sent command, and getVelocity() if supported. Estimate velocity from the same log over about 20 ms and 200 ms. If the short-window estimate alternates between zero and spikes, investigate encoder quantization before changing the controller. What check separates stale samples from a disconnected encoder? Why do you measure speed again after adding load at the same command?</p>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=encoder-velocity-window">Simulate low-speed encoder counts</a> · <a href="https://ftcprogrammingatlas.com/node/999485">Derive velocity from two samples</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-motor-modes/tech-tip-motor-modes.html">FIRST — Motor Modes and Encoders</a>.</p>

<h2>10. RUN_TO_POSITION</h2>

<p>Verify encoder feedback, set a target, select the mode, and set a positive power magnitude. The target and current count determine direction. Monitor progress, stop when finished, and return to the appropriate mode for the next action. Configure the real motor model. This disabled bench example waits for A after START and includes B cancellation and a timeout. The 120-tick movement is illustrative. Full trajectory or lift control requires additional design.</p>

<div data-atlas-embed="code" data-atlas-id="1868"></div>

<h2>11. isBusy()</h2>

<p>isBusy() can indicate progress toward the position target. Real mechanisms may also need a timeout, a limit switch, current sensing, tolerance, or physical state validation. Decide how the OpMode responds when progress stops.</p>

<h2>12. DcMotor and DcMotorEx</h2>

<p>DcMotorEx extends DcMotor. Where supported, it adds setVelocity(), getVelocity(), current readings and alerts, target position tolerance, and PIDF-related APIs. Map as DcMotorEx when you need and can use those functions.</p>

<h2>13. Velocity control</h2>

<p>The single-argument setVelocity() takes ticks per second, and getVelocity() reports ticks per second. A velocity target is useful for repeatable flywheel speed. It still relies on feedback, a suitable motor setup, and tuning.</p>

<div data-atlas-embed="code" data-atlas-id="1869"></div>

<h2>14. Motor current</h2>

<div data-atlas-embed="code" data-atlas-id="1870"></div>

<p>A current alert threshold such as 6 A can inform isOverCurrent(). The alert itself does not disable the motor. Interpret current in the context of load and transient peaks. Software decides what to do when it observes an unexpected current.</p>

<h2>15. Power and velocity commands</h2>

<h3>setPower()</h3>

<p>Choose a normalized motor command interpreted by the active run mode. A direct drive or intake often uses this interface.</p>

<h3>setVelocity()</h3>

<p>Choose a target speed in ticks per second. It may suit a flywheel that needs repeatable speed across shots.</p>

<h2>16. What changes when battery voltage drops?</h2>

<p>The same power command may produce a different result under another load or battery voltage. Feedback, feedforward, PIDF, and voltage compensation address different parts of the problem.</p>

<h2>17. Stop a motor deliberately</h2>

<p>In a linear OpMode, place normal cleanup after the loop or sequence. In iterative code, stop() is a clear place for cleanup. During operation, request zero when the state calls for it. Make the stop intent explicit.</p>

<h2>18. Common mistakes</h2>

<p>Check the mapped interface and available features. Verify direction once, distinguish commanded power and measured speed, reset the encoder only when you intend to redefine zero, and choose a normal run mode after reset. Confirm a valid target before RUN_TO_POSITION, choose zero-power behavior for the mechanism, and convert ticks to physical units explicitly.</p>

<h2>19. Choose commands by mechanism</h2>

<p>Manual drive and intake often start with setPower(). A simple lift may use power, RUN_TO_POSITION, or custom feedback, depending on its design. A flywheel often benefits from DcMotorEx velocity control. A precise mechanism needs position feedback, and motor current can help diagnose a jam.</p>

<h2>20. Official references</h2>

<p><a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-motor-modes/tech-tip-motor-modes.html">FIRST — Motor Modes and Encoders</a> · <a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/latest/com/qualcomm/robotcore/hardware/DcMotor.html">FTC RobotCore — DcMotor</a> · <a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/latest/com/qualcomm/robotcore/hardware/DcMotorEx.html">FTC RobotCore — DcMotorEx</a> · <a href="https://github.com/FIRST-Tech-Challenge/FtcRobotController">Official FTC Robot Controller repository</a>.</p>

<h2>Review</h2>

<p>Command, motion, and measured feedback are separate. For setPower(), use the normal -1.0 to 1.0 range and the configured logical direction. Read encoder position in ticks, choose the run mode for the job, and use supported DcMotorEx functions when you need measured velocity or current. Next, study positional servos and CRServos.</p>

<h3>Verification and image sources</h3>

<p><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/connecting_devices/connecting_motor/connecting-motor.html" target="_blank" rel="noopener noreferrer">FIRST — connecting a motor and photo source</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-motor-modes/tech-tip-motor-modes.html" target="_blank" rel="noopener noreferrer">FIRST — motor modes and RUN_TO_POSITION</a> · <a href="https://docs.revrobotics.com/duo-control/hello-robot-java/part-3/using-encoder" target="_blank" rel="noopener noreferrer">REV — controlling a motor with an encoder</a>.</p>

<h2>From battery voltage to rotation under load</h2>

<p>A raised bicycle wheel speeds up easily. On an uphill road you need more torque even when speed drops. A brushed DC motor behaves similarly: current produces torque, while rotation generates a back EMF that opposes the supply.</p>

<p>$$V_{\mathrm{motor}}\approx RI+k_e\omega,\qquad \tau\approx k_t I$$</p>

<p>Here \(R\) is winding resistance, \(I\) is current, and \(k_e\omega\) is back EMF. The steady-state approximation omits inductance. At startup, back EMF is near zero; as speed rises, it accounts for more of the applied voltage.</p>

<p>Distinguish battery voltage, commanded fraction, and measured encoder speed. For positive drive in a simple PWM model, \(u\cdot V_{\mathrm{bat}}\) estimates the average applied voltage. Wiring and driver losses, current limiting, and battery sag can change the result.</p>

<p>A 6 V request needs \(6/13\approx0.462\) at 13 V and \(6/11.5\approx0.522\) at 11.5 V. The original 0.462 at 11.5 V gives about 5.31 V. An 11 V request on a 10 V supply saturates at a command of 1 and cannot reach its target. If speed falls while the command is saturated, check loaded voltage and current before changing gains. Stop a test if current is high and motion is near zero. Diagnose from normal operation without intentionally stalling the motor.</p>

<h3>Continue from battery to rotation</h3>

<p><a href="https://ftcprogrammingatlas.com/node/999681">Electricity for FTC</a> · <a href="https://ftcprogrammingatlas.com/node/999680">Brushed DC motors</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pwm">PWM lab</a>.</p>
$english$),
  (999474, $english$
<h2>Servos in FTC</h2>

<p>A positional Servo takes a position command. A continuous-rotation CRServo takes a signed power command and can keep turning. Choose the type according to the motion the mechanism needs.</p>

<h3>Identify the connector before running code</h3>

<div data-atlas-embed="media" data-atlas-id="318" contenteditable="false"></div>

<p>A hub servo port supplies power, ground, and a PWM signal. Verify the pinout and the labels on your hardware. The auxiliary +5 V ports have no PWM signal. See <a href="https://ftcprogrammingatlas.com/node/999483" target="_blank" rel="noopener noreferrer">FTC hardware wiring</a>.</p>

<h2>1. A positional servo in LinearOpMode</h2>

<p>Map the servo during INIT, then use A and B to command two positions after START. The values 0.45 and 0.55 are examples. Calibrate your own mechanism. Releasing the button keeps the last target. This program sends no setPosition() command during INIT, although a servo's power-up behavior can vary.</p>

<div data-atlas-embed="code" data-atlas-id="1871"></div>

<h2>2. A positional servo in iterative OpMode</h2>

<p>The same API works in the iterative lifecycle. Map in init() and update commands in loop().</p>

<div data-atlas-embed="code" data-atlas-id="1872"></div>

<h2>3. setPosition()</h2>

<p>The argument is a logical position between 0.0 and 1.0. Zero and one represent opposite command endpoints, and 0.5 is the logical midpoint. The servo model, PWM range, orientation, and linkage determine the angle, so 0.5 is not a universal 90° position.</p>

<h2>4. getPosition() reports the command</h2>

<p>The standard Servo interface reports the last commanded logical position. A stalled servo can report 0.8 immediately after the code requests it. To know where the shaft actually is, use suitable physical feedback.</p>

<h2>5. Servo.Direction</h2>

<p>Servo.Direction can be FORWARD or REVERSE. Reverse a mirrored servo when the same logical position should express the same mechanism intent on both sides.</p>

<div data-atlas-embed="code" data-atlas-id="1873"></div>

<h2>6. Mirrored servos</h2>

<div data-atlas-embed="code" data-atlas-id="1878"></div>

<p>A shared OPEN command expresses one intent. Individual servo horns, linkage geometry, and tolerances can still require different calibrated values.</p>

<h2>7. scaleRange()</h2>

<p>scaleRange(min, max) remaps the logical 0.0–1.0 input to a smaller command interval.</p>

<div data-atlas-embed="code" data-atlas-id="1874"></div>

<p>With FORWARD and scaleRange(0.20, 0.80), a command of 0.0 maps to 0.20, a command of 1.0 maps to 0.80, and 0.5 maps to the midpoint of that interval. The procedure changes the command range. Verify the physical travel separately so neither endpoint pushes into a hard stop.</p>

<h2>8. Calibrate mechanical positions</h2>

<p>Start from a known safe position. Move in small increments, observe clearances and the mechanism, and record useful values. Repeat on the mounted mechanism before defining named constants.</p>

<h2>9. Use descriptive constants</h2>

<p>OPEN and CLOSED express what the mechanism should do. A calibration change then has one clear location instead of a scattered number such as 0.783.</p>

<div data-atlas-embed="code" data-atlas-id="1875"></div>

<h2>10. Pick the correct API and servo mode</h2>

<p>Use setPosition() for Servo and setPower() for CRServo. The Robot Configuration device type should match the physical mode. Selecting a type on Driver Station does not reprogram a configurable servo. Set its actual mode with the manufacturer's tool when needed.</p>

<h2>11. CRServo runs continuously</h2>

<p>CRServo exposes setPower(), getPower(), setDirection(), and getDirection(). It behaves more like a simple motor. A signed command requests direction and magnitude, not a measured speed.</p>

<h2>12. CRServo in LinearOpMode</h2>

<div data-atlas-embed="code" data-atlas-id="1876"></div>

<p>Positive and negative commands select opposite logical directions. A zero command requests the neutral output.</p>

<h2>13. CRServo in iterative OpMode</h2>

<div data-atlas-embed="code" data-atlas-id="1877"></div>

<p>The stop() callback is a clear place to request zero during normal shutdown.</p>

<h2>14. CRServo direction</h2>

<p>CRServo implements DcMotorSimple. Set DcMotorSimple.Direction.FORWARD or REVERSE to define how the physical rotation corresponds to a logical sign.</p>

<h2>15. A CRServo has no position target</h2>

<p>The standard CRServo interface provides no 0.0–1.0 position setpoint. Use separate feedback or choose a different actuator when a mechanism needs known position.</p>

<h2>16. Choose Servo or CRServo</h2>

<h3>Choose Servo for positioning</h3>

<p>A claw, wrist, gate, latch, or linkage with limited travel often needs calibrated positions.</p>

<h3>Choose CRServo for rotation</h3>

<p>A roller or continuous feed mechanism may need ongoing motion with a commanded sign and magnitude.</p>

<h2>17. Set a known starting position carefully</h2>

<p>An INIT position is useful when it is safe and tested. The servo may move as soon as a new position is requested. Verify mechanical travel in small steps and keep STOP accessible. A position command of 0.5 is not 50% power.</p>

<h2>18. Allow time for movement</h2>

<p>Issuing setPosition(0.2) followed immediately by setPosition(0.8) does not give the servo time to reach 0.2. Use a measured interval or appropriate position feedback, and let a state machine handle transition timing.</p>

<h3>When can the next action start?</h3>

<p>Suppose a gate must open before a conveyor starts. getPosition() can report the open command while the shaft is still moving. What matters is whether the gate has cleared the path.</p>

<p>In a simplified constant-speed example, the arm travels from 30° to 90° at \(\omega=180^\circ/\mathrm{s}\):
\[
t_{\mathrm{travel}}=\frac{|90^\circ-30^\circ|}{180^\circ/\mathrm{s}}=\frac13\,\mathrm{s}\approx333\,\mathrm{ms}.
\]
Under a load that reduces the speed to \(120^\circ/\mathrm{s}\), the same motion takes 500 ms. A 400 ms timer is sufficient in the first model and too short in the second. If the arm sticks at 75°, the timer still expires. Measure timing over representative runs and use a limit sensor or validated analog position when arrival must be confirmed.</p>

<table><thead><tr><th>State</th><th>Evidence</th><th>Sequence action</th></tr></thead><tbody><tr><td>Command sent</td><td>setPosition() was called.</td><td>Record the time and keep updating.</td></tr><tr><td>Position confirmed</td><td>Valid feedback meets the arrival condition.</td><td>Allow the dependent action.</td></tr><tr><td>Timed out</td><td>No confirmation by the deadline.</td><td>Cancel the dependent action and report the fault.</td></tr></tbody></table>

<p>Send the command once on entry to the state. In loop(), check feedback, the time spent within tolerance, and the deadline separately. Define which result wins at the deadline and check STOP before proceeding. <strong>Practice:</strong> how long does 45° to 90° take at \(150^\circ/\mathrm{s}\)? What would a log containing only getPosition() miss?</p>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=servo-arrival-feedback">Compare a timer with position confirmation in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999511">Build an arrival condition with analog feedback</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/Servo.html">FTC RobotCore 12.0.0 — Servo</a>.</p>

<h2>19. Avoid pushing against hard stops</h2>

<p>Continuous buzzing, flexing, higher current, or warming can indicate that the commanded position exceeds useful travel. Check geometry and recalibrate the command limits. A positional servo API has no setPower() adjustment for solving this problem.</p>

<h2>20. Extended servo APIs</h2>

<p>ServoImplEx and CRServoImplEx can expose PWM range configuration or PWM enable and disable on supported hardware. Start with the standard API and use these extensions for a specific requirement.</p>

<h2>21. Common mistakes</h2>

<p>Check the configured type and actual servo mode. Distinguish requested position from shaft position. Calibrate the range and mirrored directions. Leave time between sequential commands, use named constants, and check that each requested position stays clear of physical stops.</p>

<h2>22. Official references</h2>

<p><a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/latest/com/qualcomm/robotcore/hardware/Servo.html">FTC RobotCore — Servo</a> · <a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/latest/com/qualcomm/robotcore/hardware/CRServo.html">FTC RobotCore — CRServo</a> · <a href="https://github.com/FIRST-Tech-Challenge/FtcRobotController">Official FTC Robot Controller repository</a>.</p>

<h2>Review</h2>

<p>Use setPosition() for positional servos and signed setPower() for CRServos. Direction and scaleRange() change command interpretation. Check actual motion separately. Both OpMode models use the same servo APIs. The next lesson connects these commands to gamepads.</p>

<h3>Verification and image sources</h3>

<p><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/connecting_devices/connecting_servo/connecting-servo.html" target="_blank" rel="noopener noreferrer">FIRST — connecting a servo and photo source</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-using-servos/tech-tip-using-servos.html" target="_blank" rel="noopener noreferrer">FIRST — servo power and use</a> · <a href="https://docs.axon-robotics.com/servos/quickstart" target="_blank" rel="noopener noreferrer">Axon — setup and model-specific power limits</a>.</p>
$english$),
  (999475, $english$
<h2>Gamepads in FTC</h2>

<p>FTC SDK provides gamepad1 and gamepad2 to each OpMode for the controllers assigned to Drivers 1 and 2. HardwareMap represents devices on the robot. The two gamepad objects represent operator inputs.</p>

<h2>1. First drive example in LinearOpMode</h2>

<p>The example uses two axes and arcade mixing to control a simple differential drivetrain.</p>

<div data-atlas-embed="code" data-atlas-id="1879"></div>

<h2>2. The same controls in iterative OpMode</h2>

<p>Read the same API in loop() instead of a linear OpMode's active loop.</p>

<div data-atlas-embed="code" data-atlas-id="1880"></div>

<h2>3. Analog sticks</h2>

<p>left_stick_x, left_stick_y, right_stick_x, and right_stick_y report values around -1.0 to 1.0.</p>

<h3>Why negate Y?</h3>

<p>Moving the stick up normally produces negative Y. Use <code>double drive = -gamepad1.left_stick_y;</code> to make forward a positive logical command.</p>

<h2>4. Normalize mixed commands</h2>

<p>If drive and turn both equal 1.0, drive + turn equals 2.0 on one side. Divide both wheel commands by the largest magnitude when that magnitude exceeds 1.0. This keeps both within range and preserves their ratio.</p>

<h2>5. Digital buttons</h2>

<p>a, b, x, y, the bumpers, stick buttons, D-pad directions, and start and back or their equivalents report booleans. Check the supported controller and your selected button convention.</p>

<div data-atlas-embed="code" data-atlas-id="1881"></div>

<h2>6. Held and pressed once</h2>

<h3>Held behavior</h3>

<p>Running an if (gamepad1.a) branch each time A is true suits an action that lasts while the button is held. Examples include an intake, jogging a mechanism with the D-pad, or enabling a precision mode.</p>

<h3>Pressed-once behavior</h3>

<p>Use one event per new press to toggle a claw, change a state, start an action once, or count presses.</p>

<h2>7. Detect a rising edge</h2>

<p>A rising edge is the change from false on the previous sample to true now. Compute currentA AND NOT previousA, then save the current sample for the next iteration.</p>

<div data-atlas-embed="code" data-atlas-id="1882"></div>

<h3>A short press can fall between samples</h3>

<p>Imagine taking a photograph of the button every loop. A press that begins and ends between photographs can leave no trace. Let \(b_k\) be the button state at iteration \(k\) (0 released, 1 pressed), \(e_k\) the observed press event, and \(C_k\) the count after START:
\[
e_k=(1-b_{k-1})b_k,\qquad C_k=C_{k-1}+e_k .
\]
Read the button once per iteration. Use that reading for the edge, counter, and consumers, then save it as the previous state. Read the current state at START when an already held button should not count as a new command.</p>

<table><thead><tr><th>Pressed interval</th><th>Samples at 60, 80, and 100 ms</th><th>Result</th></tr></thead><tbody><tr><td>65 ms through just before 90 ms</td><td>Released, pressed, released</td><td>One edge at 80 ms.</td></tr><tr><td>65 ms through just before 70 ms</td><td>Released, released, released</td><td>No edge.</td></tr><tr><td>80 ms through just before 85 ms</td><td>Released, pressed, released</td><td>One edge at 80 ms.</td></tr></tbody></table>

<p>The last two presses have the same duration. Their phase relative to the loop determines whether they are sampled. The detector must also see the release between two presses. The simulator starts with the state available to the SDK. A physical robot also has controller updates, Driver Station communication, and variable loop timing.</p>

<p><strong>Practice:</strong> with samples at 20, 40, and 60 ms, place a 10 ms press where it is seen, then where it is missed. What happens to the count when A was already down at START and is only released afterward?</p>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=gamepad-event-visibility">Move the press along the timeline</a> · <a href="https://ftcprogrammingatlas.com/node/999476">Check observed events with telemetry</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/11.0.0/com/qualcomm/robotcore/hardware/Gamepad.html">FTC RobotCore 11.0.0 — Gamepad</a>.</p>

<h2>8. Toggle on the edge</h2>

<p>A toggle changes state once per observed press. Testing the held value directly would toggle repeatedly as the loop runs.</p>

<div data-atlas-embed="code" data-atlas-id="1883"></div>

<h2>9. Analog triggers</h2>

<p>left_trigger and right_trigger usually range from 0.0 to 1.0. In the example, right trigger adds positive power and left trigger adds negative power. Equal inputs cancel.</p>

<div data-atlas-embed="code" data-atlas-id="1884"></div>

<h2>10. Assign driver and operator duties</h2>

<p>A common split is gamepad1 for drivetrain and gamepad2 for mechanisms. Agree on a mapping the drive team can use consistently.</p>

<div data-atlas-embed="code" data-atlas-id="1885"></div>

<h2>11. Check the controller assignment</h2>

<p>Check the Driver Station indicators for User 1 and User 2 after connecting or reassigning a controller. For competition, verify the current manual for approved wired controllers and applicable limits. The usual FTC configuration supports up to two gamepads.</p>

<h2>12. Apply a deadzone</h2>

<p>A centered stick can report a nonzero value. Set small inputs to zero to avoid drive drift. The example implements the deadzone in code before shaping, without assuming an SDK 12.0.0 Gamepad.setJoystickDeadzone() method.</p>

<div data-atlas-embed="code" data-atlas-id="1886"></div>

<h2>13. Shape the stick response</h2>

<p>The example uses \(u_{\mathrm{shaped}}=u_{\mathrm{input}}^3\). Within -1 to 1, cubing preserves sign and full-scale output while reducing the response near center. Compare linear, cubic, and other curves with the actual driver before choosing one.</p>

<h2>14. Slow mode for precision</h2>

<p>While a selected bumper or trigger is active, multiply the command by a tested factor such as 0.35. Normal mode can use 1.0. A held slow mode often works well when precision is needed for just a moment.</p>

<h2>15. Xbox and PlayStation names</h2>

<p>Supported controller aliases include A and Cross, B and Circle, X and Square, and Y and Triangle. Pick consistent names in your code and use the SDK's normalized inputs for supported controllers.</p>

<div data-atlas-embed="code" data-atlas-id="1888"></div>

<h2>16. Rumble feedback</h2>

<div data-atlas-embed="code" data-atlas-id="1887"></div>

<p>On a compatible controller, rumble can tell the driver that a mechanism is ready, a piece was detected, a target was reached, time is running low, or a mode changed. The FTC rumble command is asynchronous, so the OpMode can continue doing other work.</p>

<h2>17. Send operator intent to the subsystem</h2>

<p>Basic code can command a servo directly from a button. For a larger robot, a button can request a scoring state. The mechanism then coordinates lift, arm, and claw on its own. This keeps timing and mechanism rules in the subsystem or state machine.</p>

<h2>18. Test the controls with the driver</h2>

<p>Check which actions should be held or toggled, which buttons must work together, how far the driver's fingers must move, and whether each controller has clear responsibilities. Practise under pressure and use rumble when it can replace a glance at telemetry.</p>

<h2>19. Common mistakes</h2>

<p>Check the Y sign and normalize drive mixing. Use an edge for a toggle, keep the previous button state, and treat triggers as analog values. Avoid a deadzone so large that it loses fine control. Confirm the controller assignment and use asynchronous feedback. As the program grows, group mechanism actions into states and subsystems.</p>

<h2>20. Official references</h2>

<p><a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/latest/com/qualcomm/robotcore/hardware/Gamepad.html">FTC RobotCore — Gamepad</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/robot_building/best_practices/robot-best-practices.html">FIRST — gamepad best practices</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/control_hard_compon/ds_components/components/components.html">FIRST — Driver Station components</a>.</p>

<h2>Review</h2>

<p>Stick axes and triggers are analog. Buttons and the D-pad are Boolean inputs. For a press event, compare current and previous state. A deadzone and shaping change the driving feel, and asynchronous rumble can report events. The next lesson uses telemetry and debugging to observe these behaviors.</p>

<h2>Press events, reconnection, and rearming</h2>

<p>A held button is a state. A new press is a transition. Take the initial sample at START if a held button must not count. On SDK versions offering aWasPressed() and similar stateful methods, use one owner to read those events and share a snapshot. Independent callers consuming the same event can see different results. <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/Gamepad.html" target="_blank" rel="noopener noreferrer">FTC RobotCore 12.0.0 Gamepad reference</a>.</p>

<p>After revoking control, define neutral for all commands that can cause motion, including relevant sticks, triggers, and mechanism buttons. A separate rearm button can request control. atRest() does not account for every button or stored command.</p>

<div data-atlas-embed="code" data-atlas-id="2278"></div>

<p>The caller supplies inputPermitted based on its policy, such as an active session and no known fault. The class does not detect USB or Wi-Fi loss. In the integration example, B revokes permission. Hold neutral for 250 ms and then make a new A press to rearm. A held continuously will not rearm the mechanism.</p>

<p>A stationary controller can report the same valid input repeatedly. The API timestamp describes state changes, so verify its meaning before using it as a packet-arrival clock. A retained ID also cannot establish connection health on its own. <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/Gamepad.html" target="_blank" rel="noopener noreferrer">FTC RobotCore 12.0.0 Gamepad reference</a>.</p>

<p>Rearming enables new commands. When permission is revoked, the mechanism owner should cancel stale toggles, old targets, or queued actions.</p>

<h2>Official API</h2>

<p><a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/Gamepad.html" target="_blank" rel="noopener noreferrer">FTC RobotCore 12.0.0 — Gamepad</a>.</p>

<h2>Lab: predictable input at START and on each press</h2>

<div data-atlas-embed="media" data-atlas-id="320" contenteditable="false"></div>

<p><a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/troubleshooting_common_issues/troubleshooting-common-issues.html" target="_blank" rel="noopener noreferrer">FIRST image source — F310 MODE button</a>.</p>

<p>Run ButtonEdge without actuators and hold A for half a second. The count should increase once. Hold A before START, then release and press again. Only the new press should count. In GamepadButtons, pressing A and B together yields OPEN because A wins. Decide and document priorities. ToggleClaw sends no servo movement command during INIT, and the first new press requests OPEN. Calibrate positions before testing. Check stick readings at rest and after changing MODE, and verify rumble support. NeutralRearmGate receives permission from the caller, which must revoke permission on a known fault. In the integration example, the caller uses B for that purpose. Continue with <a href="https://ftcprogrammingatlas.com/node/999576" target="_blank" rel="noopener noreferrer">Homing and limits</a> and <a href="https://ftcprogrammingatlas.com/node/999577" target="_blank" rel="noopener noreferrer">Stopping, restarting, and resuming</a>.</p>

<h2>References for the examples</h2>

<p><a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/Gamepad.html" target="_blank" rel="noopener noreferrer">FTC SDK 12 — Gamepad</a>.</p>
$english$)
) as translated(id, content)
on conflict (project_id, entity_type, entity_id, field_name, language) do nothing;

with labels(kind, id, node_id, title, copy) as (values
  ('media', 314, 999471, 'Driver Station — INIT before initialization', 'FIRST screenshot of an example configuration and team. INIT prepares the program.'),
  ('media', 315, 999471, 'Driver Station — START and STOP after INIT', 'FIRST screenshot. The triangle starts the selected OpMode, and the square can stop it before START.'),
  ('snippet', 1935, 999471, 'Minimal linear TeleOp', 'Basic driver-controlled program. After waitForStart(), check whether STOP was requested during INIT.'),
  ('snippet', 1936, 999471, 'Minimal linear Autonomous', 'The same linear structure registered as Autonomous. Check for STOP after the wait.'),
  ('snippet', 1937, 999471, 'Minimal iterative OpMode', 'Complete IterativeExample.java, with init, init_loop, start, loop, and stop callbacks.'),
  ('snippet', 1938, 999471, 'INIT loop in LinearOpMode', 'Fragment for runOpMode(). opModeInInit() updates before START. Check for STOP after waitForStart().'),
  ('snippet', 1939, 999471, '@Disabled', 'Complete TestMotor.java. The annotation hides the program from Driver Station while the file still compiles. It sends no actuator commands.'),
  ('snippet', 1940, 999471, 'Preselect TeleOp after Autonomous', 'Complete BlueAuto.java. preselectTeleOp matches My First TeleOp exactly. The drive team still handles INIT and START.'),
  ('snippet', 1941, 999471, 'Use a lifecycle-aware loop', 'Fragment for runOpMode(), after waitForStart() and the STOP check. An iterative loop() callback should return after one update.'),
  ('snippet', 1942, 999471, 'Request STOP from code', 'LinearOpMode fragment. After requesting STOP, exit the loop.'),
  ('media', 316, 999472, 'Robot Configuration — port, type, and name', 'FIRST motor configuration screenshot. motorTest is on port 0. Choose the actual motor model and save and activate the configuration.'),
  ('snippet', 1943, 999472, 'Anatomy of hardwareMap.get()', 'Fragment for runOpMode() before waitForStart(), or for init(). Import DcMotor.'),
  ('snippet', 1944, 999472, 'Hardware initialization — LinearOpMode', 'Complete HardwareInitLinear.java. Map left_drive and claw in INIT. Use the exact configured names. No motion commands.'),
  ('snippet', 1945, 999472, 'Hardware initialization — iterative OpMode', 'Complete HardwareInitIterative.java. Map left_drive and claw in INIT. Use the exact configured names. No motion commands.'),
  ('snippet', 1946, 999472, 'First motor mapping — LinearOpMode', 'Complete MotorMappingLinear.java. Map intake and report the power command without starting the motor.'),
  ('snippet', 1947, 999472, 'First servo mapping — iterative OpMode', 'Complete ServoMappingIterative.java. Map claw without setPosition(). getPosition() reports the stored command, not shaft position.'),
  ('snippet', 1948, 999472, 'Map several devices — LinearOpMode', 'Complete HardwareLinear.java. All five devices must be in the active configuration. The example reads devices and sends no motion commands.'),
  ('snippet', 1949, 999472, 'Optional hardware — iterative OpMode', 'Complete OptionalSensor.java. Handle null from tryGet() for the optional sensor.'),
  ('snippet', 1950, 999472, 'Match the device name exactly', 'Fragment for an OpMode method with the DcMotor import. The commented name Left_Drive differs from left_drive.'),
  ('media', 317, 999473, 'Motor power cable at a REV Hub', 'FIRST photo of Motor 0 on an Expansion Hub. Encoder 0 is a separate adjacent port and is not connected in the photo.'),
  ('snippet', 1862, 999473, 'First motor — LinearOpMode', 'Complete MotorLinear.java. Hold A after START to request 0.15, then release to request zero. Support the mechanism and keep its movement path clear.'),
  ('snippet', 1863, 999473, 'First motor — iterative OpMode', 'Complete MotorIterative.java. Hold A after START to request 0.15, then release to request zero. Support the mechanism and keep its movement path clear.'),
  ('snippet', 1864, 999473, 'Drivetrain motor direction', 'Complete DirectionExample.java. Configure left_drive and right_drive. Hold A after START. Verify the direction for your mounting.'),
  ('snippet', 1865, 999473, 'BRAKE and FLOAT — iterative OpMode', 'Complete ZeroPowerExample.java. Both outputs stay at zero. BRAKE resists rotation and does not actively hold a lift position.'),
  ('snippet', 1866, 999473, 'Motor run modes', 'Complete RunModesExample.java. Hold A after START for the illustrative 0.15 command. Velocity control requires encoder feedback and the correct motor type.'),
  ('snippet', 1867, 999473, 'Read an encoder — iterative OpMode', 'Complete EncoderRead.java. Read the supported lift at zero power with FLOAT. Resetting defines a logical zero.'),
  ('snippet', 1868, 999473, 'RUN_TO_POSITION — LinearOpMode', 'Complete, disabled RunToPositionExample.java for an unloaded bench motor. A starts, B cancels, and a two-second timeout stops the test. The 120 ticks and 0.15 command are illustrative.'),
  ('snippet', 1869, 999473, 'DcMotorEx velocity', 'Complete VelocityExample.java. The 1800 target is ticks per second. Confirm the motor type and target, then hold A after START. Release for zero.'),
  ('snippet', 1870, 999473, 'DcMotorEx motor current', 'Complete MotorCurrentExample.java. Read current without starting the lift. The illustrative 6 A alert reports a threshold crossing.'),
  ('media', 318, 999474, 'Servo connector — GND, +5 V, and signal', 'FIRST photo of an Expansion Hub. Follow the markings and verify the pinout for your device.'),
  ('snippet', 1871, 999474, 'First Servo — LinearOpMode', 'Complete ServoLinear.java. Map claw. A and B command illustrative positions after START. Releasing either button retains the last target.'),
  ('snippet', 1872, 999474, 'First Servo — iterative OpMode', 'Complete ServoIterative.java. Map claw. A and B command illustrative positions after START. Releasing either button retains the last target.'),
  ('snippet', 1873, 999474, 'Servo.Direction', 'Complete ServoDirectionExample.java. Map left_claw and right_claw. Check the mount, horn, and individual calibration.'),
  ('snippet', 1874, 999474, 'scaleRange() — iterative OpMode', 'Complete ServoScaleRange.java. Set FORWARD and map 0.0–1.0 to 0.20–0.80. A and B request the endpoints. Check physical clearances separately.'),
  ('snippet', 1875, 999474, 'Name calibrated servo positions', 'Complete ServoPositions.java. A requests OPEN and B CLOSED. Replace 0.78 and 0.34 with measured positions for your claw.'),
  ('snippet', 1876, 999474, 'CRServo — LinearOpMode', 'Complete CRServoLinear.java. Configure and physically set intake_servo to continuous rotation. Hold A after START and release for zero power.'),
  ('snippet', 1877, 999474, 'CRServo — iterative OpMode', 'Complete CRServoIterative.java. Configure and physically set intake_servo to continuous rotation. Hold A after START and release for zero power.'),
  ('snippet', 1878, 999474, 'Two mirrored servos', 'Complete MirroredServos.java. OPEN and CLOSED are examples. Verify linkage geometry and calibrate each side.'),
  ('media', 320, 999475, 'F310 — MODE button', 'FIRST photo showing the MODE button. Check the mode if the stick and D-pad appear swapped. Consult the current manual for approved controllers.'),
  ('snippet', 1879, 999475, 'Gamepad drive — LinearOpMode', 'Complete GamepadLinear.java. Verify names and direction. Support the chassis for initial wheel tests.'),
  ('snippet', 1880, 999475, 'Gamepad drive — iterative OpMode', 'Complete GamepadIterative.java. Same drive mapping in the iterative lifecycle. Verify names and direction with the chassis supported.'),
  ('snippet', 1881, 999475, 'Buttons, bumpers, and D-pad', 'Complete GamepadButtons.java. A requests OPEN and takes priority over B. Calibrate the illustrated positions.'),
  ('snippet', 1882, 999475, 'Rising edge — LinearOpMode', 'Complete ButtonEdge.java. Act once at a released-to-pressed transition.'),
  ('snippet', 1883, 999475, 'Toggle — iterative OpMode', 'Complete ToggleClaw.java. No command in INIT. A new press changes between OPEN and CLOSED. Calibrate targets separately.'),
  ('snippet', 1884, 999475, 'Analog trigger input', 'Complete TriggerIntake.java. Trigger readings are continuous. Verify names and direction on a supported mechanism.'),
  ('snippet', 1885, 999475, 'gamepad1 and gamepad2', 'Complete disabled TwoGamepads.java. Demonstrates separate driver and operator inputs. The example lift axis requires homing and limits for real integration.'),
  ('snippet', 1886, 999475, 'Deadzone and input shaping', 'Complete ShapedInput.java with a custom deadzone and cubic shaping. Verify names and directions with the chassis supported.'),
  ('snippet', 1887, 999475, 'Rumble feedback', 'Complete RumbleFeedback.java. Use a compatible controller. isRumbling() reflects the SDK estimate rather than physical confirmation.'),
  ('snippet', 1888, 999475, 'Xbox and PlayStation aliases', 'Complete ButtonAliases.java. FTC SDK exposes both naming conventions for the main buttons.'),
  ('snippet', 2278, 999475, 'NeutralRearmGate — neutral, then a fresh command', 'Complete NeutralRearmGate.java. Gates commands based on permission provided by the caller. It does not detect a lost connection.')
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

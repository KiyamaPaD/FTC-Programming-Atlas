-- English localization for state machines, PID, wiring, Dashboard and encoders.
begin;

do $validate_sources$
begin
  if exists (
    select 1
    from (values
      (999481, '959ac74a1b89162a629ce6fd9929248a'),
      (999482, '70380989478d91e9ac08850849e982c3'),
      (999483, '523eeec446fa6699759bfbccdba5d066'),
      (999484, '7efba29302a03580e144525aab6b3536'),
      (999485, 'ffb78d0043c0edd11f9a8f53ae1d3807')
    ) as expected(id, hash)
    left join public.atlas_nodes n on n.project_id = 'ftc-main' and n.id = expected.id
    where md5(n.content) is distinct from expected.hash
  ) then
    raise exception 'A Romanian source in the state machines and control cohort has changed';
  end if;
end
$validate_sources$;

insert into public.atlas_translations
  (project_id, entity_type, entity_id, field_name, language, value, content_format)
select 'ftc-main', 'node', translated.id, 'content', 'en', translated.content, 'html'
from (values
  (999481, $english$
<h2>State Machines in FTC</h2>

<p>A scoring sequence might close the claw, wait, raise the lift, confirm its arrival, release the piece, retract, and stop on a fault. A state machine makes the current phase and the conditions for leaving it explicit.</p>

<h2>1. States, behavior, and transitions</h2>

<p>A state identifies the active phase. Behavior is what the mechanism does in that phase. A transition states when and why it moves to the next phase. Java enums give each state a meaningful name.</p>

<h2>2. A first state machine in iterative OpMode</h2>

<div data-atlas-embed="code" data-atlas-id="1923"></div>

<p>A single enum variable gives the mechanism one mutually exclusive phase, such as IDLE, INTAKING, or READY.</p>

<h2>3. A state machine in LinearOpMode</h2>

<div data-atlas-embed="code" data-atlas-id="1924"></div>

<p>Evaluate the switch inside while (opModeIsActive()) to advance the state machine one iteration at a time.</p>

<h2>4. Why use an enum?</h2>

<p>State.READY_TO_SCORE is easier to read and search than the integer 2. The type also restricts the variable to named states.</p>

<h2>5. What sleep() pauses</h2>

<p>sleep() suspends that thread. During a long pause the loop cannot process gamepad inputs, update other mechanisms, or react to sensor changes. A short autonomous example may use sleep(), but reactive behavior benefits from measured time and repeated updates.</p>

<h2>6. Run a timed sequence without blocking</h2>

<div data-atlas-embed="code" data-atlas-id="1925"></div>

<p>ElapsedTime measures time in the current state while the loop keeps driving, reading inputs, updating telemetry, and running other subsystems.</p>

<h2>7. Record the state entry time</h2>

<div data-atlas-embed="code" data-atlas-id="1926"></div>

<p>Let setState() update the state and reset the timer when the transition actually occurs.</p>

<h3>A minimum duration and a fixed window use different clocks</h3>

<p>An LED should be active between 100 and 200 ms after START. If the loop returns at 160 ms, only 40 ms remain in the fixed window. If the requirement is at least 100 ms of actual ON time, the earliest OFF command is at 260 ms.</p>

<p>Let \(t_0\) denote START, \(t_e\) actual entry into ACTIVE, and \(D=100\,\mathrm{ms}\) the minimum duration:
\[
t_{\mathrm{fixed\ end}}=t_0+200\,\mathrm{ms},\qquad
t_{\mathrm{relative\ end}}=t_e+D .
\]</p>

<table><thead><tr><th>First eligible update</th><th>Fixed window</th><th>Time since entry</th></tr></thead><tbody><tr><td>100 ms</td><td>On until 200 ms</td><td>On until 200 ms</td></tr><tr><td>160 ms</td><td>On until 200 ms, active for 40 ms</td><td>On until 260 ms, active for 100 ms</td></tr><tr><td>220 ms</td><td>Window already passed, skip signal</td><td>On until 320 ms, active for 100 ms</td></tr></tbody></table>

<p>The table assumes a check at each stated OFF time. For a minimum duration check elapsed &gt;= duration relative to actual entry. For a fixed window check the end before emitting the signal. The LED can be skipped. A required sensor confirmation needs an explicit timeout transition such as FAULT with actuation inhibited. Elapsed time does not confirm completion. <strong>Practice:</strong> compute both durations if the first update is at 180 ms. What changes if the OFF check runs 20 ms late?</p>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=state-entry-vs-schedule">Compare both timing rules in the simulator</a> · <a href="https://ftcprogrammingatlas.com/node/999471">See when the OpMode can first check a threshold</a>.</p>

<h2>8. Entry actions</h2>

<p>Reset timers, capture initial position, or set a new target once on entering a state. Place the action in setState(), an entry method, or the accepted request path.</p>

<h2>9. Turn a gamepad edge into a request</h2>

<div data-atlas-embed="code" data-atlas-id="1927"></div>

<p>Use a new press for a request that should run once. Use a held input when the action should last only while the operator holds the control.</p>

<h2>10. Give mechanism modes meaningful names</h2>

<div data-atlas-embed="code" data-atlas-id="1928"></div>

<p>STOWED, INTAKE, SCORE_LOW, and SCORE_HIGH communicate intent better than unrelated direct button-to-actuator assignments. They also make telemetry easier to interpret.</p>

<h2>11. A preset and a sequence</h2>

<p>MechanismStates previews preset targets without controlling hardware or confirming arrival. A real scoring sequence may need CLOSE_CLAW, WAIT_FOR_CLAW, RAISE_LIFT, and READY_TO_SCORE.</p>

<h2>12. Own the sequence inside the subsystem</h2>

<div data-atlas-embed="code" data-atlas-id="1929"></div>

<p>The OpMode can request scoring with scoring.requestHigh() and call scoring.update() each loop. The subsystem manages transitions such as RAISING to READY_TO_SCORE.</p>

<h2>13. Requests and updates</h2>

<p>A request changes intent. update() advances the sequence. getState() gives telemetry a way to report progress without duplicating internal timers or targets.</p>

<h2>14. Autonomous as a state machine</h2>

<div data-atlas-embed="code" data-atlas-id="1930"></div>

<p>The example uses drive, drop, then park. Other transitions can depend on path completion, target error, vision, a sensor, or a deadline.</p>

<h2>15. Transition conditions</h2>

<p>Triggers can include a press edge, timing, encoder position, isBusy(), a limit switch, a distance classifier, path completion, or an explicit combination of guards.</p>

<h2>16. Timeouts</h2>

<p>A mechanism can remain busy indefinitely. A false isBusy() by itself does not prove arrival either. Check error, reference, bounds, and faults. Add a time limit where the hardware may never reach the condition.</p>

<div data-atlas-embed="code" data-atlas-id="1931"></div>

<h2>17. A FAULT state</h2>

<p>Give failures an explicit state that defines how to stop, keep the mechanism safe, report the fault, and allow a deliberate recovery.</p>

<h2>18. Terminal states</h2>

<p>DONE, FINISHED, or a defined IDLE state makes sequence completion explicit.</p>

<h2>19. Choose whether transitions can chain</h2>

<p>Normally process the current state, select the next state, and return to the loop. Chaining IDLE → START → MOVE → DONE in one iteration can skip needed observations or waits.</p>

<h2>20. Keep switch(state) readable</h2>

<p>Move long actions to methods such as updateScoringState() or enterRetracting(). The switch should make the active phase and guards easy to find.</p>

<h2>21. Replace mutually exclusive flags with one state</h2>

<p>Several independent flags can become true together. State.RETRACTING expresses one phase directly.</p>

<h2>22. Use state machines in TeleOp too</h2>

<p>Intake, scoring, climbing, transfer, and homing can have ordered phases even while the driver controls the rest of the robot.</p>

<h2>23. Allow intentional cancellation</h2>

<p>A cancellation can stop the mechanism and enter UNREFERENCED. Only use STOWED when its physical reference is confirmed. A separate manual recovery path can help diagnose a fault.</p>

<h2>24. Show the active state in telemetry</h2>

<p>Report the state, time in it, target, relevant sensor or encoder reading, and fault status. This points to the guard that is holding the sequence.</p>

<h2>25. Sketch a state diagram</h2>

<p>For example, STOWED → INTAKE → TRANSFER → READY → SCORE → RETRACT → STOWED. Write a condition beside each arrow and add timeout and cancel paths.</p>

<h2>26. Combine state machines with subsystems</h2>

<p>The subsystem owns the mechanism. The state machine defines how that mechanism changes behavior over time. This prepares the design for commands, schedulers, and event-driven code.</p>

<h2>27. Common mistakes</h2>

<p>Avoid long TeleOp sleeps, resetting timers every loop, repeating requests on held buttons, missing timeouts, unclear faults, duplicated hardware writes, and sequences that cannot be cancelled. Report state and time while testing.</p>

<h2>28. When a state machine is unnecessary</h2>

<p>A bumper that runs the intake while held and stops it on release can use one simple condition. Add states when order, phases, and transitions matter.</p>

<h2>Review</h2>

<p>Use named states, short updates, and explicit transitions. Record entry time, detect new requests, and handle deadlines and faults. Next compare a timed sequence with feedback control.</p>

<h2>A request, movement, and confirmation are distinct</h2>

<table><thead><tr><th>Situation</th><th>Expected behavior</th></tr></thead><tbody><tr><td>A held at START in the actuator example</td><td>Wait for release and a new press.</td></tr><tr><td>Cancel during motion</td><td>Stop the command without claiming STOWED.</td></tr><tr><td>isBusy() false with large remaining error</td><td>Enter fault, not READY.</td></tr><tr><td>Same request each loop</td><td>Do not extend the timer of active motion.</td></tr><tr><td>Deadline passed or reference invalid</td><td>Fault and explicit recovery at the reference.</td></tr></tbody></table>

<p>MechanismStates is hardware-free. ScoringSubsystem is a bench example that depends on LiftSubsystem from <a href="https://ftcprogrammingatlas.com/node/999480" target="_blank" rel="noopener noreferrer">FTC Software Architecture</a>. StateTimeoutExample demonstrates command and cleanup. Its READY flag is not a stability-over-time check or vertical lift holding controller. For a dry run, list state, target, and reason for START → X → Y → timeout → cancel → X. On the test fixture, record the switch and telemetry together.</p>

<h2>Reference</h2>

<p><a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/eventloop/opmode/LinearOpMode.html" target="_blank" rel="noopener noreferrer">FTC SDK 12 — LinearOpMode lifecycle</a>.</p>
$english$),
  (999482, $english$
<h2>PIDF Lab: Compare Terms on the Same Flywheel</h2>

<p>On a bicycle, you can estimate how much effort will hold a steady speed on level ground. That estimate is feedforward. When you reach a hill, you look at your speed and correct for the difference. That is feedback. For a flywheel, use a speed target, an encoder measurement, and a motor command.</p>

<table><thead><tr><th>Term</th><th>Question</th><th>Effect</th></tr></thead><tbody><tr><td>F</td><td>How much effort should this speed need?</td><td>Provides a baseline even at zero error.</td></tr><tr><td>P</td><td>How far away is the measurement now?</td><td>Corrects in proportion to current error. P alone may leave an offset.</td></tr><tr><td>I</td><td>How much signed error has accumulated?</td><td>Can address persistent offsets. Uncontrolled accumulation during saturation can delay recovery.</td></tr><tr><td>D</td><td>How fast is the situation changing?</td><td>Can damp a rapid approach, but amplifies noise. Derivative on measurement avoids a direct setpoint kick.</td></tr></tbody></table>

<h3>Calculate one update by hand</h3>

<p>The target is 1200 TPS. Speed increases from 1080 to 1100 TPS in 0.02 s, so error is +100 TPS and measured slope is +1000 TPS/s. Previous error area was 8 TPS·s. With D on measurement:
$$A_k=8+100\cdot0.02=10,\qquad u=0.65+0.001\cdot100+0.003\cdot10-0.00004\cdot1000=0.74$$
The gains put each contribution in the same normalized command unit. If your controller works in volts, convert to the actuator's normalized command separately. The hand example uses different gains from the simulation.</p>

<h3>Read the graph before changing gains</h3>

<div data-atlas-embed="media" data-atlas-id="376" contenteditable="false"></div>

<p>All curves start at zero. P alone settles near 841 TPS, with about 359 TPS of error producing the command needed at equilibrium. A temporary load between 3 and 4 seconds drops speed. F estimates the unloaded demand. P corrects for current error and I retains accumulated error. Compare dip, overshoot, and time spent back within tolerance separately.</p>

<p>The model uses 20 ms steps, a 0.45 s time constant, a no-load equilibrium of 1800u TPS, and command limited to 0–1. Load subtracts 240 TPS from the modeled equilibrium. \(K_P=0.0013\), \(F=1200/1800\) where enabled, and \(K_I=0.0019\) for the integral-enabled curve. Integration pauses when saturated and the error pushes farther into saturation. D stays zero. This is a simulation, not tuning data. To compare hardware runs, keep target and load controlled and record target, speed, applied command, battery voltage, and time. Try the <a href="https://ftc-control-theory-atlas-v5.vercel.app/SIMULATOR.html">Control Atlas V5 simulator</a>.</p>

<h2>PID in detail and FTC examples</h2>

<h2>PID in FTC: from sensor to motor command</h2>

<p>A cyclist aiming for 15 km/h needs more effort on a hill. Comparing the speedometer to that target and correcting the pedal effort is feedback. On a robot, the encoder supplies the observation. Use consistent signs, units, timing, and an achievable target.</p>

<h3>1. Distinguish the five quantities</h3>

<table><thead><tr><th>Symbol</th><th>Meaning</th><th>Flywheel example</th></tr></thead><tbody><tr><td>r(t)</td><td>Setpoint</td><td>1500 ticks/s</td></tr><tr><td>y(t)</td><td>Measurement</td><td>1400 ticks/s</td></tr><tr><td>e(t) = r(t) − y(t)</td><td>Signed error</td><td>+100 ticks/s</td></tr><tr><td>u(t)</td><td>Actuator command</td><td>0.60 normalized command or 7.2 V, depending on the implementation</td></tr><tr><td>Δt</td><td>Time between updates</td><td>20 ms = 0.020 s</td></tr></tbody></table>

<p>A command of 0.60 does not imply 60% of a guaranteed speed. Load, voltage, and friction affect motion. Read → compute error → calculate command → apply interlocks and limits → write once → measure again. Check the sign first: positive effort must move the measured quantity in the expected direction.</p>

<h3>2. P responds to current error</h3>

<p>\(P=K_p e\). With Kp = 0.002 per TPS, +100 TPS gives +0.20, +50 gives +0.10, and −50 gives −0.10. A P-only position controller with Kp = 0.01 per tick needs 20 ticks of error to supply a steady 0.20 command against a constant load. Feedforward can supply baseline effort, and I can address a remaining offset.</p>

<h3>3. I accumulates signed error over time</h3>

<p>Each rectangular time step adds current error times measured duration:
\[\begin{aligned} S_k&amp;=S_{k-1}+e_k\,\Delta t\\ I_k&amp;=K_i S_k\end{aligned}\]
If you store \(I\) directly, add \(K_i e_k\Delta t\) once. A +10 error for 0.2 s and 0.3 s adds 2 and 3. A −10 error for 0.1 s brings the total to 4. This discrete sum approximates \(S(t)=\int_0^t e(\tau)\,\mathrm d\tau\). It is signed and can cancel. Without anti-windup the integrator can keep growing while the actuator is saturated and overshoot after the load clears.</p>

<h3>4. D responds to the rate of change</h3>

<p>\[\begin{aligned}\frac{\mathrm{d}e}{\mathrm{d}t}&amp;\approx\frac{e_k-e_{k-1}}{\Delta t}\\ D_k&amp;=K_d\frac{e_k-e_{k-1}}{\Delta t}\end{aligned}\]
If position error falls from 20 to 10 ticks over 0.1 s, its slope is −100 ticks/s. With Kd = 0.001 output units per tick/s, D is −0.10. Constant error gives zero slope. The continuous derivative is the limit of a difference quotient, while robot code uses finite measured sample intervals. Encoder quantization and noise can dominate small intervals.</p>

<p><strong>Separate reference changes from measured changes:</strong>
\[
e_k-e_{k-1}=(r_k-r_{k-1})-(y_k-y_{k-1})
\]
If the target jumps from 1500 to 2000 TPS across 10 ms and measured speed holds at 1500, derivative on error sees +50,000 TPS/s. With Kd = 0.00002 duty·s/TPS, D alone requests +1.00. Using \(-K_d\Delta y/\Delta t\) gives zero for that setpoint jump. If the target holds steady and speed drops by 50 TPS in 10 ms, both give +0.10. Measurement derivative has velocity units for position feedback and acceleration units for velocity feedback. What happens if speed increases by 50 TPS, or both target and speed rise together? <a href="https://ftcprogrammingatlas.com/node/999523">Continue with setpoint weighting in 2DOF PID</a>.</p>

<h3>5. Complete formula and gain units</h3>

<p>\[\begin{aligned}u_{\mathrm{raw}}(t)&amp;=K_p e(t)+K_i\int_0^t e(\tau)\,\mathrm{d}\tau+K_d\frac{\mathrm{d}e}{\mathrm{d}t}+u_{\mathrm{FF}}(t)\\u_{\mathrm{applied}}&amp;=\operatorname{clamp}(u_{\mathrm{raw}},u_{\min},u_{\max})\end{aligned}\]
If the allowed maximum is 0.30, a raw request of 0.70 becomes 0.30. That does not remove the error or update the integrator's policy. FF estimates the required effort before feedback corrects it.</p>

<table><thead><tr><th>Term</th><th>Unit if error has unit X and output unit U</th><th>Reason</th></tr></thead><tbody><tr><td>Kp</td><td>U/X</td><td>Multiply by error.</td></tr><tr><td>Ki</td><td>U/(X·s)</td><td>Multiply by accumulated error area.</td></tr><tr><td>Kd</td><td>U·s/X</td><td>Multiply by error slope.</td></tr><tr><td>FF</td><td>U</td><td>All output contributions share a unit.</td></tr></tbody></table>

<p>For velocity error in ticks/s and output in volts, Ki is V/tick. Gains must be rescaled when changing measurement or command units.</p>

<h3>6. A complete two-step calculation</h3>

<p>Use target 100 ticks, dt = 0.1 s, Kp = 0.01, Ki = 0.02, Kd = 0.001, initial area zero, and FF zero. First D is zero because no previous sample exists.</p>

<table><thead><tr><th>Step</th><th>Measured / error</th><th>Area</th><th>P</th><th>I</th><th>D</th><th>Raw</th></tr></thead><tbody><tr><td>1</td><td>80 / +20</td><td>2</td><td>0.20</td><td>0.04</td><td>0</td><td>0.24</td></tr><tr><td>2</td><td>90 / +10</td><td>3</td><td>0.10</td><td>0.06</td><td>−0.10</td><td>0.06</td></tr></tbody></table>

<p>As the positive error shrinks, P falls, I still grows, and D subtracts. SimplePid reproduces the calculations on a computer. The samples do not simulate inertia or establish stability.</p>

<h3>7. Flywheel and lift use different measurements</h3>

<p>A flywheel targets speed. A shot can reduce speed, making error positive and increasing feedback effort. P plus FF may be enough. A lift targets position and requires physical zero and limits. Gravity still acts at zero error. A vertical lift must not rely on zero power or BRAKE alone to support its load. The position samples here are passive. REV's built-in PIDF coefficient F follows the hub controller's conventions. Treat a custom feedforward model in volts as a separate implementation.</p>

<h3>8. Design an experiment</h3>

<p>Check units, sign, limits, and position reference. Begin with passive calculations and measure a freely rotating, supported shaft. Start a controlled powered test with I and D zero, estimate FF, and change P conservatively. Record target, measurement, dt, P/I/D/FF, raw command, and applied command. Check saturation before increasing gains. Add I or D only for an observed problem and compare a repeatable disturbance. Define reset and resume policy after faults or pauses. Keep controller state between loops. <strong>Practice:</strong> +10 error for 0.2 s and −10 for 0.2 s cancel in the signed integral. A stationary encoder and a setpoint step can kick D on error while D on measurement remains zero.</p>

<h3>Code and dependencies</h3>

<p>PIDController lives in the control package. The position OpModes are passive. SimplePid is a desktop program. Code uses seconds and rejects invalid timing instead of silently producing a plausible command.</p>

<h3>Reusable PIDController</h3>

<div data-atlas-embed="code" data-atlas-id="1969" contenteditable="false"></div>

<p>This teaching controller is unsaturated and differentiates error. Invalid timing, invalid readings, or pauses over 0.25 s produce NaN and reset its memory. The integrating caller must stop the actuator on failure and provide anti-windup for powered I control.</p>

<h3>P control in LinearOpMode</h3>

<div data-atlas-embed="code" data-atlas-id="1967" contenteditable="false"></div>

<p>Reads the encoder relative to START and previews a command with I off. No motor output, mode change, or encoder reset is applied.</p>

<h3>PID position in iterative OpMode</h3>

<div data-atlas-embed="code" data-atlas-id="1968" contenteditable="false"></div>

<p>The same passive approach with iterative callbacks. A START reference does not home a lift.</p>

<h3>A minimal PID with dt</h3>

<div data-atlas-embed="code" data-atlas-id="2122" contenteditable="false"></div>

<p>SimplePid.java plus PIDController.java reproduce the two arithmetic steps without hardware.</p>

<h3>Tuning telemetry</h3>

<div data-atlas-embed="code" data-atlas-id="2123" contenteditable="false"></div>

<p>This integration fragment expects an owner-provided permit, fresh sample, and timing. It uses an illustrative ±0.3 clamp and Ki = 0. STOP/finally must send zero. A clamp alone gives no anti-windup behavior.</p>

<h3>Further reading</h3>

<p><a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/introduction/introduction-to-pid.html" target="_blank" rel="noopener noreferrer">WPILib — PID concepts</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-motor-modes/tech-tip-motor-modes.html" target="_blank" rel="noopener noreferrer">FIRST — FTC motor modes</a> · <a href="https://ftcprogrammingatlas.com/node/999486" target="_blank" rel="noopener noreferrer">Feedforward</a> · <a href="https://ftcprogrammingatlas.com/node/999487" target="_blank" rel="noopener noreferrer">Robust PID</a> · <a href="https://ftcprogrammingatlas.com/node/999488" target="_blank" rel="noopener noreferrer">setVelocity and REV PIDF</a> · <a href="https://ftcprogrammingatlas.com/node/999495" target="_blank" rel="noopener noreferrer">Step response lab</a>.</p>

<h3>Flywheel tuning video</h3>

<div data-atlas-embed="media" data-atlas-id="303" contenteditable="false"></div>

<p>Evaluate the video's “30x” claim by comparing response time under the same conditions and with consistent units. A video's gains are specific to its setup.</p>

<h2>Steady-state error and error area</h2>

<div data-atlas-embed="media" data-atlas-id="336" contenteditable="false"></div>

<p>In the WPILib illustration, orange is the target, blue is angular velocity in rad/s, and gray is the error area. P can leave a steady offset. <a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/introduction/introduction-to-pid.html" target="_blank" rel="noopener noreferrer">Image and explanation</a>.</p>

<h3>Variable feedforward</h3>

<p>Compare the command needed to hold each speed before asking feedback to cover a large baseline mismatch. <a href="https://ftcprogrammingatlas.com/node/999486" target="_blank" rel="noopener noreferrer">Variable feedforward lab</a>.</p>

<h3>Try PID on the same plant</h3>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=formulas&amp;entry=pid">PID formula</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pid">PID and anti-windup simulator</a>.</p>
$english$),
  (999483, $english$
<h2>Wiring and Connecting FTC Hardware</h2>

<p>Before programming HardwareMap, identify where each real connector goes and what it carries. Similar plugs can have different pinouts and purposes.</p>

<h2>1. Separate power, signals, and data</h2>

<table><thead><tr><th>Role</th><th>What it carries</th><th>Examples</th></tr></thead><tbody><tr><td>Power</td><td>Electrical energy</td><td>XT30 supply, motor power, servo power</td></tr><tr><td>Signal</td><td>A command or measurement</td><td>Servo PWM, analog feedback, digital input</td></tr><tr><td>Data</td><td>Digital communication</td><td>I²C, RS485, USB</td></tr></tbody></table>

<h2>2. Control Hub port families</h2>

<div data-atlas-embed="media" data-atlas-id="293"></div>

<p>XT30 supplies the hub. Motor 0–3 drive DC motors, Encoder 0–3 read feedback, and Servo 0–5 provide power, ground, and a PWM signal. I²C, analog, and digital ports serve different sensors. RS485 connects hubs.</p>

<h3>Similar-looking ports have different functions</h3>

<table><thead><tr><th>Port</th><th>Purpose</th><th>Check</th></tr></thead><tbody><tr><td>Servo 0–5</td><td>Ground, supply, PWM</td><td>Use for Servo or CRServo.</td></tr><tr><td>+5V POWER</td><td>Auxiliary supply</td><td>No PWM command.</td></tr><tr><td>RS485</td><td>Hub-to-hub data</td><td>Requires the separate XT30 power path.</td></tr><tr><td>UART</td><td>REV diagnostic interface</td><td>Different function from RS485.</td></tr><tr><td>Analog</td><td>Four channels on two connectors</td><td>Identify the pin and configured channel.</td></tr><tr><td>Digital</td><td>Eight channels on four connectors</td><td>Identify the N or N+1 channel.</td></tr></tbody></table>

<p>For the documented REV configuration, the servo limit is 2 A per pair (0–1, 2–3, 4–5), and 5 A is shared between servos and auxiliary +5 V outputs. Match the hub model and actuator needs to their documentation before selecting a supply.</p>

<h2>3. Battery, main switch, and XT30</h2>

<div data-atlas-embed="media" data-atlas-id="294"></div>

<p>The power route is battery → main power switch → Control Hub. An Expansion Hub can receive power through a separate XT30 cable from the same supply chain.</p>

<div data-atlas-embed="media" data-atlas-id="295"></div>

<p>Turn off the robot before connecting or disconnecting power, motors, or hub cables.</p>

<h2>4. Expansion Hub needs two connections</h2>

<div data-atlas-embed="media" data-atlas-id="296"></div>

<p>Use XT30 for power and the documented three-pin JST PH RS485 link for data. Power alone can light the hub without communication. The data cable alone does not supply the hub's operating power.</p>

<h2>5. Identify common cable families</h2>

<h3>5.1. Two-pin JST VH — motor power at the hub</h3>

<div data-atlas-embed="media" data-atlas-id="297"></div>

<p>REV Motor ports use the larger keyed, latching JST VH connector. It carries motor power. The feedback lead is separate.</p>

<h3>5.2. JST PH — encoder, analog, digital, I²C, and RS485 variants</h3>

<div data-atlas-embed="media" data-atlas-id="298"></div>

<p>Four-pin JST PH plugs occur on encoder, analog, digital, and I²C ports. Three-pin JST PH appears for RS485 or UART. Check the device, pinout, and port rather than counting wires alone.</p>

<h3>5.3. Distinguish motor power and encoder feedback</h3>

<div data-atlas-embed="media" data-atlas-id="299"></div>

<p>When the hub controls a motor using its own encoder, use the corresponding Motor and Encoder number on the same hub. An independent odometry encoder can occupy an available encoder channel without a motor on its power port. Many Yellow Jacket motors have two red/black bullet power leads and a separate four-pin JST XH encoder connector. Adapt the bullet leads to the two-pin JST VH Motor port and use the documented JST XH to JST PH encoder harness.</p>

<p>If the motor moves without a changed count, check the feedback path, the read channel, and repeated resets. If the encoder reads during hand rotation but a command gives no motion, check power, mapping, mode, actual requested output, and binding.</p>

<div data-atlas-embed="code" data-atlas-id="1932"></div>

<div data-atlas-embed="code" data-atlas-id="1933"></div>

<h3>5.4. goBILDA encoder cable: smaller connector at the hub</h3>

<div data-atlas-embed="media" data-atlas-id="300"></div>

<p>The smaller JST PH end goes to the hub and the larger JST XH end goes to the motor encoder on the illustrated cable.</p>

<h3>A standalone six-pin encoder on a four-pin input</h3>

<p>REV Through Bore Encoder V2 (REV-11-3174) has a six-pin JST PH connector. Use <a href="https://www.revrobotics.com/rev-31-1815/" target="_blank" rel="noopener noreferrer">REV-31-1815, six-pin to four-pin</a> for incremental A/B feedback through the hub's Encoder port. This route does not read the absolute PWM output. Verify the <a href="https://docs.revrobotics.com/rev-crossover-products/sensors/tbe/application-examples" target="_blank" rel="noopener noreferrer">manufacturer's pinout</a> rather than using wire colors alone.</p>

<h3>5.5. Servo PWM cable and extension</h3>

<div data-atlas-embed="media" data-atlas-id="301"></div>

<p>A standard servo connector carries ground, supply, and signal. An extension provides distance. Verify orientation and markings before plugging it in.</p>

<div data-atlas-embed="code" data-atlas-id="1934"></div>

<h3>5.6. Separate Axon analog feedback</h3>

<p>The three-pin lead commands PWM through the Servo port. On compatible models, a separate wire carries analog feedback to the selected Analog signal input through a verified adapter with a common ground. Calibrate direction, offset, range, and wrap for the actual mechanism. Follow the documentation for the exact model and adapter. Do not infer the voltage or pinout from color. Axon cautions that MK2 stall current can exceed the hub supply and documents power adjustment when needed.</p>

<h3>5.7. Resistive grounding strap</h3>

<p>Use the documented assembly with an XT30 end and chassis ring terminal for electrostatic discharge control. Follow the manufacturer's mounting directions. A direct battery-to-frame wire is not equivalent.</p>

<h2>6. Connector identification table</h2>

<table><thead><tr><th>Connector</th><th>Typical role here</th><th>What to verify</th></tr></thead><tbody><tr><td>Two-pin JST VH</td><td>Hub motor power</td><td>Separate from encoder.</td></tr><tr><td>Four-pin JST PH</td><td>Encoder, analog, digital, or I²C</td><td>Port and pinout.</td></tr><tr><td>Three-pin JST PH</td><td>RS485 or UART</td><td>Correct communications port.</td></tr><tr><td>Three-contact servo plug</td><td>PWM, supply, ground</td><td>Orientation.</td></tr><tr><td>Red/black bullet leads</td><td>Power on some goBILDA motors</td><td>Documented adapter to Motor port.</td></tr><tr><td>Four-pin JST XH on motor</td><td>Encoder connection</td><td>Matching harness.</td></tr><tr><td>XT30</td><td>Main supply</td><td>Polarity and power path.</td></tr></tbody></table>

<h2>7. Test one path at a time</h2>

<p>Turn power off, verify connector, function, and polarity, then connect. After powering up, start with low commands on a supported robot and simple telemetry. Check power, motion, and feedback separately.</p>

<h3>When two swapped cables hide the wrong wheel</h3>

<p>Suppose left_drive maps to channel 0. If both motor and encoder leads are swapped, channel 0 still drives and reads one wheel, but it is physically the right one. If \(F\) maps a wheel to its wired encoder port and \(C^{-1}\) maps that port back to the configured name, a hand-turned wheel \(r\) reports under \(C^{-1}(F(r))\).</p>

<table><thead><tr><th>Test on a supported chassis</th><th>Correct wiring</th><th>Both paths swapped</th></tr></thead><tbody><tr><td>Brief command to left_drive</td><td>Left moves, left_drive count changes.</td><td>Right moves, left_drive still changes.</td></tr><tr><td>Hand-turn left with motor outputs at zero</td><td>left_drive changes.</td><td>right_drive changes.</td></tr></tbody></table>

<p>Trace Hub / Motor / Encoder / wheel with the power off first. For feedback testing use a read-only OpMode with zero actuator outputs and without position hold. Only turn a freely accessible drivetrain wheel. Trace wiring unpowered if manual movement would require force. Compare before and after ticks for one wheel at a time. Two unchanged counts are inconclusive. <strong>Practice:</strong> if the left wheel moves but the right count changes, which cable would you trace first? How would you confirm without running a motor?</p>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=motor-port-mapping">Compare a command test with independent rotation</a> · <a href="https://ftcprogrammingatlas.com/node/999472">Read the name, hub, and port reported during INIT</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/control_hard_compon/rc_components/hub/ports/ch-ports.html">FIRST — motor and encoder connections</a>.</p>

<h2>8. Review the wiring paths</h2>

<p>XT30 provides main power. Expansion Hub also needs RS485. Motor power, encoder feedback, servo PWM, and analog feedback each have their own route. Match connector, pin function, voltage, and protocol. HardwareMap can then name the real devices you have traced.</p>

<h3>Verification and image sources</h3>

<p><a href="https://docs.revrobotics.com/duo-control/control-system-overview/control-hub-basics" target="_blank" rel="noopener noreferrer">REV — ports, channels, and power budget</a> · <a href="https://docs.revrobotics.com/duo-control/control-system-overview/cables-and-connectors/jst-vh-motor-power" target="_blank" rel="noopener noreferrer">REV — JST VH and connector release</a> · <a href="https://www.revrobotics.com/JST-VH-2-pin-Motor-Cables/" target="_blank" rel="noopener noreferrer">REV — two-pin JST VH photo</a> · <a href="https://www.revrobotics.com/JST-PH-4-pin-Sensor-Cables/" target="_blank" rel="noopener noreferrer">REV — four-pin JST PH photo</a> · <a href="https://docs.revrobotics.com/duo-control/control-system-overview/cables-and-connectors/jst-ph-sensors-and-rs485" target="_blank" rel="noopener noreferrer">REV — JST PH family and port roles</a> · <a href="https://docs.axon-robotics.com/servos/quickstart" target="_blank" rel="noopener noreferrer">Axon quickstart and power</a> · <a href="https://docs.axon-robotics.com/servos/analog-output" target="_blank" rel="noopener noreferrer">Axon analog output documentation</a>.</p>

<h3>Level shifting, passive adapters, and three- and four-pin ports</h3>

<p>A four-pin digital JST PH has sensor power, ground, N, and N+1. I²C uses supply, ground, SDA, and SCL. Encoders use supply, ground, A, and B as documented. A servo port uses ground, servo supply, and PWM. Confirm the connector view when reading a drawing.</p>

<table><thead><tr><th>Connection</th><th>Use</th><th>FTC configuration</th></tr></thead><tbody><tr><td>Four-pin digital to compatible 3.3 V digital sensor</td><td>Use the documented cable and select N or N+1. REV Touch uses N+1.</td><td>Choose the correct Digital Device and channel.</td></tr><tr><td>Four-pin digital to a three-wire digital sensor</td><td>A documented passive adapter routes ground, compatible power, and one signal. Use a supported converter if the device needs different levels.</td><td>It remains a digital sensor. Verify polarity with telemetry.</td></tr><tr><td>Four-pin digital to a PWM servo</td><td>Use a Servo port or supported servo controller. A passive cable or logic converter does not provide its PWM and actuator supply.</td><td>Configure Servo or CRServo and test within calibrated travel.</td></tr><tr><td>3.3 V to a compatible 5 V peripheral</td><td>Use REV-31-1389 only for documented compatible devices and signals. Verify supply, available current, direction, rate, and pin mapping.</td><td>Keep the actual digital, encoder, or I²C protocol and port. Motor power remains separate.</td></tr></tbody></table>

<p>Before connecting, verify pin order and cable continuity on the disconnected system. Test one device and its physical trigger. For DIO 0–1, N is 0 and N+1 is 1. If a library already interprets an active-low input, avoid a second inversion. A REV Touch configured with its dedicated type can use TouchSensor.isPressed(). For a raw Magnetic Limit Switch, verify false on detection before using the example below.</p>

<pre><code>DigitalChannel home = hardwareMap.get(DigitalChannel.class, "homeMag");
home.setMode(DigitalChannel.Mode.INPUT);

// Apelează în bucla OpMode, după configurarea portului și proba fizică.
boolean rawHigh = home.getState();
boolean magnetDetected = !rawHigh;
telemetry.addData("DIO raw high", rawHigh);
telemetry.addData("Magnet detected", magnetDetected);
telemetry.update();</code></pre>

<div data-atlas-embed="media" data-atlas-id="496"></div>

<p><a href="https://docs.revrobotics.com/duo-control/sensors/digital">REV — digital signals and configuration</a> · <a href="https://docs.revrobotics.com/duo-control/control-system-overview/cables-and-connectors/jst-ph-sensors-and-rs485">REV — JST PH and RS485</a> · <a href="https://www.revrobotics.com/rev-31-1389/">REV — Logic Level Converter 31-1389</a> · <a href="https://www.revrobotics.com/rev-31-1595/">REV Control Hub documentation</a> · <a href="https://gm0.org/en/latest/docs/power-and-electronics/connectors-and-wires.html">Sensor connector image source</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">Game Manual 0 image license</a> · <a href="https://ftcprogrammingatlas.com/node/999477">Sensors in FTC</a> · <a href="https://ftcprogrammingatlas.com/node/999711">goBILDA and REV DUO components</a> · <a href="https://ftcprogrammingatlas.com/node/999714">CAD assemblies and interference</a>.</p>

<h3>Practise cable fabrication and inspection</h3>

<p><a href="https://ftcprogrammingatlas.com/node/999727">Wiring workshop — crimping, soldering, and inspection</a>.</p>

<h3>Pre-match verification</h3>

<p>After assembly or maintenance, verify the connector and its observed function. <a href="https://ftcprogrammingatlas.com/node/999588">Open the programming and pre-match checklist</a>.</p>
$english$),
  (999484, $english$
<h2>FTC Dashboard</h2>

<p>FTC Dashboard is an open-source browser tool for telemetry, plotting, live configuration, and tuning. A field exposed through @Config can be changed in a running app, reducing rebuilds while you compare measurements.</p>

<h2>The Dashboard interface</h2>

<div data-atlas-embed="media" data-atlas-id="302"></div>

<p>Field shows a 2D overlay. Graph plots numeric measurements. Configuration exposes tunable values, Op Mode offers limited development controls, and Telemetry shows key/value data. Your panel layout can differ from the official screenshot.</p>

<h2>1. What Dashboard provides</h2>

<p>View live telemetry and graphs, change selected configuration, draw field overlays, export telemetry as CSV, and use supported camera and layout features. Start with the graph and @Config.</p>

<h2>2. Install Dashboard</h2>

<p>Add the documented Maven repository maven.brott.dev and its dependency to the FTC project where appropriate.</p>

<div data-atlas-embed="code" data-atlas-id="1951"></div>

<p>The example pins Dashboard 0.6.0. Consult the upstream release and dependency instructions before updating.</p>

<h2>3. Open the browser interface</h2>

<p>Join the Robot Controller's Wi-Fi network. The documented addresses are 192.168.43.1:8080/dash for Control Hub and 192.168.49.1:8080/dash for an Android phone Robot Controller. Check the network and that the installed app with Dashboard is running.</p>

<h2>4. Keep Driver Station as the primary controller</h2>

<p>Dashboard is for development and tuning. Check the current competition manual for event use. Camera streaming and excessive telemetry can compete for bandwidth.</p>

<h2>5. Expose a value with @Config</h2>

<p>For the simple class configuration pattern use public, static, non-final fields.</p>

<div data-atlas-embed="code" data-atlas-id="1952"></div>

<h2>6. Why public?</h2>

<p>Dashboard can discover the public fields of the annotated class.</p>

<h2>7. Why static?</h2>

<p>TuningConstants.KP belongs to the class and can be edited without finding a specific instance of an OpMode or controller.</p>

<h2>8. Why avoid final for a tunable?</h2>

<p>A final field cannot be reassigned after initialization. Use public static double KP for the live value.</p>

<h2>9. Uppercase names are a convention</h2>

<p>KP can look like a constant while remaining a mutable field. Its Java modifiers determine whether it can be reassigned.</p>

<h2>10. Config edits happen in the running app</h2>

<p>Start the test, observe the result, change one value, save it, and compare another run. Take effect through the updates that read and apply the value.</p>

<h2>11. A copied value can go stale</h2>

<div data-atlas-embed="code" data-atlas-id="1953"></div>

<p>initController() stores KP in copiedKp. A subsequent Dashboard edit changes KP, not that earlier copy. If the Configuration panel updates but a calculation does not, look for a cached value in setup or a constructor.</p>

<h2>12. Read the intended live value</h2>

<div data-atlas-embed="code" data-atlas-id="1954"></div>

<p>Read the current field once per control calculation. Validate it before use. Keep ordinary constants local to the code that owns them.</p>

<h2>13. Where to put @Config</h2>

<p>Combining @Config with @TeleOp can work for a small test. Separate mechanism configuration classes such as DriveConstants or FlywheelConstants can make larger programs easier to inspect.</p>

<h2>14. Visibility and volatile</h2>

<p>volatile can help make a field update visible across threads. It cannot make several gain edits atomic. A controller that needs a consistent group should define how to read or apply that group.</p>

<h2>15. Dashboard telemetry</h2>

<p>FtcDashboard.getInstance().getTelemetry() gives a Dashboard destination with the familiar Telemetry interface.</p>

<h2>16. MultipleTelemetry</h2>

<div data-atlas-embed="code" data-atlas-id="1955"></div>

<p>Send addData(), addLine(), and update() to Driver Station and Dashboard through the combined object.</p>

<h2>17. Why share the telemetry calls?</h2>

<p>Keeping one caption/value path avoids duplicate debugging code and makes the same signals available on both displays.</p>

<h2>18. TelemetryPacket</h2>

<div data-atlas-embed="code" data-atlas-id="1956"></div>

<p>Populate a packet with key/value entries and send it using FtcDashboard.getInstance().sendTelemetryPacket(packet). The sample values are synthetic.</p>

<h2>19. Keep graph keys stable</h2>

<p>Use target, measured, error, and output, with units and meaning documented. Label passive computed commands proposed_output. Changing a key every update fragments the plotted series.</p>

<h2>20. Read trends from the graph</h2>

<p>Inspect response time, overshoot, oscillation, steady error, and saturation. Compare the same test before and after a change, with the same signal definitions.</p>

<h2>21. Tune a servo on a calibrated bench</h2>

<div data-atlas-embed="code" data-atlas-id="1957"></div>

<p>Use only the calibrated travel range and a deliberate operator permit. The example limits are illustrative. Releasing a permit can prevent a new command while a servo still travels toward the last target.</p>

<h2>22. Use Dashboard before active PID tuning</h2>

<div data-atlas-embed="code" data-atlas-id="1958"></div>

<p>Follow parameter → calculated output → measured value → graph → adjustment. The sample reads an encoder and previews P without sending power. To tune a physical lift response, use an independently verified controller with homing, limits, and a stop policy.</p>

<h2>23. Choose useful tunables</h2>

<p>Examples include servo targets, limited bench-test power, speed or position targets, gains, feedforward, detection thresholds, timings, and tolerances.</p>

<h2>24. Choose mechanical limits deliberately</h2>

<p>Do not let an edit drive an actuator into a hard stop. Limit powered tests and avoid simultaneous changes across subsystems. Preserve independent stop and protection paths.</p>

<h2>25. Change one parameter</h2>

<p>Choose a metric, change one parameter, repeat the same test, compare the graph, and record the result.</p>

<h2>26. Save verified settings in source control</h2>

<p>Dashboard changes the runtime session. Update the project defaults and record the installed version after verification.</p>

<h2>27. Separate control updates from reporting</h2>

<p>Graph the signals you need with stable keys. Avoid excess strings, unused camera traffic, and assuming every controller sample reaches the browser.</p>

<h3>A flat plot can miss a peak the loop measured</h3>

<p>Consider 100 TPS with a short rise between 115 and 135 ms, reaching 150 TPS at 125 ms. The loop samples every 5 ms. Reporting only the latest sample every 50 ms gives 100 TPS at 100 and 150 ms. An observed maximum over a nonempty window is:
\[
m_j=\max\{y_k:t_{j-1}&lt;t_k\le t_j\}.
\]</p>

<table><thead><tr><th>Report at 150 ms</th><th>Value</th><th>Question answered</th></tr></thead><tbody><tr><td>Latest speed</td><td>100 TPS</td><td>What was measured at the end?</td></tr><tr><td>Window maximum</td><td>150 TPS</td><td>What was the largest observed sample?</td></tr><tr><td>Time of maximum</td><td>125 ms</td><td>When was it observed?</td></tr></tbody></table>

<p>Track the maximum and timestamp only for fresh, valid samples. Report velocity_tps, window_peak_tps, peak_sample_ms, and sample_count. Reset after reporting and mark an empty window as missing. Reading the same cache again does not improve temporal resolution. Acquisition, reporting, and browser delivery have different timing. For peak shape, capture raw timestamps and samples. What appears in the last-sample series if it reports every 25 ms? Can one maximum reveal the pulse duration?</p>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=telemetry-peak-window">Move the peak between reporting times</a> · <a href="https://ftcprogrammingatlas.com/node/999515">Draw a testable conclusion from the same data</a> · <a href="https://acmerobotics.github.io/ftc-dashboard/features">FTC Dashboard telemetry and graphs</a>.</p>

<h2>28. Choose the tool for each destination</h2>

<p>MultipleTelemetry is convenient for shared Driver Station and Dashboard entries. TelemetryPacket gives explicit packet control and field overlays.</p>

<h2>29. Field View</h2>

<p>Draw shapes on the Canvas returned by fieldOverlay(). Later, use it to compare pose and trajectories for odometry, localization, Road Runner, or Pedro Pathing.</p>

<h2>30. Mechanism tuning workflow</h2>

<p>Make an isolated tuning OpMode, expose only needed parameters, secure the mechanism, and display target, measurement, error, and command. Change one value, repeat, compare, and save the verified setup.</p>

<h2>31. Common mistakes</h2>

<p>Check @Config, public/static/non-final modifiers, and whether the controller uses a stale copy. Keep keys stable, apply physical limits, and write tested defaults to source control.</p>

<h2>32. Upstream documentation</h2>

<p><a href="https://acmerobotics.github.io/ftc-dashboard/gettingstarted.html">Getting Started</a> · <a href="https://acmerobotics.github.io/ftc-dashboard/features.html">Features</a> · <a href="https://acmerobotics.github.io/ftc-dashboard/fieldview.html">Field View</a> · <a href="https://acmerobotics.github.io/ftc-dashboard/javadoc/com/acmerobotics/dashboard/FtcDashboard.html">FtcDashboard Javadoc</a> · <a href="https://acmerobotics.github.io/ftc-dashboard/javadoc/com/acmerobotics/dashboard/telemetry/TelemetryPacket.html">TelemetryPacket Javadoc</a> · <a href="https://github.com/acmerobotics/ftc-dashboard">Dashboard repository</a>.</p>

<h2>Review</h2>

<p>Dashboard supports graphs, live tunables, and field visualization. Use one current value per calculation and record evidence before deciding that a change helped.</p>

<h2>A three-stage lab</h2>

<table><thead><tr><th>Stage</th><th>Example</th><th>Evidence</th></tr></thead><tbody><tr><td>No hardware</td><td>DashboardPacketExample</td><td>Synthetic source label and stable series keys.</td></tr><tr><td>Passive hardware</td><td>LiftDashboardTuning</td><td>Encoder and proposed_output, with no motor power applied.</td></tr><tr><td>Calibrated bench</td><td>Disabled ServoLiveTuning example</td><td>Finite values in range and an A permit. No command in INIT.</td></tr></tbody></table>

<p>Reopen the OpMode, test invalid config, and compare live KP with copiedKp. Save the verified values in source. In a team screenshot, include units and time range, and label computed preview values honestly.</p>
$english$),
  (999485, $english$
<h2>Encoders in FTC — Ticks, RPM, Gear Ratio, and Distance</h2>

<p>An encoder reports how much its shaft turned. RPM, linear distance, and the positive sign depend on how that shaft is connected to the mechanism and how you interpret the count.</p>

<h2>Learning goals</h2>

<p>Distinguish ticks, pulses, counts, and cycles. Convert to rotations, speed, and distance on the intended shaft. Verify the sign physically and recognize limits due to slip and quantization.</p>

<h2>Prerequisites</h2>

<p>Know the basics of FTC motors and the circumference of a circle.</p>

<h2>1. What an encoder measures</h2>

<p>A relative encoder measures angular change from a reference. Common incremental quadrature encoders have channels A and B. The SDK reports position in counts and speed in counts per second.</p>

<div data-atlas-embed="media" data-atlas-id="319" contenteditable="false"></div>

<p>A sequence such as 00 → 10 → 11 → 01 → 00 and its reverse indicate opposite directions. With x4 decoding, four edges produce four counts per cycle.</p>

<h2>2. Counts, pulses, CPR, and PPR</h2>

<p>Datasheets can define these abbreviations differently. Identify the shaft and whether the value already includes quadrature decoding. The REV Through Bore Encoder V2 example specifies 2048 cycles/rev and 8192 counts/rev with x4. When the manufacturer gives counts per revolution directly, use it without multiplying again. Measure the SDK's count change over exactly one turn to check the setup.</p>

<h2>3. Gear ratio</h2>

<p>State the ratio explicitly, such as motor revolutions per output revolution. Use the same shaft for the count specification and the beginning of the ratio.</p>

<h3>Choose the reference shaft once</h3>

<table><thead><tr><th>Count specification</th><th>Remaining ratio to the wheel</th></tr></thead><tbody><tr><td>Per turn of the motor shaft before the gearbox</td><td>Internal reduction × external reduction.</td></tr><tr><td>Per turn of the gearbox output</td><td>External reduction only.</td></tr><tr><td>Directly on the wheel shaft</td><td>1 reference turn per wheel turn.</td></tr></tbody></table>

<p>If the packaged motor's output count already includes the gearbox, applying it a second time gives a wrong scale.</p>

<h2>4. Linear distance</h2>

<p>For rolling without slipping, distance is approximately wheel revolutions times \(\pi D\). Check the effective diameter under actual load.</p>

<h3>Keep units attached to the formulas</h3>

<table><thead><tr><th>Quantity</th><th>Formula or conversion</th></tr></thead><tbody><tr><td>Counts per wheel revolution</td><td>Counts per reference revolution × reference revolutions per wheel revolution.</td></tr><tr><td>mm per tick</td><td>π × effective diameter in mm / counts per wheel revolution.</td></tr><tr><td>Displacement in mm</td><td>Signed Δticks × mm per tick.</td></tr><tr><td>Reference-shaft RPM</td><td>60 × ticks/s / counts per reference revolution.</td></tr><tr><td>Output RPM</td><td>Reference RPM / reference revolutions per output revolution.</td></tr></tbody></table>

<p>Use positive physical scaling constants. The sign of displacement comes from Δticks. These conversions assume constant effective diameter and no slip.</p>

<div data-atlas-embed="code" data-atlas-id="1971" contenteditable="false"></div>

<h3>Convert ticks/s to RPM and back</h3>

<div data-atlas-embed="code" data-atlas-id="1973" contenteditable="false"></div>

<p>A result in RPM belongs to a particular shaft. Make the shaft and ratio explicit in the variable name or telemetry label.</p>

<h2>5. Sign conventions</h2>

<p>Choose a positive direction and verify it physically. Encoder orientation, cabling, and software direction settings can affect the sign.</p>

<h2>Terms and units</h2>

<table><thead><tr><th>Term</th><th>Meaning</th></tr></thead><tbody><tr><td>Tick or count</td><td>One reported increment.</td></tr><tr><td>CPR</td><td>Can mean counts or cycles per revolution. Check the definition and shaft.</td></tr><tr><td>PPR</td><td>Often pulses per revolution. Check the manufacturer definition.</td></tr><tr><td>Relative encoder</td><td>Measures from a reference, and generally cannot restore absolute position after power loss by itself.</td></tr><tr><td>Gear ratio</td><td>Relationship between the rotation of two shafts.</td></tr><tr><td>Effective wheel diameter</td><td>The diameter that best matches observed rolling distance.</td></tr></tbody></table>

<h2>Worked example — hypothetical</h2>

<p>For 8192 counts/rev and a 35 mm pod wheel, 4096 counts is half a turn, or approximately 55.0 mm. A measured 53.7 mm can differ because of effective diameter, slipping, or measurement error.</p>

<h3>Another hypothetical example with two reductions</h3>

<p>Use 28 counts per motor-shaft revolution, an internal 20:1 reduction, and a 2:1 external reduction. One wheel revolution needs 40 motor revolutions, or \(28\cdot20\cdot2=1120\) counts. With a 100 mm wheel, 560 ticks represents about 157.08 mm. A reported 1120 ticks/s means 60 RPM at the wheel and 2400 RPM at the motor shaft. These are example values.</p>

<h2>Practical example</h2>

<div data-atlas-embed="code" data-atlas-id="2132"></div>

<h3>Displacement between consecutive reads</h3>

<div data-atlas-embed="code" data-atlas-id="1972" contenteditable="false"></div>

<p>update() returns the displacement since the previous read. Sum updates for accumulated displacement. The first call sets a reference and returns zero. Resynchronize the tracker when the hardware count is reset.</p>

<h3>Inspect raw position and speed first</h3>

<div data-atlas-embed="code" data-atlas-id="1970" contenteditable="false"></div>

<h3>How does the encoder know direction?</h3>

<table><thead><tr><th>Example direction</th><th>A/B states in order</th><th>x4 result</th></tr></thead><tbody><tr><td>Positive</td><td>00 → 10 → 11 → 01 → 00</td><td>+4</td></tr><tr><td>Negative</td><td>00 → 01 → 11 → 10 → 00</td><td>−4</td></tr></tbody></table>

<p>Both end in 00. State order carries the direction information. An apparent jump from 00 to 11 may have skipped an intermediate transition in either direction. Verify the actual SDK count for one shaft revolution.</p>

<h3>Why can constant speed produce zeros and spikes?</h3>

<p>At 15 ticks/s the shaft advances 0.3 of an encoder interval in 20 ms. Depending on where it started, the next count can increase by zero or one. For integer position \(N(t)\) over a window \(T\):
\[
\widehat v(t)=\frac{N(t)-N(t-T)}{T}.
\]
Each tick changes the estimate by \(1/T\) ticks/s. With \(T=0.02\) s this example alternates between 0 and 50 ticks/s. At \(T=0.20\) s constant motion spans exactly three intervals and the ideal estimate is 15 ticks/s.</p>

<h3>Quantization error bound</h3>

<p>Model continuous position in tick units as \(q(t)\), with \(N(t)=\lfloor q(t)\rfloor\), and let \(\varepsilon(t)=q(t)-N(t)\) lie in \([0,1)\). Then:
\[
\widehat v(t)-\frac{q(t)-q(t-T)}{T}=\frac{\varepsilon(t-T)-\varepsilon(t)}{T}.
\]
The difference of residuals has magnitude below one. The quantization error relative to the window average is therefore below \(1/T\), while the difference from instantaneous speed can be larger. A long window keeps earlier motion in the estimate after a stop.</p>

<p>For your own Java estimate, store position and actual time. Use two distinct timestamps with positive elapsed time and clear history after resetting or interrupting the stream. Compare with DcMotorEx.getVelocity(), which reports ticks/s through the SDK. <strong>Practice:</strong> what is the velocity increment for an 80 ms window? Why can a longer window delay detection of a sudden stop?</p>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=encoder-velocity-window">Compare estimator windows</a> · <a href="https://ftcprogrammingatlas.com/node/999473">Check command and motion separately</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/11.1.0/com/qualcomm/robotcore/hardware/DcMotorEx.html">FTC RobotCore 11.1.0 — DcMotorEx</a>.</p>

<h2>Diagnostic: a real revolution and its sign</h2>

<div data-atlas-embed="code" data-atlas-id="2133"></div>

<p>START captures the baseline. Mark and slowly turn a freely accessible shaft once, then read Δticks. A resets the baseline without resetting hardware. Identify the shaft and support any gravity-loaded mechanism.</p>

<h2>Diagnostic: symptoms and corrections</h2>

<table><thead><tr><th>Symptom</th><th>Likely cause</th><th>Check</th><th>Correction</th></tr></thead><tbody><tr><td>Exactly double or half the distance</td><td>CPR, PPR, or decoding factor</td><td>Count one physical turn.</td><td>Use observed counts on the intended shaft.</td></tr><tr><td>Sign inverted</td><td>Orientation or direction convention</td><td>Move in the documented positive direction.</td><td>Correct the convention in one place.</td></tr><tr><td>Distance changes with speed</td><td>Slip or wheel compression</td><td>Compare slow and faster push tests.</td><td>Calibrate mechanics or evaluate dead wheels.</td></tr><tr><td>Implausible RPM</td><td>Ratio or shaft confusion</td><td>Check motor versus output RPM.</td><td>Name both axes of the ratio.</td></tr></tbody></table>

<h2>Mini-lab</h2>

<p>Mark a shaft and take one-revolution counts three times in each direction. Measure effective wheel diameter, push the robot a known distance slowly, and compare expected and measured distance. Write down the sign and reference shaft for each encoder.</p>

<h2>Limits of the inference</h2>

<p>Drive wheel counts cannot determine actual travel during slip. Coordinate any resets with other consumers. Do not reuse a quoted count such as 537.7 for a different motor without verifying its specification.</p>

<h2>Record the conversion</h2>

<p>Keep the count for a real turn, the reference shaft and ratio, effective diameter, and physically verified positive direction.</p>

<h2>Sources and further reading</h2>

<p><a href="https://gm0.org/en/latest/docs/software/tutorials/encoders.html">Game Manual 0 — Encoders</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-motor-modes/tech-tip-motor-modes.html">FIRST — Motor Modes and Encoders</a>.</p>

<h2>Review</h2>

<p>Convert rotation using the verified count and shaft, then convert to travel using geometry and rolling assumptions.</p>

<h2>Check your understanding</h2>

<p>Why might CPR and PPR differ by a factor of four? What does the encoder report when a wheel spins in place? How can you tell whether your gear ratio is inverted?</p>

<h2>Hands-on exercise</h2>

<p>Measure counts/rev and mm/tick on a real pod and compare them with the theoretical values. Next, use those measurements for odometry, dead wheels, pose, and coordinate frames.</p>

<h3>Verification and image sources</h3>

<p><a href="https://docs.revrobotics.com/duo-control/sensors/encoders" target="_blank" rel="noopener noreferrer">REV — cycles, counts, and quadrature</a> · <a href="https://www.revrobotics.com/rev-11-3174/" target="_blank" rel="noopener noreferrer">REV Through Bore Encoder V2 and image</a> · <a href="https://docs.revrobotics.com/rev-crossover-products/sensors/tbe/application-examples" target="_blank" rel="noopener noreferrer">REV — connecting an encoder to FTC</a>.</p>
$english$)
) as translated(id, content)
on conflict (project_id, entity_type, entity_id, field_name, language) do nothing;

with labels(kind, id, node_id, title, copy) as (values
  ('media', 293, 999483, 'REV Control Hub port map', 'Identify XT30 power, Motor, Encoder, Servo, I²C, Digital, Analog, and RS485.'),
  ('media', 294, 999483, 'Battery, main switch, and power input', 'The illustrated power path goes from the 12 V battery through the switch to the hub.'),
  ('media', 295, 999483, 'XT30 extension cable', 'Used in the documented main supply path or to supply an Expansion Hub.'),
  ('media', 296, 999483, 'RS485 between the two hubs', 'Expansion Hub needs XT30 power and a separate three-pin JST PH RS485 data link.'),
  ('media', 297, 999483, 'Two-pin JST VH motor power cable', 'REV photo. Release the latch and pull the connector, not the wires.'),
  ('media', 298, 999483, 'Four-pin JST PH sensor cable', 'REV photo. Different ports use this housing with different pin functions. The illustrated cable is not the three-pin RS485 or UART variant.'),
  ('media', 299, 999483, 'Motor power port at the hub', 'For paired motor feedback, connect the encoder separately at the same channel number.'),
  ('media', 300, 999483, 'goBILDA encoder harness — JST PH to JST XH', 'The smaller JST PH connector goes to the hub and the larger JST XH to the illustrated motor encoder.'),
  ('media', 301, 999483, 'Servo PWM cable', 'Ground, supply, and signal. A matching extension only extends the path.'),
  ('media', 302, 999484, 'FTC Dashboard interface overview', 'Official acmerobotics screenshot showing Field, Graph, Configuration, Op Mode, and Telemetry with example data.'),
  ('media', 303, 999482, 'Brogan M. Pratt — flywheel PIDF tuning', 'The 30x figure is the author''s claim in the video title. Compare response times under the same conditions before drawing a conclusion.'),
  ('media', 319, 999485, 'REV Through Bore Encoder V2', 'REV-11-3174 product photo. The standalone V2 encoder gives 2048 cycles/rev or 8192 counts/rev with x4 decoding.'),
  ('media', 336, 999482, 'PID steady-state error and error area', 'WPILib illustration. Orange is target, blue is angular speed in rad/s, and gray is signed error area.'),
  ('media', 376, 999482, 'Flywheel response under temporary load', 'Simulated target 1200 TPS. Load is applied from 3 to 4 s. Compare P, P+F, and PI+F before and after the load.'),
  ('media', 496, 999483, 'JST sensor connectors', 'Compare pin counts and keys, then verify pinout. Image by Game Manual 0 under CC BY-NC 2.0.'),
  ('snippet', 1923, 999481, 'Simple state machine in iterative OpMode', 'Complete passive enum and telemetry example. Buttons are level-triggered here.'),
  ('snippet', 1924, 999481, 'Simple state machine in LinearOpMode', 'Complete passive example of enum and switch in the linear lifecycle. Buttons are level-triggered.'),
  ('snippet', 1925, 999481, 'Nonblocking timed sequence', 'Disabled TimedStateMachine.java. A new A starts, B cancels with priority, and STOP stops the intake. The 250 ms wait does not confirm servo arrival. Calibrate power and timing.'),
  ('snippet', 1926, 999481, 'Transitions through setState()', 'StateTransitionHelper.java is passive. Requesting the same state again does not reset its timer.'),
  ('snippet', 1927, 999481, 'Gamepad edge starts a request', 'Passive StateRequestExample.java. A and Y held at START are not new presses. Y wins simultaneous new presses in the example.'),
  ('snippet', 1928, 999481, 'Mechanism state preview', 'MechanismStates.java displays proposed targets without hardware. It does not confirm arrival or physical home.'),
  ('snippet', 1929, 999481, 'State machine inside a subsystem', 'ScoringSubsystem.java requires LiftSubsystem in the same package. Use a supported or horizontal setup and a calibrated claw. Confirm home on a new request and call update each cycle. Repeating a request does not extend the timeout. READY uses simplified tolerance.'),
  ('snippet', 1930, 999481, 'Nonblocking Autonomous with states', 'Disabled StateMachineAuto.java. Timed motion is illustrative. Verify motor directions, servo position 0.80, and travel. BACK, STOP, and exceptions use motor cleanup.'),
  ('snippet', 1931, 999481, 'Timeout and FAULT state', 'Disabled StateTimeoutExample.java requires both scoring and lift subsystems. Use a fresh request at verified home. B or BACK cancels. Re-reference after faults or cancellation. Use simulation or an unloaded bench for timeout tests.'),
  ('snippet', 1932, 999483, 'Low-command motor test', 'Disabled WiringMotorLowPowerTest.java. Hold A after START, release for zero. The illustrative 0.15 command is not a speed guarantee.'),
  ('snippet', 1933, 999483, 'Encoder harness diagnostic', 'Disabled WiringEncoderTest.java reads in INIT with motor power zero. Support the mechanism and turn only an accessible, freely turning shaft.'),
  ('snippet', 1934, 999483, 'Servo wiring test', 'Disabled WiringServoTest.java. Verify ground, supply, and signal. Calibrate the illustrated 0.50 target before START and A.'),
  ('snippet', 1951, 999484, 'Install FTC Dashboard', 'Maven repository and dependency example for the documented 0.6.0 version.'),
  ('snippet', 1952, 999484, 'Live fields with @Config', 'TuningConstants.java uses public static non-final fields.'),
  ('snippet', 1953, 999484, 'A configuration value copied once', 'StaleValueExample.java is an actuator-free counterexample. Changing KP after initController() does not update copiedKp.'),
  ('snippet', 1954, 999484, 'Read the live @Config value', 'LiveValueExample.java reads KP once and rejects invalid or overflowing calculations with NaN. The caller checks validity and limits. Multiple volatile fields do not give an atomic snapshot.'),
  ('snippet', 1955, 999484, 'MultipleTelemetry', 'DashboardMultipleTelemetry.java sends the same values to Driver Station and Dashboard.'),
  ('snippet', 1956, 999484, 'TelemetryPacket for graphs', 'DashboardPacketExample.java uses stable keys and synthetic values 1000, 920, and 0.30. It does not read an encoder.'),
  ('snippet', 1957, 999484, 'Live servo tuning', 'Disabled ServoLiveTuning.java. Use independently calibrated bounds. A deliberate held permit allows updates. Invalid values or BACK prevent new commands. A servo may still follow its last target after release.'),
  ('snippet', 1958, 999484, 'Tuning preview — target and measured', 'LiftDashboardTuning.java reads an encoder and previews P without setPower(), setMode(), or reset. proposed_output is a calculation. Physical control requires a verified reference and limits.'),
  ('snippet', 1967, 999482, 'P preview in LinearOpMode', 'PPositionControl.java uses control/PIDController.java. The passive test calculates from the START reference without motor power, a mode change, or homing.'),
  ('snippet', 1968, 999482, 'Position PID preview in iterative OpMode', 'PIDPositionControl.java uses the same controller and passive approach. Gains are illustrative and Ki is zero.'),
  ('snippet', 1969, 999482, 'Reusable PIDController', 'Teaching controller with derivative on error. Invalid input or a pause over 0.25 s produces NaN and resets state. The caller is responsible for safe output and anti-windup.'),
  ('snippet', 1970, 999485, 'Check encoder direction', 'EncoderDirectionDiagnostic.java reads ticks and ticks/s with zero power and FLOAT. Support the mechanism before hand-turning.'),
  ('snippet', 1971, 999485, 'Convert ticks and distance', 'EncoderMath.java. Use a positive diameter and counts per revolution and the same reference shaft in the ratio.'),
  ('snippet', 1972, 999485, 'Convert delta ticks to delta distance', 'EncoderDistanceTracker.java. First update returns zero. Resynchronize after a hardware reset.'),
  ('snippet', 1973, 999485, 'Convert RPM and ticks per second', 'VelocityMath.java. Match counts per revolution to the shaft used for RPM. The ratio is motor revolutions per output revolution.'),
  ('snippet', 2122, 999482, 'Minimal PID with measured dt', 'Desktop SimplePid.java depends on control/PIDController.java. Its second sample produces P 0.10, I 0.06, D −0.10, and total 0.06.'),
  ('snippet', 2123, 999482, 'PID telemetry for tuning', 'Loop fragment expects a fresh sample, valid dt, and a permit. The illustrative clamp is ±0.3 with Ki zero. STOP and finally should command zero.'),
  ('snippet', 2132, 999485, 'Encoder delta and travel', 'Class-level static helper. Supply counts per wheel revolution, including gearing, and diameter in mm.'),
  ('snippet', 2133, 999485, 'One-turn encoder sign test', 'EncoderOneTurnMeasure.java captures a START baseline. A new A press resets the baseline only. The motor command stays at zero.')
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

-- Public English catalogue. Preserve existing editor translations.
begin;
insert into public.atlas_translations(project_id,entity_type,entity_id,field_name,language,value,content_format)
select 'ftc-main','node',v.id,v.field,'en',v.value,v.format
from (values
  (999030, 'title', 'Introduction to FIRST', 'plain'),
  (999032, 'title', 'Introduction to FTC Programming', 'plain'),
  (999469, 'title', 'Android Studio for FTC — Interface and Workflow', 'plain'),
  (999470, 'title', 'Java Basics for FTC', 'plain'),
  (999471, 'title', 'OpModes in FTC', 'plain'),
  (999472, 'title', 'HardwareMap and Hardware Configuration', 'plain'),
  (999473, 'title', 'DC Motors in FTC', 'plain'),
  (999474, 'title', 'Servos in FTC', 'plain'),
  (999475, 'title', 'Gamepads in FTC', 'plain'),
  (999476, 'title', 'Telemetry and Debugging in FTC', 'plain'),
  (999477, 'title', 'Sensors in FTC', 'plain'),
  (999478, 'title', 'IMU and Robot Orientation', 'plain'),
  (999479, 'title', 'Mecanum Drive in FTC', 'plain'),
  (999480, 'title', 'FTC Software Architecture — Hardware Classes and Subsystems', 'plain'),
  (999481, 'title', 'State Machines in FTC', 'plain'),
  (999482, 'title', 'PID in FTC — Feedback, Error, and P/I/D', 'plain'),
  (999483, 'title', 'Wiring and Connecting FTC Hardware', 'plain'),
  (999484, 'title', 'FTC Dashboard', 'plain'),
  (999485, 'title', 'Encoders in FTC — Ticks, RPM, Gear Ratio, and Distance', 'plain'),
  (999486, 'title', 'Feedforward in FTC — kS, kV, kA, and kG', 'plain'),
  (999487, 'title', 'Robust PID — Saturation, Anti-Windup, and Derivative Filtering', 'plain'),
  (999488, 'title', 'FTC Motor Velocity — setVelocity(), REV PIDF, and Custom Controllers', 'plain'),
  (999489, 'title', 'Odometry in FTC — Dead Wheels, Pose, and Coordinate Frames', 'plain'),
  (999490, 'title', 'Power Diagnostics — Battery Sag, Current, and Brownout', 'plain'),
  (999491, 'title', 'REV Lynx — Bulk Caching AUTO vs MANUAL', 'plain'),
  (999492, 'title', 'Data Validity and Freshness — Null, NaN, and Stale Data', 'plain'),
  (999493, 'title', 'REV Hardware Client — Firmware, Logs, Backups, and Diagnostics', 'plain'),
  (999494, 'title', 'Experimentation and Reproducibility — CSV, A/B/A, and Utility OpModes', 'plain'),
  (999495, 'title', 'Step Response and Tuning Lab — Rise Time, Overshoot, and Settling', 'plain'),
  (999496, 'title', 'goBILDA Pinpoint V2 — Setup, Pose2D, and Diagnostics', 'plain'),
  (999497, 'title', 'Pedro Pathing — Follower, Foresight, and Tuning', 'plain'),
  (999498, 'title', 'Autonomous → TeleOp Pose Handoff', 'plain'),
  (999499, 'title', 'HuskyLens in FTC — I²C, Algorithms, and Color Recognition', 'plain'),
  (999500, 'title', 'Robust HuskyLens Detection — Filtering, Confirmation, and Fallback', 'plain'),
  (999501, 'title', 'Limelight 3A in FTC — Setup, Pipelines, and Status', 'plain'),
  (999502, 'title', 'Limelight Result Validity — Staleness, Latency, and Botpose Gating', 'plain'),
  (999503, 'title', 'AprilTag Geometry — Camera Pose, ftcPose, and robotPose', 'plain'),
  (999504, 'title', 'VisionPortal & OpenCV Color Processing', 'plain'),
  (999505, 'title', 'Vision and Odometry Fusion — Gating, Latency, and Relocalization', 'plain'),
  (999506, 'title', 'Dual Independent Shooter & Backspin', 'plain'),
  (999507, 'title', 'Flywheel Characterization — Command, Velocity, Voltage, and Current', 'plain'),
  (999508, 'title', 'Flywheel Recovery — Velocity Drop and Recovery Time', 'plain'),
  (999509, 'title', 'Shooter READY — Tolerance, Hysteresis, and Operator Feedback', 'plain'),
  (999510, 'title', 'Shooter → Transfer Timing — non-blocking shot cadence', 'plain'),
  (999511, 'title', 'Axon MAX MK2 and Programmer MK2 — Limits, Inversion, and Analog Feedback', 'plain'),
  (999512, 'title', 'Intake Jam Detection & Recovery', 'plain'),
  (999513, 'title', 'GitHub PR Workflow — Branches, Review, Merge, and Rollback', 'plain'),
  (999514, 'title', 'Runtime Safety and Watchdogs — Timeouts, Safe Stop, and Fault Containment', 'plain'),
  (999515, 'title', 'FTC Research Methodology — Provenance, Evidence, and Reproducible Claims', 'plain'),
  (999516, 'title', 'Soft Start & Slew Rate Limiting', 'plain'),
  (999517, 'title', 'Current-Aware Motor Control — Alerts, Derating, and Stall Protection', 'plain'),
  (999518, 'title', 'Flywheel Alternatives — Bang-Bang & Take-Back-Half', 'plain'),
  (999519, 'title', 'Motion Profiles — Trapezoids, Constraints, and Reference Tracking', 'plain'),
  (999520, 'title', 'Shooter Mechanics — Compression, Hood, and Repeatable Feeding', 'plain'),
  (999521, 'title', 'Flywheel Physics — Inertia, Energy, and Force on the Ball', 'plain'),
  (999522, 'title', 'EMA in FTC — Filtering Velocity Without Hiding Drops', 'plain'),
  (999523, 'title', '2DOF PID — Beta, Gamma, and Derivative Kick', 'plain'),
  (999524, 'title', 'FTC Runtime — Java References, GC, and Loop Time', 'plain'),
  (999525, 'title', 'Shooter Calibration Lab — One, Two, and Four Balls', 'plain'),
  (999526, 'title', 'Advanced FTC SDK Hardware APIs — VoltageSensor and DcMotorEx', 'plain'),
  (999527, 'title', 'FTC SDK Navigation Types — Pose2D, Pose3D, Quaternion, and Units', 'plain'),
  (999528, 'title', 'FTC SDK Raw I/O — Analog, Digital, I²C, and PWM', 'plain'),
  (999529, 'title', 'LynxModule Deep Dive — Hubs, RS-485, and Bulk I/O', 'plain'),
  (999530, 'title', 'RobotLog and Match Diagnostics — Logs That Help During a Match', 'plain'),
  (999531, 'title', 'Gradle and Maven in FTC — Group, Artifact, Version, and Transitive Dependencies', 'plain'),
  (999532, 'title', 'Dependency Conflicts in FTC — How Exclusions Work', 'plain'),
  (999533, 'title', 'Sloth — Hot Reload, @Pinned, and Full Installation', 'plain'),
  (999534, 'title', 'Slothboard, FTC Dashboard, and Panels — Choosing a Provider', 'plain'),
  (999535, 'title', 'FTC Library Map — SDK, Pedro, Road Runner, Ivy, NextFTC, FTCLib', 'plain'),
  (999536, 'title', 'Command Architecture — Scheduler, Subsystem, Requirements, and Lifecycle', 'plain'),
  (999537, 'title', 'Ivy — Commands, Priorities, Requirements, and Pedro Integration', 'plain'),
  (999538, 'title', 'NextFTC v2 — Mechanisms, Commands, Hardware, and Control', 'plain'),
  (999539, 'title', 'FTCLib Command-Based — CommandScheduler, Groups, and CommandOpMode', 'plain'),
  (999540, 'title', 'FSM vs. Ivy vs. NextFTC vs. FTCLib — Choosing an Architecture', 'plain'),
  (999541, 'title', 'Pedro 3 Deep Dive — Follower, Foresight, and Architecture', 'plain'),
  (999542, 'title', 'Pedro 3 Constraints — Velocity, Acceleration, Braking, and Endpoints', 'plain'),
  (999543, 'title', 'Pedro 3 AutoTune, Debugging, and Dynamic Pathing', 'plain'),
  (999544, 'title', 'Road Runner 1.0.x — Core, Actions, FTC, and Architecture', 'plain'),
  (999545, 'title', 'Road Runner Actions — Sequential, Parallel, and Cooperative Execution', 'plain'),
  (999546, 'title', 'Road Runner 1.0 — Tuning, Constraints, Pose Mapping, and Cancellation', 'plain'),
  (999547, 'title', 'Threads in FTC — Concurrency, Scheduling, and Cost', 'plain'),
  (999548, 'title', 'Shared State — Volatile, Synchronized, and Atomics', 'plain'),
  (999549, 'title', 'Mutexes, Semaphores, and Deadlock', 'plain'),
  (999550, 'title', 'Producer–Consumer and ExecutorService — Organizing Workers', 'plain'),
  (999551, 'title', 'FTC Real-Time-ish Design — Loop Jitter, Deadlines, and Non-Blocking Code', 'plain'),
  (999552, 'title', 'State Estimation — State, Measurements, Noise, and Covariance', 'plain'),
  (999553, 'title', 'Complementary Filters — Simple Fusion Before Kalman', 'plain'),
  (999554, 'title', '1D Kalman Filter — Prediction, Correction, and Kalman Gain', 'plain'),
  (999555, 'title', 'EKF for Robots — Nonlinear Motion and Jacobians', 'plain'),
  (999556, 'title', 'Vision Fusion — Latency, Gating, and Mahalanobis Distance', 'plain'),
  (999557, 'title', 'State-Space Control — Understanding x, A, B, C, and D', 'plain'),
  (999558, 'title', 'LQR — Optimal Control with Q and R', 'plain'),
  (999559, 'title', 'MPC — Model Predictive Control with Constraints', 'plain'),
  (999560, 'title', 'System Identification — Building a Model from Data', 'plain'),
  (999561, 'title', 'PID vs. LQR vs. MPC — When Complexity Pays Off', 'plain'),
  (999562, 'title', 'Localization vs. Mapping vs. SLAM — Choosing the Problem to Solve', 'plain'),
  (999563, 'title', 'Landmarks and Data Association — Matching Observations to Landmarks', 'plain'),
  (999564, 'title', 'Pose Graphs and Loop Closure — Correcting Global Drift', 'plain'),
  (999565, 'title', 'SLAM in FTC — When It Helps and When It Is Overkill', 'plain'),
  (999566, 'title', 'Kinematics and Coordinate Transforms — Forward, Inverse, Robot-Centric, and Field-Centric', 'plain'),
  (999567, 'title', 'AprilTag Clusters & SDK 12.0 — Single vs Cluster detections', 'plain'),
  (999568, 'title', 'Vision Performance & Camera Lifecycle — FPS, resolution, decimation și CPU', 'plain'),
  (999569, 'title', 'Simulation & Offline Testing — pure Java, replay și EOCV-Sim', 'plain'),
  (999570, 'title', 'Mechanism State Machines — Intake, Transfer, Jams, and Override', 'plain'),
  (999571, 'title', 'Beam-Break Game Piece Detection — Timing from Measurements', 'plain'),
  (999572, 'title', 'Driver Station — States, E-STOP, Warnings, and Errors', 'plain'),
  (999573, 'title', 'Driver Hub — Startup, Battery, USB, and Recovery', 'plain'),
  (999574, 'title', 'FTC Communications — Wi-Fi, Ping, Disconnects, and Diagnostics', 'plain'),
  (999575, 'title', 'ESD in FTC — Effects, Prevention, and Diagnostics', 'plain'),
  (999576, 'title', 'Homing and Limits — Zero, Sensors, and Mechanisms', 'plain'),
  (999577, 'title', 'Stopping, Restarting, and Resuming FTC Software', 'plain'),
  (999584, 'title', 'Competition Manual and Game Rules', 'plain'),
  (999585, 'title', 'The FTC Robot', 'plain'),
  (999586, 'title', 'FTC Control System', 'plain'),
  (999587, 'title', 'How an FTC Match Works', 'plain'),
  (999588, 'title', 'FTC Events and Competitions', 'plain'),
  (999589, 'title', 'BIOBUZZ 2026–2027', 'plain'),
  (999591, 'title', 'Your First Complete Autonomous — Pedro, Road Runner, and Simulation', 'plain'),
  (999592, 'title', 'Mathematics for FTC Control — Graphs, Limits, Derivatives, and Integrals', 'plain'),
  (999594, 'title', 'Color Sensor Mathematics — RGB, Euclidean and Manhattan Distances, and Saturation', 'plain'),
  (999619, 'title', 'Arc Length — The Integral Along a Path', 'plain'),
  (999620, 'title', 'Bézier Curves — From LERP to De Casteljau', 'plain'),
  (999621, 'title', 'Continuity Between Curves — C¹, C², G¹, and G²', 'plain'),
  (999622, 'title', 'Cubic Hermite Splines — Positions and Tangents', 'plain'),
  (999623, 'title', 'Curvature and Lateral Acceleration', 'plain'),
  (999624, 'title', 'Autonomous Markers — Time and Displacement', 'plain'),
  (999625, 'title', 'Path, Heading, and Trajectory', 'plain'),
  (999626, 'title', 'Regression in Pedro AutoTune — Response and Braking', 'plain'),
  (999627, 'title', 'Pole Placement — Gains for a Velocity PI Controller', 'plain'),
  (999628, 'title', 'Quintic Hermite Splines in Road Runner', 'plain'),
  (999629, 'title', 'Linear Regression in Road Runner — kS and kV', 'plain'),
  (999630, 'title', 'The Tangent to a Bézier Curve', 'plain'),
  (999680, 'title', 'Brushed DC Motors — Magnetic Field, Torque, and Commutation', 'plain'),
  (999681, 'title', 'Electricity for FTC — Charge, Voltage, and Power', 'plain'),
  (999682, 'title', 'From a DC Motor to a State Matrix and Transfer Function', 'plain'),
  (999683, 'title', 'Inductance and Back EMF — Why Current Falls as a Motor Speeds Up', 'plain'),
  (999684, 'title', 'Multivariable Functions — From Slopes to the Jacobian and Hessian', 'plain'),
  (999685, 'title', 'Linear Transformations — Columns, Determinants, and Eigendirections', 'plain'),
  (999686, 'title', 'Contour Integrals — Where 2πi Comes From on the Unit Circle', 'plain'),
  (999687, 'title', 'Differential Equations — Exponentials, Damping, and Repeated Roots', 'plain'),
  (999688, 'title', 'Lyapunov Stability — Proving Decay Without Solving the Equation', 'plain'),
  (999689, 'title', 'FTCLib PIDFController 2.1.1 — State, Period, and Setpoint Changes', 'plain'),
  (999690, 'title', 'Anti-Windup — Back-Calculation from Applied Output', 'plain'),
  (999691, 'title', 'Anti-Windup — Limiting Integral Output', 'plain'),
  (999692, 'title', 'Anti-Windup — Conditional Integration in Both Directions', 'plain'),
  (999693, 'title', 'Limelight 3A — Tracking an AprilTag with a Pan Mount', 'plain'),
  (999694, 'title', 'Limelight and Prediction — Timestamps, Delay, and Dropped Frames', 'plain'),
  (999695, 'title', 'First-Order Low-Pass Filtering — EMA, Time, and Frequency', 'plain'),
  (999696, 'title', 'Matrix Kalman Filtering — From Angle to Angle and Rate', 'plain'),
  (999707, 'title', 'The FTC Workshop — Tools, Safety, and Budget', 'plain'),
  (999708, 'title', 'Calipers, Measurement, and Tolerances', 'plain'),
  (999709, 'title', 'Bolts, Nuts, Washers, and Tightening', 'plain'),
  (999710, 'title', 'Sheet Metal, Profiles, 3D Printing, and Fabrication', 'plain'),
  (999711, 'title', 'goBILDA, REV DUO, and FTC Mechanical Parts', 'plain'),
  (999712, 'title', 'Parametric CAD — Sketches, Dimensions, and Your First Part', 'plain'),
  (999713, 'title', 'Shafts, Bearings, Gears, Belts, and Chain', 'plain'),
  (999714, 'title', 'CAD Assemblies — Mates, Travel, and Interference', 'plain'),
  (999715, 'title', 'Chassis, Arms, Lifts, and Intakes — Mechanical Design', 'plain'),
  (999716, 'title', 'From CAD to the Workshop — Drawings, BOM, and First Part', 'plain'),
  (999726, 'title', 'Cable Ties, Adhesives, and the Robot Cart', 'plain'),
  (999727, 'title', 'Wiring Workshop — Crimping, Soldering, and Verification', 'plain'),
  (999728, 'title', 'Industrial Materials and Structural Fabrication', 'plain'),
  (999729, 'title', 'Gears, Belt Profiles, and Power Take-Off', 'plain'),
  (999730, 'title', 'FTC Slides — MiSUMI, Viper, Cord, and Belts', 'plain'),
  (999731, 'title', 'Grippers, Active Intakes, and Sorting', 'plain'),
  (999732, 'title', 'Custom Chassis — H-Frames, Stiffness, and Vibration', 'plain'),
  (999733, 'title', 'The BIOBUZZ Field — Assembly, Tolerances, and Autonomous Testing', 'plain'),
  (999734, 'title', 'Flywheel, Hood, and Turret — Mechanical Configurations', 'plain'),
  (999030, 'overview', 'FIRST Tech Challenge brings students together to design, build, program, test, and document a competition robot. Start by understanding student ownership, the team’s roles, and how a season progresses from kickoff to events. After kickoff, read the rules and agree on goals before committing to a prototype. Keep decisions, code, drawings, and test results in a shared place where the next group can find them.', 'plain'),
  (999032, 'overview', 'Start with the loop that runs an FTC program: read inputs, decide what the robot should do, write actuator commands, and report what happened. Learn one subsystem at a time. After each change, use telemetry and a short repeatable test to verify the result. Follow the beginner roadmap for Java, OpModes, HardwareMap, and motor control.', 'plain'),
  (999584, 'overview', 'Use the official Competition Manual and its current updates as the source of truth for the season. Write down the rule number and revision whenever a rule affects design, strategy, or inspection. Check the official Q&A and event instructions before relying on a remembered answer from another season.', 'plain'),
  (999585, 'overview', 'An FTC robot combines a drivetrain, one or more mechanisms, a control system, and a power system. Trace how a game piece enters, moves through, and leaves the robot. Identify the mechanical, wiring, and software interfaces that must agree before the team can test the whole cycle.', 'plain'),
  (999586, 'overview', 'Trace a command from the gamepad through the Driver Station and Robot Controller to a motor or servo. Encoders and sensors provide feedback, and telemetry helps verify what the robot is actually reading. Learn the port map and inspect battery, power, and communication connections before debugging the program.', 'plain'),
  (999587, 'overview', 'Follow a match from field setup through autonomous and driver-controlled play, then through scoring and reset. Exact timing, eligible roles, and game-specific actions belong to the current rulebook. Practice transitions and recovery with the same roles and robot configuration the team will use at the event.', 'plain'),
  (999588, 'overview', 'Prepare separate checks for inspection, the pit, and the final minutes before a match. Record the approved software build and configuration, assign drive-team responsibilities, and rehearse who diagnoses each common failure. Keep event-specific instructions with the official source and its revision.', 'plain'),
  (999589, 'overview', 'Treat the season page as a map to the current rules and field resources. Verify playable areas, scoring requirements, and the tolerances that matter for autonomous tests against the current official documents before using them in a design or match plan.', 'plain'),
  (999622, 'content', '<h2>What is a spline, and what do you give Road Runner?</h2>
<p>Imagine two pieces of road that meet. They can share an endpoint and still form a corner. To pass through without stopping, both pieces should point in the same direction at the join. A <strong>spline</strong> joins polynomial pieces with specific conditions at their joints. In a library, the term often also refers to a single piece that can be joined to another.</p>
<p>For Bézier curves we supplied control points. With <strong>Hermite interpolation</strong> we supply endpoint data: where the curve starts and ends, how quickly position changes there, and in what direction. The derivatives of X and Y are the components of the tangent vector.</p>
<h3>Build the cubic from four conditions</h3>
<p>In one dimension let \(p(u)=a+bu+cu^2+du^3\), with \(0\leq u\leq1\). Move from 0 to 1 with zero derivative at both ends. The conditions \(p(0)=p''(0)=0\) give \(a=b=0\). The other two conditions give \(c+d=1\) and \(2c+3d=0\). Subtract twice the first equation from the second to obtain \(d=-2\), then \(c=3\). The polynomial is \(3u^2-2u^3\).</p>
<h3>Hermite and Bézier can describe the same curve</h3>
<p>Start with a cubic Hermite curve with positions \(A,B\) and derivatives \(v_0,v_1\) with respect to \(u\). For a cubic Bézier curve, the endpoint derivatives are \(3(P_1-P_0)\) and \(3(P_3-P_2)\). Choose \(P_0=A\), \(P_1=A+v_0/3\), \(P_2=B-v_1/3\), and \(P_3=B\). Both cubics satisfy the same four conditions. Their difference would have double roots at 0 and 1. A nonzero polynomial with those roots would need degree at least four, so the cubic difference is identically zero.</p>
<h3>Build a lane change with horizontal endpoint tangents</h3>
<p>The robot must advance 12 inches and move sideways 8 inches. The path should point forward at both ends. Choose \(x(u)=12u\), with the dimensionless parameter \(u\) running from 0 to 1. Construct \(y(u)\) with endpoint values 0 and 8 and zero derivative at both ends.</p>
<p>Scale the cubic above by 8, giving \(y(u)=8(3u^2-2u^3)\). At \(u=1/4\) the position is \((3,1.25)\) in. Differentiating gives \(x''=12\) and \(y''=48u(1-u)\), so the tangent there is proportional to \((12,9)\). The ratio \(9/12\) is the slope. At each endpoint the derivative is \((12,0)\), so the path continues forward while its instantaneous lateral change is zero.</p>
<p>The Hermite-to-Bézier conversion gives the controls \((0,0)\), \((4,0)\), \((8,8)\), and \((12,8)\), in inches. Either representation draws the same curve. The derivative is measured in inches per unit of parameter. To find physical speed, you also need the rate at which \(u\) changes with time.</p>
<h3>Can the path leave a straight line without a jump in curvature?</h3>
<p>Suppose the robot follows a horizontal straight line before the lane change. Curvature there is zero. The tangent at the start of the cubic is also horizontal, but \(y''''(0)=48\). With \(x''''=0\), signed curvature becomes</p>
\[\kappa=\frac{12y''''}{(12^2+(y'')^2)^{3/2}}.\]
<p>At the start \(\kappa=48/12^2=1/3\,\mathrm{in}^{-1}\). At the other end it is \(-1/3\,\mathrm{in}^{-1}\). At 12 in/s, the starting curvature requires \(v^2\kappa=48\,\mathrm{in/s^2}\) of normal acceleration, compared with zero on the straight line. The tangent matches while curvature jumps.</p>
<p>All four cubic coefficients are already fixed by endpoint positions and first derivatives. Since \(y''=0\) and \(x''=12\) at both ends, imposing zero endpoint curvature requires \(y''''(0)=y''''(1)=0\) as well. A quintic gives two more design conditions. For separately constructed segments, check the actual values at the joint. The name of the curve alone does not determine continuity.</p>
<p><strong>Practice.</strong> At \(u=1/2\), calculate the cubic''s slope and curvature. If you double the physical speed at entry, by what factor does the required normal acceleration change?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=hermite-transition">Compare the cubic and quintic in one plot</a> · <a href="https://ftcprogrammingatlas.com/node/999628">Build the six-condition polynomial</a></p>
<p><strong>Next.</strong> <a href="https://ftcprogrammingatlas.com/node/999628">Quintic Hermite splines in Road Runner</a></p>', 'html'),
  (999630, 'content', '<h2>How do you read a tangent from the drawing?</h2>
<p>Use the curve with controls \((0,0),(6,8),(12,0)\). The derivative tells you which way the curve point moves as the parameter increases.</p>
<p>Differentiating with respect to \(u\) gives \(B''(u)=(12,16-32u)\). At the start \((12,16)=2(P_1-P_0)\). At the end \((12,-16)=2(P_2-P_1)\). In the general formula, only the first two controls contribute at \(u=0\), and only the last two at \(u=1\). The factor 2 generalizes to the degree \(n\). If adjacent endpoint controls coincide, the derivative there is zero and the direction needs separate analysis.</p>
<p>In Pedro 3, <code>Paths.curve(start, control, end)</code> uses the handle as a control. <code>Paths.through(start, middle, end)</code> makes the curve pass through <code>middle</code>. Move the handle in the <a href="https://ftcprogrammingatlas.com/autonomy-lab.html">lab</a> and compare the point, the two interpolations, and the tangent. Try \(u=0\), \(1/2\), and \(1\) before moving the slider.</p>
<h3>Build the derivative from two sides of the control polygon</h3>
<p>Differentiate the quadratic Bézier weights and group neighboring controls. The derivative is an interpolation between the two vectors of the control polygon:</p>
\[
B''(u)=2(1-u)(P_1-P_0)+2u(P_2-P_1).
\]
<p>At the start only the first vector remains, and at the end only the second. Inside the interval, the contributions can cancel. For our curve \(B''(1/4)=(12,8)\). A short segment nearby points right and up. The derivative magnitude gives inches per unit of parameter. Physical speed also depends on how quickly the parameter changes in time. With tangent heading in Pedro, the direction of travel determines the requested heading. With constant heading, a mecanum robot can keep the same orientation throughout the curve.</p>
<h3>What happens when the derivative is zero?</h3>
<p>Let \(P_0=(0,0)\), \(P_1=(h,0)\), and \(P_2=(12,0)\). The controls lie on the same axis. Substitution gives</p>
\[
x(u)=2hu+(12-2h)u^2,\qquad
x''(u)=2h+2(12-2h)u.
\]
<p><strong>When \(h=0\)</strong>, the first control coincides with the start. The derivative at \(u=0\) is zero, so it cannot be normalized to a unit vector. However \(x(u)=12u^2\gt0\) for \(u\gt0\), so the chord from the start gives the direction approached from inside the interval.</p>
<p><strong>When \(h=-3\)</strong>, \(x''(u)=-6+36u\). Before \(u=1/6\), the point moves left. At \(u=1/6\), the position is \(x=-0.5\,\mathrm{in}\), the derivative vanishes, and motion resumes to the right. The one-sided unit directions are opposite. A line drawing can hide the fact that part of the path is traversed twice.</p>
<h3>Read the handles at a join</h3>
<p>For two quadratic curves with a common endpoint, compare the arrow into the joint from the previous control with the arrow from the joint to the next control. If both are nonzero and point the same way, the geometric direction is preserved. With each segment parametrized on its own \([0,1]\), the derivatives match if the lengths also match. For a zero-length arrow, examine what the curve does near the joint. At a reversal, treat stopping and restarting as decisions about the trajectory and verify the heading rule separately.</p>
<p><strong>Practice.</strong> Set \(h=-6\) and calculate the parameter and position of the reversal. If the two handles and the joint are collinear, what else must you check to preserve direction through the joint?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=bezier-tangent-reversal">Move the handle and watch the sign of the derivative</a> · <a href="https://ftcprogrammingatlas.com/node/999621">Continue with joins between curves</a> · <a href="https://pedropathing.com/docs/pathing/reference/interpolation">Pedro Pathing heading rules</a></p>
<p><a href="https://ftcprogrammingatlas.com/node/999619">Arc length</a> tells us how many inches remain along the path. See the <a href="https://pedropathing.com/docs/pathing/reference/beziercurves">Pedro Pathing Bézier reference</a> for library details.</p>', 'html')
) v(id,field,value,format)
join public.atlas_nodes n on n.project_id='ftc-main' and n.id=v.id
on conflict (project_id,entity_type,entity_id,field_name,language) do nothing;
commit;

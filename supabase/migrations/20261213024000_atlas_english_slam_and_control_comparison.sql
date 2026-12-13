-- English localization for control comparison and SLAM foundations.
begin;

do $validate_sources$
begin
  if exists (
    select 1
    from (values
      (999561, 'ffcd5751b5d106cd7416de3d178c3214'),
      (999562, '93f92d360fee895bf6051137d4f85cc7'),
      (999563, '620cc807aaa97029409af2b8a101bfef'),
      (999564, 'c482bbdabc2ed6fb87b7471f2ab954e5'),
      (999565, '20201a1bfccd7c3c243c7df6fbe016ff')
    ) as expected(id, hash)
    left join public.atlas_nodes n on n.project_id = 'ftc-main' and n.id = expected.id
    where md5(n.content) is distinct from expected.hash
  ) then
    raise exception 'A Romanian source in the SLAM and control comparison cohort has changed';
  end if;
end
$validate_sources$;

insert into public.atlas_translations
  (project_id, entity_type, entity_id, field_name, language, value, content_format)
select 'ftc-main', 'node', translated.id, 'content', 'en', translated.content, 'html'
from (values
  (999561, $english$
<h2>PID, LQR and MPC: when is added complexity worthwhile?</h2>
<p>PID, LQR and MPC are not mandatory steps in a ranking. Choose a method that meets the robot's requirements with implementation, computation and debugging costs the team can sustain. Incorrect units or timestamps can make a sophisticated controller worse than a carefully measured simple baseline.</p>
<h2>1. Compare the same problem</h2>
<table><thead><tr><th>Method</th><th>Provides</th><th>Needs separate design</th></tr></thead><tbody><tr><td>PID plus feedforward</td><td>Local feedback and nominal-model compensation</td><td>Profiles, limits, anti-windup, filtering and state handling</td></tr><tr><td>LQR</td><td>Optimal gain for the chosen linear model and cost</td><td>Estimation, equilibrium or feedforward, saturation and integral action if needed</td></tr><tr><td>MPC</td><td>Predictions and explicit optimization constraints</td><td>Solver, deadlines, infeasibility, model margins and fallback</td></tr></tbody></table>
<p>PID can use a model through feedforward, LQR can use an observer, and MPC can include linear or nonlinear dynamics. Saying that PID ignores physics or that MPC always avoids limits conceals the design work involved.</p>
<h2>2. Three FTC situations</h2>
<p>For a flywheel, begin with velocity feedforward and feedback. Measure post-shot recovery, ripple and low-battery saturation. LQR becomes interesting if its model and extra states yield a demonstrated benefit. MPC can express constraints, but its cost needs a real requirement.</p>
<p>A lift needs motion profiles, gravity compensation, limits, homing and fallback with any controller. A position-only model driven by commanded velocity cannot account for inertia near a position limit. For an arm with varying payload, check angle and mass dependence; a local linear model may need gain scheduling or nonlinear treatment.</p>
<p>For a drivetrain, localization, geometry, trajectory and control interact. Separate estimation error from tracking error before replacing a follower. An estimated-pose plot can look good while the physical robot is elsewhere.</p>
<h2>3. A fair comparison protocol</h2>
<p>Set position and velocity tolerances, settling time, overshoot, disturbance error and acceptable loop time before testing. Use the same trajectory, load and configuration. Repeat A/B/A to expose battery or heating effects; retain failures as well as successes. Measure computation p95 and maximum rather than only the mean.</p>
<p>If the requirement is entering ±2 cm within 1 s with no mechanical-limit violation, low RMSE alone is insufficient. Mark when the requirement is achieved and every violation. Current claims require measurement or a validated model: limiting power does not guarantee a current bound.</p>
<h2>4. When should complexity increase?</h2>
<p>State the baseline's unresolved problem and why another method could solve it. LQR does not automatically repair camera latency. MPC may help with prolonged saturation, but a profile and feedforward might already meet the requirement with less computation. Retain a working rollback version and a gradual test mode.</p>
<p>Continue through <a href="https://ftcprogrammingatlas.com/node/999557" target="_blank" rel="noopener noreferrer">state-space modeling</a> → <a href="https://ftcprogrammingatlas.com/node/999560" target="_blank" rel="noopener noreferrer">identification and validation</a> → <a href="https://ftcprogrammingatlas.com/node/999552" target="_blank" rel="noopener noreferrer">state estimation</a> → <a href="https://ftcprogrammingatlas.com/node/999558" target="_blank" rel="noopener noreferrer">LQR</a> or <a href="https://ftcprogrammingatlas.com/node/999559" target="_blank" rel="noopener noreferrer">MPC</a>.</p>
<h2>Example: average error does not select the controller</h2>
<p>Two controllers use the same lift and a mandatory 60 cm limit. A has mean absolute error 0.5 cm but reaches 61 cm in one trial. B has mean error 0.8 cm and maximum position 59.5 cm. A fails the limit despite better average tracking.</p>
<p>If both meet limits and response requirements, compare variability and computational cost. Record saturation duration. A controller continuously requesting unavailable effort behaves differently on the robot than in an unconstrained model.</p>
<h2>The same lift, two decisions before a limit</h2>
<p>A rising lift can be only centimeters from an obstacle when braking begins. Compare the same initial state, model and acceleration bound. Ask how far it travels in the next second and whether it stops before the obstacle.</p>
<p>Position p is in meters relative to an obstacle at zero. Start at −0.37 m with velocity +0.80 m/s. Net acceleration u is bounded by 1 m/s² and updated every h=0.50 s. Acceleration is constant within each step:</p>
<p>\[v_{k+1}=v_k+hu_k,\qquad p_{k+1}=p_k+hv_k+\tfrac12h^2u_k.\]</p>
<h3>Feedback from position and velocity</h3>
<p>Use continuous LQR gains \(k_p=0.1\), \(k_v=\sqrt{0.21}\) in the model's units. Evaluate and clamp input at each step's beginning. A PD with the same gains, fixed reference and velocity information produces the same curve. Initially:</p>
<p>\[u_0=-0.1(-0.37)-\sqrt{0.21}(0.80)\approx-0.330\,\mathrm{m/s^2}.\]</p>
<p>After 0.5 s, position is about −0.011 m and upward velocity 0.635 m/s. The second step ends at about +0.270 m. Both commands meet acceleration bounds, yet the lift crosses the obstacle.</p>
<p>This result belongs to the selected gains and period. A PD with a profiled reference and earlier braking can meet the requirement. Profiling, gains and limit supervision are separate design decisions.</p>
<h3>Select two commands before moving</h3>
<p>Plan accelerations u₀ and u₁, requiring position at most −0.01 m after each step and zero final velocity. The 1 cm margin is illustrative. Final velocity requires u₀+u₁=−1.60. Each acceleration is bounded by one, so −1≤u₀≤−0.60.</p>
<p>Substitute their relationship into final position. Free motion for one second would take position from −0.37 to +0.43 m. The first acceleration affects both displacements; the second affects only the last:</p>
<p>\[p_2=0.43+0.375u_0+0.125u_1=0.23+0.25u_0.\]</p>
<p>The final margin requires u₀≤−0.96. First-step position \(p_1=0.03+0.125u_0\) also meets the margin throughout the remaining feasible input interval. Minimize effort u₀²+u₁². Without position constraints the minimum splits braking equally at −0.80; the nearest admissible choice is u₀=−0.96, u₁=−0.64.</p>
<table><thead><tr><th>Constrained plan</th><th>p (m)</th><th>v (m/s)</th></tr></thead><tbody><tr><td>Start</td><td>−0.37</td><td>+0.80</td></tr><tr><td>After 0.50 s</td><td>−0.09</td><td>+0.32</td></tr><tr><td>After 1.00 s</td><td>−0.01</td><td>0</td></tr></tbody></table>
<p>Velocity stays nonnegative until stopping, so each interval's maximum position is at its endpoint here. With direction reversal, check interior zero-velocity points too. MPC applies the first command, measures again and reoptimizes over a shifted horizon. This graph shows the original two-command plan. State error, available acceleration and delay change physical stopping position. Ground the margin in measurements and define an explicit mechanism policy for infeasibility.</p>
<p><strong>Practice.</strong> Start at −0.35 m. How close does the most strongly braking feasible two-step profile come to the obstacle when it must stop exactly at the end? Use the lab to check whether a 1 cm margin remains possible. On the bench, record maximum position, braking velocity and executed input with identical initial state and load.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=lift-braking">Simulate both braking strategies</a> · <a href="https://ftcprogrammingatlas.com/node/999558">Derive the LQR gains used here</a></p>
<h2>Robot mini-lab</h2><ol><li>Define acceptance criteria before tuning.</li><li>Compare two methods on the same trials and publish unsuccessful results.</li><li>Test STOP, expired measurements, low voltage and fallback separately.</li></ol>
<h2>Documentation and further study</h2><ul><li><a href="https://underactuated.mit.edu/lqr.html" target="_blank" rel="noopener noreferrer">MIT: LQR assumptions and solution</a></li><li><a href="https://underactuated.mit.edu/trajopt.html" target="_blank" rel="noopener noreferrer">MIT: optimization and MPC</a></li><li><a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/introduction/introduction-to-feedforward.html" target="_blank" rel="noopener noreferrer">WPILib: feedforward baseline</a></li></ul>
$english$),
  (999562, $english$
<h2>Localization, mapping and SLAM: identify the problem</h2>
<p>Imagine entering an unfamiliar room with a flashlight. You see tables and walls, but have no map and uncertain knowledge of your position after each step. SLAM estimates motion and environmental structure together. Before choosing an algorithm, state what is already known and what must be inferred.</p>
<h2>1. Three different problems</h2>
<table><thead><tr><th>Problem</th><th>Given</th><th>Estimated</th></tr></thead><tbody><tr><td>Localization</td><td>Map and landmark positions</td><td>Robot pose</td></tr><tr><td>Conditional mapping</td><td>Sufficiently accurate poses</td><td>Landmark positions or environment geometry</td></tr><tr><td>SLAM</td><td>Measurements and sensor/motion models</td><td>Poses and map with joint uncertainty</td></tr></tbody></table>
<p>Planar pose means position (x,y) and orientation θ. Odometry integrates motion from an initial point and accumulates error. Drawing its estimated trajectory does not demonstrate map construction. Correcting pose against landmarks with known coordinates is localization.</p>
<h2>2. Transform an observed point into the map</h2>
<p>Use meters, radians and robot axes X forward, Y left. For a point already in robot coordinates p=(f,l), rotation and translation give:</p>
<p>\[\begin{aligned}m_x&amp;=x+f\cos\theta-l\sin\theta\\m_y&amp;=y+f\sin\theta+l\cos\theta.\end{aligned}\]</p>
<p>f is forward distance; l is leftward distance; (x,y,θ) is robot pose in the map. At robot (1,2,π/2) and point (2,1), cosine is zero and sine one, giving m_x=1−1=0 and m_y=2+2=4. Facing map +Y makes forward point toward +Y and left toward −X.</p>
<p>If the sensor is offset from robot origin, first transform its observation into robot coordinates using measured extrinsics. Use capture-time pose, rather than reception-time pose. Otherwise mounting or latency errors can appear as false landmark motion.</p>
<h3>Planar landmark and observation geometry</h3><p>LandmarkGeometry.java uses meters, radians, X forward and Y left. The ideal sensor is at robot origin; handle extrinsics and capture time separately. It does not estimate covariance.</p><div data-atlas-embed="code" data-atlas-id="2296" contenteditable="false"></div>
<h2>3. Why robot and map estimates are coupled</h2>
<p>A +10 cm X bias in robot pose shifts every projected point by the same amount. Using that map as independent truth to confirm pose then confirms the same error. Correlation arises because both estimates use the same data.</p>
<p>Landmark SLAM may estimate [x,y,θ,m1_x,m1_y,m2_x,m2_y,…]. Uncertainty links pose and landmarks rather than assigning isolated confidence values. Reobserving a landmark can revise past estimates. PoseSLAM mainly optimizes poses linked by relative transformations; sensor data can reconstruct environment geometry afterward.</p>
<h2>4. Choose a map representation</h2>
<table><thead><tr><th>Representation</th><th>Retains</th><th>Limitation</th></tr></thead><tbody><tr><td>Sparse landmarks</td><td>Positions and descriptions of persistent features</td><td>Does not automatically identify free space between them</td></tr><tr><td>Occupancy grid</td><td>Occupancy probability per cell</td><td>Resolution and covered area consume memory</td></tr><tr><td>Scans or keyframes</td><td>Observations attached to poses</td><td>Needs transforms and history management</td></tr></tbody></table>
<p>An unknown map can still contain measured anchors. Conversely, observing moving objects on a known map is often tracking rather than static SLAM. An opponent robot or a moved ball is not a reliable rigid landmark.</p>
<h2>Example: one observation, two questions</h2>
<p>A robot faces +X and sees a landmark 2 m forward and 1 m left. If the landmark is known at (5,4), subtract the observation to obtain robot position (3,3): localization with known heading. If robot position (3,3) is given, add the observation to obtain landmark (5,4): mapping.</p>
<p>If both positions are unknown, robot (3,3) and landmark (5,4) explain the observation as well as robot (0,0) and landmark (2,1). The observation fixes their relationship. An anchor or global-frame choice fixes the origin.</p>
<h2>Two frames and three imperfectly consistent measurements</h2>
<p>Place the robot on a line with fixed heading and origin at the first frame. Camera observations are aligned and already in robot coordinates. First the tag appears 3.00 m ahead. Odometry then reports movement of 1.20 m. The second frame sees the same tag 2.00 m ahead. Perfect first and second measurements would predict 1.80 m, leaving a 20 cm inconsistency. This does not identify which sensor is wrong by exactly 20 cm.</p>
<p>Localization would use an independently measured tag position and estimate the robot. Mapping with fixed poses would propose tag positions 3.00 and 3.20 m. Here SLAM estimates both second-frame robot coordinate x and tag coordinate m, while fixing the first robot pose at zero. All distances are in meters and tag identity is shared across frames.</p>
<h3>What does minimization compare?</h3>
<p>Odometry proposes x≈1.20, first vision m≈3.00 and second vision m−x≈2.00. A residual subtracts measurement from prediction. Assume independent equal-standard-deviation errors; omit their common scale factor:</p>
<p>\[J(x,m)=(x-1.20)^2+(m-3)^2+(m-x-2)^2.\]</p>
<p>Differentiating in each unknown gives:</p>
<p>\[x-1.20=m-x-2,\qquad m-3=-(m-x-2).\]</p>
<p>Hence m=4.20−x and 3x=3.40. Joint estimates are x≈1.133 m and m≈3.067 m. Residuals are approximately −6.67, +6.67 and −6.67 cm. Both robot and landmark positions change. Once origin is fixed, any nonzero change in the unknowns contributes positive quadratic change through the first two terms, giving a unique minimum.</p>
<p>For unequal standard deviations, divide each residual by its own σ before squaring. If the frames saw different tags, the third term would involve another landmark and the derivation would describe a different problem. Association precedes correction. On an FTC field with known tag positions, first validate fixed-map localization against an independent field mark. Mapping experiments must explicitly declare unknown coordinates.</p>
<p><strong>Practice.</strong> If the first frame fixes tag position exactly at 3.00 m, which x minimizes the remaining two terms? If the initial anchor is removed and every position shifts by +1 m, what happens to measured differences?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999563">Explore unknown landmark identities</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=landmark-association">Try localization hypotheses in the lab</a></p>
<h2>Robot mini-lab</h2><ol><li>Classify Pinpoint without landmarks, known-coordinate tags, and unknown landmarks with unknown pose.</li><li>Reproduce point (0,4), then set θ=0 and explain the change.</li><li>Add the same bias to every pose and observe the whole map shift.</li><li>Identify independent data that can measure actual error.</li></ol>
<h2>Documentation and further study</h2><ul><li><a href="https://www.roboticsbook.org/S64_driving_perception.html" target="_blank" rel="noopener noreferrer">Robotics Book: SLAM formulations</a></li><li><a href="https://www.roboticsbook.org/S61_driving_state.html" target="_blank" rel="noopener noreferrer">Planar geometry and transforms</a></li></ul>
$english$),
  (999563, $english$
<h2>Landmarks and data association: which observation belongs to which object?</h2>
<p>Two identical chairs can look like the same landmark. If a robot confuses them, mathematics can give a precise answer to the wrong question. Association assigns observations to entities before correcting pose or map.</p>
<h2>1. Identity, geometry and persistence</h2>
<p>A landmark must be stable and distinctive enough for recognition. An AprilTag ID helps, but tag family, physical size and the map's ID-to-position relationship must also be correct. Two copies of one ID at different locations cannot be distinguished by ID alone. Correct code detection does not validate metadata.</p>
<p>Without explicit IDs, visual descriptors propose candidates and geometry and history verify them. Similar appearance is not yet a validated transformation measurement. The front end must recognize insufficient evidence.</p>
<h2>2. Predict range and bearing</h2>
<p>For robot (x,y,θ) and landmark (m_x,m_y), let Δx=m_x−x and Δy=m_y−y. Predicted range is \(r=\sqrt{\Delta x^2+\Delta y^2}\), and bearing is \(\beta=\operatorname{wrap}(\operatorname{atan2}(\Delta y,\Delta x)-\theta)\). atan2 preserves the quadrant; wrapping gives the short-arc angular difference. Bearing is undefined at sensor origin, so the example rejects coincident landmarks.</p>
<p>Robot (0,0,0) observing landmark (2,2) predicts r=√8≈2.828 m and β=45°. Rotating in place to 90° leaves range unchanged and bearing −45°. <a href="https://ftcprogrammingatlas.com/node/999562" target="_blank" rel="noopener noreferrer">LandmarkGeometry</a>'s observe function implements this for an ideal sensor colocated with the robot.</p>
<h2>3. A gate that can report uncertainty</h2>
<p>Innovation is observation minus prediction, with wrapped angular residual. For shared diagonal innovation covariance:</p>
<p>\[d^2=\frac{\Delta r^2}{\sigma_r^2}+\frac{\Delta\beta^2}{\sigma_\beta^2}.\]</p>
<p>Do not add meters to degrees. Each squared error is normalized by variance in its own units. σ denotes standard deviation; variance is σ².</p>
<p>For z=(2.10 m,12°), σ_r=0.20 m and σ_β=5°, candidate A=(2.00 m,10°) gives d²=0.25+0.16=0.41. Candidate B=(2.00 m,14°) gives the same score. Both can pass the gate: choosing the first hides ambiguity. Candidate C=(3.00 m,80°) gives 205.21 and is far less compatible.</p>
<p>The code retains the best and second-best scores. It returns AMBIGUOUS when their gap is below a positive heuristic threshold. Validate that gap on data; it is not a probability. Candidates must already have compatible descriptors and metadata, and the example assumes identical diagonal covariance. If covariance varies, Gaussian likelihood also includes \(\log\det S\); minimizing d² alone can favor excessive uncertainty.</p>
<h3>Conservative range–bearing association</h3><p>LandmarkAssociation.java handles one observation with common diagonal S and previously validated candidates. It returns an index, NONE or AMBIGUOUS. Its gap is heuristic; it does not implement global assignment or tracking.</p><div data-atlas-embed="code" data-atlas-id="2297" contenteditable="false"></div>
<h2>4. One observation versus an entire frame</h2>
<p>Independent choices can assign two detections to one landmark. If the model requires one-to-one matching, solve a joint assignment and verify the group's geometry. If several primitives legitimately observe one object, define that relationship instead of imposing one-to-one matching arbitrarily.</p>
<p>SLAM innovation covariance includes robot, landmark and observation uncertainty with relevant correlations. Using camera noise alone can reject a correct landmark after drift; an excessively wide gate can accept a different one. See <a href="https://ftcprogrammingatlas.com/node/999556" target="_blank" rel="noopener noreferrer">Mahalanobis distance and time alignment</a> for checks before scoring.</p>
<h2>5. When should a new landmark be created?</h2>
<p>An unmatched observation might be a new object, reflection, blur or miscalibrated frame. Keep it provisional and require persistence, consistent geometry and enough information before initialization. A single visual direction does not determine depth: additional metric information or parallax is needed.</p>
<p>Log chosen candidates, scores, rejection reasons, capture time and map version. Measure false association, missed association and duplicate landmarks separately. High acceptance is not a good goal when it includes wrong matches.</p>
<h2>Example: a second detection resolves the first</h2>
<p>Observation A matches landmarks 1 and 2 almost equally. B matches only 1. If landmarks are distinct, each can appear once and joint geometry is consistent, B→1 leaves A→2. Joint reasoning uses evidence missing from A's individual score.</p>
<p>If B is absent or invalid, A remains ambiguous. Allow unmatched observations: forcing a complete assignment can turn a false detection into a map correction.</p>
<h2>Test the robot position implied by each association</h2>
<p>In a corridor, two look-alike detections can be tested together. Assigning the first to a map landmark implies robot position; that position predicts the second detection. A useful hypothesis must explain the group.</p>
<p>Use a one-dimensional map with A, B and C at 3.00, 4.00 and 5.50 m. The robot faces forward and sees only landmarks ahead. First detection is 1.00 m away. Treat this first detection and map coordinates as exact for the example. With z=m−x, assigning each identity gives:</p>
<table><thead><tr><th>First identity</th><th>Robot position (m)</th><th>Other forward ranges (m)</th></tr></thead><tbody><tr><td>A</td><td>2.00</td><td>B: 2.00; C: 3.50</td></tr><tr><td>B</td><td>3.00</td><td>C: 2.50</td></tr><tr><td>C</td><td>4.50</td><td>No other eligible forward landmark</td></tr></tbody></table>
<p>The model permits each landmark only once, and rear landmarks cannot generate these detections. If the second detection is 2.50 m away, hypothesis A explains it best with B predicted at 2.00 m. Hypothesis B explains it with C at exactly 2.50 m. Hypothesis C cannot explain both: no eligible landmark remains.</p>
<h3>A score measures hypothesis compatibility</h3>
<p>For illustrative second-measurement σ=0.20 m, use each hypothesis's best second candidate and \(d^2=((z_2-\hat z_2)/\sigma)^2\). At z₂=2.50 m, scores are 6.25 for A and 0 for B. An illustrative three-standard-deviation gate d²≤9 retains both. B explains the measurement better under the model, without proving identity. At z₂=2.25 m, residuals are +0.25 and −0.25 m: scores tie and geometry still leaves two explanations.</p>
<p>The lab displays the best score per hypothesis. Hypothesis probabilities require priors, an error model and a marginalization rule over multiple candidates. For a fixed pair with equal-variance Gaussian errors, likelihood is proportional to \(\exp(-d^2/2)\). Taking the minimum candidate score finds the best explanation; it differs from summing probabilities over all explanations.</p>
<p>On a robot, first-detection error shifts the assumed robot position and all later predictions. Heading uncertainty generally correlates range and bearing errors. Use innovation covariance and joint association when required. For replay, retain raw observations, map version, eligible pairs and scores. Test single-landmark, ambiguous and false-detection frames separately. C is rejected here if both detections must be explained; an outlier-aware system can leave one unmatched.</p>
<p><strong>Practice.</strong> At second range 3.50 m, which hypothesis scores zero? Why cannot the first detection be reused as independent evidence of the same position?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=landmark-association">Move the second observation and compare hypotheses</a> · <a href="https://ftcprogrammingatlas.com/node/999562">Estimate robot and landmark positions jointly</a> · <a href="https://dspace.mit.edu/entities/publication/01203095-4772-47af-a23f-946ea6a39179">Zhang and collaborators: SLAM with unknown associations</a></p>
<h2>Robot mini-lab</h2><ol><li>Reproduce scores 0.41, 0.41 and 205.21.</li><li>Reverse ambiguous candidate order: the result must remain AMBIGUOUS.</li><li>Test 179° versus −179° and invalid covariance.</li><li>Inject look-alike landmarks, verify rejection, then replay labeled data.</li></ol>
<h2>Documentation and further study</h2><ul><li><a href="https://april.eecs.umich.edu/software/apriltag.html" target="_blank" rel="noopener noreferrer">AprilTag identity and relative pose</a></li><li><a href="https://www.roboticsbook.org/S64_driving_perception.html" target="_blank" rel="noopener noreferrer">Robotics Book: landmarks and correspondences</a></li></ul>
$english$),
  (999564, $english$
<h2>Pose graphs and loop closure: correcting global drift</h2>
<p>Imagine successive tape measurements, each with a small error. An independent start-to-end measurement adds information about all segments. A pose graph retains poses and measured relationships so they can be adjusted together.</p>
<h2>1. Variables, factors and the global frame</h2>
<p>Variables are poses \(X_i=(x_i,y_i,\theta_i)\), often at selected keyframes. Factors express relative motion, absolute observations or relationships between distant times. Graph structure describes constraints; current values are a separate estimate.</p>
<p>With only relative factors, translating and rotating the entire result leaves cost unchanged: gauge freedom. Fix a pose or add a suitable prior to anchor its connected component. One prior does not anchor two disconnected components. Small prior variance expresses high confidence; exact fixing is a stronger assumption.</p>
<h2>2. Relative transformation is more than x_j−x_i</h2>
<p>Z_ij expresses pose j in pose i's coordinates. Its prediction is \(X_i^{-1}X_j\), using transform composition. If i faces world 90°, world +X motion is not its forward direction. Omitting rotation produces a wrong residual even with plausible position values.</p>
<p>A common SE(2) residual is \(e=\operatorname{Log}(Z_{ij}^{-1}X_i^{-1}X_j)\). Log maps rigid-transform error into a local three-component vector; it is not a separate logarithm of every number. Exact convention and covariance frame depend on implementation. Gaussian cost is \(\sum_i e_i^\mathsf T\Sigma_i^{-1}e_i\). Solve systems or whiten in practice rather than explicitly inverting each covariance.</p>
<h2>3. A complete 1D calculation</h2>
<p>Fix x₀=0. Independent increments d₁=d₂=1.1 m each have variance 0.01 m². An independent endpoint measurement gives x₂−x₀=2.0 m with the same variance. Odometry alone gives x₁=1.1 and x₂=2.2.</p>
<p>\[J=\frac{(x_1-1.1)^2}{0.01}+\frac{(x_2-x_1-1.1)^2}{0.01}+\frac{(x_2-2)^2}{0.01}.\]</p>
<p>Derivative of (x−a)² is 2(x−a), describing cost change. Setting derivatives to zero gives \(2x_1-x_2=0\) and \(-x_1+2x_2=3.1\), hence x₁≈1.033333 and x₂≈2.066667.</p>
<p>No sensor is perfect. The first two residuals are −0.066667 m and the third +0.066667 m. Correction does not simply force the last point to 2 m. For variances v₁,v₂,v_c and discrepancy E=d₁+d₂−c:</p>
<p>\[\begin{aligned}x_1&amp;=d_1-\frac{v_1E}{v_1+v_2+v_c}\\x_2&amp;=d_1+d_2-\frac{(v_1+v_2)E}{v_1+v_2+v_c}.\end{aligned}\]</p>
<p>The more uncertain segment receives more correction.</p>
<h3>1D correction distribution lab</h3><p>ChainGraph1D.java gives the closed-form solution for exactly two independent increments and one independent endpoint constraint, all Gaussian, with x₀=0 fixed. It is not an SE(2) solver, robust kernel or FTC integration.</p><div data-atlas-embed="code" data-atlas-id="2298" contenteditable="false"></div>
<h2>4. What loop closure adds</h2>
<p>Revisiting an area can produce a geometric relationship between nonconsecutive poses. Do not assume identity: the robot may view the place from another position or orientation. Place recognition proposes a candidate; geometric matching must determine and validate its transformation.</p>
<p>A false closure can reduce mathematical cost while deforming the physical map, because optimization tries to satisfy a false relationship. Robust kernels reduce some large residuals' influence but do not guarantee detection of a plausible wrong match. Check geometry, temporal consistency and effects across the graph.</p>
<h2>5. Optimization and visualization</h2>
<p>Rotations make 2D and 3D problems nonlinear. Solvers initialize, linearize and repeatedly update. Convergence proves neither global optimality nor map truth. Sparsity helps because factors connect few variables. Keyframe selection and history management control memory and time.</p>
<p>The included Java lab solves only a scalar special case. For real pose graphs, study GTSAM examples and validate conventions. The <a href="https://www.roboticsbook.org/applets/S64_driving_perception.html" target="_blank" rel="noopener noreferrer">Robotics Book lab</a> offers exploration and visualizations; some sections display saved results, so do not assume every selector reruns optimization.</p>
<h2>Example: a more precise endpoint measurement</h2>
<p>Keep both 1.10 m odometry increments at variance 0.01 m², but reduce endpoint variance to 0.0025 m². The 0.20 m disagreement distributes as 0.0889 m per odometry segment and 0.0222 m on the independent endpoint measurement.</p>
<p>The result is x₁≈1.0111 m and x₂≈2.0222 m. The more precise endpoint pulls the graph closer to 2.00 m. The same strong weight can deform a trajectory if the closure is incorrectly associated.</p>
<h2>What happens with a wrong closure?</h2>
<p>Two similar field corners can generate a match that is valid in format but belongs to the wrong location. Optimization treats it as evidence alongside odometry. A one-axis calculation shows the deformation and the effect of robust loss.</p>
<p>Keep two independent 1.10 m increments, each variance 0.01 m². Let t be endpoint coordinate and c the closure's proposed coordinate, in m in the same frame. For fixed t, the odometry residuals have equal weight and fixed sum, so squared cost is minimized when they are equal: the middle point is t/2. Reduced odometry has mean d=2.20 m and variance v_o=0.02 m². Closure standard deviation is σ_c, with dimensionless residual \(r=(t-c)/\sigma_c\).</p>
<p>Huber loss becomes linear beyond a dimensionless threshold δ&gt;0:</p>
<p>\[\rho_\delta(r)=\begin{cases}r^2/2,&amp;|r|\leq\delta,\\\delta|r|-\delta^2/2,&amp;|r|&gt;\delta.\end{cases}\]</p>
<p>Its derivative is r inside the threshold and δ sign(r) outside. Increasing disagreement still increases cost, but its gradient contribution is bounded. Threshold units are measurement standard deviations: changing declared confidence can change the branch for the same difference in meters.</p>
<h3>Calculate a proposed closure at 0.90 m</h3>
<p>With quadratic loss and σ_c=0.10 m, stationarity gives \((t-d)/v_o+(t-c)/\sigma_c^2=0\). For c=0.90 m, t≈1.333 m and the middle point≈0.667 m.</p>
<p>For Huber δ=1.5, the quadratic candidate lies outside the threshold. On the linear branch the closure pulls down while t remains above c, giving closure gradient +δ/σ_c:</p>
<p>\[\frac{t-d}{v_o}+\frac{\delta}{\sigma_c}=0,\qquad t=d-v_o\frac{\delta}{\sigma_c}=1.90\,\mathrm m.\]</p>
<p>Check the branch: (1.90−0.90)/0.10=10&gt;1.5. If closure instead reports 2.00 m, the quadratic solution 2.067 m has normalized residual below 1.5, so Huber and quadratic solutions coincide. This assumes one scalar closure; SE(2) uses translation and rotation residuals in the factor's convention with their covariance.</p>
<p>Robust loss reduces this false example's deformation but still shifts the endpoint 30 cm from odometry. A wrong association with small residual, or mutually supporting false relationships, may remain plausible under Huber. Geometric validation remains necessary. Replay first without the candidate, then add each separately and compare against an independent reference.</p>
<p><strong>Practice.</strong> Set σ_c=0.05 m for the 0.90 m closure: what is the Huber endpoint? What happens when δ is large enough to keep the quadratic minimum inside its threshold?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=loop-closure">Vary closure and weight in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999565">See how corrections reach the follower</a> · <a href="https://gtsam.org/doxygen/a05243.html">GTSAM Huber robust estimator</a></p>
<h2>Robot mini-lab</h2><ol><li>Reproduce the 1D solution and near-zero derivatives.</li><li>Increase closure variance: the result should approach odometry.</li><li>Inject a false closure and observe how its weight changes the result.</li><li>For SE(2), compare transforms around a square and check heading alongside XY.</li></ol>
<h2>Documentation and further study</h2><ul><li><a href="https://gtsam.org/tutorials/intro.html" target="_blank" rel="noopener noreferrer">GTSAM official factors and PoseSLAM tutorial</a></li><li><a href="https://www.roboticsbook.org/S64_driving_perception.html" target="_blank" rel="noopener noreferrer">Robotics Book: SLAM geometry</a></li><li><a href="https://www.roboticsbook.org/applets/S64_driving_perception.html" target="_blank" rel="noopener noreferrer">SLAM lab and visualizations</a></li></ul>
<h2>Read the graph</h2><div data-atlas-embed="media" data-atlas-id="349" contenteditable="false"></div>
<p>Frank Dellaert / GTSAM, Factor Graphs and GTSAM, figure 6. Circles x1–x5 are poses; f0 is the prior; black factors connect successive steps and the red factor connects x5 to x2. This is a constraint diagram rather than a physical trajectory drawn to scale. <a href="https://gtsam.org/tutorials/intro.html" target="_blank" rel="noopener noreferrer">Official source</a></p>
$english$),
  (999565, $english$
<h2>SLAM in FTC: when is it useful?</h2>
<p>What cannot the current system estimate well enough, and what new information would SLAM add? On a known map, odometry and absolute landmarks may solve the objective directly. In an unknown room, building the map becomes part of the actual problem.</p>
<h2>1. Begin with a measurable requirement</h2>
<table><thead><tr><th>Scenario</th><th>Starting point</th><th>Required evidence</th></tr></thead><tbody><tr><td>Displaced robot on a field with known landmarks</td><td>Relocalization on a known map</td><td>Correct recovery, latency and rejection of wrong observations</td></tr><tr><td>Exploring an unfamiliar room</td><td>SLAM with suitable sensors and calibration</td><td>Consistent map and localization within it</td></tr><tr><td>Moving objects on a known field</td><td>Detection and tracking</td><td>Current identities and positions without contaminating the static map</td></tr><tr><td>Off-season learning</td><td>Dataset and offline lab</td><td>Reproducible results before integration</td></tr></tbody></table>
<p>An algorithm's ability to use a sensor, computer or data transfer does not establish competition legality. Laptop and offboard examples here are research and replay exercises. Competition integration requires checking the season manual and permitted configuration.</p>
<h2>2. What information do sensors supply?</h2>
<p>A monocular camera without metric reference generally cannot fix absolute scale: a small nearby object and a larger distant one can yield the same image. Parallax helps recover structure, but scale needs additional information. Stereo, depth, known-size landmarks or an observable calibrated inertial system can provide metric information under the applicable model assumptions.</p>
<p>Low texture, reflections, moving objects, blur and nearly pure rotation can weaken estimation. More detected points do not guarantee better geometry: concentrated features or wrong matches may provide little useful information. Log quality and tracking loss alongside final coordinates.</p>
<p>ORB-SLAM3 is an external study project with visual and visual-inertial modes and dataset examples. Its repository supplies setup and calibration guidance. It is not a Java helper to paste into TeamCode. Separate computer experiments from Android/FTC integration requiring its own development and measurements.</p>
<h2>3. An offline experiment with verifiable results</h2>
<p>Record timestamps, raw odometry and IMU, images or observations, calibration, transforms, map version and configuration. Keep entire validation runs separate from tuning. Synthetic data helps expose geometry bugs and controlled outliers, but does not replace real blur and calibration errors.</p>
<p>Compare with an independent reference at synchronized times:</p>
<p>\[\operatorname{RMSE}=\sqrt{\frac1N\sum_{i=1}^N\left[(x_{\mathrm{est},i}-x_{\mathrm{ref},i})^2+(y_{\mathrm{est},i}-y_{\mathrm{ref},i})^2\right]}.\]</p>
<p>For distance errors 0.03,0.04,0 m, \(\operatorname{RMSE}=\sqrt{0.0025/3}\approx0.02887\,\mathrm m\). Odometry already used by the estimator is not independent ground truth.</p>
<p>Report alignment convention. One common rigid alignment can remove SLAM's arbitrary origin; separate pointwise adjustments hide drift. Free trajectory scaling can hide important metric-scale error. Also measure relative error between times, tracking-valid coverage and recovery time.</p>
<h2>4. Computation budget and map corrections</h2>
<p>At 100 ms processing per frame and 30 frames/s input, a 10 frames/s worker accumulates about 20 queued frames/s without backpressure. After 5 s it may have roughly 100 pending frames: a geometrically good result can describe an unusable past. Use bounded policies, capture timestamps and dropped-frame metrics.</p>
<p>Measure loop p95 and maximum, extractor, matcher and optimizer time, memory and camera impact. Optimization can abruptly correct the global frame. Separating continuous local odometry from the global map–odom transform helps control handle jumps. Do not copy a large correction directly into an active follower without a policy.</p>
<h2>5. Gradual integration and fallback</h2>
<p>In shadow mode the algorithm produces estimates and logs without changing active pose or commanding hardware. After validation, accept results only with checked session, map version, time, finite values and correction bounds. LOST is not pose=(0,0,0). Publishing an old worker result does not make it fresh.</p>
<p>Fallback can return to validated odometry or localization, reduce speed, or stop the task when uncertainty is excessive. Choose for the mechanism and route. Test reentry as well as deactivation. Review and compilation alone do not demonstrate Control Hub performance.</p>
<h2>Example: evaluating missing frames</h2>
<p>Compare two methods at the same 100 times. A supplies 99 valid estimates with RMSE 4 cm. B supplies 70 with RMSE 3 cm; its 30 missing times coincide with a low-texture area. Valid-only RMSE hides that difficult section.</p>
<p>Report error at common times, coverage per method and longest outage. For integration, compare outages with how long control can acceptably continue on local odometry.</p>
<h2>Correct the map while a follower tracks a target</h2>
<p>A loop closure changes estimated position by 18 cm while the robot moves. The wheels did not physically jump when optimization finished. Overwriting the active local-profile pose can abruptly change follower error and command. Decide which frame defines the profile and when it may be replaced.</p>
<p>Use two frames: odom is local odometry, useful for continuous short-term motion; map is the field frame subject to global correction. Write \({}^aT_b\) for the transform expressing b-coordinates in a. For robot body base:</p>
<p>\[{}^{\mathrm{map}}T_{\mathrm{base}}={}^{\mathrm{map}}T_{\mathrm{odom}}\,{}^{\mathrm{odom}}T_{\mathrm{base}}.\]</p>
<p>If the global estimator returns capture-time robot pose, multiply on the right by the inverse of odometry pose at the same time to obtain map–odom. Combine that global transform with current odometry. Using reception-time odometry instead would include motion since capture in the correction.</p>
<h3>Check the sign on one axis</h3>
<p>At a common time, odometry reports 2.20 m and the graph estimates 2.02 m in the field. The pure translation map–odom is 2.02−2.20=−0.18 m. A fixed map target at 2.60 m becomes 2.60−(−0.18)=2.78 m in odom. Estimated distance is 2.78−2.20=0.58 m, equal to 2.60−2.02 in map.</p>
<p>An acceptable already-planned local segment can finish before the next segment is recomputed using the new transform. If an absolute target or critical boundary demands immediate reevaluation, supervision can interrupt and request a new profile. Continuous odometry does not guarantee a continuous reference: transforming the fixed global target through the latest correction every iteration makes the local target jump by 18 cm here.</p>
<h3>Replay to decide whether correction is worthwhile</h3>
<ol><li>Select a repeatable loop returning near an independently measured mark. Include a route with two similar-looking areas where false association is plausible.</li><li>Record odometry, heading, captures, landmark versions, closure candidates, normalized residuals and correction publication time. Log when the follower accepts a new segment.</li><li>Where data permits, replay each raw run through odometry, fixed-map localization and graph correction in shadow mode. Compare terminal error at the mark, common-time error and coverage. Separately inspect the largest global-frame jump and local-reference change if the target is updated immediately.</li><li>Inject the pose-graph lesson's false closure in a synthetic run. Check residuals and reference error: lower internal cost can accompany a correction in the wrong direction.</li></ol>
<p><strong>Practice.</strong> If corrected global pose were 2.38 m instead of 2.02 m, where would map target 2.60 m lie in odom? Which quantity must remain continuous throughout an already fixed local segment?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999564">Derive graph correction distribution</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=loop-closure">Experiment offline with a false closure</a> · <a href="https://github.com/ros-infrastructure/rep/blob/master/rep-0105.rst">REP-105: local and global frames</a></p>
<h2>Robot mini-lab</h2><ol><li>Define baseline, success criterion and independent reference.</li><li>Run the geometry, ambiguous association and 1D graph exercises from preceding lessons.</li><li>Compare entire runs including tracking loss and false closures.</li><li>Enter shadow mode after replay; document timing, fallback and limits.</li></ol>
<h2>Documentation and further study</h2><ul><li><a href="https://github.com/UZ-SLAMLab/ORB_SLAM3" target="_blank" rel="noopener noreferrer">ORB-SLAM3: authors' project, examples and calibration</a></li><li><a href="https://github.com/ros-infrastructure/rep/blob/master/rep-0105.rst" target="_blank" rel="noopener noreferrer">ROS REP-105 map/odom conventions as an architecture principle</a></li><li><a href="https://gtsam.org/tutorials/intro.html" target="_blank" rel="noopener noreferrer">GTSAM offline study</a></li></ul>
$english$)
) as translated(id, content)
on conflict (project_id, entity_type, entity_id, field_name, language) do nothing;

with labels(kind, id, node_id, title, copy) as (values
  ('snippet', 2296, 999562, $english$Planar landmark and observation geometry$english$, $english$LandmarkGeometry.java uses meters, radians, X forward and Y left. The ideal sensor is at robot origin; handle extrinsics and capture time separately. It does not estimate covariance.$english$),
  ('snippet', 2297, 999563, $english$Conservative range–bearing association$english$, $english$LandmarkAssociation.java handles one observation with shared diagonal S and previously validated candidates. It returns an index, NONE or AMBIGUOUS. Its gap is heuristic rather than a probability; it does not implement global assignment or tracking.$english$),
  ('snippet', 2298, 999564, $english$1D correction distribution lab$english$, $english$ChainGraph1D.java gives the closed-form solution for exactly two independent increments and one independent endpoint constraint, all Gaussian, with x0=0 fixed. It is not an SE(2) solver, robust kernel or FTC integration.$english$),
  ('media', 349, 999564, $english$PoseSLAM: factor graph with loop closure$english$, $english$Frank Dellaert / GTSAM, Factor Graphs and GTSAM, figure 6. Circles x1–x5 are poses; f0 is the prior; black factors connect successive steps and the red factor connects x5 to x2. This is a constraint diagram rather than a physical trajectory drawn to scale. Source: https://gtsam.org/tutorials/intro.html$english$)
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

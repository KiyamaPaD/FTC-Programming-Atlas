-- English localization for vision gating, state-space control and identification.
begin;

do $validate_sources$
begin
  if exists (
    select 1
    from (values
      (999556, '0ce4c26462e49581237418ab6a7b423a'),
      (999557, 'd0935b55d5a005ef470234184e354a5c'),
      (999558, '96f9dee61b70f83e09db863449d015ca'),
      (999559, '0ca8555188cad14656edfd5ac93fee01'),
      (999560, '2994ab7421117e7e06e92b914cf240ac')
    ) as expected(id, hash)
    left join public.atlas_nodes n on n.project_id = 'ftc-main' and n.id = expected.id
    where md5(n.content) is distinct from expected.hash
  ) then
    raise exception 'A Romanian source in the vision and optimal control cohort has changed';
  end if;
end
$validate_sources$;

insert into public.atlas_translations
  (project_id, entity_type, entity_id, field_name, language, value, content_format)
select 'ftc-main', 'node', translated.id, 'content', 'en', translated.content, 'html'
from (values
  (999556, $english$
<h2>Vision fusion: latency, gating and Mahalanobis distance</h2>
<p>A 20 cm discrepancy can be huge for a precise estimate and plausible for one with substantial drift. Mahalanobis distance compares innovation against modeled uncertainty, including correlations. It does not replace coordinate-frame, timing or physical-limit checks.</p>
<h2>1. Innovation and normalization</h2>
<p>\(\boldsymbol{\nu}=\mathbf z-h(\mathbf x^-)\) compares observation and prediction at the same time. Under the assumed independence, its covariance is \(S=HP^-H^\mathsf T+R\). Correlated sources require an adapted model: this simple expression can otherwise overstate the available information.</p>
<p>The squared distance is \(d^2=\boldsymbol{\nu}^\mathsf T S^{-1}\boldsymbol{\nu}\). For diagonal S it reduces to \(\sum_i\nu_i^2/S_{ii}\). With ν=(0.2,0.1) m and S=diag(0.04,0.01) m², \(d^2=0.04/0.04+0.01/0.01=2\). Reducing both variances by a factor of 100 makes d²=200. The same physical difference is much more surprising under that model.</p>
<h2>2. Why correlation matters</h2>
<p>For \(S=\begin{bmatrix}4&amp;3\\3&amp;4\end{bmatrix}\,\mathrm{cm}^2\), error (2,2) cm follows the direction of greater uncertainty: \(d^2=8/7\approx1.143\). Error (2,−2) cm has the same Euclidean length but d²=8. A circular gate misses the error cloud's orientation.</p>
<p>Mahalanobis2D factors \(S=LL^\mathsf T\), solves \(L\mathbf w=\boldsymbol{\nu}\) and calculates \(d^2=\mathbf w^\mathsf T\mathbf w\), without explicitly forming the inverse. It rejects singular, nearly singular or indefinite covariance. This example handles XY only; XY-heading needs a three-dimensional system and correct angular residuals.</p>
<h3>Mahalanobis 2D with Cholesky</h3><p>Mahalanobis2D.java handles XY and symmetric S=[[sxx,sxy],[sxy,syy]] in consistent units. Invalid matrices are rejected; an infinite result cannot pass a finite threshold.</p><div data-atlas-embed="code" data-atlas-id="2291" contenteditable="false"></div>
<h2>3. Choose a threshold</h2>
<p>For calibrated Gaussian innovation and covariance, d² follows a chi-squared distribution with degrees of freedom equal to the measurement dimension. In two dimensions the 99% threshold is \(-2\ln(0.01)\approx9.21034\). This describes statistical coverage under the assumed model, rather than a 99% probability that a tag is correct.</p>
<p>Do not reuse one numerical threshold for scalar, XY and XY-heading observations without justification. Check acceptance and rejection on labeled data. Inflated R or P can admit large jumps; Q that is too small can reject valid observations after drift. Do not tune a gate simply to make every point pass.</p>
<h2>4. Latency, history and unique frames</h2>
<p>At 2 m/s, 120 ms of latency separates capture and present position by 24 cm. A statistical gate cannot recognize a timing error when supplied mismatched states. Keep timestamped odometry history, interpolate to capture time, correct there and propagate predictions back to the present.</p>
<p>Reject observations older than the history with a recorded reason. If clocks differ, use a justified conversion; do not directly subtract a Limelight timestamp from System.nanoTime. Multiple targets in one frame, or vision using the same IMU as odometry, are not automatically independent.</p>
<p>Check source and metadata, finite values, coordinate frames and units, time and deduplication, physical limits, then statistical gating. Apply an accepted update once. Recovery from large drift needs a separately validated relocalization state rather than a threshold that expands without limit.</p>
<h2>Example: a tag delayed by 120 ms</h2>
<p>At capture, odometry estimates X=1.00 m. By reception it reads 1.12 m; the camera reports capture-time X=1.02 m. Comparing with the present gives a −10 cm residual, while comparing with capture-time prediction gives +2 cm. Even the apparent correction sign reverses.</p>
<p>With innovation variance 16 cm², the scores are 6.25 and 0.25 respectively. Gate and correct at capture time, then replay motion to the present. Position history can supply the comparison; replaying a complete filter also requires the relevant inputs and covariances.</p>
<h3>Read the gate as an ellipse</h3>
<p>An XY observation passes when its innovation lies within the model's expected error region. Equal axis uncertainty and zero correlation give a circle. Positive correlation stretches an ellipse along the direction where X and Y grow together, making opposite-sign deviations harder to explain.</p>
<p>Use the 95% XY threshold \(d^2\leq-2\ln(0.05)\approx5.991\). With standard deviation 10 cm on each axis and correlation +0.8, (12,12) cm gives d²=1.6 and passes. Point (12,−12) cm gives d²=14.4 and fails despite equal distance from the origin. Reverse correlation in the simulator to rotate the ellipse and reverse the decisions.</p>
<p>Validate on a dataset kept separate from tuning. Log measurement dimension, innovation, score and an independently determined label, such as a tape-measured position or replay with injected false jumps. A 95% threshold describes anticipated coverage of a calibrated Gaussian model. Actual robot rejection depends on noise, correlation and timing accuracy.</p>
<p><strong>Practice.</strong> If both standard deviations double while innovation and correlation remain fixed, how does the score change? Why can a lower score accompany a less precise prediction?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=vision-gating">Explore the acceptance ellipse</a> · <a href="https://ftcprogrammingatlas.com/node/999502">Check a Limelight frame in order</a></p>
<h2>Robot mini-lab</h2><ol><li>Reproduce d²=2 and the correlated pair 8/7 versus 8.</li><li>Convert meters to centimeters together with S: d² must stay unchanged.</li><li>Test invalid matrices and delayed or repeated observations.</li><li>Measure false acceptance, false rejection and innovation distributions on a replay separate from tuning.</li></ol>
<h2>Documentation and further study</h2><ul><li><a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/state-space/state-space-observers.html" target="_blank" rel="noopener noreferrer">Covariance and Kalman correction</a></li><li><a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/state-space/state-space-pose-estimators.html" target="_blank" rel="noopener noreferrer">WPILib pose estimators and latency</a></li><li><a href="https://www.roboticsbook.org/" target="_blank" rel="noopener noreferrer">Robotics Book: probabilistic estimation</a></li></ul>
$english$),
  (999557, $english$
<h2>State-space control: x, A, B, C and D explained</h2>
<p>State-space models express a system's physical memory: what must be known now to predict its next step? Lift position alone is insufficient. Two lifts at the same height with opposite velocities have different futures.</p>
<h2>1. State, input and output</h2>
<p>x is the state vector, u the model's physical input and y the measured output. In continuous time:</p>
<p>\[\begin{aligned}\dot{\mathbf x}&amp;=A\mathbf x+B\mathbf u\\\mathbf y&amp;=C\mathbf x+D\mathbf u.\end{aligned}\]</p>
<p>A describes evolution without input; B describes input influence; C connects state to sensor output; D represents direct instantaneous feedthrough. An ideal position encoder selects position from x with D=0.</p>
<p>The derivative dx/dt is the state's rate of change. Moving 2 cm in one hundredth of a second gives average velocity 2 m/s. A derivative is the limit as the interval shrinks; a computer uses finite intervals and actual timestamps.</p>
<h3>Dimensions follow inputs and outputs</h3>
<p>With n states, m inputs and p outputs, a matrix has one column per incoming component and one row per resulting component.</p>
<table><thead><tr><th>Matrix and size</th><th>Maps</th></tr></thead><tbody><tr><td>A: \(n\times n\)</td><td>State to its evolution contribution</td></tr><tr><td>B: \(n\times m\)</td><td>Input to its evolution contribution</td></tr><tr><td>C: \(p\times n\)</td><td>State to output</td></tr><tr><td>D: \(p\times m\)</td><td>Input directly to output</td></tr></tbody></table>
<h2>2. Calculate an ideal lift step</h2>
<p>For state [position,velocity] and constant acceleration u during dt, \(p_{k+1}=p_k+v_k\Delta t+\tfrac12u_k\Delta t^2\) and \(v_{k+1}=v_k+u_k\Delta t\). Starting at p=0.2 m and v=0.3 m/s, with u=1 m/s² and dt=0.1 s, gives p_next=0.235 m and v_next=0.4 m/s.</p>
<p>This is a kinematic model: acceleration u is not setPower. Gravity, friction, gearing and motor dynamics determine how voltage becomes acceleration. These matrices are already discrete:</p>
<p>\[A_d=\begin{bmatrix}1&amp;\Delta t\\0&amp;1\end{bmatrix},\qquad B_d=\begin{bmatrix}\tfrac12\Delta t^2\\\Delta t\end{bmatrix}.\]</p>
<p>Using continuous A and B directly in x_next=Ax+Bu gives incorrect units and evolution.</p>
<h2>3. Flywheel and exact scalar discretization</h2>
<p>A simplified model is \(\dot\omega=a\omega+bV\), with a&lt;0. From \(V=k_V\omega+k_A\dot\omega\), obtain \(a=-k_V/k_A\) and \(b=1/k_A\), ignoring static friction here. With voltage held constant between updates:</p>
<p>\[A_d=e^{a\Delta t},\qquad B_d=b\frac{e^{a\Delta t}-1}{a}.\]</p>
<p>At a=0, the limit is \(B_d=b\Delta t\). The implementation avoids division by zero and uses expm1 for numerical accuracy. For synthetic a=−2 s⁻¹, b=10 rad/(s²·V), dt=0.1 s, A_d≈0.818731 and B_d≈0.906346 rad/(s·V). From ω=20 rad/s with V=6 V, prediction is 21.812692 rad/s.</p>
<h3>Exactly discretized scalar model</h3><p>ScalarPlant.java implements scalar zero-order hold with caller-declared units. It is a model or simulator, rather than a controller, and does not identify a or b from robot data.</p><div data-atlas-embed="code" data-atlas-id="2292" contenteditable="false"></div>
<h2>4. What does the model leave out?</h2>
<p>Observability asks whether measurements over time distinguish initial states. Successive lift positions reveal velocity, but speed alone does not reveal absolute position offset. Controllability asks whether input can influence every state direction; stabilizability requires control of unstable modes. Higher gain cannot recover an unobservable state or create missing actuator authority.</p>
<p>Flywheel rotational energy is \(E=\tfrac12J\omega^2\), with J in kg·m², ω in rad/s and E in joules. J=0.002 and ω=100 give 10 J; doubling speed gives 40 J. J=mr² describes a point mass or thin ring; a uniform disk uses J=½mr². This explains energy rather than exact projectile speed.</p>
<h2>Example: infer lift velocity from an encoder</h2>
<p>Consecutive positions are 0.20 and 0.235 m, 0.1 s apart, with known acceleration 1 m/s². Subtract the 0.005 m acceleration contribution from displacement: 0.030 m remains. Dividing by 0.1 s gives initial velocity 0.30 m/s. Velocity is observable in this ideal model.</p>
<p>Two lifts starting at different heights can have identical velocity histories. A homing sensor or another position reference supplies the missing absolute information.</p>
<h3>Two questions and two rank tests</h3>
<p>Two lifts at the same height, one rising and one falling, initially produce the same position reading. After another step their readings separate: velocity leaves evidence in position measurements.</p>
<p>With known commands subtracted, the first two outputs are \(Cx_0\) and \(CA_dx_0\). For C=[1 0] and sample period h:</p>
<p>\[\mathcal O=\begin{bmatrix}C\\CA_d\end{bmatrix}=\begin{bmatrix}1&amp;0\\1&amp;h\end{bmatrix},\qquad\det\mathcal O=h.\]</p>
<p>For h&gt;0 these equations determine initial position and velocity. With a speed sensor C=[0 1], both rows are identical: different initial positions remain indistinguishable without another reference.</p>
<p>For controllability, write \(x_2=A_d^2x_0+A_dB_du_0+B_du_1\). Columns B_d and A_dB_d describe how the two commands affect final state:</p>
<p>\[\mathcal C=[B_d\;A_dB_d]=\begin{bmatrix}h^2/2&amp;3h^2/2\\h&amp;h\end{bmatrix},\qquad\det\mathcal C=-h^3.\]</p>
<p>A nonzero determinant permits solving for two commands in the ideal unlimited-input model. From rest, with h=0.1 s, accelerations +1 then −1 m/s² leave zero final velocity and add 1 cm of height. The second command cancels velocity while displacement accumulates. Real travel limits, available acceleration and noise need separate treatment.</p>
<p><strong>Practice.</strong> Double the period with the same accelerations: what is the displacement? Which reference makes an unknown position offset observable?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=state-observability">Compare what sensors reveal</a> · <a href="https://ftcprogrammingatlas.com/node/999682">Apply rank tests to a DC motor model</a></p>
<h3>Build a state observer from encoder position</h3>
<p>Differencing noisy positions can produce oscillating velocity estimates, especially over short intervals. An observer retains position and velocity, predicts with known input and corrects from the encoder.</p>
<p>Use the lift's discrete matrices at h=0.1 s. Let x_k be actual state, \(\hat x_k\) its estimate, u_k known acceleration and y_k measured position. With C=[1 0], innovation \(r_k=y_k-C\hat x_k\) is the unexplained part of the reading:</p>
<p>\[\hat x_{k+1}=A_d\hat x_k+B_du_k+Lr_k,\qquad L=\begin{bmatrix}\ell_p\\\ell_v\end{bmatrix}.\]</p>
<p>This convention directly produces the next-step estimate from the current reading. L's first component corrects predicted position and its second estimated velocity. A +3 cm innovation with \(L=[0.7\;1.2\,\mathrm{s}^{-1}]^\mathsf T\) adds 0.021 m and 0.036 m/s.</p>
<p>Subtract observer dynamics from true lift dynamics. Known acceleration cancels. With exact modeling and noiseless measurement, error \(e_k=x_k-\hat x_k\) obeys:</p>
<p>\[e_{k+1}=(A_d-LC)e_k,\qquad A_d-LC=\begin{bmatrix}1-\ell_p&amp;h\\-\ell_v&amp;1\end{bmatrix}.\]</p>
<p>Choose poles 0.6 and 0.7 inside the unit circle. Their sum is 1.3 and product 0.42. Trace \(2-\ell_p\) gives \(\ell_p=0.7\); determinant \(1-\ell_p+h\ell_v\) gives \(\ell_v=1.2\,\mathrm{s}^{-1}\). Measurement noise n_k adds −Ln_k to the error dynamics. Faster poles remove initial error sooner, but gain selection can transmit more noise into estimated velocity.</p>
<p><strong>Practice.</strong> Repeat for poles 0.2 and 0.3. How much velocity correction now comes from the same 3 cm innovation?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=lift-observer">Compare the observer with position differences</a> · <a href="https://ftcprogrammingatlas.com/node/999696">Continue with matrix Kalman filtering</a></p>
<p><a href="https://courses.physics.illinois.edu/ece486/sp2026/documentation/handbook/lec22.html">University of Illinois: Luenberger observers and error dynamics</a></p>
<h2>Robot mini-lab</h2><ol><li>Reproduce the two numerical predictions and verify every term's units.</li><li>Compare one 100 ms ZOH step with two 50 ms steps at equal voltage.</li><li>Overlay the model on a separate log; investigate delay, friction and varying voltage.</li></ol>
<h2>Documentation and further study</h2><ul><li><a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/state-space/state-space-intro.html" target="_blank" rel="noopener noreferrer">WPILib state-space introduction</a></li><li><a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/introduction/introduction-to-feedforward.html" target="_blank" rel="noopener noreferrer">Feedforward and mechanism models</a></li><li><a href="https://underactuated.mit.edu/intro.html" target="_blank" rel="noopener noreferrer">MIT dynamic models</a></li></ul>
<h3>Physical model and prerequisites</h3><ul><li><a href="https://ftcprogrammingatlas.com/node/999682">Complete DC motor model</a></li><li><a href="https://ftcprogrammingatlas.com/node/999685">Linear transformations and eigenvalues</a></li></ul>
$english$),
  (999558, $english$
<h2>LQR: optimal control with Q and R</h2>
<p>LQR chooses feedback from an explicit tradeoff: how much do state errors matter, and how expensive is actuator effort? It is useful when the model and state estimate are credible. Its name alone does not make it a better choice than PID.</p>
<h2>1. Turn error into a cost</h2>
<p>For regulation to zero, discrete dynamics are \(\mathbf x_{k+1}=A\mathbf x_k+B\mathbf u_k\). The infinite-horizon cost is:</p>
<p>\[\sum_{k=0}^\infty\left(\mathbf x_k^\mathsf TQ_c\mathbf x_k+\mathbf u_k^\mathsf TR_c\mathbf u_k\right).\]</p>
<p>Squaring makes the cost nonnegative and penalizes large errors more strongly. A diagonal Q_c can penalize position and velocity separately; R_c penalizes effort. These are control weights, rather than Kalman noise covariances.</p>
<p>Units matter: 10 cm and 10 m are different errors. One intuitive starting point normalizes each quantity by a tolerated magnitude:</p>
<p>\[\left(\frac{e_p}{p_{\mathrm{tol}}}\right)^2+\left(\frac{e_v}{v_{\mathrm{tol}}}\right)^2+\left(\frac{u}{u_{\mathrm{tol}}}\right)^2.\]</p>
<p>Those tolerances define weights, rather than guaranteed limits.</p>
<h2>2. A complete scalar example</h2>
<p>For x_next=x+u and q=r=1, Riccati becomes \(P=1+P-P^2/(1+P)\), hence \(P^2-P-1=0\). Its positive solution is \(P=(1+\sqrt5)/2\approx1.618034\). Gain is \(K=P/(1+P)\approx0.618034\), with u=−Kx.</p>
<p>At x=2, u≈−1.236068 and x_next≈0.763932. The closed-loop factor 1−K≈0.381966 has magnitude below one. If input is limited to [−1,1], applied u becomes −1 and the next state is 1. The unconstrained optimal prediction no longer describes that step.</p>
<h3>Scalar LQR: solve Riccati offline</h3><p>ScalarLqr.java performs an educational offline scalar calculation with convergence and stability checks. It is not a general solver and does not run in the control loop or include integral action, constraints or actual nonlinear mechanism dynamics.</p><div data-atlas-embed="code" data-atlas-id="2293" contenteditable="false"></div>
<h2>3. Track a reference</h2>
<p>For a valid constant reference, define e=x−x_ref and use \(\mathbf u=\mathbf u_{\mathrm{eq}}-K\mathbf e\). The equilibrium must satisfy \(\mathbf x_{\mathrm{ref}}=A\mathbf x_{\mathrm{ref}}+B\mathbf u_{\mathrm{eq}}\). A lossy flywheel needs nonzero equilibrium voltage to maintain speed. Omitting it leaves feedback to supply the losses and can leave steady-state error.</p>
<p>For changing trajectories, reference and feedforward must match the model at each step. An integrator can compensate constant bias when explicitly added to the model with saturation handling. Basic LQR does not automatically integrate error.</p>
<h2>4. Checks before the Control Hub</h2>
<p>Calculate K offline or during controlled initialization, using the sampling period used to discretize the model. The scalar example checks \(|a-bK|&lt;1\); it does not solve a general matrix system. For a real system, inspect A−BK modes, estimator behavior, delay, signs, limits and model mismatch.</p>
<p>Large gains can amplify noise and demand unavailable voltage. Clamp actuator commands, but do not treat clamping as proof of stability. Test controller and estimator together: the ideal separation principle has assumptions that saturation and latency can violate.</p>
<h2>Where does scalar Riccati come from?</h2>
<p>At current state x, the present cost is x²+u². Assume the minimum future cost from x+u is P(x+u)². Minimize their sum:</p>
<p>\[\frac{\mathrm d}{\mathrm du}\left[x^2+u^2+P(x+u)^2\right]=2u+2P(x+u).\]</p>
<p>Setting it to zero gives u=−Px/(1+P). Substitution gives \([1+P-P^2/(1+P)]x^2\). With an infinite horizon, the optimal current cost again has coefficient P. Equating coefficients gives the Riccati equation above.</p>
<h2>Two states: why a lift needs velocity too</h2>
<p>Two lifts are equally far below the target. One rises quickly; the other has begun to fall. The first may need braking while the second needs upward acceleration. Velocity lets feedback distinguish them immediately.</p>
<p>Use an ideal continuous model: p is position relative to target in m, v velocity in m/s, and u net acceleration in m/s², assumed trackable by the actuator. On a real lift, current produces torque, transmission converts it to force, and gravity and friction alter acceleration. Assume sufficient compensation near the operating point. Convert u through an actuator model before producing voltage or duty cycle.</p>
<p>Velocity changes position and acceleration changes velocity. With \(x=(p,v)^\mathsf T\):</p>
<p>\[\dot x=Ax+Bu,\qquad A=\begin{bmatrix}0&amp;1\\0&amp;0\end{bmatrix},\qquad B=\begin{bmatrix}0\\1\end{bmatrix}.\]</p>
<p>We want p=v=0. Integrate the instantaneous penalty \(q_pp^2+q_vv^2+ru^2\) over time. Positive weights convert different units into comparable scores. Here numerical values use m, m/s and m/s²; changing units requires changing weights. Larger r makes acceleration more expensive; larger q makes the corresponding error more expensive.</p>
<h3>From future cost to instantaneous command</h3>
<p>Let V(x) be the minimum remaining cost from x. Over a short interval, total cost is the interval's penalty plus remaining cost from the resulting state. Dividing by elapsed time and taking the limit gives a condition: instantaneous penalty plus V's rate of change along motion has minimum zero.</p>
<p>Seek \(V(x)=x^\mathsf TPx\), with symmetric P. This follows the quadratic cost and linear dynamics: doubling state and every command multiplies cost by four. The chain rule gives \(\dot V=2x^\mathsf TP(Ax+Bu)\). The terms depending on u are \(ru^2+2x^\mathsf TPBu\). Differentiating gives \(2ru+2B^\mathsf TPx\), so:</p>
<p>\[u=-Kx,\qquad K=r^{-1}B^\mathsf TP.\]</p>
<p>For r&gt;0 the expression is strictly convex in u. Substitute its minimizing input. The cost condition must hold for every state, so the quadratic form's matrix is zero. With Q diagonal in the position and velocity weights:</p>
<p>\[A^\mathsf TP+PA-PBr^{-1}B^\mathsf TP+Q=0.\]</p>
<p>For this model, BᵀP selects P's last row. Write K=(k_p,k_v). The top-left equation gives \(q_p-rk_p^2=0\); the bottom-right gives \(2rk_p+q_v-rk_v^2=0\). Select the stabilizing solution with positive gains:</p>
<p>\[k_p=\sqrt{q_p/r},\qquad k_v=\sqrt{2k_p+q_v/r}.\]</p>
<p>For weights q_p=1, q_v=1 and r=100, \(k_p=0.1\,\mathrm{s}^{-2}\) and \(k_v=\sqrt{0.21}\,\mathrm{s}^{-1}\). Closed-loop motion is \(\ddot p+k_v\dot p+k_pp=0\). The poles have negative sum and positive product. Real roots are both negative; a complex conjugate pair has negative real part. A position PD with these gains, constant reference and available velocity requests exactly the same acceleration. LQR supplies a way to calculate gains from a chosen cost.</p>
<p>With multiple inputs, r becomes positive-definite R and \(K=R^{-1}B^\mathsf TP\). Standard infinite-horizon stabilizing-solution conditions include stabilizability of (A,B) and detectability of \((Q^{1/2},A)\): unstable modes must be controllable by input and visible through penalized states. Discrete design uses a discrete model and discrete Riccati equation. Sampling a continuous gain is a separate choice requiring another check of sampled-system poles.</p>
<p><strong>Practice.</strong> Calculate commands for two lifts at p=−0.37 m, one with v=0.8 m/s and the other with v=−0.8 m/s. Double all three weights: does either gain change?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=lift-braking">Try these gains near the lift limit</a> · <a href="https://ftcprogrammingatlas.com/node/999561">Compare constrained planning</a></p>
<h2>Robot mini-lab</h2><ol><li>Reproduce the golden ratio, K and the first step with and without saturation.</li><li>Simulate changes in a, b and delay before connecting an actuator.</li><li>Compare with PID plus feedforward under the same references, voltage and load.</li></ol>
<h2>Documentation and further study</h2><ul><li><a href="https://underactuated.mit.edu/lqr.html" target="_blank" rel="noopener noreferrer">MIT: LQR and Riccati derivation</a></li><li><a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/state-space/state-space-intro.html" target="_blank" rel="noopener noreferrer">WPILib: discrete models</a></li><li><a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/state-space/state-space-observers.html" target="_blank" rel="noopener noreferrer">WPILib: estimated states</a></li></ul>
<h3>Adjust the cost function</h3><ul><li><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=lqr">Scalar LQR with adjustable q and r</a></li><li><a href="https://ftcprogrammingatlas.com/node/999688">Lyapunov stability</a></li></ul>
$english$),
  (999559, $english$
<h2>MPC: model predictive control with constraints</h2>
<p>MPC resembles planning through a corridor: predict several movements, reject those that hit walls, choose a low-cost plan and execute only its first step. Measure again and replan. The prediction horizon moves forward with each iteration.</p>
<h2>1. What is optimized?</h2>
<p>From the estimated state, predict N steps and choose future inputs u₀ through u_N−1. Cost combines error, effort and possibly command changes. Constraints can bound input, state or input rate. Horizon and terminal cost affect how far the controller looks ahead.</p>
<p>Prediction is not a guaranteed future. Incorrect mass, friction or delay can cause physical violations even when the predicted trajectory is feasible. Use margins, independent protections and a validated model.</p>
<h3>Calculate a sequence's cost</h3>
<p>Let u₀,u₁,u₂ be commands and x₁,x₂,x₃ positions after those commands. Each step uses its end position:</p>
<p>\[J_{\mathrm{steps}}=\sum_{i=0}^2\left[(x_{i+1}-r)^2+0.01u_i^2\right].\]</p>
<p>Add \(4(x_3-r)^2\) at the end to emphasize terminal position. The code discards any candidate leaving the permitted interval, even if it would later return to target.</p>
<h2>2. The 27-sequence lab</h2>
<p>The ideal model is \(x_{k+1}=x_k+0.1u_k\). Position x is in m; input u is velocity in m/s, chosen from −1,0,1. A three-step horizon gives 3³=27 sequences. Workspace is [0,1] m. Enumeration finds the best of these discrete sequences, rather than optimizing over every real-valued command.</p>
<p>From x=0.2 m to target 0.5 m, [1,1,1] predicts [0.3,0.4,0.5]. Its cost is \((0.2^2+0.01)+(0.1^2+0.01)+(0^2+0.01)+4(0)^2=0.08\). Sequence [1,1,0] ends at 0.4 m and costs 0.05+0.02+0.01+0.04=0.12. All-zero commands cost 0.63. Compare all candidates, then apply only the first command.</p>
<p>At x=0.95, command +1 predicts 1.05 m and is rejected. The model omits inertia; a real lift cannot stop instantly when u becomes zero. Physical control requires at least velocity state and actuator dynamics.</p>
<h3>Educational MPC with 27 sequences and a deadline</h3><p>FiniteMpc.java enumerates an ideal position model driven by velocity. firstVelocity is not motor power. For a status other than OK, zero is not a universal fallback; the caller selects the appropriate mechanism state.</p><div data-atlas-embed="code" data-atlas-id="2294" contenteditable="false"></div>
<h2>3. Deadlines and expired solutions</h2>
<p>Status is OK, TIMEOUT or INFEASIBLE. Deadline checks occur between candidates and at the end. This is cooperative bounding rather than a hard real-time JVM guarantee. A small candidate set makes computation measurable; larger solvers have other costs. A watchdog checking only after a blocking solver cannot recover an already delayed loop.</p>
<p>Associate the solution with input session, sequence and estimate time. Before applying it, check age, departure from the original state and changed limits. A late worker must not overwrite a new session's command. firstVelocity is speed, rather than a value for motor.setPower.</p>
<h3>Handle a solver response in the owner loop</h3><ol><li>Record input estimate, timestamp and session before requesting a solve.</li><li>On return, confirm active session, permitted age and sufficiently small state change.</li><li>For OK with finite input within current limits, apply the first command through the mechanism controller. For TIMEOUT, INFEASIBLE or failed validation, enter fallback.</li></ol>
<p>The Java example solves the discrete problem and reports status. The receiving loop owns session and state validation, especially when solving on another thread.</p>
<h2>4. Fallback belongs to the controller</h2>
<p>Do not assume zero is safe after timeout or infeasibility: removing holding voltage can let a lift fall. Choose mechanism-specific limited hold, a profiled stop or dedicated protection. Test fallback and return to normal control separately.</p>
<p>Continuous optimization needs numerical solvers with checked status, tolerances and constraint violation. Do not conceal infeasibility by relaxing all limits: a physical limit does not become negotiable because a solver needs a solution.</p>
<h2>Example: replan after a disturbance</h2>
<p>From 0.20 m toward 0.50 m, [1,1,1] predicts 0.30 m after its first command. The next measurement instead reports 0.47 m. Replan from there. With [0,0,0], all three errors are 0.03 m and total cost including terminal weight is \(7(0.03)^2=0.0063\). Any nonzero input alone costs at least 0.01, so the new optimum starts at zero although the old plan's second command was +1.</p>
<h2>Feasible now: what happens after the first command?</h2>
<p>A sled can move at most 25 cm in either direction per iteration. Plan two steps that end exactly at the reference. Starting 50 cm away leaves one possible plan: move 25 cm toward it twice. After the first command, the old second command followed by zero already gives a feasible plan from the new 25 cm position. You can seek a cheaper plan while knowing one exists.</p>
<p>Let x be relative position in m and u commanded displacement in m per interval. The ideal model is \(x_{k+1}=x_k+u_k\), with \(|x_k|\leq1\), \(|u_k|\leq0.25\), two-step horizon and terminal constraint x₂=0. Here indices 0,1,2 begin at the current optimization problem.</p>
<p>The two commands must sum to −x₀, with total magnitude at most 0.50 m. Every x₀ in [−0.50,0.50] has a plan: use −x₀/2 twice, keeping the intermediate position between start and reference. This interval is exactly the feasible region. Position 0.55 m meets the chosen mechanical limits but cannot reach zero in two steps; three steps would allow it.</p>
<h3>Choose among feasible plans</h3>
<p>Use stage cost \(\ell(x_i,u_i)=x_i^2+u_i^2\) in the model's units. Position is evaluated at the <em>start</em> of each step, a different convention from the 27-sequence example. With x₁=x₀+u₀ and u₁=−x₁:</p>
<p>\[J=x_0^2+u_0^2+2(x_0+u_0)^2,\qquad\frac{\mathrm dJ}{\mathrm du_0}=2u_0+4(x_0+u_0).\]</p>
<p>The derivative vanishes at u₀=−2x₀/3; second derivative 6 makes this the unconstrained minimum. If outside the feasible interval, choose its nearest endpoint. The lab intersects the first-command bound, the u₁=−x₀−u₀ bound and the intermediate-state bound.</p>
<p>From 0.50 m, the first command remains −0.25 m. From 0.25 m, the optimum is approximately −0.167 m, leaving approximately 0.083 m. Replan again next iteration. Each plan reaches zero in two steps, while closed-loop replanning in this example reduces error by a factor of three each iteration without reaching exact zero in finite time.</p>
<h3>When the argument stops applying</h3>
<p>In the nominal model, shift the previous sequence by one place and append zero to preserve feasibility: this is recursive feasibility. But after the first command from 0.50 m, an unexpected +0.30 m displacement gives measured x=0.55 m. The old remaining command followed by zero would end at 0.30 m, and two maximum reverse commands cannot reach zero. This is a horizon-and-state limitation regardless of solver speed.</p>
<p>A real lift needs at least position and velocity instead of instantaneous displacement dynamics. It can reach an acceptable position with enough speed to leave immediately. Log measured state, predicted terminal state, status, estimate age and executed action. Infeasibility, timeout and a late result are different events.</p>
<p><strong>Practice.</strong> What is the feasible region for three steps with the same 0.25 m bound? From 0.30 m, what are the two optimal commands and the remaining displacement after the first?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=mpc-terminal">Vary the disturbance in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999688">Derive why cost can decrease with each replan</a> · <a href="https://underactuated.mit.edu/trajopt.html">MIT Underactuated Robotics: trajectory optimization and MPC</a></p>
<h2>Robot mini-lab</h2><ol><li>Reproduce costs 0.08, 0.12 and 0.63.</li><li>Test x=0.95, timeout and a state without a feasible sequence.</li><li>Measure Control Hub computation time and verify fallback with a suitable unloaded setup.</li></ol>
<h2>Documentation and further study</h2><ul><li><a href="https://underactuated.mit.edu/trajopt.html" target="_blank" rel="noopener noreferrer">MIT trajectory optimization and MPC</a></li><li><a href="https://www.mathworks.com/videos/understanding-model-predictive-control-part-1-why-use-mpc--1526484715269.html" target="_blank" rel="noopener noreferrer">MathWorks: why use MPC?</a></li></ul>
<h2>Video: intuition behind the method</h2><div data-atlas-embed="media" data-atlas-id="348" contenteditable="false"></div><p>MATLAB / MathWorks — Why Use Model Predictive Control? | Understanding MPC, Part 1. A conceptual introduction.</p>
<h3>Try receding-horizon optimization</h3><ul><li><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=mpc">Scalar MPC with adjustable horizon</a></li></ul>
$english$),
  (999560, $english$
<h2>System identification: build a model from data</h2>
<p>Identification derives a model from measurements. Apply controlled inputs, record the response and check whether the model predicts a separate run. Seek a useful approximation within a declared operating range and known limits.</p>
<h2>1. What should be measured?</h2>
<p>A common rotary feedforward model is \(V=k_S\operatorname{sgn}(\omega)+k_V\omega+k_A\alpha\). V is voltage, ω speed in rad/s and α acceleration in rad/s². k_S approximates moving friction, k_V speed-dependent losses and k_A acceleration effort. At zero speed, sign selection and starting friction need separate treatment; sign(0)=0 does not fully model stiction.</p>
<p>Convert encoder ticks with the ticks per revolution and mechanical ratio appropriate to the measured shaft. \(V\approx u_{\mathrm{applied}}V_{\mathrm{battery}}\) is an approximation. Record the command actually applied after clamping and measured battery voltage, rather than only requested input. Do not claim current measurements unless the hardware and API provide them.</p>
<h3>Identification dataset columns</h3><p>This CSV schema describes characterization data. It does not collect hardware automatically.</p><div data-atlas-embed="code" data-atlas-id="2116" contenteditable="false"></div>
<h2>2. A fit you can calculate by hand</h2>
<p>At steady state, α≈0. In one positive direction the model is V=k_S+k_Vω. Synthetic points (ω,V) are (10,0.5), (20,0.8), (30,1.1). Slope is \((1.1-0.5)/(30-10)=0.03\,\mathrm{V}/(\mathrm{rad/s})\). Intercept is \(0.5-0.03(10)=0.2\,\mathrm V\). Thus k_V=0.03 and k_S=0.2; these are synthetic calculation values.</p>
<p>Ordinary least squares gives:</p>
<p>\[\begin{aligned}k_V&amp;=\frac{\sum_i(\omega_i-\bar\omega)(V_i-\bar V)}{\sum_i(\omega_i-\bar\omega)^2}\\k_S&amp;=\bar V-k_V\bar\omega.\end{aligned}\]</p>
<p>Identical speeds give zero denominator: there is no information about slope. Repeating one point cannot repair missing excitation. Steady-state points do not identify k_A.</p>
<h3>Fit steady-state k_S and k_V</h3><p>SteadyFit.java performs OLS with an intercept for steady data in one direction, ω&gt;0. It returns [kS,kV], rather than kA. Validate data and coefficients physically before use.</p><div data-atlas-embed="code" data-atlas-id="2295" contenteditable="false"></div>
<h2>3. Dynamic data and derivatives</h2>
<p>Identifying k_A requires transients with varied acceleration. The difference \(\alpha_k\approx(\omega_k-\omega_{k-1})/\Delta t\) amplifies noise: 1 rad/s over 0.01 s becomes 100 rad/s². Filtering reduces noise but introduces lag. Align input, speed and acceleration before fitting; do not combine present input with past filtered response without modeling delay.</p>
<p>Choose input amplitudes and durations within the mechanism's limits, with accessible stopping and enough travel. A lift needs gravity treatment; an arm can need an angle-dependent term. An excellent regression on the wrong model does not automatically produce a good physical command.</p>
<h3>Build a model from two plateaus and a threshold crossing</h3>
<p>A flywheel runs steadily at 400 TPS. After a voltage step, it settles at 800 TPS. Plateaus show total speed change; the transition shows how fast it changes.</p>
<p>Suppose applied voltage increases from 2 to 4 V in positive rotation. Local gain is \(g=(800-400)/(4-2)=200\,\mathrm{TPS/V}\). Plateau differences estimate local slope. In a real log, battery sag can change voltage while duty stays constant. Record equivalent voltage after limiting and check that the step is approximately constant.</p>
<p>Assume first-order behavior between initial y₀ and final y∞, with time constant T:</p>
<p>\[y(t)=y_0+(y_\infty-y_0)(1-e^{-t/T}).\]</p>
<p>At t=T, the completed fraction is \(1-e^{-1}\approx0.6321\), giving threshold approximately 652.85 TPS. Readings are 611.05 TPS at 0.30 s and 685.40 TPS at 0.50 s. Interpolate:</p>
<p>\[\widehat T=0.30+0.20\frac{652.85-611.05}{685.40-611.05}\approx0.412\,\mathrm s.\]</p>
<p>The generating simulation uses T=0.400 s. A straight line between samples approximates a curve, causing the difference. Denser samples improve crossing estimation. Noise may trigger an early crossing; a multi-sample curve fit should then be checked against a completely separate run.</p>
<p><strong>Validate before tuning.</strong> Start a second run at 600 TPS and step from 3 to 4.5 V. The model predicts a 900 TPS plateau. At each timestamp, predict using the estimated T and subtract prediction from observation. Negative transient residuals with small plateau residuals suggest plausible gain but a predicted rise that is too fast. Acquisition delay or changed load can create a similar pattern. Check those hypotheses in new trials before attributing the cause to T.</p>
<p><strong>Practice.</strong> What threshold applies to a falling step from 800 to 400 TPS? If two runs share a plateau but have different time constants, what happens to RMSE when many steady-state samples are included?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=motor-identification">Estimate the time constant and compare residuals</a> · <a href="https://ftcprogrammingatlas.com/node/999507">Prepare a characterization log</a></p>
<p><a href="https://ctms.engin.umich.edu/CTMS/index.php?aux=Activities_DCmotorA">University of Michigan CTMS: DC motor response identification</a></p>
<h2>4. Validation and residuals</h2>
<p>Reserve entire runs for fitting and validation. Neighboring samples from one log are correlated; a random split can make testing artificially easy. Define residual \(e=y_{\mathrm{measured}}-\hat y\). Bias is mean residual; \(\operatorname{RMSE}=\sqrt{\frac1n\sum_{i=1}^ne_i^2}\) penalizes large errors. Residuals [−1,0,1] have bias zero, RMSE≈0.8165 and maximum absolute error 1. Zero bias does not imply exact prediction.</p>
<p>Plot residual against time, speed, direction and voltage. Patterns can indicate delay, nonlinear friction, heating or incorrect units. Validate at another battery level and relevant loads. Retain raw logs and their configuration.</p>
<h3>Residual computation</h3><p>ResidualStats.java calculates metrics for an already defined model with matching units and timestamps. Low training RMSE does not replace a validation run.</p><div data-atlas-embed="code" data-atlas-id="2259" contenteditable="false"></div>
<h2>Example: good fit, error on a new run</h2>
<p>On a separate run, the model predicts 0.65 V at 15 rad/s and 0.95 V at 25 rad/s. The log requires 0.75 V and 1.05 V. Both measured-minus-predicted residuals are +0.10 V: the model underestimates effort by the same amount at these two points.</p>
<p>An almost constant discrepancy suggests an insufficient constant term; a discrepancy growing with speed suggests an incorrect slope. Two points support the example's observation, but identifying a physical cause needs repeated controlled runs, including load and rotation direction.</p>
<h2>Robot mini-lab</h2><ol><li>Reproduce the synthetic fit and rejection of identical speeds.</li><li>Collect a separate validation log with documented units and timestamps.</li><li>Report bias, RMSE, maximum error and plots, alongside coefficients.</li></ol>
<h2>Documentation and further study</h2><ul><li><a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/introduction/introduction-to-feedforward.html" target="_blank" rel="noopener noreferrer">WPILib feedforward</a></li><li><a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/system-identification/introduction.html" target="_blank" rel="noopener noreferrer">WPILib identification concepts: the FRC toolchain is not a direct FTC integration</a></li></ul>
$english$)
) as translated(id, content)
on conflict (project_id, entity_type, entity_id, field_name, language) do nothing;

with labels(kind, id, node_id, title, copy) as (values
  ('snippet', 2291, 999556, $english$Mahalanobis 2D with Cholesky$english$, $english$Mahalanobis2D.java handles XY and symmetric covariance [[sxx,sxy],[sxy,syy]] in consistent units. Invalid matrices are rejected; an infinite score cannot pass a finite threshold.$english$),
  ('snippet', 2292, 999557, $english$Exactly discretized scalar model$english$, $english$ScalarPlant.java implements scalar zero-order hold with caller-declared units. It is a model or simulator, not a controller, and does not identify a or b from robot data.$english$),
  ('snippet', 2293, 999558, $english$Scalar LQR: solve Riccati offline$english$, $english$ScalarLqr.java performs an educational offline scalar calculation with convergence and stability checks. It is not a general solver and does not include integral action, constraints or actual nonlinear dynamics. Keep it outside the control loop.$english$),
  ('snippet', 2294, 999559, $english$Educational MPC: 27 sequences with a deadline$english$, $english$FiniteMpc.java enumerates 27 sequences for an ideal position model driven by velocity. firstVelocity is not motor power. For a status other than OK, zero is not a universal fallback; the caller selects the appropriate mechanism state.$english$),
  ('snippet', 2116, 999560, $english$CSV header for characterization$english$, $english$Estimated voltage is applied command multiplied by battery voltage. Keep ticks per revolution, mechanical ratio, configuration and load in the run record.$english$),
  ('snippet', 2259, 999560, $english$Residual computation$english$, $english$ResidualStats.java calculates metrics for an already defined model with matching units and timestamps. Low training RMSE does not replace a validation run.$english$),
  ('snippet', 2295, 999560, $english$Fit steady-state kS and kV$english$, $english$SteadyFit.java performs OLS with an intercept for steady data in one direction, omega > 0. It returns [kS,kV], not kA. Validate data and coefficients physically before use.$english$),
  ('media', 348, 999559, $english$Why Use Model Predictive Control? | Understanding MPC, Part 1$english$, $english$MATLAB / MathWorks conceptual introduction. It is not an FTC integration or an InfotronX robot test. Title and author were checked through YouTube oEmbed.$english$)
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

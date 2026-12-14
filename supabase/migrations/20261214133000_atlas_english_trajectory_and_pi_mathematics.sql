-- English localization for autonomous markers, trajectories, AutoTune, PI pole placement and quintic Hermite.
begin;
do $validate_sources$
begin
 if exists (
  select 1 from (values
   (999624, '90b41ae1acda4db778a851bc912b7d09'),
   (999625, 'a555d0acd1eea7fbbc066a31e320f76f'),
   (999626, 'd00399c87f714d1563a77db2521612f5'),
   (999627, '81aebd09d480f6648fea12b146593c76'),
   (999628, '3d948695430b349009777e9dbaeb888e')
  ) as expected(id,hash)
  left join public.atlas_nodes n on n.project_id='ftc-main' and n.id=expected.id
  where md5(n.content) is distinct from expected.hash
 ) then raise exception 'A Romanian source in the trajectory and PI mathematics cohort has changed';
 end if;
end
$validate_sources$;
insert into public.atlas_translations
 (project_id,entity_type,entity_id,field_name,language,value,content_format)
select 'ftc-main','node',translated.id,'content','en',translated.content,'html'
from (values
 (999624, $english$
<h2>After 12 inches or after one second?</h2>
<p>Suppose a lift must rise after the robot clears an obstacle. A one-second timer starts it too early if a slower profile reaches that obstacle only at 1.4 s. When an event depends on progress along the route, a displacement marker follows planned distance. When a mechanism needs a duration after a command, time is the appropriate quantity.</p>
<p>In Road Runner 1.0, <code>afterDisp(...)</code> specifies a displacement offset after the preceding builder element within a trajectory; <code>afterTime(...)</code> specifies a time offset. A planned marker does not confirm the robot's physical presence. If a mechanism could hit an obstacle, execution also needs an appropriate pose or sensor check.</p>
<p><strong>Exercise.</strong> On a 24 in route, the robot travels the first 6 in in 0.5 s and the next 6 in in 1 s. When does it pass 12 in, and what would a 1 s marker do? It passes at 1.5 s, so the time marker would trigger before the required position.</p>
<h3>A scheduled marker says when to request an action</h3>
<p>Starting a mechanism early can prepare it for the next stop. If it enters a collision region, also verify the physical situation. The clock and planned profile describe the scheduled crossing; localization or a sensor supplies available evidence of actual crossing.</p>
<p>Consider the checkpoint at 24 in. The illustrative profile requests 12 in/s, but motion begins after 0.40 s and actual speed is 9 in/s. Planned arrival at 18 in is \(18/12=1.50\,\mathrm{s}\). At that time, actual travel is \(9(1.50-0.40)=9.90\,\mathrm{in}\). The mechanism can receive a request at 1.50 s while its execution gate waits for distance confirmation. This model confirms 18 in at \(0.40+18/9=2.40\,\mathrm{s}\), a 0.90 s difference from scheduling.</p>
<h3>What does Road Runner 1.0.1 calculate?</h3>
<p>In <code>TrajectoryActionBuilder</code>, <code>afterDisp(ds, action)</code> anchors nonnegative ds to the displacement at the end of the last added segment. At build time, the library finds the planned profile time for that displacement plus ds and runs the action in parallel after the corresponding wait. It requires a trajectory being built. The method documentation says that an action start outside the current trajectory is clamped to its interval. Check markers especially near waits or <code>stopAndAdd</code>, which closes a trajectory.</p>
<p><code>afterTime(dt, action)</code> uses a time offset; within a trajectory being built, it adds dt to the planned time at the reference segment's end. If planned speed in the example changes to 8 in/s, the 18 in displacement marker moves to 2.25 s from that trajectory's start. A temporal marker retained at 1.50 s now corresponds to 12 in in the plan. Keep measured-position verification separate in both cases.</p>
<h3>Why can 50% of a Bézier parameter precede half-distance?</h3>
<p>Use quadratic controls 0, 6 and 24 in on one axis. Their coordinate is \(x(u)=12u+12u^2\), for geometric parameter u in [0,1]. At \(u=0.50\), x is 9 in. Half-distance is 12 in, requiring \(u^2+u=1\), hence \(u=(\sqrt5-1)/2\approx0.618\).</p>
<p>Check what a progress threshold means on a nonuniform parameterization. Pedro documentation uses parametric progress of the closest point in its end condition. For a physical landmark, check position or arc distance separately. A route returning near itself also needs active-segment context when interpreting progress.</p>
<p><strong>Exercise.</strong> At measured speed 7 in/s with the same 0.40 s delay, when does the robot reach 18 in? For the polynomial above, where is it at \(u=0.75\)?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=autonomy-checkpoint">Vary profile and delay in the simulator</a> · <a href="https://ftcprogrammingatlas.com/node/999591">Apply the gate in the checkpoint autonomous routine</a> · <a href="https://github.com/acmerobotics/road-runner/blob/v1.0.1/road-runner/actions/src/main/kotlin/com/acmerobotics/roadrunner/Actions.kt">Road Runner v1.0.1 marker implementation</a></p>
<p><a href="https://rr.brott.dev/docs/v1-0/migration/">Official Road Runner marker examples</a></p>
$english$),
 (999625, $english$
<h2>From a field drawing to autonomous motion</h2>
<p>The robot leaves a corner, goes around an obstacle and reaches a target. Along the way it must move right while facing the target. Three separate questions arise: where does its center travel, where does the chassis face, and when does it reach each point?</p>
<table><thead><tr><th>Quantity</th><th>Description</th></tr></thead><tbody>
<tr><td>Path</td><td>The center's geometric route, such as a line followed by a curve.</td></tr>
<tr><td>Heading</td><td>Chassis orientation, which can remain fixed during mecanum strafing.</td></tr>
<tr><td>Time trajectory</td><td>Desired robot position and orientation at each instant.</td></tr>
<tr><td>Follower</td><td>Compares desired motion with estimated pose and commands the chassis.</td></tr>
<tr><td>Strategy</td><td>Decides when to start a path, activate mechanisms and handle a failed arrival condition.</td></tr>
</tbody></table>
<p>Ideal constant-speed travel over 24 in at 12 in/s takes 2 s. Requiring zero starting and final speed adds acceleration/braking requirements. The geometric path stays 24 in while timing changes. Check geometry, speed and arrival rules separately.</p>
<h3>A first test with two arrows</h3>
<p>Draw one arrow for center travel and another for chassis orientation. They are perpendicular during pure strafing. While mecanum goes around an obstacle facing a target, the path tangent rotates and heading can be held or commanded independently.</p>
<p>In <a href="https://ftcprogrammingatlas.com/autonomy-lab.html">the autonomous lab</a>, move the same point using equal parameter steps or equal distance steps. Then examine curve construction in <a href="https://ftcprogrammingatlas.com/node/999620">Pedro</a> or <a href="https://ftcprogrammingatlas.com/node/999622">Road Runner</a>.</p>
<h3>The same arc with different timing</h3>
<p>Traverse a quarter-circle twice: first with fixed heading, then with the chassis turning 90° over the same arc. Center geometry can match, but faster translation in the second trial also demands faster chassis rotation.</p>
<p>Let \(L=\pi R/2\), s be distance in [0,L], and \(w=s/L\). Choose illustrative heading law \(\psi=\psi_0+\Delta\psi(3w^2-2w^3)\), with total rotation \(\Delta\psi\) in radians. This cubic has zero slope at both ends and concentrates rotation around the middle. By the chain rule:</p>
<p>\[\frac{\mathrm d\psi}{\mathrm ds}=\frac{6\Delta\psi}{L}w(1-w),\qquad \frac{\mathrm d\psi}{\mathrm dt}=v\frac{\mathrm d\psi}{\mathrm ds}.\]</p>
<p>At the midpoint, \(w(1-w)=1/4\). With \(R=12\,\mathrm{in}\) and \(\Delta\psi=\pi/2\), heading slope reaches \(0.125\,\mathrm{rad/in}\). Angular speed limit \(\Omega_{\max}=1.50\,\mathrm{rad/s}\) limits midpoint translation to \(1.50/0.125=12\,\mathrm{in/s}\), although the preceding curvature example permits 24 in/s laterally. Take the minimum applicable speed limit at each point. Fixed heading has zero derivative, so this angular-speed condition does not reduce translation, even though the path tangent still turns.</p>
<h3>Turn a speed ceiling into a profile that can brake</h3>
<p>A position-dependent ceiling alone does not ensure you can reach or leave each speed. In a scalar model with tangential acceleration magnitude limit \(A_T\), differentiating squared speed and using \(\mathrm ds/\mathrm dt=v\), for v&gt;0, gives \(\mathrm d(v^2)/\mathrm ds=2a_T\). Integrating constant tangential acceleration over \(\Delta s\):</p>
<p>\[v_{i+1}^2-v_i^2=2a_T\Delta s.\]</p>
<p>Index i labels distance samples. Sweep forward from zero initial speed, limiting the next squared speed by the current value plus \(2A_T\Delta s\) and the local ceiling. Sweep backwards from the final stop so every preceding speed can brake to the next. With constant tangential acceleration per cell, duration is distance divided by mean speed: \(\Delta t=2\Delta s/(v_i+v_{i+1})\).</p>
<p>The lab computes this approximation. Its rotation constraint uses the maximum heading slope within each cell, rather than checking endpoints alone. It models separate translation-speed, tangential/lateral acceleration and angular-speed limits. Angular acceleration, jerk and individual wheel limits would add conditions. Road Runner 1.0 exposes velocity/acceleration constraints, including angular and per-segment settings. This educational profile is a separate construction from the builder implementation.</p>
<p><strong>Exercise.</strong> At the same arc midpoint, what translation limit follows if chassis rotation is 45° instead of 90°? Raise the lateral limit and compare fixed-heading and rotating-heading cases.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=path-speed-budget">Compare durations on the same arc</a> · <a href="https://ftcprogrammingatlas.com/node/999623">Derive the lateral acceleration limit</a> · <a href="https://rr.brott.dev/docs/v1-0/guides/variable-constraints/">Road Runner 1.0 · per-segment constraints</a></p>
$english$),
 (999626, $english$
<h2>Pedro AutoTune regression: why take a logarithm?</h2>
<p>Apply constant power. Speed initially rises quickly, then approaches a plateau. If the remaining deficit halves over roughly equal time intervals, the response is approximately exponential, allowing a characteristic-time estimate from a speed log.</p>
<p>For an idealized trial starting at zero, w(t) is speed divided by constant power command, K its plateau and T the time constant in seconds. The model is \(K-w(t)=Ke^{-t/T}\). After T, approximately 37%, or 1/e, of the original deficit remains.</p>
<p>For a positive deficit, a logarithm transforms the exponential into a line using \(\ln(ab)=\ln a+\ln b\). To use a dimensionless logarithm argument, divide every deficit by the same reference speed; this shifts the intercept without changing slope.</p>
<p>\[\ln(K-w(t))=\ln K-\frac{t}{T}.\]</p>
<p>If deficit falls from 20 to 10 between 0.20 s and 0.40 s, slope is \((\ln10-\ln20)/0.20\approx-3.466\) per second and \(T=-1/m\approx0.289\,\mathrm{s}\). With real logs use multiple points and <a href="https://ftcprogrammingatlas.com/node/999629">linear regression</a>. Here the axes are time and log-deficit, whose slope describes response time. In Road Runner Forward Ramp, the axes are speed and voltage, whose slope describes voltage dependence on speed.</p>
<p>The Pedro 3.0.2 Quickstart version discussed here estimates the plateau from late samples, normalizes speed by applied power and fits T over approximately 10–80% of the estimated plateau. Near the plateau, noise strongly affects the small deficit and can make its logarithm undefined. Positive slope, a still-rising plateau or incorrect encoder signs undermine physical interpretation.</p>
<p>For braking identification, the same tuner collects initial-speed/stopping-distance pairs and fits a form \(bv+av^2\). Response identification and braking identification use different quantities and models.</p>
<h3>What if the estimated plateau is too high?</h3>
<p>Picture two rulers beside the speed graph, one ending at the true plateau and one slightly higher. Early deficits look similar; later the true deficit tends to zero while the overestimate leaves an offset. Their logarithms no longer have equal slope.</p>
<p>For true plateau K and time constant T, let the estimate be \(\widehat K=K+\varepsilon\). Measured deficit is then \(\varepsilon+Ke^{-t/T}\). Where it is positive:</p>
<p>\[\frac{\mathrm d}{\mathrm dt}\ln\!\left(\frac{\widehat K-w(t)}{w_{\mathrm{ref}}}\right)=-\frac1T\frac{Ke^{-t/T}}{\varepsilon+Ke^{-t/T}}.\]</p>
<p>Constant \(w_{\mathrm{ref}}&gt;0\) has the same units as normalized speed. With zero plateau error, the fraction is one and slope is constant. A high plateau estimate makes the fraction shrink and the log curve flatten. A low estimate steepens it before the deficit reaches zero; beyond that point the real logarithm is undefined.</p>
<p>Take K=40 and \(T=0.40\,\mathrm{s}\). At \(t=0.40\,\mathrm{s}\), true deficit is \(40/e\approx14.72\), with log slope −2.50 s⁻¹. Estimating plateau as 44 gives deficit 18.72 and local slope about −1.97 s⁻¹. Interpreting that single slope as constant would suggest about 0.51 s. The actual tuner regresses multiple points, so its estimate depends on the full accepted window.</p>
<p><code>ForesightTuner.java</code> in Quickstart Pedro 3.0.2 estimates plateau from the tail, divides speed by applied power and retains samples between 10% and 80% of estimated plateau. The lab knows the true system and lets you vary the estimate directly. On a robot, check that late speed has settled and validate the predicted response in original units on another run. A good-looking line over a short window can conceal logarithmic curvature.</p>
<h3>What do stopping-model terms mean?</h3>
<p>Ideal constant deceleration of magnitude \(A&gt;0\) from \(v_0\) to rest gives \(d=v_0^2/(2A)\). A hypothetical delay \(\Delta t\) at initial speed adds \(v_0\Delta t\). This motivates linear and quadratic terms. Tuner coefficients remain empirical: interpret them as delay and deceleration only after independently validating those assumptions.</p>
<p>For fitted \(d=0.10v_0+0.02v_0^2\), with inches and in/s, predictions are 3 in at 10 in/s and 10 in at 20 in/s. Doubling speed doubles the linear contribution and quadruples the quadratic one. Validate at held-out speeds and repeat forward/strafe trials. Measure the actual robot braking interval separately.</p>
<p><strong>Exercise.</strong> If the plateau is slightly underestimated and only nearby points are used, which way does the inferred T move? What stopping distance does the numerical model predict at 15 in/s?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=regression-plateau">Vary plateau in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999629">What Forward Ramp regression can conceal</a></p>
<p><a href="https://pedropathing.com/docs/pathing/tuning/foresight">Foresight AutoTune guide</a> · <a href="https://github.com/Pedro-Pathing/Quickstart/blob/v3.0.2/TeamCode/src/main/java/org/firstinspires/ftc/teamcode/pedro/procedures/ForesightTuner.java">Quickstart 3.0.2 ForesightTuner</a></p>
$english$),
 (999627, $english$
<h2>Choose the response before the PI gains?</h2>
<p>Under fixed voltage, flywheel speed rises and settles. Approximate a suitable operating region by \(T\dot\omega+\omega=gV\), with speed \(\omega\), voltage V, time constant T and steady-state gain g. At equilibrium \(\dot\omega=0\), so \(\omega=gV\).</p>
<p>For constant target r, provide nominal voltage r/g plus PI correction. Let \(e=r-\omega\) and integrator state z satisfy \(\dot z=e\). Substitute \(V=r/g+k_Pe+k_Iz\) and \(\omega=r-e\) into the plant:</p>
<p>\[T\dot e+(1+gk_P)e+gk_Iz=0.\]</p>
<p>Differentiate and replace \(\dot z\) with e, obtaining \(T\ddot e+(1+gk_P)\dot e+gk_Ie=0\). Try \(e(t)=e^{pt}\): differentiation preserves the exponential and multiplies it by p. Factoring it out leaves the characteristic polynomial:</p>
<p>\[Tp^2+(1+gk_P)p+gk_I=0.\]</p>
<p>Suppose the desired modes are \(e^{-2t}\) and \(e^{-4t}\), giving roots −2 and −4 per second and polynomial \(T(p+2)(p+4)\). For \(T=0.5\,\mathrm{s}\), g=2 speed units/V, matching coefficients gives \(1+2k_P=3\), \(2k_I=4\), hence \(k_P=1\), \(k_I=2\) in the model's units. This is <strong>pole placement</strong>: choose desired modes, then solve for gains. Change the roots and repeat the matching as an exercise.</p>
<p>Poles describe decay modes under model assumptions. Their weights depend on initial conditions and how reference/disturbances enter. Voltage limits, delays, sampling and ball launches can change the physical response. These are continuous PI gains commanding volts; <code>DcMotorEx.setPIDFCoefficients</code> uses FTC motor/controller conventions. Validate model and units before translating into digital code.</p>
<p><a href="https://ftcprogrammingatlas.com/node/999626">Pedro AutoTune</a> estimates a first-order time constant from the same exponential response form.</p>
<h3>Two step responses with identical poles</h3>
<p>Compare controllers with the same P and I: one sends the new target through PI alone, the other also changes feedforward. The loop poles match, but feedforward changes the initial voltage and response slope.</p>
<p>Use \(T=0.5\,\mathrm{s}\), g=2, \(k_P=1\), \(k_I=2\), starting at rest with zero integrator and reference stepping from 0 to 1 speed unit. P immediately requests 1 V; feedforward adds \(1/g=0.5\) V. From \(T\dot y=gU-y\), initial slopes are 4 speed units/s without feedforward and 6 with it.</p>
<p>After the step, reference is constant. Differentiating removes constant feedforward, allowing \(y(t)=1+A e^{-2t}+B e^{-4t}\). Determine weights from initial speed and slope:</p>
<p>\[A+B=-1,\qquad -2A-4B=\dot y(0^+).\]</p>
<table><thead><tr><th>Architecture</th><th>Initial slope</th><th>Weights</th><th>Unit-step speed</th></tr></thead><tbody>
<tr><td>PI</td><td>4</td><td>\(A=0,\ B=-1\)</td><td>\(1-e^{-4t}\)</td></tr>
<tr><td>PI and feedforward</td><td>6</td><td>\(A=1,\ B=-2\)</td><td>\(1+e^{-2t}-2e^{-4t}\)</td></tr>
</tbody></table>
<p>The first rises monotonically. For the second curve, the derivative vanishes when \(8e^{-4t}=2e^{-2t}\), at \(t=\ln(4)/2\approx0.693\) s. Then \(e^{-2t}=1/4\), \(e^{-4t}=1/16\), and speed is \(1+1/4-2/16=1.125\). Overshoot is 12.5% despite both poles being real and negative. Poles describe available modes; command architecture determines their visible contributions.</p>
<h3>The same difference through zeros</h3>
<p>For zero initial states, the Laplace transform replaces integration with 1/s. With feedforward weight w, write \(U(s)=wR(s)/g+(k_P+k_I/s)(R(s)-Y(s))\). Substitute into \((Ts+1)Y=gU\) and collect Y terms:</p>
<p>\[\frac{Y(s)}{R(s)}=\frac{(gk_P+w)s+gk_I}{Ts^2+(1+gk_P)s+gk_I}.\]</p>
<p>At w=0, normalized numerator \(4s+8=4(s+2)\) cancels the −2 mode from denominator \((s+2)(s+4)\) in the reference-to-speed channel. Internal dynamics remain second-order, and other inputs/initial states can reveal that mode. With w=1, numerator is \(6s+8\), its zero moves to −4/3 and both modes appear.</p>
<p><strong>Connect to code.</strong> If storing <code>error * dtSeconds</code>, multiply the accumulated state by <code>ki</code> to obtain volts. If storing the integral contribution itself, accumulate <code>ki * error * dtSeconds</code>. Less than 1.5 V available initially makes the feedforward example's slope of 6 unattainable. Linear simulation assumes the full requested command. Check model, limits and sampling before interpreting robot/simulation differences.</p>
<p><strong>Check.</strong> What slope, weights and overshoot result at \(w=0.5\)? What happens to cancellation if estimated g is slightly wrong?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pi-pole-placement">Compare responses with identical poles</a> · <a href="https://ftcprogrammingatlas.com/node/999495">Measure timing in a step-response log</a></p>
<p><a href="https://ctms.engin.umich.edu/CTMS/index.php?aux=Activities_DCmotorB">University of Michigan CTMS · DC motor speed PI and the zero's effect</a></p>
<h3>The same PI at two sampling periods</h3>
<p>A continuous controller responds at every instant. A sampled controller reads speed, computes a command and holds it until the next update. A change between readings leaves the previous decision active, even for an exact plant model.</p>
<p>Keep T=0.5 s, g=2, \(k_P=1\), \(k_I=2\). Work with deviations around a constant equilibrium: \(x_k\) is speed minus target, \(I_k\) integral error relative to its equilibrium value, and \(u_k\) voltage deviation. Error is \(-x_k\). Compute voltage from the old integrator, then update the integrator for the next step. This order belongs to the chosen model:</p>
<p>\[u_k=-k_Px_k+k_I I_k,\qquad I_{k+1}=I_k-hx_k.\]</p>
<p>Period h is in seconds. Under a held command, the plant exponentially approaches \(gu_k\), retaining fraction \(a=e^{-h/T}\) of its initial deviation after h. Thus \(x_{k+1}=a x_k+b u_k\), with \(b=g(1-a)\). The plant solution is exact for zero-order hold; the integral update is rectangular.</p>
<p>\[\begin{bmatrix}x_{k+1}\\I_{k+1}\end{bmatrix}=\begin{bmatrix}a-bk_P &amp; bk_I\\-h &amp; 1\end{bmatrix}\begin{bmatrix}x_k\\I_k\end{bmatrix}.\]</p>
<p>Each eigenvalue z multiplies its mode once per step, producing \(z^n\) after n steps. Require \(|z|&lt;1\) for decay of all modes. Their sum is matrix trace and product is determinant, giving polynomial \(z^2-\operatorname{tr}(M)z+\det(M)\).</p>
<table><thead><tr><th>Fixed period</th><th>Calculated poles</th><th>Model prediction</th></tr></thead><tbody>
<tr><td>20 ms</td><td>0.9591 and 0.9232</td><td>Both modes decay step by step.</td></tr>
<tr><td>750 ms</td><td>−0.1653 ± 0.9862i</td><td>Magnitude 1: persistent oscillation.</td></tr>
<tr><td>800 ms</td><td>−0.1972 ± 1.0587i</td><td>Magnitude 1.0769: growing oscillation in the linear model.</td></tr>
</tbody></table>
<p>Recover the 750 ms boundary analytically. With \(h_s\) the numerical period in seconds, \(\det(M)=a+2(1-a)(2h_s-1)=1+(1-a)(4h_s-3)\). Near this crossing the poles are complex conjugates, with product \(z\bar z=|z|^2\). The unit-circle crossing occurs at determinant 1. For h&gt;0, 1−a is positive, requiring \(h_s=3/4\).</p>
<p>A repeated 800 ms period holds an old decision too long at every step. Values \(e^{-2h}\), \(e^{-4h}\) would instead sample an already-closed continuous loop. Here the plant is discretized first and the sampled PI closes the loop separately, producing a different matrix. One isolated delayed interval changes one transition and can cause a transient; this table concerns constant periods. Analyze an isolated pause with the actual sequence of intervals.</p>
<p><strong>Exercise.</strong> Set \(k_I=0\) and consider only speed. How does its multiplier depend on h? Why do the 750/800 ms figures belong specifically to this model and update order?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pi-sampled">Open the sampled PI lab</a> · <a href="https://ftcprogrammingatlas.com/node/999551">Measure FTC loop intervals</a></p>
<p><a href="https://ctms.engin.umich.edu/CTMS/index.php?example=Introduction&amp;section=ControlDigital">University of Michigan CTMS · discrete models and zero-order hold</a></p>
<h3>Characteristic-polynomial prerequisite</h3><ul><li><a href="https://ftcprogrammingatlas.com/node/999687">Differential equations and roots</a></li></ul>
$english$),
 (999628, $english$
<h2>Six conditions for a curve</h2>
<p>Cubic Hermite interpolation fixes endpoint positions and first derivatives. Now also fix second derivatives. Write \(p(u)=a+bu+cu^2+du^3+eu^4+fu^5\). Initial conditions \(p(0)=p'(0)=p''(0)=0\) give a=b=c=0. Final conditions \(p(1)=1\), \(p'(1)=0\), \(p''(1)=0\) give:</p>
<p>\[\begin{aligned}d+e+f&amp;=1\\3d+4e+5f&amp;=0\\6d+12e+20f&amp;=0.\end{aligned}\]</p>
<p>Subtract three times the first equation from the second and six times the first from the third: \(e+2f=-3\), \(6e+14f=-6\). Hence f=6, e=−15, d=10 and \(p(u)=10u^3-15u^4+6u^5\). Choosing \(x=12u\), \(y=8p(u)\) gives an S-shaped path with horizontal endpoint tangents. Zero lateral derivative does not mean the robot stops: x′=12 there, and physical speed depends on timing.</p>
<h3>What does the builder construct?</h3>
<p>In Road Runner core 1.0.1, <code>splineTo</code> builds a polynomial of degree at most five for each of X and Y. Before arc-length reparameterization, endpoint derivative vectors are tangent directions multiplied by the straight-line endpoint distance. Endpoint second derivatives are zero. Our S-shaped example illustrates Hermite conditions without reproducing the builder's automatic tangent-magnitude choice.</p>
<p>In <code>splineToConstantHeading(new Vector2d(24, 18), Math.PI / 2)</code>, \(\pi/2\) is the arrival tangent; chassis heading stays fixed. <code>splineToLinearHeading</code> receives a final pose with heading plus a separate tangent. Decide which arrow you want to change: travel direction or chassis orientation.</p>
<p>In <a href="https://ftcprogrammingatlas.com/autonomy-lab.html">the lab</a>, select quintic Hermite and inspect endpoint tangents. <a href="https://rr.brott.dev/docs/v1-0/guides/tangents/">Official tangent guide</a> · <a href="https://github.com/acmerobotics/road-runner/blob/v1.0.1/road-runner/core/src/main/kotlin/com/acmerobotics/roadrunner/Builders.kt">Core 1.0.1 builder</a></p>
<h3>Reconstruct a quintic for arbitrary endpoint data</h3>
<p>For one coordinate, prescribe positions \(p_0,p_1\), derivatives \(d_0,d_1\) and second derivatives \(a_0,a_1\) with respect to geometric \(u\in[0,1]\). Apply the same construction separately to X and Y. Initial data leave three unknown coefficients:</p>
<p>\[p(u)=p_0+d_0u+\tfrac12a_0u^2+A u^3+B u^4+C u^5.\]</p>
<p>Extrapolating with the first three terms leaves residuals \(r_0=p_1-p_0-d_0-a_0/2\), \(r_1=d_1-d_0-a_0\), \(r_2=a_1-a_0\). The remaining terms must supply them. Evaluate value and derivatives at 1:</p>
<p>\[\begin{aligned}A+B+C&amp;=r_0,\\3A+4B+5C&amp;=r_1,\\6A+12B+20C&amp;=r_2.\end{aligned}\]</p>
<p>Elimination gives \(B+2C=r_1-3r_0\), \(6B+14C=r_2-6r_0\), then \(C=6r_0-3r_1+r_2/2\), \(B=-15r_0+7r_1-r_2\), \(A=10r_0-4r_1+r_2/2\). An 8 in lane change with zero lateral first/second derivatives at both ends has r₀=8, r₁=r₂=0 and coefficients 80, −120, 48.</p>
<h3>What changes through the turn?</h3>
<p>Keep x=12u. Compared with cubic interpolation, the quintic has zero entrance/exit curvature because x″=y″=0 there. It must still move 8 in sideways. At u=1/2, cubic lateral derivative is 12 and quintic lateral derivative is 15. The quintic uses a steeper central slope in this example. Both have zero curvature at their inflection point: tangent angle and curvature describe different properties.</p>
<p>The same quintic has six Bézier controls. For one coordinate with endpoints \(P_0,P_5\), \(P_1=P_0+d_0/5\), \(P_4=P_5-d_1/5\). Second differences satisfy \(20(P_2-2P_1+P_0)=a_0\), \(20(P_5-2P_4+P_3)=a_1\), determining the remaining controls. Factor 20 comes from differentiating degrees five and four successively.</p>
<p>Equivalence follows from the same six conditions: the difference of two qualifying polynomials has triple roots at 0 and 1, impossible for a nonzero polynomial of degree at most five.</p>
<p>Road Runner core 1.0.1 uses zero endpoint second derivatives. For (0,0) → (12,8) with horizontal tangents, straight-line distance is \(\sqrt{12^2+8^2}\approx14.42\,\mathrm{in}\), so initial derivative magnitudes in its internal parameter are 14.42. This lab fixes x′=12 to isolate lateral-coordinate effects. The builder then reparameterizes by arc length. Analyze heading and time profile separately for physical commands.</p>
<p><strong>Exercise.</strong> Set final lateral second derivative to −48 in per squared parameter unit. What exit curvature results? With horizontal direction and x′=12, what second derivative gives radius 6 in with positive sign?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=hermite-transition">Vary second derivative and physical speed</a> · <a href="https://ftcprogrammingatlas.com/node/999622">Review cubic Hermite conditions</a></p>
<p><strong>Continue:</strong> <a href="https://ftcprogrammingatlas.com/node/999621">Continuity between curves</a></p>
$english$)

) as translated(id,content)
on conflict (project_id,entity_type,entity_id,field_name,language) do nothing;
commit;

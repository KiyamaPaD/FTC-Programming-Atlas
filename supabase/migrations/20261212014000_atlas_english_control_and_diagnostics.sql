-- English localization for feedforward, robust PID, velocity, odometry, and power diagnostics.
begin;

do $validate_sources$
begin
  if exists (
    select 1
    from (values
      (999486, 'fb4a55f76d4f648e0be25141fe9be0ab'),
      (999487, 'ce48c85e7dbb991096b7a4e9cb68326e'),
      (999488, 'a4fc9a584e08d7daf04d3f3710a306c7'),
      (999489, 'a06ef62d1ed63d2b80432174da9e8c2d'),
      (999490, 'a777f379f3949097fb876ee0a71c748d')
    ) as expected(id, hash)
    left join public.atlas_nodes n on n.project_id = 'ftc-main' and n.id = expected.id
    where md5(n.content) is distinct from expected.hash
  ) then
    raise exception 'A Romanian source in the control and diagnostics cohort has changed';
  end if;
end
$validate_sources$;

insert into public.atlas_translations
  (project_id, entity_type, entity_id, field_name, language, value, content_format)
select 'ftc-main', 'node', translated.id, 'content', 'en', translated.content, 'html'
from (values
  (999486, $english$
<h2>Feedforward in FTC — kS, kV, kA, and kG</h2>

<p>Keeping a bicycle at constant speed still takes effort. Feedforward estimates the effort a known reference demands. Feedback corrects what the model misses, such as a load change, an impact, or friction that depends on wear. Here all contributions are in volts, and the total is converted to a motor command once.</p>

<h3>1. Read the formula term by term</h3>

<p>\[V_{\mathrm{FF}}=k_S\operatorname{sgn}(v_{\mathrm{ref}})+k_Vv_{\mathrm{ref}}+k_Aa_{\mathrm{ref}}+V_G.\]</p>

<p>The inputs are desired speed and acceleration. The helper takes the sign of acceleration when speed is exactly zero but a start is requested. If both are zero, its friction term is zero. This is a model convention.</p>

<table><thead><tr><th>Term</th><th>Interpretation</th><th>Unit when speed is rad/s</th></tr></thead><tbody><tr><td>kS · sign(v)</td><td>Direction-dependent friction offset</td><td>kS in V</td></tr><tr><td>kV · v</td><td>Speed demand, including back EMF</td><td>V/(rad/s)</td></tr><tr><td>kA · a</td><td>Effort to accelerate inertia</td><td>V/(rad/s²)</td></tr><tr><td>kG or kG cos θ</td><td>Gravity compensation from geometry</td><td>kG in V, θ in radians</td></tr></tbody></table>

<p>An ordinary flywheel needs no gravity term in this model. A vertical lift can use constant upward kG, while an arm needs an angle-dependent term.</p>

<h3>2. Derive the terms from a motor model</h3>

<p>Translation obeys \(F_{\mathrm{net}}=ma\), while rotation obeys \(\tau_{\mathrm{net}}=J\alpha\). Greater inertia means more torque for the same acceleration. Even when acceleration is zero, losses can require nonzero voltage. For a flywheel, \(E=\tfrac12J\omega^2\) and \(\omega=2\pi\,\mathrm{RPM}/60\). At \(J=0.002\,\mathrm{kg\,m^2}\), speeds of 100 and 200 rad/s store 10 and 40 J. A shot's energy difference \(\tfrac12J(\omega_{\mathrm{before}}^2-\omega_{\mathrm{after}}^2)\) need not all reach the piece. Instantaneous mechanical power is \(P=\tau\omega\), and \(\Delta E/\Delta t\) is average net power entering rotational energy. Electrical power also includes losses.</p>

<p>For quantities referred to one shaft, torque constant \(k_t\), viscous drag \(b\), and Coulomb friction magnitude \(\tau_c\), the moving-shaft model is
\[
k_t I=J\alpha+b\omega+\tau_c\operatorname{sgn}(\omega).
\]
With resistance \(R\) and back-EMF coefficient \(k_e\), neglect inductance only when \(L\,\mathrm dI/\mathrm dt\) is small at the time scale of interest. Substitute current into \(U\approx RI+k_e\omega\):
\[
\begin{aligned}
U&amp;=\underbrace{\frac{R\tau_c}{k_t}}_{k_S}\operatorname{sgn}(\omega)
 +\underbrace{\left(\frac{Rb}{k_t}+k_e\right)}_{k_V}\omega\\
 &amp;\phantom{{}=}+\underbrace{\frac{RJ}{k_t}}_{k_A}\alpha .
\end{aligned}
\]
The fitted intercept can absorb additional model or driver losses. Static friction at rest can balance a range of torques. With \(R=0.5\,\Omega\), \(k_t=0.1\,\mathrm{N\,m/A}\), \(J=0.002\,\mathrm{kg\,m^2}\), \(b=0.002\) in N·m per rad/s, \(k_e=0.10\) in V per rad/s, and \(\tau_c=0.04\,\mathrm{N\,m}\), the coefficients are 0.20 V, 0.110 V per rad/s, and 0.010 V per rad/s². At 100 rad/s and 50 rad/s², torque is 0.34 N·m, current is 3.4 A, and voltage is 11.70 V. Verify the result after doubling inertia. Which term matters at steady speed?</p>

<h3>3. From a reference to volts and motor power</h3>

<p>Use illustrative \(k_S=0.4\) V, \(k_V=0.004\) V/(ticks/s), \(k_A=0.001\) V/(ticks/s²), target 1500 ticks/s, and acceleration 200 ticks/s². The terms add to 6.6 V. Add 0.6 V of feedback for 7.2 V total. Approximate the required command by 7.2/12 = 0.60 at 12 V and about 0.514 at 14 V. A request of 13 V at 12 V bus voltage saturates. This PWM model ignores driver losses and does not measure winding voltage.</p>

<p>A reference duty can be translated to volts with \(U_{\mathrm{req}}=u_{\mathrm{ref}}V_{\mathrm{ref}}\). Then:
\[
u_{\mathrm{raw}}=u_{\mathrm{ref}}\frac{V_{\mathrm{ref}}}{V_{\mathrm{bus}}}
=\frac{U_{\mathrm{req}}}{V_{\mathrm{bus}}}.
\]
Use one of these equivalent conversions. Applying both would turn 0.72 into 0.864 at 10 V, delivering a modeled 8.64 V instead of 7.2 V.</p>

<table><thead><tr><th>Bus</th><th>6 V FF + 1.2 V feedback</th><th>6 V FF + 0.10 duty feedback</th><th>Fixed 0.60 duty</th></tr></thead><tbody><tr><td>10 V</td><td>0.720 → 7.20 V</td><td>0.700 → 7.00 V</td><td>0.600 → 6.00 V</td></tr><tr><td>12 V</td><td>0.600 → 7.20 V</td><td>0.600 → 7.20 V</td><td>0.600 → 7.20 V</td></tr><tr><td>14 V</td><td>0.514 → 7.20 V</td><td>0.529 → 7.40 V</td><td>0.600 → 8.40 V</td></tr></tbody></table>

<p>At 10 V a duty limit of 0.65 delivers about 6.50 V, so a voltage-based integrator receives an applied-minus-requested difference of −0.70 V. Sum FF and feedback in matching units. Log requested volts, measured bus voltage, duty before and after all limits, and the resulting modeled voltage. Use the appropriate directional limit. <strong>Practice:</strong> compute the three cases at 11 V and a maximum duty of 0.60.</p>

<h3>4. Arm gravity and lift gravity</h3>

<p>With joint angle measured from horizontal and positive lifting direction, the horizontal moment arm leads to \(V_G=k_G\cos\theta\). The contribution is maximum at 0°, zero at 90° in the ideal model, and reverses at 180°. A vertical zero changes the trigonometric form and sign convention. At 60° with kG = 1.2 V, the contribution is 0.6 V. Use radians and the joint angle after gearing. The helper uses the measured joint angle. Document the choice if a tracking model uses reference angle instead.</p>

<h3>5. Identify gains from data</h3>

<p>Hold several speeds with matched direction and load. At steady speed, fit \(V\approx k_S\operatorname{sgn}(v)+k_Vv\). To estimate kA, collect dynamic data with usable acceleration estimates. Mark invalid and saturated samples. Record the actual applied command. Validate on new samples and add feedback for the remaining error.</p>

<h3>Java examples</h3>

<h3>Simple motor feedforward</h3>

<div data-atlas-embed="code" data-atlas-id="1974" contenteditable="false"></div>

<h3>Arm gravity feedforward</h3>

<div data-atlas-embed="code" data-atlas-id="1975" contenteditable="false"></div>

<h3>Velocity feedforward</h3>

<div data-atlas-embed="code" data-atlas-id="2124" contenteditable="false"></div>

<h3>Feedforward plus feedback</h3>

<div data-atlas-embed="code" data-atlas-id="2125" contenteditable="false"></div>

<h3>PID plus feedforward</h3>

<div data-atlas-embed="code" data-atlas-id="1976" contenteditable="false"></div>

<h3>Check your understanding</h3>

<p>What remains at zero acceleration? Why can a lift need effort at its target? How do you convert 3000 RPM to rad/s? How does a saturated command reach anti-windup?</p>

<p><a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/controllers/feedforward.html" target="_blank" rel="noopener noreferrer">WPILib feedforward concepts</a> · <a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/introduction/introduction-to-feedforward.html" target="_blank" rel="noopener noreferrer">DC motor model</a> · <a href="https://ftcprogrammingatlas.com/node/999487" target="_blank" rel="noopener noreferrer">Anti-windup and filtered D</a> · <a href="https://ftcprogrammingatlas.com/node/999519" target="_blank" rel="noopener noreferrer">Motion profiles</a>.</p>

<h2>Variable feedforward across speeds</h2>

<p>A linear model already changes voltage with speed. Add another slope or a table only if steady-state residuals show a repeatable region-specific error. Plots of voltage against settled speed and speed against time answer different questions.</p>

<h3>1. Build a holding curve in Desmos</h3>

<p>Log settled speed, applied duty, and battery voltage in the same direction and under the same load. In a direct duty test, duty × bus voltage estimates average applied voltage. A setVelocity target gives no direct voltage measurement. Characterize distinct loads or gravity cases separately.</p>

<table><thead><tr><th>Settled speed (ticks/s)</th><th>Holding volts</th></tr></thead><tbody><tr><td>400</td><td>2.8</td></tr><tr><td>600</td><td>3.8</td></tr><tr><td>800</td><td>4.8</td></tr><tr><td>1000</td><td>6.2</td></tr><tr><td>1200</td><td>7.6</td></tr></tbody></table>

<p>In <a href="https://www.desmos.com/calculator" target="_blank" rel="noopener noreferrer">Desmos Graphing Calculator</a>, add a table, fit y_1 ~ b + m x_1, and inspect residuals. Two lines through 800 TPS have slopes 0.005 and 0.007 V/TPS and meet at 4.8 V. From 400 to 800 use \(2.8+0.005(v-400)\). Above 800 through 1200 use \(4.8+0.007(v-800)\). At 900 this gives 5.5 V rather than 5.3 V from extrapolating the first slope. Test both with independent samples at 500, 900, and 1100. Keep the simpler fit when differences are not repeatable.</p>

<p>Between calibration pairs use \(V=V_0+(V_1-V_0)(v-v_0)/(v_1-v_0)\). Define the valid domain, zero, start, reverse, and load-mode transitions. Avoid extrapolating into an unmeasured region.</p>

<h3>2. Diagnose target changes separately</h3>

<p>A 400 → 1000 TPS jump in 20 ms implies 30,000 ticks/s². An illustrative 1200 ticks/s² ramp reaches it in 0.5 s. With kA = 0.0002 V/(ticks/s²), the two acceleration terms are 6 V and 0.24 V. Use acceleration from the reference profile. Combine holding voltage, kA times reference acceleration, and feedback. A holding curve already includes calibrated friction. Check braking or coasting when the target comes down.</p>

<table><thead><tr><th>Log observation</th><th>Check first</th></tr></thead><tbody><tr><td>Settled speed remains low</td><td>Holding curve, actuator headroom, and steady feedback contribution.</td></tr><tr><td>Slow rise eventually reaches target</td><td>Profile, requested acceleration, kA, and saturation.</td></tr><tr><td>Overshoot or undershoot after a large jump</td><td>Applied command, I, and when reference acceleration returns to zero.</td></tr></tbody></table>

<p>Record time, final target, profiled speed and acceleration, measured speed, holding and feedback voltage, requested and applied voltage, and bus voltage. Compare models under the same feedback and profile. Compare transition error, recovery time, and time in saturation before adding a new holding slope.</p>

<p><a href="https://docs.wpilib.org/en/latest/docs/software/advanced-controls/system-identification/introduction.html" target="_blank" rel="noopener noreferrer">WPILib motor identification</a> · <a href="https://help.desmos.com/hc/en-us/articles/4406972958733-Regressions" target="_blank" rel="noopener noreferrer">Desmos regression</a> · <a href="https://ftcprogrammingatlas.com/node/999482" target="_blank" rel="noopener noreferrer">PID and feedback</a> · <a href="https://ftcprogrammingatlas.com/node/999487" target="_blank" rel="noopener noreferrer">Saturation and anti-windup</a> · <a href="https://ftcprogrammingatlas.com/node/999488" target="_blank" rel="noopener noreferrer">FTC Motor Velocity</a> · <a href="https://ftcprogrammingatlas.com/node/999519" target="_blank" rel="noopener noreferrer">Motion Profiles</a>.</p>

<h2>Lab: one feedforward for several speeds</h2>

<p>With kS = 2 V and kV = 0.004 V/TPS, positive references of 1000 and 1500 TPS call for 6 and 8 V. Interpolating 7.2 V at 1300 TPS and 8.6 V at 1500 TPS gives 7.9 V at 1400, while the original line gives 7.6 V. Separate steady tracking error from transient overshoot and undershoot. Compare both models with the same profiled target and unchanged gains, and log FF, feedback, limited output, velocity, and battery voltage.</p>

<h3>From formula to test</h3>

<p><a href="https://ftcprogrammingatlas.com/node/999682">Electrical and mechanical motor model</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=formulas&amp;entry=feedforward">Feedforward derivation</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=voltage-comp">Compensation lab</a>.</p>
$english$),
  (999487, $english$
<h2>Robust PID — Saturation, Anti-Windup, and Derivative Filtering</h2>

<p>A controller that works in a simple test can behave differently under impact, battery sag, or limited actuator output. Learn to measure those limits and handle stale or noisy feedback. Begin with PID and feedforward.</p>

<h2>Learning goals</h2>

<p>Identify saturation, explain windup, compare integration policies, and filter derivative measurements with measurable timing.</p>

<h2>Prerequisites</h2>

<p>PID feedback and voltage-based feedforward.</p>

<h2>1. Saturation</h2>

<p>A raw request of 1.35 can become an applied command of 1.0. Log both values to distinguish an unavailable actuator command from insufficient controller gain.</p>

<h2>2. Integral windup</h2>

<p>Accumulation can keep pushing into a limit. When the mechanism recovers, the stored integral can continue pushing and produce overshoot or slow settling.</p>

<h2>3. Conditional integration</h2>

<p>Reject an increment that pushes farther into saturation. Allow it when it helps the command leave the limit.</p>

<h2>4. Back-calculation</h2>

<p>Use the difference between applied and raw outputs to adjust integral memory. If an actuator receives less than requested, this correction can reduce accumulated output.</p>

<h2>5. Derivative on measurement</h2>

<p>A setpoint jump changes error immediately, even at constant measured speed. Using \(D_{\mathrm{raw}}=-\mathrm dy/\mathrm dt\) avoids that direct kick.</p>

<h2>6. Filter the derivative or the full measurement</h2>

<p>A 4 TPS difference across 20 ms is 200 TPS/s. Applying a filter only on D keeps P and I based on raw samples. Filtering before the whole controller also changes P and I.</p>

<table><thead><tr><th>What is filtered</th><th>P and I error after reading 980 TPS against 1000</th><th>D slope, α = 0.5</th></tr></thead><tbody><tr><td>Derivative only</td><td>20 TPS</td><td>+500 TPS/s</td></tr><tr><td>Full measurement</td><td>10 TPS from filtered 990</td><td>+500 TPS/s</td></tr></tbody></table>

<p>With Kp = 0.001 duty/TPS, P is 0.020 or 0.010. With Ki = 0.01 duty/tick and 20 ms, I increments by 0.004 or 0.002. If the next speed still reads 980, the signed slope becomes +250 TPS/s for both. At fixed dt and α, with compatible initial conditions, differencing filtered samples equals filtering their difference. Variable timing changes the coefficients and divisors.</p>

<p>Use fresh sample timestamps. A 1000 TPS reading at 0 ms, the same cached sample at 10 ms, and 1020 TPS at 20 ms imply −1000 TPS/s. Differentiating each loop sees zero then −2000 TPS/s. Two fresh samples can have the same value. MeasurementDerivative takes the actual sample dt and returns an unscaled filtered negative slope. The caller chooses freshness, expiration, and fault behavior. <strong>Practice:</strong> redo the example with α = 0.25. What log fields can reveal a reused sample? <a href="https://ftcprogrammingatlas.com/node/999695">Derive the low-pass filter and its time constant</a>.</p>

<h2>Terms</h2>

<table><thead><tr><th>Term</th><th>Meaning</th></tr></thead><tbody><tr><td>Saturation</td><td>The actuator cannot apply the raw request.</td></tr><tr><td>Windup</td><td>Integral accumulation while the output is limited.</td></tr><tr><td>Conditional integration</td><td>Reject integration that pushes farther into a limit.</td></tr><tr><td>Back-calculation</td><td>Use applied minus raw output to adjust I.</td></tr><tr><td>Derivative kick</td><td>D impulse from a setpoint change.</td></tr><tr><td>Low-pass</td><td>Attenuates fast variation, with lag.</td></tr></tbody></table>

<h2>Worked example</h2>

<p>With 1.30 requested and 1.00 applied, applied minus raw is −0.30. When Ki is zero and no I state exists, there is no integral to unwind.</p>

<h2>Practical example</h2>

<div data-atlas-embed="code" data-atlas-id="2126"></div>

<h2>Extension</h2>

<div data-atlas-embed="code" data-atlas-id="2127"></div>

<h2>Diagnostic guide</h2>

<table><thead><tr><th>Symptom</th><th>Check</th><th>Action</th></tr></thead><tbody><tr><td>Overshoot after spin-up</td><td>I, raw output, and saturation</td><td>Compare integration policies.</td></tr><tr><td>D spike at target change</td><td>Target and D timestamps</td><td>Try D on measurement or setpoint weighting.</td></tr><tr><td>Output chatters at steady speed</td><td>Raw reading, derivative, dt</td><td>Check encoder, filter D, or lower Kd.</td></tr><tr><td>Anti-windup does nothing</td><td>Ki and actual limiting</td><td>Use only when the mechanism needs it.</td></tr></tbody></table>

<h3>Related lesson</h3>

<p><a href="https://ftcprogrammingatlas.com/node/999627">Pole placement for velocity PI gains</a>.</p>

<h2>Mini-lab</h2>

<p>Log P, I, D, FF, raw output, and applied output. Compare short controlled saturation and recovery across policies. Isolate a setpoint jump and check whether D spikes before the measurement changes. Document filtering delay.</p>

<h2>When a simpler controller is enough</h2>

<p>P plus FF may meet the requirement. An I-free controller needs no anti-windup. A filter does not repair sensor glitches or stale readings.</p>

<h2>Keep these observations</h2>

<p>Use matching units for raw and applied output. Measure error, lag, and sample timing. Check what the integrator actually stores.</p>

<h2>Further reading</h2>

<p><a href="https://gm0.org/en/latest/docs/software/concepts/control-loops.html">Game Manual 0 — Control Loops</a> · <a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/controllers/pidcontroller.html">WPILib — PID Controller</a>.</p>

<h2>Review</h2>

<p>Treat saturation and sensor uncertainty as parts of the controller. Select each correction for an observed failure.</p>

<h2>Check your understanding</h2>

<p>Why does applied minus raw help unwind I? How can D spike without motion? Why might stronger filtering delay READY?</p>

<h2>Practical exercise</h2>

<p>Compare the same step test with Ki active, with and without conditional integration. Measure overshoot and settling time.</p>

<h2>From the formula to a limited actuator</h2>

<p>The raw and applied commands must share units. A clamp, bus voltage, derating, or slew limit may create a difference. Account for the limit that actually binds.</p>

<p>For conditional integration, propose \(\Delta I=K_i e\Delta t\), \(I_{\mathrm{new}}=I+\Delta I\), and \(u_{\mathrm{new}}=\mathrm{FF}+P+D+I_{\mathrm{new}}\). Reject positive \(\Delta I\) at the upper limit and negative \(\Delta I\) at the lower limit if the candidate exceeds that bound. If other terms sum to 0.90, I is 0.08, and the increment is 0.05, reject 1.03 and apply 0.98. A downstream cut to 0.40 must be communicated separately.</p>

<p>Back-calculation uses \(I_{k+1}=I+[K_i e+K_b(u_{\mathrm{applied}}-u_{\mathrm{raw}})]\Delta t\). Here I is already an output contribution and Kb is in inverse seconds. With I = 0.40, Ki·e = 0.20/s, Kb = 2/s, raw 1.30, applied 1.00, and dt = 0.02 s, the change is −0.008 and I becomes 0.392. This Euler example rejects Kb·dt above 1.</p>

<p>Use \(D_{\mathrm{raw}}=-(y_k-y_{k-1})/\Delta t\). A target jump of 100 ticks over 20 ms would add 5000 ticks/s to derivative on error even at constant measurement. A filter uses \(\alpha=\Delta t/(\tau+\Delta t)\) and \(D_{f,k}=\alpha D_{\mathrm{raw}}+(1-\alpha)D_{f,k-1}\). With τ = 0.06 s, dt = 0.02 s, and a raw slope of −100 from zero, α = 0.25 and the filtered value is −25. Multiply by Kd once.</p>

<p>The first sample has no prior slope. Reset state on STOP, NaN, or a large gap and follow the subsystem's fault policy. Explicitly choose how setpoint changes affect retained I and READY. In the passive demo, test a setpoint jump at fixed measurement, NaN, and a 0.5 s gap.</p>

<h2>Conditional integration anti-windup</h2>

<div data-atlas-embed="code" data-atlas-id="1977" contenteditable="false"></div>

<h2>Derivative on measurement with low-pass filtering</h2>

<div data-atlas-embed="code" data-atlas-id="1978" contenteditable="false"></div>

<h2>Tolerance and settling time</h2>

<div data-atlas-embed="code" data-atlas-id="1979" contenteditable="false"></div>

<h2>Back-calculation anti-windup — integral contribution</h2>

<div data-atlas-embed="code" data-atlas-id="2081" contenteditable="false"></div>

<h2>PI removes offset but can overshoot at high Ki</h2>

<div data-atlas-embed="media" data-atlas-id="337" contenteditable="false"></div>

<p>The WPILib illustration shows offset reduction and possible overshoot. Confirm windup from I, raw command, and applied output. <a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/introduction/introduction-to-pid.html" target="_blank" rel="noopener noreferrer">Image and explanation</a>.</p>

<h3>Variable feedforward connection</h3>

<p>Compare the settled holding curve and the transition log before changing gains. <a href="https://ftcprogrammingatlas.com/node/999486" target="_blank" rel="noopener noreferrer">Variable feedforward lab</a>.</p>

<h2>Same motor and load, two integrators</h2>

<p>With a one-direction actuator, a raw 1.18 clips to 1.0. Check load and power before increasing gains.</p>

<div data-atlas-embed="media" data-atlas-id="380" contenteditable="false"></div>

<p>Both curves reach about 951 TPS under load from 1 to 3 s. After release, unconditional integration peaks at 1576 TPS (31.4% above 1200) and conditional integration at 1243 TPS (3.6%). The 20 ms simulation uses \(\tau=0.45\) s, equilibrium \(1800u-L\), \(L=850\) TPS during the load, \(F=2/3\), \(K_P=0.0013\), and \(K_I=0.002\). This is a model, so record saturation time when repeating on hardware.</p>

<h3>Three integral policies at the same control update</h3>

<p>Other terms total 0.85 and I is 0.20. The request is 1.05, applied is 1.00, and an error of +100 TPS over 20 ms at Ki = 0.01 duty/tick proposes +0.02.</p>

<table><thead><tr><th>Policy</th><th>Next I</th><th>Reason</th></tr></thead><tbody><tr><td>Integral limit 0.25</td><td>0.220</td><td>The increment fits the I limit.</td></tr><tr><td>Conditional integration</td><td>0.200</td><td>The increment worsens output saturation.</td></tr><tr><td>Back-calculation, Kaw = 30/s</td><td>0.190</td><td>Correction is −0.03, plus the proposed +0.02.</td></tr></tbody></table>

<p>All three apply 1.00 at the current step. With the other terms falling to 0.75, the next raw commands are 0.970, 0.950, and 0.940. Recalculate for −100 TPS.</p>

<h3>Compare all three policies</h3>

<p><a href="https://ftcprogrammingatlas.com/node/999691">Integral limiting</a> · <a href="https://ftcprogrammingatlas.com/node/999692">Conditional integration</a> · <a href="https://ftcprogrammingatlas.com/node/999690">Back-calculation</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pid">Shared simulator</a>.</p>
$english$),
  (999488, $english$
<h2>FTC Motor Velocity — setVelocity(), REV PIDF, and Custom Control</h2>

<p>A normalized command and a speed setpoint are different. The motor mode determines what setPower() does, and the hub or TeamCode needs clear ownership of the velocity loop.</p>

<h2>Learning goals</h2>

<p>Compare open-loop power with closed-loop velocity, convert ticks/s and RPM, and choose one controller. Keep REV coefficients separate from custom feedforward.</p>

<h2>Prerequisites</h2>

<p>FTC encoders and basic PID feedback.</p>

<h2>1. setPower()</h2>

<p>This method accepts a normalized command interpreted by the active RunMode. Measured speed can still depend on voltage, load, and mechanical condition.</p>

<h2>2. setVelocity()</h2>

<p>The single-argument overload requests encoder ticks per second. The hub uses feedback to track speed in its velocity mode. Check the configured motor type and units.</p>

<h2>3. RUN_USING_ENCODER</h2>

<p>This mode regulates speed. RUN_TO_POSITION instead uses a position target. Confirm behavior on your SDK and firmware.</p>

<h2>4. REV PIDF and TeamCode control</h2>

<p>The built-in loop runs close to the hardware. A custom controller gives more control over timing, logs, anti-windup, and feedforward. Avoid having both correct the same actuator unintentionally.</p>

<h2>5. Velocity on a dual shooter</h2>

<p>Log the two velocities and errors separately. A mean at target can hide one motor at +100 TPS error and the other at −100.</p>

<h2>Terms and units</h2>

<table><thead><tr><th>Term</th><th>Meaning</th></tr></thead><tbody><tr><td>Ticks/s</td><td>Encoder counts per second.</td></tr><tr><td>RPM</td><td>Revolutions per minute at a defined shaft.</td></tr><tr><td>RunMode</td><td>Motor command behavior in the SDK.</td></tr><tr><td>REV PIDF</td><td>Coefficients for the hub controller.</td></tr><tr><td>Custom controller</td><td>Feedback computed and applied from TeamCode.</td></tr></tbody></table>

<h2>Worked example</h2>

<p>At 1344.25 ticks/s and 537.7 counts per turn of the identified shaft, speed is \(60\cdot1344.25/537.7=150\) RPM. An additional 2:1 reduction gives 75 RPM at its output.</p>

<h2>Practical example</h2>

<div data-atlas-embed="code" data-atlas-id="2128"></div>

<h2>Conversion helper</h2>

<div data-atlas-embed="code" data-atlas-id="2129"></div>

<h2>Diagnostic guide</h2>

<table><thead><tr><th>Symptom</th><th>What to check</th><th>Action</th></tr></thead><tbody><tr><td>Speed stays below target</td><td>Target, measured speed, current, voltage, and saturation</td><td>Check load and headroom before gains.</td></tr><tr><td>Implausible RPM</td><td>Counts for one physical revolution and reference shaft</td><td>Verify counts/rev and gear ratio.</td></tr><tr><td>Controllers appear to fight</td><td>RunMode and calls writing output</td><td>Assign one owner.</td></tr><tr><td>Good average but poor shooting</td><td>Velocities A and B</td><td>Diagnose and tune each independently.</td></tr></tbody></table>

<h2>Mini-lab</h2>

<p>Verify sign and counts per revolution on a supported setup. Run three velocity targets and log target, measured speed, battery voltage, and current. Compare with a RUN_WITHOUT_ENCODER power baseline. Use an A/B/A comparison for a coefficient change and hold other factors constant.</p>

<h2>When power control is enough</h2>

<p>A simple intake may need only power. Use a custom velocity loop for a clear requirement and valid measurements.</p>

<h2>Record the contract</h2>

<p>Write down RunMode, method overload, encoder units, gear ratio, and both velocities on a dual mechanism.</p>

<h2>Flywheel tuning video</h2>

<div data-atlas-embed="media" data-atlas-id="304"></div>

<p>Compare the video's tests under matched conditions before reusing any coefficients.</p>

<h2>Further reading</h2>

<p><a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-motor-modes/tech-tip-motor-modes.html">FIRST — Motor Modes</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/pidf_coefficients/pidf-coefficients.html">FTC PIDF coefficients</a> · <a href="https://gm0.org/en/latest/docs/software/tutorials/encoders.html">Game Manual 0 — Encoders</a>.</p>

<h2>Review</h2>

<p>The velocity loop needs an encoder. TeamCode owns timing, limits, and logging when it closes the loop itself.</p>

<h2>Check your understanding</h2>

<p>What does the common getVelocity() overload report? Why does a gear ratio change your RPM interpretation without changing the measured count rate? What indicates two writers?</p>

<h2>Practical exercise</h2>

<p>Compare setVelocity with a manually chosen power in RUN_WITHOUT_ENCODER, keeping load and battery conditions comparable. Check voltage under load.</p>

<h2>The FTC contract: mode also changes setPower()</h2>

<p>In the documented Lynx Java reference, RUN_WITHOUT_ENCODER sends direct normalized power and can still read the encoder. RUN_USING_ENCODER scales setPower by the configured motor speed and sends a velocity request. RUN_TO_POSITION uses the target position and a speed or power limit. The reset mode is not a normal drive mode.</p>

<p>In that implementation, setVelocity(ticks/s) moves RUN_WITHOUT_ENCODER or STOP_AND_RESET_ENCODER to RUN_USING_ENCODER, but leaves an existing RUN_TO_POSITION mode. Choose your mode explicitly in INIT. Use \(\mathrm{RPM}=60v_{\mathrm{ticks/s}}/\mathrm{CPR}\) for the CPR reference shaft. Divide by added input turns per output turn, and never apply a gearbox ratio already included in CPR. The AngleUnit overload also depends on the configured motor. Record mode, overload, units, and gear ratio together.</p>

<p>Read REV coefficients and their algorithm. A custom model in volts cannot be copied into the REV F field. For custom control, combine feedback and FF in matching units and use normalised power in RUN_WITHOUT_ENCODER. For built-in control, document the REV coefficients and send a speed target.</p>

<p>For temporary coefficient experiments, save the original RunMode and complete PIDFCoefficients, including algorithm. After commanding stop and checking actual motion, restore coefficients for RUN_USING_ENCODER and restore the saved mode. Read back the result. A mode of STOP_AND_RESET_ENCODER can reset position on re-selection, so prepare from a mode safe to restore.</p>

<h2>Sources for the SDK behavior</h2>

<p><a href="https://javadoc.io/static/org.firstinspires.ftc/Hardware/12.0.0/com/qualcomm/hardware/lynx/LynxDcMotorController.html" target="_blank" rel="noopener noreferrer">Lynx motor implementation</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/pidf_coefficients/pidf-coefficients.html" target="_blank" rel="noopener noreferrer">FIRST — reading and writing PIDF</a>.</p>

<h2>Minimal setVelocity()</h2>

<div data-atlas-embed="code" data-atlas-id="1980" contenteditable="false"></div>

<p>The disabled bench example uses a fresh A press after START and a 2 s limit. 400 TPS is illustrative. Check direction, encoder, and physical safety.</p>

<h2>REV velocity PIDF coefficients</h2>

<div data-atlas-embed="code" data-atlas-id="1981" contenteditable="false"></div>

<p>Configure temporary gains while stopped. Keep their algorithm and original values.</p>

<h2>Built-in or custom velocity controller</h2>

<div data-atlas-embed="code" data-atlas-id="1982" contenteditable="false"></div>

<p>The example compares two alternative paths. Use one of them, with an explicit permit, timing, limits, and cleanup.</p>

<h3>Variable feedforward</h3>

<p>Fit a custom holding curve from measurements in volts. <a href="https://ftcprogrammingatlas.com/node/999486" target="_blank" rel="noopener noreferrer">Variable feedforward lab</a>.</p>

<h3>Software controller references</h3>

<p><a href="https://ftcprogrammingatlas.com/node/999689">FTCLib PIDFController 2.1.1</a>. The public Lynx reference sends a command appropriate for the mode, and setVelocity does not write PIDF coefficients. Read the configured gains, motor type, algorithm, SDK, and firmware separately. For custom output in volts, normalize once and log the limit used for anti-windup.</p>

<p><a href="https://github.com/OpenFTC/OpenRC-Turbo/blob/63035e7b37b2b27e9516538a7f35649fb6105f34/Hardware/src/main/java/com/qualcomm/hardware/lynx/LynxDcMotorController.java">OpenRC-Turbo Java reference, 63035e7</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/pidf_coefficients/pidf-coefficients.html">FIRST PIDF coefficient example</a>. Confirm on the actual SDK, hub, and firmware combination.</p>
$english$),
  (999489, $english$
<h2>Odometry in FTC — Dead Wheels, Pose, and Coordinate Frames</h2>

<p>Odometry estimates location by adding small measured movements. Accumulated errors can move the estimate away from the actual path.</p>

<h2>Pose: three numbers and a convention</h2>

<p>\(\operatorname{Pose}=(x,y,\theta)\) gives the position of a chosen reference point and the robot's heading. In this lesson robot +x is forward, +y is left, and positive heading is counterclockwise viewed from above. At zero heading, robot forward matches field +X. This is the lesson's chosen frame. Keep fixed field axes, consistent distance units, and radians for trigonometry. Pose2D carries units but cannot tell you where your field origin or rigid reference point is.</p>

<h2>What an odometry wheel measures</h2>

<p>For C counts per turn and radius r, \(\Delta s=\Delta N\,2\pi r/C\) under ideal rolling. A dead wheel is unpowered. It can still slip, lift off, or flex. Two nonparallel measurements plus external heading can estimate planar motion. Two parallel pods and one transverse pod can infer yaw from the difference of the parallel readings. Convert absolute counts to differences first. A hardware reset must also reset the localizer baseline.</p>

<h2>Why rotation alone produces ticks</h2>

<p>At body coordinates \((x_p,y_p)\), a small CCW angle \(\Delta\theta\) contributes \((-y_p\Delta\theta,x_p\Delta\theta)\). A forward-measuring pod left of the reference point reads a negative contribution. For a forward pod at \(y_p\) and a lateral pod at \(x_p\):
\[
\Delta f=\Delta s_{\parallel}+y_p\Delta\theta,\qquad
\Delta l=\Delta s_{\perp}-x_p\Delta\theta .
\]
For pure rotation with \(y_p=0.10\) m, \(x_p=-0.15\) m, and \(\Delta\theta=0.20\) rad, the readings are −0.020 m and −0.030 m. The compensations give zero forward and zero lateral displacement.</p>

<h2>Two and three wheels: assumptions</h2>

<p>With symmetric forward pods at \(+L/2\) and \(-L/2\), \(\Delta\theta=(\Delta s_R-\Delta s_L)/L\) and \(\Delta f=(\Delta s_L+\Delta s_R)/2\). Correct the transverse reading by its forward offset. An asymmetric layout needs its own geometry. In a two-pod setup, obtain yaw change from external heading. Separate its zero from the field reference, and use shortest wrapped differences only when rotation between valid readings is strictly less than \(\pi\).</p>

<h3>Conceptual three-wheel update</h3>

<div data-atlas-embed="code" data-atlas-id="1984" contenteditable="false"></div>

<h3>Two-wheel update with external heading</h3>

<div data-atlas-embed="code" data-atlas-id="1985" contenteditable="false"></div>

<h2>Translation and rotation over the same interval</h2>

<p>For fixed heading:
\[
\begin{aligned}
\Delta X&amp;=\cos\theta\,\Delta f-\sin\theta\,\Delta l,\\
\Delta Y&amp;=\sin\theta\,\Delta f+\cos\theta\,\Delta l.
\end{aligned}
\]
At 90°, 100 mm forward gives approximately (0, 100) mm. When heading changes, rotating the whole vector by the initial heading can be inaccurate. Midpoint heading approximates a small increment. The helper integrates constant body twist on SE(2) using \(a=\sin(\Delta\theta)/\Delta\theta\) and \(b=(1-\cos(\Delta\theta))/\Delta\theta\). The integrated local vector is \((a\,\mathrm dx-b\,\mathrm dy,\ b\,\mathrm dx+a\,\mathrm dy)\). As the angle tends to zero, use \(a\to1\) and \(b\to0\).</p>

<p>A 90° arc of radius 1 m has body forward increment \(\pi/2\) m, no strafe, and heading change \(\pi/2\). From heading zero it ends at (1, 1) m. Using only initial heading would give roughly (1.571, 0). Integration under a constant-twist assumption does not repair wheel slip or changing motion inside the interval.</p>

<h3>Body frame to field frame</h3>

<div data-atlas-embed="code" data-atlas-id="1983" contenteditable="false"></div>

<h3>Rotate a robot-frame delta into the field frame</h3>

<div data-atlas-embed="code" data-atlas-id="2134" contenteditable="false"></div>

<h2>Drift and diagnosis</h2>

<p>A 1° heading error over a 2 m move produces about \(2\sin(1^\circ)=0.0349\) m lateral error. A 1% distance scale error over 3 m is about 30 mm.</p>

<h3>Pose in FTC Dashboard</h3>

<div data-atlas-embed="code" data-atlas-id="1986" contenteditable="false"></div>

<h3>Pose snapshot telemetry</h3>

<div data-atlas-embed="code" data-atlas-id="2135" contenteditable="false"></div>

<p>Use physical markers to assess accuracy. Changing follower gains cannot correct a wrong scale, sign, or pod offset.</p>

<h3>Compare the same point for camera and odometry</h3>

<p>Compare the same reference point in one field frame, with matching units and acquisition time. Suppose the chassis center is at (1.00, 1.00) m, and the camera is 20 cm forward and 10 cm left.</p>

<table><thead><tr><th>Heading</th><th>Camera position (m)</th><th>Apparent offset from center</th></tr></thead><tbody><tr><td>0°</td><td>(1.20, 1.10)</td><td>(+20, +10) cm</td></tr><tr><td>90°</td><td>(0.90, 1.20)</td><td>(−10, +20) cm</td></tr><tr><td>180°</td><td>(0.80, 0.90)</td><td>(−20, −10) cm</td></tr></tbody></table>

<p>The length remains about 22.4 cm and the direction rotates with the chassis. This pattern around a marked center can expose a mismatched reference point or camera extrinsics. Check those before interpreting residuals as drift. <strong>Practice:</strong> find the offset at −90°. How would a fixed translation in the field origin look instead?</p>

<p><a href="https://ftcprogrammingatlas.com/node/999503">Trace camera, tag, and field transformations</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=camera-offset">Rotate the camera mount in the simulator</a>.</p>

<h2>Mini-lab: measure before changing gains</h2>

<p>Draw axes and the tracked point on a top view. Push 1 m forward and sideways, then repeat longer pushes to verify sign and scale. Rotate in both directions around the chosen point and track X/Y throughout. Drive a square and compare \(\sqrt{(x_{\mathrm{end}}-x_{\mathrm{start}})^2+(y_{\mathrm{end}}-y_{\mathrm{start}})^2}\), with heading error reported separately. Repeat at another speed and record surface, pod contact, and preload.</p>

<h2>Sources and next steps</h2>

<p><a href="https://www.gobilda.com/content/user_manuals/3110-0002-0001_user-guide.pdf" target="_blank" rel="noopener noreferrer">goBILDA — pod geometry, pages 2–3, generation 0001</a> · <a href="https://rr.brott.dev/docs/v1-0/tuning" target="_blank" rel="noopener noreferrer">Road Runner calibration procedures</a> · <a href="https://ftcprogrammingatlas.com/node/999566" target="_blank" rel="noopener noreferrer">Coordinate transformations and mecanum kinematics</a>.</p>
$english$),
  (999490, $english$
<h2>Power Diagnostics — Battery Sag, Current, and Brownout</h2>

<p>A robot that resets when two mechanisms start may have a power delivery problem. The battery and wiring are part of its control system.</p>

<h2>Learning goals</h2>

<p>Compare unloaded and loaded voltage, relate current to sag and speed changes, and decide which part of the power path to investigate.</p>

<h2>Prerequisites</h2>

<p>FTC hardware wiring, VoltageSensor, and DcMotorEx.</p>

<h2>1. Voltage sag</h2>

<p>A simple model is \(V_{\mathrm{load}}\approx V_{\mathrm{open}}-IR\). Effective resistance includes battery and path losses up to the measurement point. A pre-match voltage reading does not show what happens when mechanisms run together.</p>

<h2>2. Current</h2>

<p>Motor current usually rises with load and can be high near stall. Read DcMotorEx.getCurrent() for trends and compare it with speed. Relating motor current to force at another point requires a mechanical model.</p>

<h2>3. Brownout and reset</h2>

<p>Low supply voltage can make hardware unstable or reset. Compare timestamps and logs with the observed voltage minimum. Different hardware and faults can look similar.</p>

<h2>4. Inspect the whole power path</h2>

<p>A loose connector, oxidized contact, switch, fuse connection, or undersized cable can add resistance. Inspect the battery and connections with power off.</p>

<h2>5. Software compensation</h2>

<p>Voltage compensation can make voltage-based feedforward more consistent. It cannot supply unavailable voltage or repair wiring. Apply the conversion only once.</p>

<h2>Terms and units</h2>

<table><thead><tr><th>Term</th><th>Meaning</th></tr></thead><tbody><tr><td>Open voltage</td><td>Voltage with negligible load.</td></tr><tr><td>Loaded voltage</td><td>Voltage while devices draw current.</td></tr><tr><td>Voltage sag</td><td>Drop under load.</td></tr><tr><td>Brownout</td><td>Supply too low for stable operation.</td></tr><tr><td>Stall current</td><td>Current when motor rotation is blocked.</td></tr><tr><td>Equivalent resistance</td><td>Resistance inferred for the measured section.</td></tr></tbody></table>

<h2>Worked example</h2>

<p>At 13.0 V open, 20 A, and 0.04 Ω equivalent resistance, \(\Delta V\approx20\cdot0.04=0.8\) V and loaded voltage is about 12.2 V. At 0.08 Ω, the same current produces a 1.6 V drop.</p>

<h2>Practical example</h2>

<div data-atlas-embed="code" data-atlas-id="2146"></div>

<h2>Current diagnostic</h2>

<div data-atlas-embed="code" data-atlas-id="2147"></div>

<h2>Symptoms and checks</h2>

<table><thead><tr><th>Symptom</th><th>Check</th><th>Next action</th></tr></thead><tbody><tr><td>Speed falls when another motor starts</td><td>Bus voltage and current in the same load interval</td><td>Inspect the battery and wiring, then evaluate compensation.</td></tr><tr><td>High current and near-zero speed</td><td>Jam or stall</td><td>Stop and inspect the mechanism.</td></tr><tr><td>Reset during a loaded test</td><td>Logs and loaded minimum voltage</td><td>Inspect the entire power path.</td></tr><tr><td>Good bench voltage but poor match voltage</td><td>Comparable load test</td><td>Compare batteries under the same load.</td></tr></tbody></table>

<h2>Mini-lab</h2>

<p>Begin with a charged battery and a safe fixture. Log voltage, current, and speed together as fast as your tested setup can sustain, and record actual intervals. Compare a single mechanism with a controlled combined load. Note minimum voltage and incident time. Repeat with another battery under equivalent conditions.</p>

<h2>Limits of the inference</h2>

<p>Static voltage alone does not prove health. Raising an alert threshold does not resolve a source of high current. A software correction can conceal an electrical symptom without fixing it.</p>

<h2>Record the measurement context</h2>

<p>Record load, battery, points of measurement, timing, voltage, current, and speed.</p>

<h2>Further reading</h2>

<p><a href="https://docs.revrobotics.com/duo-control">REV Control System Overview</a> · <a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/VoltageSensor.html">FTC VoltageSensor</a> · <a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/DcMotorEx.html">FTC DcMotorEx</a>.</p>

<h2>Review</h2>

<p>Sag is a voltage drop under load. A brownout is a possible consequence. Treat electrical measurements and physical behavior as separate evidence that must be aligned.</p>

<h2>Check your understanding</h2>

<p>Why does open-circuit voltage tell little about resistance under load? What does IR mean? What would you need to estimate force from motor current?</p>

<h2>Practical exercise</h2>

<p>Compare a single shooter load with a combined drivetrain and shooter load in normal controlled operation. Compare Vmin, current, and recovery. Next, examine Lynx bulk caching.</p>

<h2>Complete examples from passive readings to controlled load</h2>

<p>First monitor voltage, then read motor current passively, then examine the disabled load-test log. Voltage and current calls are sequential. Two summed motor currents are not total robot current. Record battery and charge, load, duration, and actual sampling intervals. The logger attempts at most 20 messages per second, independently of telemetry. A brief transient can fall between samples.</p>

<h3>Battery voltage monitor</h3>

<div data-atlas-embed="code" data-atlas-id="1987" contenteditable="false"></div>

<h3>Per-motor current diagnostic</h3>

<div data-atlas-embed="code" data-atlas-id="1988" contenteditable="false"></div>

<h3>Controlled sag-test logger</h3>

<div data-atlas-embed="code" data-atlas-id="1989" contenteditable="false"></div>

<h3>Match voltage and current to the same load</h3>

<p>In a synthetic test, baseline is 12.8 V and 2 A. From 100 through just before 200 ms, total current rises to 10 A and voltage falls to 11.84 V. Voltage sampled at 120 ms and current at 130 ms describe the same load phase. The difference gives \(0.96/8=0.12\,\Omega\). If current is sampled at 220 ms, it reads 2 A again, making the current change zero and the estimate undefined.</p>

<p>On a robot, compare stable phases within one test, at a known measurement point, with the total current through the path being assessed. Even a valid result can include connector or wiring resistance. <strong>Practice:</strong> with voltage sampled at 120 ms, when does a later current reading first describe the unloaded state?</p>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=power-sample-skew">Change the sampling offset in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999529">See what a single Lynx iteration means for readings</a>.</p>

<h3>Battery experiments</h3>

<p><a href="https://ftcprogrammingatlas.com/node/999681">Electricity for FTC</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=sag">Voltage sag simulator</a>.</p>
$english$)
) as translated(id, content)
on conflict (project_id, entity_type, entity_id, field_name, language) do nothing;

with labels(kind, id, node_id, title, copy) as (values
  ('media', 304, 999488, 'Brogan M. Pratt — Flywheel PIDF tuning', 'The 30x figure is the author''s video-title claim. Match test conditions, units, and API before comparing results.'),
  ('media', 337, 999487, 'PI steady-state correction and overshoot', 'WPILib illustration. High Ki can overshoot. Log I, requested output, and applied output to establish windup.'),
  ('media', 380, 999487, 'Same load with two integral policies', 'Model at 1200 TPS with load from 1 to 3 s. Peaks are approximately 1576 TPS without anti-windup and 1243 TPS with conditional integration.'),
  ('snippet', 1974, 999486, 'Simple motor feedforward', 'Complete volts-based helper. Use consistent speed and acceleration units. At zero speed it uses acceleration sign; zero speed and acceleration give zero. Gravity is separate.'),
  ('snippet', 1975, 999486, 'Arm gravity feedforward', 'Use volts and joint radians with horizontal zero and positive lifting direction. The angle is after gearing.'),
  ('snippet', 1976, 999486, 'PID plus feedforward', 'Integration fragment for a supported arm. It expects a permit, fresh sample, and consistent voltage units. Provide homing, limits, cleanup, and anti-windup if Ki is active.'),
  ('snippet', 1977, 999487, 'Conditional integration anti-windup', 'ConditionalIntegralPID.java sums FF in matching units and uses derivative on measurement. Communicate downstream limits to the controller. Handle NaN with the owner''s fault policy.'),
  ('snippet', 1978, 999487, 'Measurement derivative with low-pass filtering', 'MeasurementDerivative.java returns a filtered negative slope before Kd. τ is in seconds and zero disables filtering. Invalid data or gaps above 0.25 s reset state.'),
  ('snippet', 1979, 999487, 'Tolerance and settling time', 'SettlingDetector.java times consecutive observed samples in band. Reset on target changes, invalid data, STOP, or a gap above 0.25 s.'),
  ('snippet', 1980, 999488, 'Minimal setVelocity test', 'Disabled bench OpMode. A fresh A press starts an illustrative 400 ticks/s request for at most 2 s. BACK stops. It does not diagnose encoder disconnection or thermal faults.'),
  ('snippet', 1981, 999488, 'REV velocity PIDF coefficients', 'RevVelocityGains.java preserves the algorithm on read. Save the original values and configure only while stopped.'),
  ('snippet', 1982, 999488, 'Built-in or custom velocity loop', 'Comparison fragment. Configure one path. Custom control needs a permit, measured dt, limits, faults, and cleanup.'),
  ('snippet', 1983, 999489, 'Body-frame integration to field frame', 'PoseMath.java uses forward x, left y, CCW heading, and radians. The SE(2) update assumes constant body twist in the interval.'),
  ('snippet', 1984, 999489, 'Conceptual three-wheel odometry', 'ThreeWheelOdometry.java requires PoseMath and distance deltas. Parallel pods are at ±trackWidth/2. The perpendicular pod measures left.'),
  ('snippet', 1985, 999489, 'Two-wheel odometry with external heading', 'TwoWheelOdometry.java uses signed offsets and PoseMath. Positive parallelY is left and positive perpendicularX is forward. Wrapped deltas assume motion below π per sample.'),
  ('snippet', 1986, 999489, 'Pose overlay in FTC Dashboard', 'Dashboard 0.6.0 fragment. Convert millimeters to inches and align field origin and orientation. The overlay cannot validate odometry.'),
  ('snippet', 1987, 999490, 'Battery voltage monitor', 'BatteryVoltageMonitor.java selects the lowest valid reading and tracks the observed minimum over the OpMode.'),
  ('snippet', 1988, 999490, 'Per-motor current diagnostic', 'MotorCurrentDiagnostic.java reads at zero power. setCurrentAlert defines a reported threshold, not an automatic cutoff.'),
  ('snippet', 1989, 999490, 'Controlled sag-test logger', 'Disabled ControlledSagTest.java. Two motors receive 0.30 while A is held after START. Log attempts are limited to 20/s. Reads are sequential and exclude other robot loads. Finally commands zero.'),
  ('snippet', 2081, 999487, 'Back-calculation for the integral contribution', 'BackCalculationPI.java is one-directional. Kb is in inverse seconds. The Euler example rejects Kb·dt above one and tracks its own clamp.'),
  ('snippet', 2124, 999486, 'Steady-speed feedforward', 'VelocityFeedforward.java uses volts with speed in ticks/s. A zero reference returns zero. REV F uses a different convention.'),
  ('snippet', 2125, 999486, 'Convert combined voltage to motor power', 'VoltageCommand.java normalizes FF plus feedback once. Invalid results require a fault response. Numerical validity does not establish the battery is usable.'),
  ('snippet', 2126, 999487, 'Passive conditional PI demonstration', 'ConditionalPiDemo.java and ConditionalIntegralPID.java show when I stays zero because the candidate pushes into saturation.'),
  ('snippet', 2127, 999487, 'Back-calculation recurrence', 'Use valid measured dt and feedback from the final applied command in the same unit as the raw request.'),
  ('snippet', 2128, 999488, 'Minimal velocity initialization', 'INIT fragment. Configure the motor, verify direction and encoder, and use the complete test for active behavior and STOP.'),
  ('snippet', 2129, 999488, 'Convert TPS to RPM', 'EncoderUnits.java uses CPR for the chosen reference shaft. Divide RPM only by remaining input turns per output turn.'),
  ('snippet', 2134, 999489, 'Rotate a body delta into field coordinates', 'PoseMath fragment for a fixed 90° heading. Use integrate when translation and rotation occur together.'),
  ('snippet', 2135, 999489, 'Pose snapshot telemetry', 'Report frame ID, pose in mm and radians, raw counts, and validity from one acquisition.'),
  ('snippet', 2146, 999490, 'Battery voltage service', 'VoltageSensor fragment. An empty or invalid reading gives NaN and unavailable. A hub reading is not automatically voltage at the battery terminals.'),
  ('snippet', 2147, 999490, 'Motor current alert', 'DcMotorEx and CurrentUnit fragment. Choose a threshold from measurements. The alert does not stop the motor.')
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

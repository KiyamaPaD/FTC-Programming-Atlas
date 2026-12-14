-- English localization for Road Runner regression, brushed DC motors, electricity, motor models and Back EMF.
begin;
do $validate_sources$
begin
 if exists (
  select 1 from (values
   (999629, '2653cdf2905c83e7c6710e5db22b687b'),
   (999680, 'f5ea651dbfedb70e5539eee0afd4132f'),
   (999681, '57367e40e3d17c7fb1b0cf6d98412683'),
   (999682, 'f5053cc1d9fa02134cb5a97da1244510'),
   (999683, '1ed1d08a04531864d180952e46cbeca4')
  ) as expected(id,hash)
  left join public.atlas_nodes n on n.project_id='ftc-main' and n.id=expected.id
  where md5(n.content) is distinct from expected.hash
 ) then raise exception 'A Romanian source in the DC motor and electricity cohort has changed';
 end if;
end
$validate_sources$;
insert into public.atlas_translations
 (project_id,entity_type,entity_id,field_name,language,value,content_format)
select 'ftc-main','node',translated.id,'content','en',translated.content,'html'
from (values
 (999629, $english$
<h2>Where does the Forward Ramp line come from?</h2>
<p>At a small command the chassis barely moves; more speed requires more voltage. Plot four measurements with speed horizontally and voltage vertically. Real data form a cloud. We want a line describing the points together and predicting commands between measured speeds.</p>
<p>For forward motion with a small acceleration contribution, use \(V_{\mathrm{pred}}=k_S+k_Vv\). The positive-direction model's voltage intercept is \(k_S\); \(k_V\) is the added voltage per speed unit. The intercept is extrapolated and alone does not establish the exact breakaway voltage from rest.</p>
<h3>Why square the errors?</h3>
<p>For sample i, residual \(e_i=V_i-(b+mv_i)\). Signed residuals can cancel despite large errors. Instead minimize \(J=\sum_i e_i^2\), with slope m and intercept b. Differentiating with respect to b gives \(b=\bar V-m\bar v\): the line passes through cloud center \((\bar v,\bar V)\). Differentiating with respect to m gives \(\sum_i v_i e_i=0\). Substitute b and rearrange:</p>
<p>\[m=\frac{\sum_i(v_i-\bar v)(V_i-\bar V)}{\sum_i(v_i-\bar v)^2}.\]</p>
<p>The denominator measures speed spread. It is zero when all speeds are equal. Such data can estimate voltage at that speed, but cannot distinguish how voltage changes with speed.</p>
<h3>A complete four-point calculation</h3>
<table><thead><tr><th>Speed (in/s)</th><th>Voltage (V)</th></tr></thead><tbody><tr><td>10</td><td>0.80</td></tr><tr><td>20</td><td>1.50</td></tr><tr><td>30</td><td>1.80</td></tr><tr><td>40</td><td>2.50</td></tr></tbody></table>
<p>Means are 25 in/s and 1.65 V. Products of centered deviations are 12.75, 0.75, 0.75 and 12.75, totaling 27. Squared speed deviations sum to \(225+25+25+225=500\). Thus \(k_V=27/500=0.054\) V/(in/s) and \(k_S=1.65-0.054\cdot25=0.30\) V. At 30 in/s the prediction is 1.92 V versus a 1.80 V measurement, a −0.12 V residual. In <a href="https://ftcprogrammingatlas.com/autonomy-lab.html#regresie">the regression lab</a>, vary slope and intercept to compare their costs.</p>
<h3>What does the Road Runner graph show?</h3>
<p>In the source version <code>rr:ftc:0.1.25</code>, Forward Ramp prepares encoder speed in ticks/s on X and estimated voltage from command level and battery voltage on Y. It publishes slope as <code>kV</code> and intercept as <code>kS</code>. Converting a model in V/(tick/s) to one accepting in/s requires the measured inches-per-tick factor. This worked example uses in/s for readability.</p>
<p><code>kA</code> multiplies acceleration. Nearly zero-acceleration data cannot sufficiently identify it. RR 1.0 tuning guidance refines <code>kS</code>/<code>kV</code> and adds <code>kA</code> through <code>ManualFeedforwardTuner</code>. If residuals grow at higher speeds, shifting <code>kS</code> moves the entire line equally. First determine whether the error follows speed, acceleration or another operating regime.</p>
<p><a href="https://rr.brott.dev/docs/v1-0/tuning/">Official tuning guide</a> · <a href="https://github.com/acmerobotics/road-runner-ftc/blob/v0.1.25/web/tuning/common.ts">Regression code in rr:ftc:0.1.25</a></p>
<h3>A perfect fit can still predict incorrectly</h3>
<p>Suppose speed and acceleration both increase during a trial. Plotting voltage against speed alone can make acceleration's contribution look like a speed effect. The line can fit perfectly while requesting too much voltage during steady-speed operation.</p>
<p>Use the positive-direction model \(V=k_S+k_Vv+k_Aa\), with v in in/s and a in in/s². Gains have units V, V/(in/s) and V/(in/s²). Choose \(k_S=0.50\), \(k_V=0.040\), \(k_A=0.020\). Deliberately construct an idealized trial with \(a=b+\gamma v\), \(b=2\,\mathrm{in/s^2}\), \(\gamma=0.20\,\mathrm{s^{-1}}\). This is an educational assumption, not a Forward Ramp requirement.</p>
<p>Substituting gives the line that a two-column v–V regression finds:</p>
<p>\[V=(k_S+k_Ab)+(k_V+k_A\gamma)v=0.54+0.044v.\]</p>
<p>At 30 in/s it predicts 1.86 V. A separate zero-acceleration trial at the same speed requires \(0.50+0.040\cdot30=1.70\) V. The 0.16 V difference is exactly the acceleration contribution at 8 in/s² in the fitting trial. Training residuals were zero despite biased steady-speed predictions.</p>
<h3>Can the data separate the effects?</h3>
<p>Multiple regression would use columns 1, v and a. Here the third is exactly \(b\cdot1+\gamma v\), so adding it cannot identify all three coefficients separately. Collect nearby speeds with different accelerations and consistent signs/units. Low-acceleration data help identify \(k_S+k_Vv\); variable acceleration helps test \(k_A\). If acceleration comes from differentiating noisy speed, inspect noise and delays before interpreting fitted coefficients.</p>
<p>Hold out a complete run. Compare predicted voltage with the command/battery estimate at comparable speeds; group residuals by speed, acceleration and direction. For conversion factor c in in/tick, \(v_{\mathrm{in/s}}=c\,v_{\mathrm{tick/s}}\), so \(k_{V,\mathrm{in/s}}=k_{V,\mathrm{tick/s}}/c\). With \(c=0.02\,\mathrm{in/tick}\), slope \(0.001\,\mathrm{V/(tick/s)}\) becomes \(0.050\,\mathrm{V/(in/s)}\). Check conversion scale before interpreting a discrepancy physically.</p>
<p><strong>Exercise.</strong> Set \(\gamma=0\) while retaining base acceleration. Which line coefficient changes compared with the steady-speed model? If speed is in in/s but the gain remains in V/(tick/s), where does c belong?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=regression-ramp-bias">Compare fitting and validation</a> · <a href="https://ftcprogrammingatlas.com/node/999626">How a wrong assumption changes Pedro's fitted slope</a></p>
<h3>Calculate the regression</h3><ul><li><a href="https://ftcprogrammingatlas.com/study-library.html?view=formulas&amp;entry=least-squares">Least-squares reference</a></li></ul>
$english$),
 (999680, $english$
<h2>Why does a coil keep turning beyond half a revolution?</h2>
<p>Current in a wire produces a magnetic field. Winding several turns adds their contributions, giving an energized coil two poles. Permanent stator magnets supply the field around it. Current flows oppositely along opposite sides of the loop, allowing magnetic forces to form a torque about the shaft.</p>
<h3>Fixed and moving parts</h3>
<p>The stator holds magnets, the rotor carries coils, the shaft transmits torque and bearings guide it. Brushes conduct current to commutator segments rotating with the rotor. In a single-loop model, torque falls near alignment. The commutator reverses that coil's current for the next half-turn so torque continues driving the same rotational sense. Multiple coils provide torque where one would encounter a dead point.</p>
<h3>Force, lever arm and acceleration</h3>
<p>For straight conductor length \(\ell\) in uniform field magnitude B, force magnitude is \(F=BI\ell\sin\varphi\), where \(\varphi\) is the angle between current and field. Two opposite-side forces of 0.2 N with 2 cm perpendicular arms produce \(2\cdot0.02\cdot0.2=0.008\,\mathrm{N\,m}\). Reversing one force in that geometry would cancel their torques.</p>
<p>The chain is normalized command → driver switching → motor voltage → current → magnetic forces → net torque → angular acceleration. Load, friction and inertia affect the resulting motion. An encoder observes a consequence of rotation. Quadrature channels A/B are offset; transition order distinguishes direction and determines whether ticks add or subtract. A motor can rotate without an encoder, while encoder-regulated velocity modes require feedback.</p>
<h3>Check it on the mechanism</h3>
<p>Observe an unloaded mechanism at a small command. Compare physical direction with increasing encoder position and measured velocity. Record encoder configuration and gearing. Brushless motors use electronic commutation, so this brush mechanism does not apply to them.</p>
<h3>Follow a turn through four positions</h3>
<p>Draw a rectangular loop in a uniform field and an arrow normal to its plane representing magnetic moment, oriented by the current right-hand rule. A quarter-turn from the field, active-side forces have useful lever arms. Near alignment, their useful arms decrease. Past alignment, unchanged current would reverse torque and pull the rotor back. Reversing current there reverses magnetic moment and lets torque continue in the original rotational direction.</p>
<p>A single loop starting exactly at zero torque cannot escape that point by commutation alone. Other coils at different angles can provide starting torque.</p>
<h3>Why conductor length and radius matter</h3>
<p>For two active sides of length \(\ell\), separated by w, each perpendicular force produces \(BI\ell(w/2)\). Opposite forces on opposite sides give torques that add: \(BI\ell w=BIA\), with loop area A. At angle \(\theta\) between its normal and the field, multiply by \(\sin\theta\). N equivalent turns multiply the result by N. A real motor's \(k_t\) summarizes the average current–torque relation in the modeled regime.</p>
<h3>From torque to visible motion</h3>
<p>With \(k_t=0.04\,\mathrm{N\,m/A}\), 2 A produces 0.08 N·m. If load and friction consume 0.02 N·m, net torque is 0.06 N·m. Equivalent shaft inertia 0.003 kg·m² gives instantaneous acceleration 20 rad/s². At constant speed, motor torque balances load/losses; the motor may still draw current and transmit power.</p>
<p>One possible encoder convention assigns sequence 00 → 01 → 11 → 10 → 00 to one direction and the reverse sequence to the other. One bit changes per transition. Validate the SDK sign on the mechanism and compare position before/after one useful-shaft revolution. Manufacturer counts may refer to pulses, channels or another shaft. Friction, gearing and mounting direction help explain differences between equally commanded motors.</p>
<h3>Four points of an idealized turn</h3>
<p>Choose the sign so before commutation \(\tau=K\sin\theta\), where \(K=NBIA\) is maximum magnitude. With 20 turns, 0.1 T, 2 A and 0.004 m² per turn, K=0.016 N·m. Torque is zero at 0°, +0.016 N·m at 90°, zero at 180°, and would be −0.016 N·m at 270° with unchanged current. Commutation reverses current after the first half-turn, making that final point contribute in the original direction.</p>
<p>Brush contact, segment gaps and inductance complicate the real transition. The sign switch models commutation's purpose; instantaneous torque can ripple around its average. Compare torque signs with and without commutation in the linked lab.</p>
<p><strong>Check.</strong> What would one coil do without commutation? How does initial acceleration change if inertia doubles at the same net torque?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999683">Coils, inductance and Back EMF</a> · <a href="https://ftcprogrammingatlas.com/node/999485">Encoder signals</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pwm">PWM lab</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=motor-commutation">Torque at different angles</a></p>
$english$),
 (999681, $english$
<h2>What does one volt buy from a battery?</h2>
<p>Two motors on the same battery can have equal terminal voltage yet draw different currents under different loads. Voltage describes energy per unit charge; current describes charge per second. Together they describe energy transferred per second.</p>
<h3>From charge to power</h3>
<p>Choose a positive wire direction and let Q be net transferred charge in coulombs. Charge divided by elapsed time is average current; its instantaneous limit is \(I=dQ/dt\), in amperes or C/s. A potential difference of 1 V corresponds to 1 J/C. At constant voltage, transferred energy is \(W=UQ\); dividing a small transfer by its duration gives \(P=UI\) in watts.</p>
<h3>Two accounting rules</h3>
<p>Charge does not accumulate at a stationary circuit node: if 5 A enters and 2 A leaves one branch, 3 A leaves the other. Around a lumped circuit loop, voltage changes sum to zero when inductive effects are included in the modeled elements. A 12 V source with a 1 V wiring drop leaves 11 V for the rest.</p>
<p>For an ideal constant resistor, \(U=RI\) and \(P=I^2R\). At \(R=0.05\,\Omega\), increasing current from 10 to 20 A increases dissipation from 5 to 20 W. Small contact resistance can matter under high load.</p>
<h3>On the robot and in logs</h3>
<p>A PWM driver's local motor circuit may carry current even when the battery is not supplying it at that instant. An ideal forward-power converter with nearly constant motor current gives approximately \(I_{bat}=D I_{motor}\). At duty 0.5 and motor current 8 A, average battery current is 4 A. Switching scheme, ripple and losses affect this result. Label the measured channel clearly and compare the same battery at rest and in two short, different-load tests.</p>
<h3>One wire, three questions</h3>
<p>Imagine carts passing a gate. Current asks how much charge passes each second, voltage asks the energy transferred per unit charge between two points, and power asks energy per second. At 3 C/s and 12 J/C, transfer is 36 J/s; sustained for 4 s, it is 144 J. An unloaded battery can show 12 V while delivering nearly zero current and power.</p>
<h3>Two mechanisms starting together</h3>
<p>Use a hypothetical ideal 12.6 V source with 0.07 Ω series resistance. At the observed instant, branches draw 8 A and 12 A, totaling 20 A. Internal drop is \(20\cdot0.07=1.4\,\mathrm{V}\), leaving 11.2 V at both terminals. Devices receive \(11.2\cdot20=224\,\mathrm{W}\); internal dissipation is \(20^2\cdot0.07=28\,\mathrm{W}\). Total 252 W matches the ideal source. Real currents can change as voltage drops; this calculation describes the instant with those measured currents.</p>
<h3>Follow energy through the driver</h3>
<p>An ideal 12 V source and 0.5 duty give 6 V average motor voltage. At nearly constant 8 A, motor input is about 48 W, corresponding to 4 A average at the battery. Inductance maintains local coil current through recirculation paths. The 8 A and 4 A refer to different circuit locations. With significant ripple, average power is the average of instantaneous product \(u(t)i(t)\).</p>
<p>Plot command, voltage and measured current against time with units. A simultaneous current increase and voltage drop permits a local estimate \(\Delta U/\Delta I\): 0.8 V per 10 A gives 0.08 Ω for the measured path/interval. Repeat under similar conditions. Wiring and contacts between battery and measurement location can contribute; this test alone does not locate the loss.</p>
<h3>Read terminal voltage as well as duty</h3>
<p>In an ideal H-bridge, four switches set the motor terminals' potentials. Define motor voltage as A minus B. A=12 V, B=0 gives +12 V; reversing gives −12 V. Equal potentials give approximately 0 V, potentially with a conducting recirculation path. Floating terminals instead depend on diodes and driver protection; floating is not equivalent to shorting the terminals.</p>
<p>A waveform at +12 V for half a period and 0 V for the remainder averages 6 V. Half +12 V and half −12 V averages zero. The same numerical duty can therefore describe different average commands. Average voltage approximations depend on switching scheme and current ripple. These are illustrative waveforms; confirm the Hub's actual waveform separately.</p>
<p><strong>Check.</strong> If 3 C passes in 0.2 s, what is average current? At equal voltage, what combined power do 2 A and 3 A branches consume?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999680">How motors turn current into rotation</a> · <a href="https://ftcprogrammingatlas.com/node/999490">Voltage under load</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=formulas&amp;entry=current">Electricity formulas</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=sag">Voltage sag lab</a></p>
$english$),
 (999682, $english$
<h2>Two quantities must persist between steps</h2>
<p>Predicting a motor's next state requires both its current speed and the current already flowing through the coil. Current determines torque now; speed determines Back EMF now. Equal voltage and speed with different initial currents can produce different accelerations. This motivates retaining both states.</p>
<h3>Isolate derivatives, then collect coefficients</h3>
<p>Input \(u=U\) is voltage in V; disturbance \(d=\tau_{\mathrm{load}}\) is load torque in N·m. Current I is in A, speed ω in rad/s, R in Ω, L in H, J in kg·m² and b in N·m·s/rad. Constants \(k_e\) and \(k_t\) convert speed to voltage and current to torque.</p>
<p>\[\begin{aligned}\dot I&amp;=-\frac RL I-\frac{k_e}{L}\omega+\frac uL\\\dot\omega&amp;=\frac{k_t}{J}I-\frac bJ\omega-\frac dJ.\end{aligned}\]</p>
<p>The first equation shows voltage increasing current while resistance and Back EMF oppose it. The second converts net torque into angular acceleration. Collect I and ω coefficients into A to write \(\dot x=Ax+Bu+Ed\), with \(x=(I,\omega)^T\).</p>
<p>\[A=\begin{bmatrix}-R/L&amp;-k_e/L\\k_t/J&amp;-b/J\end{bmatrix},\qquad B=\begin{bmatrix}1/L\\0\end{bmatrix},\qquad E=\begin{bmatrix}0\\-1/J\end{bmatrix}.\]</p>
<p>For speed-only measurement, \(y=Cx+Du\), \(C=[0\ \ 1]\), D=0. At R=2 Ω, L=0.2 H, U=8 V, I=0 and ω=0, \(\dot I=40\,\mathrm{A/s}\). With zero load, instantaneous \(\dot\omega=0\); acceleration appears as current rises.</p>
<h3>Why does Laplace simplify differential equations?</h3>
<p>Start with a single-pole flywheel model \(\dot y+4y=4r\), where r and y are TPS and 4 has units s⁻¹. A reference step does not make speed jump. Laplace maps time functions into functions of s through \(Y(s)=\int_0^\infty e^{-st}y(t)\,\mathrm dt\), wherever this converges. For bounded step-like signals, take s with positive real part.</p>
<p>Integration by parts gives boundary term \([e^{-st}y(t)]_0^\infty=-y(0)\) when the product decays at infinity. Differentiating the exponential supplies −s, yielding:</p>
<p>\[\mathcal L\{\dot y\}=sY(s)-y(0),\qquad (s+4)Y(s)=4R(s)+y(0).\]</p>
<p><strong>Worked calculation.</strong> A 100 TPS step has \(R(s)=100/s\). Starting at rest, \(Y(s)=400/[s(s+4)]=100/s-100/(s+4)\), so \(y(t)=100(1-e^{-4t})\). It begins at zero and tends to 100. At 0.25 s it is about 63.2 TPS. Starting at 20 TPS adds \(20e^{-4t}\), giving about 70.6 TPS at that time. The transfer function \(G(s)=4/(s+4)\) describes input–output behavior with zero initial state; initial-state effects are separate. Apply the same rule to current and speed next.</p>
<p><a href="https://ftcprogrammingatlas.com/node/999687">Differential equations and time integration</a></p>
<h3>Eliminate current to obtain input–output behavior</h3>
<p>With zero initial conditions and d=0, Laplace gives \((Ls+R)I(s)+k_e\Omega(s)=U(s)\) and \((Js+b)\Omega(s)=k_tI(s)\). Substitute current from the second into the first:</p>
<p>\[\frac{\Omega(s)}{U(s)}=\frac{k_t}{(Ls+R)(Js+b)+k_ek_t}.\]</p>
<p>If electrical time is much shorter than mechanical time in the tested regime, neglecting \(L\dot I\) removes one pole. Compare early step response between full and reduced models before choosing order. Temperature-dependent parameters, static friction and saturation can substantially alter real data.</p>
<h3>Read the matrices as coupled equations</h3>
<p>At rest, a voltage step immediately changes current slope through B's first entry. Speed has no direct B term; it changes as current produces torque through \(k_t/J\). Increasing speed feeds back negatively into current through \(-k_e/L\). This is internal motor physics; an external PID separately changes requested voltage. D would represent an instantaneous input-to-output contribution. A rotor with inertia cannot acquire a speed jump from a voltage step.</p>
<h3>Solve the equilibrium first</h3>
<p>Choose U=12 V, R=2 Ω, \(k_t=k_e=0.04\) in SI units and b=0.002 N·m·s/rad. At zero load equilibrium, both derivatives vanish. Mechanical balance gives \(0.04I=0.002\omega\), numerically \(I=0.05\omega\) in these units. Electrical balance gives \(12=2I+0.04\omega=0.14\omega\), hence about 85.7 rad/s and 4.29 A.</p>
<p>Adding constant 0.04 N·m load gives \(I=0.05\omega+1\), then \(12=0.14\omega+2\). Speed falls to about 71.4 rad/s while current rises to about 4.57 A. Fixed input does not imply fixed equilibrium under changing load. L and J shape the approach, but their derivative terms vanish at equilibrium.</p>
<h3>Simulate one iteration before adding a controller</h3>
<p>Euler uses beginning-of-step slopes over interval h in seconds. Calculate both derivatives from the same old I and ω, then add \(h\dot I\) and \(h\dot\omega\). With the previous parameters, L=0.2 H, J=0.003 kg·m², h=0.01 s and U=12 V at rest, the first step gives I=0.6 A and ω=0. At the second step's beginning, \(\dot\omega=0.04\cdot0.6/0.003=8\,\mathrm{rad/s^2}\); the second update gives ω=0.08 rad/s. Updating I before calculating speed slope changes the numerical method.</p>
<p>Compare h with h/2. Large differences need investigation before hardware comparison. A step log should test final speed and settling behavior separately: agreement only at equilibrium mainly checks static gain. Fast electrical identification needs adequate time resolution and the effective trial voltage.</p>
<h3>Can one voltage control current and speed?</h3>
<p>Voltage first affects current, then torque changes speed. For state order \(x=[I,\omega]^\mathsf T\), \(B=[1/L,0]^\mathsf T\) and \(AB=[-R/L^2,k_t/(JL)]^\mathsf T\). Their column determinant is \(k_t/(JL^2)\). For nonzero torque constant and positive inductance/inertia, the voltage can influence both state directions over time through this coupling.</p>
<p>For speed measurement \(C=[0\;1]\), \(CA=[k_t/J\;-b/J]\). Stacking C and CA gives determinant \(-k_t/J\). Equal speeds with different currents produce different accelerations at the same load, allowing the model to distinguish states. This assumes known input/load. An unknown load torque can imitate changed current, while estimating acceleration from encoders amplifies noise.</p>
<h3>Place poles using both states</h3>
<p>Take a hypothetical motor with R=1 Ω, L=0.5 H, J=0.02 kg·m², b=0.02 N·m·s/rad, \(k_e=0.1\,\mathrm{V\,s/rad}\) and \(k_t=0.1\,\mathrm{N\,m/A}\). For deviations around equilibrium, correction voltage \(-k_c\Delta I-k_\omega\Delta\omega\) produces:</p>
<p>\[A-BK=\begin{bmatrix}-2-2k_c&amp;-0.2-2k_\omega\\5&amp;-1\end{bmatrix}.\]</p>
<p>For poles −3 and −5 per second, trace must be −8, giving \(-3-2k_c=-8\), hence \(k_c=2.5\,\mathrm{V/A}\). Determinant must be 15; with that gain it is \(8+10k_\omega\), so \(k_\omega=0.7\,\mathrm{V\,s/rad}\). This sets local error dynamics. A robot must measure or estimate current and respect available voltage. State feedback differs structurally from a PI integrating speed error.</p>
<p><strong>Exercise.</strong> Recalculate for poles −4 and −5. If \(k_t=0\), which state's pole remains unaffected by voltage feedback?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999557">State reconstruction for a lift</a> · <a href="https://ftcprogrammingatlas.com/node/999627">Compare PI pole placement</a></p>
<p><a href="https://ctms.engin.umich.edu/CTMS/index.php?example=Introduction&amp;section=ControlStateSpace">University of Michigan CTMS · controllability, observability and pole placement</a></p>
<h3>What do poles say about a discrete model?</h3>
<p>The transfer denominator expands to coefficients \(LJ\), \(Lb+RJ\), \(Rb+k_ek_t\). Using the earlier R=2, L=0.2, J=0.003, b=0.002, \(k_e=k_t=0.04\) example gives 0.0006, 0.0064 and 0.0056 in model units. Roots are about −0.962 s⁻¹ and −9.705 s⁻¹. Both modes decay; the second decays faster. Measured speed may mainly reveal the slow mode, while identifying the fast one requires adequate sampling and excitation.</p>
<p>For h=0.01 s, Euler gives \(A_d\approx I+hA\), \(B_d\approx hB\), \(E_d\approx hE\), with I now the identity matrix. Mode factors are about 0.9904 and 0.9030. Exact zero-order-hold free-state factors \(e^{h\lambda}\) are about 0.9904 and 0.9075. At Euler step 0.25 s, the fast factor becomes −1.426, predicting alternating growth although both continuous poles remain negative. Check the numerical step before interpreting simulation as evidence of physical instability.</p>
<p><strong>Check.</strong> How does C change for a current sensor? Which term must remain for nonzero load in identification?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999557">State Space lesson</a> · <a href="https://ftcprogrammingatlas.com/node/999560">Identification from data</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=formulas&amp;entry=dc-motor">DC motor formula reference</a></p>
$english$),
 (999683, $english$
<h2>Two phenomena use the same coil</h2>
<p>Changing coil current changes its magnetic field. Rotating a coil within a field changes flux even at constant current. Both can induce voltage. Distinguishing them explains the motor's initial startup and its behavior after accelerating.</p>
<h3>Flux and inductance</h3>
<p>Magnetic flux \(\Phi\), in webers, measures field passing through a surface. A planar loop of area A in uniform field has \(\Phi=BA\cos\theta\), where θ is the angle between field and surface normal. For N identical turns, Faraday's law gives \(\mathcal E=-N\,d\Phi/dt\). Lenz's sign indicates opposition to flux change.</p>
<p>For an ideal linear coil, linked flux is proportional to current, with inductance L measured in henries. Integrating power \(LI\dot I\) gives stored energy \(LI^2/2\).</p>
<h3>Calculate an RL startup</h3>
<p>Assuming a stationary rotor over the window, \(U=RI+L\dot I\). An instantaneous current jump would require a voltage impulse, so finite voltage leaves current continuous. For constant U, let \(z=I-U/R\); then \(\dot z=-(R/L)z\). Starting at zero gives \(I(t)=(U/R)(1-e^{-Rt/L})\). At hypothetical U=12 V, R=2 Ω and L=0.2 H, one time constant \(L/R=0.1\,\mathrm{s}\) gives \(6(1-e^{-1})\approx3.79\,\mathrm{A}\).</p>
<h3>What changes when the rotor turns?</h3>
<p>Rotation produces Back EMF approximated by \(E=k_e\omega\), entering balance \(U=RI+L\dot I+E\). For slowly changing current, \(I\approx(U-E)/R\). At fixed voltage, a slowing load reduces E, increases I and increases torque \(k_tI\), unless driver current limits intervene. At stall, E vanishes and \(I^2R\) loss can overheat the motor.</p>
<p>During flywheel recovery, record voltage, speed and current with their timestamps. High current at low speed may be normal briefly after startup. Duration, temperature and context distinguish startup from a persistent jam.</p>
<h3>Separate three voltage contributions</h3>
<p>At a step's initial instant with zero speed/current, RI and Back EMF are zero, so \(\dot I(0)=U/L\). As current rises, RI consumes more voltage. As speed rises, \(k_e\omega\) consumes more, leaving less for current increase. Current slope can become negative even while applied voltage stays constant.</p>
<h3>Initial current versus stall current</h3>
<p>At U=12 V, R=2 Ω, L=0.2 H, initial slope is 60 A/s. If the shaft remains stationary, current is 3.79 A at 0.1 s, \(6(1-e^{-3})\approx5.70\) A at 0.3 s and tends to 6 A. A spinning motor with Back EMF 8 V instead has approximately 2 A at electrical steady state.</p>
<p>Specify measurement time and shaft state when discussing startup/stall current. Current limits, battery sag and winding heating can alter the values. On the robot, compare free startup with a normal repeatable load.</p>
<h3>Why stored energy matters when switching off</h3>
<p>At 3 A in 0.2 H, stored magnetic energy is \(0.2\cdot3^2/2=0.9\) J. Switching off does not instantly remove current; it needs a path. An ideal abrupt open switch would require a very large inductive voltage to change current rapidly. Real bridges provide component-dependent paths, with voltage/current behavior determined by switching strategy.</p>
<p>This explains how strongly pulsed PWM voltage can coexist with smoother coil current. Ripple also depends on pulse duration. Align command onset, speed and current in diagnostic graphs. Rising current followed by decline during acceleration is compatible with the model. Separate natural Back EMF response from controller action by repeating a fixed-command window. Slow logs can reveal mechanical response while missing electrical peaks.</p>
<h3>A PWM edge versus a load change</h3>
<p>During a short nearly constant-speed window with E=8 V, R=2 Ω, L=0.2 H and I=2 A, terminal voltage 12 V gives \(\dot I=(12-4-8)/0.2=0\) A/s. If the bridge changes to equal terminal potentials, modeled motor voltage becomes 0 V and slope becomes \((0-4-8)/0.2=-60\) A/s. Over hypothetical 1 ms, a first-order estimate predicts a 0.06 A decrease. Current stays nearly continuous despite the voltage step.</p>
<p>Now keep 12 V but let a load reduce speed until E=6 V. At 2 A, slope becomes \((12-4-6)/0.2=10\) A/s. Current tends toward 3 A if that speed and voltage persist. This occurs over a slower mechanical window. A log too slow for PWM can capture average load-current changes while missing individual switching edges.</p>
<p><strong>Check.</strong> What current does an ideal RL circuit approach after a long time? With U=12 V, R=2 Ω and E=8 V, what is steady current?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999682">The complete motor model</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=rl">RL lab</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=back-emf">Back EMF lab</a></p>
$english$)

) as translated(id,content)
on conflict (project_id,entity_type,entity_id,field_name,language) do nothing;
commit;

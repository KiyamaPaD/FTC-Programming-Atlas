-- English localization for multivariable calculus, linear transformations, contour integrals, ODEs and Lyapunov stability.
begin;
do $validate_sources$
begin
 if exists (
  select 1 from (values
   (999684, 'ea036b359bcee08a9b6d877d8696e61e'),
   (999685, '755d3db3446c8549d75a3d7a8ef80547'),
   (999686, 'f9d3262f45abd20928438b13ae9741ec'),
   (999687, '460ad110253e36ab4c0698a78116abd5'),
   (999688, '1af1a649addcd36a20e737eefede180a')
  ) as expected(id,hash)
  left join public.atlas_nodes n on n.project_id='ftc-main' and n.id=expected.id
  where md5(n.content) is distinct from expected.hash
 ) then raise exception 'A Romanian source in the calculus and stability cohort has changed';
 end if;
end
$validate_sources$;
insert into public.atlas_translations
 (project_id,entity_type,entity_id,field_name,language,value,content_format)
select 'ftc-main','node',translated.id,'content','en',translated.content,'html'
from (values
 (999684, $english$
<h2>What is the slope when you can move in any direction?</h2>
<p>On a line, choose forward or backward. On a surface, you can move east, north or between them. For height f(x,y), changing x while holding y fixed measures eastward slope. Other directions combine coordinate changes.</p>
<h3>One output: a gradient</h3>
<p>Let \(f(x,y)=x^2+xy+2y^2\). Holding y fixed gives \(f_x=2x+y\); holding x fixed gives \(f_y=x+4y\). These derivatives form the gradient. At (1,2), \(\nabla f=(4,9)\). Expanding \(f(1+a,2+b)\) gives linear change \(4a+9b\) and remainder \(a^2+ab+2b^2\). For a unit direction v, directional derivative is \(\nabla f\cdot v\); v=(0,1) gives 9. For nonzero gradient, this dot product is maximal in the gradient's direction.</p>
<h3>Several outputs: a Jacobian</h3>
<p>For \(F(x,y)=(x+y^2,xy)\), the first output changes approximately by \(dx+2y\,dy\) and the second by \(y\,dx+x\,dy\). Put coefficients in rows, one per output. At (1,2): \(J_F=\begin{bmatrix}1&amp;4\\2&amp;1\end{bmatrix}\). A step (0.01,0) changes outputs by 0.01 and 0.02. An EKF uses this same construction to locally approximate dynamics or a sensor model.</p>
<h3>Check with a second step</h3>
<p>Changing (1,2) to (1,2.01) gives exact output increases 0.0401 and 0.01. Dividing by 0.01 estimates the second column as (4.01,1), close to exact (4,1). A 0.001 step gives (4.001,1); the discrepancy comes from y's quadratic term. Excessively small steps can make subtraction sensitive to floating-point rounding.</p>
<p>Formally, differentiability at p means \(F(p+\delta)-F(p)=J_F(p)\delta+r(\delta)\), with \(\lVert r(\delta)\rVert/\lVert\delta\rVert\to0\) as the step tends to zero. The Jacobian supplies the linear part; the remainder measures local approximation error. Three inputs and two outputs require a 2×3 Jacobian, mapping three components to two. This dimension check catches accidental transposes.</p>
<h3>How does slope itself change?</h3>
<p>Differentiating each gradient component gives the scalar function's Hessian. Here \(H=\begin{bmatrix}2&amp;1\\1&amp;4\end{bmatrix}\) is constant and \(\delta^TH\delta/2=a^2+ab+2b^2\). Second-order Taylor is exact for this quadratic. For more general functions it describes local shape. At a critical point, a positive-definite Hessian indicates a strict local minimum; an indefinite Hessian indicates a saddle. Zero eigenvalues can require further analysis: at zero, x⁴ and −x⁴ have the same zero Hessian but opposite extrema.</p>
<h3>A step you can draw</h3>
<p>From (1,2), take \(\delta=(0.1,-0.2)\). The gradient predicts \(4(0.1)+9(-0.2)=-1.4\). Starting value 11 gives tangent-plane estimate 9.6. Quadratic correction \(0.01-0.02+0.08=0.07\) gives exact 9.67. Halving the step halves the linear contribution and quarters the quadratic one, explaining why the local linear model improves on smaller steps.</p>
<h3>Level curves and the gradient</h3>
<p>A level curve collects points with equal f. At (1,2), direction (9,−4) is perpendicular to gradient (4,9): \(4\cdot9+9(-4)=0\). First-order change is zero, yet following that straight line can still change f through quadratic terms. It is the level curve's tangent at that point; the curve can bend away afterwards.</p>
<h3>An odometry-step Jacobian</h3>
<p>In an idealized 2D model, distance d traveled at heading θ gives \(g(d,\theta)=(d\cos\theta,d\sin\theta)\). Its columns are \((\cos\theta,\sin\theta)^T\) for distance error and \((-d\sin\theta,d\cos\theta)^T\) for heading error in radians. At d=2 m, θ=0, a small 0.01 rad error gives about 0.02 m lateral error. At d=0.5 m, it gives about 0.005 m. Similar EKF derivatives map small heading uncertainty into position uncertainty. For large errors, compare with the original nonlinear equations.</p>
<p><strong>Worked exercise.</strong> How can zero coordinate slopes hide a saddle? For \(g(x,y)=x^2-y^2\), the origin's gradient is zero, but g rises along x and falls along y. The Hessian diagonal (2,−2) reveals both signs. Checking only x could suggest a minimum.</p>
<p><strong>Check.</strong> Find f's slope at (1,2) in direction (1,0). What is the Jacobian size for three inputs and two outputs?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999685">Linear transformations and determinant</a> · <a href="https://ftcprogrammingatlas.com/node/999555">The Jacobian in an EKF</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=linear-transform">Transformation lab</a></p>
$english$),
 (999685, $english$
<h2>Follow two basis arrows</h2>
<p>A planar vector is x steps along the first basis arrow plus y along the second. A linear transformation preserves addition and scalar multiplication, so the two basis images determine every vector's image. Those images are the matrix columns.</p>
<h3>One arrow, different coordinates</h3>
<p>Express robot-forward \(i_R=(0,1)\) and robot-left \(j_R=(-1,0)\) in field coordinates: the robot faces 90° from field X. Robot-frame displacement (2,1) becomes \(2i_R+j_R=(-1,2)\). Matrix \(R=\begin{bmatrix}0&amp;-1\\1&amp;0\end{bmatrix}\) contains these local directions as field-coordinate columns and maps robot coordinates to field coordinates. Its inverse is \(R^{-1}=R^T\), because its columns are perpendicular unit vectors.</p>
<p>Dotting field vector (−1,2) with forward (0,1) gives 2 and with left (−1,0) gives 1. For an oblique basis, dot products with columns alone are insufficient; solve the linear system reconstructing the vector. Absolute positions also require the frame origin, hence a translation. R alone transforms displacement or velocity in this model.</p>
<h3>The determinant measures signed area</h3>
<p>Columns \(v_1=(a,c)\), \(v_2=(b,d)\) map the unit square into a parallelogram. Its area is base length times perpendicular projection of the second column. A perpendicular to the first is (−c,a); normalization cancels to give oriented area \(ad-bc\). Sign gives orientation, magnitude gives area. A zero first column already gives zero area. Zero determinant means the plane collapses into a lower-dimensional subspace.</p>
<h3>Eigenvectors</h3>
<p>A nonzero eigenvector v preserves its line under A: \(Av=\lambda v\). The eigenvalue λ is its scaling factor. Rewriting as \((A-\lambda I)v=0\), a nontrivial kernel requires noninvertibility and therefore zero determinant. This produces the characteristic polynomial.</p>
<p>For \(A=\begin{bmatrix}2&amp;1\\0&amp;3\end{bmatrix}\), determinant is 6 and characteristic polynomial can be written \((2-\lambda)(3-\lambda)\). Directions (1,0) and (1,1) have factors 2 and 3. Put them into columns of P; then \(AP=PD\) with diagonal D, so \(A=PDP^{-1}\). Some matrices lack enough independent eigenvectors: shear with rows (1,1), (0,1) has only the horizontal eigenline.</p>
<p>For discrete \(x_{k+1}=Ax_k\), an eigencomponent scales by \(\lambda^k\), decaying when |λ|&lt;1. For continuous \(\dot x=Ax\), the factor is \(e^{\lambda t}\), so the real part's sign matters.</p>
<h3>Build a matrix from two displacements</h3>
<p>If (1,0) maps to (2,1) and (0,1) to (1,1), then (3,−2) maps to \(3(2,1)-2(1,1)=(4,1)\). Column-based matrix multiplication performs exactly this combination.</p>
<p>The example determinant is \(2\cdot1-1\cdot1=1\): shape changes but area remains. Swapping columns gives −1, retaining area while reversing orientation. Choosing columns (2,1) and (4,2) instead collapses all images onto a line, with zero area.</p>
<h3>Rank, kernel and lost information</h3>
<p>Rank counts independent output directions. The collapsed example has rank one; (−2,1) maps to zero because \(-2(2,1)+(4,2)=(0,0)\), and its multiples form the kernel. A sensor reporting only \(y=x_1+2x_2\) cannot distinguish (−2,1) from (0,0) at that instant. Dynamics and multiple observations can provide additional information, leading to observability questions.</p>
<h3>An eigen-direction versus what you measure</h3>
<p>Discrete eigenvalues 0.8 and 1.1 give factors about 0.107 and 2.59 after ten steps. Starting exactly on the first direction can appear convergent, but stability must also cover the growing second mode, however small initially. This decomposition helps identify observable and controllable modes.</p>
<p><strong>Worked exercise.</strong> A 90° rotation with columns (0,1), (−1,0) has determinant one, preserving area/orientation. Every nonzero real vector rotates to a perpendicular direction, so there is no real eigenvector. The geometry explains the appearance of complex eigenvalues.</p>
<p><strong>Check.</strong> What happens to signed area when only one column is multiplied by −2? Why does testing one eigen-direction not establish stability of all modes?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999687">Differential equations</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=linear-transform">Geometric determinant lab</a> · <a href="https://ftcprogrammingatlas.com/node/999557">Connection to robot state</a></p>
$english$),
 (999686, $english$
<h2>What do we add along a complex-plane curve?</h2>
<p>Arc length adds magnitudes of small segments. A complex integral retains direction: \(z=x+iy\), so \(dz=dx+i\,dy\). Multiplication by \(f(z)=u+iv\) can rotate and scale each displacement before summation.</p>
<h3>Read the point and displacement first</h3>
<p>x is horizontal, y vertical and \(i^2=-1\). Point z=2+i represents (2,1); multiplying by i gives −1+2i, or (−1,2). Multiplication by i rotates a point/vector 90° counterclockwise.</p>
<p>Let t track a cursor along the path. A step produces \(\Delta z=x(t+\Delta t)-x(t)+i[y(t+\Delta t)-y(t)]\). Dividing by the step and taking the limit gives \(z'(t)=x'(t)+iy'(t)\), hence \(dz=z'(t)dt\). In \(\oint_\gamma f(z)\,dz\), the circle on the integral indicates a closed path. The full parameter interval is traversed even though endpoint positions coincide.</p>
<h3>Two products become two real line integrals</h3>
<p>Expansion gives \((u+iv)(dx+i\,dy)=(u\,dx-v\,dy)+i(v\,dx+u\,dy)\). Each component is a real oriented line integral. With appropriate regularity, orientation-preserving reparameterization leaves the value unchanged; reversing traversal changes its sign.</p>
<h3>Parameterize before calculating</h3>
<p>For the counterclockwise unit circle, \(z(t)=\cos t+i\sin t=e^{it}\), with angle t from 0 to \(2\pi\) radians. Derivatives give \(z'(t)=-\sin t+i\cos t=iz(t)\). Dividing by z leaves i everywhere. The path starts and ends at z=1 while its angle advances through a full turn:</p>
<p>\[\oint_{|z|=1}\frac{dz}{z}=\int_0^{2\pi}\frac{ie^{it}}{e^{it}}\,dt=2\pi i.\]</p>
<p>Clockwise \(z=e^{-it}\) gives integrand −i and result \(-2\pi i\). Integrating f(z)=1 instead gives total displacement zero. The singularity of 1/z at zero prevents applying Cauchy's theorem over the entire unit disk. Closedness alone does not determine the integral.</p>
<p>In control, the argument principle uses oriented argument change on a contour to count zeros and poles under specified assumptions, connecting to Nyquist. Distinguish open-loop poles from roots of the closed-loop characteristic equation before applying the criterion.</p>
<h3>Calculate an integral on a segment</h3>
<p>Travel from 0 to 1+i with f(z)=z. Parameterize \(z(t)=t(1+i)\), t∈[0,1], giving \(z'(t)=1+i\). The transformed integrand is \(t(1+i)^2=2it\); integration gives i. Although the path is diagonal, the result is purely imaginary because z rotates/scales the displacements. The primitive \(F(z)=z^2/2\) gives the same endpoint difference.</p>
<h3>Same circle, different quantities</h3>
<p>On the counterclockwise unit circle, \(ds=|z'(t)|dt=dt\). Integrating 1 against ds gives length \(2\pi\); integrating 1 against dz gives displacement zero; integrating 1/z against dz gives \(2\pi i\). In the last case, tangent displacement \(iz\,dt\) divided by z aligns all contributions with the imaginary axis. Clockwise traversal retains length and zero total displacement but reverses the 1/z result.</p>
<h3>Why does winding count remain?</h3>
<p>Watch a moving contour point from the origin. Its distance changes and your viewing direction turns. Final distance depends on endpoints; accumulated viewing rotation depends on the entire route. One full turn returns to the same direction while accumulating 360°.</p>
<p>Assume piecewise-smooth z(t), a≤t≤b, avoids zero. Let \(\rho(t)=|z(t)|&gt;0\) and follow a continuous angle \(\theta(t)\) without wrapping it after each reading. Write \(z(t)=\rho(t)e^{i\theta(t)}\) and differentiate:</p>
<p>\[\begin{aligned}z'(t)&amp;=\rho'(t)e^{i\theta(t)}+i\theta'(t)\rho(t)e^{i\theta(t)},\\\frac{z'(t)}{z(t)}&amp;=\frac{\rho'(t)}{\rho(t)}+i\theta'(t).\end{aligned}\]</p>
<p>The first term differentiates log-radius; the second measures viewing-direction rotation. Integrating on each smooth piece and summing gives:</p>
<p>\[\int_\gamma\frac{dz}{z}=\ln\frac{\rho(b)}{\rho(a)}+i\bigl(\theta(b)-\theta(a)\bigr).\]</p>
<p>For a closed path, endpoint radii agree and the real term is zero. Angles represent the same endpoint direction, so their difference is \(2\pi n\) for integer signed winding number n. Thus \(\oint_\gamma dz/z=2\pi i n\). A counterclockwise turn followed by a clockwise one has n=0: net rotation matters.</p>
<p>For \(z(t)=2+e^{it}\), t∈[0,2π], real part is at least one. Its continuous angle can stay in (−π/2,π/2), returning from z=3 with angle zero to the same value; the integral is zero. Moving the center to 1 gives \(z(\pi)=0\), a singularity on the contour, so the ordinary full-contour integral is no longer defined.</p>
<p><strong>Exercise.</strong> On z(t)=1+t, t∈[0,1], which contribution remains and what is its value? What net rotation follows from two counterclockwise turns and one clockwise turn?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=contour">Move the circle and follow its angles</a> · <a href="https://ftcprogrammingatlas.com/node/999478">Crossing ±180° in IMU readings</a> · <a href="https://www.math.ucdavis.edu/~romik/data/uploads/teaching/math205a-2018/complex-analysis-2018.pdf#page=36">UC Davis · Complex Analysis notes, winding number</a></p>
<h3>What if the problematic point is outside?</h3>
<p>For a unit circle centered at z=2, 1/z is holomorphic on a neighborhood of the closed disk, so Cauchy's theorem gives zero. For a circle centered at zero that hypothesis fails inside, despite finite contour values. Two counterclockwise turns, parameter t from 0 to \(4\pi\), give \(4\pi i\).</p>
<p><strong>Try the lab.</strong> Keep radius ρ and use a clockwise half-turn: \(z(t)=\rho e^{-it}\), 0≤t≤π. The ratio is −i, giving \(-\pi i\). This is an open arc; closed-contour conclusions require returning to the starting point.</p>
<p><strong>Check.</strong> Repeat with \(z=2e^{it}\), a radius-two circle. What is the integral of f(z)=z around the unit circle?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999619">Arc length and ds</a> · <a href="https://ftcprogrammingatlas.com/node/999687">Complex exponentials in oscillation</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=contour">Contour simulator</a></p>
$english$),
 (999687, $english$
<h2>When the unknown is an entire evolution</h2>
<p>A disconnected motor under viscous friction loses speed fastest initially. Equation \(\dot y=-ky\) describes its instantaneous rate, with unknown time function y and positive k in s⁻¹.</p>
<h3>Separate change from time</h3>
<p>For nonzero y, \(dy/y=-k\,dt\), giving \(\log|y|=-kt+C\). Exponentiating and imposing y(0)=y₀ gives \(y=y_0e^{-kt}\). Differentiation also verifies the zero solution temporarily excluded by division. With k=2 s⁻¹ and y₀=100 TPS, about 36.8 TPS remains after 0.5 s. For \(\dot y=-ky+c\), subtract equilibrium c/k and apply the same derivation to the deviation.</p>
<h3>A changing input</h3>
<p>For \(\dot y+ky=u(t)\), multiply by \(e^{kt}\) so the left side becomes \((e^{kt}y)'\). Integrate from 0 to t and divide by \(e^{kt}\):</p>
<p>\[y(t)=e^{-kt}y_0+\int_0^t e^{-k(t-s)}u(s)\,\mathrm ds.\]</p>
<p>The first term comes from initial state, the second accumulates input effects; older inputs are attenuated more when k&gt;0. Constant input recovers the shifted-equilibrium solution.</p>
<p>Euler gives \(y_{n+1}=y_n+h(u_n-ky_n)\). Without input, each step multiplies by 1−kh. At k=2, h=0.1 s, this is 0.8 versus exact \(e^{-0.2}\approx0.819\). At h=1.1 s it is −1.2, predicting alternating growth despite continuous decay. Check numerical method and step size before diagnosing physical instability.</p>
<h3>Three ways to advance from slope to the next value</h3>
<p>For \(\dot y=f(t,y)=-2y\), y₀=100 TPS and h=0.25 s, initial slope is −200 TPS/s. Euler holds that slope through the step and gives 50 TPS, overshooting the decrease as the real slope becomes less negative.</p>
<p>Heun, or explicit trapezoidal integration, uses the Euler prediction 50 to evaluate final slope −100, then averages it with initial slope −200. Mean −150 gives \(100-150\cdot0.25=62.5\) TPS. The Euler endpoint is a provisional slope-evaluation state.</p>
<p>RK4 evaluates four slopes: at the start; at the midpoint predicted by the first; at the midpoint predicted by the second; and at the endpoint predicted by the third. Here they are −200, −150, −162.5 and −118.75 TPS/s. Weighted mean \((k_1+2k_2+2k_3+k_4)/6\) gives about 60.677 TPS after the step versus exact \(100e^{-0.5}\approx60.653\) TPS.</p>
<table><thead><tr><th>Method</th><th>Speed after 0.25 s</th><th>Absolute error</th><th>Slope evaluations</th></tr></thead><tbody>
<tr><td>Euler</td><td>50.000 TPS</td><td>10.653 TPS</td><td>1</td></tr>
<tr><td>Heun</td><td>62.500 TPS</td><td>1.847 TPS</td><td>2</td></tr>
<tr><td>RK4</td><td>60.677 TPS</td><td>0.024 TPS</td><td>4</td></tr>
</tbody></table>
<p>For a smooth model compare h and h/2 over equal physical duration. Large differences need investigation before robot comparison. Split a step at a known input discontinuity. Intermediate slope evaluations call the model on provisional states; they are not extra encoder readings.</p>
<p><a href="https://ftcprogrammingatlas.com/node/999682">Connect simulation to the motor transfer function</a></p>
<h3>Why try an exponential solution?</h3>
<p>For \(a\ddot y+b\dot y+cy=0\), a≠0, substituting \(y=e^{\lambda t}\) leaves the nonzero exponential times \(a\lambda^2+b\lambda+c=0\).</p>
<ul><li>Distinct real roots give two exponentials with different rates, whose combination can satisfy two independent initial conditions.</li><li>For repeated root λ, substitute \(y=e^{\lambda t}z(t)\). Coefficients of z and z′ become the characteristic polynomial and its derivative at λ, both zero. Then az″=0 and \(z=C_1+C_2t\).</li><li>Conjugate roots \(\alpha\pm i\beta\) yield real functions \(e^{\alpha t}\cos(\beta t)\) and \(e^{\alpha t}\sin(\beta t)\). α controls the envelope; β controls oscillation rate.</li></ul>
<p>For \(\ddot y+4\dot y+4y=0\), repeated root is −2. Conditions y(0)=1 and y′(0)=0 give C₁=1 and C₂−2C₁=0, so \(y=(1+2t)e^{-2t}\). Pole placement targets these rates in a declared model; saturation and model mismatch can alter reality.</p>
<h3>Understand the time scale first</h3>
<p>At k=2 s⁻¹, 100 TPS has slope −200 TPS/s; 50 TPS has slope −100 TPS/s. The decline slows as less remains. Half-life solves \(e^{-kt}=1/2\), giving \(\ln2/k\approx0.347\) s. Two such intervals reduce 100 to 25 TPS, despite unequal absolute losses of 50 then 25.</p>
<h3>A constant reference moves the equilibrium</h3>
<p>Use \(\dot y=-(y-1500)/0.25\), with TPS and seconds. Equilibrium is 1500 TPS. Starting at 1100, initial slope is 1600 TPS/s; after 0.25 s, the 400 TPS deficit is about \(400/e=147\), giving about 1353 TPS. Starting at 1700 approaches from above. This first-order constant-coefficient model has one exponential deviation and alone cannot explain oscillation or overshoot after a fixed step.</p>
<h3>What do complex roots look like?</h3>
<p>Solve \(\ddot y+2\dot y+5y=0\), y(0)=1, y′(0)=0. Completing the square gives \((\lambda+1)^2=-4\), hence \(-1\pm2i\). Write \(y=e^{-t}(A\cos2t+B\sin2t)\). Initial conditions give A=1 and −A+2B=0, so B=1/2. The trigonometric part has period π s; \(e^{-t}\) shrinks the envelope.</p>
<p>In the pole lab, hold natural frequency fixed and change damping from 0.45 to 1 to 1.5. Compare overshoot and response tails. Pole placement works backwards from desired modes to nominal gains, then requires measurements. Saturation may invalidate linear-response assumptions.</p>
<p><strong>Check.</strong> What roots belong to \(\ddot y+2\dot y+5y=0\)? Why cannot one exponential satisfy arbitrary pairs of initial conditions?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999627">PI pole placement</a> · <a href="https://ftcprogrammingatlas.com/node/999682">Motor model</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=poles">Pole simulator</a></p>
$english$),
 (999688, $english$
<h2>Track a measure of distance from equilibrium</h2>
<p>A ball in a damped bowl may repeatedly approach and recede from the center while total energy decreases. Generalize this by choosing a function V(x) minimized at equilibrium and checking its change along the dynamics.</p>
<h3>A one-dimensional example</h3>
<p>For \(\dot x=-kx\), k&gt;0, choose \(V=x^2/2\), zero at equilibrium and positive elsewhere. The chain rule gives \(\dot V=x\dot x=-kx^2=-2kV\). States initially near zero remain within their initial V sublevel and approach zero. Directly, \(V(t)=V(0)e^{-2kt}\), without first solving x(t).</p>
<h3>Stability and attraction</h3>
<p>Lyapunov stability means sufficiently close initial states remain arbitrarily close; asymptotic stability additionally requires convergence. For ẋ=0, V=x²/2 stays constant: nearby states remain nearby, but nonzero states do not approach zero. A merely nonpositive derivative needs additional information for convergence.</p>
<h3>Sublevels and the checked domain</h3>
<p>Analyze a set V(x)≤c inside a region where the required derivative sign holds. Its boundary can confine initial states covered by the argument. A local proof does not automatically cover outside states, such as those causing actuator saturation. Include saturation in the model or restrict the proof to a region where it does not intervene.</p>
<h3>A negative initial state</h3>
<p>With k=0.5 s⁻¹ and x₀=−2, initial ẋ=1, so x increases. Yet V=2 and V̇=x ẋ=−2, so V decreases. Starting at +2 reverses the state derivative but gives the same V evolution. This measure treats both sides symmetrically. Sublevel V≤2 is [−2,2]; decreasing V keeps an interior trajectory there.</p>
<h3>For oscillation, include position and velocity</h3>
<p>For unit mass, spring stiffness k&gt;0 and damping c≥0, \(\ddot q=-kq-c\dot q\). Choose \(V=(kq^2+\dot q^2)/2\), elastic plus kinetic energy. Then \(\dot V=kq\dot q+\dot q(-kq-c\dot q)=-c\dot q^2\). Spring terms cancel because energy transfers between storage forms.</p>
<p>With no damping energy stays constant; positive damping dissipates energy when velocity is nonzero. At turning points q̇=0 with q≠0, V̇ is instantaneously zero but the spring produces acceleration. A convergence proof must identify which trajectories can remain in the set V̇=0.</p>
<h3>Your function determines what you can prove</h3>
<p>Consider ẋ₁=−x₁ and ẋ₂=x₂. Function V=x₁²/2 decreases but ignores the second state and is zero for all x₁=0, even far from the origin. Whole-state stability needs positivity relative to the whole state. Choosing V=(x₁²+x₂²)/2 exposes V̇=−x₁²+x₂², positive in some directions.</p>
<p>Declare the robot's complete state and equilibrium first. An integrator state can matter even when position/velocity seem near target. State the region where model and command assumptions hold before generalizing a local proof.</p>
<h3>When an MPC optimal cost becomes a Lyapunov function</h3>
<p>Continuous time examines V̇; discrete time examines \(V(x_{k+1})-V(x_k)\). Strict decrease outside equilibrium is a property of closed-loop dynamics. In MPC, a candidate is \(V_N(x)\), the minimum cost of an N-step plan from x: stage costs \(\ell(x_i,u_i)\) plus terminal cost \(V_f(x_N)\). The optimized whole-plan cost and the designer-selected terminal term play different roles.</p>
<p>Assume exact nominal dynamics, fixed constraints/costs, a feasible optimal solution and a terminal region with local law \(\kappa_f\). It preserves that region, respects constraints and decreases terminal cost by at least the stage penalty:</p>
<p>\[V_f(f(z,\kappa_f(z)))-V_f(z)\leq-\ell(z,\kappa_f(z)).\]</p>
<p>Apply the optimal first command. At the next nominal state, retain the old plan's remaining commands and append the terminal law. Common costs cancel when comparing plans. The removed first stage decreases cost; new terminal stage and terminal-cost change sum to at most zero. Reoptimization cannot cost more than this feasible candidate, so:</p>
<p>\[V_N(x_{k+1})-V_N(x_k)\leq-\ell(x_k,u_k).\]</p>
<p>If stage cost strictly penalizes state deviation and Vₙ is lower-bounded, accumulated state penalties are bounded. In the quadratic example, finite \(\sum_kx_k^2\) implies xₖ→0. Lyapunov stability additionally needs small initial state to imply sufficiently small initial cost. Near the lab origin, \(V_2(x)=5x^2/3\); it decreases and dominates x², giving the local bounds required for stability.</p>
<h3>Two terminal conditions, calculated</h3>
<p>The linked lab uses scalar dynamics xₖ₊₁=xₖ+uₖ, stage cost x²+u², two-step horizon and |u|≤0.25 m. It requires xₙ=0 and appends zero input, with zero extra terminal cost. From 0.50 m, the only feasible two-step plan is (−0.25,−0.25) m, costing 0.4375. After its first command, shifted candidate (−0.25,0) costs 0.125. The decrease 0.3125 equals the removed first stage. Reoptimization lowers cost further to \(5(0.25)^2/3\approx0.10417\).</p>
<p>Alternatively permit terminal interval |z|≤0.50, choose \(\kappa_f(z)=-z/2\) and \(V_f(z)=2z^2\). Input satisfies the 0.25 m limit and next state z/2 remains inside. Then \(V_f(z/2)-V_f(z)=-1.5z^2\), while \(\ell(z,-z/2)=1.25z^2\). The required decrease holds over the terminal interval. This allows arrival in a region where a local law can continue; the lab implements exact arrival so its optimum is hand-calculable.</p>
<p>A disturbance can make the shifted candidate infeasible from the new measured state. A large terminal penalty alone does not establish the inequality: both an admissible candidate and the cost comparison are needed. The lab's cost plot ends at the last feasible optimization.</p>
<p><strong>Exercise.</strong> With terminal cost V_f(z)=z² and the same law −z/2, does the required decrease hold? What minimum coefficient on z² makes it true?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999559">Follow the MPC plan example</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=mpc-terminal">Compare nominal and disturbed costs</a> · <a href="https://underactuated.mit.edu/trajopt.html">MIT Underactuated Robotics · MPC and Lyapunov functions</a></p>
<p><strong>Check.</strong> What sign does V̇ have for ẋ=+kx? How does undamped oscillation differ from convergence?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999558">LQR and quadratic cost</a> · <a href="https://ftcprogrammingatlas.com/node/999687">Differential-equation solutions</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=lyapunov">Simulate changes in V</a></p>
$english$)

) as translated(id,content)
on conflict (project_id,entity_type,entity_id,field_name,language) do nothing;
commit;

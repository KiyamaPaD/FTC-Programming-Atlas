-- English localization for color classification, arc length, Bezier curves, continuity and curvature.
begin;
do $validate_sources$
begin
 if exists (
  select 1 from (values
   (999594, 'f9cfbb5493b7f85f847488d726c539b5'),
   (999619, '83cedfec09d7a0fbf45d34ad085283dd'),
   (999620, 'ec835b03c255362b004fb68a4a6e4828'),
   (999621, 'f251cddbd71fe7a8f7a05b6659e4921a'),
   (999623, 'f6253bf710fb61cdb0782ce50984ede1')
  ) as expected(id,hash)
  left join public.atlas_nodes n on n.project_id='ftc-main' and n.id=expected.id
  where md5(n.content) is distinct from expected.hash
 ) then raise exception 'A Romanian source in the color and curve mathematics cohort has changed';
 end if;
end
$validate_sources$;
insert into public.atlas_translations
 (project_id,entity_type,entity_id,field_name,language,value,content_format)
select 'ftc-main','node',translated.id,'content','en',translated.content,'html'
from (values
 (999594, $english$
<h2>Color sensor mathematics: from three numbers to a decision</h2>
<p>The same element passes through the intake twice. The sensor first reads RGB = (120, 90, 30), then (60, 45, 15). All channels halved, but their proportions stayed the same. Separate <strong>how much signal is present</strong> from <strong>the proportions of its color channels</strong>.</p>
<h2>1. Normalize RGB by the channel sum</h2>
<p>Let \(T=R+G+B\). When the signal is sufficient, calculate:</p>
<p>\[(r,g,b)=\left(\frac{R}{T},\frac{G}{T},\frac{B}{T}\right),\qquad r+g+b=1.\]</p>
<table><caption>Illustrative readings and their proportions</caption><thead><tr><th>Measured RGB</th><th>Sum T</th><th>Normalized RGB</th><th>Observation</th></tr></thead><tbody>
<tr><td>(120, 90, 30)</td><td>240</td><td>(0.500, 0.375, 0.125)</td><td>First reading</td></tr>
<tr><td>(60, 45, 15)</td><td>120</td><td>(0.500, 0.375, 0.125)</td><td>Same proportions</td></tr>
<tr><td>(4, 3, 1)</td><td>8</td><td>(0.500, 0.375, 0.125)</td><td>Perfect match, weak signal</td></tr>
</tbody></table>
<p>A common positive multiplier cancels from the fractions. Ambient light may add different signals to different channels, while a channel can reach the sensor's reporting ceiling. Normalization does not correct those effects. Keep \(T\) to check signal strength, reject \(T=0\) before division and calibrate a minimum with the sensor mounted. FTC SDK <code>getNormalizedColors()</code> returns sensor-scaled readings. To obtain classifier coordinates summing to one, still divide R, G and B by their sum. <a href="https://github.com/FIRST-Tech-Challenge/FtcRobotController/blob/master/FtcRobotController/src/main/java/org/firstinspires/ftc/robotcontroller/external/samples/RobotAutoDriveToLine_Linear.java">The official FIRST example</a> demonstrates reading the sensor.</p>
<h2>2. Euclidean and Manhattan distances</h2>
<p>A prototype is a representative reading for a class, for example the mean of normalized readings from labeled elements. Calculate channel differences \(\Delta r,\Delta g,\Delta b\) from each prototype. Manhattan distance adds their absolute values, like travel along perpendicular streets. Euclidean distance uses three-dimensional Pythagoras, like a straight line.</p>
<p>\[d_1=|\Delta r|+|\Delta g|+|\Delta b|,\qquad d_2=\sqrt{(\Delta r)^2+(\Delta g)^2+(\Delta b)^2}.\]</p>
<p>For reading \(Q=(0.400,0.350,0.250)\), these prototypes illustrate different rankings:</p>
<table><caption>One reading, two rankings</caption><thead><tr><th>Prototype</th><th>Normalized RGB</th><th>Difference from Q</th><th>Manhattan</th><th>Euclidean</th></tr></thead><tbody>
<tr><td>A</td><td>(0.480, 0.270, 0.250)</td><td>(+0.080, −0.080, 0)</td><td><strong>0.160</strong></td><td>0.1131</td></tr>
<tr><td>B</td><td>(0.444, 0.394, 0.162)</td><td>(+0.044, +0.044, −0.088)</td><td>0.176</td><td><strong>0.1078</strong></td></tr>
</tbody></table>
<div data-atlas-embed="media" data-atlas-id="384" contenteditable="false"></div>
<p>Manhattan selects A; Euclidean selects B. Choose using performance on labeled readings excluded from calibration. Squared Euclidean distance preserves ranking while avoiding the square root, but thresholds need consistent units: \(d_2\leq0.10\) becomes \(d_2^2\leq0.01\). Recalibrate a margin between distances when changing to squared distances.</p>
<h2>3. Low saturation: approaching gray</h2>
<p>For HSV saturation, let \(M\) be the largest channel and \(m\) the smallest. For \(M&gt;0\), \(S=(M-m)/M\). Reading (120, 90, 30) gives \(S=0.75\); (52, 50, 48) gives \(S=4/52\approx0.077\). The second is nearly neutral, so a small gain change or reflection can alter which channel dominates.</p>
<p>A saturation threshold helps when desired classes are colored and gray/white/black are background. If white is a valid class, handle neutral classes separately. <strong>Low HSV saturation and channel clipping are different:</strong> low saturation means similar channel values; clipping means the sensor can no longer report an increase in one or more channels.</p>
<h2>4. When to answer “unknown”</h2>
<ol><li><strong>Insufficient signal:</strong> reject a low sum before normalization. A distance/presence sensor can first confirm that the element is in the reading zone.</li><li><strong>Nearly neutral color:</strong> apply a saturation threshold only to classes where it makes sense.</li><li><strong>Far from every class:</strong> reject when the smallest distance \(d_{\min}\) exceeds \(\tau\). Nearest does not guarantee membership.</li><li><strong>Nearly tied classes:</strong> reject when the second-smallest distance minus the smallest is below margin \(\delta\). The Euclidean example has a margin of about 0.0054. With illustrative \(\delta=0.01\), Q is rejected although B wins.</li></ol>
<h3>Measure hue differences on a circle</h3>
<p>On a clock, 11 is one step from 12. Cutting the circle and laying out its values in a line hides that neighborhood. Hue behaves similarly. In the camera representation used here, OpenCV encodes a turn in 180 steps, from 0 to 179. For valid hue codes \(h_1,h_2\), compare both directions:</p>
<p>\[d=|h_1-h_2|,\qquad d_H=\min(d,180-d).\]</p>
<p>For 178 and 2, the ordinary difference is 176, but crossing 179 and 0 takes four steps, equivalent to 8°. For 5 and 20, the shortest distance is 15 steps. If hue is expressed in degrees, use period 360 instead. Normalized RGB prototypes remain points in RGB space and use their ordinary channel distances.</p>
<h3>Why nearby hue can be weak evidence</h3>
<p>Consider nearly gray readings \((100,99,98)\) and \((100,98,99)\). Their maximum is unchanged and \(M-m=2\). With red maximal and positive channel spread, hue in degrees is \(60(G-B)/(M-m)\), wrapped to \([0,360)\). The numerators are +1 and −1, giving 30° and 330°: a circular difference of 60° from changing G and B by one unit each. Both saturations are \(2/100=0.02\). Hue is sensitive because its denominator is small. If all channels coincide, hue carries no distinct color information.</p>
<p>For colored classes, check sufficient signal and saturation before comparing hue to a prototype. Calibrate thresholds using held-out data. Neutral classes may require cues other than hue. Circular hue distance is only one part of classification.</p>
<p><strong>Exercise.</strong> Find the circular distance between 177 and 4. Compare two scenes with that same hue distance but S=40 and S=220. Which passes S=100?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=hue-circular-mask">Compare hue distance and saturation in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999504">Build the red mask in OpenCV</a> · <a href="https://docs.opencv.org/4.x/de/d25/imgproc_color_conversions.html">OpenCV RGB–HSV conversion</a></p>
<h2>5. Intake mini-lab</h2>
<p>Log R, G, B, sum, saturation, the two smallest distances and the decision. Collect several labeled passes for each element type and empty-intake readings. Hold out entire passes for evaluation rather than splitting consecutive frames from one pass between calibration and test. Repeat at realistic distances and orientations. Count wrong classifications and unknown results separately. Validate decisions on the robot before automatically linking them to a mechanism setting.</p>
<p><strong>Thirty-second check.</strong> Readings (120, 90, 30) and (4, 3, 1) normalize identically. Which can be rejected for weak signal? The one with sum 8, if it falls below your calibrated threshold. Distance alone misses that difference.</p>
$english$),
 (999619, $english$
<h2>An integral that measures a path</h2>
<p>Imagine laying a thread exactly along a curve. Approximate its length by joining sampled points with segments. Pythagoras gives each segment length from \(\Delta x\) and \(\Delta y\). For a short step, \(\Delta x\approx x'(u)\Delta u\) and \(\Delta y\approx y'(u)\Delta u\), so the square root comes from a hypotenuse.</p>
<p>Let \(s(u)\) be accumulated length through parameter \(u\), with \(q\) traversing intermediate values. The limit of these sums is the arc-length integral, a scalar line integral of the constant function 1:</p>
<p>\[s(u)=\int_0^u\sqrt{x'(q)^2+y'(q)^2}\,\mathrm dq.\]</p>
<p>In \(\int_C1\,\mathrm ds\), \(\mathrm ds\) represents elementary distance along \(C\). Reversing traversal leaves total length unchanged. Integrating a wire's density \(\rho(x,y)\) instead gives mass by accumulating \(\rho\,\mathrm ds\); using factor 1 gives length.</p>
<h3>What changes when traversing backwards?</h3>
<p>Here \(q\) is the cursor, \(u\) its stopping position and \(s(u)\) the accumulated distance. A path parameter may be dimensionless. With x and y in inches, their derivatives have units of inches per parameter unit. A small piece has length \(\sqrt{x'(q)^2+y'(q)^2}\,|\Delta q|\), positive even when the cursor moves backwards.</p>
<p>Reversing four sampled chords changes each difference to \((-\Delta x,-\Delta y)\), preserving every length. Continuously, define \(\widetilde\gamma(q)=\gamma(1-q)\) on \([0,1]\). The derivative changes sign but keeps its norm at corresponding points. Simply swapping bounds in the same real integral gives a negative value; physical return length uses the reversed parameterization.</p>
<h3>Half of what?</h3>
<p>The Bézier with controls \((0,0),(0,0),(12,0)\) is \((12u^2,0)\): a straight line traversed nonuniformly in u. At \(u=0.5\), only 3 of 12 inches have been covered. On \([0,1]\), parametric speed is \(24u\), so \(s(u)=12u^2\). Half-distance occurs at \(u=\sqrt{1/2}\approx0.707\). The initial derivative is zero; length remains defined, but the curvature formula requires nonzero parametric speed.</p>
<p>For physical time \(\tau\), the chain rule gives forward speed \(\lVert B'(u)\rVert\,\mathrm du/\mathrm d\tau\). For constant speed v, set \(s=v\tau\) and solve \(s(u)=v\tau\). A robot usually needs an accelerating/braking distance law \(s(\tau)\) for realistic departure and arrival.</p>
<h3>From integral to code</h3>
<p>In the source version discussed here, Pedro core 3.0.2 <code>BezierCurve</code> uses numerical subdivision. It compares an endpoint chord with two chords through the midpoint and subdivides where the difference is large enough. A parameter–length table supports search and interpolation. The midpoint criterion and depth limit make it an approximation. The checked tag uses <code>pathCompletion(u)</code> and <code>parameter(fraction)</code>, while web examples use <code>getPathCompletion</code> and <code>getT</code>. Check your installed dependency's API for compiling code.</p>
<p>Road Runner core 1.0.1 numerically integrates the derivative norm and inverts accumulated lengths through table interpolation. Its method compares Simpson-type estimates on subdivided intervals. Both transform geometry into distance using different numerical methods.</p>
<h3>Integrate speed with trapezoids and Simpson's rule</h3>
<p>For controls (0,0), (6,8), (12,0), \(B(u)=(12u,16u(1-u))\) and \(g(u)=\sqrt{12^2+(16-32u)^2}\), in inches per parameter unit. Length is area under g on [0,1]. Approximating that area and summing chords of B approach the same length using different geometric objects.</p>
<p>With two equal subintervals, \(h=0.5\) and \(g(0)=20\), \(g(0.5)=12\), \(g(1)=20\). Trapezoids give \(h(20/2+12+20/2)=16\) in. Simpson integrates the parabola through those samples; weights 1,4,1 give \((h/3)(20+4\cdot12+20)=14.66667\) in. Four subintervals give about 14.94814 in, closer to the reference 14.9437553 in.</p>
<p>Composite Simpson requires an even number of equally spaced subintervals. Refining from two to four shows convergence behavior; a difference between approximations is an indicator rather than a guaranteed error bound. For a guaranteed Bézier enclosure use chord–control-polygon bounds below. Also test a straight line with constant parametric speed: g is horizontal and both integration rules exactly recover its rectangular area even with a large step.</p>
<p><a href="https://ftcprogrammingatlas.com/node/999687">Compare graph integration and differential-equation integration</a></p>
<h3>Choosing precision and recovering the parameter</h3>
<p>For each Bézier portion, the endpoint chord is a lower length bound and the control polygon length is an upper bound. The upper bound follows by integrating the derivative norm and applying the triangle inequality to nonnegative Bernstein terms. Subdivide with De Casteljau and sum lower and upper bounds separately. Once their total gap is below your tolerance in inches or centimeters, length lies inside that interval. Limit recursion depth separately and report if tolerance was not reached.</p>
<p>To invert \(s(u)\), binary-search the requested distance between consecutive accumulated table entries, then interpolate u. Define a convention for equal-distance entries, such as the first u reaching that distance. A constant curve has zero length and no unique inverse. An isolated stationary point may leave s strictly increasing overall, yet division by parametric speed there remains problematic. A table search avoids that weakness of an unprotected Newton step.</p>
<h3>Check with four segments</h3>
<p>Sample the Bézier \((0,0),(6,8),(12,0)\) at \(u=0,1/4,1/2,3/4,1\), obtaining \((0,0),(3,3),(6,4),(9,3),(12,0)\). The outer chords have length \(\sqrt{18}\) and the inner ones \(\sqrt{10}\). Their sum is \(2(\sqrt{18}+\sqrt{10})\approx14.81\) in, compared with the single endpoint chord's 12 in. Eight chords give 14.91038 in. Integrating speed gives reference 14.9437553 in: errors are about 0.13392 in with four chords, 0.03338 in with eight and 0.00000814 in with 512.</p>
<p>The lab lets you choose one to 512 chords. Start with one, then four and eight to reproduce the values. Its chord approximation is independent of the libraries' internal methods.</p>
<p><strong>Continue:</strong> <a href="https://ftcprogrammingatlas.com/node/999623">Curvature and lateral acceleration</a></p>
<h3>From derivation to experiment</h3><ul><li><a href="https://ftcprogrammingatlas.com/study-library.html?view=formulas&amp;entry=arc">Arc-length reference</a></li><li><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=autonomy">Curve simulator</a></li></ul>
$english$),
 (999620, $english$
<h2>Bézier curves built from segments</h2>
<p>Place A and B on paper. A point one quarter of the way from A to B is A plus one quarter of the vector B − A. Generalize this as \(L_u(A,B)=A+u(B-A)\), where u is the segment fraction from 0 to 1. Apply the same rule to X and Y.</p>
<p>Now take \(P_0,P_1,P_2\). Mark fraction u on both \(P_0P_1\) and \(P_1P_2\), then mark fraction u again on the segment joining those new points. As u varies, the result traces a curve. This repeated interpolation is <strong>De Casteljau's algorithm</strong>.</p>
<h3>Where do 1, 2, 1 come from?</h3>
<p>Write \(a=1-u\), \(b=u\). The first points are \(aP_0+bP_1\) and \(aP_1+bP_2\). Interpolating again gives \(a(aP_0+bP_1)+b(aP_1+bP_2)\). There are two contributions to \(P_1\), each with coefficient ab. Substitution gives:</p>
<p>\[B(u)=(1-u)^2P_0+2u(1-u)P_1+u^2P_2.\]</p>
<p>At each level, choose a left contribution with factor \(1-u\) or a right one with factor u. Reaching \(P_i\) after n levels requires i right choices, possible in \(\binom ni\) ways. Thus:</p>
<p>\[B(u)=\sum_{i=0}^n\binom ni(1-u)^{n-i}u^iP_i.\]</p>
<p>Weights are nonnegative on \([0,1]\) and sum to \(((1-u)+u)^n=1\). The curve is a weighted average lying in the controls' convex hull, like the region inside an elastic band around them. At u=0 only \(P_0\) remains; at u=1 only \(P_n\).</p>
<h3>A control point the robot does not visit</h3>
<p>Use \((0,0),(6,8),(12,0)\) inches. At \(u=1/2\), intermediate points are \((3,4)\) and \((9,4)\), producing \((6,4)\). A handle at \((6,8)\) does not establish clearance above an obstacle at \((6,5)\). Check the actual curve and chassis footprint.</p>
<p>The equations are \(x=12u\), \(y=16u(1-u)\). Substitute \(u=x/12\) to get \(y=4x/3-x^2/9\), for \(0\leq x\leq12\). This explicit graph works because x grows linearly. A turning-back curve may have multiple Y values for one X, all still represented by its parameterization.</p>
<h3>Split a curve without changing its shape</h3>
<p>Suppose the route is correct and you want a checkpoint at one quarter of its <em>parameter</em>. The two resulting pieces should reproduce the same geometry. Guessing new controls changes the shape; De Casteljau supplies exact controls.</p>
<p>Choose \(a\in(0,1)\). Interpolate along both control-polygon segments as when finding \(B(a)\). Call the intermediate points L and R, and the final one M:</p>
<p>\[L=(1-a)P_0+aP_1,\qquad R=(1-a)P_1+aP_2,\qquad M=(1-a)L+aR.\]</p>
<p>The left controls are \((P_0,L,M)\), and the right controls \((M,R,P_2)\). Their common endpoint \(M=B(a)\) lies on the curve; L and R control direction around the cut.</p>
<p>For local parameter \(t\in[0,1]\) on the left piece, original parameter is \(u=at\). Expanding the left curve's coefficient of \(P_0\) gives:</p>
<p>\[(1-t)^2+2t(1-t)(1-a)+t^2(1-a)^2=(1-at)^2.\]</p>
<p>The coefficient of \(P_2\) is \(a^2t^2\), since it enters only through M. Weights sum to one, so the remaining coefficient is \(2at(1-at)\). This exactly reconstructs \(B(at)\). For the right piece, reverse the original control order, apply the same reasoning with fraction \(1-a\), then reverse the resulting controls. Its original parameter is \(u=a+(1-a)t\).</p>
<p>For the example cut at \(a=1/4\), \(L=(1.5,2)\), \(R=(7.5,6)\) and \(M=(3,3)\) inches. At the right piece's local midpoint, original parameter is \(u=1/4+(3/4)(1/2)=5/8\). Both representations give \((7.5,3.75)\) inches.</p>
<p>Pedro Pathing documentation for <code>Paths.curve()</code> uses the first and last points as endpoints and interior points as controls. Represent the split with two curves using these controls. Subdivision preserves geometry; separately check heading, speed and stop configuration when crossing the join. To find half the traveled distance, use arc length rather than assuming half the parameter.</p>
<p><strong>Exercise.</strong> Find both sets of controls for \(a=1/2\). Which original parameter corresponds to local \(t=1/4\) on the left piece?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=bezier-join">Move the cut in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999621">Check tangent and curvature at the join</a> · <a href="https://pedropathing.com/docs/pathing/reference/beziercurves">Pedro Pathing · Bézier controls</a></p>
<p><strong>Continue:</strong> <a href="https://ftcprogrammingatlas.com/node/999630">The tangent of a Bézier curve</a></p>
$english$),
 (999621, $english$
<h2>What happens where two curves join?</h2>
<p>Join a rightward segment to an upward one. Their endpoints meet, but crossing the corner at nonzero speed would require an instantaneous velocity-direction change. Finite acceleration requires rounding the corner or slowing to zero.</p>
<table><thead><tr><th>Continuity</th><th>Check at the join</th></tr></thead><tbody>
<tr><td>\(C^0\)</td><td>Endpoints coincide.</td></tr>
<tr><td>\(G^1\)</td><td>Nonzero tangent vectors point in the same direction and sense; magnitudes may differ.</td></tr>
<tr><td>\(C^1\)</td><td>First derivatives match as vectors in the chosen parameterization.</td></tr>
<tr><td>\(G^2\)</td><td>For regular planar curves, tangent direction and signed curvature match after arc-length parameterization.</td></tr>
<tr><td>\(C^2\)</td><td>First and second derivatives match in the chosen parameterization.</td></tr>
</tbody></table>
<p>A segment (0,0) → (4,0) has derivative \((4,0)\) in its own 0–1 parameter; (4,0) → (10,0) has \((6,0)\). Their join is \(G^1\), while these local derivatives differ. Using distance in inches as parameter makes both derivatives \((1,0)\). This explains why Road Runner reparameterizes by arc length before comparing segment tangents.</p>
<p>Also check heading. The center path can have a matching tangent while robot orientation switches abruptly between rotation and fixed heading. Tangential acceleration comes from speed change; normal acceleration comes from curvature. Time variation of acceleration is <em>jerk</em>. A geometrically smooth route can still have a time profile with abrupt acceleration changes.</p>
<h3>One curve, two local parameters</h3>
<p>Split the preceding Bézier parabola at \(B(1/4)=(3,3)\). Its geometry is unchanged, but each piece gets a local 0–1 parameter. The first maps a quarter of the original interval onto a full unit, the second three quarters. Their parameter derivatives can therefore differ at a perfectly smooth geometric join.</p>
<p>Let \(B_L(t)=B(at)\) and \(B_R(t)=B(a+(1-a)t)\). By the chain rule, at left t=1 and right t=0:</p>
<p>\[B_L'(1)=aB'(a),\qquad B_R'(0)=(1-a)B'(a).\]</p>
<p>For \(a=1/4\), \(B'(1/4)=(12,8)\). The local derivatives are \((3,2)\) and \((9,6)\) inches per parameter unit. Their direction agrees: \(G^1\). Their values differ: concatenation in those local parameters is not \(C^1\). In the original parameter, both sides have derivative \((12,8)\). Always specify the parameter used for a continuity claim.</p>
<h3>A common tangent can hide a curvature jump</h3>
<p>For a regular curve, dividing \(B'\) by \(\lVert B'\rVert\) gives unit tangent direction. Signed curvature measures that direction's rotation per unit distance. In the plane:</p>
<p>\[\kappa=\frac{\det(B',B'')}{\lVert B'\rVert^3}.\]</p>
<p>Subdivision multiplies the first derivative by positive c and the second by \(c^2\), where c is a or 1−a. Numerator and denominator both gain factor \(c^3\), preserving curvature at corresponding points. The unmodified join is therefore \(G^2\), although local second derivatives are \((0,-2)\) and \((0,-18)\).</p>
<p>Now change only the right piece's final endpoint from \((12,0)\) to \((12,6)\). Its start \((3,3)\) and first control \((7.5,6)\) remain unchanged. The quadratic start derivative stays \((9,6)\), twice the vector between them. The right second derivative becomes \((0,-6)\). Right curvature is now one third of its original signed value. The join retains \(G^1\) and loses \(G^2\).</p>
<p>At continuous nonzero physical speed, signed lateral acceleration is \(v^2\kappa\), so a curvature jump produces a jump in that component. Heading can have its own profile, while tangential acceleration continuity also depends on the speed's time profile. Road Runner 1.0 builder guidance discusses tangent/heading joins and cases requiring a stop. These examples show geometric diagnostics applicable across libraries.</p>
<p><strong>Exercise.</strong> Choose \(a=1/2\) without changing the endpoint. What are the left and right derivatives? At that same cut, change the final point and determine which of \(C^1\) and \(G^2\) survives.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=bezier-join">Compare curvature on both sides in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999620">Derive the split control points</a></p>
<p><a href="https://rr.brott.dev/docs/v1-0/guides/continuity/">Road Runner continuity guide</a> · <a href="https://ftcprogrammingatlas.com/node/999623">Curvature and lateral acceleration</a></p>
$english$),
 (999623, $english$
<h2>How quickly does the tangent turn?</h2>
<p>A line keeps its direction regardless of distance traveled. On a circle of radius R, arc length s rotates the tangent by s/R radians. Curvature is therefore 1/R: smaller-radius turns have greater curvature. Apply the same question locally on a regular curve: how many radians does tangent angle \(\theta\) change per unit distance?</p>
<p>\[\kappa=\frac{\mathrm d\theta}{\mathrm ds}.\]</p>
<p>Write \(B'(u)=(a,b)\). A small step changes this vector by \((a',b')\Delta u\). Its component along the left normal \((-b,a)/\sqrt{a^2+b^2}\) produces rotation. Project onto that normal and divide by tangent magnitude to obtain \(\theta'(u)=(ab'-ba')/(a^2+b^2)\). Divide again by \(s'(u)=\sqrt{a^2+b^2}\) to express change per inch rather than per u:</p>
<p>\[\kappa(u)=\frac{x'y''-y'x''}{(x'^2+y'^2)^{3/2}}.\]</p>
<p>With Y upwards and counterclockwise positive, positive curvature indicates a left turn and negative curvature a right turn. For \(x=12u\), \(y=16u(1-u)\), at \(u=1/2\) the derivatives are \(x'=12,y'=0,x''=0,y''=-32\). Thus \(\kappa=-2/9\,\mathrm{in}^{-1}\), with local radius \(1/|\kappa|=4.5\,\mathrm{in}\). For a graph \(y=f(x)\), choose u=x to obtain \(f''/(1+f'^2)^{3/2}\).</p>
<p>At speed v, velocity direction changes at rate \(\kappa v\), giving normal acceleration magnitude \(v^2|\kappa|\). Doubling speed quadruples normal acceleration on the same curve. At radius 4.5 in and speed 18 in/s, it is 72 in/s². This is a kinematic demand; measure the chassis's actual limit. The formula alone does not predict mecanum grip or slip.</p>
<p>In <a href="https://ftcprogrammingatlas.com/autonomy-lab.html">the lab</a>, flatten the parabola and watch curvature approach zero. <a href="https://github.com/Pedro-Pathing/PedroPathing/blob/v3.0.2/core/src/main/java/com/pedropathing/paths/curves/bezier/BezierCurve.java">Pedro 3.0.2 source</a> · <a href="https://github.com/acmerobotics/road-runner/blob/v1.0.1/road-runner/core/src/main/kotlin/com/acmerobotics/roadrunner/Curves.kt">Road Runner 1.0.1 curve source</a></p>
<h3>Braking and turning require two acceleration components</h3>
<p>Braking changes speed magnitude along the route, while turning changes its direction even at constant speed. Separate them using perpendicular tangent and left-normal vectors.</p>
<p>Let s be traveled distance, t physical time, \(v=\mathrm ds/\mathrm dt\) forward speed, T(s) the unit tangent and N(s) the left unit normal. Velocity is vT and signed curvature gives \(\mathrm dT/\mathrm ds=\kappa N\). Apply the product and chain rules:</p>
<p>\[\frac{\mathrm d}{\mathrm dt}(vT)=\frac{\mathrm dv}{\mathrm dt}T+v^2\kappa N.\]</p>
<p>The first component \(a_T\) is negative during braking. The signed normal component \(a_N=v^2\kappa\) is negative in a right turn. Pythagoras gives total magnitude: 48 in/s² laterally and 24 in/s² braking require \(\sqrt{48^2+24^2}\approx53.67\,\mathrm{in/s^2}\). Meeting separate component limits differs from meeting a total-acceleration limit. Mecanum behavior also depends on chassis-frame direction and individual wheel contributions.</p>
<h3>From curvature to a speed limit</h3>
<p>Choose a positive lateral test limit \(A_N\) in in/s². From \(v^2|\kappa|\leq A_N\), the maximum speed imposed by this component alone is:</p>
<p>\[v_{\mathrm{lateral}}=\sqrt{\frac{A_N}{|\kappa|}},\qquad |\kappa|&gt;0.\]</p>
<p>Zero curvature imposes no speed limit from this condition, though motor limits or a required stop still apply. For radius 12 in and \(A_N=48\,\mathrm{in/s^2}\), speed is \(\sqrt{48\cdot12}=24\,\mathrm{in/s}\). Reducing radius to 3 in reduces allowed speed to 12 in/s. Lab values come from its model; estimate robot limits with repeated trials on the actual surface and unchanged chassis configuration.</p>
<p>A lower limit at the next point cannot be met instantaneously. Braking from 24 to 12 in/s at constant 24 in/s² needs \((24^2-12^2)/(2\cdot24)=9\,\mathrm{in}\) in the scalar model. If the limit appears five inches ahead, slowing had to begin earlier. The trajectory lesson derives this rule and applies it in both directions along the path.</p>
<p><strong>Exercise.</strong> At constant speed, what happens to lateral acceleration when radius halves? From 18 in/s, how far before a 12 in/s limit must braking begin at 24 in/s²?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=path-speed-budget">Vary radius and inspect the speed profile</a> · <a href="https://ftcprogrammingatlas.com/node/999625">See how heading can impose another speed limit</a> · <a href="https://openstax.org/books/calculus-volume-3/pages/3-4-motion-in-space">OpenStax · tangential and normal acceleration</a></p>
<h3>Calculate curvature along the route</h3><ul><li><a href="https://ftcprogrammingatlas.com/study-library.html?view=formulas&amp;entry=curvature">Curvature and normal acceleration reference</a></li></ul>
$english$)

) as translated(id,content)
on conflict (project_id,entity_type,entity_id,field_name,language) do nothing;
with labels(kind,id,node_id,title,copy) as (values
 ('media',384,999594,$english$One reading, two rankings$english$,$english$Projection onto the first two coordinates. Both distances in the table also use the third coordinate, b = 1 − r − g.$english$)
)
insert into public.atlas_translations
 (project_id,entity_type,entity_id,field_name,language,value,content_format)
select 'ftc-main',l.kind,l.id,v.field,'en',v.value,'plain'
from labels l cross join lateral (values
 ('title',l.title),(case when l.kind='snippet' then 'description' else 'caption' end,l.copy)
) as v(field,value)
where (l.kind='snippet' and exists (
 select 1 from public.atlas_node_code_snippets s
 where s.project_id='ftc-main' and s.id=l.id and s.node_id=l.node_id
)) or (l.kind='media' and exists (
 select 1 from public.atlas_node_media m
 where m.project_id='ftc-main' and m.id=l.id and m.node_id=l.node_id
))
on conflict (project_id,entity_type,entity_id,field_name,language) do nothing;
commit;

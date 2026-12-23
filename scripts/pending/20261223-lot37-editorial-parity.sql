-- LOT 37 — 2026-12-23 — PENDING, NOT APPLIED
-- Global nodes 999503, 999552, 999696. 206 translated fragments, 416 HTML/math tokens preserved.
-- The two Supabase confirmations expired. Readback verified old values unchanged.
-- Requires normal authorized execution; exact old hash and team-content guards abort if data drifted.
-- Progress remains 24/183 applied until verified execution.
begin;

create temporary table atlas_en_seed_pairs on commit drop as
select t.id node_id,g.id public_id,g.project_id,t.team_id
from public.atlas_team_nodes t
join public.atlas_nodes g on g.id=t.source_public_node_id and g.project_id=t.project_id
join public.atlas_teams b on b.id=t.team_id and b.project_id=t.project_id
where t.project_id='ftc-main' and b.slug='infotronx-19119' and g.id in (999503,999552,999696)
  and t.title=g.title and t.content_format=g.content_format
  and t.source_snapshot->>'content'=g.content
  and t.source_snapshot->>'title'=g.title;

create temporary table atlas_en_seed_assets on commit drop as
with all_pairs as (
  select 'code' kind,g.id public_asset_id,t.id team_asset_id,p.node_id
  from atlas_en_seed_pairs p
  join public.atlas_node_code_snippets g on g.project_id=p.project_id and g.node_id=p.public_id
  join public.atlas_team_node_code_snippets t on t.project_id=p.project_id and t.team_id=p.team_id and t.node_id=p.node_id
    and (t.language,t.title,t.description,t.code,t.sort_order) is not distinct from
        (g.language,g.title,g.description,g.code,g.sort_order)
  union all
  select 'media',g.id,t.id,p.node_id
  from atlas_en_seed_pairs p
  join public.atlas_node_media g on g.project_id=p.project_id and g.node_id=p.public_id
  join public.atlas_team_node_media t on t.project_id=p.project_id and t.team_id=p.team_id and t.node_id=p.node_id
    and (t.media_type,t.external_url,t.storage_path,t.title,t.caption,t.sort_order) is not distinct from
        (g.media_type,g.external_url,g.storage_path,g.title,g.caption,g.sort_order)
  union all
  select 'file',g.id,t.id,p.node_id
  from atlas_en_seed_pairs p
  join public.atlas_node_files g on g.project_id=p.project_id and g.node_id=p.public_id
  join public.atlas_team_node_files t on t.project_id=p.project_id and t.team_id=p.team_id and t.node_id=p.node_id
    and (t.original_name,t.relative_path,t.mime_type,t.file_size,t.title,t.description,t.sort_order) is not distinct from
        (g.original_name,g.relative_path,g.mime_type,g.file_size,g.title,g.description,g.sort_order)
), checked as (
  select *,
    count(*) over(partition by kind,public_asset_id,node_id) as public_matches,
    count(*) over(partition by kind,team_asset_id,node_id) as team_matches
  from all_pairs
)
select kind,public_asset_id,team_asset_id,node_id from checked
where public_matches=1 and team_matches=1;

-- Remap exact paired assets; never discard an unmapped embed. Null signals skip.
-- Preserve the surrounding HTML, math, and link text exactly.
create function pg_temp.atlas_en_seed_remap(p_body text,p_node bigint,p_team bigint)
returns text language plpgsql set search_path to pg_catalog,public,pg_temp as $fn$
declare
  body text:=p_body;
  item text[];
  mapped bigint;
  link record;
begin
  if body is null then return null; end if;
  for item in select distinct m from regexp_matches(body,
    '(data-atlas-embed="(code|media|file)"[[:space:]]+data-atlas-id=")([0-9]+)(")', 'gi') m
  loop
    select team_asset_id into mapped from pg_temp.atlas_en_seed_assets
      where kind=item[2] and public_asset_id=item[3]::bigint and node_id=p_node;
    if mapped is null then return null; end if;
    body:=replace(body,item[1]||item[3]||item[4],item[1]||'ATLAS_TMP_EN_SEED_'||mapped||item[4]);
  end loop;
  body:=replace(body,'data-atlas-id="ATLAS_TMP_EN_SEED_','data-atlas-id="');
  for link in select source_public_node_id,id from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=p_team and source_public_node_id is not null
  loop
    body:=regexp_replace(body,'href="(?:https://ftcprogrammingatlas[.]com)?/node/'||link.source_public_node_id||'(/[^"#? ]*)?"',
      format('href="/#team-%s-node-%s"',p_team,link.id),'g');
  end loop;
  body:=regexp_replace(body,'href="([^" ]*study-library[.]html[?][^"]*)"',
    format('href="\1&amp;team=%s"',p_team),'g');
  return body;
end
$fn$;


-- Verify that each currently imported team English body equals the prior Global body.
create temporary table atlas_review_before on commit drop as
select p.*,t.title ro_title,t.content ro_content,t.english_title previous_en_title,t.english_content previous_en_body, t.english_source_hash previous_source_hash
from atlas_en_seed_pairs p
join public.atlas_team_nodes t on t.id=p.node_id and t.team_id=p.team_id and t.project_id=p.project_id
join public.atlas_nodes g on g.id=p.public_id and g.project_id=p.project_id
join public.atlas_translations e on e.entity_id=p.public_id and e.project_id=p.project_id and e.entity_type='node' and e.field_name='content' and e.language='en'
where pg_temp.atlas_en_seed_remap(g.content,t.id,t.team_id)=t.content
and pg_temp.atlas_en_seed_remap(e.value,t.id,t.team_id)=t.english_content;
do $guard$
begin
 if (select count(*) from pg_temp.atlas_review_before) <> 3 then raise exception 'Three exact InfotronX matches required'; end if;
 perform 1 from public.atlas_team_nodes t join pg_temp.atlas_review_before p on t.id=p.node_id and t.team_id=p.team_id and t.project_id=p.project_id for update of t;
end $guard$;
do $sf_parity$
declare affected integer;
begin
 perform 1 from public.atlas_nodes where project_id='ftc-main' and id=999503 and md5(content)='46542add3ed71b5b820f6c0c59fc6bc3' for update;
 if not found then raise exception 'RO content changed for node 999503'; end if;
 update public.atlas_translations set value=$en_lot37$<h2>AprilTag Geometry — camera pose, ftcPose and robotPose</h2><p>AprilTag transforms the projected shape of a known landmark into a geometric estimate. To use that estimate, you must know which object is localized, relative to which origin, in which units and at what instant. “Pose” is not a single universal coordinate system.</p><h2>1. From four corners to position</h2><p>A tag has known physical geometry. The camera sees the projection of corners in pixels; the solver uses camera calibration and tag size to estimate relative position/orientation. In the simplified pinhole model, \[u=f_x\frac{X}{Z}+c_x,\qquad v=f_y\frac{Y}{Z}+c_y\]. fx/fy are focal lengths in pixels, cx/cy the principal point, and X/Y/Z are in the optical frame used by that model.</p><p>If the actual tag size is configured incorrectly, the distance scale will be wrong. If you change resolution without appropriate calibration, the pixel-to-ray relationship changes. Blur, difficult angles and small tags add uncertainty; correctly reading the ID does not guarantee a perfect position.</p><h2>2. Three poses and multiple frames</h2><table><thead><tr><th>Value</th><th>What it describes</th><th>Caution</th></tr></thead><tbody><tr><td>rawPose</td><td>The estimate in the solver/optical convention.</td><td>Do not combine it directly with FTC axes.</td></tr><tr><td>ftcPose</td><td>Target relative to camera in the FTC convention.</td><td>X right, Y forward, Z up in the convention described by FTC.</td></tr><tr><td>robotPose</td><td>The robot in the global frame defined by metadata.</td><td>Requires available global geometry and correct camera pose.</td></tr><tr><td>Pedro / RR Pose</td><td>The state in your project's convention.</td><td>Explicit conversion of origin, axes, units and heading.</td></tr></tbody></table><p>In the usual OpenCV optical frame, X points right, Y down, Z forward. The difference from ftcPose is one of axes, not just labels. Bearing is a line-of-sight angle; yaw describes target orientation. Do not use them interchangeably for aiming.</p><p>SDK 12 retains ftcPose/rawPose/robotPose on the base AprilTagDetection class. Specific ID and metadata require distinguishing single/cluster, explained in the <a href="https://ftcprogrammingatlas.com/node/999567" target="_blank" rel="noopener noreferrer">SDK 12 node</a>. Values may be missing: check null and metadata before calculations.</p><h3>AprilTag geometry readout</h3><p>Java FILE — AprilTagReadout.java; SDK 12.0.0, with DetectionIdentity and RobotPoseReadout. ftcPose describes the target relative to camera; the example assumes a processor configured with AngleUnit.DEGREES for bearing.</p><div data-atlas-embed="code" data-atlas-id="2024" contenteditable="false"></div><h3>AprilTag robotPose telemetry</h3><p>Java FILE — RobotPoseReadout.java; reads the global FTC frame of the metadata/library, not Pedro/RR coordinates without conversion. robotPose may be missing even when a visible detection exists.</p><div data-atlas-embed="code" data-atlas-id="2026" contenteditable="false"></div><h2>3. Camera pose: where is the camera on the robot?</h2><p>Extrinsics means camera translation and orientation relative to the robot. If it is 7 in ahead of the robot center, you cannot confuse camera position with center position. When the robot rotates, the offset rotates with it.</p><p>Measure in the convention required by setCameraPose: FTC robot axes, signs and angle order from the documentation. In the official example, a forward-facing camera can involve pitch −90° in the optical orientation convention; “the camera looks forward” does not automatically mean yaw=pitch=roll=0 for every API. Use the official diagram and mounting measurement.</p><p>AprilTagCameraPose receives these measured values and configures output in inches/degrees. Positions can be converted with Position.toUnit, and angles with the getter that receives AngleUnit. A number without a unit in telemetry is an invitation to errors.</p><h3>Camera pose / extrinsics</h3><p>Java FILE — AprilTagCameraPose.java; pass measured extrinsics in the FTC convention, not coordinates copied from another robot. The default library depends on SDK; explicitly check the game database and camera calibration.</p><div data-atlas-embed="code" data-atlas-id="2025" contenteditable="false"></div><h2>4. Composing transformations, without magic</h2><p>Denote by <code>T_A←B</code> the transformation expressing a point from frame B in frame A. If we know the tag in the field <code>T_F←T</code>, measure the tag in the camera <code>T_C←T</code> and know the camera in the robot <code>T_R←C</code>, then:</p><p>\[T_{F\leftarrow R}=T_{F\leftarrow T}\,T_{C\leftarrow T}^{-1}\,T_{R\leftarrow C}^{-1}\]. Read from right to left, the formula goes from robot to camera, camera to tag, then tag to field. Order matters: rotations and translations cannot be arbitrarily rearranged.</p><p>In 2D, for a local offset (dx,dy) and heading θ: \[\begin{aligned}x_{\mathrm{field}}&amp;=x_{\mathrm{robot}}+\cos\theta\,\mathrm{d}x-\sin\theta\,\mathrm{d}y\\y_{\mathrm{field}}&amp;=y_{\mathrm{robot}}+\sin\theta\,\mathrm{d}x+\cos\theta\,\mathrm{d}y\end{aligned}\]. For this abstract example, declare local X forward, Y left axes. An offset (6,0) at θ=90° becomes (0,6) in the field. If you observe the camera at (20,30), the robot is at (20,24), not at (14,30).</p><p>PlanarPose implements this composition and inverse. It does not solve FTC axis conversion by itself and does not replace the 3D geometry of a tilted camera. Use it to understand and test planar transformation after conventions are aligned.</p><h3>Camera offset 2D concept</h3><p>Java FILE — PlanarPose.java; SE(2) transformations in a declared common convention, same unit and radians. Planar approximation only: does not replace 3D extrinsics for a tilted camera. FTC/OpenCV axis conversion must occur first.</p><div data-atlas-embed="code" data-atlas-id="2167" contenteditable="false"></div><h2>5. Conversion to the localizer</h2><p>Moving from the global FTC frame to a team frame may require a rotation plus a translation. “Add 72 to X and Y” is correct only if the chosen axes and dimensions justify exactly that transformation. Reflection is even more delicate: it changes handedness and angle rules.</p><p>Verify the transformation at known physical positions and multiple headings before connecting it to setPose. If a landmark moves on the field, its global position is no longer a reliable constant; a good relative measurement does not automatically become good global localization.</p><h3>Reconstruct robot position from a known tag</h3>
<p>In a planar example, choose X forward and Y to the left on the robot, with positive angles counterclockwise. All data below have already been converted to this convention. SDK output axes are handled separately. Positions are in meters, and angles are given in degrees for hand calculation.</p>
<p>The map places the tag at (2.00, 1.50) m, oriented at 180°. The camera estimates that the tag is at (0.30, −1.10) m in its frame, rotated by +90° relative to it. The orientation difference gives the camera axis at 90° in the field. Rotating the camera-to-tag vector by 90°, you obtain (1.10, 0.30) m in the field. Subtract it from the known tag position to obtain camera position: (0.90, 1.20) m.</p>
<p>On the robot, the lens is 20 cm forward and 10 cm left of the center. The camera is aligned with the robot, so the robot also has heading 90°. The local offset (0.20, 0.10) m becomes (−0.10, 0.20) m after rotation. This is the vector from center to camera. Subtract the rotated offset from camera position to find the robot center:</p>
\[
(0{,}90,\ 1{,}20)-(-0{,}10,\ 0{,}20)=(1{,}00,\ 1{,}00)\,\mathrm m.
\]
<p>In the lab, rotate the robot and observe how the lens moves on the field, although the reconstructed center remains fixed. If the mount also has its own orientation, determine robot heading from camera heading before rotating the mount offset. For a tilted camera, compose 3D rotations and translations in the appropriate order.</p>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=camera-offset">Open the camera offset lab</a> · <a href="https://ftcprogrammingatlas.com/node/999489">Compare with the localizer frame</a></p>
<h2>Documentation and further reading</h2><ul><li><a href="https://ftc-docs.firstinspires.org/en/latest/apriltag/vision_portal/apriltag_localization/apriltag-localization.html" target="_blank" rel="noopener noreferrer">FIRST: localization and camera pose</a></li><li><a href="https://ftc-docs.firstinspires.org/en/latest/apriltag/vision_portal/apriltag_pose/apriltag-pose.html" target="_blank" rel="noopener noreferrer">ftcPose, rawPose and robotPose</a></li><li><a href="https://ftc-docs.firstinspires.org/en/latest/game_specific_resources/field_coordinate_system/field-coordinate-system.html" target="_blank" rel="noopener noreferrer">Official field frame</a></li><li><a href="https://docs.opencv.org/4.x/d9/d0c/group__calib3d.html" target="_blank" rel="noopener noreferrer">OpenCV: calibration and pose estimation</a></li></ul><h2>Camera pose — position, orientation and units</h2><div data-atlas-embed="media" data-atlas-id="344" contenteditable="false"></div><p>Official FIRST screenshot in Blocks: Position in INCH and YawPitchRollAngles in DEGREES are passed to setCameraPose. The illustrated values, including pitch −90°, are the source's example, not your robot's measurements. <a href="https://ftc-docs.firstinspires.org/en/latest/apriltag/vision_portal/apriltag_localization/apriltag-localization.html" target="_blank" rel="noopener noreferrer">Official source</a></p>$en_lot37$ where project_id='ftc-main' and entity_type='node' and entity_id=999503 and field_name='content' and language='en' and md5(value)='e760059a89e3b4a145e0e0baf2d877ed';
 get diagnostics affected=row_count;
 if affected<>1 then raise exception 'EN content changed or missing for node 999503'; end if;
 perform 1 from public.atlas_nodes where project_id='ftc-main' and id=999552 and md5(content)='20d1ccb5336d62b0bc7fa126093d8d12' for update;
 if not found then raise exception 'RO content changed for node 999552'; end if;
 update public.atlas_translations set value=$en_lot37$<h2>State Estimation — state, measurement, noise and covariance</h2><p>State estimation means estimating the robot's state from a model and imperfect observations. A sensor provides a measurement, not the truth. Before Kalman, you must be able to explain each variable, its unit and the origin of its uncertainty.</p><h2>1. State, input and measurement</h2><p>For a lift, a simple choice is x=[position, velocity]. The encoder can measure position, while velocity is estimated from its evolution. For a flywheel, you can start with x=[ω], where ω is angular velocity in rad/s. Input u can be voltage; measurement z can be velocity obtained from the encoder.</p><p>The state must contain the information necessary for the model's evolution. Position alone does not tell you where the lift will be in one second: it matters whether it is currently rising rapidly or stationary. But do not add ten states that the data cannot distinguish. A gyro bias can be estimated as a state only if the model and measurements make it observable.</p><h3>What do we retain in a robot state?</h3><p>For a robot moving in a plane, you can retain position, orientation and velocity. The encoder reports rotations, from which the model obtains displacement. The camera can provide absolute position if it observes a landmark with known position. Decide what is state and what is observation after choosing the model and asking what each sensor can measure.</p><h2>2. Noise, bias, standard deviation and variance</h2><p>Suppose an object is at 100 cm. Readings of 99, 100, 101 cm fluctuate around the truth; this illustrates noise. Readings of 104, 105, 106 cm can have similar fluctuations, but also a bias of +5 cm. Smoothing the second set does not automatically bring it to 100 cm.</p><p>The mean is the sum of readings divided by their number. Variance measures the mean squared deviations from the mean. For estimating variance from a sample we frequently use the divisor n−1. For 99,100,101: mean=100, sum of squared deviations=2, \(s^2=\frac22=1\,\mathrm{cm}^2\). Standard deviation \(\sigma=\sqrt{\operatorname{Var}}=1\,\mathrm{cm}\).</p><p>σ has the same unit as the measurement; variance has the squared unit. \(s^2=(2\,\mathrm{cm})^2=(0{,}02\,\mathrm m)^2=0{,}0004\,\mathrm{m}^2\), not 0.02 m². This incorrect conversion can radically change the weight given to the camera.</p><h2>3. Covariance: errors can move together</h2><p>If a heading error rotates all estimated displacements, X and Y errors are not necessarily independent. Covariance describes how two deviations vary together. For two states, \(P=\begin{bmatrix}\sigma_x^2&amp;c\\c&amp;\sigma_y^2\end{bmatrix}\). The diagonal describes dispersion along each axis, while c describes the orientation/correlation of the error cloud.</p><p>Example in cm²: \(P=\begin{bmatrix}4&amp;3\\3&amp;4\end{bmatrix}\). The standard deviations are 2 cm; correlation is \(\frac{3}{2\cdot2}=0{,}75\). Errors of the same sign are more plausible than opposite ones. P must be symmetric and positive semidefinite. The numbers cannot be chosen independently: |c| cannot exceed σxσy in a valid covariance.</p><p>In a state [x_m,y_m,θ_rad], entry P[x,θ] has units m·rad. It is not a matrix of percentages. An uncertainty ellipse is not a guaranteed physical boundary, but a probabilistic description based on assumptions.</p><h3>Build covariance from four pairs of errors</h3>
<p>Fix the robot in a separately measured position. From each camera image, take a pair of errors (x, y) in centimeters, both relative to the reference position. Use illustrative data: (4,0), (2,−2), (4,−1), (2,−1). The mean is (3,−1). This estimates bias in this experiment. For the noise remaining after subtracting the mean, work with the centered pairs (1,1), (−1,−1), (1,0), (−1,0).</p>
<p>The sum of squares along x is 4. Along y it is 2. For covariance, multiply the two deviations <em>from the same image</em>, then add them. You get 1 + 1 + 0 + 0 = 2. Divide each sum by n − 1 = 3. The result is:</p>
<p>\[R_{xy}=\frac{1}{3}\begin{bmatrix}4&2\\2&2\end{bmatrix}\,\mathrm{cm}^2.\]</p>
<p>If the x error is positive, the y error tends to be positive in this example. A matrix with the correct diagonal and covariance set to zero would lose exactly this information. Check the effect in two directions. The variance of x + y is \(4/3+2/3+2\cdot2/3=10/3\,\mathrm{cm}^2\), and that of x − y is \(4/3+2/3-2\cdot2/3=2/3\,\mathrm{cm}^2\). This is why the same threshold applied to all directions may treat certain errors inappropriately. An R of this kind describes measurement after bias reduction, under conditions close to the experiment. Do not transfer a matrix from a static trial directly to fast motion.</p>
<h3>A good mean depends on the samples it received</h3>
<p>For N independent samples with the same variance \(\sigma^2\), the variance of the mean is \(\sigma^2/N\). Four distinct frames with a standard deviation of 2 cm give a mean with a standard deviation of 1 cm under the independence assumption. If you read exactly the same frame four times, the mean reproduces the same value and uncertainty remains that of a single frame. In a log, check the frame identifier or timestamp. Even distinct frames can be correlated if the device performs internal filtering.</p>
<p><strong>Verification.</strong> If you change the ordering of pairs only on the y axis, the means and variances along the axes stay the same, but covariance can change. Redo the example with centered y values in the order (0,0,−1,1). The sum of products becomes −2 and covariance becomes −2/3 cm². Correct pairing is a condition, not a detail of the formula.</p>
<p><a href="https://ftcprogrammingatlas.com/node/999696">See how Kalman links angle to velocity through covariance</a></p>
<h2>4. P, Q and R</h2><table><thead><tr><th>Symbol</th><th>Question</th><th>How to estimate it</th></tr></thead><tbody><tr><td>P</td><td>How uncertain is the current estimate?</td><td>Justified initialization and propagation through the model.</td></tr><tr><td>Qd</td><td>What uncertainty do disturbances add in this step?</td><td>Model residuals, slip, unforeseen accelerations, dt.</td></tr><tr><td>R</td><td>How noisy is the measurement?</td><td>Trials at relevant distances, orientations and conditions.</td></tr></tbody></table><p>Prediction does not necessarily increase every component of P. For the general scalar case, \(P_{k+1}=a^2P_k+Q\); if \(|a|&lt;1\) and Q is small, P may decrease. In the random-walk model a=1, \(P_{k+1}=P_k+Q\) increases or stays constant. That is why you must read the model, not memorize a universal phrase.</p><p>Q/R in a Kalman filter are noise covariances; Q/R in LQR are costs. The same letters do not have the same roles. Some libraries receive standard deviations and construct matrices internally; check the API before squaring twice.</p><h2>Example. Estimate velocity from two readings</h2>
<p>A lift moves from 20 cm to 24 cm in 0.1 s. The mean velocity is 40 cm/s. If the last reading has an error of +1 cm, calculated velocity jumps to 50 cm/s. The same error applied to both readings shifts positions by 1 cm but disappears from the difference. The sign and relationship between sample errors matter when transforming position into velocity.</p>
<p>In the constant-velocity model, these two readings are sufficient to determine position and velocity. If the mechanism accelerates between readings, the difference provides average velocity over the interval. At the end of the interval, instantaneous velocity can differ. An estimator must include this difference in the model or process uncertainty.</p><h2>Documentation and further reading</h2><ul><li><a href="https://docs.wpilib.org/en/stable/docs/software/advanced-controls/state-space/state-space-observers.html" target="_blank" rel="noopener noreferrer">WPILib: observers and Kalman — FRC concepts, not the FTC API</a></li></ul>$en_lot37$ where project_id='ftc-main' and entity_type='node' and entity_id=999552 and field_name='content' and language='en' and md5(value)='40685f1e1c9e82c927d0cc88bc6fed9f';
 get diagnostics affected=row_count;
 if affected<>1 then raise exception 'EN content changed or missing for node 999552'; end if;
 perform 1 from public.atlas_nodes where project_id='ftc-main' and id=999696 and md5(content)='28a213f71a6b7b3d6e4f8c378acb1b21' for update;
 if not found then raise exception 'RO content changed for node 999696'; end if;
 update public.atlas_translations set value=$en_lot37$<h2>How do you estimate something the sensor does not measure directly?</h2>
<p>A camera can measure an angle from time to time. When an image is missing, you can propagate the last angle if you also have an estimate of angular velocity. Additionally, two angle observations at different times can indirectly correct velocity. This is where covariance enters the story.</p>
<h3>The state and the two types of noise</h3>
<p>The state \(x=(\theta,\omega)^T\) contains angle in radians and velocity in rad/s. For step \(\Delta t\) and approximately constant velocity, \(A=\begin{smallmatrix}1&\Delta t\\0&1\end{smallmatrix}\). If input u is angular acceleration held constant over the step, \(B=(\Delta t^2/2,\Delta t)^T\). The camera measures only angle, so \(C=[1\ \ 0]\). The 2×2 matrix P has error variances on its diagonal and angle–velocity covariance off the diagonal. Q describes the uncertainty added by the model per step, and R is the measurement matrix, here 1×1 in rad².</p>
<h3>Where do the five relationships come from?</h3>
<p>Apply A and B to the state estimate. For the error, B disappears if u is known. Multiplying the propagated error by its transpose and taking the mean gives \(P^-=APA^T+Q\) when process noise is uncorrelated with the initial error.</p>
<p>\[\begin{aligned}\hat x^-&=A\hat x+Bu\\ P^-&=APA^T+Q\\ \nu&=z-C\hat x^-\\ S&=CP^-C^T+R\end{aligned}\]</p>
<p>Residual ν is the difference that the sensor can see. If the new error has the form \((I-KC)e^- - Kv\), where v is measurement noise, the resulting covariance is the sum of the covariances of the two terms for independent or uncorrelated errors. Minimizing the trace with respect to K leads to \(KS=P^-C^T\). In practice, solve the linear system in S or use a Cholesky factor if S is positive definite. In the example with a single measurement, this reduces to division.</p>
<p>\[\begin{aligned}K&=P^-C^TS^{-1}\\ \hat x^+&=\hat x^-+K\nu\end{aligned}\]</p>
<p>The simplified form \(P^+=(I-KC)P^-\) is equivalent in exact arithmetic to the Joseph form at the optimal gain. The Joseph form explicitly retains the sum of two covariances.</p>
<p>\[P^+=(I-KC)P^-(I-KC)^T+KRK^T\]</p>
<h3>Small numbers you can calculate</h3>
<p>Take \(P^-\) with numerical rows (0.04; 0.02) and (0.02; 0.09), each in the units of its position. For R = 0.01 rad², S = 0.05 rad² and K has components 0.8 and 0.4 s⁻¹. A residual of 0.10 rad changes the estimated angle by 0.08 rad and velocity by 0.04 rad/s. The camera influenced velocity through nonzero covariance. If you receive no new observation, retain the prediction and P⁻. When retrospectively reprojecting a delayed frame, correct at the frame time and propagate the series of predictions again. A periodic angle requires a residual calculated along the short arc and a consistent convention.</p>

<h3>How does the filter find velocity if it sees only angle?</h3>
<p>Imagine two frames, with angles 10° and 14°, separated by 0.1 s. The difference suggests 40°/s if both frames are accurate. An error of only 1° in each frame can strongly change that estimate, particularly if the interval decreases. Kalman maintains a velocity estimate and propagates angle from it. When the new frame contradicts the prediction, it corrects velocity to the extent that angle uncertainty is linked to velocity uncertainty.</p>
<p>The relationship arises from prediction itself. Choose step \(\Delta t=0{,}1\) s and the initial diagonal covariance with \(P_{11}=0{,}04\,\mathrm{rad}^2\) and \(P_{22}=0{,}09\,\mathrm{rad}^2/\mathrm{s}^2\). Ignore Q in this step only so you can follow the calculation. If errors are initially uncorrelated, after the step the angle error also contains \(\Delta t\) multiplied by velocity error. From \(P^-=APA^T\) you obtain \(P^-_{11}=0{,}04+0{,}1^2\cdot0{,}09=0{,}0409\) and \(P^-_{12}=0{,}1\cdot0{,}09=0{,}009\). This covariance appeared without a measurement. Excessively high velocity in the model also pushes the predicted angle too high.</p>
<h3>Apply a complete observation, from measurement to the new state</h3>
<p>Take an initial estimated angle of 0.20 rad and velocity of 0.50 rad/s. After 0.1 s, the prediction is 0.25 rad and 0.50 rad/s. The camera measures 0.30 rad, so the residual is +0.05 rad. For \(R=0{,}01\,\mathrm{rad}^2\), the innovation has variance \(S=0{,}0509\). The gains are \(0{,}0409/0{,}0509\approx0{,}804\) for angle and \(0{,}009/0{,}0509\approx0{,}177\,\mathrm{s}^{-1}\) for velocity. The updated state becomes approximately 0.290 rad and 0.509 rad/s. The same measurement produces corrections with different units in the two components. After correction, angle variance is approximately \((1-0{,}804)\cdot0{,}0409=0{,}0080\,\mathrm{rad}^2\).</p>
<h3>Connection to the fixed-gain observer</h3>
<p>The discrete observer from the State Space lesson and the Kalman filter both use the difference between the reading and anticipated position. In the observer, choose gain from the error poles \(A_d-LC\). In this filter, correct a prediction at measurement time using gain \(K_k\) calculated from estimated covariances and measurement noise.</p>
<p>The order of operations matters. If a Kalman correction at time \(k\) uses innovation \(y_k-C\hat x_{k|k-1}\), its contribution to the prediction for \(k+1\) is \(A_dK_k(y_k-C\hat x_{k|k-1})\). In the observer convention that writes the next prediction in one equation, the equivalent gain is \(L=A_dK_k\) for that step. This way you compare gains at the same instant in the calculation.</p>

<p><a href="https://ftcprogrammingatlas.com/node/999557">Derivation of the fixed-gain observer</a></p>
<h3>Build Q from an unknown acceleration</h3>
<p>The model predicts angle and angular velocity. Between two frames, the robot may have an acceleration that the predictor does not know. If that acceleration deviation is the same over the duration of the step, it simultaneously influences angle and velocity. This explains why uncertainties of the two states can become correlated.</p>
<p>Denote the acceleration deviation by \(w_k\), with zero mean and variance \(\sigma_a^2\). Assume independent deviations between intervals. In a step of duration \(h\), the deviations from prediction are \((h^2/2)w_k\) in angle and \(h w_k\) in velocity. Multiply the vector of these two deviations by its transpose, then take the mean. Since the mean of \(w_k^2\) is \(\sigma_a^2\), you obtain:</p>
\[
Q=\sigma_a^2\begin{bmatrix}
h^4/4 &amp; h^3/2\\
h^3/2 &amp; h^2
\end{bmatrix}
\]
<p>With \(h=0{,}1\,\mathrm s\) and \(\sigma_a=0{,}8\,\mathrm{rad/s^2}\), the angle variance added per step is 0.000016 rad², the covariance is 0.00032 rad²/s, and the velocity variance is 0.0064 rad²/s². If you double the interval and retain the same acceleration assumption, these three values increase by factors of 16, 8 and 4. This model assumes a constant deviation over each interval. Continuous white noise integrated over the interval has a different formula. Choose the noise model before recalculating \(Q\) when \(h\) changes.</p>

<p><a href="https://ftcprogrammingatlas.com/node/999554">See how to estimate R from readings of a fixed reference</a></p>
<h3>When do Q, R and P increase?</h3>
<p>Q models variations your equation does not explain between frames. If the assembly frequently changes velocity, the constant-velocity model needs more freedom. R describes how variable the camera observation is. You can estimate an initial R by logging a stationary marker and calculating angle variance in the same unit system. For a camera that becomes noisier at a distance, a single R is an approximation. P is the uncertainty of the estimate at the current step. Prediction propagates it and Q adds uncertainty. Valid frames can reduce uncertainty in the directions they inform.</p>
<p>In the lab, retain the same motion and change only the duration of frame loss. Observe how angle variance grows and where the estimate diverges from the reference when direction changes during the gap. A small P does not guarantee a small error if the model has bias or if you mark repeated frames or values already used by another sensor as independent.</p>
<p><strong>Verification.</strong> What is the velocity gain if that covariance is zero? Why must you not use the same frame five times when the loop runs faster than the camera?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999555">Extension to EKF</a> · <a href="https://ftcprogrammingatlas.com/node/999694">Timestamp and extrapolation</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=kalman">Scalar Kalman lab</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=kalman-camera">Angle and velocity lab</a></p>$en_lot37$ where project_id='ftc-main' and entity_type='node' and entity_id=999696 and field_name='content' and language='en' and md5(value)='4e2911d94562c6ec168297f516294098';
 get diagnostics affected=row_count;
 if affected<>1 then raise exception 'EN content changed or missing for node 999696'; end if;
end;
$sf_parity$;
create temporary table atlas_review_after on commit drop as
select p.*,pg_temp.atlas_en_seed_remap(e.value,p.node_id,p.team_id) as new_body
from atlas_review_before p join public.atlas_translations e on e.entity_id=p.public_id and e.project_id=p.project_id and e.entity_type='node' and e.field_name='content' and e.language='en';
do $sync$
declare affected integer;
begin
 update public.atlas_team_nodes t set english_content=p.new_body
 from pg_temp.atlas_review_after p
 where t.id=p.node_id and t.team_id=p.team_id and t.project_id=p.project_id
 and t.english_content=p.previous_en_body and t.content=p.ro_content and t.title=p.ro_title and t.english_title=p.previous_en_title and t.english_source_hash is not distinct from p.previous_source_hash
 and p.new_body is not null;
 get diagnostics affected=row_count;
 if affected<>3 then raise exception 'Team translation update affected % rows instead of 3',affected; end if;
 if (select count(*) from pg_temp.atlas_review_after p join public.atlas_team_nodes t on t.id=p.node_id and t.team_id=p.team_id and t.project_id=p.project_id where t.content=p.ro_content and t.title=p.ro_title and t.english_title=p.previous_en_title and t.english_content=p.new_body)<>3 then raise exception 'Postcondition failed'; end if;
end $sync$;
select public_id,length(previous_en_body) old_en_chars,length(new_body) new_en_chars from atlas_review_after order by public_id;
commit;

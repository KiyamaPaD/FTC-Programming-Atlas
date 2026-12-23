-- LOT 38 — 2026-12-23 — PENDING, NOT APPLIED
-- Global nodes 999567, 999568. 150 translated fragments, 356 HTML/math tokens preserved.
-- Combined publication with Lot 37 was interrupted; independent database readback showed all five old versions.
-- Requires normal authorized execution. Exact old hash and team-content guards abort if data drifted.
-- Progress remains 24/183 applied until verified execution; 29/183 prepared.
begin;

create temporary table atlas_en_seed_pairs on commit drop as
select t.id node_id,g.id public_id,g.project_id,t.team_id
from public.atlas_team_nodes t
join public.atlas_nodes g on g.id=t.source_public_node_id and g.project_id=t.project_id
join public.atlas_teams b on b.id=t.team_id and b.project_id=t.project_id
where t.project_id='ftc-main' and b.slug='infotronx-19119' and g.id in (999567,999568)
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
 if (select count(*) from pg_temp.atlas_review_before) <> 2 then raise exception 'Two exact InfotronX matches required'; end if;
 perform 1 from public.atlas_team_nodes t join pg_temp.atlas_review_before p on t.id=p.node_id and t.team_id=p.team_id and t.project_id=p.project_id for update of t;
end $guard$;
do $vis_parity$
declare affected integer;
begin
 perform 1 from public.atlas_nodes where project_id='ftc-main' and id=999567 and md5(content)='162bdaa563ef69d3432914306dff8688' for update;
 if not found then raise exception 'RO content changed for node 999567'; end if;
 update public.atlas_translations set value=$en_lot38$<h2>AprilTag Clusters &amp; SDK 12.0 — Single vs Cluster detections</h2><p>SDK 12.0 separates individual AprilTag detections from clusters. This change affects the code as well as the meaning of the geometry: a cluster can report a reference defined relative to the assembly rather than the center of a single sticker. A proper review must handle both types.</p><h2>1. What is a cluster?</h2><p>A cluster is a group of tags with known geometric relationships. Multiple visible tags can contribute to the same estimate of the assembly. Think of several landmarks on the same rigid object: if one is obscured, the others can still provide information.</p><p>In the BIOBUZZ documentation, the reported origin can be the center of a target opening, even if that point is not on any tag. That is why you must read the cluster definition before using ftcPose for aiming. Four tags detected in a cluster do not mean four separate targets to navigate toward.</p><h2>2. API: common and specific fields</h2><table><thead><tr><th>Type</th><th>Relevant fields</th><th>Use</th></tr></thead><tbody><tr><td>AprilTagDetection</td><td>ftcPose, rawPose, robotPose, frameAcquisitionNanoTime, distanceUnit.</td><td>Geometry and time of observation.</td></tr><tr><td>AprilTagSingleDetection</td><td>id, hamming, decisionMargin, corners, center, metadata.</td><td>Identification and evaluation of an individual tag.</td></tr><tr><td>AprilTagClusterDetection</td><td>percentClusterFound, metadata.</td><td>Assembly identity and tag coverage.</td></tr></tbody></table><p>Old code reading detection.id or detection.metadata on the base class does not adapt merely by updating the import. Check instanceof, cast to the appropriate type, then read the specific fields. The DetectionIdentity example has actual branches for single and cluster, not an empty if.</p><p>percentClusterFound is cluster coverage. 50% does not mean “50% probability that the pose is correct.” A fully visible assembly can still have poor geometry, blur or incorrect calibration. For a single detection, decisionMargin and hamming provide decoding information, not a complete estimate of position error.</p><h3>SDK 12 detection type guard</h3><p>Java FILE — DetectionIdentity.java; actually handles both SDK 12 subtypes. Cluster coverage is the percentage of tags found, not the probability that position is correct.</p><div data-atlas-embed="code" data-atlas-id="2168" contenteditable="false"></div><h2>3. Map, identity and moving targets</h2><p>Check the tag library associated with the SDK version and season. An ID can belong to a defined cluster; the metadata name describes the logical target. For alliance or target-type filters, construct an explicit rule based on current data, not the first character of a name assumed stable across all games.</p><p>A target may also have an orientation condition for usability. Season documentation describes, for example, interpretation of cluster roll relative to the camera. This depends on camera orientation and game mechanism; do not turn a season-specific threshold into a universal valid-target detector.</p><p>If the tag mount moves or rotates, do not use it as a fixed global landmark without a model of its current position. You can have a useful relative measurement for aiming while global relocalization remains unjustified. Check robotPose availability and metadata assumptions rather than assuming it is correct for every cluster.</p><h2>4. New frame versus reading the same list again</h2><p>getDetections can return the same analysis in multiple loops. getFreshDetections returns null when no new analysis exists; an empty list can mean a new frame without targets. These cases are different: the first says “I have no new information,” the second “no target was found in this analysis.”</p><p>AprilTagFreshFrames retains the frame timestamp and avoids consuming it again. If you see two clusters in a single frame, do not automatically consider them two independent observations for the estimator: they share the same camera, calibration and instant. Choose a representative measurement or model the correlation before fusion.</p><h3>AprilTag — consume each frame only once</h3><p>Java FILE — AprilTagFreshFrames.java; null = no new frame, empty list = frame without accepted detections. Multiple targets with the same timestamp belong to the same frame; do not automatically consider them statistically independent observations. Create a new instance when rebuilding the camera.</p><div data-atlas-embed="code" data-atlas-id="2289" contenteditable="false"></div><h2>From the sticker to the point you want to track</h2>
<p>Imagine two stickers attached to the left and right of an opening. If I align the robot with whichever sticker is visible, the direction changes when a hand obscures one sticker and the other remains visible. A cluster has an origin defined in the assembly geometry. The SDK can report that origin from any detected member. If multiple members of the same cluster appear in the same frame, <code>AprilTagProcessor.getDetections()</code> returns a single detection for that cluster. A member of a defined cluster appears through the cluster even when it is the only visible member.</p>
<h3>Calculate how far you deviate if you choose the sticker</h3>
<p>In an idealized top view, express points using lateral distance \(x\), positive to the right, and forward distance \(y\), positive in front of the lens. The camera is horizontal. The opening is at \((0;2{,}00)\,\mathrm m\), while a sticker is at \((0{,}20;2{,}00)\,\mathrm m\). These dimensions are illustrative only. Our right-positive angle is:</p>
\[
\beta_{\mathrm{dreapta}}=\operatorname{atan2}(x,y).
\]
<p>The ratio of lateral displacement to forward displacement is \(0{,}20/2{,}00=0{,}10\). The angle to the sticker is approximately 5.71°, and that to the opening is 0°. If the visible sticker is the symmetric one on the left, the deviation sign reverses. The formula deliberately uses the convention described here. In FTC code, verify the sign of the field <code>ftcPose.bearing</code> through a small known displacement to the left and right before connecting feedback.</p>
<p>For a rotated mount, the offset between a sticker and the cluster origin is defined in the mount frame. Rotate it into the camera frame before adding it to the sticker coordinate. Otherwise, a local horizontal displacement continues to be applied along the same camera axis even after the mount rotates. When <code>ftcPose</code> is already reported for the cluster, the defined origin has been accounted for. Applying the same offset a second time moves the tracked point.</p>
<h3>Identity, geometry and freshness</h3>
<p>For the list returned by the processor in SDK 12.0, the identifier of a single detection is <code>id</code>; check whether <code>metadata</code> and <code>ftcPose</code> are available before interpreting position. For a cluster returned by the processor, FIRST documents that metadata exists. Use the metadata name for logical identity, while the percentage of visible members helps describe the observation condition. Two clusters can appear in the same frame. The decision to use one for control requires verifying the desired target and its geometry.</p>
<p>Record the capture timestamp for every result used. A list containing the same cluster in two consecutive reads does not prove that you saw it in two successive frames. After a pause or reconnection, confirmation is based on new observations from the current session. For relocalization, check whether the assembly is fixed relative to the field. A turret can use a relative point on a moving target while the position of that same target on the global map remains unknown.</p>

<p><a href="https://ftcprogrammingatlas.com/node/999568">Measure the age of the observation that reaches the controller</a></p>
<h2>Documentation and further reading</h2><ul><li><a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-apriltag-clusters/tech-tip-apriltag-clusters.html" target="_blank" rel="noopener noreferrer">FIRST: clusters and SDK 12 migration</a></li><li><a href="https://ftc-docs.firstinspires.org/en/latest/apriltag/vision_portal/apriltag_pose/apriltag-pose.html" target="_blank" rel="noopener noreferrer">Cluster pose</a></li><li><a href="https://repo.maven.apache.org/maven2/org/firstinspires/ftc/Vision/12.0.0/Vision-12.0.0-sources.jar" target="_blank" rel="noopener noreferrer">Actual Vision SDK 12.0.0 classes</a></li></ul><h2>Cluster — the logical target reference</h2><div data-atlas-embed="media" data-atlas-id="345" contenteditable="false"></div><p>FIRST FTC Docs screenshot for BIOBUZZ. The RED AUDIENCE labels indicate target/cluster geometry; the defined origin can be the center of the opening, not the center of a sticker. Check the metadata definition and orientation. <a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-apriltag-clusters/tech-tip-apriltag-clusters.html" target="_blank" rel="noopener noreferrer">Official source</a></p>$en_lot38$ where project_id='ftc-main' and entity_type='node' and entity_id=999567 and field_name='content' and language='en' and md5(value)='fb1edecfc0daa2e81dd17da33c7c48f2';
 get diagnostics affected=row_count;
 if affected<>1 then raise exception 'EN content changed or missing for node 999567'; end if;
 perform 1 from public.atlas_nodes where project_id='ftc-main' and id=999568 and md5(content)='02597ed3cd7745c8b0c809401da878be' for update;
 if not found then raise exception 'RO content changed for node 999568'; end if;
 update public.atlas_translations set value=$en_lot38$<h2>Vision Performance &amp; Camera Lifecycle — FPS, resolution, decimation and CPU</h2><p>Vision must be evaluated as part of the robot, not merely by how smoothly the preview appears. The camera, USB, processing, motion control and telemetry share resources. The objective is sufficiently fresh and accurate information without destabilizing the rest of the system.</p><h2>1. Four levels of resource saving</h2><table><thead><tr><th>Action</th><th>What it reduces</th><th>What remains</th></tr></thead><tbody><tr><td>Stop LiveView</td><td>Cost of displaying the local preview.</td><td>Capture and processors can continue.</td></tr><tr><td>Disable a processor</td><td>Computation of that processor.</td><td>The camera and other processors can continue.</td></tr><tr><td>Stop streaming</td><td>Capture/transport of the stream.</td><td>The portal can remain open for resume.</td></tr><tr><td>close</td><td>Closes the session and portal resources.</td><td>You can no longer resume on the same object.</td></tr></tbody></table><p>DS Camera Stream and LiveView are not exactly the same mechanism. Check which display you control. If you need vision only in INIT, retain the confirmed decision and disable the processor or close the camera at the appropriate time; do not keep consuming the last result as if it were current.</p><h3>Disable processor after detection</h3><p>Java FILE — VisionAfterDecision.java; for detection required only once. Retain the confirmed result and decision time in the robot strategy before disabling the processor.</p><div data-atlas-embed="code" data-atlas-id="2171" contenteditable="false"></div><h3>Close vision when done</h3><p>Java FILE — VisionOwner.java; a single owner, closing in finally; for FreshColorProcessor: processor::close. After close, you cannot resume on the same portal. Do not release the input Mat received from the framework.</p><div data-atlas-embed="code" data-atlas-id="2172" contenteditable="false"></div><h2>2. Resolution, FPS, exposure and decimation</h2><p>\(320\cdot240=76\,800\,\text{pixeli},\quad640\cdot480=307\,200\,\text{pixeli}\): four times as many. Processing cost is not necessarily exactly four times greater, but often increases. Higher resolution can help a small distant tag at the expense of latency and resource consumption.</p><p>Long exposure can increase brightness but produces motion blur and limits frame rate. Exposure/gain must be tested on the field, not just at the programming table. Decimation in AprilTag processing reduces detector work and can miss small/distant tags. Measure the tradeoff for actual distances.</p><p>Stream format changes USB traffic and decoding cost. A compressed format saves bandwidth but requires decoding; a two-camera configuration can have different limits from a one-camera setup. Use only supported resolutions/formats and confirm calibration for the working resolution.</p><h2>3. Measurements that matter</h2><table><thead><tr><th>Metric</th><th>Interpretation</th><th>How to use it</th></tr></thead><tbody><tr><td>VisionPortal FPS</td><td>Frames processed per second, reported by getFps().</td><td>Compare it with the rate of fresh observations used by the controller.</td></tr><tr><td>Distinct frame rate</td><td>How many new timestamps reach the consumer.</td><td>Detects unnecessary polling or repeated analyses.</td></tr><tr><td>Observation age</td><td>Age of the information used.</td><td>Gate for control and relocalization.</td></tr><tr><td>Loop p95 and max</td><td>Frequently slow loop duration and the worst loop.</td><td>A large spike can harm the follower even if the average is good.</td></tr><tr><td>Detection accuracy</td><td>False positives/negatives on labeled scenes.</td><td>High FPS with many errors is not progress.</td></tr><tr><td>CPU/memory/USB</td><td>Resources and stability over time.</td><td>Endurance tests with all mechanisms active.</td></tr></tbody></table><p>At 30 FPS you have approximately one frame every 33 ms. If the robot moves at 60 in/s, it travels almost 2 in between frames, before additional latency. While following the path, odometry must update state more frequently; vision provides corrections or observations, not a justification for stopping the loop until the next image arrives.</p><h2>4. Transitions and ownership</h2><p>The portal passes through opening, ready, streaming, stopping and closing. stopStreaming/resumeStreaming may wait for the transition: documentation warns about blocking. Plan the change during a pause or dedicated test. Do not call these methods every loop just because a button remains pressed.</p><p>Create a single owner for the portal. Close in finally; do not create a new portal in every state, and do not release processor buffers while the camera callback uses them. After close, a new session requires a new portal and resetting associated timestamps/decisions.</p><h2>Same output FPS, observations of different ages</h2>
<p>Imagine a webcam sending an image every 33.3 ms while a worker in your application spends 100 ms on an analysis. When an analysis finishes, other images have already arrived. If the worker always takes the oldest waiting image, results arrive at a steady rate, but each result describes an increasingly old situation. This is a proposed queue model for a custom worker with ideal timings. VisionPortal's internal strategy must be verified separately.</p>
<p>Denote by \(t_c\) the capture time, by \(t_s\) the time analysis begins, and by \(t_u\) the time the controller uses the result. On the same monotonic clock, age is \(t_u-t_c\). In the lab, the controller sees the result immediately at completion, so age is waiting plus processing:</p>
\[
t_u-t_c=(t_s-t_c)+(t_u-t_s).
\]
<p>With 30 FPS at the camera and 100 ms of analysis, the worker completes 10 frames per second. In a FIFO queue, at the end of two seconds, the last computed result may come from the capture at approximately 0.633 s. Its age is 1.367 s. If at the start of each analysis you choose the newest available capture and discard older waiting frames, you still complete 10 analyses per second. In the example with exactly aligned periods, age remains 100 ms. For unaligned periods, an additional wait between zero and one capture period appears in the model with regular arrivals.</p>
<h3>How much motion fits into a delay?</h3>
<p>At constant velocity \(v=1{,}50\,\mathrm{m/s}\), an observation of age \(a=0{,}10\,\mathrm s\) describes the robot 15 cm behind along the direction of motion. For an application allowing a difference of at most \(e=0{,}06\,\mathrm m\) from the time offset alone, the idealized budget is:</p>
\[
a_{\max}=e/v=0{,}04\,\mathrm s=40\,\mathrm{ms}.
\]
<p>Here even the freshest result in the example exceeds the budget. You can measure whether a faster configuration makes the difference or apply the observation at capture time and propagate state to the current time, if you have a sufficiently good model and history. For a rotating turret, express the budget similarly using angular velocity and tolerated angular deviation, in compatible units.</p>
<h3>What to measure when changing a single camera setting</h3>
<ol>
<li>With the same scene, separately measure <code>VisionPortal.getFps()</code>, the rate of new observations used, age at consumption and loop p95. FIRST documents <code>getFps()</code> as the rate of frames processed by the portal. The risk of using an old observation is visible in its age.</li>
<li>With a fresh detection, log capture, consumption time and session ID. Calculate age when timestamps are comparable. In the SDK, the detection timestamp is not available if the list is empty. If you also need statistics for frames without tags, use a frame-level timestamp source, such as the capture argument in a <code>VisionProcessor</code>, and identify the measured processor.</li>
<li>Repeat at different distances, with motion and different lighting. For each setting, also observe frames without detection, incorrect triggers and reactivation time. After stopping and resuming the stream, require a new observation before reactivating corrections.</li>
</ol>

<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=vision-frame-age">Compare the two queue policies</a> · <a href="https://ftcprogrammingatlas.com/node/999567">See what position a cluster detection reports</a></p>
<h2>Documentation and further reading</h2><ul><li><a href="https://ftc-docs.firstinspires.org/en/latest/apriltag/vision_portal/visionportal_cpu_and_bandwidth/visionportal-cpu-and-bandwidth.html" target="_blank" rel="noopener noreferrer">FIRST: CPU and bandwidth</a></li><li><a href="https://ftc-docs.firstinspires.org/en/latest/apriltag/vision_portal/visionportal_overview/visionportal-overview.html" target="_blank" rel="noopener noreferrer">VisionPortal lifecycle</a></li><li><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/configuring/configuring_external_webcam/configuring-external-webcam.html" target="_blank" rel="noopener noreferrer">Webcam configuration</a></li><li><a href="https://repo.maven.apache.org/maven2/org/firstinspires/ftc/Vision/12.0.0/Vision-12.0.0-sources.jar" target="_blank" rel="noopener noreferrer">Exact Vision SDK 12.0.0 source</a></li></ul>$en_lot38$ where project_id='ftc-main' and entity_type='node' and entity_id=999568 and field_name='content' and language='en' and md5(value)='ef8a30603d9f2819d11e102030fbc96b';
 get diagnostics affected=row_count;
 if affected<>1 then raise exception 'EN content changed or missing for node 999568'; end if;
end;
$vis_parity$;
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
 if affected<>2 then raise exception 'Team translation update affected % rows instead of 2',affected; end if;
 if (select count(*) from pg_temp.atlas_review_after p join public.atlas_team_nodes t on t.id=p.node_id and t.team_id=p.team_id and t.project_id=p.project_id where t.content=p.ro_content and t.title=p.ro_title and t.english_title=p.previous_en_title and t.english_content=p.new_body)<>2 then raise exception 'Postcondition failed'; end if;
end $sync$;
select public_id,length(previous_en_body) old_en_chars,length(new_body) new_en_chars from atlas_review_after order by public_id;
commit;

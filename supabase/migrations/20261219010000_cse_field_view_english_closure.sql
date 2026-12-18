begin;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999484) is distinct from 'c2ac07f0fcd143b9421a0e629a6491e4' then raise exception 'Content changed: atlas_nodes/999484'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $english$$english$ from 44681 for 796) where project_id='ftc-main' and id=999484;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999484) is distinct from 'bc9d4a97a372e0a1462ed9910d6d0f1b' then raise exception 'Content changed: atlas_nodes/999484'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1444 and entity_type='node' and field_name='content' and language='en') is distinct from 'd8577170187e1b5b8173976f65a70455' then raise exception 'Content changed: atlas_translations/1444'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$<h2>Field View: drawing the robot and choosing a seasonal field image</h2>
<p><strong>Level:</strong> After TelemetryPacket and @Config. <strong>Objective:</strong> build a scene with background, grid, path, target and robot, then change only the image of the field. Example uses the FTC Dashboard APIs <strong>0.6.0</strong>, checked in the source of the tag; compiling in an FTC project and testing on Control Hub remains to be performed. Examples are synthetic data, not localization results.</p>
<p>In Field View, drawer is usually the name of a helper class in a team project. The graphic object offered by Dashboard is <code>Canvas</code>, obtained from <code>packet.fieldOverlay()</code>. You can write your own drawing helper to reuse the drawing. Canvas records operations; the packet is sent to the browser. To see the robot moving, you need to provide an updated pose. The background alone doesn't know where the robot is.</p>
<h3>1. First scene: a point and direction ahead</h3>
<p>First build a controlled scene. Draw the circle at the origin, then move it to x=24, y=12. The direction for example is the local axis +x of the robot. A line from the center to a front point shows the header. Send together numerical values with units: if the drawing looks wrong, you can check the numbers that produced it.</p>
<pre><code class="language-java">TelemetryPacket packet = new TelemetryPacket();
packet.fieldOverlay()
        .setFill("#FFAB00").fillCircle(24, 12, 2)
        .setStroke("#00C853").setStrokeWidth(1)
        .strokeLine(24, 12, 34, 12);
packet.put("x_in", 24);
packet.put("y_in", 12);
FtcDashboard.getInstance().sendTelemetryPacket(packet);</code></pre>
<p>The fragment involves Dashboard imports. The full example below is included. <code>fillCircle</code> and <code>strokeLine</code> They use the coordinates of the scene; the color and thickness apply to the following operations. Do not put an opaque image after the robot, because it can cover it. The order used here is background, grid, path, target, robot.</p>
<h3>2. Two coordination frameworks that need special attention</h3>
<p>Use the following convention for the laboratory: a nominal square scene of 144 inches, x-axis to right and y-y up. Forms use a centered frame. In the simple version, the image and grid use the frame of the page: the top left, x-axis to right, y-y down. That's why the image starts at (0,0), although the robot drawn at (0,0) appears in the center. <a href="https://acmerobotics.github.io/ftc-dashboard/fieldview.html">Field View Documentation</a> describe these frameworks and the orientation towards the field.</p>
<table><thead><tr><th>Check</th><th>Form: field (x,y)</th><th>Picture: page (u,v)</th></tr></thead><tbody>
<tr><td>Center</td><td>(0,0)</td><td>(72,72)</td></tr>
<tr><td>Left-up</td><td>(−72,72)</td><td>(0,0)</td></tr>
<tr><td>Right-down</td><td>(72,−72)</td><td>(144,144)</td></tr>
<tr><td>Asymmetrical point</td><td>(24,−12)</td><td>(96,84)</td></tr>
</tbody></table>
<p>In this Convention, <code>u=x+72</code> and <code>v=72-y</code>; vice versa, <code>x=u-72</code>, <code>y=72-v</code>. For a W×H image pixels that cover exactly the scene, the continuous margins are <code>px=W*u/144</code> and <code>py=H*v/144</code>. A pixel is not an inch. It does not send coordinates in pixels to the robot drawing method.</p>
<p>For a locator with origin in the left-down corner and aligned axes, on a square of 144 inches, the conversion would be <code>xD=xL-72</code>, <code>yD=yL-72</code>. It is a working hypothesis, not a universal rule Pedro or Road Runner. Check the version, configuration, units and location orientation. If the library adaptor has already converted the coordinates, another decrease of 72 moves the drawing again. Do not change the pose used by the control only to correct a representation.</p>
<h3>3. How to replace DECODE with BIOBUZZ or other field</h3>
<p>Source <a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.6.0/DashboardCore/src/main/java/com/acmerobotics/dashboard/telemetry/TelemetryPacket.java">TelemetryPacket from 0.6.0</a> includes DECODE in the default drawing. You can provide your own background in the packet. You do not need to modify the library for this example.</p>
<ol>
<li>Download a top-down image from the table below. For BIOBUZZ uses <a href="https://dcsrobotics.club/images/biobuzz_field_topdown.jpg">JPG DCS Robotics</a>; for other seasons there are direct links PNG/JPG, with local names indicated.</li>
<li>Use the top-down image downloaded and check the orientation after the field. Grab the same surface that you represent numerically; the edges with spectators, headlines or alliance stations should not be stretched over the mattress.</li>
<li>If the image has outer margins, take the local copy to the square of the field. 1024×1024 is a practical starting point, not an official requirement. Keep readable details and check the size of the file. An oblique 3D renderer does not become top-down by simply changing the aspect ratio.</li>
<li>Save the file in <code>TeamCode/src/main/assets/images/biobuzz.jpg</code>. The asset manager is under hand, separated from java and res.</li>
<li>Build and install the updated Robot Controller app. Check the image directly at <code>http://192.168.43.1:8080/images/biobuzz.jpg</code> for the usual Control Hub configuration; use the host of your own connection if different.</li>
<li>Create <code>new TelemetryPacket(false)</code>, then draw the image and elements of the scene in that packet.</li>
</ol>
<pre><code class="language-java">TelemetryPacket packet = new TelemetryPacket(false);
packet.fieldOverlay()
        .setAlpha(0.5)
        .drawImage("/images/biobuzz.jpg", 0, 0, 144, 144)
        .setAlpha(1.0)
        .drawGrid(0, 0, 144, 144, 7, 7);</code></pre>
<p>In the call of the image, the first two numbers fix the corner, and the last two dimensions drawn in inch of the scene. Seven lines on each direction form six intervals. The value 144 describes the nominal scene Dashboard from this example; it does not certify the measured dimensions of any field.</p>
<p>The Android Studio path and HTTP route are distinct things. A Windows path, a file on the laptop or <code>/assets/images/...</code> does not replace route <code>/images/...</code>. The package asset is served by the robot; the browser does not need to download the image from GitHub at every start. It uses identical names and extensions, including capitals.</p>
<p><code>false</code> apply to the created packet. Another manufacturer who sends implicit packets can again introduce the implicit drawing. Centralize the scene into a visual producer and investigate separately the additional traffic in MultipleTelemetry. Changing the background does not update the AprilTag map, game rules, tracks or calibrating odometry.</p>
<h3>4. A reusable drager for robot contour</h3>
<p>The next class accepts x/y in inches, header in radians and contour dimensions. The origin of the drawing is the center of the rectangle. If the real origin of the localizer is at another point, it explicitly transforms the offset before the call. Do not hide this difference by changing the image.</p>
<pre><code class="language-java">package org.firstinspires.ftc.teamcode;

import com.acmerobotics.dashboard.canvas.Canvas;

/** Drawing only. Inputs: Dashboard field inches, radians, robot +x forward. */
public final class FieldDrawing {
    private FieldDrawing() { }

    public static void robot(Canvas c, double x, double y, double heading,
                             double length, double width) {
        double[] lx = {length / 2, length / 2, -length / 2, -length / 2};
        double[] ly = {width / 2, -width / 2, -width / 2, width / 2};
        double[] gx = new double[4];
        double[] gy = new double[4];
        double cos = Math.cos(heading);
        double sin = Math.sin(heading);
        for (int i = 0; i &lt; 4; i++) {
            gx[i] = x + lx[i] * cos - ly[i] * sin;
            gy[i] = y + lx[i] * sin + ly[i] * cos;
        }
        c.setAlpha(1.0).setStroke("#00C853").setStrokeWidth(1);
        c.strokePolygon(gx, gy);
        c.strokeLine(x, y, x + length / 2 * cos, y + length / 2 * sin);
    }
}
</code></pre>
<p>Each local corner (a,b) is rotated and translated: <code>gx=x+a*cos(h)-b*sin(h)</code>, <code>gy=y+a*sin(h)+b*cos(h)</code>. At heading zero, the face is towards +x; at 90° it is towards +y. The 18×16 contour of the laboratory is illustrative. In the real project uses the dimensions and origin of your robot. A line for direction is sufficient to detect a degree/radian confusion.</p>
<p>For points use circles; for a list of ordered points, <code>strokePolyline(xs,ys)</code>; for a closed contour, <code>strokePolygon(xs,ys)</code>. The two tables must have the appropriate points. A polyliny binds samples and does not automatically calculate a Bézier curve or an executable trajectory. The target position, estimated pose and history may have different colors, explained in a legend.</p>
<h3>5. Full example: Field selector and synthetic pose</h3>
<p>Copy the two Java files into the specified package or adapt the package declaration. <a href="https://github.com/KiyamaPaD/FTC-Programming-Atlas/tree/main/docs/field-view">Source files and catalogue</a> are available in the repository. The example does not read sensors and does not command engines. The chosen publishing rate is about 10 Hz; the schedule uses nanoTime differences without sleep in the loop. In a real robot you run the control at each cycle and limit only the viewing block.</p>
<pre><code class="language-java">package org.firstinspires.ftc.teamcode;

import com.acmerobotics.dashboard.FtcDashboard;
import com.acmerobotics.dashboard.canvas.Canvas;
import com.acmerobotics.dashboard.config.Config;
import com.acmerobotics.dashboard.telemetry.TelemetryPacket;
import com.qualcomm.robotcore.eventloop.opmode.OpMode;
import com.qualcomm.robotcore.eventloop.opmode.TeleOp;

/** Synthetic demonstration; no hardware is read or commanded. Dashboard 0.6.0 API. */
@Config
@TeleOp(name = "Atlas Field Drawing", group = "Atlas")
public class AtlasFieldDrawing extends OpMode {
    // 0 grid, 1 BIOBUZZ, 2 DECODE, 3 ITD, 4 CENTERSTAGE, 5 POWERPLAY,
    // 6 FREIGHT FRENZY, 7 ULTIMATE GOAL, 8 SKYSTONE, 9 custom.
    public static volatile int FIELD_INDEX = 0;
    public static volatile double X_IN = 0;
    public static volatile double Y_IN = 0;
    public static volatile double HEADING_DEG = 0;

    private static final String[] IMAGES = {
        "", "biobuzz.jpg", "decode.png", "into-the-deep.png",
        "centerstage.png", "powerplay.png", "freight-frenzy.png",
        "ultimate-goal.jpg", "skystone.png", "custom.png"
    };
    private long lastSendNs;
    private boolean sent;

    @Override public void init() {
        sent = false;
        telemetry.addLine("Synthetic pose only. Add chosen images to assets/images.");
        telemetry.update();
    }

    @Override public void loop() {
        long now = System.nanoTime();
        if (sent &amp;&amp; now - lastSendNs &lt; 100_000_000L) return;
        sent = true;
        lastSendNs = now;

        int requested = FIELD_INDEX;
        int selected = requested &gt;= 0 &amp;&amp; requested &lt; IMAGES.length ? requested : 0;
        double x = X_IN;
        double y = Y_IN;
        double headingDeg = HEADING_DEG;
        boolean valid = Double.isFinite(x) &amp;&amp; Double.isFinite(y)
                &amp;&amp; Double.isFinite(headingDeg)
                &amp;&amp; Math.abs(x) &lt;= 72 &amp;&amp; Math.abs(y) &lt;= 72;
        TelemetryPacket packet = new TelemetryPacket(false);
        Canvas c = packet.fieldOverlay();
        if (selected != 0) {
            c.setAlpha(0.5).drawImage("/images/" + IMAGES[selected], 0, 0, 144, 144);
        }
        c.setAlpha(1.0).setStroke("#808080").setStrokeWidth(1);
        c.drawGrid(0, 0, 144, 144, 7, 7);
        c.setStroke("#448AFF").strokePolyline(
                new double[] {-48, -12, 24}, new double[] {-24, 24, 12});
        c.setFill("#FFAB00").fillCircle(24, 12, 2);
        if (valid) FieldDrawing.robot(c, x, y, Math.toRadians(headingDeg), 18, 16);
        packet.put("source", "synthetic pose; no localizer");
        packet.put("field_index_requested", requested);
        packet.put("field_index_used", selected);
        packet.put("pose_valid", valid);
        packet.put("x_in", x);
        packet.put("y_in", y);
        packet.put("heading_deg", headingDeg);
        FtcDashboard.getInstance().sendTelemetryPacket(packet);
    }
}
</code></pre>
<table><thead><tr><th>FIELD_INDEX</th><th>Background / local file</th></tr></thead><tbody>
<tr><td>0</td><td>Grid, no image</td></tr>
<tr><td>1</td><td>BIOBUZZ: biobuzz.jpg, downloaded from catalog; removes external margins</td></tr>
<tr><td>2</td><td>DECODE: decode.png</td></tr>
<tr><td>3</td><td>INTO THE DEEP: into-the-deep.png</td></tr>
<tr><td>4</td><td>CENTERSTAGE: centerstage.png</td></tr>
<tr><td>5</td><td>POWERPLAY: powerplay.png</td></tr>
<tr><td>6</td><td>FREIGHT FRENZY: freight-frenzy.png</td></tr>
<tr><td>7</td><td>ULTIMATE GOAL: ultimate-goal.jpg</td></tr>
<tr><td>8</td><td>SKYSTONE: skystone.png</td></tr>
<tr><td>9</td><td>Any season / own land: custom.png</td></tr>
</tbody></table>
<p>Download only the images you use and rename them according to the table. Files are not automatically included in the Java example. An invalid index chooses the grid explicitly; a valid index with missing file does not have automatic HTTP detection in Java. For this case it returns manually to 0 and checks the route. FIELD_INDEX only chooses the background, does not change the pose. The finished values and position in the demonstration range are checked before drawing the robot; they do not represent safety limits for control.</p>
<h3>6. Land images to download: PNG / JPG</h3>
<p>These are <strong>actual image files</strong>, with direct download link, to be put in <code>TeamCode/src/main/assets/images/</code>. You don't need CAD models. On December 18, 2026, the HTTP 200 response, raster type, file decoding and image sizes were verified below.</p>
<p><strong>BIOBUZZ:</strong> <a href="https://dcsrobotics.club/images/biobuzz_field_topdown.jpg">download the top-down JPG image</a> · <a href="https://dcsrobotics.club/images/biobuzz_field_coordinates.jpg">axle variant, for reference</a> · <a href="https://dcsrobotics.club/2026-2027/">author's page, DCS Robotics #15815</a>. JPG is accepted for this example as PNG. The original of 1564×862 includes the alliance zones and labels outside the field; it takes the local copy to the square of the field before it spreads on scene 144×144. It does not present the entire rectangle as an already calibrated background.</p>
<table><thead><tr><th>Season / game</th><th>Download the image</th><th>Resolution</th><th>Asset/image names</th><th>Preparation</th></tr></thead><tbody>
<tr><td>2026–2027 BIOBUZZ</td><td><a href="https://dcsrobotics.club/images/biobuzz_field_topdown.jpg">Download JPG</a> · <a href="https://dcsrobotics.club/2026-2027/">source</a></td><td>1564×862</td><td><code>biobuzz.jpg</code></td><td>Detach the outer areas; keep the orientation documented</td></tr>
<tr><td>2025–2026 DECODE</td><td><a href="https://raw.githubusercontent.com/rh-robotics/MeepMeep/6f45a1189e74d2618c8e9c7714f096ba9c9e9574/src/main/resources/background/season-2025-decode/field-2025-juice-dark.png">Download PNG</a> · <a href="https://github.com/rh-robotics/MeepMeep/blob/6f45a1189e74d2618c8e9c7714f096ba9c9e9574/src/main/resources/background/season-2025-decode/field-2025-juice-dark.png">source</a></td><td>640×640</td><td><code>decode.png</code></td><td>Square; check frame orientation</td></tr>
<tr><td>2024–2025 INTO THE DEEP</td><td><a href="https://raw.githubusercontent.com/acmerobotics/ftc-dashboard/v0.4.17/client/public/into-the-deep.png">Download PNG</a> · <a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.4.17/client/public/into-the-deep.png">source</a></td><td>4096×4096</td><td><code>into-the-deep.png</code></td><td>Square; check frame orientation</td></tr>
<tr><td>2023–2024 CENTERSTAGE</td><td><a href="https://raw.githubusercontent.com/rh-robotics/MeepMeep/6f45a1189e74d2618c8e9c7714f096ba9c9e9574/src/main/resources/background/season-2023-centerstage/field-2023-juice-dark.png">Download PNG</a> · <a href="https://github.com/rh-robotics/MeepMeep/blob/6f45a1189e74d2618c8e9c7714f096ba9c9e9574/src/main/resources/background/season-2023-centerstage/field-2023-juice-dark.png">source</a></td><td>4096×4096</td><td><code>centerstage.png</code></td><td>Square; check frame orientation</td></tr>
<tr><td>2022–2023 POWERPLAY</td><td><a href="https://raw.githubusercontent.com/acmerobotics/ftc-dashboard/v0.4.17/client/public/powerplay.png">Download PNG</a> · <a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.4.17/client/public/powerplay.png">source</a></td><td>2270×2270</td><td><code>powerplay.png</code></td><td>Square; check frame orientation</td></tr>
<tr><td>2021–2022 FREIGHT FRENZY</td><td><a href="https://raw.githubusercontent.com/NoahBres/MeepMeep/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2021-freightfrenzy/field-2021-official.png">Download PNG</a> · <a href="https://github.com/NoahBres/MeepMeep/blob/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2021-freightfrenzy/field-2021-official.png">source</a></td><td>906×906</td><td><code>freight-frenzy.png</code></td><td>Square; check frame orientation</td></tr>
<tr><td>2020–2021 ULTIMATE GOAL</td><td><a href="https://raw.githubusercontent.com/NoahBres/MeepMeep/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2020-ultimategoal/field-2020-innov8rz-dark.jpg">Download JPG</a> · <a href="https://github.com/NoahBres/MeepMeep/blob/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2020-ultimategoal/field-2020-innov8rz-dark.jpg">source</a></td><td>4980×4980</td><td><code>ultimate-goal.jpg</code></td><td>Square; check frame orientation</td></tr>
<tr><td>2019–2020 SKYSTONE</td><td><a href="https://raw.githubusercontent.com/NoahBres/MeepMeep/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2019-skystone/field-2019-skystone-official.png">Download PNG</a> · <a href="https://github.com/NoahBres/MeepMeep/blob/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2019-skystone/field-2019-skystone-official.png">source</a></td><td>600×600</td><td><code>skystone.png</code></td><td>Square; check frame orientation</td></tr>
</tbody></table>
<p>Community PNG variants are offered for DECODE and CENTERSTAGE <code>juice-dark</code> from MeepMeep; the rest of the source is stored in the JSON catalog. GitHub links are attached to tags or commits. Open the link directly and use Save image as / Save image as, then copy the file to assets/images with the name of the table. Do not save the GitHub HTML page as if it were image and do not just change the .jpg extension to .png: keep the actual format or convert the file to an editor.</p>
<p>Dashboard 0.6.0 includes DECODE in WebP format; you can also keep that format if you use the appropriate name and extension. PNGs in this table are a convenient choice for downloading, not a format obligation. Do not install old Dashboard versions to get a background.</p>
<details><summary>Older seasons: search index, no direct images confirmed</summary><p>The source catalog also keeps the FIRST pages for 2005–2019. These pages are historical search points; we don't count them as ready-to-download images. For a season without verified file the missing image is explicitly displayed, without replacing the required resource with a CAD model.</p></details>
<p>Resources are linked to their authors, without republishing images in Atlas. Keep assigning and checking source terms before redistribution. Raster dimensions and HTTP loading do not certify the orientation or geometric accuracy on the robot. Test three asymmetrical landmarks after adding the image.</p>
<h3>7. Laboratory: from grid to chosen field</h3>
<ol>
<li>Start with FIELD_INDEX=0. Confirm that you see the grid, the blue polyline, the yellow target and the green robot in the center.</li>
<li>Set X_IN=24, Y_IN=−12, HEADING_DEG=0. The face must show to the right in the laboratory convention. At 90° it must show up. Check and 180° and 270°.</li>
<li>Test the center and corners with landmark circles. A robot centered right on the edge will partially exit the field because it has dimensions; this is not automatically a coordinate error.</li>
<li>Add an image, check the HTTP route directly and select its index. Confirm that the designed objects do not move when you only change the background.</li>
<li>Choose three asymmetrical and non-collinic marks from the field. Compare with the image; a symmetrical grid can hide a rotation or mirror. Review the image orientation if the marks do not match.</li>
<li>Only after checking the synthetic scene replaces the X/Y/heading values with a snapshot of the location. Update the location according to the library contract, once per cycle if so requested. Add the units and time of the test.</li>
</ol>
<p>The report separates the observations: the image has loaded, the graphic surfaces are aligned, and the location is tracking the real robot are three different checks. A successful simulation does not demonstrate the accuracy of the odometry. Historically, it uses a limited buffer and a sampling policy; it does not add points to a limitless list.</p>
<h3>8. Troubleshooting by Evidence</h3>
<table><thead><tr><th>Symptom</th><th>Test</th><th>Action</th></tr></thead><tbody>
<tr><td>DECODE remains</td><td>Just run the example and search for packets created without fakes</td><td>Check the built installed and visual manufacturers</td></tr>
<tr><td>Missing image</td><td>Open /images/names-ext.ext and check the status in Network</td><td>Correct route, capitals, packaging and deployment</td></tr>
<tr><td>Old image after replacement</td><td>Compare the file served with the original and build</td><td>Use a new filename or reload without using the cache after confirming that the updated build is deployed.</td></tr>
<tr><td>Constant Moved Robot</td><td>Test synthetic pose and inventory conversions</td><td>Apply the frame adapter only once</td></tr>
<tr><td>Right position, wrong orientation</td><td>Test cardinal heading and asymmetrical landmark</td><td>Check radians, forward axis, rotation and reflection</td></tr>
<tr><td>Opened background / unaligned landmarks</td><td>Inspect crop and aspect report</td><td>Cuts the same square surface without outer edges</td></tr>
<tr><td>Drawing freezes</td><td>Compare the timestamp and pose numbers</td><td>Separates the source lock from the missing transmission</td></tr>
</tbody></table>
<p>Do not modify the firmware or calibrate the odometry for a 404 of the image. If the synthetic data works, and the actual pose does not, continue the diagnosis in the adapter/localizer. For a performance problem measure the time of the loop with and without viewing; the chosen number of 10 Hz does not represent a hardware benchmark.</p>
<h3>Sources and limits of validity</h3>
<ul>
<li><a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.6.0/DashboardCore/src/main/java/com/acmerobotics/dashboard/canvas/Canvas.java">Canvas.java, Dashboard 0.6.0 — Signatures of the operations used</a></li>
<li><a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.6.0/DashboardCore/src/main/java/com/acmerobotics/dashboard/telemetry/TelemetryPacket.java">TelemetryPacket.java, Dashboard 0.6.0 — implicit background and constructor</a></li>
<li><a href="https://acmerobotics.github.io/ftc-dashboard/fieldview.html">Field View — frames, assets, images and grid</a></li>
<li><a href="https://dcsrobotics.club/2026-2027/">DCS Robotics — BIOBUZZ top-down images, with and without axes</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/archive">FIRST — archive of seasons</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999566">Continuation: kinematics and coordinate transformations</a></li>
</ul>

</section>
<p><strong>Validation limits:</strong> source review and synthetic examples do not certify operation on a physical robot. Device-specific tests, screenshots and version-dependent interface checks remain pending.</p>
$english$ from 10989 for 0) where project_id='ftc-main' and id=1444 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$

<section data-field-view-module="FV-DRAW-01" data-atlas-language="en">$english$ from 10988 for 0) where project_id='ftc-main' and id=1444 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 1 for 369) where project_id='ftc-main' and id=1444 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1444 and entity_type='node' and field_name='content' and language='en') is distinct from '2e8c4c82540b18acb09895ac857c276d' then raise exception 'Content changed: atlas_translations/1444'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1607 and entity_type='node' and field_name='content' and language='en') is distinct from '44734c3f7c0c2102717ad92ab75f6447' then raise exception 'Content changed: atlas_translations/1607'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$<h2>CSE-30 — Hardware and electrical fault isolation</h2>
<p>The replacement of several components until the robot starts can recover the function, but may lose the explanation of the defect. Isolation follows a more precise question: what condition must be present to reproduce the problem and what check a separate alternative?</p>
<p><strong>Pre-requisites:</strong> CSE-05 of this lesson, <a href="https://ftcprogrammingatlas.com/node/999586">CSE-29 — LEDs</a> and <a href="https://ftcprogrammingatlas.com/node/999574">CSE-20 — Wireless evidence</a>. The Protocol does not replace the electrical measurement procedures and manufacturer's limits. Exercises are passive, without causing a short circuit, stall or ESD event.</p>
<h3>1. Define the border of the problem</h3>
<p>Separate the robot into power supply, Android controller, I/O, communications between modules and peripherals. Note what works next. If DS communicates, but a module does not respond, the investigation does not automatically start with the Wi-Fi password. If a single channel falls, it does not declare the entire source defective without verification.</p>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/troubleshooting-the-control-system">REV — General Troubleshooting</a> treats indicators as starting points and requires a flow that restricts possibilities. A status code can target a category without identifying the exact component. This distinction is the basis of the protocol.</p>
<h3>2. Keep status and configuration</h3>
<p>Photograph the relevant wiring, label the cables and keep the robot configuration before modification. Record the battery, devices and versions, ports and active load. A new error after removal of a module can be the consequence of the configuration that still awaits it.</p>
<p>Saves messages and logs from the initial range. After an intervention, a new line in chronology begins. Do not combine the voltage read after recovery with the time of fall as if it were the same measurements.</p>
<h3>3. Inspection without operation of the mechanism</h3>
<p>With the power off, check the connector fixing, insulation, cables and tracks required mechanically. Uses the pin markings and the product scheme. A cable with the same housing is not automatically electrically correct or functional for another port.</p>
<p>Do not confuse a favorable visual inspection with a test under load. An intermittent connection may seem good at rest. At the same time, it does not reproduce the problem by moving cables next to active mechanisms; it prepares a controlled test that complies with the service procedure and mechanical conditions.</p>
<h3>4. Isolation matrix</h3>
<table><thead><tr><th>Observation</th><th>Separate variable</th><th>Evidence required</th></tr></thead><tbody>
<tr><td>The defect follows the changed cable</td><td>Cable versus port</td><td>The same load and the same device</td></tr>
<tr><td>The defect remains on a port</td><td>Port versus configuration</td><td>Confirmed name/parameters and peripheral</td></tr>
<tr><td>Appears at start of mechanism</td><td>Power, vibration, software</td><td>Chronology and separate measurements</td></tr>
<tr><td>Shoots at the removal of a peripheral</td><td>Peripheral, cable, traffic, food</td><td>Repeat with documented variables</td></tr>
</tbody></table>
<p>Following the cable is a sustained conclusion only if the move has not changed the port, adapter or pregnancy in an uncontrolled way. It writes exactly what you kept. It does not attribute the effect of the first component changed in a group of three.</p>
<h3>5. Minimum configuration</h3>
<p>Prepares a service configuration that contains only the necessary functions of the question. For a module detection problem, you do not need automatic full autonomy routine. For a problem under load, simple non-peripheral start can test only part of the chain.</p>
<p>The removal of some components can produce expected hardwareMap errors. It documents the difference between a test-induced error and the initial defect. It does not interpret the disappearance of the application due to a missing name as proof that the module removed was defective.</p>
<p>If you separate a large group into two, keep the supply and communication dependencies. Removing a knot from a chain may affect the devices behind it. A half-system test must have a known functional topology.</p>
<h3>6. Expansion and peripheral</h3>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/expansion-hub-troubleshooting">REV — Expansion Hub Disordershooting</a> starts from power supply, LED, messages and communication between hubs. Uses CSE-03 for RS485 topology and module identification. Address, cable and power supply are separate checks.</p>
<p>On a USB device, keep the port and adapter in the inventory. On a sensor, keep the bus and the type of driver configured. We changed the sensor doesn't fully describe the experiment if you changed the cable, power or port.</p>
<h3>7. Separate brownout, ESD and software flaw</h3>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/control-hub-troubleshooting">REV — Control Hub Disordersshooting</a> recommends looking for patterns, including problems associated with starting mechanisms, and warns of confusion between correlation and cause. Uses power, LED and process data together; does not complete a voltage drop that has not been observed.</p>
<p>The CSE-20 explains the specific ESD/USB warning and the limits of a disconnection. A change that reduces the frequency of the problem is useful, but should not be reported as a complete demonstration of the cause. It also keeps the alternatives compatible with the data.</p>
<h3>8. Controlled replacement</h3>
<ol><li>Identify the original piece and the replacement compatibility.</li><li>Write down the condition before the change.</li><li>Modify a single item or a justified group.</li><li>Repeat the same test and record the result.</li><li>Return to the previous configuration only where proof can be made under appropriate conditions.</li><li>Separates the recovery of the conclusion function on the play.</li></ol>
<p>Do not move a piece suspected of electrical failure onto a well-known system just to see if it affects it. The replacement should not be exposed to a power supply or a short yet unclear. Climbing to the service is a legitimate result when the proof cannot be made controlled.</p>
<h3>9. Closing criterion</h3>
<p>A successful first start is a test, not a full validation. It defines the relevant cycles: start, function, stop, reconnect and repeat under documented conditions. It does not declare compatibility with the task of the match on the basis of a test without mechanism.</p>
<p>The report shall state what has been repaired, what checks have been carried out and what remains unnoticed. It shall retain the final configuration and the reason for each change, so that another member does not accidentally redo the original assembly.</p>
<h3>Passive laboratory</h3>
<p>Fictitious file: problem disappears after simultaneous change of battery, cable and port. Writes the permitted conclusion and three evidences that would separate the factors. Additional file: removal of a mode immediately generates a configuration error. Explains why the new message does not automatically identify the initial defect.</p>
<p><strong>Hardware execution:</strong> Not performed. No peripheral disconnection or change of source. Plans must include initial condition, test conditions and documented return.</p>

</section>
<section data-cse-module="CSE-05" data-atlas-language="en">
<h2>CSE-05 — The complete power path and electrical fault diagnosis</h2>
<p>In an FTC robot, the power supply does not end at the battery label. The current passes through a circuit that includes battery, its protection, switch, cables, connectors and distribution to consumers. Any common portion more consumers can influence the behavior of the entire robot. An motor that starts can coincide with the loss of communication, without the initial problem being the network. Conversely, a disconnection does not show an electrical defect alone. The objective of this chapter is to build a verifiable explanation, starting from the state of the system and from the evidence.</p>
<h3>1. Draw the circuit you actually have</h3>
<p>On a sheet, it tracks the power from the battery terminals to the Control Hub and, if there is, to the Expansion Hub and the other devices. It includes the return of the current, not only the positive wire. It marks each detachable connection and each common segment. The RS485 cable transports communication between hubs; it does not replace the power path. An Expansion Hub may have power and yet not communicate, or it may lose power while Control Hub continues to operate.</p>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/robot_building/wiring_guide/wiring-guide.html">FIRST Official Wiring Guide</a> explains the 12 V distribution, access to the switch and fixing the cables. Uses the actual robot scheme to identify the common segments. A distribution with different branches does not eliminate the resistance of the battery or the common segment before branching.</p>
<p>Conceptual example: hubs A and B have a common feed branch up to point X. If both reset simultaneously, the common segment is worth investigating. If only B disappears, its branch is a more specific hypothesis. These remarks order the investigation; do not automatically exclude a software defect or two independent problems. Note what you directly observed and what you deduced.</p>
<h3>2. Classify the event before you choose the remedy</h3>
<table><thead><tr><th>Observation</th><th>Next question</th><th>Unjustified conclusion</th></tr></thead><tbody>
<tr><td>No sign of initiation</td><td>Is it enough to feed the device through the intended route?</td><td>The application is corrupt.</td></tr>
<tr><td>Restart when mechanisms start</td><td>What does the voltage, logbook and hub condition show around the event?</td><td>The PID reset Android.</td></tr>
<tr><td>Disappears only Expansion Hub</td><td>What's going on with the power and communication of his ramor?</td><td>Surely it's the RS485 cable.</td></tr>
<tr><td>DS loses contact, RC seems active</td><td>Is there evidence of a restart, or only a communication interruption?</td><td>The battery is faulty.</td></tr>
<tr><td>One output no longer moves the mechanism</td><td>Is the control, port, wiring and mechanics consistent?</td><td>The whole robot went into brownout.</td></tr>
</tbody></table>
<p>It separates the disappearance of a message from the recovery of the function. After a restart, the fact that the network appears again does not prove that RC communicates well with the modules or that the robot is ready to activate. The return must be checked on layers, with the mechanisms in a safe state.</p>
<h3>3. The measured voltage has a place and a moment</h3>
<p>A value must be accompanied by the measuring place, the active charge and the moment. The voltage reported by a hub sensor does not automatically represent the exact voltage from the battery terminals at the same time. A slow display may miss a short interruption. Therefore, the correct formulation is "the minimum observed in this recording, not "the absolute minimum of the system. It keeps limits even if the graph shows clean.</p>
<p>Teaching model: at a current of 10 A, a segment with equivalent resistance of 0.03 δ produces a drop of 0,30 V. At 20 A, the same model produces 0,60 V. Resistive loss increases from 3 W to 12 W, because P = I2R. Values are hypothetical, not specifications for an FTC connector and not acceptance thresholds. They show why an apparently non-important contact can matter more when starting multiple mechanisms.</p>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/robot_building/best_practices/power-management.html">FIRST Power Management</a> It links consumers' simultaneous demand for voltage drops and possible power or communication losses. It plans tasks and measures the behaviour of the real combination. A smaller order may reduce demand in a given case, but the effect depends on the mechanic and controller; check it, does not assume it.</p>
<h3>4. Inspect with power disconnected before a dynamic test</h3>
<p>It stops the system and disconnects the battery before the connection inspection. It follows the insulation, the fixing of the battery, the cables trapped in the mechanisms, the mechanical tension on the moulds and the visible contacts damaged. It manipulates the right connector without pulling the wires. It does not cause disconnections by moving the cables on an active robot and does not create an motor lock to get a spectacular graphics.</p>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/12v-battery-best-practices-and-troubleshooting">REV Battery Best Practices</a> recommends checking the connector, wires and safety and warns against the use of battery with serious damage. It respects the instructions of the charger and concrete battery. A burned safety requires and investigation of the cause; replacing it with a higher value or circumventing the protection does not constitute diagnosis.</p>
<p>Do not confuse the continuity check with the test under load. A contact may seem connected to a simple check and yet to introduce losses into operation. Direct electrical measurement requires suitable instrument and procedure: does not put the configurable multimeter for direct current between the battery terminals. For the laboratory of this chapter there is sufficient unpowered inspection and analysis of existing logs.</p>
<h3>5. Reference battery is a controlled comparison</h3>
<p>Label the batteries by neutral identifiers, e.g. A and B. Note the charge, cooling/repause period, load and test conditions. Replace the battery with the shutdown system, keeping the other conditions. If the phenomenon disappears with B, you have a useful association with changing the battery and reconnecting it. You have not yet separated the battery status from a restored contact during the change.</p>
<p>A repeated comparison may reinforce the hypothesis, but it does not justify the repetition of an event that produces heating, stopping or damage. If there are abnormal signs, stop the test and solve the problem before continuing. The purpose is to establish a reliable configuration, not build up resets. It does not declare the battery good for all tasks only because the robot starts.</p>
<h3>6. Log links context effect</h3>
<p>For each event, record the sample identifier, battery, code version, controlled mechanisms, time of order, observed voltage, DS/RC messages and what devices remain active. Distinguish the time of the device from the time of the logger and note whether the clocks are synchronized. A restart can even interrupt the recording you needed; the lack of the last line does not show a single cause.</p>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/control-hub-troubleshooting">REV Control Hub Troubleshooting</a> treats disconnection associated with starting a mechanism as a possible brownout index and recommends collecting patterns and diagnostic data. Keeps the probabilistic formulation. The disconnection sound is an event signal, not a voltmeter and no full diagnosis.</p>
<h3>7. Passive mini-laborator — three files, three assumptions</h3>
<p>Use the following fictitious files. Do not perform defects on the robot. For each, write the observation, two assumptions, the next check and return condition to a known state.</p>
<table><thead><tr><th>Folder</th><th>Date available</th><th>What to do separately</th></tr></thead><tbody>
<tr><td>A</td><td>DS loses contact after command; the log has a blank; there are no quick voltage readings.</td><td>RC restart, a power problem and radio loss remain distinct hypotheses.</td></tr>
<tr><td>B</td><td>Control Hub remains active; Expansion Hub disappears; the scheme shows a separate branch for it.</td><td>Local power, RS485 and configuration require different evidence.</td></tr>
<tr><td>C</td><td>With battery B no longer appears the problem; the change assumed and the reconnection of the mold.</td><td>The observed improvement does not automatically isolate the contact battery.</td></tr>
</tbody></table>
<p><strong>Expected result:</strong> no file allows final verdict only from the data provided. A good file proposes a check that distinguishes the assumptions. <strong>Observed result:</strong> complete with your own analysis, without inventing readings. <strong>Rollback:</strong> keep the reference scheme and configuration, mark the suspect components and document the conditions to be met before reactivation.</p>
<h3>8. Remediation, Verification and Conclusion Limit</h3>
<p>After replacing an element, first check the assembly without power, then start and communication, then function under the conditions planned for that robot. Choose gradual tests, with operator and accessible shutdown. Do not combine electrical repair, change control parameters and update software in a single experiment if you want to identify the effect of each change.</p>
<p>The final report may say: "Under the recorded conditions, configuration B has finished the tests without the previous symptom."To say "the problem is eliminated," you have to define what conditions you checked and what remained untested. The sag simulator helps to understand the model; it does not certify the battery, connectors or protections of a real robot.</p>
<h3>Check it out</h3>
<ol><li>Why is power supply a hub and its communication two separate checks?</li><li>What common elements do you investigate when two hubbubs reset together?</li><li>Why does a good minimum in telemetry not exclude a short transit?</li><li>What additional variable changes when you replace the battery?</li><li>What loss produces the model from 0.03 to 20 A and why doesn't the hardware threshold become?</li></ol>
<p><strong>Correction check:</strong> the power supply does not guarantee valid data; the common path is followed; the sampling has limits; the reconnection can change the contact; the example gives 12 W and uses a hypothetical resistance. <a href="https://ftcprogrammingatlas.com/node/999517">Current-Aware Motor Control</a>; for circuit and units return to <a href="https://ftcprogrammingatlas.com/node/999681">Electricity for FTC</a>.</p>
<p><strong>Glossary:</strong> power path — power supply and return; branch — part dedicated to a group of consumers; sage — voltage decrease under load; brownout — power supply insufficient for stable operation; reference configuration — documented state with known behaviour; minimum observed — lowest value captured, within measurement limits.</p>

</section>
<p><strong>Validation limits:</strong> source review and synthetic examples do not certify operation on a physical robot. Device-specific tests, screenshots and version-dependent interface checks remain pending.</p>
$english$ from 6912 for 0) where project_id='ftc-main' and id=1607 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$

<section data-cse-module="CSE-30" data-atlas-language="en">$english$ from 6911 for 0) where project_id='ftc-main' and id=1607 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 1 for 243) where project_id='ftc-main' and id=1607 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1607 and entity_type='node' and field_name='content' and language='en') is distinct from '2c00ef350508c714d1309af9ba49d0d9' then raise exception 'Content changed: atlas_translations/1607'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999574) is distinct from 'a9fd2713f294dda75ea771b3d2049f47' then raise exception 'Content changed: atlas_nodes/999574'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $english$$english$ from 47970 for 2) where project_id='ftc-main' and id=999574;
update public.atlas_nodes set content=overlay(content placing $english$$english$ from 47478 for 36) where project_id='ftc-main' and id=999574;
update public.atlas_nodes set content=overlay(content placing $english$$english$ from 23064 for 2) where project_id='ftc-main' and id=999574;
update public.atlas_nodes set content=overlay(content placing $english$$english$ from 22732 for 41) where project_id='ftc-main' and id=999574;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999574) is distinct from '0af66c785ee61e08d86373b838a60825' then raise exception 'Content changed: atlas_nodes/999574'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=3019 and entity_type='node' and field_name='content' and language='en') is distinct from '4323cb7187acca9838ddb98824900b7d' then raise exception 'Content changed: atlas_translations/3019'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$

<section data-cse-module="CSE-16" data-atlas-language="en">
<h2>CSE-16 — TCP/IP and networking fundamentals for FTC</h2>
<p>I'm connected to Wi-Fi, but the page doesn't go. It describes a symptom, not cause. Radio connection, IP configuration, transport and application are different steps. In this chapter you can name each step and formulate a check that answers a precise question. Numerical examples are didactic; real addresses are read from the system used.</p>
<p><strong>Objectives:</strong> distinguish IP from MAC, explain DHCP, read a URL, identify client/server roles and compare TCP, UDP, HTTP and WebSocket. Prerequisites: architecture from <a href="https://ftcprogrammingatlas.com/node/999586">FTC control system</a>. This extension prepares the configuration of the CSE-17 point access, the CSE-18 radio study and the CSE-19 port conflicts.</p>
<h3>1. Four questions before troubleshooting</h3>
<table><thead><tr><th>Practical level</th><th>Question</th><th>What the answer proves</th></tr></thead><tbody>
<tr><td>Link</td><td>What network is the interface associated with?</td><td>There is a declared association, not guaranteed access to the application.</td></tr>
<tr><td>IP and routing</td><td>What address, prefix and route are used?</td><td>Identify the configuration by which the system is trying to reach its destination.</td></tr>
<tr><td>Transport</td><td>What protocol and what port are targeted?</td><td>Identify the service access point.</td></tr>
<tr><td>Application</td><td>What request gets what answer?</td><td>Separate the availability of the service from the operation required.</td></tr>
</tbody></table>
<p>Imagine arriving at a building: entering the grounds, finding the building and finding the office are separate checks. The analogy helps you identify the layers, but a correct building address does not guarantee that every office exists. Keep observations separate by layer and avoid the blanket verdict that the robot’s internet is broken.</p>
<h3>2. IP, prefix and gateway</h3>
<p>An IPv4 address identifies an interface in the context of the network. The prefix shows the part of the network. <code>192.168.43.23/24</code>The network is <code>192.168.43.0/24</code>And the equivalent mask is <code>255.255.255.0</code>. Do not deduct the prefix only from the first numbers of the address; record the actual configuration.</p>
<p>The gateway is the next router used for routes that indicate it. If the destination is considered local, communication does not require a router to the internet. A gateway or a configured DNS does not certify the existence of Internet access. Conversely, the absence of the internet does not in itself prevent a local service from functioning.</p>
<p><a href="https://www.rfc-editor.org/rfc/rfc1918">RFC 1918</a> private IPv4 interval reserve, including <code>192.168.0.0/16</code>. These addresses can be reused in separate networks. Two hubs in separate networks can have the same numerical address; this is not the unique number of the robot. Before access, identify and network, not only the stored IP.</p>
<h3>3. MAC and local resolution</h3>
<p>MAC is an interface level address, distinct from IP, SSID and network password. In the network family discussed here it usually appears as six hexadecimal bytes. For IPv4 on a compatible link, ARP resolves the correspondence between a protocol address and the link address required for transmission; the basis of the mechanism is <a href="https://www.rfc-editor.org/rfc/rfc826">RFC 826</a>.</p>
<p>These identities have different purposes: SSID calls the network, MAC identifies the interface at the connection level, and IP participates in the address and route. None is alone proof that you have opened the desired application. Do not copy a MAC address in the URL field and do not treat the recognition of an address as user authentication.</p>
<h3>4. DHCP and coexisting roles</h3>
<p><a href="https://www.rfc-editor.org/rfc/rfc2131">DHCP, RFC 2131</a>, allows a client to obtain configuration parameters such as an IP address from a server. In an initial usual flow appear Discover, Offer, Request and ACK. Dynamic attribution can have a validity duration, called lease. An address previously obtained should not be assumed to be current for any future connection.</p>
<p>Server . describes a role in a protocol. Access point provides access to the radio connection; DHCP server provides configuration; the web server responds to web requests. The same equipment can perform several roles. The fact that DHCP provided an address does not demonstrate that the web server runs. The fact that the browser is HTTP client does not transform it into Driver Station.</p>

<h3>5. Read the console URL</h3>
<p>Guide <a href="https://docs.revrobotics.com/duo-control/menu/control-hub-gs/connect-to-the-control-hub-robot-control-console">REV — Connect to the Robot Control Console</a> document local Wi-Fi access to <code>192.168.43.1:8080</code>. For explicit reading of the components we use <code>http://192.168.43.1:8080/</code>. It is the pattern of the documented method; another service interface may have another address.</p>
<table><thead><tr><th>Component</th><th>Example value</th><th>Signification</th></tr></thead><tbody>
<tr><td>Scheme</td><td>http</td><td>Protocol to the web application</td></tr>
<tr><td>Host</td><td>192.168.43.1</td><td>Numeric destination</td></tr>
<tr><td>Port</td><td>8080</td><td>Point of service concerned</td></tr>
<tr><td>Path</td><td>/</td><td>Resource requested in service</td></tr>
</tbody></table>
<p>The port and the route shall not be replaced by: <code>:8080</code> doesn't mean <code>/8080</code>. Enter the address in the address bar. Using a literal IP eliminates the need to resolve a DNS name for that host, but does not fix a wrong route. Do not automatically change the scheme in HTTPS assuming that any HTTP service also offers TLS.</p>
<h3>6. Port, socket and connection</h3>
<p>A transport endpoint is described by protocol, address and port. A socket is the object by which the program uses communication. For a TCP connection you follow both heads: the address and port of the client, the address and port of the server. The client frequently uses a temporary local port; he/she must not copy the server port on his/her side.</p>
<p>Conceptual example: <code>192.168.43.23:53000</code> communicate via TCP with <code>192.168.43.1:8080</code>. The 53000 number is chosen only for illustration. Several clients can access the same service without each receiving a different server port. TCP and UDP ports belong to separate spaces; the same number does not certify the same protocol.</p>
<p>The consequence for the diagnosis is concrete: it notes the protocol together with the port. Port 8080 is without context does not describe the whole service. Bind mechanisms, services that compete and the interpretation of an exception of occupied address are developed in the CSE-19, after the configuration of the access and the study of the radio connection.</p>
<h3>7. TCP and UDP: properties, not classification</h3>
<p><a href="https://www.rfc-editor.org/rfc/rfc9293">TCP, RFC 9293</a>, provides the application with a reliable and orderly flow of bytes, with detection of losses and retransmissions. The flow does not automatically keep the boundaries of the application messages: two writings do not require the recipient to make two proper readings. The application protocol must define the delimitation. Reliability does not promise a maximum delivery time or success of an operation after a definitive fall.</p>
<p><a href="https://www.rfc-editor.org/rfc/rfc768">UDP, RFC 768</a>, is the basis of the datagram model; the basic mechanism does not guarantee delivery, order or protection against duplicates. The application can add sequence numbers, confirmations or other mechanisms. The basic RFC is not the inventory of all subsequent extensions. The UDP choice does not automatically produce small latency and does not replace network measurement.</p>
<p>For robots, the useful question is what late information means. An old command can be useless even if it reaches intact. Therefore, integrity, order and freshness must be separated. The chapter does not assign all FTC channels the same transport: it checks documentation and implementation of the SDK version for the concrete channel analyzed.</p>
<h3>8. HTTP and WebSocket</h3>
<p><a href="https://www.rfc-editor.org/rfc/rfc9110">HTTP, RFC 9110</a>, defines the semantics of requests and responses: method, target, status code, previews and content. An HTTP response received shows that an exchange with a service has taken place; the code and content must be interpreted for the requested operation. The version counts: HTTP/3 uses QUICK over UDP, so the statement any HTTP is TCP . . . is too wide.</p>
<p><a href="https://www.rfc-editor.org/rfc/rfc6455">WebSocket, RFC 6455</a>, describes the handshake and bidirectional exchange of messages over the TCP connection of the basic protocol. It does not require by definition a port number separate from the web service. A loaded page does not prove that its live data channel has also been established.</p>
<p>In a telemetry interface, you can have visible HTML and frozen values. Split loading the page, connecting the flow and producing data from the application. This is an investigation hypothesis, not an affirmation about the protocol of each Dashboard or Panels version. Identify the library and building before documenting the concrete channel.</p>
<h3>9. Passive laboratory: URL and subnet</h3>
<p>Run in Python 3 next example. He interprets strings and calculates membership in a network; does not open sockets and does not send packages. The laptop address and prefix are fictitious, not values imposed on your device. APIs are documented in <a href="https://docs.python.org/3/library/ipaddress.html">ipaddress</a> and <a href="https://docs.python.org/3/library/urllib.parse.html">Urllib.parse</a>.</p>
<pre><code class="language-python">from ipaddress import ip_address, ip_interface
from urllib.parse import urlsplit

url = urlsplit("http://192.168.43.1:8080/")
laptop = ip_interface("192.168.43.23/24")
hub = ip_address(url.hostname)
other = ip_address("192.168.44.23")

assert (url.scheme, url.hostname, url.port, url.path) == (
    "http", "192.168.43.1", 8080, "/"
)
assert str(laptop.network) == "192.168.43.0/24"
assert hub in laptop.network
assert other not in laptop.network
print(url.scheme, url.hostname, url.port, url.path)
print(laptop.network, hub in laptop.network, other in laptop.network)
</code></pre>
<p><strong>Expected result:</strong> the first line shows the URL components; the second shows <code>192.168.43.0/24 True False</code>. This calculation confirms the numerical belonging for the prefix introduced. The same subnet does not guarantee access; a destination from another subnet can be accessed via routing. It does not transform the result into a connectivity test.</p>
<p><strong>Observation on the robot:</strong> Not performed. <strong>Rollback:</strong> the example does not change configurations. For a real file, read the SSID, interface, IP, prefix and service address; keep unknown fields unobserved. Do not use the demonstration values as justification to manually set the IP of the hub.</p>
<h3>10. Three diagnostic files</h3>
<ol><li><strong>SSID correct, address unknown:</strong> check the interface configuration first; do not claim that the web service has fallen.</li><li><strong>URL written with /8080:</strong> correct the separation of host/port/cale and repeat the documented access; a URL error does not prove radio interference.</li><li><strong>Page appears, data remains old:</strong> note the time and channel affected; investigate separately the flow and source of data. Do not use the loading of the page as a certificate of the entire system.</li></ol>
<p>For each file, write the observation, hypothesis, verification and limitation of the conclusion. Do not invent a response time and do not call a check passed away without recorded result. Compare the measurements and the three times explained above in this lesson.</p>
<p><strong>Glossary:</strong> endpoint — end of communication; leases — valid allocation; subnet — subnet; gateway — next router; datagram — UDP data unit; flow — TCP byte succession; handshake — initial negotiation; client/server — roles in a protocol.</p></section>
<section data-cse-module="CSE-17" data-atlas-language="en">
<h2>CSE-17 — Control Hub Access Point: local access and connection recovery</h2>
<p>Control Hub can create the local network through which Driver Station communicates with the robot and laptop reaches the programming tools. The objective of this chapter is to be able to identify the correct network, open the appropriate console, prepare a controlled change and choose a justified recovery path. The existence of a network in the list does not mean that all of the robot's services work.</p>
<p><strong>Pre-requisites:</strong> CSE-16 of this lesson for IP, port and URL; <a href="https://ftcprogrammingatlas.com/node/999493">CSE-12–15</a> for REV clients, versions and copies. The procedures below are documented, not the results of a test on the device. The OS version of an unspecified hub remains unknown; we do not complete it with the version found in a guide.</p>
<h3>1. Access point and Wi-Fi Direct</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/wifi_technology/wifi-technology.html">FIRST — Wi-Fi Technology and Direct Connections</a> distinguishes two topologies: Control Hub uses a point access, and a Robot Controller on the phone uses Wi-Fi Direct. For access point, the client connects with the network password; there is no manual acceptance step on the hub screen characteristic of the first Wi-Fi Direct connection described for phones.</p>
<p>Therefore, an instruction that requires you to accept a P2P invitation on the RC phone must not be automatically transplanted on Control Hub. Driver Station is the role of the operating application; the laptop connected for development is another client. The FIRST Guide differentiates the work in the workshop, where there may be additional clients, from the context of a match. For participation, consult the season rules and technical staff; this chapter does not certify a competitive configuration.</p>
<h3>2. Identify the target before connecting</h3>
<p>Build a minimum file: the product, the physical identity, the name of the network observed, the client used and the available versions. The network name is SSID; it is not an IP address and does not identify the source of an APK alone. If you have more hubs on the table, set from the inventory which is sought. Do not modify the first device whose name seems familiar.</p>
<p>Factual example: The inventory label says B-test robot, and the laptop has saved two similar networks. In the access card you write the link between the label and the SSID confirmed, then you check the device in the open console. If this link is missing, you keep the field unknown. A valid web response from another robot is not a success of the verification.</p>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/program_and_manage_network/Connecting-a-Laptop-to-the-Program-&amp;-Manage-Network.html">FIRST — Program &amp; Management Network</a> shows where the access information in the Program &amp; Manage is read and how it compares to the network chosen on the laptop. The password capitals matter. Examples of SSID and password in the captures are not the guaranteed data of your equipment.</p>
<h3>3. Wireless access to RC console</h3>
<p><a href="https://docs.revrobotics.com/duo-control/menu/control-hub-gs/connect-to-the-control-hub-robot-control-console">REV — Connect to the Robot Controller Console</a> document default name with FTC- or FIRST- prefix and four characters as well as default password <code>password</code>. These are initial identification marks, not assumptions about a hub already configured.</p>
<ol><li>Feed the hub according to the guide and identify its network.</li><li>Select the SSID confirmed on the client and enter the current password.</li><li>Check the association with the chosen network.</li><li>For the documented Wi-Fi method, open <code>http://192.168.43.1:8080/</code> in the address bar.</li><li>Confirm that you've reached the target console before any modification.</li></ol>
<p>REV states that this link is local, without internet access through the hub. The message "without the internet" does not prove the failure of local access. On another operating system, the network selector can look different; it does not imply the position of a button in the Windows captures of the guide.</p>
<h3>4. Wired Path and RHC Differences</h3>
<p>The same REV guide shows for RHC2: USB-C connection to Control Hub, selecting the device from Hardware, then Navigation and <strong>Open Console</strong> from the Program &amp; Manage area. It is a useful service path when working on wireless settings. Check the client's product and build, not just the name of the window.</p>
<p>Page <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/ch-wifi">Managing Wi-Fi</a> It also includes captures with older navigation through the Program and Manage. The difference between captures does not prove that the hub is defective. It uses the documented route for the client generation and the target function, with reference to CSE-12 and CSE-13. If the menu does not match, note the version and capture, without inventing an equivalent.</p>
<p>Do not confuse the local console with the general Android interface, with the REV Hardware Client or with a dashboard added by a library. They can be used in the same workflow but have different purposes and access conditions. A functional wired service connection does not certify the radio connection.</p>
<h3>5. Preparing for Change</h3>
<p>The plan of a change must exist before Apply. Note the current values that can be read, the desired values and the client you will return from. Keep the password in a controlled place of the team; the public file may indicate where it is administered, without reproducing it. Credit captures are not included in the public documentation.</p>
<table><thead><tr><th>Field</th><th>What are you preparing?</th><th>What to check after</th></tr></thead><tbody>
<tr><td>SSID</td><td>Target name and device identification</td><td>New network observed</td></tr>
<tr><td>Password</td><td>Credential and storage mode</td><td>Connection with current value</td></tr>
<tr><td>Band/channel</td><td>Client capabilities and the reason for the change</td><td>Access to each client required</td></tr>
<tr><td>Service path</td><td>Documented method available</td><td>Access to the target console</td></tr>
<tr><td>Return</td><td>Previous known values</td><td>Recorded results and limits</td></tr>
</tbody></table>
<p>This table is an editorial plan, not a set of installed values. An empty field is not fixed by guess. If you don't know the previous password, you can't promise the exact return to it; you can plan a new configuration known through a supported procedure.</p>
<h3>6. Change in Management</h3>
<p><a href="https://docs.revrobotics.com/duo-control/menu/control-hub-gs/updating-wifi-settings">REV — Updating Wi-Fi Settings</a> place name, password, band and channel in Manage and apply in <strong>Apply Wi-Fi Settings</strong>. Not all fields need to be changed. The guide also marks the historical difference introduced by RC 5.5 for the joint application of the settings; this is not a recommendation to install the old version.</p>
<p>After application, connect wireless clients with new data. REV shows that the USB service connection can remain available, but displaying changes in the client may require re-opening or rescanning, after the interface used. Redeeming in the form of the team and changing the implicit password are documented by REV; the name for the competition faces the current rules.</p>
<p>From the point of view of the experiment, it keeps a clear question: do you change the identity of the network or investigate radio behavior? If you simultaneously modify numerous variables, a different result is harder to explain. Even when the interface allows common application, the diary must list each field changed.</p>
<h3>7. Verification after reconnection</h3>
<p>The verification has several levels: the client sees the desired SSID, the association succeeds, the target console opens, and Driver Station restores the expected communication. Note each result separately. Do not use the simple appearance of SSID to hack the RC application or the correct execution of the robot.</p>
<p>In a real test, define before what is successful and when you stop the investigation to keep the logs. A successful message to save the form confirms the operation reported by the interface, not the entire chain to the robot. It is not necessary to start a mechanism to prove that you have regained access to the console.</p>
<h3>8. The symptom determines the next step</h3>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/control-hub-troubleshooting">REV — Control Hub Disordersshooting</a> It draws attention to clients who return to a network memorized with the internet and to managed environments that can block unauthorized points. Check the actual network after failure, not just the one selected at first. In a managed environment, talking to the administrator is a way of diagnosis.</p>
<table><thead><tr><th>Observation</th><th>Justification for verification</th><th>Conclusion not yet allowed</th></tr></thead><tbody>
<tr><td>SSID absent</td><td>Identity, food, compatibility and wired path</td><td>‘APK must be reinstalled</td></tr>
<tr><td>Rejected password</td><td>Current target and credential</td><td>‘All data must be deleted</td></tr>
<tr><td>Wi-Fi associated, inaccessible console</td><td>Address, route, port and service of CSE-16</td><td>The word is definitely wrong.</td></tr>
<tr><td>Accessible console, DS without communication</td><td>Status of applications and relevant logs</td><td>Wi-Fi works perfectly in any condition</td></tr>
</tbody></table>
<p>The table expresses working questions, not automatic diagnostics. It keeps the timeline: what was observed before, what changed and what followed. A reset can eliminate the symptom and at the same time the information that would have explained it.</p>
<h3>9. Documented Wi-Fi Reset</h3>
<p>In <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/ch-wifi#wifi-reset">REV — Wi-Fi Reset</a>The procedure uses User Button:</p>
<ol><li>With the hub off, hold the button.</li><li>Feed the hub by keeping the press.</li><li>Release when the LED starts the multicolor sequence.</li><li>Wait for the documented completion, indicated by blue then green, before reconnecting.</li></ol>
<p>REV warns that the operation can take a few minutes and that it returns to the default name/word and 2.4 GHz. Do not invent a universal number of press seconds. Wi-Fi reset and change the band by button are different operations; the latter has OS version conditions and is not a substitute for this flow.</p>
<p><a href="https://revrobotics.eu/content/docs/REV-31-1595-UM.pdf">Control Hub Manual 2020, Section 2.8</a>, describe keeping the Robot Controller app at Wi-Fi reset. It is a historical reference, not a complete picture of current menus. Network reset is not an Android deletion instruction, project restore or firmware return. After recovery, document the current configuration and resume the checks.</p>
<h3>Passive laboratory and evaluation</h3>
<p><strong>Fictitious entries:</strong> a changed SSID hub, a laptop with a saved old profile and a file that does not contain the current password. Prepare three plans: reading through an available service path; reconnecting after a known change; Wi-Fi reset when normal recovery is not available. For each, separate the conditions, effect and proof required.</p>
<p><strong>Expected result:</strong> choose a procedure compatible with the available information and describe how you confirm the target after return. <strong>Observed result on the device:</strong> Not executed. <strong>Rollback:</strong> The laboratory is on paper and does not modify equipment; for real application you use the known previous values or an explicit new configuration.</p>

<h3>Visual resources and follow-up</h3>
<p>The REV guides linked above contain official captures. Page Update Wi-Fi Settings includes <a href="https://youtu.be/Knr3b77Bacw">Wi-Fi configuration video</a>; Connect to the Robot Controller Console includes <a href="https://youtu.be/fyxpptqQumw">browser access</a>. They are external resources indicated by documentation; they do not represent a visual audit of the installed building itself.</p>
<p><strong>Glossary:</strong> access point — radio access point; SSID — network name; memorized profile — configuration saved by the client; RC console — local programming and administration interface; recovery — restoration of access by a documented method.</p>

</section>
<section data-cse-module="CSE-18" data-atlas-language="en">
<h2>CSE-18 — 2.4 GHz versus 5 GHz: interference, latency and packet loss</h2>
<p>A useful connection to the robot must transport the information in time, under the conditions in which the robot will work. The number of bars or a high value in Mbps does not describe this behavior alone. The chapter links the choice of the band of measurable observations and shows how you compare two configurations without confusing a good average with a constant connection.</p>
<p><strong>Objectives:</strong> you distinguish channel band and channel width; you separate the signal power from the bond rate; you explain latency, delay variation and lack of answers; you design a repeat comparison. Prerequisites: CSE-16 and CSE-17 from this lesson. No universal channels, official ping thresholds or changes are prescribed on a device with unknown version.</p>
<h3>1. Band, channel and channel width</h3>
<p>The band is the frequency region, e.g. 2.4 GHz or 5 GHz. The channel is an allocation in that region. The channel width describes how far the spectrum is occupied; it is not the same as the transfer rate in Mbps. Two configurations that have different channel numbers can still use the overlapping spectrum, depending on the width and the channel plan.</p>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/monitoring_wireless_environment/monitoring-wireless-environment.html">FIRST — Monitoring the Wireless Environment</a> It illustrates the overlap of 2.4 GHz channels and uses the American example 1/6/11. It does not transform the scheme into a universal list of channels allowed: the region, the device and the configuration matter. The page describes non-Wi-Fi traffic as a possible degradation factor.</p>
<p><a href="https://www.cisco.com/c/en/us/td/docs/wireless/controller/9800/technical-reference/c9800-best-practices.html">Cisco — Catalyst 9800 Best Practices</a> explains the aggregation of 20 MHz channels for larger widths and compromises in dense environments. We use the source for the concept, not for Control Hub configuration commands. 5 GHz never overlaps is too general if you ignore aggregate widths. A Cisco menu does not certify the existence of the same options on the hub.</p>
<h3>2. Choosing the band for the real set</h3>
<p><a href="https://docs.revrobotics.com/duo-control/menu/control-hub-gs/updating-wifi-settings">REV — Updating Wi-Fi Settings</a> document the two bands of the Control Hub and recommend 5 GHz for the communication of the robot in competition, with the driver station compatibility check. This recommendation does not mean that any client can use any channel or 5 GHz eliminates interference.</p>
<p>FIRST describes the more limited radius of the 5 GHz band as a possible advantage in a crowded room. For your project, the question remains concrete: does the whole work in the necessary positions and orientations? A test with the hub on the table and the client next to it does not automatically represent the complete robot, with panels, mechanisms and operator at work distance.</p>
<p>Build a matrix with each required client, available tape and the observed result. If a client does not see the network after changing, do not immediately deduce that the password is wrong. Return to identification and compatibility using CSE-17. Do not copy the historical phone tables as certification for all current devices.</p>
<h3>3. Strong signal and channel available are different questions</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-wifi-monitoring/tech-tip-wifi-monitoring.html">FIRST — Monitoring Your Robots Wi-Fi Connection</a> separate Signal Strength from Link Speed. The first describes the signal level, the second negotiated bond rate. The page explains the effects of distance, noise and congestion, as well as the influence of the orientation of the robot and metal nearby.</p>
<p>Think of a room where you hear the speaker clearly, but you have to wait for others to finish. This analogy explains why a strong signal does not guarantee immediate access to the environment. Two current networks do not automatically mean two sources with the same load: one can rarely transmit the other much. Numbering SSIDs is an incomplete observation.</p>
<p>The displayed connection rate is not the useful volume of data delivered to the application per second. Keep in the indicator label report exactly as it appears in the instrument and explain what it measures. Do not convert a value into Mbps in milliseconds of response without an additional model and data.</p>
<h3>4. Driver Station indicator limits</h3>
<p>The FIRST Monitoring Guide describes the switching of the display by reaching the network/ping area. It also warns about a Hub Driver bug: Link Speed can stay at the initial negotiated value, affecting also the bars. Before concluding, record the version and check if the observation is updated on your device; we do not declare here a tested or repaired build.</p>
<p>A catch is useful if you know when and under what conditions it was made. A value that remained fixed does not prove that the environment remained the same. It keeps logs, interval and actions from the same period. This allows another member to compare behavior without guessing the order of events.</p>
<h3>5. Latency, RTT and data privacy</h3>
<p>The latency shall be defined by the head of the measurement. <a href="https://www.rfc-editor.org/rfc/rfc2681">RFC 2681</a> define a back-up metric; an RTT includes both directions and response conditions. Do not automatically divide RTT to two to require one-way measurement: directions may have different behaviors. The method and processing time of the response influences interpretation.</p>
<p>For robots, there are separate questions: how long does the network exchange last, how long does the local iteration last, and how old is the observation used by control? A package arrived now can contain an image produced earlier. Resize the section of the three clocks in this lesson and document the source of every time.</p>
<p>Hypothetical example: the operator sees a delay, but the measurement of the network does not change in the same interval. The next step is the correlation with the processing time and the data source, not the declaration of the perfect network. A single metric reduces the uncertainty for a question, without explaining the whole chain.</p>
<h3>6. Jitter: write formula, not just name</h3>
<p><a href="https://www.rfc-editor.org/rfc/rfc3393">RFC 3393</a> warns that the term jitter has different uses and defines IP Packet Delay Variation by differences between single-way delays for selected pairs. A standard deviation of pings or a difference between RTTs should not be presented automatically as the same metric.</p>
<p>In the laboratory below we explicitly report the average absolute differences between consecutive RTTs available and joined in the original list. It is a didactic indicator of the RTT variation, not the implementation of the one-way metric of RFC. When there is a lack of evidence, we do not arbitrarily unite the neighbours on one side and on the other.</p>
<p>Compare and median, percentile and maximum. The average may hide rare large delays; the maximum depends on the length of the sample and the number of observations. A percentile calculated on a small sample may vary greatly. Define the calculation method for two reports to be comparable.</p>
<h3>7. Losses, missing answers and limit of observation</h3>
<p><a href="https://www.rfc-editor.org/rfc/rfc7680">RFC 7680</a>, which replaces RFC 2680, includes in the definition of loss a threshold of waiting and asks for its reporting. Absence of a return response does not locate the loss alone: the request, the answer or its production may be affected. In a practical report first writes what you have noticed.</p>
<p>A jump in the number of a displayed sample may also occur if the application omitted to publish or display. Do not label it without evidence as a lost radio package. Similarly, retransmissions from lower levels may modify the delay without appearing as losses in the result of the application. Chapter CSE-20 develops the diagnosis, after separating services and ports in CSE-19.</p>
<h3>8. Local laboratory with synthetic data</h3>
<p>Two fictitious sets contain 20 samples. A has constant answers; B has a peak and an unanswered sample in the 500 ms didactic window. <code>None</code> It's not the official FTC threshold, and the data doesn't come from a robot.</p>
<pre><code class="language-python">from math import ceil, isclose
from statistics import mean, median

def summary(samples):
    valid = [x for x in samples if x is not None]
    ordered = sorted(valid)
    pairs = [(a, b) for a, b in zip(samples, samples[1:])
             if a is not None and b is not None]
    return {
        "mean_ms": round(mean(valid), 2),
        "median_ms": median(valid),
        "p95_nearest_rank_ms": ordered[ceil(0.95 * len(ordered)) - 1],
        "max_ms": max(valid),
        "unanswered_pct": 100 * (len(samples) - len(valid)) / len(samples),
        "adjacent_rtt_absdiff_ms": round(
            mean(abs(b - a) for a, b in pairs), 2),
    }

a = summary([30] * 20)
b = summary([20] * 18 + [220, None])
assert a["mean_ms"] == 30
assert b["median_ms"] == 20
assert b["p95_nearest_rank_ms"] == 220
assert b["unanswered_pct"] == 5
assert isclose(b["adjacent_rtt_absdiff_ms"], 11.11)
print("A", a)
print("B", b)
</code></pre>
<table><thead><tr><th>Factual series</th><th>Average response</th><th>Median</th><th>p95 nearest-rank</th><th>Maximum</th><th>No response</th></tr></thead><tbody>
<tr><td>A</td><td>30 ms</td><td>30 ms</td><td>30 ms</td><td>30 ms</td><td>0%</td></tr>
<tr><td>B</td><td>30.53 ms</td><td>20 ms</td><td>220 ms</td><td>220 ms</td><td>5%</td></tr>
</tbody></table>
<p><strong>Interpretation:</strong> the response mediums are close, but the series have different behaviors. The absent test is not replaced by zero and does not enter the average of the responses; its percentage is reported separately. p95 is defined here by the rounded ranking up and, for only 19 responses in B, select even the maximum.</p>
<p><strong>Limit:</strong> The function assumes non-negative data and at least two joined responses; it is not a general log parser. It does not assign the series to bands of 2.4 or 5 GHz and does not establish a radio cause. <strong>Observation on the robot:</strong> Not performed. <strong>Rollback:</strong> the example does not modify equipment or settings.</p>
<h3>9. Comparison of configurations in the workshop</h3>
<p>Prepare a file with devices/versions, tape/channel, position, orientation, duration, application load and measurement method. Change a well-defined variable, then repeat the order A–B–A to see if the difference persists when you come back. This reduces some ambiguities, without turning the variable radio environment into a perfectly controlled experiment.</p>
<p>It keeps the duration and number of comparable samples. It also records unfavorable results. If you did the measurement only with the mechanisms stopped, it writes this. If you changed the position of the hub and the channel simultaneously, it does not attribute the entire effect of the channel. A verification in the workshop does not certify the performance in another room.</p>
<p>Define acceptance criteria for robot function and test conditions; does not invent a universal limit of milliseconds. At one event, coordinates the modifications with the technical staff. The change and reconnection procedure is in CSE-17; does not carry out loading traffic on other networks for this laboratory.</p>
<p>FIRST Monitoring the Wireless Environment spectrum diagrams and display examples of the FIRST Monitoring Your Robots Wi-Fi Connection are official resources linked above. There are no captures of the devices tested at this stage. <strong>Glossary:</strong> RTT — time spent; throughput — useful flow; link speed — connection rate; percentile — determined threshold of data distribution; congestion — competition for available resources.</p></section>
<section data-cse-module="CSE-20" data-atlas-language="en">
<h2>CSE-20 — Wireless diagnostics: evidence, hypotheses and recovery</h2>
<p>The robot is disconnected. It is the starting point. For a useful explanation you need to find out what connection disappeared, what remained functional and what happened before. The same symptom observed by the operator can come from radio, power supply, peripheral, client configuration or application. The chapter builds a protocol that keeps these possibilities open until the evidence differentiates them.</p>
<p><strong>Pre-requisites:</strong> CSE-16–18 of this lesson; <a href="https://ftcprogrammingatlas.com/node/999530">CSE-10 and CSE-19</a> for processes, logs and bind; <a href="https://ftcprogrammingatlas.com/node/999490">CSE-05</a> for food. Use <a href="https://github.com/KiyamaPaD/FTC-Programming-Atlas/blob/main/docs/cse/wireless-diagnostic-report-template-en.md">Wireless Diagnostic Markdown File</a>It's a working template, no actual results completed.</p>
<h3>1. Define exactly what you've lost</h3>
<table><thead><tr><th>Observation</th><th>Next question</th><th>That doesn't certify by itself</th></tr></thead><tbody>
<tr><td>DS no longer communicates</td><td>Is the client still associated with the correct network?</td><td>Exclusive radio cause</td></tr>
<tr><td>Console doesn't answer</td><td>The address, route and service are expected?</td><td>Stopping the whole Android</td></tr>
<tr><td>The image is frozen</td><td>The camera, the processing or the flow stopped?</td><td>Loss of all communications</td></tr>
<tr><td>A module doesn't answer</td><td>What local connection of the module was affected?</td><td>DS–RC Wi-Fi loss</td></tr>
<tr><td>RC process reappears</td><td>What does the timeline of the processes and the initial exception show?</td><td>Complete hub boot</td></tr>
</tbody></table>
<p>It writes the observation in verifiable terms. "I have heard the DS notification at the time about X is more accurate than "the antenna died. It records the method of each verification: USB access and wireless access test different ways. The fact that one way goes reduces uncertainty, without certifying all other ways.</p>
<h3>2. Keep status before intervention</h3>
<p>Record the approximate time, operator action, active mechanisms, network configuration and what the devices show. Keep the original logs and work on the children. If you need to quickly recover access, record the exact intervention; events after reset should not be confused with the initial defect.</p>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/downloading-log-file">REV — Accessing Log Files</a> describe the use of RC, Wi-Fi and Updater logs, along with XML settings. Document access via RC console and physical connection, depending on availability. Identify the client's generation before copying a menu path from the page captures.</p>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-operating-system/operating-system-changelog">Changelog Control Hub OS</a> record the addition of WifiLog.txt in 1.1.0 and monitoring/restarting mechanisms in later versions. It explains why the version matters; does not demonstrate what build is installed. Absence of a file from the received package does not prove the absence of the investigated event.</p>
<h3>3. One symptom, several families of causes</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/troubleshooting_wireless_at_events/troubleshooting-wireless-at-events.html">FIRST — Troubleshooting Wireless Issues at an Event</a> list, besides interference, incorrect configuration, batteries, ESD, impact, power demand and electrical connections. Page also shows that a problematic OpMode can contribute to the lack of response. These are possible explanations, not diagnoses automatically applied to any robot.</p>
<p>Build a short list of hypotheses and record the evidence that would distinguish each from the others. Do not follow an endless sequence of changes: changing the channel, APK, battery and camera together produces a result that is difficult to attribute. A useful investigation preserves the link between the question, intervention and outcome.</p>
<h3>4. Radio branch: see what does not measure the instrument</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/monitoring_wireless_environment/monitoring-wireless-environment.html">FIRST — Monitoring the Wireless Environment</a> describes tools for visible networks and spectrum. A Wi-Fi Analyser can display networks, channels and relative levels, but does not measure the actual load alone and does not display non-Wi-Fi activity. An apparently free list does not certify a clean channel.</p>
<p>Correlates observations with the affected range, position and orientation of the robot. A capture made after the room has emptied does not automatically describe the environment during the time of the problem. Refocuses the definitions of RTT, variation and unanswered samples from CSE-18. It does not replace missing data with zero and does not invent an official ping limit.</p>
<p>Advanced radio monitoring is a specialized activity. Specify what has captured the instrument and on which channel, without claiming that an ordinary application log contains all radio frames. At this stage no traffic catches or spectrum measurements were made.</p>
<h3>5. Electric Branch: Tracks the condition of pregnancy</h3>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/control-hub-troubleshooting">REV — Control Hub Disordersshooting</a> Asks if the link remains stable until a mechanism starts and indicates the decrease in voltage as a possible indication of brownout. The source explicitly warns that a correlation is not evidence of causality. A continuous blue LED indicates the lack of RC-I/O communication, without naming the cause alone.</p>
<p>In the file separates the displayed voltage, the time of reading and what was not sampled. A value after reconnection does not prove the minimum voltage from the missed range. The inspection of the power supply and connections follows the CSE-05; do not change the conclusion in interference only because the final notification was disconnected.</p>
<p>Hypothetical example: a problem arises when the mechanism starts. At the same time the current, vibration and software load change. You have identified a relevant condition, not yet the responsible variable. The next test must reduce this ambiguity and document what has been kept constant.</p>
<h3>6. ESD and USB peripherals</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/configuring/managing_esd/managing-esd.html">FIRST — Managing Electrostatic Discharge Effects</a> It documents measures such as the isolation of exposed and shielded areas on signal cables. These measures reduce risks; the installation of a shield does not show retrospectively that an incident was an ESD.</p>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/control_hard_compon/rc_components/hub/ports/ch-ports.html">FIRST — Control Hub Ports</a> warns about the ESD effect at USB 2.0 Type-A port on Wi-Fi and recommends USB 3.0 port for devices such as camera. Physically identify the port; USB-C shape and USB version are different notions. Do not generalize the warning by simple label USB 2.0 ̈ to any connector.</p>
<p>It records the peripheral, the cable, the port and the mechanical fixing. If you have changed all these elements simultaneously, the result does not isolate one of them. Do not intentionally cause discharges or electrical interruptions for the laboratory of this chapter. The purpose is to analyze the evidence and verify a documented configuration.</p>
<h3>7. Networking and roaming</h3>
<p>REV describes the situation in which a computer returns to a network memorized with the internet. After a problem, read the actual network, not just the initially selected profile. If there are data about BSSID, keep them at the time of observation; do not complete an assumed identifier.</p>
<p><a href="https://www.cisco.com/c/en/us/products/collateral/wireless/catalyst-9800-series-wireless-controllers/cat9800-ser-primer-enterprise-wlan-guide.html">Cisco — A First on Enterprise WLAN Roaming</a> explains the transition of the association between access points and the role of the client's decision. We use the source for terminology, not for the configuration of an enterprise controller in the FTC. The return of the laptop to another network does not demonstrate only roaming between APs in the same infrastructure.</p>
<p>An unchanged SSID does not provide all the information about the association; a reconnection does not automatically prove its cause. It does not assume that two Hub Controls are designed as a roaming system. To connect to the correct target and password recovery uses CSE-17, keeping observations prior to reset.</p>
<h3>8. Software branch and partially available services</h3>
<p>If the RC process has fallen, follow the first relevant exception and the timeline of the CSE-10 recovery. If a web interface does not start, CSE-19 separates the bind from the HTTP route. If only telemetry stops, check the production and publication of data. Do not use "Wi-Fi" as a collective name for all these levels.</p>
<p>A responding endpoint may belong to an already active instance, and a loaded page may have the data stream shut down. Therefore, the report says which function has answered and by what method. It does not say everything works after a single favorable check.</p>
<h3>9. Chronology and controlled comparison</h3>
<p>For each source note the time, resolution, interval and uncertainty. Two events with close hours on non-synchronized devices do not automatically have an exact order. Start with intervals: the problem arose between the last valid test and the first observation of failure. Keep the raw recording next to the interpretation.</p>
<p>Sets a change, the expected result, and the shutdown criteria. Compares the settings as close as possible and repeats the A–B–A return when it is right. Keeps the unfavorable evidence. Returning access, supporting a cause and validating the remedy are three distinct outcomes.</p>
<h3>Passive laboratory — three fictitious files</h3>
<table><thead><tr><th>Folder</th><th>Date available</th><th>Allowable conclusion</th><th>Remaining verification</th></tr></thead><tbody>
<tr><td>A</td><td>Deconnection at start of the mechanism; no feed logs are available.</td><td>There is an association with that working condition.</td><td>Separating electrical, mechanical and software effects.</td></tr>
<tr><td>B</td><td>After failure the laptop is on another SSID; there is no history of association.</td><td>The network observed after failure is another.</td><td>When and why the network changed.</td></tr>
<tr><td>C</td><td>Consola responds; the application reports a blind error.</td><td>A function responds and there is a local failure to start.</td><td>The endpoint and owner of the listener, according to CSE-19.</td></tr>
</tbody></table>
<p>Complete the file for each file: facts, unknown, assumptions, verification and limit. Do not assign ESD without evidence and do not transform a time coincidence in question. <strong>Expected result:</strong> a justified verification plan. <strong>Observation on the robot:</strong> Not performed. <strong>Rollback:</strong> exercise does not change devices.</p>
<h3>Teaching, evaluation and follow-up</h3>
<p>Prepares for review the product and build identification, conditions, timeline, original files and changes already made. Removes passwords and private data from the public copy. At an event, transmits comments to technical staff; a disconnection does not automatically set interference or a replay decision. Logs have not been sent to support at this stage.</p>


</section>
<section data-cse-module="CSE-32" data-atlas-language="en">
<h2>CSE-32 — Communication recovery: Wi-Fi, IP, DS/RC and buses</h2>
<p>The robot contains several communication networks with different identities and conditions. An IP, a mode address and an I2C address are not replaced between them. Recovery begins by identifying the affected link, then checks the condition before changes.</p>
<p><strong>Pre-requisites:</strong> CSE-16–20 of this lesson, <a href="https://ftcprogrammingatlas.com/node/999529">CSE-03 — RS485</a> and <a href="https://ftcprogrammingatlas.com/node/999474">CSE-28 — Servo Hub</a>. The Protocol uses official steps for the product; does not scan foreign networks and does not change configurations at this stage.</p>
<h3>1. Choose the link</h3>
<table><thead><tr><th>Link</th><th>Relevant identification</th><th>Verification function</th></tr></thead><tbody>
<tr><td>Client–Control Hub Wi-Fi</td><td>SSID, association, band/channel</td><td>Access to the target network</td></tr>
<tr><td>IP and service</td><td>IP, route, protocol, port, path</td><td>Operation of the service</td></tr>
<tr><td>DS–RC</td><td>Selected target and application versions</td><td>Operating Communication</td></tr>
<tr><td>RS485</td><td>Topology and module IDs</td><td>Answer of the configured module</td></tr>
<tr><td>I2C</td><td>Bus, address, driver</td><td>Reading the correct sensor</td></tr>
</tbody></table>
<p>A responding console can help investigate a local mode, but does not certify RS485. A responding sensor does not demonstrate a DS–RC pairing. Each sample has a border.</p>
<h3>2. Wi-Fi: Effective target</h3>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/ch-wifi">REV — Managing Wi-Fi</a> document Control Hub point access, console and Wi-Fi reset. Use CSE-17 for full procedure and its conditions. Confirm current and credential network before initiating reset.</p>
<p>Keep the SSID observed and the moment. If a computer has returned to another memory network, access to the local IP of the robot can be affected without the hub being stopped. Do not call this observation a failure of all services.</p>
<p>After changing the name or password, client reconnection is a step of the procedure. After the documented reset, the band can return to 2.4 GHz. Check the new configuration instead of implicitly keeping the values before.</p>
<h3>3. IP, port and URL</h3>
<p><a href="https://docs.revrobotics.com/duo-control/menu/control-hub-gs/connect-to-the-control-hub-robot-control-console">REV — Connect to the Robot Controller Console</a> indication for Wi-Fi method <code>http://192.168.43.1:8080/</code>. It is local access; the lack of the internet through that network does not in itself prevent console. Other service channels are checked through their documentation.</p>
<p>If page does not appear, separate association, IP configuration, route and service. Do not use <code>/8080</code> as a port replacement <code>:8080</code>. An HTTP response with a resource error and the inability to establish communication are different observations.</p>
<p>A bind conflict investigates the host of the service, according to CSE-19. The radio channel change does not automatically release an occupied listener. A page served by an existing instance does not prove that the second instance started correctly.</p>
<h3>4. DS and RC</h3>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-robot-controller-application">REV — Updating RC</a> request RC/DS version coordination. Read the installed versions, not just the names of the downloaded files. Confirm that DS is connected to the intended robot.</p>
<p>The access of the laptop to the console and communication of the DS application are separate checks. After recovery, confirm the configuration and the operating state without assuming that a reconnection restores the operator's intention. Routines must ask for the right conditions before resuming the actions.</p>
<h3>5. RS485: topology and identity</h3>
<p>Compare the physical scheme with the inventory: module, power supply, cable and ID. Two modules with the same identity can produce configuration ambiguities. For Servo Hub, the integration guide uses the CAN ID label in the client even when the FTC topology is RS485; CSE-28 explains this difference.</p>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/expansion-hub-troubleshooting">REV — Expansion Hub Disordershooting</a> requires observation of the LED, messages and communication between hubs. Use these observations before changing the firmware. If the physical ID has changed, the old configuration is not updated by simply keeping the name of the device.</p>
<p>Document the modification of the wiring with the power off and keep the chain track. Removing a module can also affect the nodes connected through it. A test must have a valid topology, not just fewer parts.</p>
<h3>6. I2C: bus is part of identity</h3>
<p><a href="https://docs.revrobotics.com/duo-control/sensors/i2c">REV — I2C</a> explains that each I2C port of the hub is a separate bus and asks for unique addresses on the same bus. Two devices with the same address may require different buses. Check the address and driver of the model, without copying the value of another sensor.</p>
<p>Synthetic example: A and B sensors have the same numerical address. If they are on the same bus of the same mode, the inventory shows a possible conflict. If they are on different buses, simple numerical equality is not the same problem. The address in another hub must be kept in its own context.</p>
<p>Do not assume that any sensor allows the change of address. An option from a driver does not certify the physical support. Confirm and represent the address in the documentation before comparing numbers written in different conventions. Do not write to unknown logs to "reset the bus".</p>
<h3>7. Data may be old even if the link returns</h3>
<p>After reconnection, check sample freshness and source identity. A cache or last result may remain available without a new reading. Do not activate a critical decision from an observation whose age is unknown.</p>
<p>It separates the value, time of capture and time of use. CSE-18 and CSE-23 explain latency and tail. A local timeout protects the sequence, without automatically diagnosing the network. For orders, it explicitly defines the conditions of replay.</p>
<h3>8. Recovery Protocol</h3>
<ol><li>Save messages, topology and configuration.</li><li>Identify the contact and target affected.</li><li>Check the feed and identifiers of that link.</li><li>Apply a single justified change or appropriate official procedure.</li><li>Confirm actual communication and configuration.</li><li>Check new data and the final function, then document the repetition.</li></ol>
<p>A global reset can change several links and can erase the context of the investigation. Fast recovery should be recorded as such, without an invented cause. If access returns, keep functional verification as a separate step.</p>
<h3>Passive laboratory</h3>
<p>Complete four fictitious files: laptop on another SSID, address of the changed mode without updating the configuration, two identical I2C addresses on the same bus and web service with failed bind. For each, choose the correct layer and explain why a Wi-Fi reset is not universal remedy.</p>
<p><strong>Hardware execution:</strong> Not performed. Not done. Networks, IDs, addresses or drivers have not been scanned. The exercise checks the reasoning on the inventory and prepares the evidence, without claiming physical results.</p>

</section>
<p><strong>Validation limits:</strong> source review and synthetic examples do not certify operation on a physical robot. Device-specific tests, screenshots and version-dependent interface checks remain pending.</p>$english$ from 8769 for 0) where project_id='ftc-main' and id=3019 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 1 for 243) where project_id='ftc-main' and id=3019 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=3019 and entity_type='node' and field_name='content' and language='en') is distinct from 'f83482f68f56b4a793ac90f4fae6f204' then raise exception 'Content changed: atlas_translations/3019'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1727 and entity_type='node' and field_name='content' and language='en') is distinct from '702bb1bcc2df272d09f679092e0b21a4' then raise exception 'Content changed: atlas_translations/1727'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$<h2>CSE-06 — An HDMI diagnostic station for Control Hub</h2>
<p>Control Hub is also an Android computer. If Driver Station does not connect, an external monitor can provide a local observation path: see what displays the device and you can interact with the interface using USB peripherals. This path is useful precisely because it doesn't depend on the same radio connection you're investigating. It doesn't replace power check, log or final proof with DS. Seeing Android demonstrates the functioning of a part of the system, not the health of the entire robot.</p>
<h3>Objectives and pre-requisites</h3>
<p>In the end you will be able to prepare the station without confusing the ports, separate the display of the entry through the mouse, document the local state and choose the next check for four different symptoms. <a href="https://ftcprogrammingatlas.com/node/999483">cabling and Hub Control</a> and <a href="https://ftcprogrammingatlas.com/node/999490">food and defects</a>. The procedure is for the work bench; it does not determine which accessories are allowed in a match. For use at the event check the applicable rules and indications of the technical staff.</p>
<h3>1. The four tracks of the station</h3>
<p>Mentally divides the hub feed, the image, the local commands and the connection with the laptop. The monitor receives the image; the mouse sends inputs; the laptop uses a separate data connection. Connecting a cable does not prove that all other tracks are active. An ordinary laptop often has HDMI output: it does not assume that its mold can receive the image from Control Hub. For the first test it uses a known HDMI input monitor.</p>
<table><thead><tr><th>Behind</th><th>Connection</th><th>What to check</th></tr></thead><tbody>
<tr><td>Powering Control Hub</td><td>Normal power supply of the robot by the intended power path</td><td>Hub start, separate from monitor power</td></tr>
<tr><td>Imagine</td><td>HDMI Control Hub → HDMI monitor input</td><td>Video output and Android display</td></tr>
<tr><td>Local entrances</td><td>Mouse and keyboard → USB-A Control Hub</td><td>Local interaction, independent of DS</td></tr>
<tr><td>Data to laptop</td><td>USB-C Control Hub → Data cable → Computer</td><td>Service through the right tools, separate from HDMI</td></tr>
</tbody></table>
<p><a href="https://docs.revrobotics.com/duo-control/control-system-overview/control-hub-basics">REV specifications</a> identifies a USB-A 2.0, a USB-A 3.0, USB-C for PC and HDMI for external display. There are no two USB-A 2.0 ports. MicroSD is for storage expansion, not keyboard connection. Physical inventory and markings are more useful than the assumed color of a mold.</p>
<p><a href="https://ftc-docs.firstinspires.org/control_hard_compon/rc_components/hub/ports/ch-ports.html">FIRST Control Hub Ports</a> Distinguishing USB-C from Mini-USB: Mini-USB communicates directly with the I/O part for firmware. For the usual connection of Control Hub to laptop uses USB-C, according to <a href="https://docs.revrobotics.com/rev-hardware-client/gs/troubleshooting">REV Hardware Client Troubleshooting</a>. Do not turn Mini-USB into an alternative attempt to access the Android desktop.</p>
<h3>2. Minimum kit and alternatives</h3>
<p>Prepare his monitor and power supply, the right HDMI cable, a simple USB mouse and, if you need to enter text, a USB keyboard. For computer service add separate a verified USB cable. A cable that loads a device is not verified by this for data transfer. Label the tested cables and hold a reference set so that the replacement is a controlled experiment.</p>
<p>A wireless mouse/keyboard set with USB receiver can save a port if it is recognized by the device. The receiver remains a USB peripheral; it does not assume that it is necessary to associate Bluetooth. The compatibility of the concrete set must be checked. If the peripheral complicates the diagnosis, it returns to a mouse with functionally known wire. It does not install unknown applications or drivers on the hub just to make an accessory work.</p>
<p>A USB hub can add connections, but also a cable, a component and possibly a source of power to check. For first observation, minimize the chain. The portable monitor can have its own power supply and requirements; HDMI does not automatically replace its power supply. It does not assume that the USB port of the Control Hub can support any monitor. Following documentation of concrete accessories.</p>
<h3>3. Preparing without moving orders</h3>
<ol>
<li>Stop using the robot and ensure the mechanisms. An application that restarts must not be able to produce a dangerous move. Keep the switch accessible.</li>
<li>With the system shut down, identify and connect the planned tracks. Leave the mechanisms of the temporary cables free. Do not support the robot on the molds and not the HDMI voltage.</li>
<li>Feed the monitor according to its instructions and select the physical input used. Note if the screen shows your own menu or No Signal message.</li>
<li>Apply the normal Power Hub Control and track the sequence without launching an OpMode. Record the time from start to first image and what appears.</li>
<li>Separately check cursor motion and neutral navigation action. Do not use INIT or START as a mouse test.</li>
<li>Photographs or transcribes the relevant state, with version and time, before changes. It does not include passwords or private identifiers in public material.</li>
</ol>
<p>The order follows an initial state that is easy to describe. It does not represent a promise about boot time or the default screen of any OS version. If the image appears only after a reconnection, record the exact moment and connection, do not rewrite the proof retrospectively as a normal start.</p>
<h3>4. No Signal is not the same with a black screen</h3>
<p>No Signal is usually the monitor's message that it does not receive the signal on the selected input. Android may not yet be turned on, the cable may be wrong or the monitor may listen to another input. A black screen without a message is ambiguous: there may be a signal with a dark image, the monitor may be waiting or there may be a problem on the path. It starts with the monitor's own menu and checks exactly what it reports.</p>
<table><thead><tr><th>Observation</th><th>Verification that separates assumptions</th><th>Limit</th></tr></thead><tbody>
<tr><td>Monitor does not show its own menu</td><td>Feed and monitor commands</td><td>You still have no proof of the hub.</td></tr>
<tr><td>The menu goes, HDMI says No Signal</td><td>Selected input, cable and monitor on a known source</td><td>A verified cable reduces the assumptions, does not prove the Android boot.</td></tr>
<tr><td>Android image, no cursor</td><td>Known mouse and separate USB connection</td><td>The image and the input are different paths.</td></tr>
<tr><td>Android responds, RC closes</td><td>The exact message, time and log of the application</td><td>An I/O firmware malfunction does not automatically result.</td></tr>
</tbody></table>
<p>Change one piece: the same monitor and another cable, then the same combination with a known video source. Note the result of each sample. If you simultaneously replace the cable, monitor and battery, you get a new configuration, but lose the ability to assign the result to a single change.</p>
<h3>5. Android functional, Robot Controller unavailable</h3>
<p>A local desktop that responds shows that you can use a part of the Android system. RC may not be in the foreground, may not be on, display an error or close. These states require different observations. Note if the application appears, how visible and what message precedes the disappearance. Do not declare "crash" just because you came out of the application through a navigation command.</p>
<p>If RC closes repeatedly, keep the evidence and the installed version first. Visual repetition suggests a pattern, but identification of the exception and process requires logs. A filmed screen can keep the order of events; does not replace the stack trace. Continue with <a href="https://ftcprogrammingatlas.com/node/999530">RobotLog &amp; Match Diagnostics</a> and with ADB procedures where necessary.</p>
<p>Do not start with Clear Data, uninstallation or Factory Reset. These actions can modify the data and configuration that explains the problem. When an official procedure justifies a change, note what is lost and keep the database available before. A simple reopening of the RC may be an observation check; repeating it without data collection does not identify a cause.</p>
<h3>6. What you can find out locally and what remains to be tested</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/self_inspect/new-self-inspect.html">FIRST Self-Inspector</a> shows that the RC report can be viewed directly with HDMI monitor and USB mouse. Uses the actual report available in the installed version. A local snapshot can help the inventory, but it is not a complete certification of the robot and no evidence of radio connection to the Driver Station.</p>
<p>Don't change Wi-Fi just because you have access to Settings. The initial purpose of the station is observation, and reconfiguration can break the service connection. Likewise, don't modify the developer options to get a desktop "faster". Menus and behaviors need to be documented for the concrete OS; the detailed inventory belongs to CSE-07, and the USB debugging permission belongs to CSE-08.</p>
<p>The sound of the monitor, if it exists on the concrete chain, is separated from the Driver Station warnings. The absence of a sound on the HDMI does not prove that RC does not work. Do not use the volume or monitor speakers as a single health test. Record the channel that you heard a warning and the application that produces it.</p>
<h3>7. Passive mini-laborator — station preparation and analysis</h3>
<p><strong>Entry:</strong> a diagram of the ports, the inventory of the cables, a sample sheet and the three fictitious files below. You can perform analysis only on paper. Physical assembly and his photographs remain invalid in this lesson.</p>
<ol>
<li>Draw the four tracks in the table and mark what power each device has. Identify any cable whose role is unknown.</li>
<li>File A: The monitor displays No Signal, and RC is accessible by another way. Proposes a video trace check that does not modify the application.</li>
<li>File B: Android is visible, the mouse does not respond. It proposes a test that keeps the HDMI track and changes only the gateway.</li>
<li>File C: Android responds, RC disappears a few seconds after opening. It writes what evidence you keep and what conclusions you postpone until the log.</li>
<li>Not performed. Complete the expected result, the observed result or ‘unexecuted', then the next action and return condition.</li>
</ol>
<p><strong>Expected result:</strong> Lead to monitor/input/wire check; B separates USB display; C requires evidence of application, without automatic attribution to battery, Wi-Fi or firmware. <strong>Rollback:</strong> removes the temporary accessories with the system off, restores the documented assembly and rechecks the boot and connection with DS. It does not declare the recovery of the robot only on the basis of the HDMI image.</p>
<h3>8. Service card and handover</h3>
<p>The card must allow another member to repeat the observation: hub model, OS and RC if known, monitor identifier, input, cable, USB peripheral, topology and boot order. Adds the moment of first image, RC status, actions taken and results. For an unknown field writes unknown; a presumed version damages reproducibility more than a declared lack.</p>
<p>Closes with three headings: verified functions, unverified functions and applied changes. Fictitious example: "Functional display and mouse; visible RC; communication with unverified DS; no modified setting."This teaching is accurate and useful. The formulation "repaired robot" would exceed the evidence. Keeps the private documents and extracts written for the overall documentation separately.</p>


<p><strong>Glossary:</strong> video source — image-producing device; HDMI input — receiver connector; input peripheral — mouse/keyboard; service path — connection for administration and diagnosis; local observation — state seen directly on the device; reference configuration — documented whole with known result.</p>
<p><strong>Editorial version:</strong> CSE-06 RO, December 15, 2026, Control Hub REV-31-1595. Official sources are linked to the statements. Authentic mounting photos and captures for the actual OS: MEDIA REQUIRED; no Android captures are manufactured. This extension does not claim hardware testing, browser verification or universal compatibility of peripherals. Follow CSE-07 — Android Settings Complete Tour.</p>
</section>
<section data-cse-module="CSE-07" data-atlas-language="en">
<h2>CSE-07 — Android Settings: documented configuration and version-specific inspection</h2>
<p>The settings of a Hub Control influence the environment in which Robot Controller runs. They are not PID parameters of the mechanism and should not be modified as an optimization ritual. Before you change anything, identify the device, software layer, symptom and initial value. The purpose of this chapter is to explain each change and return to a known configuration.</p>
<p><strong>Cover:</strong> The configuration guide and the audit method are available in the RO. The full visual tour of the Android menus for each OS version is not yet validated. There are no own captures of an inspected Hub Control here. A family of array settings is an objective of verification, not an assertion that the menu exists exactly under that name on any hub. Observed values, implicit documented values and recommendations are three separate information.</p>
<h3>1. Three interfaces that should not be confused</h3>
<p>Android Settings manages the operating system and applications. Robot Controller has its own screens and FTC functions. Robot Controller Console is the management interface accessible through supported channels, including for the network issued by Control Hub. If you see the Wi-Fi word in two places, it doesn't turn out that those screens do the same thing. Ask what device you configure and whether you modify a network to which a client or robot access point connects.</p>
<p>Driver Hub is another device. It runs DS and connects to the robot network. A documented step for Android from Driver Hub does not automatically become a step for Android from Control Hub. It separates the two files, even if the pictograms resemble. For local mounting with monitor and mouse use section <a href="https://ftcprogrammingatlas.com/node/999493">CSE-06 from this lesson</a>; for continuous communication with <a href="https://ftcprogrammingatlas.com/node/999574">Wi-Fi diagnosis</a>.</p>
<h3>2. Identify the version before drawing the map</h3>
<p>Save the product, the Control Hub OS version, the Android version if displayed, the build if available, the RC version and the observation date. Do not confuse Control Hub OS with the Lynx firmware and do not deduct the installed version from the version offered for download. If the information comes from a report or from the Client Hardware, write its source. For an unconfirmed field it uses "unknown".</p>
<p>An example of the file, with no invented values: "Control Hub REV-31-1595; OS: to be completed; Android: to be completed; RC: to be completed; access: HDMI and mouse; observed inventory: not executed."This is a valid worksheet. The label "tested on all versions" would require separate samples for the listed versions. A capture from a phone cannot automatically complete the absence of a capture from the hub.</p>
<h3>3. Classification of recommendations</h3>
<table><thead><tr><th>Classification</th><th>Meaning in this guide</th><th>What to note</th></tr></thead><tbody>
<tr><td>RECOMMENDED</td><td>Verification or selection justified for the use described</td><td>Conditions under which it applies and the verification of the outcome</td></tr>
<tr><td>OPTIONAL</td><td>Adaptation of use, without universal benefit assumed</td><td>Operator's preference and observed effect</td></tr>
<tr><td>LEAVE DEFAULT</td><td>Do not change without a reason related to pregnancy</td><td>The default value only if there is a source; otherwise ‘undocumented'</td></tr>
<tr><td>ADVANCED</td><td>Needs a diagnostic procedure and understanding of the effects</td><td>Reason, previous value, proof and return</td></tr>
<tr><td>DO NOT MODIFY WITHOUT DOCUMENTED REASON</td><td>Change can alter the operation you're investigating</td><td>Evidence justifying the change and the recovery path</td></tr>
</tbody></table>
<p>DEFAULT LEAVES does not mean we know for sure what the value of the factory is. In a device used previously, the current value can already be changed. Keep it as an observed condition, compare it to the correct source and do not press reset to find a default. Classifications are editorial recommendations for operation and diagnosis; they are not menu labels invented for Android.</p>
<h3>4. Robot network: documented path</h3>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/ch-wifi">REV Managing Wi-Fi on the Control Hub</a> document access to the Robot Controller Console and Manage page. In the RHC2 stream described there you select Control Hub, then Open Console from the Program &amp; Manage and Manage console. There are managed the name, password, band and channel of the access point. Check the interface of your own version before application.</p>
<p>Prepares a service path and records the relevant settings before changing, without publishing the password. The application of network settings may require reconnection of clients. Therefore, a disconnection immediately after changing the name or password is not, alone, proof of a new defect. Ends the trial by reconnecting DS to the correct robot and checking the data exchange, without activating the mechanisms.</p>
<p><a href="https://docs.revrobotics.com/duo-control/menu/control-hub-gs/updating-wifi-settings">REV Update Wi-Fi Settings</a> recommends 5 GHz band for communication in competition when devices are compatible. This does not mean that any channel is suitable at any location. It follows the technical staff instructions of the event and checks the operation of the actual combination. It does not modify undocumented network parameters to track a smaller number of pings.</p>
<p>The faults must be related to the version. <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-operating-system/operating-system-changelog">Changelogul REV</a> document migration to the automatic selection of the channel in the 5 GHz band in OS 1.1.2. This is a fact about that version and migration; it is not a measurement of your hub. Compare the current state with the history and avoid the conclusion it is default, so it cannot be cause.</p>
<h3>5. The Android Tour Matrix — What You Actually Check</h3>
<p>The following are control families that need to be listed on the device. The exact location and capture for Control Hub are <strong>DEVICE AUDIT PENDING / MEDIA REQUIRED</strong> until the inspection of an identified OS. If a family does not appear, it writes unnoticed in the completed inventory, does not invent an alternative way and does not assume that the function is absent from the entire system.</p>
<table><thead><tr><th>Family to be verified</th><th>Role and recommendation</th><th>Test and return</th></tr></thead><tbody>
<tr><td>Wi-Fi / connectivity</td><td>RECOMMENDED: Identify the role of the screen; for AP use the documented REV path.</td><td>Note the band/channel and confirm the reconnection; return to the prepared service path.</td></tr>
<tr><td>Sound / sound</td><td>OPTIONAL on CH: Invents actual controls and output audio; does not imply effect on DS warnings.</td><td>Check source and output; keep the previous value for return.</td></tr>
<tr><td>Display / display</td><td>OPTIONAL: legibility for the monitor used; does not promise the robot's control gain.</td><td>Check navigation and display; go back to the set-up if the image degrades.</td></tr>
<tr><td>Apps/applications</td><td>RECOMMENDED for inventory; changes in RC status require separate procedure.</td><td>Note the application and version; do not delete data for simple inventory.</td></tr>
<tr><td>Storage/storage</td><td>RECOMMENDED for observation; do not confuse persistent space with RAM.</td><td>Record what the screen reports; keep the data before a justified cleaning.</td></tr>
<tr><td>Date &amp; Time</td><td>RECOMMENDED: Record the time, zone and source of time where they are available.</td><td>Compare with a reference; note the correction for the interpretation of the logs.</td></tr>
<tr><td>About / ID</td><td>RECOMMENDED: versions and build if exposed.</td><td>Enter real tags; simple reading does not require changing values.</td></tr>
<tr><td>Security / security</td><td>DO NOT MODIFY WITHOUT DOCUMENTED REASON.</td><td>Identify the service requirement; do not change the arbitrary installation or access policy.</td></tr>
<tr><td>Accessibility/accessibility</td><td>OPTIONAL for the operator; additional services only for documented reasons.</td><td>Check the necessary navigation of the person; keep the adaptations it depends on.</td></tr>
<tr><td>Developer Options</td><td>ADVANCED; Process/GPU controls are not implicit optimizations for FTC.</td><td>Invent without switching options; debugging is handled in CSE-08.</td></tr>
</tbody></table>
<p>For each row completes separately: observed location, role, observed value, documented default or "undocumented", recommendation, concrete risk, return steps and capture. Do not group all values in a single screenshot if the labels cannot be read. A complete tour also means recording the additional menus encountered, not only copying the families in this table.</p>
<h3>6. Sound: operator, device and channel</h3>
<p>An audible volume on Driver Station can help the operator notice the warnings. In a noisy environment, a high volume, possibly maximum, can be a practical choice if appropriate to the context. It is an operating recommendation, not an implicit certified value or a method of increasing the performance of the robot. Check and visual message; the sound alone does not explain the reason for a disconnection.</p>
<p>On Control Hub, it must be documented separately what volume control exists and where the sound reaches, including the behavior of the HDMI monitor if it has audio output. It does not assume that a modified CH slider changes the volume of the Driver Hub. A good file says "a warning heard on the DS☆ or "audio checked on the service monitor, with the conditions of the sample. Absence of the sound on a monitor without a speaker is not proof of a RC crash.</p>
<h3>7. Time and interpretation of journals</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-driver-hub/tech-tip-driver-hub.html">FIRST Driver Hub Tips</a> It highlights the importance of the Hub Driver data and time for inspection and interpretation of the logs. The path described there is for the Hub Driver: Quick Settings, pictogram Settings, System, Data &amp; Time. It does not present it as a verified path on the Hub Control. For CH, it inventories the real location and source of the available time on the observed OS.</p>
<p>When you compare logs on two devices, note the difference between clocks. If you change time during a session, the displayed order can become difficult to interpret. It keeps both the previous time and the time of correction and identifies common events. A program-measured interval may have a different basis of time than the calendar date. It does not automatically transform all the differences between timestamps into radio latency.</p>
<h3>8. Applications, storage and permissions</h3>
<p>The RC inventory begins with the identification of the application and version, not deletion. Force Stop, cache, application data and uninstallation are different operations; they are not mandatory steps in an observation checklist. Before an action that can affect data, document what you keep and how you recover the configuration. Details and diagnostic procedures belong to CSE-09.</p>
<p><a href="https://support.google.com/android/answer/9431959?hl=en">Android Guide to Permissions</a> explains their administration on the app, but some instructions depend on version and product. Do not copy modern Android options on Control Hub without checking. Correlate a permission with the concrete function and the observed message, keep the necessary permissions and avoid the simultaneous change of multiple permissions in a diagnostic test.</p>
<h3>9. Advanced options can even change the experiment</h3>
<p><a href="https://developer.android.com/studio/debug/dev-options">Android Documentation for Developer Options</a> describe controls such as Don't keep activities and Background process limit. The first can destroy activities when the user leaves them, and the second limits the processes in the background. These behaviors can alter the life cycle you investigate. Do not modify them as general boost for robots.</p>
<p>Separates the generic availability of an Android option from its presence and default on a Control Hub. We do not state here that USB debugging or the Developer Options menu is either implicit active or inactive for all versions. Check for the identified OS and computer authorization are done in CSE-08. Do not disable arbitrary a functional service configuration before having a way to recover.</p>
<h3>10. Protocol to a reproducible audit</h3>
<ol><li>Secure the robot and access the local interface via the documented service station without active OpMode.</li><li>Identify the versions and open a separate file for CH; do not reuse the DS file.</li><li>Invent the top-level menus and relevant sub-menu by reading. Photograph the real screens and transcribe the labels.</li><li>Complete the matrix, including unnoticed families and extra menus. Do not change values to make the inventory more complete.</li><li>For a justified change, write the hypothesis, the initial value, the expected result and the return step before application.</li><li>Apply a single change, check the affected function and note the result. For the network includes reconnecting to the correct robot.</li><li>Ends with verified functions, unverified functions and retained changes. Keeps sensitive data in the private file.</li></ol>
<p>Public capture must have the product and version, legend, source, credit and rights of use. Write passwords and private identifiers. A capture for example from the manufacturer's documentation can be linked as a reference; there is no evidence that the inventory itself has been executed. At this stage links to sources are offered, without requiring a new set of validated catches.</p>
<h3>Passive laboratory and evaluation</h3>
<p><strong>Entry:</strong> The above matrix and three fictitious files. A: after changing the DS password loses connection. B: after changing the volume on the CH, the DS warnings are not stronger. C: after activating an option that destroys the activities, the return to the application shows another behavior. For each, separate the observation, possible explanations, the next proof and the documented return.</p>
<p><strong>Expected result:</strong> Require reconnection and verification of access, without general reset; B requires identification of the device and audio channel; C requires verification of lifecycle change before assigning the robot code problem. <strong>Observed result:</strong> Not performed. Unexecuted on hardware; complete own analysis. <strong>Rollback:</strong> restore only the previous value documented by the correct path, then check the affected functions. Do not use Factory Reset as the return equivalent of a single setting.</p>
<ol><li>Why does the current value not prove the default?</li><li>What is the difference between OS, Android and Lynx firmware in the version file?</li><li>Why does a menu path for Driver Hub not certify the same path on CH?</li><li>What evidence is missing to declare the tour complete on an OS version?</li><li>Why should a bandwidth change be followed by DS verification, even if the cable service remains available?</li></ol>

<p><strong>Glossary:</strong> observed value — what you are reading now; documented default — initial status defined by a source for a version; recommendation — justified choice for a context; inventory — list of observed screens; rollback — controlled return to the documented state; full audit — demonstrated coverage for the product and the declared version.</p>

</section>
<section data-cse-module="CSE-09" data-atlas-language="en">
<h2>CSE-09 — Apps, Storage &amp; Permissions</h2>
<p>The app doesn't work. It can mean that the APK doesn't install, that the process closes, that the access to a function is missing or that the space is insufficient. These situations require different evidence. A cleanup can just change the condition that explains the problem. The chapter builds a method of identification and recovery, without turning cache deletion into a habit before the game.</p>
<p><strong>Objectives:</strong> differentiate APK, identifier and process; separate storage RAM; explain the effects of administration operations; verify permissions in the context of the version and prepare a verifiable backup. Prerequisites: CSE-07 from this lesson and <a href="https://ftcprogrammingatlas.com/node/999469">CSE-08 — ADB access</a>. The OS of the device remains unknown; the locations of the menus and their own catches are to be verified.</p>
<h3>1. APK, installed application and process</h3>
<p><a href="https://developer.android.com/guide/components/fundamentals">Android Fundamental Applications</a> describes the APK as an installation package that gathers code and resources. The file saved on the laptop is not the process running on the hub. You can have a new APK in the folder and an old installed version, or an installed application that does not run. Confirm separate construction, installation and start.</p>
<p>The process is the current execution, with working state and memory. <a href="https://developer.android.com/guide/components/activities/process-lifecycle">Android Processes and app lifecycle</a> explains the management of the life span according to components and resources. The disappearance of a window does not identify only the cause of the end of the process. To crash you need a log and context; to start you need proof that the expected version is running.</p>
<p>A fictional example: a student builds the B revision, but the installation fails. At the next start sees all A. The application did not forget the changes; there is no proof that B was installed. If B installs and then closes, the investigation goes to runtime. Note the last confirmed step before choosing the remedy.</p>
<h3>2. Name on screen is not full identity</h3>
<p><a href="https://developer.android.com/build/configure-app-module">Android Configure the app module</a> distinguish ID application from source namespace. Identifier sets the identity of the installed application; Java declaration <code>package</code> from a TeamCode class organizes the code. Redemption of a Java package is not, by itself, the method of administration of the installed application.</p>
<p>The inventory sheet links the displayed label, the confirmed identifier, the version and origin of the build. Do not select a target just because it has a familiar pictogram. Do not change the ID application as an improvised solution for an installation conflict. You can get a separate application without solving the initial incompatibility.</p>
<p><a href="https://developer.android.com/studio/publish/app-signing">Android App signing</a> explains the role of the APK signature in installing and updating. A signature error is not a Java compilation error and is not solved by adjusting an OpMode. It keeps the full message and origin of the APKs. Before a procedure involving uninstallation, it sets out what data you keep and the path supported for reinstallation.</p>
<h3>3. RAM and storage are different resources</h3>
<p><a href="https://support.google.com/android/answer/7431795?hl=en">Android Help</a> separates the memory in which the programs run from the space where the data is stored. The deletion of a file may release storage, but does not demonstrate the resolution of a RAM problem. Closing a process may change the memory used, but does not archive its files.</p>
<table><thead><tr><th>Resource</th><th>Conceptual example</th><th>Evidence sought</th></tr></thead><tbody>
<tr><td>RAM</td><td>Objects and buffers in execution</td><td>Measurement of memory and process context</td></tr>
<tr><td>Persistent storage</td><td>APK, logs and saved files</td><td>Volume, available space, growing files</td></tr>
<tr><td>Private data</td><td>Application preferences or files</td><td>Location and export supported</td></tr>
<tr><td>Shared Date</td><td>Documents accessible through permitted mechanisms</td><td>Owner, path and conservation policy</td></tr>
<tr><td>Cache</td><td>Reconstructable temporary date</td><td>Actual category, symptom and effect of cleaning</td></tr>
</tbody></table>
<p><a href="https://developer.android.com/training/data-storage">Android Data and file storage</a> describes application-specific spaces, shared storage, preferences and databases. It does not assume that all FTC files are in the same category. Nor does the label "external storage" prove that a file is on a detachable card. For configurations and logs identify the actual path through supported tools.</p>
<h3>4. Operations in Apps are not synonymous</h3>
<table><thead><tr><th>Operation</th><th>Followed effect</th><th>What don't you suppose?</th></tr></thead><tbody>
<tr><td>Read information</td><td>Inventory of version, space and permissions</td><td>That simple viewing solves the error</td></tr>
<tr><td>Force Stop</td><td>Forced shutdown of application</td><td>That it is the restart of the entire hub or the repair of the cause</td></tr>
<tr><td>Clear cache</td><td>Removal of temporary data</td><td>That deletes all configurations or guarantees performance</td></tr>
<tr><td>Clear Storage / Clear Date</td><td>Delete application data according to system warning</td><td>That it's the same action as deleting the cache</td></tr>
<tr><td>Uninstall</td><td>Removal of the application</td><td>Automatically store application-specific data</td></tr>
<tr><td>Reboot</td><td>Restarting the device</td><td>Reinstalling the APK or removing the cause of the crash</td></tr>
</tbody></table>
<p>Android Help states that deleting the cache deletes temporary data and can slow down the first re-opening while Clear storage deletes the application data. Tags vary. Read the actual warning and identify the application before confirming. In this audit we do not perform these operations on hardware.</p>
<p>Stopping RC interrupts the software component that is based on robot operation. Ensures the mechanisms and removes the system from use prior to intervention. It does not deduce the subsequent behavior of RC only from the behavior of a phone application: the specific hub software can intervene in restart. Note what actually happens.</p>
<h3>5. Why clear cache is not pre-match checklist</h3>
<p>A useful operation has a hypothesis. An official procedure may require the cleaning of a precise category after an identified symptom. It may be better to not determine the cause or the expected result. If you do the cleaning, change the APK and restart the hub, the subsequent success does not isolate the effect of each action.</p>
<p>For a stable system, keep the configuration known and the relevant checks. If you investigate a defect, save the evidence and note the change tested. The Quick Checklist confirms the prepared status; you should not make changes that you do not have time to check. Do not treat the robot data as dispensable just because the menu allows deletion.</p>
<h3>6. Permission must be related to the function</h3>
<p><a href="https://developer.android.com/guide/topics/permissions/overview">Android Permissions Overview</a> Distinguish installation permissions, requested in execution and special categories. The manifest declares the necessary access, but the result depends on the type of permission and the Android environment. Not all functions display the same dialog; access to a USB device should not be automatically confused with all application permissions.</p>
<p>Start with function: what are you trying to use, what message appears and what versions are involved? Then read the relevant status. Don't grant all permissions to an unknown application and don't overturn RC permissions for the experiment. Keep the change isolated and check the function after it.</p>
<p>A fictitious example: a USB peripheral cannot be opened, but RC appears installed. Installation and access to the peripheral are different evidences. It separates physical detection, software support and message exactly before assigning the problem of a permission. Absence of a dialogue does not show a refusal alone: a previous stage may be missing.</p>
<h3>7. Insufficient storage: measure before cleaning</h3>
<p>Record the volume, the reported space and the time of the reading. Identify the files that grow and the reason for their retention. Logs can be proof of the current incident; export and check the originals before a justified cleaning. Do not delete unknown directories and do not assume that a technical name designates a recreational cache.</p>
<p><strong>Teaching Model:</strong> with 96 MiB available for a hypothetical log that grows constantly by 0.25 MiB/s. The report gives 384 s, i.e. 6 minutes and 24 seconds. The idealized calculation does not include other writings, reservations or variations; it does not predict guaranteed behavior of a hub. An average rate can hide writing gusts.</p>
<p>MiB and MB are not perfectly interchangeable names. Use the tool unit and explain the model. Do not extrapolate the number of logs left without actual volume consumers. A retention limit must also be checked to keep important incidents, not just for freeing up space.</p>
<h3>8. Verifiable Backup Before Change</h3>
<p><a href="https://docs.revrobotics.com/rev-professional-development-technical-path/gs/setup/managing-settings">REV Managing Settings</a> Describes the database of files through the Client Hardware, separately for RHC1 and RHC2 interfaces. Checks the list included and the location of the archive. The existence of a ZIP does not prove a complete Android image or cover all private data.</p>
<ol><li>Identify the application, version, configurations, relevant logs and source of the code.</li><li>Use the supported export or backkup. Keep the sources and committee separate in Git.</li><li>Open the archive on the computer and check the expected files; note what is not covered.</li><li>Document the restoration method and compatible versions, without testing restoration over the working robot only for archive verification.</li><li>Write the expected result and return criteria. For deleted data, return requires a valid copy.</li></ol>
<p>An APK does not replace Java sources, and a commit does not prove the actual configuration of the robot. The file links the build, device, configurations and tests. If a category cannot be exported by the chosen method, mark it uncovered and re-evaluate the intervention that could lose it.</p>
<h3>9. Diagnostic protocol</h3>
<p>Read the message and log, then check the identity of the application, the version, the process, the space and the relevant permission. Choose the verification that separates the assumptions. An installation error, a refusal of access and a completed process may look similar to the operator, but have different investigation points.</p>
<p>For a justified change, note the initial status, apply only that change and test the affected function. Then confirm the RC start and DS communication before mechanisms. For extensive resets and updates follow the manufacturer's procedures; do not automatically include them in each case of the available application.</p>
<h3>10. Passive laboratory — three files</h3>
<p><strong>Entry:</strong> Fictitious scenarios, the matrix of operations and an empty file. Do not delete data and do not modify permissions on a robot to reproduce the scenarios.</p>
<table><thead><tr><th>Folder</th><th>Remarks</th><th>Pregnancy</th></tr></thead><tbody>
<tr><td>A</td><td>The installation of APK B reports signature error; A remains present.</td><td>Separate identity, signature and build; keep the evidence.</td></tr>
<tr><td>B</td><td>After Clear storage is again required configuration; the backkup has not been checked.</td><td>Explain the difference from Clear cache and the limits of recovery.</td></tr>
<tr><td>C</td><td>Free space drops; a log grows; RAM is not measured.</td><td>Proposes measurement and retention of the log without conclusions on RAM.</td></tr>
</tbody></table>
<p><strong>Expected result:</strong> identify the layer, keep the evidence and do not propose general deletion. <strong>Observed result:</strong> Not performed. Unexecuted on hardware; complete own analysis. <strong>Rollback:</strong> passive analysis does not alter anything; in a real intervention, the return depends on operation and backup. Data lost without copy does not reappear by reopening the application.</p>

<p><strong>Note:</strong> the installation and execution are separate; the identifier differs from the source organisation; the storage does not measure RAM; the backend requires verification of content and method; the calculation is 192 s, i.e. 3 minutes and 12 seconds.</p>

<p><strong>Glossary:</strong> APK — installation package; ID application — installed identity; process — current execution; RAM — working memory; storage — file retention; cache — temporary data; permission — controlled access; retention — retention policy; verified backup — copies with cover and confirmed content.</p>

</section>
<section data-cse-module="CSE-12" data-atlas-language="en">
<h2>CSE-12 — REV Hardware Client 1: use, service and diagnosis</h2>
<p>REV Hardware Client 1, named here RHC1, is the 1.x family of the desktop service application. The chapter helps you understand an existing station, collect evidence and choose an appropriate intervention. Do not confuse the client's generation number with the firmware version, Control Hub OS or RC. A 1.x version of the tool does not mean that all connected devices have software from the same digital family.</p>
<p><strong>Status verified on 15 December 2026:</strong> <a href="https://docs.revrobotics.com/rev-hardware-client">REV page for RHC1</a> it marks the end of life, without continuous support, and sends it to RHC2. The material below documents the flow-legacy; it is not the implicit recommendation to install for a new station. Compatibility of an operation on a concrete product must be checked separately.</p>
<p><strong>Objectives:</strong> identify the installed application and target, separate the download from the installation on the device, use the inventory and background, read a symptom without automatic resets. Prerequisites: <a href="https://ftcprogrammingatlas.com/node/999586">CSE-11 — software components</a> and <a href="https://ftcprogrammingatlas.com/node/999469">CSE-08 — ADB access</a>. Own captures for an identified RHC1 build and hardware evidence remains to be completed.</p>
<h3>1. Choose Documentation for the Right Generation</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/ftc_sdk/updating/hardware_client/Updating-REV-Hardware-Client.html">FIRST Installing and Updating RHC</a> explains that RHC2 is separated from 1.x and does not represent an automatic upgrade of the old installation. When you see a tutorial, first identify the generation and version. Do not transfer steps or compatibilitys only because both applications have the name REV Hardware Client.</p>
<p>A minimum file contains: the generation, the read version of the client, the computer system, the connected product, the transport and the purpose of the session. For each unknown value it explicitly writes "unknown". If a search index shows an old version, check the official page and release notes before choosing the installer. A historical capture documents the illustrated interface, it does not certify what you have installed now.</p>
<h3>2. Installing RHC1 and preparing the computer</h3>
<p><a href="https://docs.revrobotics.com/rev-hardware-client/gs/install">REV Installation for 1.x</a> document Windows 10 on 64 bits or newer and a process with the official installer, followed by the launch of the application. The page consulted lists 1.7.7 and repeats the end of life status. It does not deduct macOS/Linux support for RHC1 from RHC2 requirements and does not interpret an old version for Windows as proof of current support.</p>
<p>If you need to document an existing legacy station, keep the origin of the installer and the client's version. Installing the program on the laptop is not updating the robot's firmware. It does not connect the installation of a service tool with the automatic acceptance of all device updates. For new setup check the manufacturer's recommendation to RHC2 before preparation.</p>
<p>USB detection may depend on the computer drivers. Note if the device is observed by the system and appears in the client. These are separate steps. Do not disable system protections and do not install unknown driver packages as a first response to an empty list; follow the product instructions.</p>
<h3>3. Compatibility is on product and function</h3>
<p>Official page RHC1 lists Control Hub, Expansion Hub, Driver Hub and Servo Hub, along with other products. This list does not mean that they all have the same menus or functions. For REV ION products, the page delimits the compatibility of legacy through firmware. It does not apply an ION condition to the entire DUO system and does not transform a product list into a universal recovery guarantee.</p>
<table><thead><tr><th>Question</th><th>Evidence required</th><th>What's not enough</th></tr></thead><tbody>
<tr><td>Can the client detect the product?</td><td>List supported for version and transport</td><td>A tutorial about another hub</td></tr>
<tr><td>Can he do the surgery he wants?</td><td>Product function documentation</td><td>The fact that the product appears in the list</td></tr>
<tr><td>Is the image appropriate?</td><td>Product, category and version</td><td>Close file name</td></tr>
<tr><td>Is there a way back?</td><td>Supported instruction and verified children</td><td>Presence of a Restore button</td></tr>
</tbody></table>
<p>FIRST mentions, for example, a difference between generations for installing RC on Android phones. Do not extrapolate this to all RHC2 functions or to all products. In this chapter we do not establish the legality of a device in a season; for competition we consult the applicable rules.</p>
<h3>4. Initial connection without modification</h3>
<p><a href="https://docs.revrobotics.com/rev-hardware-client/duo/control-hub">REV Control Hub — Connecting via USB</a> describe the normal power supply of the hub and data cable to USB-C. Prepare the robot for service, with secured mechanisms and without active OpMode. Identify the target before any installation button.</p>
<ol><li>It shall record the product and its physical configuration, including intermediate adapters.</li><li>Ensure the right power and data cable. Do not use Mini-USB instead of USB-C for regular access to Control Hub.</li><li>Open the client and observe the hardware list. If necessary, use the documented scan.</li><li>Select the correct device and read the available information.</li><li>Photograph or transcribe versions before changes. Does not include passwords in public documentation.</li></ol>
<p>A successful connection proves the service path under those conditions. It does not prove that all ports, engines or robot configurations are correct. If there are more devices, identify for each product and role, instead of choosing the first visible card.</p>
<h3>5. RHC1 interface map</h3>
<p><a href="https://docs.revrobotics.com/rev-hardware-client/gs/navigation">REV Navigating the Client</a> Describe Hardware for devices, Downloads for local software files and About for client version and support. The Control Hub menu documents updates, Program and Manage and Backup and Restore. The menus depend on the product.</p>
<p>It uses this map to identify the site of the operation, not as a complete inventory of any building. Log Viewer documentation also shows Utilities; this should not be hidden to fit all screens into a map of three tables. In a real audit it notes all the tables present and version, including differences from official captures.</p>
<p>Distinguish three questions: "What device do I administer??", "What file do I have on my laptop?" and "What version does it have?". A successful download in Downloads does not prove the installation on the robot. A client update in About does not prove the OS update of the hub.</p>
<h3>6. Downloads and offline training</h3>
<p>The offline preparation means checking the necessary files before you run out of the internet. For each package, note the product, category, version and provenance. It does not assume that the client's installer includes all the images of the devices. The official page differentiates the regular installer from offline variants with a set of dated software.</p>
<p>A useful exercise: without connected hardware, build the file inventory for a planned intervention, without installation. Then ask another member to identify the right package only from the file. If you have to guess from the folder name, documentation is not yet sufficient. Do not present the inventory as evidence that the offline operation will work on any target.</p>
<h3>7. Individual updates and Update All</h3>
<p><a href="https://docs.revrobotics.com/rev-hardware-client/duo/control-hub/update">REV Updating to Control Hub</a> separates individual updates from Update All. Checks the devices and components selected before application. A multiple operation may validate a new set, but does not isolate the contribution of each change in a causal investigation.</p>
<p>For OS or firmware, follow the exact category procedure and maintain the power supply according to instructions. Do not interrupt a writing to "recovery" test. The tool completion message must be followed by the re-reading and testing of the affected function. The service interface cannot certify the robot's mechanics alone.</p>
<p><strong>Android Studio:</strong> Keep the distinction from CSE-11. TeamCode is included in the RC built from the project; replacing it with standard RC can remove the team code from the installed application. Do not use a generic RC update as a substitute for updating the Android Studio project. This specification does not prohibit the use of the client for other supported components.</p>
<h3>8. Program and Management, backup and restoration</h3>
<p><a href="https://docs.revrobotics.com/rev-professional-development-technical-path/gs/setup/managing-settings">REV Managing Settings</a> has separate steps for RHC1: Selecting Control Hub, Program and Manage and Manage for access to the robot console. Do not confuse console with Android Settings or Driver Station application. Network modification may require client reconnection; keep a known service path.</p>
<p><a href="https://docs.revrobotics.com/rev-hardware-client/duo/control-hub/restore">REV Restoring Control Hub Data</a> Document Backup Files and Restore Files in the Backup and Restore area. Backup checks archive name, rescue location and content. At restore check target and selected copy before operation. Restore changes data and is not a neutral test of USB detection.</p>
<p>The archive must be linked to the robot, versions, time, and list of the included files. Keep separate Android Studio sources in Git. Do not declare full Android image or copy all private data if the method does not cover those categories. A ZIP that exists, but does not open or include the relevant configuration, does not offer the promised return.</p>
<h3>9. Log Viewer and sending data</h3>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/downloading-log-file">REV Accessing Log Files</a> Describes Log Viewer through Utilities, with the possibility of opening files from connected devices or computer. Filters and searching helps navigation, but also keeps the original complete. A filter that hides the event does not prove its absence.</p>
<p>Separates the local analysis from Send Diagnostics to REV. This function transmits a package and information to the support, according to the documented flow; it is not the same as the private saving of logs. In a team, it explicitly decides which data is sent and to whom. The lesson does not perform any transfer to the support.</p>
<h3>10. Diagnostic step by step</h3>
<p><a href="https://docs.revrobotics.com/rev-hardware-client/gs/troubleshooting">REV Troubleshooting</a> separate Control Hub via USB, Wi-Fi, plug-in modules and Android phones. Check power supply, start completion, transport and target identification. When the problem is ADB authorization, continue with CSE-08; when application closes, continue with CSE-10 and logs.</p>
<table><thead><tr><th>Symptom</th><th>Next check</th><th>Premature conclusion</th></tr></thead><tbody>
<tr><td>Hardware list is empty</td><td>Supported product, data cable, port, feed and detection</td><td>Corrupt firmware.</td></tr>
<tr><td>The file is downloaded, the installed version unchanged</td><td>Proof of installation and target of operation</td><td>The update did not keep the settings.</td></tr>
<tr><td>Restor's over.</td><td>Restored content and active configuration</td><td>All functions of the robot are validated.</td></tr>
<tr><td>Client works, but OpMode is missing</td><td>Source RC and Android Studio Build</td><td>SOS needs to be updated.</td></tr>
</tbody></table>
<h3>Passive laboratory and evaluation</h3>
<p><strong>Entry:</strong> The official documentation and three fictitious files. A has downloaded packages, without proof of installation. B has backup confirmed by the client, but uninspected archive. C uses an RHC2 tutorial for an RHC1 station. For each writes what is demonstrated, what you check and what change you avoid until clarification.</p>
<p><strong>Expected result:</strong> Separate local installation, B checks coverage and content, C identifies the generation before steps. <strong>Observed result:</strong> Not performed. Unexecuted lab on hardware. <strong>Rollback:</strong> analysis does not change anything; in a real session, the return is planned for the changed component, without improvised restorative or downgrade.</p>
<ol><li>Why doesn't RHC identify the OS version?</li><li>What is the difference between Download and installation?</li><li>Why does the menu of a Control Hub not prove the same functions on another product?</li><li>What are you checking in the backup archive?</li><li>Why doesn't service access certify the game-ready robot?</li></ol>

<p><strong>Glossary:</strong> RHC1 — 1.x family; target — administered device; download — local copy; installation — target application; backup — defined cover copy; restoration — restoring that child; legacy — generation retained for existing systems; end of life — end of life status declared by the manufacturer.</p>

</section>
<section data-cse-module="CSE-13" data-atlas-language="en">
<h2>CSE-13 — REV Hardware Client 2: installation, compatibility and service</h2>
<p>REV Hardware Client 2 is a separate application from RHC1. It manages supported products; it does not replace the TeamCode project or Driver Station. For a reproducible session, identify the client generation and build, the product and the operation. The name RHC2 alone does not establish compatibility across all its versions.</p>
<p><strong>Document review:</strong> Official distribution page accessed on 15 December 2026 shows RHC2 version <strong>1.5.0</strong>, published on November 25, 2026. The product number "2 and the build number "1.5.0 can coexist; it is not RHC1 only because the version starts with 1. This is a benchmark of the source, not the version installed on a computer verified in this audit.</p>
<p><strong>Objectives:</strong> choose the right distribution, check compatibility on function and version, scroll through the Control Hub/Driver Hub workflow, prepare offline files and check an intervention. Prerequisites: CSE-12 from this lesson and <a href="https://ftcprogrammingatlas.com/node/999586">CSE-11 — software components</a>. Full visual tour and testing on devices remain to be performed.</p>
<h3>1. Choice of distribution and platform</h3>
<p><a href="https://docs.revrobotics.com/rev-hardware-client-2">REV Overview &amp; Installation</a> document options for Windows, macOS and Linux, 64 bit processor and 4 GB RAM. Page indicates Windows 10 version 1709 or later/Windows 11, macOS 15 or later and Ubuntu 24.04/Debian 12 or later. Check current requirements before preparing a station; these are not RHC1 requirements.</p>
<p><a href="https://rhc2.revrobotics.com/download/download.html">Official distribution RHC2</a> offers variations for different platforms and architectures. Choose the concrete computer package and keep the provenance. An alpha or prerelease variant is other than the stable distribution, even if the product name resembles it. Do not choose a test channel just because it has a new date.</p>
<p>The station file writes the generation, build, channel, system and architecture. Installing the client on the laptop does not automatically modify the firmware of the robot. Before connecting the hardware, you can check the launch and version of the tool without applying any images to a device.</p>
<h3>2. Coexistence with RHC1</h3>
<p><a href="https://docs.revrobotics.com/rev-hardware-client-2/rhc2/troubleshooting">REV RHC2 Troubleshooting</a> explains the separate installation and discourages keeping both generations open simultaneously. The existence of both on the computer does not mean that everything that is old needs to be uninstalled immediately. First document what workflow uses each and prepares the transition.</p>
<p>For a test, use only one relevant service instance and record other tools that can access the device. If a target disappears after launching another client, investigate the competing access before reinstalling the OS of the hub. Do not modify computer services or permissions without a symptom-related reason.</p>
<h3>3. Compatibility must be described as a matrix</h3>
<table><thead><tr><th>Target or function</th><th>Official view consulted</th><th>Limit of conclusion</th></tr></thead><tbody>
<tr><td>Control Hub and Driver Hub</td><td>REV Updating and Managing Settings have dedicated RHC2 steps.</td><td>The menus and versions installed shall be checked on the actual station.</td></tr>
<tr><td>Firmware Control/Expansion Hub</td><td>The REV DUO Guide describes the update through RHC2.</td><td>Do not apply ION firmware numbering to Lynx.</td></tr>
<tr><td>RC on the Android phone</td><td>Release notes RHC2 1.4.4 adds RC installation to phones.</td><td>The older instructions excluding the function do not automatically describe the new builds.</td></tr>
<tr><td>Backup Control Hub</td><td>REV Managing Settings describes Backup and Backup Files.</td><td>The coverage is checked from the archive; it is not full image Android.</td></tr>
<tr><td>Other REV products</td><td>The list supported and the product guide.</td><td>Detection does not guarantee all functions on all firmware.</td></tr>
</tbody></table>
<p>Overview page includes a 26.x.x requirement for REV devices, while <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-firmware">page specific DUO</a> Document firmware Hub of the 1.8.2 family. It does not transform the general formulation into a requirement installs 26.x on the Hub Control. When the field of a condition is ambiguous, it follows the documentation of the product and asks for clarification before an incompatible writing.</p>
<p>Some FIRST pages still warn that RHC2 does not install RC on phones. Release new official REV notes add the function in 1.4.4. The conclusion is related to version: we do not certify it for any build and any phone, but we do not repeat the prohibition as a permanent rule. Also check that the programming workflow allows RC to be replaced.</p>
<h3>4. First connection to Control Hub</h3>
<p><a href="https://docs.revrobotics.com/rev-professional-development-technical-path/gs/setup/updating">REV Update</a> documents the USB-C connection of the Control Hub with a data cable, the appearance of the device and its selection for the navigation menu. It keeps the normal power supply of the hub and ensures the mechanisms. The service USB does not replace the electrical and mechanical preparation of the robot.</p>
<ol><li>Identify the product and cable without active OpMode.</li><li>Open RHC2 and observe the list of devices.</li><li>Select Control Hub correctly and record the displayed versions.</li><li>Open only the area required for the planned operation.</li><li>Write down the initial status and expected result before installation or restoration.</li></ol>
<p>It does not interpret the appearance of a card as validating the wiring of all engines. It separates detection, reading information, writing an image and functional proof. If more products are connected, the card must allow another member to identify the same target.</p>
<h3>5. Updates: separate components, separate results</h3>
<p>The REV update guide shows separate categories for Control Hub OS, RC App and hub firmware. Driver Hub has separate OS and DS App. Select the category that corresponds to the intervention, not the first available button. A version downloaded on the laptop is not yet proof of installation.</p>
<p>Finally check the tool's message, read the target version and test the affected function. For a causal investigation, a single change is easier to interpret. If you update a whole, document the whole and do not attribute the success of a component without additional evidence.</p>
<p><strong>Android Studio:</strong> The availability of an RC button in the client does not change the TeamCode rule included in the own APK. Upgrade the project and rebuild the application according to the FIRST workflow. Standard RC, OS and firmware are different components; keep the CSE-11 delineation for each intervention.</p>
<h3>6. Program &amp; Management and robot console</h3>
<p><a href="https://docs.revrobotics.com/rev-professional-development-technical-path/gs/setup/managing-settings">REV Managing Settings</a> Document Control Hub → navigation menu → Open Console in Program &amp; Manage. In console, Manage offers network management. This path is not identical with RHC1 tables or Android Settings.</p>
<p>The console opened by the client depends on its session, as illustrated by the guide. Before changing the network, note which clients will need to be reconnected. For the initial diagnosis, start by reading: a password or a channel changed during the investigation can add an expected disconnection over the original symptom.</p>
<h3>7. Downloads and offline packages</h3>
<p>Release notes for <a href="https://rhc2.revrobotics.com/download/download.html">RHC2 1.4.4</a> document the offline packages and Import Pack in the Downloads. Check the client's version, package content and product before planning the intervention without the internet. An offline package does not make any image compatible with any device.</p>
<p>Prepare an inventory with the version, category and origin of each file. Before moving, check what is available locally. Do not confuse "latest" from a package dated with the latest version published later. Choosing a version must be intentional and supported by documentation.</p>
<p>Factual example: the package is downloaded to computer A, but the pit station is B. Without copying/importing and checking on B, you do not have demonstrated offline preparation for the station used. Repeat the inventory check on the real computer, without installing images on the robot just to see if the files exist.</p>
<h3>8. Backup, restaurateurs and logs</h3>
<p>In the RHC2 stream in Managing Settings, choose Backup from the Control Hub navigation, then Backup Files; Open Backup Folder helps identify the archive. Check the files included and keep Android Studio sources in Git separately. Restore and upload files modify data; there are no neutral steps to check the connection.</p>
<p>Release notes of RHC2 document FTC Log Viewer and, for problem reports, optional inclusion of device logs. Keep local analysis separate from reporting. An exported log must be linked to the device, interval, build and operation; a contextless file does not automatically identify the cause.</p>
<p>For a repeatable session, it teaches three things: the initial inventory, the changes made and the final tests. It also includes what has not been verified. The client sees the hub; the backkup is inspected; the mechanisms have not been tested. It is more accurate than the robot is ready.</p>
<h3>9. Troubleshooting without unnecessary migration</h3>
<table><thead><tr><th>Symptom</th><th>Useful verification</th><th>What you're avoiding</th></tr></thead><tbody>
<tr><td>Absent device</td><td>Product, build, cable, power supply and detection</td><td>Recovery without target identification</td></tr>
<tr><td>Absent option</td><td>Documented function for version and actual product</td><td>Copying steps from another generation</td></tr>
<tr><td>Client indicates downloaded package</td><td>Category and proof of target installation</td><td>Declaration of the completed update</td></tr>
<tr><td>Guides contradict each other</td><td>Date, release notes and product area</td><td>Application of the most general condition of all products</td></tr>
</tbody></table>
<p>Recovery is treated in CSE-14, by the exact procedure of the product. Do not enter a functional hub into the recovery to remove a warning that you did not interpret. Do not transfer DFU or CAN instructions from an ION device to Control Hub only because they appear in the same general documentation.</p>
<h3>Passive laboratory — compatibility and provenance</h3>
<p><strong>Entry:</strong> Three fictitious files. A has RHC2 built prior to the desired function and a newer tutorial. B applies all products generic requirement 26.x. C has backup confirmed by client, but does not know the included files. Do not install, restore and do not trigger recovery for these exercises.</p>
<ol><li>Identify the product, version and function for each file.</li><li>Separate the source of what you noticed on the device.</li><li>Choose a check that reduces uncertainty without writing to the device.</li><li>Document the expected result and the limit of the conclusion.</li></ol>
<p><strong>Note:</strong> Request linking the function to the build, B requires documentation of the product, C requires inspection of the archive and coverage. <strong>Observed result:</strong> Not performed. Unexecuted lab on hardware. <strong>Rollback:</strong> the analysis does not change the system; for a real test the path supported shall be prepared before any modification.</p>


<p><strong>Glossary:</strong> generation — product family; build — concrete version; channel — stable or test distribution; compatibility — product/version/function support; offline pack — local image collection; import — client addition; validation — proof for a delimited statement.</p>

</section>
<section data-cse-module="CSE-14" data-atlas-language="en">
<h2>CSE-14 — Firmware Updates &amp; Recovery</h2>
<p>A successful update means more than a downloaded file and a finished bar. You need to know which device you modified, what image you received, whether the new version is read after completion and whether the relevant functions have been checked. Recovery after an error starts by identifying the status, not by choosing the most powerful reset button.</p>
<p><strong>Objectives:</strong> Prepare a documented intervention, choose the right path for Control Hub or Expansion Hub, separate the Lynx firmware from Android OS and differentiate a discontinued update from a loss of service connection. Prerequisites: <a href="https://ftcprogrammingatlas.com/node/999586">CSE-11 — software components</a> and CSE-12/13 of this lesson. No hardware updates or defects are executed in this audit.</p>
<h3>1. Identify the product before the image</h3>
<p>It writes the model, the role of the device, the transport and the component concerned. For Control Hub there is both the I/O plate firmware and Android OS; for Expansion Hub does not imply the existence of the same Android system. A file according to one category is not automatically according to another category just because it comes all from REV.</p>
<table><thead><tr><th>Target</th><th>Intervention</th><th>Start reference</th></tr></thead><tbody>
<tr><td>Hub Control, Part I/O</td><td>Firmware Control/Expansion Hub</td><td>DUO Updating Firmware Guide</td></tr>
<tr><td>Expansion Hub</td><td>Firmware Hub by supported method</td><td>DUO Guide and FIRST instructions for hub</td></tr>
<tr><td>Control Hub, Android</td><td>Control Hub OS</td><td>Updating Operating System for the exact model</td></tr>
<tr><td>ION device</td><td>Firmware and recovery for that product</td><td>Specific ION/RHC2 Guide</td></tr>
<tr><td>RC or DS</td><td>Android application</td><td>Workflow of application and programming environment</td></tr>
</tbody></table>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/ftc_sdk/updating/hub_firmware/Updating-Hub-Firmware.html">FIRST Update Hub Firmware</a> specifies the common Control Hub/Expansion Hub firmware. This does not mean that connection ports are interchangeable: for direct connection to the computer, Control Hub uses USB-C, and Expansion Hub Mini-USB. It does not transform the proximity between product names into permission to write any image.</p>
<h3>2. Preparing for intervention</h3>
<p>Record the current version and the selected target, the reason for the change, the source of the image, the client's version and the robot's configuration. Check whether the problem is really related to the component you are going to modify. A wrong hardware name in the configuration does not justify a firmware writing alone.</p>
<ol><li>Remove the robot from operation and ensure the mechanisms. Keep the power supply and cables so that the intervention is not accidentally interrupted.</li><li>Save the logs, settings and data for which you have a backup method. Keep the sources and the committee separate.</li><li>Identify the product, category and version of the image; use the official source.</li><li>Check procedure and compatibility for concrete combination. For unknown does not complete assumed numbers.</li><li>Write the expected result, check after completion and the path supported if problems arise.</li></ol>
<p>A dated local copy may be useful for playback. Do not rename an arbitrary file to resemble another product and do not assume that its extension alone establishes compatibility. A file backup is not automatically a restoreable copy of the firmware or entire Android.</p>
<h3>3. Update Control Hub firmware through RHC2</h3>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-firmware">REV Updating Firmware</a> document selecting Control Hub, opening Update and selecting the Expansion/Control Hub Firmware category. Confirm the desired version, then use the illustrated installation action for the respective client. Do not select the OS or RC category instead of the firmware.</p>
<p>The guide requires power cycle after the final message, for the application of the change. This is a step after the completion of the writing, not an invitation to interrupt the progress. It records the confirmation, executes the required step of the procedure and reads the version. A favorable indicator from the client supports the state reported by the tool, does not certify all robot mechanisms.</p>
<p>If there are more modules, keep the inventory for each. The version read for one module does not prove the update of the other. The displayed name and topology must allow the target to be identified in the final report.</p>
<h3>4. Hub expansion and upgrade alternatives</h3>
<p>The REV guide describes and direct connection of Expansion Hub to the computer via Mini-USB, its selection and installation of the chosen firmware. For this method, FIRST shows that the 12 V power supply of Expansion Hub is optional, while Control Hub requires the power of the robot. This is a condition of the described service method, not a rule that any hardware sample works only from USB.</p>
<p>FIRST also documents routes through DS/RC and Manage. Some involve a specific topology, e.g. direct connection of Expansion Hub to the RC phone in the respective method. Choose a complete procedure and keep the required connections; do not combine half of the USB method with half of the method for the phone. After intervention restores the robot's documented topology.</p>
<p>Do not assume that a file copied to RC has already been written on the module. Image transfer, selection, installation and verification are separate steps. The file must indicate the last confirmed step.</p>
<h3>5. OS update is another intervention</h3>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-operating-system">REV Updating Operating System</a> has dedicated steps Control Hub OS, with power maintained during installation and reboot for completion. The page defines the model REV-31-1595 of Control Hub v0, for which it sends to support. It does not assume that the same instruction covers any hardware revision.</p>
<p>The OS can affect the network and the environment of the application. A temporary loss of connection during the reboot is not the only proof of a failed update. It checks the local status and the reported result, then reconnection. It does not apply a timeout invented just because a page provides an indicative duration. If the progress is ambiguous, follow the official indications for that status before stopping the power supply.</p>
<h3>6. What proves an interruption?</h3>
<p>It separates the connection between the laptop and the device from the operation performed on the device. A cable removed can interrupt the transfer, monitoring or another step; without a log you do not know which part was active. "The window no longer answers and "writing has been corrupted are not equivalent conclusions.</p>
<table><thead><tr><th>Observation</th><th>Useful verification</th><th>Conclusion to be postponed</th></tr></thead><tbody>
<tr><td>Client loses target</td><td>Feed, cable, detection and reported stage</td><td>Firmware destroyed.</td></tr>
<tr><td>Device reappears after update</td><td>Version and identification of the module</td><td>All functions have passed.</td></tr>
<tr><td>LED missing on Expansion Hub</td><td>Official product procedure and USB detection</td><td>It is mandatory DFU ION.</td></tr>
<tr><td>RC closes, Android responds</td><td>Application logs and modified component</td><td>The bootloader must be rewritten.</td></tr>
</tbody></table>
<p>Keep the message complete, the moment and the versions before further testing. If you have simultaneously changed the client, OS and firmware, the report must recognize the changed set. It does not only attribute the cause to the last action you remember.</p>
<h3>7. Recovery is not a universal way</h3>
<p><a href="https://docs.revrobotics.com/rev-hardware-client-2/rhc2/recovery">RHC2 Recovery Mode</a> explicitly describes ION devices. The procedure uses DFU identification, type choice and image rewriting; it also warns about data loss and settings. It is not a general procedure for Control Hub or Expansion Hub. The firmware requirement on that page must be read in the field of described products.</p>
<p>A name such as "recovery", "bootloader", or "DFU" does not identify the physical hardware alone. Confirms the product label and procedure before any type choice. Do not select a close device as a name only because the application allows the choice. The technical feasibility of a writing does not demonstrate that the image is correct.</p>
<p>For Control Hub, we do not offer here a universal combination of buttons for Android recovery. If the appropriate pattern and condition procedure is not identified, keep the evidence and scale to the manufacturer's support. This limit is preferable to an instruction copied from another product family.</p>
<h3>8. Non-receptive Hub Expansion: Specific Guide</h3>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/expansion-hub-troubleshooting">REV Expansion Hub Troubleshooting</a> treat failed updates, lack of LED and serial Converter USB check. On Windows, the guide indicates Device Manager and the USB category to observe the converter. If the device is not detected, the report must also include cable, port and computer checks.</p>
<p>The presence of the converter shows a part of the USB path, not the health of the entire hub. Its absence is an indication for investigation, not an automatic replacement verdict. If official steps do not solve the case, prepare for supporting the identification of the product, symptoms and steps performed. The lesson does not automatically send data to someone else.</p>
<h3>9. Resettlement and return</h3>
<p>Wi-Fi reset, factory reset, clear cache and clear app date have different extensions, explained in CSE-07/09/11. Do not treat them as synonyms for reflex. A network reset can restore access in a suitable case, but does not update through this I/O firmware. Clearing RC data can affect the information you need to rebuild the state.</p>
<p>Downgrading is not guaranteed for every combination. Returning to an earlier Java revision does not automatically restore the OS, firmware and configuration. The recovery plan must identify the exact components and data covered, using supported methods. CSE-15 develops the baseline package in detail.</p>
<h3>10. Acceptance after intervention</h3>
<ol><li>Confirm the product and the recited version after completion required.</li><li>Check the start and the service path.</li><li>Confirm modules and active hardware configuration.</li><li>Check the RC/DS pairing and communication.</li><li>Runs only the planned, phased, operator-accessible functional tests.</li><li>Saves the results, limits and new reference configuration.</li></ol>
<p>Define the criterion before the test: which device should be recognised, what function you check and what event would stop the test. "The update message has disappeared is not a complete criterion. "The expected version is read and the listed functions passed under documented conditions is a delimited conclusion.</p>
<h3>Passive laboratory — three update files</h3>
<p><strong>Entry:</strong> Fictive scenarios. A has the image downloaded and transferred, but the installation is not confirmed. B has firmware confirmation for a module and no result for the second. C has an Unreceptive Hub Expansion and a DFU instruction for ION. Do not cause interruptions and do not write images on the robot for exercise.</p>
<ol><li>Mark the last step shown.</li><li>Choose the guide and the following check for the product.</li><li>Notes the data to be kept and the unwarranted conclusions.</li><li>Define the expected result and a sustained return.</li></ol>
<p><strong>Note:</strong> Request proof of installation, B requires inventory of each module, C requires DUO guide and USB detection. <strong>Observed result:</strong> Not performed. Unexecuted on hardware. <strong>Rollback:</strong> the analysis does not alter the system; for a real intervention, it does not improvise a reset or downgrade to complete the file.</p>


<p><strong>Glossary:</strong> image — target programme file; transfer — data transfer; installation — image application; power cycle — electrical shutdown and restart at the required time; recovery — specific recovery procedure; DFU — update mechanism in the context of the product; acceptance — evidence supporting the return.</p>

</section>
<section data-cse-module="CSE-15" data-atlas-language="en">
<h2>CSE-15 — Backup, Restore &amp; Version Management</h2>
<p>A useful copy must allow the reconstruction of a well-known state with explicit limits. A ZIP called "final" may lack the active configuration, and a Git tag can describe the source without identifying the installed APK. The purpose of the chapter is to bind the sources, files, versions and samples in a reference configuration, called the baseline.</p>
<p><strong>Objectives:</strong> build the copy inventory, verify integrity, document the origin of the building and plan a restoration. Prerequisites: CSE-09 and CSE-12–14 of this lesson, plus <a href="https://ftcprogrammingatlas.com/node/999586">CSE-11 — software components</a>. <a href="https://github.com/KiyamaPaD/FTC-Programming-Atlas/blob/main/docs/cse/robot-baseline-template-en.md">Baseline Markdown Shaft</a> is a worksheet; its fields do not represent actual measurements.</p>
<h3>1. Backup, history and baselines</h3>
<p>Backup is a copy with defined coverage. Version keeps the relationship between reviews. Baseline adds system identity and evidence that the declared functions have passed the tests. These three things are completed. If you keep only the files, you lose the context; if you keep only the report, you can lose the necessary artifacts.</p>
<p>A "good known" state must say what good conditions it is for: what robot, what configuration, what tasks and what results. There is no universal validation obtained by a folder name. A test on the stand may be relevant for starting, but it does not demonstrate all behaviors with the task in the game.</p>
<h3>2. What goes into the package</h3>
<table><thead><tr><th>Category</th><th>What you keep</th><th>What do you check separately?</th></tr></thead><tbody>
<tr><td>Source</td><td>Commit, project, build configuration and relevant resources</td><td>Local changes, ignored files and dependencies</td></tr>
<tr><td>Application</td><td>APK own, built identifier and provenance</td><td>Target and version of installation</td></tr>
<tr><td>Hardware</td><td>Active configuration and module/port/name mapping</td><td>Actual physical topology</td></tr>
<tr><td>Versions</td><td>OS, firmware for module, RC/DS, SDK, client and libraries</td><td>Source of each value</td></tr>
<tr><td>Calibrations and assets</td><td>Files and parameters required for function</td><td>Units, product and version</td></tr>
<tr><td>Evidence</td><td>Logs, conditions and test results</td><td>Unverified coverage and functions</td></tr>
</tbody></table>
<p>Includes Dashboard, the exact Panels version if there are any other libraries used. Do not complete a version available online instead of the installed one. An "unknown" field keeps the correctness of the report and shows the next necessary check.</p>
<h3>3. RHC copy and Android Studio source</h3>
<p><a href="https://docs.revrobotics.com/rev-hardware-client/duo/control-hub/restore">REV Restoring Control Hub Data</a> document the backup and restore the files in the RHC1 stream. <a href="https://docs.revrobotics.com/rev-professional-development-technical-path/gs/setup/managing-settings">REV Managing Settings</a> describe and route RHC2 through Backup, Backup Files and Open Backup Folder. Identify the generation and check the list included in the actual archive.</p>
<p>The client's completion message does not demonstrate that you have a complete Android image or all private data. Keep Android Studio sources in the repository and identify resources that are not covered by it. A copy of client-managed configurations and programs does not automatically replace the development project on the laptop.</p>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/ftc_sdk/updating/rc_app/Updating-the-RC-App.html">FIRST Update RC App</a> explains the difference between Android Studio and Blocks/OnBot Java. In Android Studio, TeamCode is included in the built-in application; for the other media, the programs are managed differently. The copy plan and the return plan must specify the environment, not just "Java-code".</p>
<h3>4. Blocks and OnBot Java</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-protecting-robot-code/tech-tip-protecting-robot-code.html">FIRST Protecting and Backing Up Your Robot Code</a> recommends the regular export of Blocks and OnBot Java programs. The page also describes OnBot Java automatic copies associated with the compilation, in FIRST/java/srcBackups, with a limited history window. Checks the actual availability on the version used.</p>
<p>An automatic history on the same device is not an independent copy. If the device can no longer be read, the existence of an archive only there does not give you access. Export by the supported method and confirm that the copied files can be opened on the computer. It does not assume that a recent compilation includes a change that had not been saved.</p>
<h3>5. Committee and tag</h3>
<p><a href="https://git-scm.com/docs/git-status">status git</a> report the status of the files in the repository, and <a href="https://git-scm.com/docs/git-rev-parse">git rev-parse</a> allows the identification of the commit. In the root of the project, for inventory you can use:</p>
<pre><code>git status --short
git rev-parse --verify HEAD</code></pre>
<p>A commit does not automatically include unsaved changes in it, unsaved files or ignored files. A short status without output does not prove that any necessary resource to build is archived. It explicitly checks external files and availability of dependencies.</p>
<p><a href="https://git-scm.com/book/en/v2/Git-Basics-Tagging">Git Taging</a> describe the lightweight and annotated tags. For a validated revision, an annotated tag can link the commit name and a message. Example for an exercise repository, after checking the commit and free name:</p>
<pre><code>git tag -a atlas-baseline-01 -m "Baseline documentat; vezi manifestul"
git show atlas-baseline-01</code></pre>
<p>Creating the tag does not include local changes in the commit and does not prove that that code runs on the robot. Note also the full commit, the APK and installation proof. In the team, keep the release tags stable and check their availability in the shared copy; a local tag is not automatically published.</p>
<h3>6. File identity and archive integrity</h3>
<p>The size and name of the file are weak clues to identity. A SHA-256 print calculated before and after copying allows the comparison of content. Keeps the value in the manifest and compares the same files. The equality of the prints is proof of the integrity of the copy for this purpose, not a certificate that the image is suitable or that the program is working.</p>
<p>A ZIP archive must open, pass the available integrity check and contain the expected files. A valid archive may be incomplete from the point of view of the robot. Therefore, the waiting list and the present list are compared separately from the technical check of the container.</p>
<p>Fictitious example: the archive passes the check, but does not include the calibration used by the vision. The integrity of the archive is good; the coverage of the baseline remains insufficient. It does not transform a single result "OK" into a validation of all categories.</p>
<h3>7. Independent storage and offline access</h3>
<p>Keep a copy accessible outside the device and check its reading on the service station. The copies of two folders of the same disk do not cover the unavailability of that disk. Choose the storage places and access according to the actual working mode of the team.</p>
<p>Check offline what you claim to be available offline. A cloned repository does not guarantee that all building dependencies are already local. A preserved APK can help a return, but needs to be identified and there is a proper installation method. Do not promise to build or restore without internet only on the basis of a folder with sources.</p>
<p>Keep passwords, tokens and keys in an appropriate private place, not in the public manifest. Logs and captures may contain access data or identifiers; keep the private original and a copy written for documentation. A public database must explain the origin without publishing secrets.</p>
<h3>8. Restoration is an intervention</h3>
<ol><li>Identify the target robot and save its current status before overwriting.</li><li>Choose the baseline, check the manifest and confirm the required copies.</li><li>Check procedure and compatibility for product, application and versions.</li><li>Sets exactly the files or components that will be restored.</li><li>Apply the procedure supported with the system ready for service.</li><li>Repeat the versions and configuration, then run the planned tests.</li></ol>
<p>Do not restore an old backup just to test if the archive opens. Restore can replace useful data from current state. For exercise use synthetic files or an appropriate test target, with its documented procedure and field. On the operating robot, the intervention must have a reason and a success criterion.</p>
<p>The restored configuration must be correlated with the current wiring. An XML valid for another installation can produce an inappropriate mapping. Do not change the code name at random just so that INIT no longer reports error; check the physical device and its role.</p>
<h3>9. Rollback covers the whole set declared</h3>
<p>If you have only modified the source, the return can start from a previous commit and a verified build. If you have changed OS, firmware, configuration or peripheral profiles, each requires a supported path. Git does not automatically modify the software installed on the devices.</p>
<p>Downgrade is not guaranteed, and a configuration created by a new version may require verification before using with an old one. Do not force it back just to get the numbers in the manifest. If a component cannot be returned by a supported procedure, document the new combination and validate it as a separate set.</p>
<h3>10. Three levels of proof</h3>
<table><thead><tr><th>Level</th><th>What can you say?</th><th>What remains open</th></tr></thead><tbody>
<tr><td>Verified copy</td><td>The selected files are present and intact.</td><td>Compatibility of the restoration and operation</td></tr>
<tr><td>Executed restoration</td><td>The procedure was applied to the documented target.</td><td>Functions that have not been proven</td></tr>
<tr><td>Functional validation</td><td>The evidence listed has passed under recorded conditions.</td><td>Untested conditions and functions</td></tr>
</tbody></table>
<p>Not performed. Mark each level separately in the template. Unexecuted restoration is a legitimate limit for an inspected copy. Do not validate hardware after a simulation or verification of files on the laptop. Keep the remaining problems, not only the favorable result.</p>
<h3>Passive laboratory — manifest and repetition on synthetic files</h3>
<p><strong>Entry:</strong> Markdown template and a small set of demo files, without robot data. Creates an archive, checks the list and integrity, extracts into a new folder and compares the prints. Then modifies an extracted file and notes that its identity differs from the original. Do not use the actual robot directories for this demonstration.</p>
<p>Additional fictitious file: ZIP opens, tag exists, but APK is not identified and active configuration is missing. Completes the manifest with unknown and explains why the whole is not yet a complete reference configuration. Proposes checks that do not overwrite the device.</p>
<p><strong>Expected result:</strong> Unmodified copy has the same fingerprints; changed file differs; coverage is evaluated separately. <strong>Results observed on the robot:</strong> Not executed. <strong>Rollback:</strong> the demonstration works only in separate temporary folds; there is no hardware restoration. For real intervention, keep the previous state and supported procedure.</p>


<p><strong>Glossary:</strong> baseline — documented reference configuration; manifest — package inventory and provenance; artifact — preserved result, such as APK or archive; integrity — content correspondence; coverage — categories included; restoration — copy application; rollback — controlled return; retention — retention policy.</p>

</section>
<p><strong>Validation limits:</strong> source review and synthetic examples do not certify operation on a physical robot. Device-specific tests, screenshots and version-dependent interface checks remain pending.</p>
$english$ from 6634 for 0) where project_id='ftc-main' and id=1727 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$

<section data-cse-module="CSE-06" data-atlas-language="en">$english$ from 6633 for 0) where project_id='ftc-main' and id=1727 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 1 for 243) where project_id='ftc-main' and id=1727 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1727 and entity_type='node' and field_name='content' and language='en') is distinct from 'f114f12cfb080232da9bf6335bc8f4c4' then raise exception 'Content changed: atlas_translations/1727'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2188 and entity_type='node' and field_name='content' and language='en') is distinct from '3c517965808e3df4b92202fffca3b843' then raise exception 'Content changed: atlas_translations/2188'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$<h2>CSE-34 — Preventive maintenance and reliability</h2>
<p>Reliability is built by identifying the configuration, repeatable checks and tracking the problems that reappear. A long mechanical note list does not compensate for the lack of a relevant evidence. The purpose of the chapter is to read each check of a faulty mode and observable evidence.</p>
<p><strong>Pre-requisites:</strong> CSE-15 for baselines, CSE-30 for isolation and CSE-33 for case analysis. This is a working process adapted for the team, not an official FIRST or NASA certification requirement.</p>
<h3>1. Inventory as a starting point</h3>
<p>Identify modules, critical cables, ports, addresses, active configuration and installed versions. A physical substitute may have another address or other firmware. If the inventory is not updated, a simple change may introduce a hard-to-observed difference.</p>
<p>Link each known configuration of sources and artifacts: commit, APK, configuration files and persistent device parameters. Do not just keep the name of the version in the code. An internal configured actuator otherwise can change behavior without any Git modification.</p>
<h3>2. Event-related verifications</h3>
<table><thead><tr><th>Time</th><th>What is the rationale for the revision</th><th>Evidence</th></tr></thead><tbody>
<tr><td>After mechanical intervention</td><td>Modified connectors, strokes and heads</td><td>Relevant inspection and limited evidence</td></tr>
<tr><td>After changing software</td><td>Build, configuration and functions affected</td><td>Identity of the artifact and results</td></tr>
<tr><td>After impact or failure</td><td>Condition which may be re-emerged</td><td>Chronology and targeted verifications</td></tr>
<tr><td>Before the event</td><td>Final assembly and return</td><td>Repeat and baseline stored</td></tr>
</tbody></table>
<p>The intervals are chosen after use and the manufacturer's recommendations. Do not invent a universal number of matches after which any cable changes. A piece with unknown history and one with an observed deterioration require different decisions.</p>
<h3>3. Connectors, Battery and Operator Console</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/robot_building/best_practices/robot-best-practices.html">FIRST — Robot Best Practices</a> treats battery fixation, protection of tracks and foreign relief, as well as compatibility of RC/DS versions. These principles must be related to the actual assembly, not just ticked because the scheme looks right.</p>
<p>The physical inspection is done under the right conditions, with the power supply stopped where it intervenes at connections. Check if the normal movement of the mechanism can stretch or catch the cable. A connector fully introduced into the resting position can become vulnerable at the end of the race.</p>
<p>At the operator station, keep the inventory of gamepads and ports. Confirms the logical association and power state after replacement. A gamepad recognized as a USB device does not prove that it has been assigned to the correct role in the application.</p>
<h3>4. Simplified FMEA</h3>
<p><a href="https://swehb.nasa.gov/spaces/SWEHBVD/pages/140640400/8.5+-+SW+Failure+Modes+and+Effects+Analysis">NASA Software Engineering Handbook — FMEA</a> describes the analysis from defecting a component to higher-level effects, detection methods and control measures. We use this idea for a simplified file; we do not declare compliance with the NASA process.</p>
<table><thead><tr><th>Function</th><th>Mode of defect</th><th>Effect</th><th>Detection</th><th>Prevention/response</th></tr></thead><tbody>
<tr><td>Position sensor</td><td>Remaining old data</td><td>Decision based on outdated state</td><td>Age and validity</td><td>Definitive expiry and cessation policy</td></tr>
<tr><td>Worker</td><td>Unlimited queue</td><td>Latency and growing consumption</td><td>Size/tail and age of result</td><td>Capacity contract and shutdown</td></tr>
<tr><td>Connection</td><td>Intermittent contact</td><td>Loss of associated function</td><td>Inspection and Chronology</td><td>Documented fixing and replacement</td></tr>
</tbody></table>
<p>Lines are didactic examples, not defects measured on a robot. For each way, add severity, plausibility under your conditions and how easy you observe it. An ordinal assessment must be explained, without being presented as statistical probability.</p>
<h3>5. Prioritization without magic numbers</h3>
<p>A score can order the discussion, but it does not have to hide a critical effect with unknown probability. Two risks with the same numerical product may have very different consequences. It uses the description of the effect and the barriers available, not just a total column.</p>
<p>Separates measures that prevent the defect from those that detect it and those that limit the effect. An error message does not repair a cable. A timeout can limit the sequence, without preventing the loss of power. Checks every measure for the function it claims.</p>
<h3>6. Controlled change and return</h3>
<p>At each intervention, note the reason, the modified components and the necessary tests. A late change must be evaluated after the time available for verification. It does not present "newer" as a synonym with "safer for the final configuration".</p>
<p>Keep the known functional configuration and the return method. The return of the source does not automatically restore the parameters written in a servo or the identity of a module. The baseline must also include these external states.</p>
<h3>7. Recurrence and closure of actions</h3>
<p>A repeated defect requires connection to the previous file. Compares the conditions, not just the text of the error. If the same temporary action is repeated at each session, it is a ongoing workaround, not a definitive remedy demonstrated.</p>
<p>Each action has responsibility, condition of completion and proof. "We check the cables . . is too vague. "We inspect the affected route, correct the fixation and repeat the proof under documented conditions . . can be evaluated by a colleague.</p>
<h3>Laboratory and teaching</h3>
<p>Choose a subsystem and complete three fault modes. For each one, separate the local effect from the effect on the robot and propose a check that can rate the defect. Then show what additional information would reduce that limit.</p>
<p><strong>Hardware execution:</strong> Not performed. No physical inspections or measurements have been carried out in this batch. The result of the exercise is a verifiable plan, without invented check marks.</p>

</section>
<section data-cse-module="CSE-35" data-atlas-language="en">
<h2>CSE-35 — Pre-match and post-match procedures</h2>
<p>The 1–2 minute check must confirm an already ready configuration, not replace the complete inspection or adjustment of the mechanisms. If the first important test takes place in the input queue, the protocol is used too late.</p>
<p><strong>Objective:</strong> separate the preparation of the event, the short control before the match and the analysis after. The list is an operational proposal for the team, not an official inspection form. The conditions and rules of the event have priority for the actions allowed in the workspace.</p>
<h3>1. Before Event: Reference Configuration</h3>
<p>Prepares the version inventory, hardware configuration, APK and identified source. Checks file restoration by supported method and keeps an independent copy. Do not confuse the archive that opens with an already validated functional restore.</p>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/robot_building/best_practices/robot-best-practices.html">FIRST — Robot Best Practices</a> It links the reliability of assembly, power supply, console operator and software management. It applies the relevant recommendations of your products and confirms the installed versions. An online table is not the inventory of the robot.</p>
<p>Run mechanical samples and complete sequences in the right environment before queue. Test and stop, controlled replay and invalid data conditions. Record what has not been checked; do not leave a new function with ambiguous status in the match configuration.</p>
<h3>2. Roles and communication</h3>
<p>One person reads the list, another confirms his comments. Avoids the collective answer I think so. For each important item, confirmation must be based on a current observation and the expected configuration.</p>
<p>Sets who can stop the preparation when a disagreement occurs and who decides to return to the baseline in the team process. This clarity reduces simultaneous changes and conflicting commands. It is not necessary for everyone to operate the same interface at the same time.</p>
<h3>3. An example of control in 90 seconds</h3>
<table><thead><tr><th>Indicative interval</th><th>Confirm</th><th>Stop the continuation if</th></tr></thead><tbody>
<tr><td>0–15 s</td><td>Target, configuration identification and expected application</td><td>Robot or configuration do not match</td></tr>
<tr><td>15–30 s</td><td>Observed power supply, messages and known LED states</td><td>Unexplained warning is relevant</td></tr>
<tr><td>30–45 s</td><td>Assigned gamepads and neutral controls</td><td>Unexpected roll or entry</td></tr>
<tr><td>45–60 s</td><td>Selected routine and start options</td><td>The selection or the starting condition is unclear</td></tr>
<tr><td>60–75 s</td><td>Valid and sufficiently recent data required</td><td>Missing a requirement for routine</td></tr>
<tr><td>75–90 s</td><td>Start mechanical state and team confirmation</td><td>There's an unresolved problem</td></tr>
</tbody></table>
<p>The intervals are examples of organization, no official limit or proof that any robot can be fully checked in 90 s. Repeat the list in training and adjust it. Do not compress an essential check to follow the timer.</p>
<p>Confirm data about the sensors and the required functions of the selected routine. Do not tick a room or location that routine does not use only to fill the list. At the same time, an old value does not become valid only because it appears on the screen.</p>
<h3>4. Initialization and mechanisms</h3>
<p>Initialization can command actuators, depending on the code. Prepare the space and conditions before INIT. An interface button should not be treated as action without mechanical effect. The short protocol confirms the prepared result, does not discover heads by complete motion.</p>
<p>The initial status of the position and the selection of the routine must correspond to the physical situation. Do not reset the location to a presumed point or to the wrong part of the field. Mathematical verification and calibration have their own previously performed tests.</p>
<h3>5. What does not become ritual before each game</h3>
<p>Clearing the cache, updating the libraries and reinstalling the application are interventions, not routine check marks for any robot. They can change the status and ask for revision. Use CSE-24 and CSE-31 when there is a problem and a concrete hypothesis.</p>
<p>Similarly, changing the channel or resetting the Wi-Fi must be related to the procedure and the context of the event. Do not change all communication parameters after a single ping value. Keep observations and ask for technical support according to when the problem concerns the environment of the event.</p>
<h3>6. Triage in pit</h3>
<p>The first question is what is no longer working and what has remained accessible. Next is CSE-30–32 for the correct layer. Keep logs before interventions where possible and note the timing of any quick recovery.</p>
<p>If the time is short, a return to the known configuration may be a justified decision, but the report must call it a return. It does not declare the case demonstrated just because the next start succeeds. The initial condition may be missing from the new evidence.</p>
<h3>7. After game</h3>
<ol><li>It records the symptoms and the time approximately, as fresh as they are.</li><li>Keep the logs and identity of the built used.</li><li>Inspect the mechanical effects or the affected cables prior to the next operation.</li><li>Compare the wait with the observation, including what worked.</li><li>Choose a concrete action and confirm evidence.</li></ol>
<p>The result of the match is not a sufficient metric for the quality of the software. A correct sequence can be affected by external conditions, and a favorable result can hide an intermittent defect. Keep the data on the subsystem.</p>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/troubleshooting_wireless_at_events/troubleshooting-wireless-at-events.html">FIRST — Troubleshooting Wireless at an Event</a> Ask for additional evidence to assign radio issues. The team records the facts; the official decisions of the event are not set by the checklist of this lesson.</p>
<h3>Laboratory and evaluation</h3>
<p>Repeat the 90 s control on paper for two situations: a routine that requires location and one that does not use it. It shows what lines are common and what conditions change. Additional file: a new warning appears at 70 s. It explains why the completion of the list does not cancel the problem.</p>
<p><strong>Hardware execution:</strong> Not run routines, initialized mechanisms or certificate preparation of a match. Adaptation and repetition timed on the robot remain to be done.</p>

</section>
<p><strong>Validation limits:</strong> source review and synthetic examples do not certify operation on a physical robot. Device-specific tests, screenshots and version-dependent interface checks remain pending.</p>
$english$ from 7750 for 0) where project_id='ftc-main' and id=2188 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$

<section data-cse-module="CSE-34" data-atlas-language="en">$english$ from 7749 for 0) where project_id='ftc-main' and id=2188 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 1 for 243) where project_id='ftc-main' and id=2188 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2188 and entity_type='node' and field_name='content' and language='en') is distinct from '6ae975a0a5ebef1a922fd85b84babe85' then raise exception 'Content changed: atlas_translations/2188'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999586) is distinct from '154b25004853a2d2633e8ec70d81ccea' then raise exception 'Content changed: atlas_nodes/999586'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $english$


$english$ from 52756 for 6412) where project_id='ftc-main' and id=999586;
update public.atlas_nodes set content=overlay(content placing $english$$english$ from 31721 for 1) where project_id='ftc-main' and id=999586;
update public.atlas_nodes set content=overlay(content placing $english$$english$ from 29996 for 696) where project_id='ftc-main' and id=999586;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999586) is distinct from '3a8e61975f25dcc2d2eb29929ef61360' then raise exception 'Content changed: atlas_nodes/999586'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=3078 and entity_type='node' and field_name='content' and language='en') is distinct from '5b344e0673d3c1421b31176736c1538c' then raise exception 'Content changed: atlas_translations/3078'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$<h2>CSE-01 — From intent to physical output</h2>
<p><strong>Targets.</strong> Follow a command to the motor, separate the information feed and build a test that removes a hypothesis. This extension uses the architecture explained above. <a href="https://ftcprogrammingatlas.com/node/999483">cabling</a>; for communication between modules continue with <a href="https://ftcprogrammingatlas.com/node/999529">LynxModule</a>.</p>
<h3>Where the application ends and hardware control starts</h3>
<p>REV describes in Control Hub an Android board and an expansion Hub component, which connects with engines, servos and sensors. The firmware of this component is distinct from Android OS. <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-firmware">Official explanation REV</a>. From this separation results a diagnostic rule: the functioning of one level does not automatically demonstrate the functioning of the others.</p>
<p>A functional Android does not prove that the OpMode has reached the desired command. A displayed telemetry does not prove that the motor port is correct. An motor that rotates does not prove that the drive track follows it without skating. These are architectural deductions, not interpretations of a certain LED.</p>
<h3>What's going on with motor.setPower(0.5)</h3>
<p>The next route is a <strong>conceptual model</strong>, not the description of each message and execution thread of a SDK version:</p>
<ol><li>Execution gets to instruction in an OpMode.</li><li>The motor variable shall represent the intended device by the name, type and port of the configuration.</li><li>The API receives the request in the context of the configured mode and direction.</li><li>The control layer transmits it to the appropriate hardware interface.</li><li>Electronics applies the output in the requested regime, using the power of the power supply.</li><li>The motor and the mechanism shall be responsible for the load, friction and inertia.</li><li>An encoder can provide an observation on the tree it measures.</li></ol>
<p>The 0.5 value does not guarantee half of the maximum speed measured on the ground, half of the maximum torque or a certain constant voltage. Neither does the motor rotation identify the only position of the output after a transmission that loses movement. The exact implementation analysis requires the source of the used SDK and the motor mode of that program.</p>
<h3>Hypothetical example: two correct commands, a lost intention</h3>
<p>One branch sets the motor to 0.5, and another writes after zero. Reading the first line may suggest a miscommunication defect. It identifies all the places that write the same output. One command owner for each subsystem simplifies the verification; the other components require a state or target.</p>
<p>In the log, "button pressed" checks the entry. "The calculated final command is 0.5" checks another step. If an interlock refuses the move, it reports the reason along with the command. An intermediate value that does not reach the output should not be presented as the effective command of the subsystem.</p>
<h3>Units, report and measured trees</h3>
<table><thead><tr><th>Observation</th><th>Describe</th><th>Don't prove it alone</th></tr></thead><tbody>
<tr><td>Commanded power</td><td>Application to API in the chosen way</td><td>Physical speed</td></tr>
<tr><td>Encoder types</td><td>Number of tree read</td><td>Position after a skating grip</td></tr>
<tr><td>Battery voltage</td><td>Feed observed at a time</td><td>Status of each contact</td></tr>
<tr><td>Telemetry</td><td>Information selected by the program</td><td>Unreported Step</td></tr>
</tbody></table>
<p><strong>Hypothetical example.</strong> With 560 ticks per rotation and 1,120 ticks in one second, the read tree makes two rotations per second, i.e. 120 rpm. With an ideal external reduction 3:1, the output would have 40 rpm. The assumptions are the correct counting convention, the correct ratio and the absence of movement loss. If the encoder data are already expressed at the output of the internal reducer, do not apply the same reducer the second time.</p>
<h3>CSE-01 laboratory: no-moving route</h3>
<p><strong>Inputs and pre-requisites.</strong> The training robot scheme, hardware configuration and subsystem code. The first part is executed on documents, without activating the robot. Any physical inspection is done only in the approved intervention state of the workshop, with the appropriate supported mechanisms.</p>
<ol><li>Select a motor and mark the operator's entry, logical condition, final command, configuration name, port and mechanical output.</li><li>Identify all writes to the command and explain their order. If there are two, specify which produces the final output.</li><li>Draw the energy and information path separately. Note for each arrow what you have and what is still assumed.</li><li>Compare the scheme with physical labels only under approved conditions. Do not change cables under power and do not disconnect devices at random.</li><li>Give the map to a colleague. He must find the same components without the author's explanation and identify a missing observation.</li></ol>
<p><strong>Expected result.</strong> A coherent map and a list of unproven assumptions. <strong>Observed result.</strong> It shall only be completed after the test has been carried out; there is no recorded hardware result for this general example. <strong>Rollback.</strong> Temporary markings which are not part of the inventory shall be removed; any approved physical modification shall be restored and inspected before power supply. The configuration and code shall not be changed in this laboratory.</p>
<p><strong>Glossary.</strong> RC is the application and the computation role of the robot; DS is the operator application. SDK is the software layer used by the program. Firmware designates here the software component of hardware control, separate from Android. A motor driver is the power control electronics; a software driver is a software component. The command owner is the component of the program that decides the final output of the subsystem.</p>
<p><strong>References and version.</strong> English edition based on the Romanian source CSE-01, 15 December 2026. <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/control_system_intro/The-FTC-Control-System.html">FIRST — system architecture</a> and <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-firmware">REV — Control Hub and firmware plates</a>. Conceptual model and hypothetical examples; hardware validation remains open. Additional authentic photographs: MEDIA REQUIRED. Existing text and its resources are preserved.</p></section>
<section data-cse-module="CSE-11" data-atlas-language="en">
<h2>CSE-11 — Firmware vs OS vs Software vs SDK</h2>
<p>I've updated the robot doesn't say what's changed. It can be the I/O control firmware, Android system, Robot Controller app, Driver Station, a Java library or hardware configuration. These components have different roles and versions. The chapter builds a map that helps you choose the intervention and explain why a result has changed even if TeamCode remains the same.</p>
<p><strong>Objectives:</strong> identify the place of execution, the artifact and the verification of each layer; explain the firmware at the microcontroller level; separate SDK from APK and team sources; differentiate upgrade, reinstall and return. Prerequisites: CSE-01 from this lesson, <a href="https://ftcprogrammingatlas.com/node/999493">service and administration of applications</a> and <a href="https://ftcprogrammingatlas.com/node/999530">CSE-10 — start and process</a>. The installed OS remains unknown until a real reading.</p>
<h3>1. Software is a wide category</h3>
<p>Firmware, operating system and applications are all software, but they are managed in different contexts. When someone opposes firmware and software, they usually want to separate the software close to the hardware from the application they develop. For documentation, use the exact name: firmware Lynx, Control Hub OS, RC App, DS App, SDK version and commit TeamCode.</p>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-firmware">REV Updating Firmware</a> explains the existence of the Android plate and the Expansion Hub plate from Control Hub. The latter's firmware is distinct from Android. It does not interpret two version fields as two names for the same update and does not assume that the Expansion Hub external has the Android system of a Control Hub.</p>
<h3>2. Map of components and evidence</h3>
<table><thead><tr><th>Component</th><th>Role</th><th>What you're recording</th><th>Relevant verification</th></tr></thead><tbody>
<tr><td>Bootloader</td><td>Prepare to start or load the image in the context of the platform</td><td>Only identification available by means of supported methods</td><td>Official procedure; no flashing experiments</td></tr>
<tr><td>Firmware Lynx</td><td>Performance on hub I/O controller</td><td>Version for each mode and identity</td><td>Communication and affected hardware functions</td></tr>
<tr><td>Control Hub OS</td><td>The Android environment of Control Hub</td><td>OS version and product</td><td>Initiation, service, network and relevant functions</td></tr>
<tr><td>Driver Hub OS</td><td>Environment of the operator device</td><td>Separate version of DS</td><td>Start, input and communication</td></tr>
<tr><td>RC / DS APK</td><td>FTC applications on those devices</td><td>Version and provenance of each application</td><td>Compatibility, connection, functions</td></tr>
<tr><td>FTC SDK and libraries</td><td>APIs, implementations and resources used by the project</td><td>Release, dependencies and build configuration</td><td>Build and behaviour of used APIs</td></tr>
<tr><td>TeamCode</td><td>Robot-specific logic</td><td>Commit, working condition and built installed</td><td>Robot's OpModes and Probes</td></tr>
<tr><td>XML hardware configuration</td><td>Description of devices and logical names</td><td>Active file and association with robot</td><td>Formatting module/port/name</td></tr>
</tbody></table>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/ftc_sdk/updating/index.html">FIRST Update Components</a> separate firmware, OS and applications in the system inventory. It is not necessary for their version numbers to match: they are different product lines. Check compatibility requirements for the chosen combination, not the numerical similarity of labels.</p>
<h3>3. The firmware seen inside the microcontroller</h3>
<p>A microcontroller runs instructions and uses peripheral hardware such as timers and communication interfaces. In an usual model, the image of the program is stored in non-volatile memory, e.g. flash, and RAM keeps the changing data running. Updating the image changes the program run later; it does not mean editing a Java class in TeamCode.</p>
<p>As a reference to architecture, <a href="https://www.ti.com/lit/ug/slau746a/slau746a.pdf">TI Guide MSP432E4 Bootloader</a> shows a loader and transferring an image to flash. It is an example for that TI family, not identifying the microcontroller exactly mounted in one hub and not the service procedure for REV. Do not transfer addresses, protocols or recovery steps from one product to another.</p>
<p>In a conceptual explanation, the bootloader provides a way to load or start the image, and the main firmware fulfills the functions of the device. The actual organization depends on the product. It does not assume that you can use Android fastboot for Lynx firmware or that a file intended for Expansion Hub can be placed in the OS update field.</p>
<h3>4. OS, drivers and applications</h3>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-operating-system">REV Updating Operating System</a> Document the update of Control Hub OS separate from firmware. The system environment supports the processes, access to devices and services used by applications. If this environment changes, the same APK may encounter a different behavior; compare the versions before assigning everything to the team code.</p>
<p>The term "driver" requires context. It may mean the person who drives the robot, a software driver for access to a device or motor control electronics. Installing an ADB driver on the laptop is not updating the motor firmware. Such a step affects the computer's service path, does not automatically rewrite the hub program.</p>
<p>Do not confuse the Android Studio update on the laptop with the RC update. The IDE and build tools can change the construction mode of the project; the installed application needs to be checked separately. A tool update may require compatibility with the project, without the OS version of the hub having changed.</p>
<h3>5. SDK, TeamCode and APK in Android Studio</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/ftc_sdk/overview/index.html">FIRST SDK overview</a> describe the distribution with Android Studio project, applications, Javadoc and resources. SDK is not just a list of methods and no firmware. The project uses libraries and build configuration to produce the installable application.</p>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/ftc_sdk/updating/rc_app/Updating-the-RC-App.html">FIRST Update the RC App</a> explains the essential distinction for Android Studio: TeamCode is compiled in the RC application built from the project. Its replacement with the standard RC distributed separately can remove the team code from the installed application. For that workflow, update the project with the right release and rebuild the application itself, as instructed by FIRST.</p>
<p>This is a distinction on the update <strong>RC App</strong>, not a general ban on using Hardware Client for OS or firmware. Blocks and OnBot Java have another code organization and other update instructions. Ask first which programming environment is used and which component is to be replaced.</p>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-updating-software/tech-tip-updating-software.html">FIRST Update and Exploring Your Robot Controller Software</a> warns against processing an isolated edition of the manifest as a complete update SDK. The integration of a release may include tools, dependencies and other files. Keeps upstream changes and own identifiable changes in Git.</p>
<h3>6. XML configuration is not the mechanism program</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/configuring/getting_started/getting-started.html">FIRST Creating a Configuration</a> shows the role of the RC configuration file: description of the connected hardware. In the context of FTC, the XML configuration links modules, ports, types and logical names. The code requires the device by name, but the file does not implement the standalone strategy or mechanism controller.</p>
<p>Factual example: code requires <code>lift</code>and the active configuration calls the port <code>arm</code>. An OS update is not only justified by this inconsistency. It checks motor identity and mapping, then corrects the relevant layer. Conversely, a valid configuration does not prove the compatibility of a new library version.</p>
<p>Do not publish a complete XML as a universal solution for any robot. The configuration belongs to the actual wiring and devices. Keep the used copy in the sample and indicate the active file; the existence of an old archive does not prove that that configuration was loaded when the error occurred.</p>
<h3>7. Vocabulary for interventions</h3>
<table><thead><tr><th>Term</th><th>Practically understood</th><th>What you check before</th></tr></thead><tbody>
<tr><td>Update/upgrade</td><td>Switch to a chosen version, usually newer</td><td>Target, compatibility and release notes</td></tr>
<tr><td>Downgrade</td><td>Switch to an older version</td><td>If the product supports that path and the data remains compatible</td></tr>
<tr><td>Reinstall</td><td>Reinstalling the application</td><td>APK and impact on data</td></tr>
<tr><td>Flash/Reflash</td><td>Writing an image in memory of the target</td><td>Product and exact image, official procedure</td></tr>
<tr><td>Rollback</td><td>Return to documented configuration</td><td>Coverage of all changed components</td></tr>
<tr><td>Recovery</td><td>Recovery of operation through an appropriate procedure</td><td>Device status and success criteria</td></tr>
<tr><td>Reset/cleaning</td><td>Type-dependent extension operation</td><td>Wi-Fi reset, factory reset, cache and app date must be separated</td></tr>
</tbody></table>
<p>Words can be used differently in interfaces; report exact operation and affected data. It does not assume that rollback means just checking out a commit. If you have changed OS or hardware configuration, the old source alone does not restore the previous set. Detailed update/recovery and backup procedures continue in CSE-14 and CSE-15.</p>
<h3>8. Version matrix and controlled experiment</h3>
<p>It saves the product, modules, OS, firmware, RC, DS, SDK, libraries, commit and active configuration. It adds the origin of each value: reading from device, build file or report. To unknown does not complete the number of the download page. The availability of a version does not prove its installation.</p>
<p>Factual example: between samples A and B only the firmware of a module is changed under documented conditions. The observed difference is associated with that intervention, but requires repeatability and verification of the conditions. If the battery or charge is changed, the experiment no longer isolates only the firmware. If you update the whole, you can validate the new combination without claiming that you have identified the contribution of each component.</p>
<p><a href="https://docs.revrobotics.com/rev-hardware-client/duo/control-hub/update">REV Updating to Control Hub</a> document separate categories of update. Before application, identify the concrete selection, power supply and backup method. The tool completion message must be followed by the verification of the installed version and the relevant functions. Do not promise identical times or return available for any version.</p>
<h3>Passive laboratory — choose the correct layer</h3>
<p><strong>Entry:</strong> four fictitious files. A: build new on the laptop, old RC on the hub. B: mapping requires other name than code. C: after replacing standard RC missing OpMode previously built in Android Studio. D: TeamCode identical, but OS and firmware were changed together. Do not run updates to play the cases.</p>
<ol><li>Mark the last confirmed step and two subsequent checks.</li><li>Indicate which artifact to identify and what backup would matter.</li><li>Writes the conclusion and what remains unknown.</li><li>Define the expected result and a sustained return.</li></ol>
<p><strong>Note:</strong> Requesting confirmation of installation, B requires configuration verification, C requires identification of the APK and its own project, D allows the description of combinations without assigning the effect of a single change. <strong>Observed result:</strong> Not performed. Unexecuted lab on hardware. <strong>Rollback:</strong> The analysis does not alter anything; in a real intervention, do not downgrade or restore without the supported path and checked children.</p>


<p><strong>Glossary:</strong> firmware — hardware control component software; OS — system environment; SDK — tools, APIs and development resources; APK — installable application; TeamCode — robot logic sources; driver — context dependent term; XML configuration — hardware description; baseline — documented combination with known behavior.</p>

</section>
<section data-cse-module="CSE-29" data-atlas-language="en">
<h2>CSE-29 — LED status catalog: product, version and sequence</h2>
<p>A color without the identity of the LED and the moment of observation is an incomplete description. The catalogue here covers the documented landmarks for Control Hub, Expansion Hub, Driver Hub and Servo Hub. A fully validated visual encyclopedia is not declared for all existing products and versions.</p>
<p><strong>Objective:</strong> passing from ‘light is blue' to an observation that another colleague can interpret: product, LED, color, continuous/intermittent, sequence, context and version. <a href="https://ftcprogrammingatlas.com/node/999490">CSE-30</a>, without choosing a remedy only by color.</p>
<h3>1. Conditions of the DUO table</h3>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/led-blink-codes">REV — LED status Blink Codes</a> conditions the RC 6.0+ Control Hub table and the current OS of the guide; for RC 5.5 or older it sends to the Expansion Hub model. The EH section is for firmware 1.7.0+. The Hub Driver counts the LED A, B or battery.</p>
<table><thead><tr><th>Device / LED</th><th>Observation</th><th>Documented review</th></tr></thead><tbody>
<tr><td>CH</td><td>Continuous blue</td><td>Initialisation or expected communication, after context</td></tr>
<tr><td>CH</td><td>Continued green</td><td>Active communication with Android platform</td></tr>
<tr><td>CH / EH</td><td>intermittent blue</td><td>Timeout keep-alive</td></tr>
<tr><td>CH / EH</td><td>Intermittent orange</td><td>Low power supply; can only include USB power</td></tr>
<tr><td>CH, band procedure</td><td>Magnetic / intermittent yellow</td><td>Transfer to 5 GHz / 2.4 GHz</td></tr>
<tr><td>EH</td><td>Continuous blue</td><td>Initialisation/expectation RC</td></tr>
<tr><td>EH</td><td>Green with blue flashes</td><td>Communication; number of flashes indicates address</td></tr>
<tr><td>DH, LED A</td><td>Flashing white</td><td>Boot OS</td></tr>
<tr><td>DH, LED B</td><td>Continued green</td><td>Device switched on</td></tr>
<tr><td>DH, battery</td><td>Intermittent/continuous red</td><td>Loading/loading completed</td></tr>
</tbody></table>
<p>This is an indicative summary of the source conditioned by the version. Page includes thresholds and images for exact verification. It does not transform a power indication into a precise voltage measurement. It does not attribute the same significance to all red LEDs.</p>
<h3>2. Blue Control Hub Asks Context</h3>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/control-hub-troubleshooting">REV — Control Hub Disordersshooting</a> explains the continuous blue as a lack of RC-I/O communication and warns that it does not identify the cause alone. The general table also uses formulas about waiting for the communication to boot/in operation. Keeps the formulation and context of the source consulted; does not automatically turn it into a Wi-Fi verdict.</p>
<p>A photo immediately after power supply and the same persistent color after start are not equivalent situations. Note the observed duration, which has remained accessible and the log events. If the version cannot be identified, mark the match with the table as conditioned.</p>
<h3>3. Hub Servo: Main LED</h3>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub/servo-hub-status-led-patterns">REV — Hub Server Status LED Patterns</a> declare applicability to firmware 24.0.0+. The summary follows the open page, not older search fragments.</p>
<table><thead><tr><th>Model observed</th><th>Main LED Mirror</th></tr></thead><tbody>
<tr><td>Intermittent magenta</td><td>Powered without controller/RHC</td></tr>
<tr><td>Cyan continues</td><td>Connected to RHC</td></tr>
<tr><td>Green with blue flashes</td><td>Connected to controller; address flashes</td></tr>
<tr><td>Orange/Cyan</td><td>Low blood pressure</td></tr>
<tr><td>Orange/yellow</td><td>Fault CAN</td></tr>
<tr><td>Orange/magenta</td><td>Surplus</td></tr>
</tbody></table>
<p>The source notes that faults are not reported in logs by RS485. Absence of a message does not cancel a valid LED observation. Conversely, without identification of transport and firmware does not assume that you have the same visibility as in RHC or in a CAN example.</p>
<h3>4. Hub Servo: Channel LED</h3>
<table><thead><tr><th>Model</th><th>Positional Channel/CR</th></tr></thead><tbody>
<tr><td>Amber continues</td><td>Center / neutral</td></tr>
<tr><td>Intermittent/continuous green</td><td>To maximum / maximum order</td></tr>
<tr><td>Intermittent/continuous red</td><td>Minimum/minimum order</td></tr>
<tr><td>Amber intermittent</td><td>Channel disabled, without PWM</td></tr>
<tr><td>Amber fast</td><td>Fault; requires separation of causes</td></tr>
</tbody></table>
<p>For the CR, the interpretation concerns rotation command, not a confirmed angle. For both modes, the table describes the condition of the channel and signal. It is not an encoder of the mechanism. CSE-27 and CSE-28 explain why the power, signal and motion should be evaluated separately.</p>
<h3>5. How to record a sequence</h3>
<p>First note the product and the physical LED. Describe the color order, if there is continuous background and how many pulses appear in a cycle. For a model with address flashes, count several cycles. If the observation is interrupted, keep the number unknown instead of guessing.</p>
<p>A short clip can keep the rhythm better than a photo. Exposure, white balance and compression can change the appearance of the color. It also keeps the description of the observer, environmental light and the time frame. It does not generate an image as if it were a real capture of a tested device.</p>
<h3>6. The same symptoms, different checks</h3>
<p>Factual file A: a continuous red LED on the Hub Driver during charging. His identification as a battery LED changes the interpretation of a Servo Hub channel. File B: a Servo Hub has green, but a channel blinks amber fast. The state of the main communication and the fault of the channel can be observed simultaneously.</p>
<p>Do not compress these remarks in the hub is green, so everything is fine. Identify the level at which the problem appears. A good table does not replace the power scheme, configuration or logs; it helps you choose the next check.</p>
<h3>7. What remains for the complete catalogue</h3>
<p>We do not import ION codes, Axon programmers or other reviews as if they were universal. The roadmap label Complete LED Status Encyclopedia is the coverage objective; this stage publicizes the documented core and its limits.</p>
<p>Updating a producer page may modify formulations or tables. Keep the consultation date and check the page before an intervention. A contradiction between an indexed fragment and the current page must be documented, without the convenient choice of the color that supports the initial hypothesis.</p>
<h3>Laboratory and evaluation</h3>
<p>Complete a file for files A and B, then for a Blue Hub Control with unknown version. Write: fact, possible table, missing condition, next check. Do not perform resets just to produce color from a manual.</p>
<p><strong>Hardware execution:</strong> Not performed. No actual LEDs have been observed or photographed in this lot. The tables are summary of the documentation and the original materials are accessible through links.</p>

</section>
<p><strong>Validation limits:</strong> source review and synthetic examples do not certify operation on a physical robot. Device-specific tests, screenshots and version-dependent interface checks remain pending.</p>
$english$ from 13056 for 0) where project_id='ftc-main' and id=3078 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$

<section data-cse-module="CSE-01" data-atlas-language="en">$english$ from 13055 for 0) where project_id='ftc-main' and id=3078 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 1 for 243) where project_id='ftc-main' and id=3078 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=3078 and entity_type='node' and field_name='content' and language='en') is distinct from '4fb9a3fa39a12a6be9d19e1228e1fd2b' then raise exception 'Content changed: atlas_translations/3078'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999469) is distinct from '0fe456ddfa25e1c469ab2227383bb5c6' then raise exception 'Content changed: atlas_nodes/999469'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $english$$english$ from 52298 for 441) where project_id='ftc-main' and id=999469;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999469) is distinct from '60e53461cd6d1a0f60bcdbaeb1e37c65' then raise exception 'Content changed: atlas_nodes/999469'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=837 and entity_type='node' and field_name='content' and language='en') is distinct from '06c7ad11727b73d76125b674b8d5a5df' then raise exception 'Content changed: atlas_translations/837'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$
<section data-cse-module="CSE-08" data-atlas-language="en">
<h2>CSE-08 — Developer Options, USB debugging and ADB authorization</h2>
<p>In a troubleshooting, the question "sees the robot laptop?" hides several checks. The terminal must find the tool, the computer must detect the device, the connection must allow communication, and the order must be addressed to the correct target. Then you barely investigate the application. If you mix the steps, you can manage to modify TeamCode for a path error or reinstall RC for a missing authorization.</p>
<p>This chapter deepens the connection in the lesson, with emphasis on observation and collection of evidence. It does not install APKs and does not start OpModes. <strong>Control Hub OS version is unknown for working device</strong>; does not declare a universal default for Developer Options or USB debugging. Menu captures and physical verification remain to be completed. For the local interface return to <a href="https://ftcprogrammingatlas.com/node/999493">CSE-06 and CSE-07</a>.</p>
<h3>1. What does each component do</h3>
<p><a href="https://developer.android.com/tools/adb">Android ADB Documentation</a> describes three components: the client who receives the command on the computer, the server on the computer that manages the communication and the adbd daemon on Android. Android Studio uses this ecosystem, but a terminal can use another copy of the executable. It identifies the actual tool before concluding that the IDE and the terminal sees the same status.</p>
<p>Separate and name: Developer Options is a family of Android settings; USB debugging allows the USB debugging path; authorization approves computer access when the mechanism asks for it; app debugging investigates the RC process. There are not four names for the same button. A hub can appear in the list before the application wants to be ready.</p>
<h3>2. Platform-Tools: Start with executable</h3>
<p><a href="https://developer.android.com/tools/releases/platform-tools">Android SDK Platform-Tools</a> includes ADB and can be managed by SDK Manager or downloaded separately from Google. For a station with Android Studio, first identify the SDK copy used by IDE. Note the path and result of the release order. Do not download a random executable from a forum just because it has the same name.</p>
<p>The following examples assume that you have extracted or identified the Platform-Tools folder on the demonstration path. Replace the path with the real one. Do not copy prompt symbols such as "$- or "-&gt;- at the beginning of the order. Examples are not obtained on a robot.</p>
<p><strong>Windows CMD</strong>, with a demonstration folder:</p>
<pre><code>cd /d "C:\Android\platform-tools"
adb.exe version
adb.exe devices -l</code></pre>
<p><strong>Windows PowerShell</strong>the same demonstration folder:</p>
<pre><code>Set-Location "C:\Android\platform-tools"
.\adb.exe version
.\adb.exe devices -l</code></pre>
<p><strong>macOS/Linux</strong>: Opens the terminal in the real Platform-Tools folder and uses:</p>
<pre><code>./adb version
./adb devices -l</code></pre>
<p>The prefix .. / . . . indicates the executable of the current directory. If the message says that the executable is not found, check the folder and name before reaching the hub. When you choose later to configure PATH, record the change; it is not necessary for the first test with an explicit path.</p>
<h3>3. Preparing the USB connection</h3>
<p>Ensures the robot and stops the operation of the mechanisms. Control Hub must have normal power and data cable to the laptop. <a href="https://docs.revrobotics.com/rev-hardware-client/gs/troubleshooting">REV Troubleshooting</a> Asks USB-C for this connection, not Mini-USB. Does not interpret LED lighting as evidence that cable transmits data.</p>
<p>Record the laptop port, cable and any intermediate adapter. Start with a simple connection and a known-good cable. Adding a dock or changing the adapter introduces another variable. When nothing appears, the first investigation must distinguish power, physical detection and software access.</p>
<p><a href="https://developer.android.com/studio/run/device">Android Run apps on a hardware device</a> describe and prepare the computer: on Windows appropriate ADB drivers may be required; on Linux it counts the permissions and access rules. A computer permission error is not equivalent to the refusal of Android authorization. It does not apply instructions for a phone from another manufacturer without checking the product and source.</p>
<h3>4. Build Number and USB Debugging: Conditional Procedure</h3>
<p><a href="https://developer.android.com/studio/debug/dev-options">Android Developer Options Guide</a> document activation by pressing the Build Number seven times when the menu is hidden. Location differs between products and versions. This is generic Android procedure, not proof that a new Control Hub requires this step. If debugging already works, do not switch settings as ritual.</p>
<ol><li>Identify the product and version, if you can, without changing anything.</li><li>Note whether Developer Options exists and whether USB debugging status can be read. Note the actual location, not one assumed from a phone tutorial.</li><li>If the necessary access is missing, check the manufacturer's procedure and use the generic method only where it applies.</li><li>Before activation, note the initial status and the reason. After changing check the link; do not change other options simultaneously.</li><li>If the interface does not match the documentation, keep the unknown and return to diagnosis by the methods supported.</li></ol>
<p>A valid screenshot for the manual must indicate the model, OS observed and date. A generic Google menu does not prove the availability of all options on the hub. <strong>MEDIA REQUIRED / DEVICE VALIDATION PENDING</strong>.</p>
<h3>5. Computer authorization</h3>
<p>Android documents an RSA key acceptance dialog for USB troubleshooting access on devices using that mechanism. Checks if the dialog appears and only approves the service computer you identify. We do not promise the same dialog on each connection or for any Control Hub configuration. If it does not, record the result instead of inventing an executed step.</p>
<p>In a workshop, the name of the laptop is not enough for a repeatable procedure: note the station, the ADB copy and the observed target. Revocation of permissions may interrupt service access and request re-authorisation; it is not the first step for an empty list. It does not delete keys and does not reset the system just to force the appearance of a window.</p>
<h3>6. Read status before next command</h3>
<table><thead><tr><th>Result</th><th>Interpretation for investigation</th><th>Next check</th></tr></thead><tbody>
<tr><td>Executable not found</td><td>The command didn't make it to ADB.</td><td>Platform-Tools path and shell syntax.</td></tr>
<tr><td>Only header, no targets</td><td>You don't have a target listed in that evidence.</td><td>Power, data cable, USB-C and computer detection.</td></tr>
<tr><td>Unused</td><td>Access requires an investigation of the authorization.</td><td>Local screen and computer approval, where applicable.</td></tr>
<tr><td>offline</td><td>ADB does not communicate normally with the target.</td><td>The transport and condition of the device; then repeat the list.</td></tr>
<tr><td>device</td><td>ADB transport is available; does not certify full boot or RC.</td><td>The identity of the target and the specific proof of the desired function.</td></tr>
<tr><td>Multiple rows</td><td>There are more transports or devices.</td><td>explicitly select the correct identifier.</td></tr>
</tbody></table>
<p>Use the detailed list and record the identifier. In the following examples, <code>SERIAL</code> is a placeholder to replace with the actual identifier, without angle brackets. In CMD, use <code>adb.exe</code>In PowerShell <code>.\adb.exe</code>and in the Platform-Tools folder on macOS/Linux <code>./adb</code>.</p>
<pre><code>adb.exe -s SERIAL get-state</code></pre>
<p>The command checks the state of the selected transport; does not test engines, hardware configuration or DS pair. If you have the same hub connected via USB and network, explain in the chosen transport file. Two rows does not necessarily mean two physical robots. Do not use the first identifier in the list just because it appears above.</p>
<h3>7. Wireless ADB specific FTC</h3>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/android-studio-using-wireless-adb">REV Wireless ADB</a> Document Control Hub configuration for port 5555. <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/managing_control_hub/Managing-a-Control-Hub.html">FIRST Managing a Control Hub</a> describe the connection from the hub network. Follow the FTC method from the previous section of the lesson, checking the network and target.</p>
<p>Do not confuse this stream with the modern Android code or QR pair. Do not activate network services and do not run commands that change transport just because they appear in a phone tutorial. For troubleshooting access, USB is a separate useful way; for robot performance, the success of an ADB session does not measure the latency of DS commands.</p>
<h3>8. Collection of evidence: Logcat and bug report</h3>
<p><a href="https://developer.android.com/tools/logcat">Logcat</a> allows you to read Android messages. The CMD example below requires a snapshot of the available buffers and saves it on the computer. Uses a new name for each sample: redirecting "&gt;" can overwrite an existing file. Check before the current destination and the available space.</p>
<pre><code>adb.exe -s SERIAL logcat -b all -d -v threadtime &gt; cse08-proba01-logcat.txt</code></pre>
<p>Availability of options and access to buffers depends on the device. If you receive an error, keep the message and consult the target's help, without seeking root access. Snapshot contains only what is available; a file without exception does not show that there was a crash. Do not empty the buffers before keeping the evidence.</p>
<p><a href="https://developer.android.com/studio/debug/bug-report">Android Capture and read bug reports</a> Describe the extended log report and other diagnostic data. With a selected target you can request:</p>
<pre><code>adb.exe -s SERIAL bugreport</code></pre>
<p>Without an explicit destination, the documentation indicates the local rescue in the current directory. Checks the output of the tool and the resulting file; the generation does not have a guaranteed time in this guide. Do not request the report during the robot operation. The collection is diagnostic, not remedy, and may include data that should not be published in full.</p>
<p>Keep the private original and a copy written for documentation. Note the event range, device time, transport, tool version and actions made. A large file without context can be more difficult to use than a relevant extract with clear source. <a href="https://ftcprogrammingatlas.com/node/999530">RobotLog &amp; Match Diagnostics</a>.</p>
<h3>9. Options that change the experiment</h3>
<p>Don't keep activities, the limitations of the background processes and waiting for a debugger are development controls, not an FTC acceleration recipe. They can change the life cycle or start the application. Do not modify the GPU parameters, network or security to repair everything. A good experiment has a hypothesis, a single change and a check of the effect.</p>
<p>Rebooting the ADB server on the computer may also affect other development sessions. If it is justified by diagnosis, it records the effect on colleagues and connected apps; do not confuse it with Android rebooting. Do not offer as an implicit step the installation, uninstallation, clear date, root or flashing for a simple access error.</p>
<h3>10. Passive laboratory: locate faulty stage</h3>
<p><strong>Entry:</strong> four fictitious transcripts, without connecting a robot. A: PowerShell says ab is not recognized. B: the executable runs, the list contains unuthhorized. C: list shows device, but RC does not remain open. D: two targets are listed, and the saved log belongs to another than the investigated robot.</p>
<ol><li>Indicates the last step demonstrated for each file.</li><li>Write a following check that does not delete data and does not install applications.</li><li>Marks the conclusion that it would exceed the evidence available.</li><li>Not performed. Complete the expected result, the observed result or "unexecuted" and return.</li></ol>
<p><strong>Note:</strong> Require the resolution of the path/syntax; B requires the investigation of authorisation; C separates ADB access from RC status; D requires explicit selection and identification. <strong>Observed result:</strong> Not performed. Unexecuted lab on hardware. <strong>Rollback:</strong> there are no modified settings in the passive analysis; for a subsequent physical test restores only the documented changes and checks the affected service functions.</p>


<p>When teaching, note the tool, the target, the status, the connection method, the files produced and what you have changed. "ADB works by USB; unverified RC and DS is a precise result. "Repaired robot requires additional application, hardware and operation checks. Keep the OS version as unknown until you have a real source for it.</p>
<p><strong>Glossary:</strong> client — tool sending the request; ADB server — computer component; abd — Android component; transport — communication path; authorisation — approval of access to the applicable mechanism; snapshot — collection at the time of request; bug report — extended diagnostic report.</p>

</section>
<section data-cse-module="CSE-21" data-atlas-language="en">
<h2>CSE-21 — Android Debug Bridge: service computer and USB connection</h2>
<p>Before investigating the robot application, you need to know which tool the computer runs and which target the command sends. A message command is not recognized and an offline listed device are problems in different stages. The chapter develops the service station part; CSE-08 above remains the benchmark for Developer Options and device conditioned procedures.</p>
<p><strong>Objectives:</strong> identify the ADB package and executable, verify the resolution of the name in the shell, prepare PATH without losing the existing configuration, choose USB transport and document the authorization. <strong>Stage limit:</strong> The documented core of the roadmap theme, not the certification of a complete hardware lab. Unspecified OS Control Hub version remains unknown.</p>
<h3>1. The three components and two conceptual computers</h3>
<p><a href="https://developer.android.com/tools/adb">Android — ADB</a> describes the client and server running on the computer, i.e. the adbd daemon on Android. The local server manages the communication, and the client sends the requests. The usual local port 5037 of the ADB server is not the port of the HTTP console of the robot.</p>
<p>When you say I restarted ADB , specify the component. Rebooting the server on the laptop is not Android reboot and is not the restart of the RC application. A local server boot error is investigated on the station; it does not automatically justify changing the TeamCode code. For good and endpoint property, see <a href="https://ftcprogrammingatlas.com/node/999530">CSE-19</a>.</p>
<h3>2. Installation and provenance of the package</h3>
<p><a href="https://developer.android.com/tools/releases/platform-tools">SDK Platform Tools</a> is the package that includes ADB. Google recommends management through SDK Manager for Android development and offers separate archives for Windows, macOS and Linux. On a station with Android Studio, first identify the SDK used by IDE and Android SDK Platform-Tools component before adding a new copy.</p>
<ol><li>Choose the official source and package of the station operating system.</li><li>Install the component via the SDK manager or extract the complete archive into a known directory.</li><li>Identify the executable in the platform-tools; do not move ab.exe isolated from the package.</li><li>Run the version through the explicit path and record the result.</li></ol>
<p>Google page includes reviews and distribution channels. The appearance of a Canary build in the list does not turn it into a stable build tested on the robot. Note the version observed on the station, not the number you first saw in the release notes. The Platform-Tools package is not the same component with Android SDK Build-Tools, Android platform or hub firmware.</p>
<p><a href="https://developer.android.com/tools">Android — Command-line tools</a> organize tools on SDK packages. Use this map when another colleague says only I installed SDK: for ADB, the concrete question is whether there is the Platform-Tools component and where the copy is used.</p>
<h3>3. First explicit path, then short name</h3>
<p>The following paths are demonstrative and need to be replaced. They do not include copyable prompts. The space in the folder name is intended: it shows why the path of the executable should be kept as one argument.</p>
<p><strong>CMD:</strong></p>
<pre><code class="language-batch">"C:\FTC Tools\platform-tools\adb.exe" version
"C:\FTC Tools\platform-tools\adb.exe" devices -l
</code></pre>
<p><strong>PowerShell:</strong></p>
<pre><code class="language-powershell">$AdbPath = "C:\FTC Tools\platform-tools\adb.exe"
&amp; $AdbPath version
&amp; $AdbPath devices -l
</code></pre>
<p><a href="https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_operators">Microsoft — about_Operators</a> explain the caller <code>&amp;</code>. In PowerShell, a path between the strings is a string; the operator invokes it. Arguments such as version are written separately, not inside the string with the executable name. No Invoke-Expression is required for this example.</p>
<p>In macOS/Linux you use the executable of the right package, for example <code>./adb version</code> The change of the shell does not change the purpose of the ADB command, but changes the rules by which you reach the executable.</p>
<h3>4. Current Director and Shell Differences</h3>
<p><a href="https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_command_precedence">Microsoft — Command Prev</a> document the use of an explicit path or prefix <code>.\</code> for the executable of the current directory in PowerShell. When the name does not include a path, aliases, functions and cmdlets may intervene before executables.</p>
<p>CMD has other rules. <a href="https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/cd">Command cd</a> document the /d parameter to change the unit and the directory. If you were on another disk, simply assuming that you are in the desired folder can ruin the first check. Read the actual location before you conclude that the package is missing.</p>
<p>Do not copy into the terminal strings such as PS&gt; or C:\&gt; from a capture. They can describe the prompt, not the instruction. For a syntax error, keep the exact command and shell name; photo of a window without the inserted text can even miss the relevant difference.</p>
<h3>5. PATH: solving the name without reinstalling</h3>
<p>PATH is the directory list used to search for executables. Entry for ADB is the platform-tools directory, not the path completed in abb.exe. <a href="https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/path">Microsoft — path</a> explains the order of the CMD search and keeping existing entries. An explicit way around this search for the chosen executable.</p>
<p>For a persistent configuration, record the initial list, add the confirmed directory to the user's environment variables and check in a new terminal. Keep the other entries; do not replace the entire list with the Android folder. No need to change global PATH for the first test.</p>
<p>Optional example, only for the current CMD session, with a return to the value saved at the same session:</p>
<pre><code class="language-batch">set "FTC_ADB_OLD_PATH=%PATH%"
set "PATH=C:\FTC Tools\platform-tools;%PATH%"
where.exe adb.exe
adb.exe version
set "PATH=%FTC_ADB_OLD_PATH%"
set "FTC_ADB_OLD_PATH="
</code></pre>
<p>The example assumes that the directory exists and that the name of the temporary variable is not already used. Do not change the register. If you close the terminal, the temporary variable is not a persistent backup. For a diagnosis that requires a certain copy, continue to use the explicit path and check the result.</p>
<h3>6. More ADB and Android Studio copies</h3>
<p><a href="https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/where">where.exe</a> search the current directory and PATH. In PowerShell, <code>Get-Command adb -All</code> helps to observe visible commands, and the full name where.exe avoids the alias where for Where-Object. Compares the result with the SDK configured in the IDE.</p>
<p>Do not assume that the built-in terminal automatically uses the desired copy only because it is in Android Studio. It runs a shell, with its environment. Two paths found do not prove only two active servers; there are two executables available. Note separately the client's path, version and observed server status.</p>
<p>A compatibility problem between children is not solved by deleting all SDKs. Choose the documented copy, save the proof and repeat the check. If the IDE and the terminal report differently, the first task is to demonstrate which copy each uses.</p>
<h3>7. USB connection and authorization</h3>
<p><a href="https://developer.android.com/studio/run/device">Android — Run apps on a hardware device</a> Separate computer detection device preparation: USB debugging where it applies, Windows driver where it is needed and permissions/configuration on Linux. These steps are not replaced by PATH. An executable found correctly may still have zero targets.</p>
<p>For Control Hub, the guide <a href="https://docs.revrobotics.com/duo-control/menu/control-hub-gs/connect-to-the-control-hub-robot-control-console">REV — Connect to the Robot Controller Console</a> shows normal power supply and USB-C connection to the computer. Invents data cable, port and adapters. The I/O mini-USB service is not the Android USB-C path from this procedure.</p>
<p><a href="https://developer.android.com/studio/debug/dev-options">Developer Options</a> is the generic guide for Android settings. CSE-08 already explains menu variation and conditional authorization. We do not declare USB debugging disabled from the factory and do not ask for its reactivation if access works. Where the RSA dialog appears, only approves the identified station; the absence of the dialogue is not a step that you can imagine.</p>
<h3>8. Minimum catalogue: command, result, limit</h3>
<p><a href="https://android.googlesource.com/platform/packages/modules/adb/+/refs/heads/main/docs/user/adb.1.md">ADB manual from AOSP</a> describe version, devices, serial selection and get-state. In the table, ab is the name already solved; replace it with the proper shape of the shell and your path. SERIAL is marking to be replaced with the read identifier, without angle brackets.</p>
<table><thead><tr><th>Command</th><th>What do you see?</th><th>What they don't show</th></tr></thead><tbody>
<tr><td>ab version</td><td>client's version invoked</td><td>Android version or APK installed</td></tr>
<tr><td>adb help</td><td>client orders and options</td><td>Support for all functions on any device</td></tr>
<tr><td>adb devices -l</td><td>Listed transports and their descriptions</td><td>Safe number of physical robots</td></tr>
<tr><td>ab -s SERIAL get-state</td><td>State of transport selected</td><td>Operation of RC, DS or mechanisms</td></tr>
</tbody></table>
<p>Android documents that the device status does not guarantee the completion of the boot; offline requests the investigation of the communication. A list without targets is interpreted in the context of that test. If there are more transports, choose the target explicitly and check the identity before the following commands.</p>
<h3>9. Recovery of the local server</h3>
<p>The ADB manual provides start-server and kill-server. They look at the server on the development computer, in the usual local configuration. Its shutdown can also affect the sessions of other clients on the same station. Do not use the sequence at the beginning of each order as a ritual and do not call it a robot reboot.</p>
<p>If the server does not respond, keep the message, path and version, then document the reason for restarting. Repeat the list after recovery and re-select the required target. Do not simultaneously change the cable, driver and executable if you want to find out what solved the problem.</p>
<h3>Passive laboratory — identify stage</h3>
<ol><li><strong>Functional explicit path, short name not found:</strong> investigate the name and PATH resolution, not the APK.</li><li><strong>version responds, devices do not list targets:</strong> check the USB path and computer/device preparation.</li><li><strong>Unauthorized target:</strong> investigate the applicable authorisation, without deletions or automatic resets.</li><li><strong>Two shipments, command is ambiguous:</strong> identify the target and use the explicit selection.</li></ol>
<p><strong>Expected result:</strong> for each case, write the observation, verification and limitation of the conclusion. <strong>Execution at this stage:</strong> documented examples; no ADB, CMD or PowerShell commands were run on devices. <strong>Rollback:</strong> The passive exercise does not change systems; the temporary example PATH includes restoring the saved value.</p>
</section>
<p><strong>Validation limits:</strong> source review and synthetic examples do not certify operation on a physical robot. Device-specific tests, screenshots and version-dependent interface checks remain pending.</p>
$english$ from 22376 for 0) where project_id='ftc-main' and id=837 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 1 for 243) where project_id='ftc-main' and id=837 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=837 and entity_type='node' and field_name='content' and language='en') is distinct from '82b6b5389bb504baf2163e53c0ee3c98' then raise exception 'Content changed: atlas_translations/837'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1048 and entity_type='node' and field_name='content' and language='en') is distinct from 'd9e338a0a82557b4e6df69b7018b8663' then raise exception 'Content changed: atlas_translations/1048'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$<h2>CSE-27 — Servo firmware and internal control</h2>
<p>The command in Java, the electrical signal and the position of the mechanism are different things. Among them is the configuration of the controller, the firmware of the actuator, the power supply and assembly. The chapter explains this link to avoid the adjustments made in the wrong layer.</p>
<p><strong>Objectives:</strong> separate width pulses of frequency, positional mode of CR, command of feedback and software limits of mechanical stops. <a href="https://ftcprogrammingatlas.com/node/999511">CSE-25–26</a> treat Axon programmers and operations. The general principles here do not certify the internal parameters of all servos.</p>
<h3>1. Command chain</h3>
<table><thead><tr><th>Layer</th><th>Example</th><th>Question</th></tr></thead><tbody>
<tr><td>Application</td><td>Standard position or CR command</td><td>What did you ask for?</td></tr>
<tr><td>Controller</td><td>Signal to actuator</td><td>What signal happened?</td></tr>
<tr><td>Firmware</td><td>Signal interpretation and protection</td><td>What does entering in that way mean?</td></tr>
<tr><td>Mechanical</td><td>Ax, horn, transmission and load</td><td>What move did you get?</td></tr>
<tr><td>Feedback</td><td>Position measurement, where it exists</td><td>What did you actually notice?</td></tr>
</tbody></table>
<p>If a mechanical end does not match the commands, do not start by assuming an error in the last Java line. Identify the mapping and settings of all relevant layers. An internal change of limits can change the response without changing the robot code.</p>
<h3>2. Pulse width, period and duty cycle</h3>
<p>In a pulse control signal, pulse width is pulse duration, period is the interval between beginnings, and duty cycle is the ratio between duration and period. Two signals with the same pulse width may have duty cycle different if period differs. Do not treat these sizes as synonyms.</p>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/srs-programmer/switching-operating-modes">REV — Switching Operating Modes</a> document for SRS a concrete example of pulse-to-angle mapping and a direction-to-speed mapping in the CR. It shows why it matters; the intervals of that product do not automatically transfer to another servo.</p>
<p>A fictitious mathematical example: 1500 μs over a period of 20000 μs means 7.5% and over a period of 10000 μs means 15%. This calculation does not declare both frequencies accepted by an actuator. Compatibility is verified in the model documentation, not in the accuracy of the arithmetic ratio.</p>
<h3>3. Positioning mode</h3>
<p><a href="https://docs.revrobotics.com/duo-control/hello-robot-java/part-1/programming-servos">REV — Programming Servos</a> Describes the positional servo as an actuator that tracks a target and tries to maintain it. Firmware interprets the command in relation to the internal configuration. 0 and 1 of the code are not universal values in degrees for all models and modes.</p>
<p>In the closed loop conceptual model, the target and the measured position produce an error that influences the action. This is an explanatory model, not an internal scheme published for any Axon. It does not assign PID coefficients or internal frequencies without a specific source.</p>
<p>The command setPosition and reading of the last command does not demonstrate that the axis has arrived. The completion criterion of a sequence must say whether it uses an estimated time or validated feedback. A waiting limit is useful for the sequence, without becoming a position sensor.</p>
<h3>4. Continuous rotation</h3>
<p>In the CR, the input is interpreted as a rotational command, not as the choice of a final angle. Neutral and direction must be checked for model and configuration. The same physical object configured in another way can respond differently to the signal without the motor being malfunctioned.</p>
<p>Do not expect the alternation of two CR commands to automatically restore the mechanism to the same two positions. In the absence of an external loop with proper measurement, displacement depends on and time and load. For repeatable positions, define the measurement requirement before using continuous rotation.</p>
<p>The REV page on mode configuration supports the position–rotation distinction; the REV SRS procedure is not the Axon MK2 procedure. In a mixed project, it keeps the inventory of the actual mode of each actuator, not just the Java type configured in hardwareMap.</p>
<h3>5. Deadband and sensitivity</h3>
<p>As a didactic model, it considers a regulator that does not correct a very small error. A larger deadband may reduce some minor corrections, but may allow for a greater deviation. Real implementation and field unity should be read for the product. It does not automatically interpret a level called high . as the number of degrees.</p>
<p><a href="https://docs.axon-robotics.com/archive/programmer">Documentation Axon archived</a> describe sensitivity and other legacy parameters. This explanation is not proof that MK2 settings have the same scale. In an experiment, note the exact label, reading value and mode before comparing two generations.</p>
<p>Do not use sensitivity to mask a weakened furnace or a game transmission. Note where the deviation occurs: in the measurement of the axis, between the axis and the mechanism or only under load. A control parameter does not fix all these situations.</p>
<h3>6. Soft Start and Damping</h3>
<p><a href="https://docs.axon-robotics.com/servos/max">Axon MAX MK2</a> and <a href="https://docs.axon-robotics.com/servos/mini">MINI MK2</a> The field's availability does not automatically publish the algorithm and its units. It does not transform a legacy description into a guaranteed MK2 formula.</p>
<p>Conceptually, a gentler start can modify the initial transition, and depreciation relates to the dynamic response. The effect on a mechanism depends on inertia, friction, power supply and load. Compare the same command and mounting before and after a change.</p>
<p>Do not simultaneously ask for slow start and the same arrival time as before without retrieving the sequence. If an automatic advances after a fixed duration, the change in dynamics may invalidate that duration. Correlate the internal setting with the end of the application criterion.</p>
<h3>7. Limit, neutral and reversal</h3>
<p>A programmed limit, scaleRange in the application and a mechanical stopper are different barriers. Do not call them the same protection. If a layer reverses the meaning, check the actual map of the commands before you reverse the second layer.</p>
<p>Factual example: the lever is mounted in the mirror on the other side. The solution is not chosen after the appearance of the code, but after the mechanical requirement and mapping of each actuator. It documents where the reversal applies so that another colleague does not duplicate it by mistake.</p>
<p>Neutral is not automatically the safe mechanical position for any robot. A central position of the actuator can push a mechanism into an inappropriate area. Prepare the test without load and with defined useful heads, not by hitting the stoppers.</p>
<h3>8. Power, Protection and Lost Signal</h3>
<p>A firmware power limit is not synonymous with source voltage regulation and does not certify a maximum current of the entire robot. Protections can change the behavior in task; the observed response should be analyzed together with the state of power and time.</p>
<p>Legacy Axon documentation describes protections and behaviors at signal loss and warns about CR differences. Do not automatically transfer the same options to a new firmware. Separately defines signal loss with present power and power loss; results may be different.</p>
<p>A protective setting is not justification for a deliberate stall test on an unknown mechanism. Validation must comply with the manufacturer's procedure and conditions. For the food budget and the Servo Hub integration, the continuation is CSE-28.</p>
<h3>9. Internal feedback versus external output</h3>
<p><a href="https://docs.axon-robotics.com/servos/analog-output">Axon — Analog Output</a> confirm the use of the output to read the position, but the page consulted marks the details as Docs coming soon. It does not publish there a universal calibration voltage-angle. We do not complete the lack with a formula presented as specification.</p>
<p>A measured calibration must indicate the model, voltage, reference positions, meaning and possible discontinuities. Actuator feedback does not automatically measure the end position of the mechanism after a game transmission or slip. It keeps the distinction between sensor and size of interest.</p>
<h3>Passive laboratory and evaluation</h3>
<p>Solve the duty cycle calculation above, then explain why a correct percentage does not prove compatibility. Build two files: Positional servo that does not get under load and servo in the CR used as if it had angle targets. For each identify the layer that needs to be checked before adjustment.</p>
<p><strong>Hardware output:</strong> Not performed. Unexecuted. No PWM modes, protections or intervals have been changed on devices. The exercise separates command, measurement and interpretation. The teaching must include the arrival criteria, the known internal configuration and the remaining questions.</p>

</section>
<section data-cse-module="CSE-28" data-atlas-language="en">
<h2>CSE-28 — REV Servo Hub and servo integration</h2>
<p>Servo Hub combines channel control with power distribution, but does not eliminate the need for an electric budget and a correct configuration. A servo receiving command is not automatically powered under the necessary conditions, and a channel LED does not measure the real angle of the mechanism.</p>
<p><strong>Pre-requisites:</strong> CSE-27 of this lesson for signals and modes; <a href="https://ftcprogrammingatlas.com/node/999490">CSE-05</a> for food. In the end you can document the FTC topology, compatibility of versions, addresses and behavior to the disabled. The chapter does not introduce REVLib APIs in the FTC code.</p>
<h3>1. Role of the device and transport</h3>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub">REV — Hub servo</a> document six channels and use in DUO/ION ecosystems, with USB, RS485 and CAN. For integration with Control Hub uses the FTC/RS485 route, not the FRC/CAN scheme. An example for roboRIO is not an FTC procedure just because the device has the same name.</p>
<p>Draws the real topology: source, Servo Hub, Control Hub, Expansion Hub if there are servers on the channels. Separates the communication path from the power one. Thus, a failure of a channel can be investigated without declaring that the entire communication has disappeared.</p>
<h3>2. Available functions versus future functions</h3>
<p>The presentation page delimits the measurement of the current on the channel and the switching of power as functions accessible by RHC2/REVLib, without access by FTC SDK in the document consulted. The configurable voltage is marked as future functions. We do not transform the specification of a capability into a guaranteed round control in the FTC project.</p>
<p>On each function note: product, firmware, client, SDK and access method. If a button exists in the service client, it does not result that you can call the same Java functions on the robot. If an online example uses an enum REVLib, check the platform before copying.</p>
<h3>3. Wiring checked by markings</h3>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub/servo-hub-wiring">REV — Wiring Hub Servo</a> shows the orientation of the pins and the fact that groups 0–2 and 3–5 are physically mirrored. The mass is to the outer edge, the signal to the center in the product scheme. Checks the markings and the perspective of the unit, without copying the orientation of the first group on the second.</p>
<p>In the file keep the channel, logical name, servo model and its mode. An error of name in configuration and an inverted connector are different problems. Prepare the wiring with the power off and check the fixing before the output activation.</p>
<h3>4. ID and FTC configuration</h3>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub/configuring-the-servo-hub-with-a-control-hub">REV configuration guide</a> uses the CAN ID label and for client-based identification, with the FTC 1–10 interval and the default ID 3. Request uniqueness with the other Servo/Expansion Hubs. The UI label does not change the FTC transport in the CAN.</p>
<p>The guide starts from RC/DS 10.0; this is the context of the introduction of the function, not the downgrade recommendation to that version. Confirm the support in the RC/DS pair installed. To change the ID, follow the documented preparation with Servo Hub separate from Control Hub and the required power cycle.</p>
<p>Save the existing configuration before rescue: the page warns that Scan can affect the name already assigned. After changing the address, the robot configuration and the physical device must match. It does not interpret an old XML address as proof that the module has disappeared electrically.</p>
<h3>5. Current budget</h3>
<p>The REV presentation indicates 15 A total divided between channels and discusses separately the rating of the pins, approximately 3 A dependent on connection. The threshold of a protection is not the same as the rating of the connector. Do not use a trigger threshold as a continuous operating objective.</p>
<p>Synthetic example: six hypothetical charges of 2 A total 12 A; four charges of 4 A total 16 A. The second total exceeds 15 A, but neither the first calculation certifies the installation: each channel, connector, cable, source and working regime must be checked. The values are not measurements of a servo model.</p>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub/troubleshooting">Troubleshooting Servo Hub</a> It separates the supercurrent from the total. A protection that intervenes repeatedly requires the investigation of pregnancy and cabling. It does not treat it as normal adjustment of a sequence and does not cause stall to "test limit".</p>
<h3>6. Disable does not mean the same for all servos</h3>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub/channel-power">REV — Channel Power</a> separate signal power and describe Disable Behavior: power stored without signal or power off. Page says that FTC SDK does not provide the channel power run control in the form described. Persistent setting must be documented separately from the application commands.</p>
<p>Do not assume that keeping the power supply ensures that the position is maintained. The same guide warns that the response without signal differs between models. Defines the requirement of the mechanism to the disabled and validates the concrete combination, without relying on the name of an option.</p>
<h3>7. PWM and LED channel</h3>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub/channel-pulse">REV — Channel Pulse</a> Distinguish the positional mapping of the CR and the configurable intervals. Examples of pulses are not universal calibration. Correlate channel setting with the internal servo mode of the CSE-27.</p>
<p>The LED of the channel reflects the control/state of the channel, not mechanical feedback. If it indicates an extreme and the mechanism does not arrive, check the power supply, the load and the mapping.</p>
<h3>Passive laboratory and teaching</h3>
<p>Build a fictitious file with two Hub Servers that have the same ID. Propose order of identification, saving configuration and changing a single address. Then document what evidence would confirm the operation of the channels, separate from simple module detection.</p>
<p>The second year uses the above current budgets: it explains why the amount is necessary but insufficient. <strong>Hardware execution:</strong> not performed. No IDs, configurations or outputs were changed. Official screenshots are linked through the sources; they are not a physical audit performed for this lesson.</p>

</section>
<p><strong>Validation limits:</strong> source review and synthetic examples do not certify operation on a physical robot. Device-specific tests, screenshots and version-dependent interface checks remain pending.</p>
$english$ from 9905 for 0) where project_id='ftc-main' and id=1048 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$

<section data-cse-module="CSE-27" data-atlas-language="en">$english$ from 9904 for 0) where project_id='ftc-main' and id=1048 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 1 for 243) where project_id='ftc-main' and id=1048 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1048 and entity_type='node' and field_name='content' and language='en') is distinct from 'b932a810027ef575cf60ce603687e74c' then raise exception 'Content changed: atlas_translations/1048'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999483) is distinct from '31eab68347b1d61083882ba3fd53dab3' then raise exception 'Content changed: atlas_nodes/999483'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $english$$english$ from 31240 for 690) where project_id='ftc-main' and id=999483;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999483) is distinct from '70d9ea43f0fddde9fb8ea1362b7e8cd0' then raise exception 'Content changed: atlas_nodes/999483'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1443 and entity_type='node' and field_name='content' and language='en') is distinct from 'bfa181713cfda5ae768eb16ab77dbcf9' then raise exception 'Content changed: atlas_translations/1443'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$<p><strong>Targets and pre-requisites.</strong> After <a href="https://ftcprogrammingatlas.com/node/999586">System architecture</a>, identifies the responsibilities of internal components, interprets the specifications without confusing memory with storage and builds a verifiable port file. Explanations of cables above remain practical basis. No Hub undoing is necessary.</p>
<h3>Two components, different responsibilities</h3>
<p>REV describes Control Hub as integrating an Android plate and an expansion Hub component that communicates with actuators and sensors. Android OS and control party firmware are different software components. Source: <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-firmware">REV — Updating Firmware</a>.</p>
<p><strong>Conceptual model.</strong> The team program calculates a request, the communication infrastructure transports it, and the control electronics apply it. The measurements return to the program. This separation explains why a functional screen does not certify all outputs. It does not describe each wire, message or internal circuit and is not a plate repair guide.</p>
<p>In the diagnosis of a malfunction, ask what each observation proves. An application that opens shows something about the Android process, not all external cables. A computer detected device does not prove that your OpMode is installed or that it has reached START. A saved configuration expresses a desired association, not the physical inspection of ports at that time.</p>
<h3>Processor, RAM and storage</h3>
<p>File REV-31-1595 lists RK3328 quad-core Cortex-A53, a processor TI Cortex-M4, 1 GB LPDDR3 and 8 GB eMMC. The document mentions the expansion of storage via SD slot. These specifications refer to the documented product; check the identification of your device. <a href="https://docs.revrobotics.com/duo-control/control-system-overview/control-hub-basics">REV — specifications</a>.</p>
<table><thead><tr><th>Concept</th><th>Model of understanding</th><th>Mistake to avoid</th></tr></thead><tbody>
<tr><td>Processor</td><td>Execute instructions and participate in data processing.</td><td>The number of nuclei shall not guarantee the duration of a loop or the speed of communication.</td></tr>
<tr><td>RAM</td><td>Workspace of the programmes in implementation.</td><td>The deletion of a file does not demonstrate the resolution of a process memory problem.</td></tr>
<tr><td>Storage eMMC</td><td>Keep the system, applications and files within the limits of Android organization.</td><td>The nominal capacity does not represent the available free space.</td></tr>
<tr><td>Card storage</td><td>A documented possibility of additional storage.</td><td>It does not transform the card into RAM and does not guarantee the automatic transfer of the application data.</td></tr>
</tbody></table>
<p>Imagine a hypothetical example: an application generates many log files, but also many temporary objects in RAM. There are two problems that can occur together. The first requires inspection of files and space, the second analysis of memory and program. Do not choose a reset before you identify which resource is affected. Keep the necessary evidence, then use the appropriate procedure.</p>
<h3>A port file is not just a list of molds</h3>
<p>Record the label, function, connected device, cable, signals and restrictions. For ports with multiple channels note the physical connector and the logical channel separately. Two signals in a connector does not mean two moulds. A configuration label must be followed to the actual channel.</p>
<p>Control Hub has a USB-A 2.0 and USB-A 3.0; USB-C is documented for connection to the computer. HDMI allows external display. These functions are distinct. A USB peripheral, laptop and monitor are not connected by the same way just because they are all service devices. Check the port and documentation before choosing the cable.</p>
<p>For motor, encoder, servo, I2C, digital and analog use the cable inventory in this lesson. Do not test compatibility by random tests. The same family of connectors can carry different signals; the mechanical match does not confirm the pinout, voltage or existence of a software driver.</p>
<h3>Sensor feed and sensor signal</h3>
<p>The REV specification distinguishes the input power supply: the analogue indicates a power supply of 3.3 V and acceptance of a signal up to 5 V, with conditions for separately powered sensors. Do not generalize this property to digital, encoder or I2C. For a new connection check the complete documentation of both devices and the applicable rules, with the competent person in the workshop.</p>
<p>The right questions are: what voltage power the sensor, what voltage can produce the output, what supports the input and what is the common reference? A passive adapter changes the geometry of the connection; it should not be assumed that it changes the voltage. A photo of the mold does not solve these four questions.</p>
<h3>Diagnosis: Delimiting the level that does not respond</h3>
<table><thead><tr><th>Observation</th><th>Additional verification</th><th>Premature conclusion</th></tr></thead><tbody>
<tr><td>Computer sees device</td><td>Status of RC application and installed version</td><td>All robot functions are good</td></tr>
<tr><td>RC displays telemetry</td><td>Data update and device configuration read</td><td>Any displayed value is a new proof</td></tr>
<tr><td>An motor responds</td><td>Track of other devices and measurements</td><td>All ports have been tested</td></tr>
<tr><td>A log file exists</td><td>Range, source and time of registration</td><td>File describes current defect</td></tr>
</tbody></table>
<p>Start with a precise observation and choose a single check that separates two assumptions. If you have simultaneously changed the cable, application and configuration, the system return does not identify the cause alone. Keep changes and results in a diary, without passwords or private identifiers in public documentation.</p>
<h3>Laboratory CSE-02 — Hub's external inventory</h3>
<p><strong>Inputs.</strong> Device identified, official file, robot scheme, and an empty port file. Prerequisites: Unloaded inspection, supported mechanisms and workshop procedure. Do not unload the casing, do not insert instruments into ports, and do not change cables under power.</p>
<ol><li>Photograph the general orientation and the labels, without publishing private data. Mark in the sketch the families of ports.</li><li>Choose four connections with different functions. For each identify port, cable and destination; check the name of the configuration when it applies.</li><li>Complete separate feed, signal and documented limit. For fields without source it says unconfirmed, without guessing.</li><li>Compare the diagram to the device: a difference is noted as an observation, it is not automatically repaired by moving the cable.</li><li>A colleague remakes the tracks using only the chart. Correct the descriptions that allowed different interpretations.</li></ol>
<p><strong>Expected result.</strong> Inventor that distinguishes mold, channel and function. <strong>Observed.</strong> To be completed after the laboratory; there is no hardware validation for this general example. <strong>Verification.</strong> Each critical field has an unknown source or mark. <strong>Rollback.</strong> The laboratory does not change configurations or cables; it removes only unapproved temporary labels and any accidental intervention requires inspection before use.</p>
<p><strong>Glossary.</strong> Host: part that manages the peripheral in the analyzed connection. Channel: a logical signal path, distinct from the connector. RAM: working memory. eMMC: persistent storage. Firmware: hardware control component program, distinct here from Android OS.</p>
<p><strong>Sources and status.</strong> CSE-02, RO, December 15, 2026. <a href="https://docs.revrobotics.com/duo-control/control-system-overview/control-hub-basics">REV — Control Hub specifications</a>; <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-firmware">REV — separation of plates and firmware</a>; <a href="https://ftc-docs.firstinspires.org/en/latest/control_hard_compon/rc_components/hub/ports/ch-ports.html">FIRST — ports</a>. Conceptual examples; MEDIA REQUIRED for additional photos with verified rights. Next <a href="https://ftcprogrammingatlas.com/node/999529">Expansion Hub and RS485</a>.</p></section>
<p><strong>Validation limits:</strong> source review and synthetic examples do not certify operation on a physical robot. Device-specific tests, screenshots and version-dependent interface checks remain pending.</p>
$english$ from 14092 for 0) where project_id='ftc-main' and id=1443 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$

<section data-cse-module="CSE-02" data-atlas-language="en"><h2>CSE-02 — Control Hub in depth</h2>$english$ from 14091 for 0) where project_id='ftc-main' and id=1443 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 1 for 254) where project_id='ftc-main' and id=1443 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1443 and entity_type='node' and field_name='content' and language='en') is distinct from '5fb4e251437a7abd3433daf2b90fb0bd' then raise exception 'Content changed: atlas_translations/1443'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2185 and entity_type='node' and field_name='content' and language='en') is distinct from '5e8356776c8c98a14b8f1ad09f80aa98' then raise exception 'Content changed: atlas_translations/2185'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$<h2>CSE-25 — Axon Programmer: legacy generation and MK2</h2>
<p>The servo programmer is a service tool, not the replacement Hub Control in the robot. For a repeatable flow you must identify the servo, the programmer, the software and the power supply together. A connector that physically enters does not prove the compatibility of the protocol or firmware.</p>
<p><strong>Objectives:</strong> choose the right family, prepare the bench, separate the detection programmer from the servo detection and document what you checked. CSE-26 from the same lesson continues with the software operations. The term "MK1" encountered in the discussions is treated here by the archived documentation of the old generation, without inventing a universal hardware label.</p>
<h3>1. Manufacturer's Matrix</h3>
<table><thead><tr><th>Tool</th><th>Family compatible documented</th><th>Excluded family</th></tr></thead><tbody>
<tr><td>Servo Archive Programmer</td><td>MAX+, MINI+, MICRO+</td><td>MAX MK2, MINI MK2</td></tr>
<tr><td>Programmer MK2</td><td>MAX MK2, MINI MK2</td><td>MAX+, MINI+, MICRO+</td></tr>
</tbody></table>
<p>Source: <a href="https://docs.axon-robotics.com/archive/programmer">Axon — Servo Programmer, archive</a> and <a href="https://docs.axon-robotics.com/servos/programmer">Axon — Programmer MK2</a>. The matrix does not certify products that are not listed. It keeps the complete suffix of the model; MAX and MAX MK2 should not be used as interchangeable names in a technical file.</p>
<p>In the inventory, the photo of the label and the identification of the generation are more useful than "large black servo". If the model is not legible, stop selecting the firmware and mark the identification as incomplete. It does not turn the likeness of the carcass into proof of compatibility.</p>
<h3>2. What is the role of each piece?</h3>
<p>The computer runs the configuration application. The programmer connects with the servo and can have testing functions. The server keeps its configuration after the supported operations. The robot then sends the command signal through its controller. The test must specify which of these links was successful.</p>
<p>Connected programmer and detected server are different observations. A functional data cable to the computer does not certify the power supply of the servo. A movement on the bench does not validate the cable and the source on the robot. This separation explains why a favorable result in one place does not complete the entire diagnosis.</p>
<h3>3. The feed is checked on each component</h3>
<p>MK2 page documents USB-C at 5 V, with 3 A source recommendation, and the XT60 input up to 9 V. These limits belong to the programmer. <a href="https://docs.axon-robotics.com/servos/max">MAX MK2</a> and <a href="https://docs.axon-robotics.com/servos/mini">MINI MK2</a> have their own specifications, including the working interval up to 8.4 V. The limit of one box does not cancel the other.</p>
<p>Do not automatically power the programmer in the robot battery just because you have a mechanical adapter between connectors. Identify the actual voltage and the power path. If there are more sources or an injector, use the product supported scheme, without improvising the connection of the power outputs between them.</p>
<p><a href="https://docs.axon-robotics.com/servos/quickstart">Axon Quickstart</a> warns that the stall load can exceed the capacity of the Control/Expansion Hub ports. A servo that operates freely does not certify the same regime with the locked mechanism. The current budget and the protections remain part of the final installation.</p>
<h3>4. Signal, power and connector</h3>
<p>Identify the signal, positive and mass of the markings and diagram of the generation used. Do not use only the colour of the cable or a mirror image. MK2 documentation distinguishes the connections for the servo command from those for measuring the input signal; the same shape of the pines does not make them equivalent.</p>
<p>Before connecting, prepare the photograph of your own orientation, the port label and the cable route. Instructions such as right-wing demand the perspective of the guide. If this cannot be verified, do not replace the lack by guess. The manufacturer's page has the reference images; here we do not claim that we have validated the orientation on a physical unit.</p>
<h3>5. Bank before the first move</h3>
<ol><li>Identify the models and compatibility in the matrix.</li><li>Document the source, voltage and data cable.</li><li>Prepare the servo without a load that can hit mechanical heads.</li><li>Separate the connection with the servo connection computer.</li><li>Read the configuration before changing it.</li><li>Define the stop of the test and what result should be kept.</li></ol>
<p>This is the chapter's work plan, not an executed proof. A joystick programmer can produce motion; it treats activation of the output as a separate action, after checking the assembly. Do not use swep completely to discover where the mechanical limit of the set is.</p>
<h3>6. Standalone testing and PWM measurement</h3>
<p>The MK2 guide includes standalone mode and measurement of the PWM signal. There are different functions: in one case the programmer commands the servo, in the other observe an input. For the exact sequence and the ports used, follow the appropriate section of the manufacturer, not the instructions for the archived generation.</p>
<p>A PWM measurement can help you separate the controller from what the actuator does. It does not automatically read the actual angle of the mechanism. In the file it keeps the unit: microseconds, frequency or other indicator displayed. Good sign without value and method is hard to verify by another colleague.</p>
<h3>7. Isolate the defective stage</h3>
<table><thead><tr><th>Symptom</th><th>First level of verification</th><th>Premature conclusion</th></tr></thead><tbody>
<tr><td>Programmer absent in application</td><td>Software, data cable, computer detection</td><td>Servo ars</td></tr>
<tr><td>Programmer detected, servant absent</td><td>Family, connection, food</td><td>Must change the firmware</td></tr>
<tr><td>Settings read, move missing</td><td>output status and test conditions</td><td>Reading failed</td></tr>
<tr><td>It goes on the bench, different on the robot</td><td>Differences in power, signal and load</td><td>Java Library is sure cause</td></tr>
</tbody></table>
<p>Keep the result before changing the cable and the software simultaneously. If you have changed two elements and the problem disappears, you have regained access, but you have not isolated the cause. Note this in the report instead of turning successful into a certainty about the defective component.</p>
<h3>Passive laboratory and teaching</h3>
<p>Fictitious file: servo MINI+ and Programmer MK2. Completes the matrix, identifies the compatibility lock and explains why installing the MINI MK2 firmware is not a remedy. Additional file: MAX MK2 works freely on the bench and gives way under load on the robot. Lists the differences that need to be documented before adjustments.</p>
<p><strong>Expected result:</strong> two separate plans, with unknown data explicitly retained. <strong>Hardware output:</strong> Not performed. Unexecuted. No programmers, servo commands or signal measurements have been fed. Upon handover, a colleague must be able to identify the tools and scheme without assuming generation.</p>

</section>
<section data-cse-module="CSE-26" data-atlas-language="en">
<h2>CSE-26 — Axon Software MK2: reading, editing, writing and verification</h2>
<p>In a configuration application, the displayed values can represent an open file, a local editing or the configuration read from the device. These states need to be differentiated. The objective is to demonstrate what you read, what you changed and what remained saved, without considering any click a confirmed modification of the servo.</p>
<p><strong>Pre-requisites:</strong> CSE-25 for generations and bench. This chapter provides documented workflow, not a certified visual tour on an installed build. <a href="https://docs.axon-robotics.com/servos/programmer">Page Axon Programmer MK2</a> consulted indicates Axon Software MK2 v1.1.2 and describes it as beta; these are documentary landmarks, not the version tested at this stage.</p>
<h3>1. Installation Inventory</h3>
<p>Note the station system, the source of the package, the file name and the version of the open application. Do not assume that an application with the same logo is the option for your servo generation. Archived page of the old generation is a separate source and does not certify the MK2 menus.</p>
<p>An available executable file is not a successful installation test. A booted application does not demonstrate programmer detection. It completes each level separately in the CSE-25 file. In this audit, the Axon installer was not downloaded and executed.</p>
<h3>2. Map of documented operations</h3>
<table><thead><tr><th>Operation</th><th>Flowsheet</th><th>Evidence to be kept</th></tr></thead><tbody>
<tr><td>Read</td><td>Reading servo settings</td><td>Target and outcome of the reading</td></tr>
<tr><td>Write</td><td>Application of edited parameters</td><td>Reported result and subsequent verification</td></tr>
<tr><td>Save / Open</td><td>Configuration file</td><td>Name, provenance and associated model</td></tr>
<tr><td>Default</td><td>Implicit application flow settings</td><td>What values have changed and what has actually been written</td></tr>
<tr><td>UPF</td><td>Load flow firmware/mod</td><td>The exact file and the final message</td></tr>
</tbody></table>
<p>The manufacturer documents Read prior to editing, Write with log confirmation, Save/Open for files and UPF for changing Servo/CR. It does not assume from the default name that you have already saved the status on the device. Check the result of each operation in the used build.</p>
<h3>3. Reading the initial configuration</h3>
<p>After identifying the programmer and the servo, read the configuration before choosing a new value. Keep the relevant file and capture, with the identity of the servo. If you have more actuators, use a physical inventory that separates them; two servos from the same family are not automatically the same target.</p>
<p>The question "What was before?" must have answered before Write. If reading fails, does not complete the baseline of the implicit values of the window. A populated form does not prove its origin. It explicitly records whether the values come from Read, Open or Edit.</p>
<h3>4. Parameters as function groups</h3>
<p>The MK2 documentation lists limits, neutral, power, sensitivity, soft start, damping, refresh and protections. The catalogue below organizes the investigation; it does not invent units, initial values, intervals or equivalencies between generations.</p>
<table><thead><tr><th>Group</th><th>What do you want to know?</th><th>What to check</th></tr></thead><tbody>
<tr><td>Geometry and meaning</td><td>What command produces which direction and useful heads?</td><td>Internal configuration plus mounting</td></tr>
<tr><td>Dynamics</td><td>How does the transition behave?</td><td>Model, mode, firmware and task</td></tr>
<tr><td>Power/protection</td><td>What limitation is active?</td><td>Accurate semantics and source of power</td></tr>
<tr><td>Signal</td><td>What happens at the entrance or at the loss of her?</td><td>Documented function for that mode</td></tr>
</tbody></table>
<p>A similar label does not certify the same implementation. For example, a legacy field described in a certain way should not be automatically transformed into a numerical coefficient identical in MK2. If the manufacturer does not publish complete semantics, mark that limit and keep the known setting until verification.</p>
<h3>5. A change that can be evaluated</h3>
<ol><li>Save the initial configuration and the reason for the intervention.</li><li>Choose a single justified change.</li><li>Notes the previous and proposed value.</li><li>Apply the supported operation and wait for the reported result.</li><li>Repeat the configuration where the flow allows it.</li><li>Compare and check the function under defined conditions.</li></ol>
<p>A successful written message is proof of the operation reported, without certifying the mechanical behavior. A recitation confirms what the application can observe; a functional test answers another question. Keep these levels separate in the report.</p>
<p>Hypothetical example: you want a different useful end, but you change the limits, the reversal and the neutral at the same time. If the mechanism moves otherwise, you don't know what produced the effect. Start with a command-response map and a controlled change, without full swep with the attached mechanism.</p>
<h3>6. Files are not the servo</h3>
<p>Open brings information from a file; it does not prove that the connected device has received it. Save keeps a local artifact; does not demonstrate that it matches the current physical configuration. In name and manifest includes the model, unit identity, version and date of reading.</p>
<p>A useful copy must be able to be attributed to a servo and a state. Do not name all the "final" files. Keep the original and the revisions for the reason of the change. If you have lost your provenance, do not use that file as a confirmed baseline.</p>
<h3>7. Changing mode is firmware intervention</h3>
<p>MK2 page offers separate files for MAX/MINI and Servo/CR. Choose the model–mod pair from the manufacturer's source; do not deduce compatibility from the file extension. Swerve is still marked ‘coming soon' on the page consulted and is not taught here as a verified function.</p>
<p>Changing the firmware and adjusting a parameter have different effects and return plans. Prepare the source of the image, initial configuration and verification method before intervention. Do not test the power outage to find out how the device is recovered. In the absence of a specific published procedure, the request to the manufacturer must contain the model, file and log, without invented recovery steps.</p>
<h3>8. Deactivated output or missing detection?</h3>
<p>The MK2 guide distinguishes the Pulse/Signal Output control from the Signal Test. Note which function is active before playing. If the application sees the servo but the output test does not produce motion, this is a different problem from the absence of the programmer in the software.</p>
<p>Do not conclude from the lack of movement that Write failed. Check the read state and test conditions. If you need to reconnect a device, keep the previous log and record the moment; otherwise the timeline may mix two sessions.</p>
<h3>Passive laboratory and remaining visual tour</h3>
<p>Fictitious file: you opened a file, modified a field and pressed Save. Can you say that the servo is configured? Write what evidence is missing. The second file: Write reports success, but the mechanism misses the end. Separates the confirmation of writing from the validation of geometry and power supply.</p>
<p>For a complete visual tour you must keep actual captures of the installed building, connecting states, reading, editing, writing, files and logs. Official captures of the Axon page are external references. They are not an audit of each menu or behavior.</p>

</section>
<p><strong>Validation limits:</strong> source review and synthetic examples do not certify operation on a physical robot. Device-specific tests, screenshots and version-dependent interface checks remain pending.</p>
$english$ from 7793 for 0) where project_id='ftc-main' and id=2185 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$

<section data-cse-module="CSE-25" data-atlas-language="en">$english$ from 7792 for 0) where project_id='ftc-main' and id=2185 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 1 for 243) where project_id='ftc-main' and id=2185 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2185 and entity_type='node' and field_name='content' and language='en') is distinct from '3dca4848cedb56259e9d17b50e4b5d5d' then raise exception 'Content changed: atlas_translations/2185'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2742 and entity_type='node' and field_name='content' and language='en') is distinct from '807e2aafbab19a0fd83997e6c0bed5fe' then raise exception 'Content changed: atlas_translations/2742'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$<h2>CSE-23 — Processes, threads, CPU and memory</h2>
<p>A late reacting robot does not necessarily have a Wi-Fi problem. The application can wait for a result, can process too many images or can keep a working queue growing. The purpose of the chapter is to regulate the symptom of the resource and the observed interval, without treating any delay as a lack of computing power.</p>
<p><strong>Pre-requisites:</strong> the contract of the worker in this lesson, <a href="https://ftcprogrammingatlas.com/node/999530">CSE-10 and CSE-22</a> for processes and logs. In the end you can separate CPU, waiting, memory and storage, then you can prepare a reproducible comparison. No RAM limits or CPU thresholds are assumed for an unspecified hub.</p>
<h3>1. The process is not the thread</h3>
<p><a href="https://developer.android.com/guide/components/processes-and-threads">Android — Processes and threads</a> explains the application process and the main thread that usually manages the interface. An Android service does not automatically receive a separate worker just because it is called a service. Long operations on the UI thread can block the interface response.</p>
<p>In the FTC separately identifies the Android UI thread, the execution of the OpMode and library workers. It does not assume that they are the same thread or that each has its own process. The name of a callback in the code does not demonstrate its execution context. For a concrete problem, keep the thread in the track and check the implementation of the SDK version.</p>
<p>Two workers in the same process can share objects and compete for resources. A new process after a fall does not automatically inherit the Java status of the old process. When you reconstruct the timeline, link the PID to instance and interval, not to the robot's permanent identity.</p>
<h3>2. busy CPU versus thread waiting</h3>
<table><thead><tr><th>Conceptual situation</th><th>What the thread can do</th><th>What you're checking</th></tr></thead><tbody>
<tr><td>Calculation</td><td>Consume CPU time</td><td>Cost-effectiveness and frequency of calls</td></tr>
<tr><td>I/O</td><td>Waiting for reading or writing</td><td>Duration of operation and access resource</td></tr>
<tr><td>Lock</td><td>Wait for another thread</td><td>Who owns the lock and how long</td></tr>
<tr><td>Code</td><td>Process old data</td><td>Data age and number of remaining tasks</td></tr>
</tbody></table>
<p>Low CPU doesn't show fast response: you can expect a lock. High CPU doesn't identify a function alone: it needs to correlate with activity and interval. The percentages of instruments can be normalized differently from cores; it records its tool and definition before comparing two numbers.</p>
<p>Start with the question "What operation lasted?", not with the solution "I create a thread anymore." An additional worker can move the wait, enter competition or double the production of data. The shutdown contract and hardware access property remain necessary.</p>
<h3>3. The tail can age information</h3>
<p>Synthetic model: one sample appears every 10 ms, and one worker needs 25 ms for each sample. If they keep all of them, processing starts are 0, 25, 50, 75 and 100 ms for arrivals 0, 10, 20, 30 and 40 ms. Expectations increase to 0, 15, 30, 45 and 60 ms.</p>
<p>This is a calculation on paper, not a Hub Control benchmark. It shows that the lack of losses does not guarantee freshness. For a frame of vision can be more useful a result recently than processing all old frames. For events to be kept, policy can be another. Define semantics data before choosing queue policy.</p>
<p>A limited queue must tell what is happening at filling: refusal, replacement or other documented behavior. Do not delete important commands implicitly. Measure separate calculation time and time spent in queue, otherwise optimization can target the wrong half.</p>
<h3>4. RAM, heap and storage</h3>
<p>RAM is working memory; storage space keeps files and applications. Managed Heap is only part of the process memory. Native buffers, stacks and graphical resources can also count. A small APK does not guarantee low consumption during running, and free space on disk does not describe the available heap.</p>
<p><a href="https://developer.android.com/topic/performance/memory-overview">Android — Memory management overview</a> describe the recovery of inaccessible objects through garbage collection. GC does not release objects that are still accessible from program structures. Frequency of allocations and collections can influence performance, without each observed pause being automatically GC.</p>
<p>Conceptual example: You keep each frame in a list for troubleshooting and do not limit the list. The fact that the processing of the frame is finished does not remove the reference from the list. The investigation concerns who keeps the data, how long and why. Do not try to resolve through repeated calls for collection without correcting the property of resources.</p>
<h3>5. Context measurers</h3>
<p><a href="https://developer.android.com/tools/dumpsys">Android — dumpsys</a> document meminfo as snapshot and procstats for evolution. Format can vary between versions. PSS distributes the cost of shared pages and can help compare process memory; it is not synonymous with Java object memory.</p>
<pre><code class="language-text">Exemple; SERIAL și PACKAGE se înlocuiesc cu ținta și pachetul confirmat:
adb -s SERIAL shell ps
adb -s SERIAL shell top -h
adb -s SERIAL shell dumpsys meminfo PACKAGE
</code></pre>
<p>ps and top have different variants on different Android systems; read the help available before copying options for a Linux desktop. The commands are documented for collection, have not been executed on a robot in this batch. Keep complete output and timing, including permission or option errors.</p>
<p>Compare the same application step: after starting, after a work interval and after stopping the function. A single large value does not demonstrate memory leak. A persistent increase in repetition of the same sequence justifies the investigation, but must be particular to the cache that stabilizes.</p>
<h3>6. ANR, crash and control latency</h3>
<p><a href="https://developer.android.com/topic/performance/issues/anr">Android — NRAs</a> describe the lack of response and causes such as long I/O, calculation or waiting for a lock on the main thread. ANR is not identical to an exception that terminates the process. No slow FTC iteration should be automatically declared Android ANR.</p>
<p>Keep the diagnosis to the level of evidence. If you have only great periods between tests, you have measured those periods. For ANR look for relevant recording and stacks; for crash, except for native proof and life of the process. It does not matter a single Android timeout as a universal term for any FTC operation.</p>
<h3>7. Comparison plan</h3>
<ol><li>Identify the building, device and function analyzed.</li><li>Define the input and the measurement interval.</li><li>Keep the latency of the function, the age of the result and the separately observed consumption.</li><li>Change one policy: e.g. publishing rate or queue capacity.</li><li>Repeat sequence and check worker stop and absence of accumulation.</li></ol>
<p>Do not conclude in one run that the solution is faster in any condition. The instrumentation itself has a cost; avoid logging each hardware operation just to measure the log. Report what you have activated in addition to the normal configuration.</p>
<h3>Laboratory and evaluation</h3>
<p>For the queue model, calculate the time of completion of each piece and its age at publication. Then propose a policy for recent frames and one for events that cannot be omitted. Explain why the same policy is not automatically suitable for both.</p>
<p>Additional fictitious file: memory grows in the first seconds and then remains approximately constant. Writes two compatible explanations and what repetitions are missing before stating a leak. <strong>Observed result on hardware:</strong> Not performed. Exercises are passive and do not change systems.</p>
<p><strong>Predation:</strong> the definition of metrics, raw data, build, conditions, comparison and limits. Can you explain why a thread "busy" doesn't always mean busy CPU? Why get-state ADB doesn't validate the application resources? Why an unlimited cache and build-up need to be differentiated?</p>

</section>
<p><strong>Validation limits:</strong> source review and synthetic examples do not certify operation on a physical robot. Device-specific tests, screenshots and version-dependent interface checks remain pending.</p>
$english$ from 4910 for 0) where project_id='ftc-main' and id=2742 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$

<section data-cse-module="CSE-23" data-atlas-language="en">$english$ from 4909 for 0) where project_id='ftc-main' and id=2742 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 1 for 287) where project_id='ftc-main' and id=2742 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2742 and entity_type='node' and field_name='content' and language='en') is distinct from '87575397d100d4ca249ce729f0949ff6' then raise exception 'Content changed: atlas_translations/2742'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999529) is distinct from '118d17ff0eef1bf447f3f3a5144508b6' then raise exception 'Content changed: atlas_nodes/999529'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $english$$english$ from 20439 for 1) where project_id='ftc-main' and id=999529;
update public.atlas_nodes set content=overlay(content placing $english$$english$ from 19525 for 614) where project_id='ftc-main' and id=999529;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999529) is distinct from '5596ec66afcbe0642072e13d24a0ffe3' then raise exception 'Content changed: atlas_nodes/999529'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2446 and entity_type='node' and field_name='content' and language='en') is distinct from '3efd38b5c3d6a4ec18808be5f20a2259' then raise exception 'Content changed: atlas_translations/2446'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$<p><strong>Targets.</strong> Distinguish communication power, the address of an motor name mode and the configuration saved by the detected hardware. The top part about bulk caching is advanced level; the protocol here can be followed before optimization of readings. <a href="https://ftcprogrammingatlas.com/node/999586">System architecture</a> and <a href="https://ftcprogrammingatlas.com/node/999483">cabling and Hub Control</a>.</p>
<h3>Two external links, two responsibilities</h3>
<p>In the Control Hub + Expansion Hub configuration, the REV guide separates the XT cable for the JST-PH cable with three pins for RS485. This is a communication path between modules, not the Wi-Fi connection between Driver Station and Robot Controller. See <a href="https://docs.revrobotics.com/duo-control/menu/adding-more-motors/adding-an-expansion-hub">REV — Adding an Expansion Hub</a>.</p>
<p>Conceptual model: each module offers devices that the program must be able to reach. Energy allows operation, and communication allows the exchange of commands and data. If you notice that DS communicates with RC, you have checked a different connection to the external module. It does not deduce from one observation that the whole chain is healthy.</p>
<p>Before physical inspection, stop the robot operation and follow the procedure of the workshop for disconnection and support of mechanisms. Do not remove RS485 or power during a movement to cause a defect. Diagnostic laboratories must protect the mechanism before following the software message.</p>
<h3>Module address is not the motor port</h3>
<table><thead><tr><th>Identification</th><th>Role</th><th>Conceptual example</th></tr></thead><tbody>
<tr><td>Module address</td><td>Differentiating the module in the appropriate communication</td><td>External module identified in configuration</td></tr>
<tr><td>Device port</td><td>Connection position on that mode</td><td>motor connected to port 0</td></tr>
<tr><td>Logical name</td><td>Reference used by the program</td><td>liftLeft in configuration and hardwareMap</td></tr>
<tr><td>Physical identifier in inventory</td><td>Follow the real play and review</td><td>Internal reserve module label</td></tr>
</tbody></table>
<p>Two engines in port 0 on different modules are not the same device. In documents, write the module–port pair before the logical name. In a public drawing uses neutral labels; private identifiers remain in the internal inventory.</p>
<h3>When you investigate the address and don't change it</h3>
<p>The FIRST Wiki about two Expansion Hubs describes the historical configuration with RC phone. It explains the need for non-conflict addresses in that configuration and specifies that a Control Hub has a reserved address: for a single Expansion Hub connected to it it is not necessary to change the address as usual step. Source: <a href="https://github.com/FIRST-Tech-Challenge/FtcRobotController/wiki/Using-Two-Expansion-Hubs">FIRST — Using Two Expansion Hubs</a>. Historical references to the regulation on that page do not establish the eligibility of the configuration in the current season.</p>
<p>Do not change addresses just because a module is missing. First identify the topology, power, connections and active configuration. An address change can make the existing configuration inappropriate. Before such a documented intervention, keep the previous configuration and note which identifier is to change. Do not transform an advanced operation into a starting ritual.</p>
<h3>Expected configuration versus observed detection</h3>
<p>The saved configuration shows how the program expects to find the robot. Detection shows what the system can identify under those conditions. Keep both information. If you rewrite the configuration immediately after the disappearance of a module, you can lose the comparison that helps you locate the problem.</p>
<p>In the REV guide, the addition goes through Configure Robot, a new configuration and Control Hub Portal. Names and screens check for the installed version. Work in a copy when you experiment; do not overwrite without reason the configuration that passed the tests. Confirm that the device names and modules correspond to the scheme before you initialize the program.</p>
<h3>A missing module at start and one lost in walking</h3>
<p>The first case requires comparison of the initial state: what was connected, what configuration was active and what was detected? The second request and timeline: what is the last valid observation, what task exists and what message appeared? A successful reading after reconnection does not prove what happened in the interval of the interruption.</p>
<p>REV recommends collecting relevant indicators: recent firmware changes, LED behavior, RC/DS message and module problems. <a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/expansion-hub-troubleshooting">official diagnostic guide</a>. Do not invent an LED code after a single color and do not extrapolate a sequence from another device. Page contains also procedures for phone configurations; choose only the procedure appropriate to your topology.</p>
<h3>Isolation protocol without simultaneous change</h3>
<ol><li>Save the exact message, the moment, the active configuration and the last known change. Save the logs before the operations that could eliminate them.</li><li>Prepare the robot for intervention. Follow separately the power supply and RS485 in the approved schedule and inspection.</li><li>Compare detection to the expected configuration. Identify if the entire module or device associated with a port is missing.</li><li>If the workshop procedure allows replacement, change a single cable with one compatible and verified, only in unfueled condition. Note the exact change.</li><li>Repeat the same check after the start without triggering the mechanism. If the result differs, keep the observation and investigate before declaring the cause.</li><li>Return to the documented configuration or keep the approved remedy. The movement is tested separately, after inspection and under controlled conditions.</li></ol>
<p>A module detected again is an intermediate criterion. Full recovery requires correct mapping, plausible and current readings and verified behavior of the subsystem. If the physical reference has been lost, review the status and homing procedure before you resume an old target.</p>
<h3>CSE-03 laboratory — compares three diagnostic files</h3>
<p><strong>Input.</strong> Three teaching files: A has DS–RC connected and external module absent; B has both detected modules and a wrong logical name; C has repeated readings from a cache without invalidation. These are conceptual scenarios, not defects demonstrated on hardware.</p>
<p><strong>Procedure.</strong> For each case, draw the information path, identify what has already been demonstrated and propose a check that distinguishes two hypotheses. In case A, distinguish Wi-Fi from RS485. In case B, trace the module and port before replacing a cable. In case C, check the cache policy before concluding that transport has failed. These are not the only possible causes.</p>
<p><strong>Expected result.</strong> Three argued assumptions, each with test, possible result and next step. <strong>Observed.</strong> Not completed until the lab is executed. <strong>Verification.</strong> A colleague must explain what conclusion is not allowed by the data of the file. <strong>Rollback.</strong> The exercise on the documents does not modify the robot. A subsequent physical test requires separate plan, backup and restoration/verification of the configuration before operation.</p>
<p><strong>Glossary.</strong> Topology: connection organization. Address: identifier in relevant communication. Configuration: expected association between modules, ports and names. Detection: observation available for verification. Cache: data reused by software, distinct from a new transaction.</p></section>
<p><strong>Validation limits:</strong> source review and synthetic examples do not certify operation on a physical robot. Device-specific tests, screenshots and version-dependent interface checks remain pending.</p>
$english$ from 7655 for 0) where project_id='ftc-main' and id=2446 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$

<section data-cse-module="CSE-03" data-atlas-language="en"><h2>CSE-03 — Expansion Hub and RS485: connection and diagnosis</h2>$english$ from 7654 for 0) where project_id='ftc-main' and id=2446 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 1 for 210) where project_id='ftc-main' and id=2446 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2446 and entity_type='node' and field_name='content' and language='en') is distinct from '235ba20e9bec9cb0296738999211557e' then raise exception 'Content changed: atlas_translations/2446'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999530) is distinct from '375350be5a0a84457e62a47a68a52f89' then raise exception 'Content changed: atlas_nodes/999530'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $english$$english$ from 35895 for 2) where project_id='ftc-main' and id=999530;
update public.atlas_nodes set content=overlay(content placing $english$$english$ from 35560 for 33) where project_id='ftc-main' and id=999530;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999530) is distinct from 'b0f210e4b3ac3792757a45604f364f64' then raise exception 'Content changed: atlas_nodes/999530'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2447 and entity_type='node' and field_name='content' and language='en') is distinct from '1e3eaa716e31791f59e072ed0531cfb4' then raise exception 'Content changed: atlas_translations/2447'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$<h2>CSE-10 — Android Boot, Services &amp; Crash Loops</h2>
<p>On a Control Hub, powering, starting Android, booting Robot Controller and robot availability for Driver Station are different steps. A screen that reappears can indicate the reopening of an activity, a new process or a wider restart. To fix the cause, you need to identify what stopped and what remained functional. This chapter completes the logging with a boot model and a recovery protocol.</p>
<p><strong>The final:</strong> Distinguish boot levels, explain the difference between service and thread, separate crash from ANR and build a timeline that does not confuse process restart with device reboot. Prerequisites: <a href="https://ftcprogrammingatlas.com/node/999493">CSE-06/07/09 — local service, Settings and applications</a> and <a href="https://ftcprogrammingatlas.com/node/999469">CSE-08 — collection of evidence through ADB</a>. The OS version remains unknown until the device is checked.</p>
<h3>1. Start, explained on layers</h3>
<p><a href="https://source.android.com/docs/core/architecture/bootloader">AOSP Bootloader overview</a> describe the role of the bootloader in the preparation and start of the kernel. <a href="https://source.android.com/docs/core/architecture/kernel">AOSP Kernel overview</a> presents the Linux base of the Android kernel. These sources provide the general model, not an exact photo of all the internal steps of a Control Hub. We do not assume partitions, kernel versions or modern update mechanisms that have not been checked on the product.</p>
<table><thead><tr><th>Layer</th><th>Conceptual role</th><th>What evidence is not enough</th></tr></thead><tbody>
<tr><td>power supply</td><td>Energy required of the device</td><td>A lit LED does not certify stable power under load.</td></tr>
<tr><td>Bootloader and kernel</td><td>Preparation and start of the basic system</td><td>A RC window doesn't identify the bootloader version.</td></tr>
<tr><td>Android and system services</td><td>The environment in which applications run</td><td>ADB available does not prove all Android features prepared.</td></tr>
<tr><td>Robot Controller</td><td>FTC application and hardware communication</td><td>The visible interface does not prove the hardware configured correctly.</td></tr>
<tr><td>DS, configuration and OpMode</td><td>Robot operation in chosen configuration</td><td>The successful pairing does not certify each mechanism.</td></tr>
</tbody></table>
<p>Each observation must be tied to the layer. If the mouse and desktop respond while RC closes, you have a local way of working, but the cause of RC remains to be investigated. If the image disappears completely, check the monitor or cable before declaring Android reboot. A symptom of display and a restart of the device are not synonyms.</p>
<h3>2. Process, activity, service and thread</h3>
<p>The process hosts the execution. An activity provides an interface, and an Android service can support the thing without its own interface. A thread is an execution thread. <a href="https://developer.android.com/develop/background-work/services">Android Services Overview</a> warns that a Service does not automatically create a separate thread and does not automatically become a separate process. Blocking operations may affect the main thread if not properly designed.</p>
<p>In a report, the service has stopped it has to identify the component and source of the statement. Don't name any Java Android service worker. It doesn't assume that an app remains healthy just because a thread looks active or a Service does any safe operation for real time. For robots it matters what route of command still works and what state the actuators have.</p>
<p>Conceptual example: a slow operation performed on the UI wire can prevent interaction, even if the process still exists. A fatal exception can end the process and all its activities. The two require different investigations: where progress is lost and where termination occurs. Arbitrary transfer of the entire code on new threads can introduce other competition issues.</p>
<h3>3. Crash, ANR and simple unavailability</h3>
<p><a href="https://developer.android.com/topic/performance/issues/crash">Android Crashes</a> Describes unexpected termination by untraceable exception or signal. For Java/Kotlin, the stack trace can identify the sequence of calls. Not every error message in the log is fatal, and a treated exception can allow the process to continue. Read the context and subsequent events.</p>
<p><a href="https://developer.android.com/topic/performance/issues/anr">Android ANRs</a> address the lack of application response, including locking the main thread and timeouts of some components. There is not a single universal threshold to apply to all FTC locks. A slow control loop, a large ping and an ANR are different concepts, even if the operator describes them all as "lag".</p>
<table><thead><tr><th>Observation</th><th>Investigation hypothesis</th><th>Useful evidence</th></tr></thead><tbody>
<tr><td>RC disappears and appears again</td><td>restarting the application or activity</td><td>Start/Determination Events and Process Identity</td></tr>
<tr><td>UI does not respond, process exists</td><td>Blockage or ANR</td><td>ANR report, stacks and context of operation</td></tr>
<tr><td>DS disconnects, RC remains visible</td><td>Communication or other degradation</td><td>DS/RC logs and local verification</td></tr>
<tr><td>Full start-up sequence re-emerging</td><td>Reboot or interrupted power supply</td><td>Identity of the boot, food and chronology session</td></tr>
</tbody></table>
<p>These are check directions, not final diagnoses. If you only have the operator's report, keep the formulation compatible with . . An incomplete log does not justify the completion of missing events through imagination. It explicitly marks what you saw, what you deduce, and what evidence might invalidate the hypothesis.</p>
<h3>4. Why the application can reappear on its own</h3>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-operating-system/operating-system-changelog">Changelogul Control Hub OS</a> document in OS 1.1.2 RC monitoring and restarting after crash or lock, with RC 6.1 requirement or later for that function. This is a documented behavior for the described combinations, not confirming the versions installed on an unknown hub.</p>
<p>A surveillance mechanism can restart the process, but does not automatically correct a deterministic error of initialization. If the same condition occurs at each start, the sequence may become: start, fail, finish, restart. This is the model of a crash loop. It does not deduce a universal recovery interval and does not treat regularity as the sole proof of a certain cause.</p>
<p>The restoration of the interface does not allow the resumption of movement. The operator must reconfirm the proper condition, pairing and configuration. The intention before the fall should not be confused with a new operating command. It checks separately the initialization conditions and the mechanisms that can maintain position or energy.</p>
<h3>5. Chronology separating restarts</h3>
<p>It records the source, time, process identity where it is available, start marking and external observations. A new PID, correlated with start events, supports the existence of a new process. Alone, the number does not tell why the old one is finished or whether the device has rebooted. PIDs can be reused; it keeps the session and the interval.</p>
<table><thead><tr><th>Relatively fictitious time</th><th>Observation</th><th>Limited conclusion</th></tr></thead><tbody>
<tr><td>12 s</td><td>Process P1: fatal error in initiation</td><td>There's evidence of termination related to that error.</td></tr>
<tr><td>27 s</td><td>P2 processes: new start marking</td><td>There is a new process instance in the synthetic file.</td></tr>
<tr><td>28 s</td><td>P2: same type of error</td><td>The defect is repeated; the original cause has not disappeared.</td></tr>
</tbody></table>
<p>The intervals are invented for exercise, with no connection to a robot or a guaranteed rate of surveillance. The difference 27−12 is 15 s between two observations, not the pure measure of an internal timer. It may include delaying the recovery, initialization and latency of the observation. It does not estimate the duration of a component without the events that delimit it.</p>
<p>To support a complete reboot, look for evidence about the boot session and system continuity, not just a window that reappears. To power, correlate with the electric path and measurements from <a href="https://ftcprogrammingatlas.com/node/999490">CSE-05</a>. For logs in different devices, keep the uncertainty of the alignment of clocks.</p>
<h3>6. Triage without erasing evidence</h3>
<ol><li>Secure the robot and stop the operation. Do not expect a new cycle of error if there is abnormal motion or heating.</li><li>Note the exact symptom and last known change: code, dependency, configuration, peripheral or power supply.</li><li>Check what remains accessible: local interface, ADB, RC, DS and hardware modules. Save each separately.</li><li>Export logs and context before new installations, cleans or resets.</li><li>Identify the first relevant event, then separate the errors in the cascade. The first visible line is not mandatory the first cause.</li><li>Choose a single check that distinguishes the assumptions. Compare with a documented reference configuration.</li></ol>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/control-hub-troubleshooting">REV Control Hub Troubleshooting</a> treats the persistent blue LED as an indication of the lack of RC communication with I/O, without turning it into a single cause. Uses the official guide for the real symptom. A status code, an Android message and a log can describe different levels of the same event.</p>
<h3>7. Recovery with success criteria</h3>
<p>Recovery means a proven return to a usable state. It may involve repairing the code, restoring a configuration or an official update procedure, depending on the evidence. Do not start with Factory Reset for an isolated application error. Keep the source, configurations, logs and versions before a change that could affect them.</p>
<p>After the intervention check the start, the absence of repeat under documented conditions, communication with DS and hardware recognition. Then follow the relevant step-by-step tests for the robot. Do not declare all validated functions because the OpMode appears in the list. explicitly keep the conditions untested and check the regress produced by the remedy.</p>
<p>"It has not been repeated in this test. It is a useful observation. "It is impossible to reappear a much stronger demonstration. Define the test and the result before running it; otherwise it is easy to consider the simple temporary disappearance of the symptom.</p>
<h3>Passive laboratory — identify drop level</h3>
<p><strong>Entry:</strong> Three fictitious files. A: Android responds locally, RC has two starts with fatal errors. B: RC remains visible, UI no longer responds and there is an ANR report. C: DS loses connection, but you don't have enough reboot evidence or electrical measurements. It doesn't reproduce defects on the robot.</p>
<ol><li>Write the confirmed observations and the remaining assumptions.</li><li>Choose the next document or passive test useful for each file.</li><li>Precise a conclusion you're not allowed to draw yet.</li><li>Define the return criterion and the expected result.</li></ol>
<p><strong>Note:</strong> To support the repetition of a RC defect, not automatically the failure of the bootloader; B requires blocking analysis, not just the search for a Java exception; C keeps the network, application and power separate. <strong>Observed result:</strong> Not performed. Unexecuted on hardware. <strong>Rollback:</strong> the analysis does not alter anything; in a real test only documented changes are restored, then the affected layers are checked.</p>


<p><strong>Glossary:</strong> bootloader — kernel starter component; kernel — system core; process — application or component execution; thread — execution thread; Service — Android component without its own UI; crash — unexpected termination by untreated error; ANR — system failure detected; crash loop — repeat failure and recovery; recovery — verified return.</p>

</section>
<section data-cse-module="CSE-19" data-atlas-language="en">
<h2>CSE-19 — HTTP servers, ports and bind conflicts</h2>
<p>An error in starting a server may occur while the Wi-Fi network also exists other functions of the device respond. The purpose of the chapter is to identify the component that tries to occupy a local endpoint, keep the evidence and check a controlled remedy. An exception with the name of a library shows the place of an operation, without automatically identifying the author of the wrong configuration.</p>
<p><strong>Pre-requisites:</strong> <a href="https://ftcprogrammingatlas.com/node/999574">CSE-16–18 — Networks and metrics</a>, plus CSE-10 from this lesson for processes and restarts. <strong>Objectives:</strong> you distinguish the HTTP route listener, you interpret BindException, you build the inventory of services and dependencies and you reproduce a local conflict. The chapter uses documentation and generic examples, without a private incident.</p>
<h3>1. Listener, port and route</h3>
<p>A TCP listener expects connections on a local endpoint. An HTTP request then uses a path such as <code>/</code> or <code>/dash</code>, to select the resource from the service. Several routes can be managed by the same listener. Adding a page does not require by definition a new server that tries to occupy the same port.</p>
<p>Conceptual example: a service accepts connections on a port and distributes requests to two handlers. This is a different model from two independent server objects that try to listen to the same endpoint. In the first case, you investigate the recording of routes; in the second, ownership and start of listeners. It does not deduce the model only from the appearance of the page.</p>
<p>The inventory must include the device, protocol, local bind address, port, library and responsible component. In the laboratory example we use loopback: the server is on the computer running the program. The loopback address of the laptop does not designate the hub.</p>
<h3>2. What BindException Says</h3>
<p><a href="https://docs.oracle.com/javase/8/docs/api/java/net/BindException.html">Java BindException</a> The documentation lists as typical situations the occupied port or a local address that cannot be attributed. It also reads the concrete message; it does not transform any BindException into the verdict "two children of Dashboard".</p>
<pre><code class="language-text">EXEMPLU DIDACTIC, nu captură și nu stack trace complet:
java.net.BindException: Address already in use
... NanoHTTPD$ServerRunnable.run(...)
</code></pre>
<p>This fragment directs the investigation to the blind. It does not offer the port alone, the owner of the existing listener or the number of processes. It completes with complete exception, the messages around, the identification of the building and the time of the start. If the address or port does not appear in evidence, keep them unknown until verification.</p>
<h3>3. NanoHTTPD is a sign of implementation</h3>
<p>In <a href="https://android.googlesource.com/platform/external/nanohttpd/+/d06acf2b280ff10d396647e3f0f0efe4a65c74af/core/src/main/java/fi/iki/elonen/NanoHTTPD.java">NanoHTTPD source stored at a fixed revision in Android</a>, ServerRunnable tries bind before the acceptance loop and retains an I/O exception to fail. This explains why a thread name or a server class can appear in the diagnostic.</p>
<p>The cited review is not declared identical to the libraries of any APK FTC. It identifies the artifact and the version actually solved in the project. A common class name can appear in different components. To assign the cause, it tracks who builds the server, who asks for the start and what endpoint it receives.</p>
<p>A restart loop can repeat the same error without clarifying the original cause. Link instance, process and build events using the CSE-10 method. The number of thread is not a universal service identifier and should not be used alone for comparisons between runs.</p>
<h3>4. Dashboard and Panels: inventory per product</h3>
<table><thead><tr><th>Documented component</th><th>Reper Control Hub</th><th>Interpretation</th></tr></thead><tbody>
<tr><td>FTC Dashboard</td><td>http://192.168.43.1:8080/dash</td><td>The port and the path are different components.</td></tr>
<tr><td>Panels</td><td>192.168.43.1:8001</td><td>Product documentation access point; confirms version.</td></tr>
<tr><td>Own server</td><td>Unknown until inventory</td><td>Don't copy the port of another unplanned service.</td></tr>
</tbody></table>
<p><a href="https://acmerobotics.github.io/ftc-dashboard/gettingstarted">Dashboard Getting Started</a> provides the URL above, and <a href="https://acmerobotics.github.io/ftc-dashboard/javadoc/com/acmerobotics/dashboard/FtcDashboard.html">FtcDashboard Javadoc</a> document attachWebServer with a WebHandlerManager. These milestones support the distinction between integrating with the server and starting a separate listener. Do not start a second instance manually just because the page does not appear.</p>
<p><a href="https://panels.bylazar.com/docs/com.bylazar.docs/Accessing%20Panels/">Panels — Accessing Panels</a> indicate the access point 8001 in the indexed content. <a href="https://ftcontrol.bylazar.com/docs/panels/overview/">Previous FTControl documentation</a> uses the same template and sends it explicitly to Panels 1.0 documentation. We do not treat the old page as a complete inventory of current plugins. A different port does not certify the full compatibility of two libraries.</p>
<h3>5. Life of a server and repeated start</h3>
<p>A server of its own must have a clear responsibility for creating, starting, stopping and treating errors. If you build it in several places, two components can consider each one to start it. If you build it in a repeated callback, the frequency of that callback becomes relevant. Check the actual route of calls before changing the port.</p>
<p>Separates the server managed by the application or library from a server you own in your own code. It does not apply the same mechanical stop rule to both. It documents the required life span: a well-defined activity, service or operation. The chapter does not prescribe a universal FTC hook for all libraries.</p>
<p>A request to stop, the completion of the thread and the release of the resource are steps that need to be verified. In the concurrent code, a boolean variable without the proper protection does not guarantee a single start. For troubleshooting, log the identity of the instance and the relevant transitions, at a limited rate, without flooding the logs.</p>
<h3>6. Reuse address and TIME_WAIT</h3>
<p><a href="https://docs.oracle.com/javase/8/docs/api/java/net/ServerSocket.html">ServerSocket</a> document SO_REUSEADDR and the TCP connection situations that remain temporarily in TIME_WAIT. The option is configured before bind, and the behavior of its modification after bind is not defined by that contract. It does not result that you can arbitrarily start two active owners of the same endpoint.</p>
<p>Therefore, activate succeeding is not a sufficient diagnosis. First determine whether you have an active listener, an incomplete stop cycle or other documented condition. Do not confuse the condition of a closed connection with a process that continues to listen. The lab below avoids data exchange and does not reproduce TIME_WAIT.</p>
<h3>7. Gradle dependencies versus active server</h3>
<p><a href="https://docs.gradle.org/current/userguide/viewing_debugging_dependencies.html">Gradle — Viewing Dependencies</a> documents dependencies and dependencyInsight for the resolved graph, dependency provenance and version selection. A library may arrive transitively, without a direct declaration in the file being inspected. Two requested versions do not automatically mean two server instances are active at runtime.</p>
<pre><code class="language-text">Exemple pentru un proiect și o variantă care au aceste nume:
./gradlew :TeamCode:dependencies --configuration debugRuntimeClasspath
./gradlew :TeamCode:dependencyInsight --configuration debugRuntimeClasspath --dependency dashboard
</code></pre>
<p>Windows uses the available wrapper, usually gradew.bat. Confirms the name of the module and the project configuration; the examples were not executed on a robot project at this stage. The Gradle report answers what was solved at the build, not who holds a socket in the installed process.</p>
<p>Do not block and do not change the SDK to delete a message without understanding the graph. Keep the commit, report, APK and installed version. If the build changes, but the robot runs a previous APK, the comparison does not test the proposed remedy.</p>
<h3>8. Local laboratory: occupied and released endpoint</h3>
<p>Python program opens a TCP listener only on <code>127.0.0.1</code>, with a temporary port chosen from the system, then try the same endpoint. It is not HTTP server, does not accept clients and does not contact the robot. <a href="https://docs.python.org/3/library/socket.html">Python socket documentation</a> for APIs and differences between systems.</p>
<pre><code class="language-python">import errno
import socket

def local_socket():
    s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    if hasattr(socket, "SO_EXCLUSIVEADDRUSE"):
        s.setsockopt(socket.SOL_SOCKET, socket.SO_EXCLUSIVEADDRUSE, 1)
    return s

with local_socket() as first:
    first.bind(("127.0.0.1", 0))
    first.listen(1)
    address = first.getsockname()
    with local_socket() as second:
        try:
            second.bind(address)
        except OSError as exc:
            assert exc.errno == errno.EADDRINUSE, repr(exc)
            print("CONFLICT_CONFIRMED")
        else:
            raise AssertionError("Expected an occupied endpoint")

with local_socket() as after_close:
    after_close.bind(address)
    after_close.listen(1)
    print("REBIND_AFTER_CLOSE_CONFIRMED")
</code></pre>
<p><strong>Expected result:</strong> confirmed conflict while the first listener is active, then successful after closing it. The number of the port is not fixed. The platform's messages and codes may differ; another error should not be reinterpreted as a success. A competing occupation by another process may affect the second stage and requires investigation, not unlimited repetition.</p>
<p><strong>Limits and returns:</strong> blocks with close sockets on exit; no permanent settings are modified. The local result demonstrates the basic mechanism in the running environment. It does not identify the owner of a port on Android and does not validate the integration of Dashboard/Panels on hardware. It does not use 8080 or 8001 for this demonstration.</p>
<h3>9. Generic Diagnosis File</h3>
<ol><li>Keep the track stack complete, the logs before the error and the identity of the build.</li><li>Identify the requested endpoint and the component that tries to bind.</li><li>Invent the listeners and the starting points; keep the unknown explicit.</li><li>Compare the dependency graph to the previously known configuration.</li><li>Apply a justified change in a working copy and check the installed APK.</li><li>Repeat the start and stop provided for by the application; confirm the necessary services and the absence of repeat errors.</li></ol>
<p>If the port does not appear in the fragment, the next task is to get it from the configuration or additional evidence. Do not guess the port in the name NanoHTTPD. If the same page answers, check which instance served it; the answer may come from the already active listener.</p>
<p>A restart that temporarily eliminates the symptom does not demonstrate the correctness of the life cycle. It keeps separate criteria for recovering access, reproducing the cause and checking the remedy. Returning to a baseline follows CSE-15, without Android deletions or undifferentiated updates as a first step.</p>
<p><strong>Glossary:</strong> bind — combination with a local endpoint; listener — socket waiting for connections; handler — component treating a request; route — HTTP path associated with a function; transitional dependence — artifact brought by another artifact; baselines — documented reference configuration.</p></section>
<section data-cse-module="CSE-22" data-atlas-language="en">
<h2>CSE-22 — Logcat and stack-trace analysis</h2>
<p>A useful log must keep the context in which the error occurred. A single red line can show the consequence of a problem, and a filter too strict can hide the event that preceded it. The chapter builds a stream of collection, reading and interpretation, with the separation of the observation of explanation.</p>
<p><strong>Pre-requisites:</strong> <a href="https://ftcprogrammingatlas.com/node/999469">CSE-21 — ADB station</a>; CSE-10 and CSE-19 from this lesson for processes and bind. <strong>Objectives:</strong> select the buffers, keep the timestamp/PID/TID, filter without losing the original and track the chain of an exception. Examples are neutral and synthetic; do not reproduce a private incident.</p>
<h3>1. Circular buffers, not permanent archive</h3>
<p><a href="https://developer.android.com/tools/logcat">Android — Logcat command-line tool</a> Describes circular buffers managed by logd. Among them, hand contains most of the application messages, system system messages, and crash information about falls. Availability of options depends on Android; starts with the device and does not involve all of the functions of a recent Android.</p>
<p>Circular means that old data can be replaced. If you have collected late, the beginning of the problem may be missing. An export without errors does not prove that there was no error; it may cover another interval, another device or other buffers. Note these limits before interpretation.</p>
<p>Do not clean the buffers as the first step of an investigation. Keep first what exists. A later controlled evidence may have its own method of collection, but do not have to destroy the only trace of the initial event.</p>
<h3>2. Explicit export on the right target</h3>
<p>In examples, ab represents the executable already identified in CSE-21, and SERIAL must be replaced by the chosen transport. The commands are documented; they have not been executed on the robot at this stage.</p>
<pre><code class="language-text">adb -s SERIAL logcat --help
adb -s SERIAL logcat -b main -b system -b crash -v threadtime -d &gt; "capture_01.txt"
adb -s SERIAL logcat -b crash -v threadtime -d &gt; "crash_01.txt"
</code></pre>
<p><a href="https://android.googlesource.com/platform/system/logging/+/refs/heads/main/logcat/logcat.cpp">Aid from the AOSP Logcat source</a> document the selection of buffers by -b and the finished export by -d. The redirection by &gt; is done by the computer shell; the example file is local. Do not confuse it with the -f option of the tool running on Android.</p>
<p>Use new names for each capture, so you don't overwrite the original. Check the order result, file existence, size and content. A created file doesn't certify the collection success: it can be empty or command can have a separate error on stderr. It also saves terminal messages.</p>
<p>Without -d, the collection can continue until you stop it. Set the interval and stop method. Do not let an unlimited session grow just to get more data. For comparison, keep the same buffers, format and conditions.</p>
<h3>3. Read metadata before message</h3>
<table><thead><tr><th>Field</th><th>Question</th><th>Limit</th></tr></thead><tbody>
<tr><td>Timestamp</td><td>When was the message recorded?</td><td>The watch and resolution are not automatically comparable to another device.</td></tr>
<tr><td>PID</td><td>What process did the message deliver?</td><td>The number alone shall not permanently identify a instance.</td></tr>
<tr><td>TID</td><td>What thread did the message send?</td><td>It does not alone represent a stable function of the application.</td></tr>
<tr><td>Tags</td><td>What component did the message label?</td><td>The name of the package is not mandatory.</td></tr>
<tr><td>Priority</td><td>At what level was it broadcast?</td><td>It's not an automatic verdict on the case.</td></tr>
</tbody></table>
<p>The threadtime format keeps date/time, PID, TID, priority, and tag. A fictitious example of the preview is <code>12-17 10:00:00.100 4200 4208 E DemoConfig</code>. The values are invented for reading; does not identify a real robot after them.</p>
<p>At a process restart, a filter fixed to the previous PID may miss the new instance. Link identifiers to start events and capture interval. For unsynchronized clocks, report intervals and uncertainty, after the CSE-20 method.</p>
<h3>4. Priorities and filters in the command line</h3>
<p>Logcat uses levels like Verbose, Debug, Info, Warning, Error and Fatal. A filter tag:Priority keeps the required level and the higher; Silent suppresses display. CLI filter is not the search language in the Android Studio window.</p>
<pre><code class="language-text">adb -s SERIAL logcat -v threadtime -d "DemoConfig:D" "*:S"
</code></pre>
<p>The example selects the demonstrative tag, not all messages in the package. Guides keep the expression with asterisk as an argument for the tool. First saves a larger capture; the selection is an analysis view. An Error filter can just remove the warning or change of condition that explains the problem.</p>
<p>In the AOSP source, --pid limits the output to a process where the option is available. Check --help on target before use. Do not interpret the absence of a post after filtering as proof that that event did not occur.</p>
<h3>5. Android Studio: other search language</h3>
<p><a href="https://developer.android.com/studio/debug/logcat">Android — View logs with Logcat</a> document View → Windows Tool → Log in and search by tag, package, process, message and level. <code>package:mine</code>, <code>is:crash</code> and <code>is:stacktrace</code> they belong to the IDE interface; they are not copied as adb options.</p>
<p>package:mine refers to the open project packages. Check the selected project and device. A tab or split panel may have another target or query. Before exporting or capturing, record what you are looking at, not only that Logcat was open.</p>
<p>Documentation also indicates that the filter acts compares time to the computer clock. If the device has another hour, a selection in the last few minutes may lead to error. Keep raw data and check the actual interval before narrowing the search.</p>
<h3>6. Stack trace is a structure</h3>
<p><a href="https://docs.oracle.com/javase/8/docs/api/java/lang/Throwable.html">Java Throwable</a> describe the exception, the snapshot of the stack, the cause and the deleted exceptions. The initial line calls the exception and the message; the frames indicate the route of the calls. Caused by introduces a chained cause, and Deleted keeps a separate exception associated with the main one.</p>
<p>The abbreviation “... N more” can represent stack frames shared with the enclosing exception. It does not necessarily mean the file was accidentally truncated. Read the exception, cause and relevant frames together. Extracting a fragment around a single word can lose this structure.</p>
<p>The deepest exception available is a technical clue, not automatically the complete cause of the incident. It must also be explained why the program arrived at that operation with those data. A framework in a library does not prove itself that the library is defective.</p>
<h3>7. A synthetic example of a causal chain</h3>
<pre><code class="language-text">EXEMPLU FICTIV — nu captură de pe Android
java.lang.IllegalStateException: Demo configuration rejected
    at demo.Loader.load(Loader.java:20)
    at demo.TraceLab.main(TraceLab.java:8)
    Suppressed: java.lang.RuntimeException: Demo cleanup warning
        at demo.Loader.cleanup(Loader.java:31)
Caused by: java.lang.IllegalArgumentException: Demo value outside range
    at demo.Validator.check(Validator.java:12)
    at demo.Loader.load(Loader.java:18)
    ... 1 more
</code></pre>
<p>The higher level exception reports rejection of the configuration. The declared cause indicates a value validation, and the Deleted message should not be confused with that cause. The next check concerns the value received and the validation rule in the appropriate building. The example does not allow deduction of the real value.</p>
<p>The same stack trace can be printed after an exception. Its presence does not alone prove the completion of the process. To claim a crash, it seeks evidence of the fall and life of the process, not just the form of the text. Nor does the absence of a Java trace exclude other types of defect.</p>
<h3>8. From code line to built-in</h3>
<p>A Loader.java:20 reference is useful only if the source corresponds to the artifact analyzed. After changes, the same line may have other content. Keep the committee, build, version and identification of the APK, according to the CSE-15. A source that compiles on the laptop does not certify the installed version.</p>
<p>If the name has been transformed by optimization or obfuscation, the analysis may require the appropriate mapping artifacts. Do not invent a missing method name. Also note the lack of line numbers or symbols as the limit of evidence. Do not change dependencies before saving the state that produced the capture.</p>
<h3>9. Causal analysis without jumps</h3>
<ol><li>Identify the affected range and the last valid behaviour observed.</li><li>Finds the first relevant change, not just the last Error displayed.</li><li>Group messages after process, thread and operation, keeping the context.</li><li>Follow the chain of exception and the operation that failed.</li><li>Formulate a hypothesis and a verification that differentiates it from alternatives.</li><li>It shall separately document the recovery of access and the validation of the remedy.</li></ol>
<p>The temporal order supports an investigation, without automatically demonstrating causality. A timeout can be the consequence of a previously stopped service. Two close messages can come from independent operations. It also keeps the explanations still possible in the CSE-20 file.</p>
<h3>Passive laboratory and teaching</h3>
<p>Analyze the fictitious example and two variants: capture contains only the IllegalStateException line; the filter keeps only the PID prior to relaunch. For each, write missing information, permitted conclusion and the next required collection. Not complete from imagination frames, PIDs or missing moments.</p>
<p><strong>Expected result:</strong> distinguish the stated cause from the top message and the Deleted message, then explain the loss of selection products. <strong>Hardware execution:</strong> Not performed. Not done. <strong>Rollback:</strong> The laboratory is on text and does not change devices. Export orders are examples to be applied to an identified target.</p>
<p>The teaching includes the original file, command and result of the collection, target, buffers, format, interval and build. The public copy excludes private data; the original kept controlled remains separate from the edited fragments for explanation. Screenshots complete the file, without replacing it.</p>

</section>
<section data-cse-module="CSE-31" data-atlas-language="en">
<h2>CSE-31 — RC application recovery and startup loops</h2>
<p>Recovery must tell you which layer is affected. Relaunching the application, returning to a previous APK and recovering the operating system have different effects. A good protocol tries to restore the function without losing the identity of the building, configurations or evidence of the initial problem.</p>
<p><strong>Pre-requisites:</strong> CSE-10, CSE-19 and CSE-22 of this lesson; <a href="https://ftcprogrammingatlas.com/node/999493">CSE-14–15</a> for recovery and baselines; <a href="https://ftcprogrammingatlas.com/node/999531">CSE-24</a> for APK and signature. No universal sequence of Android keys is published for any REV product.</p>
<h3>1. Choose the level of investigation</h3>
<table><thead><tr><th>What do you see?</th><th>What you're investigating first</th><th>What does not automatically result</th></tr></thead><tbody>
<tr><td>ADB available, RC drops</td><td>Process, except RC building</td><td>Corrupt OS</td></tr>
<tr><td>Consola responds, a web service does not start</td><td>Local Service and Endpoint</td><td>Wi-Fi malfunction</td></tr>
<tr><td>The RC PID changes</td><td>Process restart</td><td>Full Reboot</td></tr>
<tr><td>No normal way of service</td><td>Food, product and official procedure</td><td>Need for a randomly selected firmware</td></tr>
</tbody></table>
<p>A functional access path is a diagnostic resource. Keep it and use it for collection. Do not close it through a reset before you notice what you might lose.</p>
<h3>2. Minimum package before intervention</h3>
<p>Save the complete exception, the messages before, the interval and the identity of the process. Keep the relevant APK, the committee and the active configuration. If you do not have an information, mark it unknown; do not complete the installed version of the release notes.</p>
<p><a href="https://developer.android.com/tools/adb">Android — ADB</a> Provides access to the selected target; CSE-21 separates the client, server and daemon. A command that restarts the ADB server from the computer does not restart RC. CSE-22 describes the export of logs without cleaning them as a first step.</p>
<h3>3. The development mode changes the plan</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/ftc_sdk/updating/rc_app/Updating-the-RC-App.html">FIRST — Updating the RC App</a> distinguishes Android Studio from Blocks/OnBot Java. At Android Studio, TeamCode is included in the built application. Its replacement with the standard APK through an update client also replaces the included code; the project update is done in the Android Studio stream.</p>
<p>At Blocks/OnBot Java, the programs are managed separately by APK in the model described by FIRST. Neither this distinction nullifies the need for copy and inventory. Choose the procedure for the real environment, without applying the same instructions to reinstall all teams.</p>
<p>Fictitious file: after installing a standard APK, the application starts, but the team's OpMode is missing. This may be a consequence of the installed artifact, not proof that Git sources have been deleted. Check the correct source and APK before another intervention.</p>
<h3>4. Restart, reinstall and restart</h3>
<p>A restart attempts a new instance. Reinstall replaces or reinstalls an artifact according to the platform’s rules. Restore applies a backup with defined coverage. None of these means the underlying cause has been fixed. A reproducible crash may recur immediately after restarting if the build and triggering condition remain unchanged.</p>
<p><a href="https://docs.revrobotics.com/rev-hardware-client/duo/control-hub/restore">REV — Returning Control Hub Data</a> document copying and restoring files in that client's flow. It is not a complete Android image and does not automatically replace the Android Studio source. It identifies the client's generation and checks the actual archive before use.</p>
<p>The deletion of application data and uninstallation may change the state you want to investigate or restore. Do not use it to force a start without a plan for data and configurations. CSE-09 and CSE-15 explain the differences in coverage.</p>
<h3>5. Controlled Rollback</h3>
<ol><li>Identify the functionally known version and artifact.</li><li>Check the provenance, signature and installation conditions.</li><li>Keep the current state and copy the required return.</li><li>Apply the appropriate procedure to the development environment.</li><li>Confirm the actual installed version and active configuration.</li><li>Repeat the evidence that exposed the problem under defined conditions.</li></ol>
<p>An old APK with new data is not automatically a valid combination. If data compatibility is not known, mark it and use the supported procedure. Do not promise full return just because you have kept an executable file.</p>
<h3>6. RC, OS and firmware remain separate</h3>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-robot-controller-application">REV — Updating RC</a> requires coordination of RC/DS versions. <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-operating-system">Update OS</a> describe a different process, with the target product and food stored. <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-firmware">Updating Firmware</a> treat the I/O plate, including the one integrated into the Control Hub.</p>
<p>Do not install an OS image as an implicit remedy for a service that tries twice the same bin. Do not apply recovery ION to the DUO. An old product or an uncovered revision of the guide requires its procedure, not an extrapolation from the captures of a new model.</p>
<p>If an update is in progress, follow the official completion instructions. Recovery of an interrupted installation is a product-specific problem. Do not cause the interruption as a laboratory and do not invent a combination of buttons to prove that recovery is emerging.</p>
<h3>7. When the Problem Returns</h3>
<p>Compare the initial startup and subsequent relaunches: are the build, operation and data the same? A new PID indicates a new process instance in the observed context. The relaunch frequency alone does not identify the monitoring mechanism.</p>
<p>For a failed bin, CSE-19 requires endpoint and owner. For memory or ANR, CSE-23 requires the context of resources. Do not compress all these branches into reinstall RC. Choose the next test according to the evidence.</p>
<h3>8. Validation after recovery</h3>
<p>Confirm stable start, service access, DS communication, hardware configuration and required functions. Checks the repeat of the relevant start and stop cycle. A main screen without error does not certify all OpModes or all peripherals.</p>
<p>The report must separate: recovered access, sustained cause, applied remedy and past evidence. If you have only the first result, say so. Keep the remaining problems to continue.</p>
<h3>Passive laboratory</h3>
<p>Analyzes three fictitious files: RC falls with stack trace, RC starts after a standard APK but lacks OpMode, and OS does not reach a normal service path. For each choose the required layer, copy and search procedure. Explains why they do not have the same remedy.</p>
<p><strong>Hardware execution:</strong> Not performed. No devices have been restarted, APKs installed or restoration/recovery applied. The exercise keeps the unknown and requires a successful criterion for each proposed intervention.</p>

</section>
<section data-cse-module="CSE-33" data-atlas-language="en">
<h2>CSE-33 — Public case studies and cause analysis</h2>
<p>A case study is useful if you can see the connection between symptoms, evidence, intervention and outcome. It is not enough a story that ends with I changed the piece and went. The chapter uses a public experiment reported by FIRST and technical scenarios documented by FIRST/REV. These categories are labeled separately; they are not incidents observed by the authors of this lesson.</p>
<p><strong>Pre-requisites:</strong> CSE-20 for the evidence sheet, CSE-22 for logs and CSE-30–32 for isolation and recovery. No team names, private logs or internal data are entered. The purpose is the method of reasoning, not the attribution of wine.</p>
<h3>1. Public experiment: metal support for Driver Station</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/troubleshooting_wireless_at_events/troubleshooting-wireless-at-events.html">FIRST — Troubleshooting Wireless Issues at an Event</a> report a comparison with a DS phone on a metal static and a wooden table. In the reported experiment, the rate of transmissions was approximately double on the static, although the operator did not perceive the difference in response.</p>
<p><strong>Published proof:</strong> the comparison of traffic, not merely the operator's impression. <strong>Interpretation of source:</strong> the nearby metal attenuated and reflected the signal. <strong>Limit:</strong> that result does not set a universal factor twice for any support, phone or room.</p>
<p>For a local reproduction, define the devices, orientation, channel, duration and instrument. Change the support by keeping the other conditions as close as possible. If you don't measure the retransmissions, report what metric you actually measured. Don't pretend to repeat the FIRST experiment just because you compared two pins.</p>
<h3>2. Documented Problem: USB Peripheral and ESD</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/configuring/managing_esd/managing-esd.html">FIRST — Managing ESD</a> warns that an ESD event associated with the USB 2.0 port of the Control Hub can affect Wi-Fi and recommends USB 3.0 for devices like camera. This is a problem publicly described, not capturing a new incident produced in this audit.</p>
<p>A disconnection symptom is also compatible with other causes. Invent the port, the cable, the assembly and the moment; check the logs and the power supply. The transfer of the camera can also change the cable path or the request of the connector. If you have changed these elements simultaneously, the conclusion must keep the ambiguity.</p>
<p><strong>Possible prevention:</strong> mounting and routing according to the guide, with post-intervention verification. <strong>What we don't do:</strong> caused discharges, electric shocks or cable damage to generate a case. Reducing the frequency of a problem is a useful result, without automatically demonstrating the mechanism of each previous incident.</p>
<h3>3. Configuration scenario: Servo Hub identity</h3>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub/configuring-the-servo-hub-with-a-control-hub">REV — Configuring Servo Hub</a> requires unique IDs in the FTC configuration and describes the preparation of the change through the client. <a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub/troubleshooting">Troubleshooting</a> treats the difference between the device ID and the one expected to be configured.</p>

<p>This is a didactic scenario based on the documented contract. We do not have here the log of a team, the number of tests or a repair performed. A real report must include the result of reciting the ID and functional evidence, not just the intention to change it.</p>
<h3>4. Software Scenario: Standard Application and TeamCode</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/ftc_sdk/updating/rc_app/Updating-the-RC-App.html">FIRST — Update RC App</a> explains that Android Studio builds the RC app with included TeamCode. Its replacement with the standard APK replaces that artifact. Blocks/OnBot Java have a different pattern of program retention.</p>

<p>Prevention is a baseline inventory: commit, APK, versions, configuration and proof of installation. An APK called "final" does not identify the source, signature and conditions in which it was verified.</p>
<h3>5. Common file of a case</h3>
<table><thead><tr><th>Field</th><th>Required content</th></tr></thead><tbody>
<tr><td>Status</td><td>Public experiment, documented problem, scenario or observed incident</td></tr>
<tr><td>Conditions</td><td>Product, build, assembly, load and interval</td></tr>
<tr><td>Facts</td><td>Gross data and observations with sources</td></tr>
<tr><td>Assumptions</td><td>Compatible explanations and missing information</td></tr>
<tr><td>Intervention</td><td>What has actually changed</td></tr>
<tr><td>Result</td><td>Recovery, sustained cause and separate validation</td></tr>
<tr><td>Prevention</td><td>Verifiable and responsible amendment</td></tr>
</tbody></table>
<p>It does not complete the result of the description of a solution recommended by the manufacturer. Procedure available and Procedure performed with result are different states. A case with missing information remains useful if the limits are visible.</p>
<h3>6. RCA without artificial certainty</h3>
<p>Root causes analysis is looking for a sustained explanation to prevent recurrence. Repeated questions why can they organize the investigation, but it does not create evidence. A coherent story can be wrong if it jumps over an unmeasured variable.</p>
<p>Separate the trigger from the favorable conditions and the barrier that did not work. For example, a mechanical request may expose a vulnerable connection, and the lack of a post-assembly test may allow recurrence. It does not reduce the analysis to the operator has erred if the system and checks have allowed the same error.</p>
<h3>Laboratory and evaluation</h3>
<p>Choose two of the cases and complete the file. Mark explicitly what comes from the public source and what your proposal is for a local test. For the FIRST experiment, explain the difference between the operator's impression and the meter measured. For the APK scenario, separate the recovery of the application from the recovery of the source code.</p>
<p><strong>Local execution:</strong> the cases have not been reproduced on the hardware. No captures, measurements or certificates of remedy are invented. The teaching must allow another colleague to identify the source of each claim and the remaining questions.</p>

</section>
<p><strong>Validation limits:</strong> source review and synthetic examples do not certify operation on a physical robot. Device-specific tests, screenshots and version-dependent interface checks remain pending.</p>
$english$ from 7901 for 0) where project_id='ftc-main' and id=2447 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$

<section data-cse-module="CSE-10" data-atlas-language="en">$english$ from 7900 for 0) where project_id='ftc-main' and id=2447 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 1 for 243) where project_id='ftc-main' and id=2447 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2447 and entity_type='node' and field_name='content' and language='en') is distinct from '8fb7543424309730de1141584ff438ab' then raise exception 'Content changed: atlas_translations/2447'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2517 and entity_type='node' and field_name='content' and language='en') is distinct from '8983cd1752fdc96271e0165298977ae7' then raise exception 'Content changed: atlas_translations/2517'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$<h2>CSE-24 — APK, Gradle, manifests and dependency conflicts</h2>
<p>The building, installation and operation on the robot are three different checks. A problem solved in the source can remain on the device if the new APK did not get there. An APK installed successfully can still have a configuration or a misbehaviour. The chapter links the graph of dependencies to the final artifact and the plan of return.</p>
<p><strong>Pre-requisites:</strong> Maven coordinates and the graph in this lesson, <a href="https://ftcprogrammingatlas.com/node/999493">CSE-15 — baseline</a> and <a href="https://ftcprogrammingatlas.com/node/999530">CSE-19 — runtime conflict</a>. We do not update libraries in a robot project for this example; we prepare the diagnostic method.</p>
<h3>1. Separate the failure steps</h3>
<table><thead><tr><th>Step</th><th>Example of question</th><th>Evidence required</th></tr></thead><tbody>
<tr><td>Resolve</td><td>Where did the artifact come from?</td><td>Repository, coordinates and Gradle report</td></tr>
<tr><td>Compilation</td><td>Does the used API exist?</td><td>First error and variant classpath</td></tr>
<tr><td>Packaging</td><td>Are there duplicate classes or incompatible manifests?</td><td>Task report and the artifacts involved</td></tr>
<tr><td>Install</td><td>Is the identity and signature up to date?</td><td>Installation message and the identified APK</td></tr>
<tr><td>Runtime</td><td>Does the component start and function?</td><td>Logs and functional test</td></tr>
</tbody></table>
<p>It uses the first relevant failure of the stage. An exception after start is not the same problem with a duplicate class in build. A failed download is not a logical error in TeamCode. Separation reduces the number of unnecessary changes.</p>
<h3>2. The required version and the chosen version</h3>
<p><a href="https://docs.gradle.org/current/userguide/viewing_debugging_dependencies.html">Gradle — Viewing Dependencies</a> shows dependencies and dependencyInsight for artifact provenance and selection. Direct and transitive declarations can request different versions. Read the report for the relevant configuration; a build-file line is not a complete runtime inventory.</p>
<pre><code class="language-text">Exemple pentru un proiect care are modulul și configurația indicate:
./gradlew :TeamCode:dependencies --configuration debugRuntimeClasspath
./gradlew :TeamCode:dependencyInsight --configuration debugRuntimeClasspath --dependency GROUP:ARTIFACT
</code></pre>
<p>GROUP:ARTIFACT is a mark to replace, not a real library. On Windows it uses the available wrapper. Confirms the name of the configuration in the project. A report for another variant may be correct and however irrelevant for the APK investigated.</p>
<p>Factual example: The code requires library A, and A brings B. The direct addition of another version B can change the selection. It does not automatically result in two active copies of the same library. Neither the choice of a single version demonstrates binary compatibility with all components.</p>
<h3>3. An exclusion must have a reason</h3>
<p>Removing a transitional dependency can eliminate a necessary implementation. Before deleting, document the unwanted artifact, the path through which it enters and the component that replaces it. If there is no compatible replacement, you can move the failure from packaging to runtime.</p>
<p>Don't solve a conflict just by putting the latest version everywhere. Changing Gradle, Android Gradle Plugin, JDK, SDK FTC and libraries in the same intervention produces many variables. For a real migration, read the requirements of each component and keep a rebuildable reference configuration.</p>
<h3>4. The final manifesto is the result of the combination</h3>
<p><a href="https://developer.android.com/build/manage-manifests">Android — Manage manifest files</a> explains the combination of application manifests, variants and libraries. The file you edit is not necessarily the only source of the result manifest. A service or permission may come from a library.</p>
<p>Inspect the outcome of the variant and the matching report. If an unexpected component appears, track the origin. Do not delete statements randomly only because their name does not appear in TeamCode. A matching rule must be linked to the concrete conflict and the library contract.</p>
<p>In the diagnostic file separates the app identifier from the visible name and source namespace. Two projects with different names can produce artifacts with the same installation identity. Folder name is not a sufficient check.</p>
<h3>5. Inspect the APK</h3>
<p><a href="https://developer.android.com/tools/apkanalyzer">Android — apkanalyzer</a> document the inspection of the identity, version, manifest and APK content. These commands look at a file, not what automatically runs on the robot.</p>
<pre><code class="language-text">apkanalyzer apk summary "app-demo.apk"
apkanalyzer manifest print "app-demo.apk"
</code></pre>
<p>Keep the file exactly analyzed, track and print it, then link it to the build and proof of installation. A readable versionName can be repeated between builds. A file print identifies that content, without demonstrating only the functional correctness.</p>
<h3>6. Signature and updating</h3>
<p><a href="https://developer.android.com/studio/publish/app-signing">Android — Sign your app</a> explains the role of the certificate in updating the application. Compatible signature is a relevant condition, along with identity and other rules of installation. An APK compiled on another station can use a different key; check the message exactly before conclusions.</p>
<p><a href="https://developer.android.com/tools/apksigner">apksign</a> allows verification of the signature. An example of inspection is <code>apksigner verify --print-certs "app-demo.apk"</code>. We do not publish private keys or passwords. Verification of the certificate does not start the application and does not test the mechanisms.</p>
<p>Uninstallation to overcome an incompatibility may affect the application data. It is not a neutral operation equivalent to recompilation. Link any actual copying intervention and CSE-15 restoration procedure. In this lot no robot applications have been installed, uninstalled or signed.</p>
<h3>7. Upgrading and rollback plan</h3>
<ol><li>Saves the known committee, versions, configurations and artifact.</li><li>Define the problem that change solves.</li><li>Check the requirements and APIs affected.</li><li>Change a justified group of components into a working copy.</li><li>Compare graph, manifest and build.</li><li>Only then do they check the installation and the functional samples on the confirmed target.</li></ol>
<p>The rollback of the source and rollback of the installed application are different actions. The changed data or configurations may require your own plan. If you do not know the compatibility of an old version with the new data, you do not promise full return only by copying an APK.</p>
<p>A build cache can speed up reconstruction; it is not the project history. It does not erase all caches before saving messages and reports. An intervention on the cache must test a concrete hypothesis, without replacing the analysis of dependencies.</p>
<h3>Passive laboratory — three files</h3>
<p><strong>A:</strong> The synchronisation of dependencies fails before compilation. <strong>B:</strong> The APK is produced, but the update is refused because of the certificate. <strong>C:</strong> installation succeeds and then a service falls on start. For each, identify the stage, missing evidence and a modification that would be premature.</p>
<p>No invented version numbers are needed to solve the exercise. <strong>Expected result:</strong> Three separate plans. <strong>Actual execution:</strong> Not performed. Not done; the commands are examples and require a real project or APK. The exercise does not change SDK, keys or devices.</p>


</section>
<p><strong>Validation limits:</strong> source review and synthetic examples do not certify operation on a physical robot. Device-specific tests, screenshots and version-dependent interface checks remain pending.</p>
$english$ from 7598 for 0) where project_id='ftc-main' and id=2517 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$

<section data-cse-module="CSE-24" data-atlas-language="en">$english$ from 7597 for 0) where project_id='ftc-main' and id=2517 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 1 for 287) where project_id='ftc-main' and id=2517 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2517 and entity_type='node' and field_name='content' and language='en') is distinct from '4e5b10eea2707804dbcd3ad68d5e5537' then raise exception 'Content changed: atlas_translations/2517'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999573) is distinct from '35ca46bf41ad1890d402bd1fbaa16d51' then raise exception 'Content changed: atlas_nodes/999573'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $english$$english$ from 20917 for 257) where project_id='ftc-main' and id=999573;
update public.atlas_nodes set content=overlay(content placing $english$$english$ from 19991 for 607) where project_id='ftc-main' and id=999573;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999573) is distinct from '283c2b1d7a4293d13a2ca90b6b2b1f81' then raise exception 'Content changed: atlas_nodes/999573'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=3018 and entity_type='node' and field_name='content' and language='en') is distinct from '1915e7c4f50197cba8d8e164beaf7db2' then raise exception 'Content changed: atlas_translations/3018'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$

<section data-cse-module="CSE-04" data-atlas-language="en"><h2>CSE-04 — Driver Hub as an operator console</h2>
<p><strong>Targets.</strong> Separate the Android device, DS application, USB inputs and connection to the robot. Prepare a checkable configuration form and demonstrate motionless return after a problem. Prerequisites: <a href="https://ftcprogrammingatlas.com/node/999586">System architecture</a> and the starting protocol of this lesson.</p>
<h3>Four questions before any change</h3>
<p>Is the device enough in Android? Does the DS application remain open? Is it associated with the correct robot? Does the operator get into the expected program enough? Each question checks another border. A lit screen does not demonstrate the connection with the RC. A connected RC does not demonstrate that you chose the correct OpMode. A recognized entry does not demonstrate that the logic of the subsystem allows the movement.</p>
<p>It writes the comments before turning them into explanations: DS has closed when we introduced the controller is more precise than USB defect. Gamepad appears on slot two is different from gamepad is not detected. The precision of the formulation helps you choose a single relevant check.</p>
<h3>Initial configuration and configuration for robots</h3>
<p>The REV start guide describes the initial connection to an internet network, data and time checking and software preparation. This is a different connection context for robot operation. A school network that allows navigation on a laptop may have restrictions for device downloads. Source: <a href="https://docs.revrobotics.com/duo-control/menu/driver-hub-gs">REV — Getting Started with Driver Hub</a>.</p>
<p>In the form, it separates "preparation and updating" from "operation". The first may require access to external resources; the second requires contact with the right robot and compliance with the rules of the event. The presence of the Internet is not the criterion that proves the control of the robot. After preparation, it explicitly confirms the DS target and the RC state.</p>
<p>It does not automatically install all updates before a match. When preparing, it checks compatibility, power, backups and reset time. The event follows the official requirements and requests of the staff. An initial installation guide is not a universal checklist for changing versions in pit.</p>
<h3>Setup sheet without menu inventing</h3>
<table><thead><tr><th>Element</th><th>What you're recording</th><th>What to check after change</th></tr></thead><tbody>
<tr><td>OS and DS</td><td>Versions observed separately</td><td>Start-up, application opening and RC compatibility</td></tr>
<tr><td>Connection</td><td>Target robot and association method, without public passwords</td><td>DS is connected to the intended system</td></tr>
<tr><td>Gamepad</td><td>Model, port and slot allocated</td><td>Entry appears on the correct user</td></tr>
<tr><td>Sound</td><td>The selected level and the hearing test</td><td>The indication shall be heard under the conditions of the operating area</td></tr>
<tr><td>Date and time</td><td>Observed value and reference used</td><td>Logs can be linked without assuming the watch</td></tr>
</tbody></table>
<p>We do not assume here that all versions have the same menus or implicit values. For a screen tutorial the OS version and the application must be identified, then capture the real screens. If you do not have that proof, note what you have noticed and what remains unconfirmed. Do not change the limitations of background processes or other advanced Android options as a universal remedy.</p>
<h3>Sound: additional clue, no performance measure</h3>
<p>Choose an audible volume for app warnings in the operating environment and basically check a normal clue without causing a defect. In a noisy environment a high, even maximum, level may be useful if it is appropriate and does not bother. This is a recommendation for use, not an implicit documented value for each version.</p>
<p>The volume does not increase communication speed and does not reduce latency. Visual confirmation remains necessary, including for operators who cannot use audio signals. The sound of the Hub Driver must be documented separately from the sound of the Hub Control or of a monitor connected by HDMI; setting one does not prove the other's condition.</p>
<h3>Gamepad: recognition, attribution, observation</h3>
<p>FIRST documents the allocation of F310 via START+A for user one and START+B for user two. The DS index and the change of value from a passive OpMode checks different steps. After disconnecting it may be necessary to reassign. Read the appropriate instructions to the controller model: <a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/troubleshooting_common_issues/troubleshooting-common-issues.html">FIRST — troubleshooting gamepads</a>.</p>
<p>Connect the controller with the stickers in the neutral position. FIRST describes a possible incorrect calibration of the neutral if the stickers are moved to the connection; procedure indicates stopping the OpMode and reconnecting with the free stickers. Do not try to mask a connection problem in the code before checking it. Do not change theband randomly just because the robot is moving unexpectedly.</p>
<p>A good test separates all the necessary axes and buttons. If a button appears on gamepad2 instead of gamepad1, investigates the assignment before reinstallation. If the values are correct, but the mechanism does not respond, follow the program conditions on RC. Do not automatically transfer the diagnosis from the operators to the robot's side.</p>
<h3>Recovery does not end when the screen reappears</h3>
<p>REV distinguishes Power Off from Hard Reboot; none should be confused with factory reset. Use the procedure for the observed symptom and keep logs before operations that may lose evidence. <a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/driver-hub-troubleshooting">REV — Driver Hub Disordershooting</a>.</p>
<p>After return, check the application, target robot, configuration, OpMode and assigning controllers. It does not assume that an interrupted command needs to be automatically restarted. A robot may now have another physical position, and a mechanism may require reference verification before receiving a target.</p>
<p>Define separate criteria: the device starts; the application remains open; the association is correct; the controller is read; the passive program sees the entry; the approved operating test passes. Each check mark has its own proof. It went after restart . It does not identify only the original cause.</p>
<h3>Laboratory CSE-04 — handing over the console to a colleague</h3>
<p><strong>Input.</strong> Driver Hub, compatible controller, version file and a passive OpMode that doesn't control actuators. Prerequisites: prepared area, safe robot and established workshop surveillance. Don't cause disconnections during movement.</p>
<ol><li>Record OS, DS version and RC version separately. Identify the initial status, without passwords or private data in public material.</li><li>Confirm the target robot and the application used. It shows which clue checks the link and which clue checks the gamepad.</li><li>Assign the controller to the intended slot. In the passive program, verify button press and release in the expected slot, then check the required axes.</li><li>Check the audibility of a normal clue and note the conditions. Record the equivalent visual method; do not use the sound as the only confirmation.</li><li>Stop the program. A colleague re-reads the preparation using only the file and explains where it would stop if the target or slot were wrong.</li></ol>
<p><strong>Expected result.</strong> A repeatable handover with separate states and evidence. <strong>Observed.</strong> To be completed only after the test; this general example does not have registered hardware validation. <strong>Rollback.</strong> Turn off the OpMode, keep the configuration known and restore the settings changed in the lab according to the file. If the versions or connections have changed, run the return checks before any move.</p>
<p><strong>Glossary.</strong> Attribution: association of controller with user of DS. Pairing: association with RC. Baseline: combination of versions and configurations verified. Recovery: return in a confirmed state, not simple disappearance of message. Source of a log: device and application that produced it.</p></section>
<p><strong>Validation limits:</strong> source review and synthetic examples do not certify operation on a physical robot. Device-specific tests, screenshots and version-dependent interface checks remain pending.</p>$english$ from 10040 for 0) where project_id='ftc-main' and id=3018 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 1 for 212) where project_id='ftc-main' and id=3018 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=3018 and entity_type='node' and field_name='content' and language='en') is distinct from '3d11c44807d26119faab16211066256a' then raise exception 'Content changed: atlas_translations/3018'; end if; end $guard$;
commit;

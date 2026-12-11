-- Publish the English Android Studio lesson and its reader attachment captions.
begin;

do $validate_source$
begin
  if not exists (
    select 1 from public.atlas_nodes
    where project_id = 'ftc-main' and id = 999469
      and md5(content) = '62883f8b1b597ee9f596854ebac76920'
  ) then
    raise exception 'The Romanian source for the Android Studio lesson has changed';
  end if;
end
$validate_source$;

insert into public.atlas_translations
  (project_id, entity_type, entity_id, field_name, language, value, content_format)
values (
  'ftc-main', 'node', 999469, 'content', 'en',
  $english$<h2>Android Studio for FTC — Interface and Workflow</h2>
<p><strong>Before:</strong> <a href="https://ftcprogrammingatlas.com/node/999032" target="_blank" rel="noopener noreferrer">Introduction to FTC Programming</a>. <strong>Next:</strong> <a href="https://ftcprogrammingatlas.com/node/999470" target="_blank" rel="noopener noreferrer">Java Basics for FTC</a>. For a deeper look at dependencies and versions, see <a href="https://ftcprogrammingatlas.com/node/999531" target="_blank" rel="noopener noreferrer">Gradle &amp; Maven</a>. You can start this lesson without it.</p>
<p>The previous lesson introduced Java, Android Studio, the FTC SDK, and TeamCode. Here you will use Android Studio in a typical FTC programming session. You will open the project, find TeamCode, make Java packages and classes, switch between projects, and deploy to a Control Hub over USB or Wi-Fi.</p>
<blockquote><p><strong>Visual walkthrough.</strong> The screenshots show an FTC project in Android Studio. Menu names and controls may vary by version.</p></blockquote>

<h2>1. Start on the Welcome Screen</h2>
<p>When Android Studio starts without an open project, the <strong>Welcome Screen</strong> offers three useful options:</p>
<ul>
<li><strong>Open</strong> loads an existing project from your computer.</li>
<li><strong>Get from VCS</strong>, or the version-control option, clones a Git repository.</li>
<li><strong>Recent Projects</strong> lets you reopen a project you used before.</li>
</ul>
<h3>Open the FTC project</h3>
<ol>
<li>Click <strong>Open</strong>.</li>
<li>Go to the FtcRobotController repository folder or your team's repository folder.</li>
<li>Select the project root, the folder containing the Gradle project files and TeamCode.</li>
<li>Wait for Gradle sync and indexing.</li>
</ol>
<blockquote><p>Open the full project root so Android Studio can see the complete Gradle build. Opening TeamCode on its own leaves out the surrounding project configuration.</p></blockquote>
<p>You can also open a project using <strong>File → Open</strong>.</p>
<div data-atlas-embed="media" data-atlas-id="282"></div>

<h2>2. Read the Android Studio interface</h2>
<p>Most FTC sessions use a few parts of the IDE repeatedly:</p>
<ul>
<li><strong>Project</strong> shows the files and modules.</li>
<li><strong>Editor</strong> is the central area for writing code.</li>
<li><strong>Tabs</strong> show open files.</li>
<li><strong>Toolbar</strong> contains Run, Debug, the run configuration, and the device selector.</li>
<li><strong>Terminal</strong> runs Git, ADB, Gradle, and other commands.</li>
<li><strong>Build</strong> shows build tasks, compiler output, and errors.</li>
<li><strong>Logcat</strong> shows Android logs for crashes and runtime investigation.</li>
<li><strong>Device Manager</strong> lists Android devices and related tools.</li>
</ul>
<div data-atlas-embed="media" data-atlas-id="281"></div>

<h2>3. Choose the right Project view</h2>
<p>The Project tool window offers views such as <strong>Android</strong> and <strong>Project</strong>. <strong>Project</strong> follows the actual folder structure, which helps when you are learning where files live. <strong>Android</strong> groups files by their role and may present them differently from your file manager.</p>
<p>To reopen the tool window, choose <strong>View → Tool Windows → Project</strong>.</p>

<h2>4. Find the team's code</h2>
<p>In the standard FTC project, follow this path:</p>
<ol>
<li><strong>TeamCode</strong></li>
<li><strong>src</strong></li>
<li><strong>main</strong></li>
<li><strong>java</strong></li>
<li><strong>org.firstinspires.ftc.teamcode</strong></li>
</ol>
<p>This is where most team code belongs, including TeleOp, Autonomous, subsystems, utilities, constants, vision, and path-following classes.</p>
<div data-atlas-embed="media" data-atlas-id="284"></div>

<h2>5. Organize Java code into packages</h2>
<p>A team can use packages such as <strong>teleop</strong>, <strong>auto</strong>, <strong>subsystems</strong>, <strong>hardware</strong>, and <strong>util</strong>. Each package is part of Java's namespace and is represented in the folder structure.</p>
<ol>
<li>Right-click the parent package or Java source location.</li>
<li>Choose <strong>New → Package</strong>.</li>
<li>Enter the package name.</li>
<li>Check that it appears in the intended source set.</li>
</ol>
<div data-atlas-embed="media" data-atlas-id="285"></div>
<blockquote><p>Use Java packages to organize classes so Android Studio can manage their names and imports.</p></blockquote>

<h2>6. Create a Java class</h2>
<p>Android Studio can generate the class declaration and package statement for you.</p>
<ol>
<li>Right-click the destination package.</li>
<li>Choose <strong>New → Java Class</strong>.</li>
<li>Enter a name such as <strong>DriveTeleOp</strong>.</li>
<li>Choose the appropriate type, usually <strong>Class</strong>.</li>
<li>Check that <strong>DriveTeleOp.java</strong> appears in the correct package with its <code>package</code> declaration.</li>
</ol>
<p>The Android Developers guide linked below shows the same workflow from the Project tool window.</p>
<div data-atlas-embed="media" data-atlas-id="286"></div>
<div data-atlas-embed="media" data-atlas-id="287"></div>

<h2>7. Rename, move, and delete with Refactor</h2>
<p>When a class is used elsewhere, Android Studio's <strong>Refactor</strong> actions can update affected references, package declarations, and imports. Review the proposed changes before applying them.</p>
<ul>
<li><strong>Rename</strong> changes a symbol and its references.</li>
<li><strong>Move</strong> relocates a class and can update the package and imports.</li>
<li><strong>Safe Delete</strong> checks for uses before deleting a symbol.</li>
</ul>

<h2>8. Switch between projects</h2>
<p>Keep the current season's project and an older project open in separate windows when you need both. To switch, use <strong>File → Open</strong>, <strong>File → Open Recent</strong>, or close the current project and return to the Welcome Screen. Choose <strong>New Window</strong> at the prompt if you want to keep the current window open.</p>

<h2>9. Wait for Gradle sync and indexing</h2>
<p>On a first open, Android Studio may download dependencies, synchronize Gradle, and index the project for code completion and inspections. Imports can temporarily appear red while these tasks run. Check the Gradle sync result before troubleshooting an apparently missing SDK class.</p>
<div data-atlas-embed="media" data-atlas-id="283"></div>

<h2>10. Distinguish Build, Run, and Deploy</h2>
<h3>Build</h3>
<p>Gradle compiles source files, processes resources, and runs the selected build tasks. Use Build to verify compilation without installing anything on the robot. A successful APK build produces an installable Android package.</p>
<div data-atlas-embed="media" data-atlas-id="288"></div>
<h3>Run</h3>
<p>Run uses the selected configuration, builds what is required, and attempts to install and launch the app on the selected device. In FTC, the target is usually a Control Hub or another Robot Controller device.</p>
<h3>Deploy</h3>
<p>In everyday FTC usage, deploying means installing the Robot Controller app that contains your current TeamCode on the intended robot.</p>
<blockquote><p>Use Build output to check compilation and Run output to check installation. Use Driver Station to check that the expected OpMode is available and running.</p></blockquote>
<div data-atlas-embed="media" data-atlas-id="289"></div>
<h3>Where did the process stop between Build and INIT?</h3>
<p>Suppose Driver Station is connected to Hub A. Hubs A and B both start on version 1. You have changed the marker in <code>Deploy Check</code> and expect to see version 2. Check a different piece of evidence at each stage.</p>
<table><thead><tr><th>What you see</th><th>What to check next</th></tr></thead><tbody>
<tr><td>Build fails.</td><td>Open Build Output and find the first relevant error that identifies a file or a task. This attempt did not produce a new APK.</td></tr>
<tr><td>Build succeeds and A still shows version 1.</td><td>Check that you ran the TeamCode configuration and that Run output confirms installation on A. Compare the device in Android Studio with the hub connected to Driver Station.</td></tr>
<tr><td>Installation succeeds on B while A shows version 1.</td><td>The build was installed on a different device. Select A and deploy to it.</td></tr>
<tr><td>You confirm installation of version 2 on A, but the test is missing from the TeleOp list.</td><td>Check that the class is in the compiled TeamCode source set, has <code>@TeleOp</code>, and has no <code>@Disabled</code> left over from a copied sample.</td></tr>
</tbody></table>
<p>When your OpMode appears in the list, press INIT before looking for its marker in telemetry. The list confirms registration. The marker confirms that the expected revision of the OpMode ran. A <code>device</code> row in <code>adb devices</code> confirms ADB connectivity. Use Run output to verify installation separately.</p>
<p><strong>Practice.</strong> If B receives version 2 while Driver Station stays connected to A, predict the version you will see after INIT. Now assume A receives version 2 but the test has <code>@Disabled</code>. What can you check to verify installation when telemetry from the test is unavailable?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ftc-deploy-checkpoint">Explore the build, device target, and OpMode availability in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999032">Return to the Deploy Check example</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/android_studios.pdf#page=173">FIRST · Sample OpModes</a></p>

<h2>11. Select and identify the Control Hub</h2>
<p>The device selector in the toolbar lists deployment targets Android Studio can use. If the Control Hub is missing, check whether ADB can see it first.</p>
<div data-atlas-embed="code" data-atlas-id="1848"></div>
<p>If the list contains only the header, ADB has no devices to show.</p>
<div data-atlas-embed="media" data-atlas-id="292"></div>
<h3>Read the ADB device list</h3>
<table><thead><tr><th>What you see</th><th>What it means and what to check</th></tr></thead><tbody>
<tr><td>A row ending in <code>device</code></td><td>ADB can communicate with that device. Check that you selected the correct Control Hub.</td></tr>
<tr><td>Only the list header</td><td>Check hub power and the USB data cable and port, or check the connection to the hub network.</td></tr>
<tr><td><code>offline</code></td><td>ADB knows about the target, but the connection is unresponsive. Check the link and reconnect.</td></tr>
<tr><td><code>unauthorized</code></td><td>Check ADB authorization on the device, especially when connecting to a phone.</td></tr>
<tr><td>The terminal cannot find <code>adb</code></td><td>Locate the executable in Android SDK platform-tools. The integrated terminal inherits its shell's PATH. Use the full executable path or configure PATH.</td></tr>
</tbody></table>
<p>Here is an illustrative device list:</p>
<pre><code>List of devices attached
192.168.43.1:5555    device</code></pre>

<h2>12. Deploy over USB</h2>
<p>USB is a straightforward starting point for the first setup:</p>
<ol>
<li>Power the Control Hub from the robot battery.</li>
<li>Connect your laptop to the hub's USB-C port with a USB cable that carries data. Keep the Control Hub on its normal battery supply during the procedure.</li>
<li>Wait for the operating system and ADB to detect the hub.</li>
<li>Choose that hub in the device selector.</li>
<li>Press Run.</li>
<li>Check that build and installation succeeded.</li>
</ol>
<p>If Windows cannot see the device, check the USB drivers and cable. Android Studio also provides <strong>Tools → Troubleshoot Device Connections</strong>.</p>

<h2>13. Connect to a REV Control Hub with wireless ADB</h2>
<p>FIRST documents the Control Hub's wireless ADB connection on port <strong>5555</strong>.</p>
<ol>
<li>Power on the Control Hub.</li>
<li>Connect the laptop to the hub's <strong>Program &amp; Manage</strong> Wi-Fi network.</li>
<li>Optionally open the hub's connection page at <strong>192.168.43.1:8080</strong> to confirm which network you are using.</li>
<li>Open Android Studio's terminal.</li>
<li>Run the ADB connection command below.</li>
<li>Check that the intended hub appears in the device selector.</li>
</ol>
<div data-atlas-embed="code" data-atlas-id="1849"></div>
<blockquote><p>Use this address while connected to your team's Control Hub network. Your home or school network is a separate network.</p></blockquote>
<h3>Reference video: wireless ADB</h3>
<p>The REV Robotics video shows how the hub's network, the ADB address, and the deployment target fit together. For current setup details, use the accompanying FIRST instructions, since the video may show an older interface.</p>
<div data-atlas-embed="media" data-atlas-id="313" contenteditable="false"></div>
<p><a href="https://www.youtube.com/watch?v=yFbMWZbwuhQ" target="_blank" rel="noopener noreferrer">Watch on YouTube</a> · <a href="https://www.revrobotics.com/rev-35-1906/" target="_blank" rel="noopener noreferrer">Official REV resources</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/managing_control_hub/Managing-a-Control-Hub.html#connecting-to-the-control-hub-using-wireless-adb" target="_blank" rel="noopener noreferrer">FIRST wireless ADB instructions</a>.</p>

<h2>14. Android Studio's Wi-Fi pairing option</h2>
<p><strong>Pair Devices Using Wi-Fi</strong> is Android Studio's workflow for devices that support Android 11 or later wireless debugging. It can pair using a QR code or a pairing code.</p>
<p>On the FTC Control Hub, follow FIRST's documented workflow: join the <strong>Program &amp; Manage</strong> network and use the ADB connection on port <strong>5555</strong>. Both workflows use ADB and have different setup steps.</p>

<h2>15. Optional ADB Wi-Fi plugin</h2>
<p>A third-party tool such as <strong>ADB Wi-Fi</strong> by Yury Polek can provide a graphical interface for connecting.</p>
<ol>
<li>On Windows or Linux, open <strong>File → Settings → Plugins</strong>.</li>
<li>Open the <strong>Marketplace</strong>.</li>
<li>Find <strong>ADB Wi-Fi</strong>.</li>
<li>Check compatibility, install the plugin if you choose to use it, and restart the IDE if requested.</li>
<li>Open the ADB Wi-Fi tool window and use Connect.</li>
</ol>
<p>The official terminal method, <strong>adb connect 192.168.43.1:5555</strong>, works independently of the plugin.</p>
<div data-atlas-embed="media" data-atlas-id="290"></div>

<h2>16. Use the Android Studio terminal</h2>
<p>The integrated terminal usually opens in the project folder. Check the current directory before running repository commands. Use it for Git, ADB, Gradle, project scripts, and quick diagnostics.</p>
<div data-atlas-embed="media" data-atlas-id="291"></div>

<h2>17. Diagnose a failed build</h2>
<p>Open the <strong>Build</strong> tool window when Run fails during compilation. Find the first relevant error above the final <code>BUILD FAILED</code> message.</p>
<p>Common causes include a missing semicolon, a class name that differs from its filename, an import that cannot be resolved, a nonexistent method or variable, an incomplete Gradle sync, or an API missing from the selected SDK version.</p>

<h2>18. Use completion and Quick Fix</h2>
<p>Android Studio can suggest classes and methods, add imports, flag type errors, generate methods, refactor code, navigate to definitions, and show documentation and type information.</p>
<p>When a name appears in red, inspect the Quick Fix suggestions and check which package and dependency they refer to before adding imports.</p>

<h2>19. A typical FTC programming session</h2>
<ol>
<li>Open the correct project.</li>
<li>Wait for Gradle sync if needed.</li>
<li>Connect to the Control Hub over USB or wireless ADB.</li>
<li>Verify the target in the device selector.</li>
<li>Edit the code in TeamCode.</li>
<li>Use Build when you want to check compilation.</li>
<li>Press Run to build and deploy to the selected device.</li>
<li>Check Driver Station and select the intended OpMode.</li>
<li>Test it.</li>
<li>Read telemetry and logs.</li>
<li>Change one thing and repeat the test.</li>
<li>Commit when you reach a verified state.</li>
</ol>
<blockquote><p>Edit, build, deploy, test, observe, and repeat.</p></blockquote>

<h2>20. Common first-session mistakes</h2>
<ul>
<li>Opening TeamCode as its own project instead of opening the FTC project root.</li>
<li>Assuming that a file hidden by Android view has disappeared from disk.</li>
<li>Making generic folders where the code needs Java packages.</li>
<li>Moving or renaming classes in File Explorer without updating the package and imports.</li>
<li>Pressing Run without checking the selected device.</li>
<li>Interpreting a successful build as proof of installation on the robot.</li>
<li>Attempting wireless ADB without joining the Control Hub network.</li>
<li>Following Android phone Wi-Fi pairing steps for a Control Hub.</li>
<li>Depending on a plugin without knowing the basic ADB command.</li>
<li>Ignoring the Build tool window when looking for a compiler error.</li>
</ul>

<h2>21. References</h2>
<ul>
<li><a href="https://developer.android.com/studio/projects" target="_blank" rel="noopener noreferrer"><strong>Android Developers — Projects overview</strong></a></li>
<li><a href="https://developer.android.com/studio/write/create-java-class" target="_blank" rel="noopener noreferrer"><strong>Android Developers — Create a Java class</strong></a></li>
<li><a href="https://developer.android.com/studio/run/device" target="_blank" rel="noopener noreferrer"><strong>Android Developers — Run apps on a hardware device</strong></a></li>
<li><a href="https://developer.android.com/tools/adb" target="_blank" rel="noopener noreferrer"><strong>Android Developers — ADB</strong></a></li>
<li><a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/managing_control_hub/Managing-a-Control-Hub.html" target="_blank" rel="noopener noreferrer"><strong>FTC Docs — Managing a Control Hub</strong></a></li>
<li><a href="https://github.com/y-polek/ADB-Wi-Fi" target="_blank" rel="noopener noreferrer"><strong>ADB Wi-Fi plugin — project page</strong></a></li>
</ul>
<h3>Illustrated manual</h3>
<p>Download the <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/android_studios.pdf" target="_blank" rel="noopener noreferrer">FIRST Android Studio Manual (PDF)</a> for offline reference. Check the edition and SDK requirements before installing anything.</p>
<h2>Review</h2>
<ul>
<li>Open the <strong>FTC project root</strong> and use the <strong>Project</strong> tool window to navigate.</li>
<li>Create Java packages and classes. Use Refactor when changing references.</li>
<li>Build verifies compilation. Run deploys the app to the selected device.</li>
<li>Verify that the correct Control Hub appears in the device selector.</li>
<li>For the FTC wireless workflow, join the hub network and run <strong>adb connect 192.168.43.1:5555</strong>.</li>
<li>The ADB Wi-Fi plugin is optional.</li>
<li>When builds fail, check Build Output and Gradle sync.</li>
</ul>
<p>Once this workflow is familiar, continue with <strong>Java Basics for FTC</strong> or the <strong>OpModes and FTC SDK</strong> lesson.</p>

<!-- atlas-team-workflow-git-training -->
<h3>After moving or copying TeamCode files in File Explorer</h3>
<ol>
<li>Save any open edits and open the project root. In <strong>Project</strong> view, find the files under <code>TeamCode/src/main/java</code> or the intended source set. Check the class name, <code>package</code> declaration, imports, and duplicate files. Use <code>git status --short</code> to see which files Git reports as changed, added, or deleted.</li>
<li>Let the IDE reload files changed on disk. If you changed <code>build.gradle</code>, <code>settings.gradle</code>, a version catalog, or dependencies, use <strong>Sync Project with Gradle Files</strong>. For Java edits, first check that the IDE sees the files, then build using the Gradle Wrapper. Start with the first relevant error in Build Output.</li>
<li>If the terminal build succeeds and the editor still reports errors, check the SDK and JDK selected by the IDE. Reopen the project or rebuild the IDE index if needed. If the terminal reports the same error, first check the missing dependency, import, source set, or version.</li>
<li>If sync and build still point to a problem in local Gradle state, stop the daemon using <code>.\gradlew.bat --stop</code> on Windows or <code>./gradlew --stop</code> on macOS or Linux. Close the project, check that the backup name is available, and rename the project-root <code>.gradle</code> cache to <code>.gradle.backup</code>. Reopen, sync, and build. Once you have verified the result, clean up the backup according to your team's workflow. The next build may take longer while Gradle rebuilds the cache. Check incorrect imports separately.</li>
</ol>
<table><thead><tr><th>Folder or file</th><th>Role</th><th>What to do</th></tr></thead><tbody>
<tr><td><code>.gradle/</code> in the project root</td><td>Project-local Gradle state and caches.</td><td>Rebuild it selectively if your diagnosis points there.</td></tr>
<tr><td><code>gradle/</code> without the dot, plus <code>gradlew</code> and <code>gradlew.bat</code></td><td>The wrapper, its configuration, and other build resources kept in that directory.</td><td>Keep them so the build remains reproducible.</td></tr>
<tr><td><code>%USERPROFILE%\.gradle</code> or <code>~/.gradle</code></td><td>The default Gradle User Home, which may serve multiple projects.</td><td>Leave it in place when troubleshooting ordinary TeamCode file moves.</td></tr>
</tbody></table>
<p><a href="https://developer.android.com/build">Android Studio · sync the build configuration</a> · <a href="https://docs.gradle.org/current/userguide/directory_layout.html">Gradle · directories and caches</a> · <a href="https://docs.gradle.org/current/userguide/gradle_wrapper.html">Gradle Wrapper</a></p>
<p><a href="https://ftcprogrammingatlas.com/node/999513">Follow the five-lab GitHub course.</a></p><p><a href="https://ftcprogrammingatlas.com/node/999586">Programming inventory and robot configuration.</a></p>$english$, 'html'
)
on conflict (project_id, entity_type, entity_id, field_name, language) do nothing;

with labels(kind, id, node_id, title, copy) as (values
  ('media', 312, 999032, 'Driver Hub with two gamepads — FIRST reference', 'The FIRST Tech Challenge photo shows a Driver Hub connected to two Logitech gamepads. Follow the USB connections and distinguish the Driver Hub device from the Driver Station app. Source: https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/control_system_intro/The-FTC-Control-System.html'),
  ('snippet', 1840, 999032, 'The same example in C++', 'Place this fragment inside a C++ function and include <iostream>. Use it to compare familiar C++ syntax with Java.'),
  ('snippet', 1841, 999032, 'The same example in Java', 'Place this fragment inside a Java method. The braces, semicolons, if statement, and logical operators are familiar.'),
  ('snippet', 1842, 999032, 'Common traps when moving from C++ to Java', 'Place this code inside a Java method. Compare the spelling of boolean and String and the way Java compares string contents.'),
  ('snippet', 1843, 999032, 'Package, import, and class', 'A basic TeamCode Java file. The filename must match the public class name. This example has no OpMode registration.'),
  ('snippet', 1844, 999032, 'Java compatibility in the FTC project', 'These are Gradle compileOptions from the SDK v12.0 build.common.gradle file. They specify Java 8 source and target compatibility for the project.'),
  ('snippet', 1845, 999032, 'Clone the official FTC project', 'Use Git to download the official FtcRobotController repository.'),
  ('snippet', 1846, 999032, 'First minimal LinearOpMode', 'Use the snippet to recognize the structure of an FTC TeleOp. After waitForStart(), the example also checks whether STOP was requested during INIT.'),
  ('snippet', 1847, 999032, 'Java essentials for the first FTC lessons', 'A self-contained Java class with no hardware dependency. stopRobot() changes model values only. The Java Basics lesson has a complete runnable program.'),
  ('media', 281, 999469, 'Android Studio for FTC — main interface', 'The Project tool window is on the left, the editor in the center, and the run and deployment toolbar at the top.'),
  ('media', 282, 999469, 'Android Studio for FTC — File → Open', 'Select the FTC project root, which contains TeamCode and the rest of the Gradle project.'),
  ('media', 283, 999469, 'Android Studio for FTC — Gradle sync and Build', 'The Build tool window after project sync. Let Gradle sync and indexing finish before investigating unresolved imports.'),
  ('media', 284, 999469, 'Android Studio for FTC — TeamCode in the project tree', 'In Android view, look under TeamCode → java → org.firstinspires.ftc.teamcode. Packages such as PP and ROBOT can organize the code further.'),
  ('media', 285, 999469, 'Android Studio for FTC — create a package', 'Right-click the parent package and choose New → Package to create the Java namespace in the source tree.'),
  ('media', 286, 999469, 'Android Studio for FTC — create a Java class', 'Right-click the desired package and choose New → Java Class. Android Studio supplies the file and package declaration.'),
  ('media', 287, 999469, 'Android Studio for FTC — New Java Class dialog', 'Enter the class name and choose a type. Class is the usual choice for an FTC Java class.'),
  ('media', 288, 999469, 'Android Studio for FTC — BUILD SUCCESSFUL', 'A successful build confirms compilation. Check Run output separately to confirm installation on the Control Hub.'),
  ('media', 289, 999469, 'Android Studio for FTC — Run, Build, and device tools', 'Find the run configuration, Run button, and deployment targets in the toolbar. Controls may look different across versions.'),
  ('media', 290, 999469, 'Android Studio for FTC — ADB Wi-Fi tool window', 'The optional third-party plugin can show previously connected devices and offers a Connect action.'),
  ('media', 291, 999469, 'Android Studio for FTC — integrated terminal', 'Run Git, ADB, Gradle, and other shell commands inside Android Studio.'),
  ('media', 292, 999469, 'Android Studio for FTC — REV Control Hub in the device selector', 'REV Robotics Control Hub v1.0 appears under Running devices. The Pixel emulator appears separately under Available devices.'),
  ('media', 313, 999469, 'REV Robotics — Wireless ADB on a Control Hub', 'REV''s wireless ADB video may show an older interface. Follow the linked FIRST instructions for current setup steps. Source: https://www.revrobotics.com/rev-35-1906/'),
  ('snippet', 1848, 999469, 'List the devices ADB can see', 'Use this command to check whether ADB sees the Control Hub or another connected device.'),
  ('snippet', 1849, 999469, 'Connect to a REV Control Hub over Wi-Fi', 'While on the hub''s Program & Manage network, connect to its documented wireless ADB port, 5555.')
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

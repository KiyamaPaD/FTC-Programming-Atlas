-- Public English translation of Introduction to FTC Programming.
begin;

do $validate_source$
begin
  if not exists (
    select 1 from public.atlas_nodes
    where project_id = 'ftc-main' and id = 999032
      and md5(content) = 'c0b9eec4c2688314a764b5d5f2e3987a'
  ) then
    raise exception 'The Romanian source for Introduction to FTC Programming has changed';
  end if;
end
$validate_source$;

insert into public.atlas_translations
  (project_id, entity_type, entity_id, field_name, language, value, content_format)
values (
  'ftc-main', 'node', 999032, 'content', 'en',
  $english$<h2>Introduction to FTC Programming</h2>
<p><strong>Before you start:</strong> identify the Driver Hub and Control Hub. You can begin without Java experience. <strong>Next:</strong> <a href="https://ftcprogrammingatlas.com/node/999469" target="_blank" rel="noopener noreferrer">Android Studio — interface and workflow</a>.</p>
<p>The Universal department introduces FIRST, the FTC robot and control system, matches, events, and the season's game. This lesson starts the <strong>Programming</strong> path.</p>
<p>Before writing your first OpMode, you should be able to answer these questions:</p>
<ul>
  <li>Which languages and tools can you use to program an FTC robot?</li>
  <li>What are Blocks, OnBot Java, and Android Studio?</li>
  <li>Why does Atlas mainly use Java?</li>
  <li>What changes if you already know C++?</li>
  <li>What is the FTC SDK?</li>
  <li>Where do you download Android Studio and the official FTC project?</li>
  <li>Where does your team's code live?</li>
  <li>How does code get from your laptop to the Control Hub?</li>
</ul>
<blockquote><p><strong>Java</strong> is the language. <strong>Android Studio</strong> is the development environment. The <strong>FTC SDK</strong> gives your program a way to interact with the robot.</p></blockquote>

<h2>1. What can you use to program an FTC robot?</h2>
<h3>Blocks</h3>
<p><strong>Blocks</strong> is the visual programming environment included in the FTC ecosystem. In a browser, you build a program by connecting graphical blocks. It gives new programmers and teams a quick way to explore how the gamepad, hardware, and OpModes work together.</p>
<h3>OnBot Java</h3>
<p><strong>OnBot Java</strong> lets you write Java in a browser using the environment served by the Robot Controller on the Control Hub. This is a useful step between visual programming and a full Android Studio project. You write Java with a simpler setup.</p>
<h3>Android Studio and Java</h3>
<p><strong>Android Studio</strong> is the IDE used for the full Android Robot Controller project. The project lives on your computer. You can track changes in Git, organize code into classes and packages, and integrate external libraries or frameworks.</p>
<p><strong>FTC Programming Atlas mainly uses Java and Android Studio.</strong> Blocks and OnBot Java remain official options. The main Programming path assumes that you work in the Android Studio project.</p>
<blockquote><p>Blocks runs in a browser as a visual editor. OnBot Java runs in a browser as a Java editor. Android Studio opens the full FTC project on your computer.</p></blockquote>

<h2>2. Java, Android Studio, and the FTC SDK</h2>
<ul>
  <li><strong>Java</strong> is the language you write.</li>
  <li><strong>Android Studio</strong> is the IDE you use to edit, organize, build, and deploy the project.</li>
  <li><strong>FTC SDK</strong> is the FIRST Tech Challenge Software Development Kit. It includes apps, APIs, and infrastructure that let your code work with the robot.</li>
  <li><strong>Gradle</strong> handles the Android build and dependencies.</li>
  <li><strong>TeamCode</strong> is the module in the official project where your team keeps its code.</li>
</ul>
<blockquote><p>Write Java in TeamCode. Gradle builds the Robot Controller app with the SDK and your code. Install the app on the Control Hub, where it runs the OpMode and controls the hardware. The Driver Station app on the Driver Hub sends operator input and receives telemetry.</p></blockquote>
<h3>Where does each part run?</h3>
<table><thead><tr><th>Component</th><th>Role</th></tr></thead><tbody>
<tr><td>Laptop and Android Studio</td><td>Edit and build the app. The laptop can be disconnected during a match because the control loop runs on the robot.</td></tr>
<tr><td>Control Hub and Robot Controller app</td><td>Run the team's code. The Control Hub is the device that hosts the Robot Controller app.</td></tr>
<tr><td>Driver Hub and Driver Station app</td><td>Select the OpMode, send START and STOP and the gamepad inputs, and display telemetry.</td></tr>
<tr><td>Motors and sensors</td><td>Receive commands or supply readings through the control system according to the hardware configuration.</td></tr>
</tbody></table>
<p>In the reference photograph, look for the two gamepads connected to the Driver Hub. The Java code runs on the robot's Control Hub, which is outside the frame.</p>
<div data-atlas-embed="media" data-atlas-id="312" contenteditable="false"></div>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/control_system_intro/The-FTC-Control-System.html" target="_blank" rel="noopener noreferrer">Photograph and explanation from the FIRST Tech Challenge documentation</a>.</p>

<h2>3. Java syntax if you already know C++</h2>
<p>Java and C++ share a familiar syntax for basic expressions and control flow. Here are some common counterparts:</p>
<ul>
  <li><strong>bool</strong> in C++ corresponds to <strong>boolean</strong> in Java.</li>
  <li><strong>std::string</strong> corresponds to <strong>String</strong>.</li>
  <li><strong>nullptr</strong> corresponds to <strong>null</strong>.</li>
  <li><code>#include</code> and <code>import</code> appear near the top of source files. Java <code>import</code> lets you use a type's short name. Installing dependencies is a separate build step.</li>
  <li><strong>System.out.println</strong> is a basic counterpart to <strong>std::cout</strong>. In FTC you will often use <strong>telemetry</strong> to send information to Driver Station.</li>
  <li><strong>const</strong> and <strong>final</strong> solve some similar problems. In Java, a final reference can still refer to an object whose state is mutable.</li>
  <li>A resizable collection such as <strong>ArrayList&lt;Integer&gt;</strong> is a common counterpart to <strong>std::vector&lt;int&gt;</strong>.</li>
  <li><strong>if / else, for, while, &amp;&amp;, ||, !, ++, --</strong> will look familiar.</li>
</ul>
<h3>The same example in both languages</h3>
<div data-atlas-embed="code" data-atlas-id="1840" contenteditable="false"></div>
<div data-atlas-embed="code" data-atlas-id="1841" contenteditable="false"></div>
<p>Both examples use braces, semicolons, conditions, logical operators, and familiar numeric types.</p>

<h2>4. Common mistakes when moving from C++ to Java</h2>
<h3>Use boolean for true or false</h3>
<p>Java spells the type <strong>boolean</strong>.</p>
<h3>Use a capital S in String</h3>
<p>Java is case-sensitive, and the class name is <strong>String</strong>.</p>
<h3>Compare string contents with .equals()</h3>
<p>For objects, <strong>==</strong> compares references. To check whether two strings contain the same characters, use <strong>.equals()</strong>.</p>
<div data-atlas-embed="code" data-atlas-id="1842" contenteditable="false"></div>
<h3>Organize Java code into classes and packages</h3>
<p>Java classes go in .java files. Packages and imports organize them without the usual C++ pairing of a .h header with a .cpp source file.</p>
<div data-atlas-embed="code" data-atlas-id="1843" contenteditable="false"></div>
<p>A public class called <strong>FirstTeleOp</strong> belongs in <strong>FirstTeleOp.java</strong>.</p>
<h3>Java manages object memory with garbage collection</h3>
<p>Use <strong>new</strong> to create an object. The garbage collector handles reclamation when it becomes unreachable.</p>
<p>The declaration <strong>DcMotor motor;</strong> declares a variable that can hold a reference to a DcMotor object. It does not create the motor object or require manual memory release.</p>

<h2>5. Which Java version does the project use?</h2>
<p>Distinguish the JDK that runs the build from the Java language and bytecode levels that the project targets.</p>
<p>The official FTC SDK v12.0 Android Studio project specifies <strong>Java 8 source and target compatibility</strong>.</p>
<div data-atlas-embed="code" data-atlas-id="1844" contenteditable="false"></div>
<blockquote><p>Use the project's Java language level when following modern tutorials. Features such as local variable <code>var</code> or records were introduced after Java 8.</p></blockquote>
<p>The setting <code>VERSION_1_8</code> describes source or target compatibility. For the Gradle runtime, select a JDK compatible with the Gradle Wrapper and Android Gradle Plugin in your FTC release. Check the release requirements before changing the bundled JDK or accepting a Gradle or Android Gradle Plugin upgrade.</p>

<h2>6. What is Android Studio?</h2>
<p><strong>Android Studio</strong> is Google's official Android IDE. The Robot Controller is an Android app, and FIRST distributes the official project for Android Studio.</p>
<p><strong>IDE</strong> stands for Integrated Development Environment. Android Studio gives you:</p>
<ul>
  <li>a source editor and project explorer</li>
  <li>autocompletion and error analysis</li>
  <li>Gradle sync and build tools</li>
  <li>Git integration and a terminal</li>
  <li>logs and debugging tools</li>
  <li>deployment to a device</li>
</ul>
<p>The FTC project and SDK from FIRST provide the robot-specific functionality.</p>

<h2>7. Where do you download Android Studio?</h2>
<p>Use the official Google download page:</p>
<p><a href="https://developer.android.com/studio" target="_blank" rel="noopener noreferrer"><strong>Android Developers — Download Android Studio</strong></a></p>
<p>The official <strong>FTC SDK v12.0</strong> release for <strong>BIOBUZZ 2026–2027</strong> requires <strong>Android Studio Narwhal 3 Feature Drop or later</strong>.</p>
<blockquote><p>Check the release requirements before installing the version shown in an older tutorial. Gradle and the Android Gradle Plugin change over time, and an older Android Studio release may fail to sync the current project.</p></blockquote>

<h2>8. Get the official FTC project</h2>
<p>Open the official repository:</p>
<p><a href="https://github.com/FIRST-Tech-Challenge/FtcRobotController" target="_blank" rel="noopener noreferrer"><strong>FIRST-Tech-Challenge/FtcRobotController</strong></a></p>
<p>For the setup described here, use the <strong>FTC SDK v12.0</strong> release. Check the Releases page for updates that apply to your event and team.</p>
<h3>Option A: Git</h3>
<div data-atlas-embed="code" data-atlas-id="1845" contenteditable="false"></div>
<h3>Option B: Download ZIP</h3>
<ol>
  <li>Open the repository.</li>
  <li>Choose <strong>Code → Download ZIP</strong>.</li>
  <li>Extract the archive.</li>
  <li>Open the extracted project folder in Android Studio.</li>
  <li>Wait for Gradle sync to finish.</li>
</ol>
<p>Git is useful when several programmers need to share changes, track their history, and review each other's work.</p>

<h2>9. Find your team's code</h2>
<p>Two modules matter immediately in the official project:</p>
<ul>
  <li><strong>FtcRobotController</strong> contains the Robot Controller app infrastructure.</li>
  <li><strong>TeamCode</strong> contains your team's code.</li>
</ul>
<p>Open these folders to reach the standard TeamCode package:</p>
<ol>
  <li><strong>TeamCode</strong></li>
  <li><strong>src</strong></li>
  <li><strong>main</strong></li>
  <li><strong>java</strong></li>
  <li><strong>org.firstinspires.ftc.teamcode</strong></li>
</ol>
<blockquote><p>Start in TeamCode. Leave the Robot Controller internals alone until you have a specific reason to change them.</p></blockquote>

<h2>10. Study the SDK's Sample OpModes</h2>
<p>The official repository includes <strong>Sample OpModes</strong> that demonstrate FTC APIs.</p>
<p>Find them under <strong>FtcRobotController/src/main/java/org/firstinspires/ftc/robotcontroller/external/samples</strong>. Read a sample, copy it into TeamCode if needed, and adapt it to your robot's configuration.</p>
<p>Start with a sample from the SDK release you are using. That gives you an example written for the API version in your project.</p>

<h2>11. How code gets onto the Control Hub</h2>
<p>The Android Studio workflow compiles your TeamCode into the Robot Controller app.</p>
<ol>
  <li>Write or edit code in <strong>TeamCode</strong>.</li>
  <li>Gradle compiles the code and builds the project.</li>
  <li>The Robot Controller app is packaged with TeamCode.</li>
  <li>The app is installed or updated on the Control Hub.</li>
  <li>Driver Station can display the registered OpModes.</li>
</ol>
<p>After a source edit, build and deploy the new app before expecting the robot to run it.</p>
<h3>Check which version runs after INIT</h3>
<p>Track four things during deployment. Your Java source is on the laptop. The build produces an APK. Installation puts that APK on a particular Control Hub. Driver Station displays information from the Robot Controller it is connected to.</p>
<p>In the standard <code>TeamCode</code> package, create <code>DeployCheck.java</code>. Select <strong>Deploy Check</strong> in the TeleOp list and press <strong>INIT</strong>. The OpMode sends a telemetry marker and waits for START. You can finish the check with STOP while still in INIT.</p>
<pre><code>package org.firstinspires.ftc.teamcode;

import com.qualcomm.robotcore.eventloop.opmode.LinearOpMode;
import com.qualcomm.robotcore.eventloop.opmode.TeleOp;

@TeleOp(name = "Deploy Check", group = "Tests")
public class DeployCheck extends LinearOpMode {
    @Override
    public void runOpMode() throws InterruptedException {
        telemetry.addData("Deploy marker", "check-02");
        telemetry.update();
        waitForStart();
    }
}</code></pre>
<p>After successful installation, change <code>check-02</code> to <code>check-03</code> and build the project without installing the new APK. When you press INIT on the same Control Hub, you should still see <code>check-02</code>. Install the new APK and repeat the check. The updated marker confirms that the expected revision of this OpMode is running. To identify the entire application build, label the build and record the Git commit separately.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ftc-deploy-checkpoint">Follow the version in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999469">Continue with Android Studio diagnostics</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/android_studios.pdf#page=171">FIRST · Creating and Running an OpMode</a></p>

<h2>12. Read your first OpMode</h2>
<p>FTC robot code is organized into <strong>OpModes</strong>. The Robot Controller discovers registered OpModes, and Driver Station lets you select them. Each OpMode has an FTC-managed lifecycle.</p>
<p>Here is a minimal TeleOp:</p>
<div data-atlas-embed="code" data-atlas-id="1846" contenteditable="false"></div>
<p>For now, focus on six pieces:</p>
<ul>
  <li><strong>@TeleOp</strong> marks the program as a TeleOp.</li>
  <li><strong>LinearOpMode</strong> is one of the main ways to structure an OpMode.</li>
  <li><strong>runOpMode()</strong> holds the main sequence for this type of OpMode.</li>
  <li><strong>waitForStart()</strong> waits for START.</li>
  <li><strong>opModeIsActive()</strong> checks whether the OpMode should continue.</li>
  <li><strong>telemetry</strong> sends information to Driver Station.</li>
</ul>
<p>Later lessons cover each piece in depth.</p>

<h2>13. The Java you need to get started</h2>
<p>For the first FTC lessons, learn to recognize variables, conditions, loops, methods, and object references.</p>
<div data-atlas-embed="code" data-atlas-id="1847" contenteditable="false"></div>
<p>You can learn classes, inheritance, interfaces, collections, and the rest of object-oriented programming as those ideas come up in real robot problems.</p>

<h2>14. Topics you can learn later</h2>
<p>You can write a first OpMode before learning:</p>
<ul>
  <li>advanced multithreading</li>
  <li>reflection</li>
  <li>Android Activities and UI development</li>
  <li>Gradle internals</li>
  <li>complex design patterns</li>
  <li>advanced generics</li>
  <li>computer vision</li>
  <li>PID control</li>
  <li>odometry and localization</li>
</ul>
<p>For your first project, write some code, deploy it, observe the robot, explain what happened, and make one change.</p>

<h2>15. Common first-setup mistakes</h2>
<ul>
  <li>Installing an old Android Studio release because an old tutorial used it.</li>
  <li>Downloading an outdated FTC project and following examples written for a different SDK.</li>
  <li>Editing Robot Controller internals when TeamCode is the right place for your change.</li>
  <li>Using new Java language features outside the project's source level.</li>
  <li>Typing <code>bool</code> or <code>string</code> out of C++ habit.</li>
  <li>Using <code>==</code> to compare the contents of two strings.</li>
  <li>Reporting an FTC bug before checking imports or whether Gradle sync finished.</li>
  <li>Copying an older sample without checking its SDK release.</li>
</ul>

<h2>16. A workflow for a new project</h2>
<ol>
  <li><strong>Install a supported version of Android Studio.</strong></li>
  <li><strong>Check the FTC SDK release for the season.</strong></li>
  <li><strong>Clone the official repository.</strong></li>
  <li><strong>Open the project and wait for Gradle sync.</strong></li>
  <li><strong>Work in TeamCode.</strong></li>
  <li><strong>Start from an official sample when learning a new API.</strong></li>
  <li><strong>Build and deploy.</strong></li>
  <li><strong>Test on the robot.</strong></li>
  <li><strong>Use Git to record changes.</strong></li>
</ol>

<h2>17. Official resources to bookmark</h2>
<ul>
  <li><a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/index.html" target="_blank" rel="noopener noreferrer"><strong>FTC Docs — Programming Resources</strong></a></li>
  <li><a href="https://ftc-docs.firstinspires.org/en/latest/ftc_sdk/overview/index.html" target="_blank" rel="noopener noreferrer"><strong>FTC Docs — FTC SDK Overview</strong></a></li>
  <li><a href="https://github.com/FIRST-Tech-Challenge/FtcRobotController" target="_blank" rel="noopener noreferrer"><strong>Official FtcRobotController repository</strong></a></li>
  <li><a href="https://github.com/FIRST-Tech-Challenge/FtcRobotController/releases" target="_blank" rel="noopener noreferrer"><strong>FTC SDK Releases</strong></a></li>
  <li><a href="https://developer.android.com/studio" target="_blank" rel="noopener noreferrer"><strong>Android Studio — official download</strong></a></li>
</ul>
<blockquote><p>This lesson uses FTC SDK <strong>v12.0</strong> for BIOBUZZ 2026–2027 and <strong>Android Studio Narwhal 3 Feature Drop or later</strong>. Check the README and Releases page before setting up a new environment.</p></blockquote>
<h3>Offline reference</h3>
<p>The <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/control_system.pdf" target="_blank" rel="noopener noreferrer">FIRST Control System Guide (PDF)</a> explains the parts of the control system. For software versions, check the <a href="https://ftc-docs.firstinspires.org/en/latest/booklets/index.html" target="_blank" rel="noopener noreferrer">official booklet index</a> and your selected SDK release. Screenshots in a PDF may reflect an earlier edition.</p>
<h2>Review</h2>
<ul>
  <li>FTC supports <strong>Blocks, OnBot Java, and Android Studio</strong>.</li>
  <li>The Atlas Programming path mainly uses <strong>Java and Android Studio</strong>.</li>
  <li><strong>Java</strong> is the language, <strong>Android Studio</strong> is the IDE, and the <strong>FTC SDK</strong> provides the robot software infrastructure.</li>
  <li>If you know C++, watch for <code>boolean</code>, <code>String</code>, and <code>.equals()</code>.</li>
  <li>The FTC v12.0 project uses <strong>Java 8 source and target compatibility</strong>.</li>
  <li>FTC SDK v12.0 requires <strong>Android Studio Narwhal 3 Feature Drop or later</strong>.</li>
  <li>The official project is <strong>FIRST-Tech-Challenge/FtcRobotController</strong>.</li>
  <li>Write your team's robot code in <strong>TeamCode</strong>.</li>
  <li>You can build a first OpMode while you are still learning Java.</li>
</ul>
<p>Continue with <strong>Java Basics</strong> and <strong>FTC SDK and OpModes</strong>. Then move on to hardware APIs, gamepads, telemetry, and the rest of the Programming map.</p>$english$,
  'html'
)
on conflict (project_id, entity_type, entity_id, field_name, language) do nothing;

commit;

-- English reader content for the public Java Basics for FTC lesson.
begin;

do $validate_source$
begin
  if not exists (
    select 1 from public.atlas_nodes
    where project_id = 'ftc-main' and id = 999470
      and md5(content) = '0902fa60b1f8a398af97b27123f58e96'
  ) then
    raise exception 'The Romanian source for Java Basics for FTC has changed';
  end if;
end
$validate_source$;

insert into public.atlas_translations
  (project_id, entity_type, entity_id, field_name, language, value, content_format)
values (
  'ftc-main', 'node', 999470, 'content', 'en',
  $english$<h2>Java Basics for FTC</h2>
<p><strong>Before:</strong> <a href="https://ftcprogrammingatlas.com/node/999469" target="_blank" rel="noopener noreferrer">Android Studio — interface and workflow</a>. <strong>Next:</strong> <a href="https://ftcprogrammingatlas.com/node/999471" target="_blank" rel="noopener noreferrer">OpModes in FTC</a>. The examples use Java 8 syntax, as specified by the FTC project version used in this lesson.</p>
<p>With Android Studio open and TeamCode in view, you can start reading and writing the Java that goes into an FTC robot. This lesson covers the pieces you will use repeatedly: variables, conditions, loops, methods, arrays, collections, classes, objects, and states.</p>
<blockquote><p><strong>Goal:</strong> read the Java structure of a basic OpMode, even before you have learned the FTC SDK calls inside it.</p></blockquote>

<h2>1. Statements, braces, and comments</h2>
<p>Most Java statements end with a semicolon. Braces <strong>{ }</strong> mark a block, such as the body of a method or an <code>if</code> branch.</p>
<ul>
<li><strong>;</strong> ends a statement in examples such as an assignment or a method call.</li>
<li><strong>{ }</strong> enclose a block.</li>
<li><strong>//</strong> begins a comment that ends at the end of the line.</li>
<li><strong>/* ... */</strong> can enclose a multiline comment.</li>
<li>Java is <strong>case-sensitive</strong>. The names <code>power</code>, <code>Power</code>, and <code>POWER</code> are distinct.</li>
</ul>
<p>Indent a block so teammates can see which statements belong together. The braces determine the scope of the block.</p>

<h2>2. Variables give values a name</h2>
<p>A variable has a <strong>type</strong> and a <strong>name</strong>. Assign a value for the program to use.</p>
<div data-atlas-embed="code" data-atlas-id="1850"></div>
<ul>
<li><strong>int</strong> represents whole numbers such as counters, indices, and encoder ticks.</li>
<li><strong>double</strong> represents floating-point numbers such as motor commands, positions, angles, and control gains.</li>
<li><strong>boolean</strong> represents <code>true</code> or <code>false</code>, such as whether a mechanism is ready.</li>
<li><strong>String</strong> represents text, such as a telemetry message.</li>
<li>Object types include SDK classes such as <strong>DcMotor</strong> and <strong>Servo</strong>, and classes your team writes.</li>
</ul>
<h3>Primitive and reference types</h3>
<p>Types such as <code>int</code>, <code>double</code>, and <code>boolean</code> are <strong>primitive</strong>. Class types such as <code>String</code>, and array types, are <strong>reference types</strong>. A reference variable can point to an object or hold <code>null</code>. Two variables can point to the very same object, as you will see in section 18.</p>

<h2>3. Declaration, initialization, and reassignment</h2>
<ul>
<li>A <strong>declaration</strong> introduces a variable's name and type.</li>
<li><strong>Initialization</strong> gives the variable its first value.</li>
<li><strong>Reassignment</strong> gives it a different value later.</li>
</ul>
<p>Inside a method, <code>double power;</code> declares a local variable, and <code>power = 0.5;</code> gives it a value. You can also write <code>double power = 0.5;</code> in one statement.</p>

<h2>4. Operators</h2>
<p>Use <strong>+</strong> for addition, <strong>-</strong> for subtraction, <strong>*</strong> for multiplication, <strong>/</strong> for division, and <strong>%</strong> for remainder. <strong>++</strong> increments by one and <strong>--</strong> decrements by one.</p>
<p>Common comparison operators are <strong>==</strong>, <strong>!=</strong>, <strong>&lt;</strong>, <strong>&gt;</strong>, <strong>&lt;=</strong>, and <strong>&gt;=</strong>. Use <strong>&amp;&amp;</strong> for AND, <strong>||</strong> for OR, and <strong>!</strong> for NOT.</p>
<div data-atlas-embed="code" data-atlas-id="1851"></div>
<blockquote><p>With two <code>int</code> operands, Java performs integer division first. <code>5 / 2</code> evaluates to <code>2</code>, even if you assign it to a <code>double</code> afterward. <code>5 / 2.0</code> evaluates to <code>2.5</code>.</p></blockquote>

<h2>5. Conversions and casts</h2>
<p>Java converts an <code>int</code> to a <code>double</code> automatically in applicable contexts. Converting a <code>double</code> back to an <code>int</code> can discard information and typically requires an explicit cast. For example, <code>(int) 3.9</code> gives <code>3</code>, because the cast truncates toward zero. Choose the type that fits the quantity you are modeling before adding a cast to fix a compiler error.</p>

<h2>6. Make decisions with if and else</h2>
<p>An <code>if</code> runs its block when the condition is true. Add <code>else if</code> for another condition and <code>else</code> for the remaining case.</p>
<div data-atlas-embed="code" data-atlas-id="1852"></div>
<p>FTC code uses conditions for gamepad buttons, sensor detections, whether a lift has reached its target, whether a timer has elapsed, and which state is active.</p>
<h3>The order of branches matters</h3>
<p>In an <code>if</code> / <code>else if</code> chain, the first true condition wins. The remaining conditions are skipped.</p>

<h2>7. Use switch for several cases of one value</h2>
<p>A <code>switch</code> can make a set of clearly defined cases easier to read than a long chain of <code>else if</code> branches.</p>
<div data-atlas-embed="code" data-atlas-id="1853"></div>
<blockquote><p>For Java 8 compatibility, use the classic syntax with <code>case</code>, a colon, and <code>break</code>. Arrow-style switch cases were added in later Java releases.</p></blockquote>
<h3>Why break matters</h3>
<p>Without <code>break</code> or another transfer of control, execution can continue into the next case. This is called <strong>fall-through</strong>. Use it deliberately, since an accidental fall-through can run another branch's commands.</p>

<h2>8. Repeat work with loops</h2>
<h3>for</h3>
<p>Use <code>for</code> when you know how many steps to run or need to visit elements by index.</p>
<div data-atlas-embed="code" data-atlas-id="1854"></div>
<p>The example starts <code>i</code> at 0, runs while <code>i &lt; 4</code>, and increments it after every iteration.</p>
<h3>while</h3>
<p>A <code>while</code> loop checks its condition before each iteration and repeats while the condition is true.</p>
<div data-atlas-embed="code" data-atlas-id="1855"></div>
<p>Later, a <code>LinearOpMode</code> will use a loop to run robot logic while the OpMode is active.</p>
<blockquote><p>A condition that stays true indefinitely and has no separate exit creates an infinite loop.</p></blockquote>
<h3>break and continue</h3>
<ul>
<li><code>break</code> exits the current loop.</li>
<li><code>continue</code> skips the remainder of the current iteration and starts the next iteration if the loop still permits it.</li>
</ul>
<p>Keep conditions and exits readable so you can follow which statements execute during a robot loop.</p>

<h2>9. Give a piece of logic a name with a method</h2>
<p>A method can receive <strong>parameters</strong> and return a value. Call the method by name to reuse its logic.</p>
<div data-atlas-embed="code" data-atlas-id="1856"></div>
<ul>
<li><code>double clampPower(double power)</code> takes a <code>double</code> and returns a <code>double</code>.</li>
<li><code>return</code> sends a result back to the caller in a value-returning method.</li>
<li><code>void</code> means the method returns without a value.</li>
</ul>
<p>For repeated FTC code, move the common operation into a named method. One change can then update every call site.</p>

<h2>10. Scope determines where a variable is visible</h2>
<p>A local variable declared inside a block is visible from its declaration through the remainder of that block, including nested blocks. If you declare <code>int count</code> inside an <code>if</code>, that name is out of scope after the block ends.</p>
<p>A class can also declare <strong>fields</strong> that belong to an object or to the class. Methods can access those fields according to the access rules.</p>

<h2>11. Store a fixed number of values in an array</h2>
<p>An array stores elements of one declared type and has a <strong>fixed length</strong> once created.</p>
<div data-atlas-embed="code" data-atlas-id="1857"></div>
<blockquote><p>Indices start at 0. A four-element array has indices 0, 1, 2, and 3. <code>powers[4]</code> is outside its bounds.</p></blockquote>
<p>Read the number of elements with <code>array.length</code>, without parentheses.</p>

<h2>12. Use ArrayList when the size can change</h2>
<p>An <strong>ArrayList</strong> can grow and shrink as the program runs.</p>
<div data-atlas-embed="code" data-atlas-id="1858"></div>
<ul>
<li><code>add</code> inserts an element.</li>
<li><code>get</code> reads an element at an index.</li>
<li><code>set</code> replaces an element.</li>
<li><code>remove</code> removes an element.</li>
<li><code>size()</code> returns the current number of elements.</li>
</ul>
<h3>Why Integer instead of int?</h3>
<p>Java generic type arguments are reference types. Use <strong>Integer</strong> for <code>int</code>, <strong>Double</strong> for <code>double</code>, and <strong>Boolean</strong> for <code>boolean</code>. Java often performs the conversion from the primitive through <strong>autoboxing</strong>.</p>

<h2>13. Model the robot with classes and objects</h2>
<p>A <strong>class</strong> describes the data and behavior of a type. An <strong>object</strong> is an instance of that class. Classes help you organize a larger robot project across several files and responsibilities.</p>
<div data-atlas-embed="code" data-atlas-id="1859"></div>
<ul>
<li><strong>Lift</strong> is the class.</li>
<li><strong>targetHeight</strong> is a field.</li>
<li><strong>Lift(...)</strong> is the constructor.</li>
<li><strong>setTargetHeight</strong> and <strong>getTargetHeight</strong> are methods.</li>
<li><strong>new Lift(0.0)</strong> creates an object.</li>
</ul>
<p>The same pattern can organize drive, intake, lift, shooter, vision, and localization.</p>

<h2>14. Choose what is public and private</h2>
<p><strong>Access modifiers</strong> determine where a member can be used. A <code>public</code> member is accessible from outside the class when the containing type is accessible. A <code>private</code> member is for the class implementation. Java has other access levels, and these two are enough for the first examples.</p>
<p>Keep fields private where possible and expose operations that your class can manage. A lift model can check a requested height in a method before updating its target.</p>

<h2>15. static and final</h2>
<div data-atlas-embed="code" data-atlas-id="1860"></div>
<h3>final</h3>
<p>A <code>final</code> variable can be assigned only once. Named constants often use <code>static final</code>.</p>
<h3>static</h3>
<p>A <code>static</code> member belongs to the class. You can read <code>RobotConstants.MAX_POWER</code> without creating a <code>RobotConstants</code> object.</p>
<blockquote><p>For a reference, <code>final</code> keeps the variable pointing to the same object. The object may still provide methods that change its internal state.</p></blockquote>

<h2>16. Give a fixed set of states names with enum</h2>
<p>An <strong>enum</strong> defines a finite set of values. A single <code>IDLE</code> enum constant avoids accidental variations like <code>"idle"</code> and <code>"Idle"</code> in different branches.</p>
<div data-atlas-embed="code" data-atlas-id="1861"></div>
<p>You will use enums for state machines, subsystems, automatic sequences, and mechanism modes.</p>

<h2>17. null and object initialization</h2>
<p><strong>null</strong> means a reference points to no object. Calling an instance method through a null reference throws a <strong>NullPointerException</strong>. In FTC, this can happen when you declare an object field for hardware and forget to initialize it before using it.</p>

<h2>18. Compare values, references, and string contents</h2>
<p>For compatible primitive operands, <code>==</code> compares values. For object references, it checks whether they refer to the same object or are both null.</p>
<p>Use <strong>.equals()</strong> to compare the contents of strings. If <code>state</code> might be null, <code>"READY".equals(state)</code> safely evaluates to false because the object receiving the method call is the non-null string literal.</p>
<h3>Default values and a common initialization trap</h3>
<p>A field receives a default value such as <code>0</code>, <code>false</code>, or <code>null</code>. A local variable must have a value assigned before it can be read. A field such as <code>DcMotor motor;</code> can therefore compile and still cause an error if a method is called before the field is initialized.</p>
<h3>Two names can point to the same object</h3>
<p><code>LiftModel alias = lift;</code> copies a reference. Both variables now refer to the original lift model. A change through <code>alias</code> can be observed through <code>lift</code>.</p>
<table><thead><tr><th>Step in the complete example</th><th>What happens</th></tr></thead><tbody>
<tr><td><code>lift = new LiftModel(0.0)</code></td><td>Create an object with a target of 0.0.</td></tr>
<tr><td><code>alias = lift</code></td><td>Both variables now refer to that object.</td></tr>
<tr><td><code>alias.setTargetHeight(12.5)</code></td><td>Update that object's target to 12.5. Reading it through <code>lift</code> now gives 12.5.</td></tr>
<tr><td><code>replaceLocalReference(alias)</code></td><td>The method receives a copy of the reference. Reassigning the parameter leaves the caller's variables as they were.</td></tr>
</tbody></table>
<p>Java passes arguments <strong>by value</strong>. It copies the reference value for an object and copies the number for a <code>double</code>. A method can use its reference to modify the object, while assigning a different reference to the parameter only changes that local parameter. <a href="https://docs.oracle.com/javase/tutorial/java/javaOO/arguments.html" target="_blank" rel="noopener noreferrer">Oracle's explanation</a>.</p>
<h3>From a Java reference to a servo channel</h3>
<p>In a two-servo test, <code>Servo right = left;</code> copies the reference. Calls through <code>right</code> reach the same object as calls through <code>left</code>. A <code>final</code> variable can still be used to call <code>left.setPosition(...)</code>.</p>
<p>Check two things separately. In Java, <code>left == right</code> checks object identity. On the robot, identify each channel by its controller and port. Port 0 on one Hub and port 0 on another Hub are distinct channels. Even if two references compare as different, still verify which channels they control.</p>
<table><thead><tr><th>Mapping</th><th>After requesting left = 0.40</th><th>After requesting right = 0.65</th></tr></thead><tbody>
<tr><td>Left on A, right on B</td><td>A = 0.40. B remains at 0.50.</td><td>A = 0.40. B = 0.65.</td></tr>
<tr><td>Both names refer to the same servo on A</td><td>A = 0.40. B remains at 0.50.</td><td>A = 0.65. B remains at 0.50.</td></tr>
</tbody></table>
<p>These normalized commands are synthetic. On the robot, map the two configured names separately using <code>hardwareMap.get(Servo.class, "leftHood")</code> and <code>hardwareMap.get(Servo.class, "rightHood")</code>, then confirm the ports on each Hub. Test one command at a time within the mechanism's calibrated travel.</p>
<p><strong>Practice.</strong> Suppose you change only the right target and the left mechanism responds. What does <code>left == right</code> tell you? Which two pieces of physical channel information do you verify even if it returns <code>false</code>?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=servo-command-ownership">Explore channel mapping in the lab</a> · <a href="https://ftcprogrammingatlas.com/node/999480">Continue with subsystem ownership</a></p>

<h2>19. Common Java mistakes in FTC code</h2>
<ul>
<li>Using <code>bool</code> or <code>string</code> instead of <code>boolean</code> and <code>String</code>.</li>
<li>Missing a semicolon or a closing brace. The first reported error may appear later in the file.</li>
<li>Comparing string contents with <code>==</code>.</li>
<li>Relying on integer division where a fractional result is needed.</li>
<li>Accessing index 4 in an array of length 4.</li>
<li>Using a local variable outside its scope.</li>
<li>Calling a method through a null reference.</li>
<li>Forgetting <code>break</code> in a classic switch, or creating an infinite <code>while</code> loop.</li>
<li>Using Java syntax introduced after the source level supported by the FTC project.</li>
</ul>

<h2>20. Choose a structure for the job</h2>
<ul>
<li>One value → <strong>variable</strong>.</li>
<li>A decision → <strong>if</strong>.</li>
<li>Several discrete cases for one value → <strong>switch</strong>.</li>
<li>Repeat by index or known count → <strong>for</strong>.</li>
<li>Repeat while a condition holds → <strong>while</strong>.</li>
<li>Reusable logic → <strong>method</strong>.</li>
<li>Fixed-length collection → <strong>array</strong>.</li>
<li>Resizable list → <strong>ArrayList</strong>.</li>
<li>Data with related behavior → <strong>class</strong>.</li>
<li>A finite set of named states → <strong>enum</strong>.</li>
</ul>

<h2>Run a complete example on your computer</h2>
<p>Save the code as <code>AtlasJavaBasicsDemo.java</code> and run it as a regular Java program. It needs no FTC hardware and covers types, conditions, loops, methods, arrays, ArrayList, enums, objects, and references.</p>
<p><code>main(String[] args)</code> is the entry point. <code>args</code> is the array of command-line strings, which this example leaves unused. <code>static</code> lets Java call the entry point without first creating an <code>AtlasJavaBasicsDemo</code> object. The only public class matches the filename, and the helper types <code>LiftModel</code> and <code>RobotState</code> share that file. <code>Math.min</code> and <code>Math.max</code> limit the power to the intended range.</p>
<div data-atlas-embed="code" data-atlas-id="2280" contenteditable="false"></div>
<p>The program's output labels are in Romanian. Look for division results <code>2</code> and <code>2.5</code>, clamped power <code>1.0</code>, a target of <code>12.5</code> read through <code>lift</code> both before and after the local reference reassignment, and the original primitive value of <code>0.8</code> after the method call. The example models Java behavior without talking to hardware.</p>
<p><strong>Get the file:</strong> <a href="https://ftcprogrammingatlas.com/downloads/examples/AtlasJavaBasicsDemo.java" target="_blank" rel="noopener noreferrer">download AtlasJavaBasicsDemo.java</a> or <a href="https://github.com/KiyamaPaD/FTC-Programming-Atlas/blob/main/downloads/examples/AtlasJavaBasicsDemo.java" target="_blank" rel="noopener noreferrer">view the code on GitHub</a>. Run this optional exercise on your computer outside TeamCode.</p>
<h3>Java references</h3>
<ul>
<li><a href="https://docs.oracle.com/javase/tutorial/java/nutsandbolts/datatypes.html" target="_blank" rel="noopener noreferrer">Oracle: types and default values</a></li>
<li><a href="https://docs.oracle.com/javase/tutorial/java/javaOO/arguments.html" target="_blank" rel="noopener noreferrer">Oracle: parameters and pass-by-value</a></li>
<li><a href="https://docs.oracle.com/javase/tutorial/java/javaOO/index.html" target="_blank" rel="noopener noreferrer">Oracle: classes and objects</a></li>
<li><a href="https://github.com/FIRST-Tech-Challenge/FtcRobotController/blob/v12.0/build.common.gradle" target="_blank" rel="noopener noreferrer">FIRST SDK v12.0: Java source and target compatibility</a></li>
</ul>
<p>The Oracle tutorials above use Java 8. The linked SDK build file specifies the FTC project's Java settings independently.</p>

<h2>Review</h2>
<ul>
<li>Java is case-sensitive. End statements such as assignments and calls with a semicolon.</li>
<li><code>int</code>, <code>double</code>, and <code>boolean</code> are primitive types. <code>String</code> and other class types are reference types.</li>
<li>Integer division can produce an unexpected result in code that compiles successfully.</li>
<li>Use <code>if</code> and <code>switch</code> for decisions and <code>for</code> and <code>while</code> for repetition.</li>
<li>Methods make logic easier to reuse.</li>
<li>Arrays have fixed length. ArrayList can grow and shrink.</li>
<li>A class describes an object type. An object is an instance of that type.</li>
<li><code>static final</code> is common for constants, and <code>enum</code> is useful for named states.</li>
<li>You can start FTC while you are still learning the Java library.</li>
</ul>
<p>Next, apply these ideas to a real FTC program: <strong>OpModes, @TeleOp, LinearOpMode, runOpMode(), waitForStart(), and the robot program lifecycle</strong>.</p>$english$, 'html'
)
on conflict (project_id, entity_type, entity_id, field_name, language) do nothing;

with labels(id, title, description) as (values
  (1850, 'Variables and common types', 'Place this fragment inside a Java method. It shows declarations, initialization, and reassignment for types used throughout FTC.'),
  (1851, 'Operators and the integer division trap', 'Place this fragment inside a Java method. A // comment ends at the end of its line. Compare integerResult, stillTwo, and correct.'),
  (1852, 'if / else if / else', 'Place this fragment inside a Java method. The order of the branches determines which matching condition runs.'),
  (1853, 'Java 8-compatible switch', 'Place this classic switch inside a Java method. break prevents execution from falling through to the next case.'),
  (1854, 'for — repeat a known number of times', 'Place this fragment inside a Java method. A for loop has an initializer, a condition, and an update.'),
  (1855, 'while — repeat while a condition holds', 'Place this fragment inside a Java method. FTC programs often use while for logic that repeats while an OpMode remains active.'),
  (1856, 'Methods: parameters, return, and void', 'Declare methods directly inside the class body. Methods let you reuse logic and give each operation a clear responsibility.'),
  (1857, 'Arrays', 'Place this fragment inside a Java method. An array has a fixed length and uses zero-based indexing.'),
  (1858, 'ArrayList', 'Put the import at the top of the file and the declarations and calls inside a method. ArrayList can grow and shrink. Use wrapper types such as Integer and Double for primitive values.'),
  (1859, 'Class, object, field, and constructor', 'Save the public class in Lift.java and put the usage example inside a method of another class. A class describes the structure, and new creates an instance.'),
  (1860, 'static and final', 'Save the class in RobotConstants.java. The final declaration shows how to use the constant in another class. final prevents reassignment, and static makes the member belong to the class.'),
  (1861, 'Use enum for named states', 'Declare the enum in a class or in its own file. Put the state variable and switch inside a method. An enum defines a finite set of values for a state machine.'),
  (2280, 'AtlasJavaBasicsDemo — complete desktop example', 'Run this complete Java 8-compatible file on your computer. It demonstrates types, loops, collections, enums, and reference copying without the FTC SDK or hardware.')
)
insert into public.atlas_translations
  (project_id, entity_type, entity_id, field_name, language, value, content_format)
select s.project_id, 'snippet', s.id, translated.field, 'en', translated.value, 'plain'
from labels
join public.atlas_node_code_snippets s
  on s.project_id = 'ftc-main' and s.node_id = 999470 and s.id = labels.id
cross join lateral (values ('title', labels.title), ('description', labels.description)
) as translated(field, value)
on conflict (project_id, entity_type, entity_id, field_name, language) do nothing;

commit;

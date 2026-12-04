-- Atlas audit: distinguish Java reference identity from servo command ownership.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_servo_command_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_servo_command_patches values
(999470, 13, $atlas_text$4bbfb604dfdcb12eea411249123276fa$atlas_text$, $atlas_text$210fb30a2541d88af5d6f9a7a154058a$atlas_text$, 1, $atlas_text$<h2>19. Greșeli Java care apar des în FTC</h2>$atlas_text$, $atlas_text$<h3>De la o referință Java la canalul unui servo</h3>
<p>Într-un test cu două servo-uri, <code>Servo right = left;</code> copiază referința. Apelurile prin <code>right</code> ajung la același obiect pe care îl folosește <code>left</code>. Cuvântul <code>final</code> poate împiedica reasignarea variabilei și permite în continuare apeluri precum <code>left.setPosition(...)</code>.</p>
<p>Există două verificări diferite. În Java, <code>left == right</code> testează identitatea obiectelor. Pe robot, identifici canalul prin perechea controler plus port. Portul 0 de pe un Hub și portul 0 de pe alt Hub sunt canale distincte. Două referințe distincte în cod nu sunt singure dovada că ai configurat două canale distincte.</p>
<table><thead><tr><th>Legare</th><th>După cererea stânga 0,40</th><th>După cererea dreapta 0,65</th></tr></thead><tbody>
<tr><td>Stânga pe A, dreapta pe B</td><td>A = 0,40. B rămâne la 0,50.</td><td>A = 0,40. B = 0,65.</td></tr>
<tr><td>Ambele nume indică același servo pe A</td><td>A = 0,40. B rămâne la 0,50.</td><td>A = 0,65. B rămâne la 0,50.</td></tr>
</tbody></table>
<p>Valorile din tabel sunt comenzi normalizate într-un exemplu sintetic. În configurația robotului, mapează numele celor două servo-uri separat prin <code>hardwareMap.get(Servo.class, "leftHood")</code> și <code>hardwareMap.get(Servo.class, "rightHood")</code>, apoi verifică porturile pe fiecare Hub. Încearcă o singură comandă pe rând, în plaja mecanică deja calibrată.</p>
<p><strong>Exersează.</strong> Dacă schimb doar ținta din dreapta și mecanismul din stânga răspunde, ce îmi spune <code>left == right</code>? Ce pereche verific pe fiecare Hub chiar dacă rezultatul este <code>false</code>?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=servo-command-ownership">Schimbă maparea canalelor în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999480">Continuă cu ownership în subsystems</a></p>
<h2>19. Greșeli Java care apar des în FTC</h2>$atlas_text$, $atlas_text$<h3>De la o referință Java la canalul unui servo</h3>
<p>Într-un test cu două servo-uri, <code>Servo right = left;</code> copiază referința. Apelurile prin <code>right</code> ajung la același obiect pe care îl folosește <code>left</code>. Cuvântul <code>final</code> poate împiedica reasignarea variabilei și permite în continuare apeluri precum <code>left.setPosition(...)</code>.</p>
<p>Există două verificări diferite. În Java, <code>left == right</code> testează identitatea obiectelor. Pe robot, identifici canalul prin perechea controler plus port. Portul 0 de pe un Hub și portul 0 de pe alt Hub sunt canale distincte. Două referințe distincte în cod nu sunt singure dovada că ai configurat două canale distincte.</p>
<table><thead><tr><th>Legare</th><th>După cererea stânga 0,40</th><th>După cererea dreapta 0,65</th></tr></thead><tbody>
<tr><td>Stânga pe A, dreapta pe B</td><td>A = 0,40. B rămâne la 0,50.</td><td>A = 0,40. B = 0,65.</td></tr>
<tr><td>Ambele nume indică același servo pe A</td><td>A = 0,40. B rămâne la 0,50.</td><td>A = 0,65. B rămâne la 0,50.</td></tr>
</tbody></table>
<p>Valorile din tabel sunt comenzi normalizate într-un exemplu sintetic. În configurația robotului, mapează numele celor două servo-uri separat prin <code>hardwareMap.get(Servo.class, "leftHood")</code> și <code>hardwareMap.get(Servo.class, "rightHood")</code>, apoi verifică porturile pe fiecare Hub. Încearcă o singură comandă pe rând, în plaja mecanică deja calibrată.</p>
<p><strong>Exersează.</strong> Dacă schimb doar ținta din dreapta și mecanismul din stânga răspunde, ce îmi spune <code>left == right</code>? Ce pereche verific pe fiecare Hub chiar dacă rezultatul este <code>false</code>?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=servo-command-ownership&amp;team=1">Schimbă maparea canalelor în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-24">Continuă cu ownership în subsystems</a></p>
<h2>19. Greșeli Java care apar des în FTC</h2>$atlas_text$),
(999480, 24, $atlas_text$69ac6bb251d9f414823ef82d16b09e78$atlas_text$, $atlas_text$6e2a8c3437283da722eb9964407cf9a4$atlas_text$, 1, $atlas_text$<h2>26. Methods trebuie să exprime intenție</h2>$atlas_text$, $atlas_text$<h3>Două servo-uri reglate din Dashboard, cu o singură cale de scriere</h3>
<p>Construiește subsystem-ul o singură dată din două servo-uri mapate distinct. Clasa cu <code>@Config</code> păstrează țintele. OpMode-ul le citește o dată pe ciclu și le transmite mecanismului. Metoda mecanismului validează ambele cereri înainte să trimită prima comandă. Astfel, o cerere invalidă întrerupe aplicarea perechii înainte de orice apel către servo.</p>
<pre><code>final class HoodPair {
    private final Servo left;
    private final Servo right;

    HoodPair(Servo left, Servo right) {
        this.left = left;
        this.right = right;
    }

    boolean applyTargets(double leftTarget, double rightTarget) {
        if (!inCommandRange(leftTarget) || !inCommandRange(rightTarget)) {
            return false;
        }
        left.setPosition(leftTarget);
        right.setPosition(rightTarget);
        return true;
    }

    private static boolean inCommandRange(double target) {
        return target &gt;= 0.0 &amp;&amp; target &lt;= 1.0;
    }
}</code></pre>
<p>Exemplul validează intervalul normalizat al API-ului. În robot, înlocuiește 0 și 1 cu limitele mecanice calibrate separat pentru fiecare servo. Când metoda întoarce <code>false</code>, raportează cererea respinsă în telemetrie. Comenzile anterioare rămân active. Cele două apeluri se execută succesiv, iar exemplul nu promite actualizare simultană sau revenire automată dacă al doilea apel eșuează.</p>
<p>De exemplu, <code>hood.applyTargets(HoodTuning.LEFT, HoodTuning.RIGHT)</code> poate fi singurul apel din ciclu care scrie aceste poziții. <code>LEFT</code> și <code>RIGHT</code> sunt câmpuri <code>public static double</code> într-o clasă separată cu <code>@Config</code>. Dacă ai și un preset pe gamepad, alege sursa țintelor înainte de apel. Dacă un handler mai scrie ulterior <code>left.setPosition(0.50)</code>, comanda finală pe canalul stâng al acelui ciclu devine 0,50.</p>
<p><strong>Diagnostic.</strong> Compară ținta citită, sursa aleasă, canalul și ordinea apelurilor. Cu ambele canale distincte, o scriere târzie pe stânga schimbă doar comanda lui A. Cu referințele legate amândouă la A, B păstrează comanda anterioară chiar dacă nu mai există nicio scriere din OpMode.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=servo-command-ownership">Vezi ordinea scrierilor în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999470">Revino la identitatea referințelor în Java</a> · <a href="https://acmerobotics.github.io/ftc-dashboard/features#configuration-variables">FTC Dashboard · Configuration Variables</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/10.3.0/com/qualcomm/robotcore/hardware/Servo.html">FTC SDK · Servo</a></p>
<h2>26. Methods trebuie să exprime intenție</h2>$atlas_text$, $atlas_text$<h3>Două servo-uri reglate din Dashboard, cu o singură cale de scriere</h3>
<p>Construiește subsystem-ul o singură dată din două servo-uri mapate distinct. Clasa cu <code>@Config</code> păstrează țintele. OpMode-ul le citește o dată pe ciclu și le transmite mecanismului. Metoda mecanismului validează ambele cereri înainte să trimită prima comandă. Astfel, o cerere invalidă întrerupe aplicarea perechii înainte de orice apel către servo.</p>
<pre><code>final class HoodPair {
    private final Servo left;
    private final Servo right;

    HoodPair(Servo left, Servo right) {
        this.left = left;
        this.right = right;
    }

    boolean applyTargets(double leftTarget, double rightTarget) {
        if (!inCommandRange(leftTarget) || !inCommandRange(rightTarget)) {
            return false;
        }
        left.setPosition(leftTarget);
        right.setPosition(rightTarget);
        return true;
    }

    private static boolean inCommandRange(double target) {
        return target &gt;= 0.0 &amp;&amp; target &lt;= 1.0;
    }
}</code></pre>
<p>Exemplul validează intervalul normalizat al API-ului. În robot, înlocuiește 0 și 1 cu limitele mecanice calibrate separat pentru fiecare servo. Când metoda întoarce <code>false</code>, raportează cererea respinsă în telemetrie. Comenzile anterioare rămân active. Cele două apeluri se execută succesiv, iar exemplul nu promite actualizare simultană sau revenire automată dacă al doilea apel eșuează.</p>
<p>De exemplu, <code>hood.applyTargets(HoodTuning.LEFT, HoodTuning.RIGHT)</code> poate fi singurul apel din ciclu care scrie aceste poziții. <code>LEFT</code> și <code>RIGHT</code> sunt câmpuri <code>public static double</code> într-o clasă separată cu <code>@Config</code>. Dacă ai și un preset pe gamepad, alege sursa țintelor înainte de apel. Dacă un handler mai scrie ulterior <code>left.setPosition(0.50)</code>, comanda finală pe canalul stâng al acelui ciclu devine 0,50.</p>
<p><strong>Diagnostic.</strong> Compară ținta citită, sursa aleasă, canalul și ordinea apelurilor. Cu ambele canale distincte, o scriere târzie pe stânga schimbă doar comanda lui A. Cu referințele legate amândouă la A, B păstrează comanda anterioară chiar dacă nu mai există nicio scriere din OpMode.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=servo-command-ownership&amp;team=1">Vezi ordinea scrierilor în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-13">Revino la identitatea referințelor în Java</a> · <a href="https://acmerobotics.github.io/ftc-dashboard/features#configuration-variables">FTC Dashboard · Configuration Variables</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/10.3.0/com/qualcomm/robotcore/hardware/Servo.html">FTC SDK · Servo</a></p>
<h2>26. Methods trebuie să exprime intenție</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_servo_command_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_servo_command_patches where public_id=item.public_id order by ordinal loop
      if cardinality(string_to_array(global_body,edit.anchor)) is distinct from 2
         or cardinality(string_to_array(team_body,edit.anchor)) is distinct from 2 then
        raise exception 'Lesson % missing unique anchor %',item.public_id,edit.ordinal;
      end if;
      global_body := replace(global_body,edit.anchor,edit.global_replacement);
      team_body := replace(team_body,edit.anchor,edit.team_replacement);
    end loop;

    update public.atlas_nodes set content=global_body where project_id='ftc-main' and id=item.public_id;
    update public.atlas_team_nodes set content=team_body,
      source_snapshot=public.atlas_public_source_snapshot('ftc-main',item.public_id)
      where project_id='ftc-main' and team_id=1 and id=item.team_id;
  end loop;
end
$apply$;

commit;

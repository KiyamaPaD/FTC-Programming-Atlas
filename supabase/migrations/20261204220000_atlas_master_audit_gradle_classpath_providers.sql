-- Atlas audit: compare compile and runtime dependency paths and class providers.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_gradle_classpath_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_gradle_classpath_patches values
(999531, 77, $atlas_text$3822873931a33755a3af8171ee2446a7$atlas_text$, $atlas_text$9adbde42aafcb104fc8b1ac1032c0804$atlas_text$, 1, $atlas_text$<h2>Surse pentru verificările practice</h2>$atlas_text$, $atlas_text$<h3>Compară classpath-ul de compilare cu cel de rulare</h3>
<p>Într-un graf didactic, <code>TeamCode</code> declară o bibliotecă A prin <code>implementation</code> și o bibliotecă B prin <code>runtimeOnly</code>. A cere <code>org.example:telemetry:1.0</code>, iar B cere <code>org.example:telemetry:2.0</code>. Cu selecția implicită pentru aceste două versiuni fixe și fără alte reguli, Gradle rezolvă separat cele două configurații ale variantei:</p>
<table><thead><tr><th>Configurație</th><th>Cereri pentru modul</th><th>Versiune selectată</th></tr></thead><tbody>
<tr><td><code>debugCompileClasspath</code></td><td>Prin A: 1.0</td><td>1.0</td></tr>
<tr><td><code>debugRuntimeClasspath</code></td><td>Prin A: 1.0. Prin B: 2.0.</td><td>2.0</td></tr>
</tbody></table>
<p>Într-un raport Gradle, <code>org.example:telemetry:1.0 → 2.0</code> arată că o cerere de 1.0 a fost rezolvată prin 2.0 în acea configurație. Săgeata nu indică prezența ambelor versiuni. Dacă versiunea aleasă surprinde, caută secțiunea <em>Selection reasons</em> și căile inverse din raport. Pot exista constrângeri, o platformă, o substituție sau reguli ale proiectului care schimbă rezultatul.</p>
<pre><code>./gradlew :TeamCode:dependencyInsight --configuration debugCompileClasspath --dependency org.example:telemetry
./gradlew :TeamCode:dependencyInsight --configuration debugRuntimeClasspath --dependency org.example:telemetry</code></pre>
<p>Comenzile sunt pentru exemplul didactic, cu modul și configurații ilustrative. În proiectul real, înlocuiește selectorul cu modulul din raport și verifică numele variantei folosite de build. Pe Windows PowerShell, wrapperul se invocă prin <code>.\gradlew.bat</code>. Salvează ambele rapoarte cu aceeași versiune a wrapperului și aceeași configurare. Raportul care a inspectat compilarea nu descrie singur ce ajunge în runtime.</p>
<p><strong>Exersează.</strong> Dacă B este eliminată, ce versiune se rezolvă la rulare? Dacă A dispare, de ce poți avea o versiune la rulare deși compilarea nu afișează nicio cerere pentru acel modul?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=gradle-classpath-providers">Urmărește selecția pe cele două classpath-uri</a> · <a href="https://ftcprogrammingatlas.com/node/999532">Verifică providerii când apare aceeași clasă în module diferite</a> · <a href="https://docs.gradle.org/current/userguide/viewing_debugging_dependencies.html">Gradle · Rapoarte de dependențe</a></p>
<h2>Surse pentru verificările practice</h2>$atlas_text$, $atlas_text$<h3>Compară classpath-ul de compilare cu cel de rulare</h3>
<p>Într-un graf didactic, <code>TeamCode</code> declară o bibliotecă A prin <code>implementation</code> și o bibliotecă B prin <code>runtimeOnly</code>. A cere <code>org.example:telemetry:1.0</code>, iar B cere <code>org.example:telemetry:2.0</code>. Cu selecția implicită pentru aceste două versiuni fixe și fără alte reguli, Gradle rezolvă separat cele două configurații ale variantei:</p>
<table><thead><tr><th>Configurație</th><th>Cereri pentru modul</th><th>Versiune selectată</th></tr></thead><tbody>
<tr><td><code>debugCompileClasspath</code></td><td>Prin A: 1.0</td><td>1.0</td></tr>
<tr><td><code>debugRuntimeClasspath</code></td><td>Prin A: 1.0. Prin B: 2.0.</td><td>2.0</td></tr>
</tbody></table>
<p>Într-un raport Gradle, <code>org.example:telemetry:1.0 → 2.0</code> arată că o cerere de 1.0 a fost rezolvată prin 2.0 în acea configurație. Săgeata nu indică prezența ambelor versiuni. Dacă versiunea aleasă surprinde, caută secțiunea <em>Selection reasons</em> și căile inverse din raport. Pot exista constrângeri, o platformă, o substituție sau reguli ale proiectului care schimbă rezultatul.</p>
<pre><code>./gradlew :TeamCode:dependencyInsight --configuration debugCompileClasspath --dependency org.example:telemetry
./gradlew :TeamCode:dependencyInsight --configuration debugRuntimeClasspath --dependency org.example:telemetry</code></pre>
<p>Comenzile sunt pentru exemplul didactic, cu modul și configurații ilustrative. În proiectul real, înlocuiește selectorul cu modulul din raport și verifică numele variantei folosite de build. Pe Windows PowerShell, wrapperul se invocă prin <code>.\gradlew.bat</code>. Salvează ambele rapoarte cu aceeași versiune a wrapperului și aceeași configurare. Raportul care a inspectat compilarea nu descrie singur ce ajunge în runtime.</p>
<p><strong>Exersează.</strong> Dacă B este eliminată, ce versiune se rezolvă la rulare? Dacă A dispare, de ce poți avea o versiune la rulare deși compilarea nu afișează nicio cerere pentru acel modul?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=gradle-classpath-providers&amp;team=1">Urmărește selecția pe cele două classpath-uri</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-78">Verifică providerii când apare aceeași clasă în module diferite</a> · <a href="https://docs.gradle.org/current/userguide/viewing_debugging_dependencies.html">Gradle · Rapoarte de dependențe</a></p>
<h2>Surse pentru verificările practice</h2>$atlas_text$),
(999532, 78, $atlas_text$6dd8808afc2b79fc0a2cb4d42eaf7561$atlas_text$, $atlas_text$6cf305f74da2fc78ffdcd59f08c87efa$atlas_text$, 1, $atlas_text$<h2>Surse pentru verificările practice</h2>$atlas_text$, $atlas_text$<h3>O excludere pe calea A lasă calea B deschisă</h3>
<p>Peste graful din lecția Gradle &amp; Maven adăugăm un modul alternativ <code>org.alt:telemetry-bridge:1.0</code>, prezent la compilare și rulare. Atât <code>org.example:telemetry</code>, cât și modulul alternativ conțin <code>demo.telemetry.TelemetryBridge</code>. Gradle poate alege o singură versiune pentru primul modul, în timp ce al doilea rămâne separat fiindcă are alte coordonate. Astfel, rezolvarea versiunilor poate lăsa doi furnizori pentru aceeași clasă.</p>
<table><thead><tr><th>Intervenție în graful sintetic</th><th>Provideri la compilare</th><th>Provideri la rulare</th></tr></thead><tbody>
<tr><td>Fără excludere.</td><td>2</td><td>2</td></tr>
<tr><td>Excluzi modulul original numai pe calea A.</td><td>1</td><td>2, fiindcă B încă îl cere.</td></tr>
<tr><td>Excluzi modulul original pe ambele căi.</td><td>1</td><td>1, alternativa.</td></tr>
<tr><td>Excluzi ambele căi și elimini alternativa.</td><td>0</td><td>0, cu risc de clasă lipsă dacă este folosită.</td></tr>
</tbody></table>
<p>O excludere declarată pe o relație nu șterge celelalte căi din graf. Începe cu raportul <code>dependencyInsight</code> pentru fiecare modul, în configurația unde apare problema. Caută apoi clasa exactă în JAR sau în <code>classes.jar</code> și eventualele JAR-uri incluse de un AAR. Aceasta confirmă ce arhive furnizează clasa. O clasă împachetată în interiorul unui artifact poate să nu apară ca modul tranzitiv separat. În acel caz, un <code>exclude</code> pe un modul inexistent în arbore nu scoate clasa din arhivă.</p>
<p>Când ai identificat căile reale, limitează corecția la modulul și relațiile necesare. Verifică și că providerul rămas oferă metodele folosite. O singură definiție a clasei dovedește unicitatea pe classpath-ul inspectat. Compatibilitatea binară se verifică prin build și prin rularea unui exemplu care trece prin API-ul folosit.</p>
<p><strong>Exersează.</strong> Dacă excluzi doar B, câți provideri rămân la rulare și ce versiune a modulului original se selectează? De ce un import Java neschimbat nu arată ce artifact furnizează clasa?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=gradle-classpath-providers">Exclude pe rând fiecare cale în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999531">Citește diferențele dintre compilare și rulare</a> · <a href="https://docs.gradle.org/current/userguide/how_to_exclude_transitive_dependencies.html">Gradle · Excluderi tranzitive</a></p>
<h2>Surse pentru verificările practice</h2>$atlas_text$, $atlas_text$<h3>O excludere pe calea A lasă calea B deschisă</h3>
<p>Peste graful din lecția Gradle &amp; Maven adăugăm un modul alternativ <code>org.alt:telemetry-bridge:1.0</code>, prezent la compilare și rulare. Atât <code>org.example:telemetry</code>, cât și modulul alternativ conțin <code>demo.telemetry.TelemetryBridge</code>. Gradle poate alege o singură versiune pentru primul modul, în timp ce al doilea rămâne separat fiindcă are alte coordonate. Astfel, rezolvarea versiunilor poate lăsa doi furnizori pentru aceeași clasă.</p>
<table><thead><tr><th>Intervenție în graful sintetic</th><th>Provideri la compilare</th><th>Provideri la rulare</th></tr></thead><tbody>
<tr><td>Fără excludere.</td><td>2</td><td>2</td></tr>
<tr><td>Excluzi modulul original numai pe calea A.</td><td>1</td><td>2, fiindcă B încă îl cere.</td></tr>
<tr><td>Excluzi modulul original pe ambele căi.</td><td>1</td><td>1, alternativa.</td></tr>
<tr><td>Excluzi ambele căi și elimini alternativa.</td><td>0</td><td>0, cu risc de clasă lipsă dacă este folosită.</td></tr>
</tbody></table>
<p>O excludere declarată pe o relație nu șterge celelalte căi din graf. Începe cu raportul <code>dependencyInsight</code> pentru fiecare modul, în configurația unde apare problema. Caută apoi clasa exactă în JAR sau în <code>classes.jar</code> și eventualele JAR-uri incluse de un AAR. Aceasta confirmă ce arhive furnizează clasa. O clasă împachetată în interiorul unui artifact poate să nu apară ca modul tranzitiv separat. În acel caz, un <code>exclude</code> pe un modul inexistent în arbore nu scoate clasa din arhivă.</p>
<p>Când ai identificat căile reale, limitează corecția la modulul și relațiile necesare. Verifică și că providerul rămas oferă metodele folosite. O singură definiție a clasei dovedește unicitatea pe classpath-ul inspectat. Compatibilitatea binară se verifică prin build și prin rularea unui exemplu care trece prin API-ul folosit.</p>
<p><strong>Exersează.</strong> Dacă excluzi doar B, câți provideri rămân la rulare și ce versiune a modulului original se selectează? De ce un import Java neschimbat nu arată ce artifact furnizează clasa?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=gradle-classpath-providers&amp;team=1">Exclude pe rând fiecare cale în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-77">Citește diferențele dintre compilare și rulare</a> · <a href="https://docs.gradle.org/current/userguide/how_to_exclude_transitive_dependencies.html">Gradle · Excluderi tranzitive</a></p>
<h2>Surse pentru verificările practice</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_gradle_classpath_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_gradle_classpath_patches where public_id=item.public_id order by ordinal loop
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

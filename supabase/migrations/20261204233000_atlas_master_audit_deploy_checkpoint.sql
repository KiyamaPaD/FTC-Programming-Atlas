-- Atlas audit: verify the path from TeamCode to the running OpMode.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_deploy_checkpoint_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_deploy_checkpoint_patches values
(999032, 11, $atlas_text$ce52843f330faae08da78f965f523e6b$atlas_text$, $atlas_text$4c9cd08bd3284f0a41152e0707dbf9f5$atlas_text$, 1, $atlas_text$<h2>12. Primul contact cu un OpMode</h2>$atlas_text$, $atlas_text$<h3>Verifică ce versiune rulează după INIT</h3>
<p>În fluxul Android Studio, urmărești patru lucruri. Fișierul Java editat stă pe calculator. Build-ul produce un APK. Instalarea pune acel APK pe un anumit Hub. Driver Station afișează mesajele primite de la Robot Controller-ul la care este conectat.</p>
<p>Creează în <code>TeamCode</code> fișierul <code>DeployCheck.java</code>, în pachetul standard. Selectează <strong>Deploy Check</strong> din lista TeleOp și apasă <strong>INIT</strong>. Acest OpMode trimite un marcaj în telemetrie și așteaptă START. Poți termina verificarea cu STOP din INIT.</p>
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
<p>După o instalare reușită, schimbă <code>check-02</code> în <code>check-03</code> și încearcă întâi doar un build. La următorul INIT pe același Hub vei vedea încă <code>check-02</code>. Instalează noul APK și repetă proba. Marcajul confirmă că versiunea așteptată a acestui OpMode a ajuns să ruleze. Pentru a identifica versiunea întregii aplicații, etichetează separat build-ul și păstrează commitul folosit.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ftc-deploy-checkpoint">Urmărește versiunea în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999469">Continuă cu diagnosticul din Android Studio</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/android_studios.pdf#page=171">FIRST · Creating and Running an OpMode</a></p>
<h2>12. Primul contact cu un OpMode</h2>$atlas_text$, $atlas_text$<h3>Verifică ce versiune rulează după INIT</h3>
<p>În fluxul Android Studio, urmărești patru lucruri. Fișierul Java editat stă pe calculator. Build-ul produce un APK. Instalarea pune acel APK pe un anumit Hub. Driver Station afișează mesajele primite de la Robot Controller-ul la care este conectat.</p>
<p>Creează în <code>TeamCode</code> fișierul <code>DeployCheck.java</code>, în pachetul standard. Selectează <strong>Deploy Check</strong> din lista TeleOp și apasă <strong>INIT</strong>. Acest OpMode trimite un marcaj în telemetrie și așteaptă START. Poți termina verificarea cu STOP din INIT.</p>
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
<p>După o instalare reușită, schimbă <code>check-02</code> în <code>check-03</code> și încearcă întâi doar un build. La următorul INIT pe același Hub vei vedea încă <code>check-02</code>. Instalează noul APK și repetă proba. Marcajul confirmă că versiunea așteptată a acestui OpMode a ajuns să ruleze. Pentru a identifica versiunea întregii aplicații, etichetează separat build-ul și păstrează commitul folosit.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ftc-deploy-checkpoint&amp;team=1">Urmărește versiunea în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-12">Continuă cu diagnosticul din Android Studio</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/android_studios.pdf#page=171">FIRST · Creating and Running an OpMode</a></p>
<h2>12. Primul contact cu un OpMode</h2>$atlas_text$),
(999469, 12, $atlas_text$1c22671d86853b6fa6b25cd9f671399a$atlas_text$, $atlas_text$bafb0e898a03386eb14f93c5a8be2184$atlas_text$, 1, $atlas_text$<h2>11. Device selector — unde alegi Control Hub-ul</h2>$atlas_text$, $atlas_text$<h3>Unde s-a oprit traseul dintre Build și INIT?</h3>
<p>Presupune că Driver Station este conectat la Hub A. Și A, și Hub B pornesc cu versiunea 1. Tocmai ai schimbat marcajul din <code>Deploy Check</code> și te aștepți la versiunea 2. Folosește o dovadă diferită la fiecare etapă.</p>
<table><thead><tr><th>Ce observi</th><th>Ce verifici mai departe</th></tr></thead><tbody>
<tr><td>Build-ul eșuează.</td><td>Deschide ieșirea din Build și citește prima eroare care indică un fișier sau un task. Nu ai un APK nou din această încercare.</td></tr>
<tr><td>Build-ul reușește și A arată versiunea 1.</td><td>Verifică dacă ai executat Run cu configurația TeamCode și dacă ieșirea confirmă instalarea pe A. Compară identitatea țintei în Android Studio cu Hub-ul conectat la Driver Station.</td></tr>
<tr><td>Instalarea a reușit pe B, iar A arată versiunea 1.</td><td>Ai actualizat alt dispozitiv. Selectează A ca țintă și repetă instalarea pe el.</td></tr>
<tr><td>Ai confirmat versiunea 2 pe A, dar testul lipsește din lista TeleOp.</td><td>Verifică dacă fișierul se află în sursele compilate din TeamCode, dacă are <code>@TeleOp</code> și dacă nu păstrează <code>@Disabled</code> dintr-un sample copiat.</td></tr>
</tbody></table>
<p>Dacă OpMode-ul apare în listă, apasă INIT înainte să cauți marcajul în telemetrie. Lista confirmă că OpMode-ul a fost înregistrat. Marcajul confirmă execuția versiunii așteptate a OpMode-ului. Un rând <code>device</code> din <code>adb devices</code> confirmă comunicarea ADB, iar rezultatul instalării se verifică separat în ieșirea Run.</p>
<p><strong>Exersează.</strong> Dacă B primește versiunea 2 și Driver Station rămâne conectat la A, prezice ce versiune vezi după INIT. Apoi presupune că A a primit 2 și că testul are <code>@Disabled</code>. Ce dovadă despre instalare mai poți folosi când marcajul testului lipsește?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ftc-deploy-checkpoint">Separă build-ul, ținta și disponibilitatea OpMode-ului</a> · <a href="https://ftcprogrammingatlas.com/node/999032">Revino la exemplul Deploy Check</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/android_studios.pdf#page=173">FIRST · Sample OpModes</a></p>
<h2>11. Device selector — unde alegi Control Hub-ul</h2>$atlas_text$, $atlas_text$<h3>Unde s-a oprit traseul dintre Build și INIT?</h3>
<p>Presupune că Driver Station este conectat la Hub A. Și A, și Hub B pornesc cu versiunea 1. Tocmai ai schimbat marcajul din <code>Deploy Check</code> și te aștepți la versiunea 2. Folosește o dovadă diferită la fiecare etapă.</p>
<table><thead><tr><th>Ce observi</th><th>Ce verifici mai departe</th></tr></thead><tbody>
<tr><td>Build-ul eșuează.</td><td>Deschide ieșirea din Build și citește prima eroare care indică un fișier sau un task. Nu ai un APK nou din această încercare.</td></tr>
<tr><td>Build-ul reușește și A arată versiunea 1.</td><td>Verifică dacă ai executat Run cu configurația TeamCode și dacă ieșirea confirmă instalarea pe A. Compară identitatea țintei în Android Studio cu Hub-ul conectat la Driver Station.</td></tr>
<tr><td>Instalarea a reușit pe B, iar A arată versiunea 1.</td><td>Ai actualizat alt dispozitiv. Selectează A ca țintă și repetă instalarea pe el.</td></tr>
<tr><td>Ai confirmat versiunea 2 pe A, dar testul lipsește din lista TeleOp.</td><td>Verifică dacă fișierul se află în sursele compilate din TeamCode, dacă are <code>@TeleOp</code> și dacă nu păstrează <code>@Disabled</code> dintr-un sample copiat.</td></tr>
</tbody></table>
<p>Dacă OpMode-ul apare în listă, apasă INIT înainte să cauți marcajul în telemetrie. Lista confirmă că OpMode-ul a fost înregistrat. Marcajul confirmă execuția versiunii așteptate a OpMode-ului. Un rând <code>device</code> din <code>adb devices</code> confirmă comunicarea ADB, iar rezultatul instalării se verifică separat în ieșirea Run.</p>
<p><strong>Exersează.</strong> Dacă B primește versiunea 2 și Driver Station rămâne conectat la A, prezice ce versiune vezi după INIT. Apoi presupune că A a primit 2 și că testul are <code>@Disabled</code>. Ce dovadă despre instalare mai poți folosi când marcajul testului lipsește?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ftc-deploy-checkpoint&amp;team=1">Separă build-ul, ținta și disponibilitatea OpMode-ului</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-11">Revino la exemplul Deploy Check</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/android_studios.pdf#page=173">FIRST · Sample OpModes</a></p>
<h2>11. Device selector — unde alegi Control Hub-ul</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_deploy_checkpoint_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_deploy_checkpoint_patches where public_id=item.public_id order by ordinal loop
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

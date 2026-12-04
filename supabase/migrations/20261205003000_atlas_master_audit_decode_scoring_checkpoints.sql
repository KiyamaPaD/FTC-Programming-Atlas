-- Atlas audit: distinguish the DECODE match clock from assessment checkpoints.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_decode_scoring_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_decode_scoring_patches values
(999584, 5, $atlas_text$8410c099a39ff57f4776c2294b9ff99f$atlas_text$, $atlas_text$8410c099a39ff57f4776c2294b9ff99f$atlas_text$, 1, $atlas_text$<h2>Manualul și Atlasul</h2>$atlas_text$, $atlas_text$<h3>Verifică o concluzie de scoring în manual, pas cu pas</h3>
<p>Folosește ediția arhivată <strong>DECODE 2025–2026, TU32</strong> pentru proba de mai jos. Întrebarea este când se evaluează AUTO PATTERN la un eveniment standard, dacă toate piesele se opresc la 10 s după semnalul de final AUTO.</p>
<ol><li>În secțiunea 10.4, găsește intervalul standard dintre AUTO și TELEOP. În această ediție sunt 8 s.</li><li>În secțiunea 10.5, litera B, identifică cele două evenimente dintre care alegi primul. Sunt momentul în care piesele ajung în repaus după AUTO și începutul TELEOP. Cu 10 s până la repaus și TELEOP la 8 s, evaluarea cade la 8 s după AUTO.</li><li>În secțiunea 15.2.2, verifică excepția pentru FIRST Championship. Acolo tranziția din această ediție este de 15 s. Cu aceleași 10 s până la repaus, evaluarea cade la 10 s după AUTO.</li><li>În nota de echipă, păstrează sezonul, revizia, tipul evenimentului, secțiunile și faptele observate. Pentru un eveniment viitor, repetă căutarea în manualul și actualizările aplicabile acelui eveniment.</li></ol>
<p><strong>Exersează.</strong> Dacă cineva citează doar secțiunea 10.4, ce informație îi mai trebuie ca să explice ambele rezultate?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=decode-scoring-checkpoints">Compară momentele în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999587">Vezi cum separi cronometrele într-un meci</a> · <a href="https://ftc-resources.firstinspires.org/ftc/archive/2026/game/cm-html/DECODE_Competition_Manual_TU32.htm">FIRST · Arhiva DECODE, TU32</a></p>
<h2>Manualul și Atlasul</h2>$atlas_text$, $atlas_text$<h3>Verifică o concluzie de scoring în manual, pas cu pas</h3>
<p>Folosește ediția arhivată <strong>DECODE 2025–2026, TU32</strong> pentru proba de mai jos. Întrebarea este când se evaluează AUTO PATTERN la un eveniment standard, dacă toate piesele se opresc la 10 s după semnalul de final AUTO.</p>
<ol><li>În secțiunea 10.4, găsește intervalul standard dintre AUTO și TELEOP. În această ediție sunt 8 s.</li><li>În secțiunea 10.5, litera B, identifică cele două evenimente dintre care alegi primul. Sunt momentul în care piesele ajung în repaus după AUTO și începutul TELEOP. Cu 10 s până la repaus și TELEOP la 8 s, evaluarea cade la 8 s după AUTO.</li><li>În secțiunea 15.2.2, verifică excepția pentru FIRST Championship. Acolo tranziția din această ediție este de 15 s. Cu aceleași 10 s până la repaus, evaluarea cade la 10 s după AUTO.</li><li>În nota de echipă, păstrează sezonul, revizia, tipul evenimentului, secțiunile și faptele observate. Pentru un eveniment viitor, repetă căutarea în manualul și actualizările aplicabile acelui eveniment.</li></ol>
<p><strong>Exersează.</strong> Dacă cineva citează doar secțiunea 10.4, ce informație îi mai trebuie ca să explice ambele rezultate?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=decode-scoring-checkpoints&amp;team=1">Compară momentele în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-8">Vezi cum separi cronometrele într-un meci</a> · <a href="https://ftc-resources.firstinspires.org/ftc/archive/2026/game/cm-html/DECODE_Competition_Manual_TU32.htm">FIRST · Arhiva DECODE, TU32</a></p>
<h2>Manualul și Atlasul</h2>$atlas_text$),
(999587, 8, $atlas_text$974e863fccd0293544567aa5e683ca34$atlas_text$, $atlas_text$b1a8efb9f2ddde9e44ab77eca8691b1a$atlas_text$, 1, $atlas_text$<h2>11. Scor live vs. scor final</h2>$atlas_text$, $atlas_text$<h3>Semnalul, criteriul piesei și evaluarea pot avea momente diferite</h3>
<p>Într-o rejucare pe hârtie a unui meci DECODE, notează <strong>0 s la finalul AUTO</strong>. La 4 s după acel semnal, o piesă îndeplinește deja criteriul de scoring pentru CLASSIFIED sau OVERFLOW. Toate piesele se opresc la 10 s. În scenariul standard din manualul arhivat TU32, TELEOP începe la 8 s după finalul AUTO.</p>
<table><thead><tr><th>Observație</th><th>Timp de la finalul AUTO</th><th>Cum o citești în acest exemplu</th></tr></thead><tbody>
<tr><td>O piesă îndeplinește criteriul.</td><td>4 s</td><td>La litera A din 10.5, evaluarea acelei piese îi poate atribui rezultatul la AUTO, fiindcă a îndeplinit criteriul înainte de TELEOP.</td></tr>
<tr><td>Începe TELEOP.</td><td>8 s</td><td>La litera B, acesta este momentul evaluării AUTO PATTERN fiindcă piesele încă nu au ajuns în repaus.</td></tr>
<tr><td>Se opresc toate piesele din scenariu.</td><td>10 s</td><td>În scenariul standard a trecut momentul evaluării AUTO PATTERN.</td></tr>
</tbody></table>
<p>Separă în jurnal momentul când robotul a comandat o acțiune, momentul când piesa a ajuns în starea cerută și momentul de evaluare definit de manual. Exemplul urmărește doar criteriile de evaluare din DECODE. Regulile de operare ale robotului, penalizările și scorul final se citesc separat.</p>
<p><strong>Exersează.</strong> Dacă piesa îndeplinește criteriul chiar la începutul TELEOP, mai este îndeplinită condiția „înainte de TELEOP” din litera A? Ce se schimbă în cazul FIRST Championship dacă păstrezi aceleași observații pe teren?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=decode-scoring-checkpoints">Mută momentele în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999584">Vezi traseul prin manual și excepția Championship</a></p>
<h2>11. Scor live vs. scor final</h2>$atlas_text$, $atlas_text$<h3>Semnalul, criteriul piesei și evaluarea pot avea momente diferite</h3>
<p>Într-o rejucare pe hârtie a unui meci DECODE, notează <strong>0 s la finalul AUTO</strong>. La 4 s după acel semnal, o piesă îndeplinește deja criteriul de scoring pentru CLASSIFIED sau OVERFLOW. Toate piesele se opresc la 10 s. În scenariul standard din manualul arhivat TU32, TELEOP începe la 8 s după finalul AUTO.</p>
<table><thead><tr><th>Observație</th><th>Timp de la finalul AUTO</th><th>Cum o citești în acest exemplu</th></tr></thead><tbody>
<tr><td>O piesă îndeplinește criteriul.</td><td>4 s</td><td>La litera A din 10.5, evaluarea acelei piese îi poate atribui rezultatul la AUTO, fiindcă a îndeplinit criteriul înainte de TELEOP.</td></tr>
<tr><td>Începe TELEOP.</td><td>8 s</td><td>La litera B, acesta este momentul evaluării AUTO PATTERN fiindcă piesele încă nu au ajuns în repaus.</td></tr>
<tr><td>Se opresc toate piesele din scenariu.</td><td>10 s</td><td>În scenariul standard a trecut momentul evaluării AUTO PATTERN.</td></tr>
</tbody></table>
<p>Separă în jurnal momentul când robotul a comandat o acțiune, momentul când piesa a ajuns în starea cerută și momentul de evaluare definit de manual. Exemplul urmărește doar criteriile de evaluare din DECODE. Regulile de operare ale robotului, penalizările și scorul final se citesc separat.</p>
<p><strong>Exersează.</strong> Dacă piesa îndeplinește criteriul chiar la începutul TELEOP, mai este îndeplinită condiția „înainte de TELEOP” din litera A? Ce se schimbă în cazul FIRST Championship dacă păstrezi aceleași observații pe teren?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=decode-scoring-checkpoints&amp;team=1">Mută momentele în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-5">Vezi traseul prin manual și excepția Championship</a></p>
<h2>11. Scor live vs. scor final</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_decode_scoring_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_decode_scoring_patches where public_id=item.public_id order by ordinal loop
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

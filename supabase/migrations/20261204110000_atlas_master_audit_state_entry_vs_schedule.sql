-- Atlas audit: OpMode timing and state entry versus global schedule.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_state_schedule_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_state_schedule_patches values
(999471, 14, $atlas_text$1f80915b1f065d615542fb57ea8aa2bc$atlas_text$, $atlas_text$c8a87ef5c3897548a78d8605e608fd0a$atlas_text$, 1, $atlas_text$<h2>12. Linear vs iterative</h2>$atlas_text$, $atlas_text$<h3>Un cronometru poate expira între două iterații</h3>
<p>Imaginează-ți că vrei să aprinzi un LED de test la 100 ms după START. La 80 ms, ultima iterație vede că este prea devreme. Apoi apare o pauză, iar următoarea iterație începe abia la 160 ms. Cronometrul a trecut de 100 ms în timpul pauzei. Comanda poate fi trimisă abia la 160 ms, când codul verifică din nou condiția. Până atunci rămâne aplicată comanda anterioară.</p>
<p>Într-un <code>OpMode</code> iterativ, poți salva reperul în <code>start()</code>, apoi citești timpul o dată în fiecare <code>loop()</code>. Într-un <code>LinearOpMode</code>, îl salvezi după <code>waitForStart()</code>, după verificarea că rularea este activă, și citești timpul în bucla <code>while (opModeIsActive())</code>. În ambele cazuri, diferența dintre două citiri <code>System.nanoTime()</code> dă timpul scurs conform aceluiași ceas. Compară cu <code>&gt;=</code>, fiindcă programul poate trece de prag fără să observe egalitatea.</p>
<table><thead><tr><th>Moment</th><th>Ce se întâmplă</th><th>Semnal</th></tr></thead><tbody>
<tr><td>80 ms</td><td>Bucla verifică și revine mai târziu</td><td>Stins</td></tr>
<tr><td>100 ms</td><td>Pragul e atins în timpul pauzei</td><td>Rămâne stins</td></tr>
<tr><td>160 ms</td><td>Bucla observă prima dată că pragul a trecut</td><td>Poate aprinde LED-ul</td></tr>
</tbody></table>
<p>Dacă LED-ul este deja aprins când bucla face o pauză, apare fenomenul invers. Comanda de stingere poate fi întârziată până la prima iterație care are ocazia să o trimită. Un termen verificat în <code>loop()</code> descrie când programul poate lua o decizie. Timpul exact la care se schimbă ieșirea depinde și de executarea comenzii și de hardware.</p>
<p>Testează fără actuatori. Afișează timpul planificat și timpul la care bucla a emis comanda. În simulator, întârzierea este introdusă deliberat prin eliminarea unor iterații. Pentru o secvență reală păstrează controalele și telemetria active între tranziții, cu o stare care memorează ce urmează să faci.</p>
<p><strong>Exersează.</strong> Dacă pragul este 105 ms și iterațiile încep la 100 și 120 ms, când se poate emite comanda? Dacă o condiție folosește egalitate exactă, mai este garantată pornirea în exemplul acesta?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=state-entry-vs-schedule">Mută prima iterație după pauză</a> · <a href="https://ftcprogrammingatlas.com/node/999481">Alege reperul unui temporizator într-o mașină de stări</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/android_studios.pdf#page=189">FIRST · Rularea unui OpMode</a></p>
<h2>12. Linear vs iterative</h2>$atlas_text$, $atlas_text$<h3>Un cronometru poate expira între două iterații</h3>
<p>Imaginează-ți că vrei să aprinzi un LED de test la 100 ms după START. La 80 ms, ultima iterație vede că este prea devreme. Apoi apare o pauză, iar următoarea iterație începe abia la 160 ms. Cronometrul a trecut de 100 ms în timpul pauzei. Comanda poate fi trimisă abia la 160 ms, când codul verifică din nou condiția. Până atunci rămâne aplicată comanda anterioară.</p>
<p>Într-un <code>OpMode</code> iterativ, poți salva reperul în <code>start()</code>, apoi citești timpul o dată în fiecare <code>loop()</code>. Într-un <code>LinearOpMode</code>, îl salvezi după <code>waitForStart()</code>, după verificarea că rularea este activă, și citești timpul în bucla <code>while (opModeIsActive())</code>. În ambele cazuri, diferența dintre două citiri <code>System.nanoTime()</code> dă timpul scurs conform aceluiași ceas. Compară cu <code>&gt;=</code>, fiindcă programul poate trece de prag fără să observe egalitatea.</p>
<table><thead><tr><th>Moment</th><th>Ce se întâmplă</th><th>Semnal</th></tr></thead><tbody>
<tr><td>80 ms</td><td>Bucla verifică și revine mai târziu</td><td>Stins</td></tr>
<tr><td>100 ms</td><td>Pragul e atins în timpul pauzei</td><td>Rămâne stins</td></tr>
<tr><td>160 ms</td><td>Bucla observă prima dată că pragul a trecut</td><td>Poate aprinde LED-ul</td></tr>
</tbody></table>
<p>Dacă LED-ul este deja aprins când bucla face o pauză, apare fenomenul invers. Comanda de stingere poate fi întârziată până la prima iterație care are ocazia să o trimită. Un termen verificat în <code>loop()</code> descrie când programul poate lua o decizie. Timpul exact la care se schimbă ieșirea depinde și de executarea comenzii și de hardware.</p>
<p>Testează fără actuatori. Afișează timpul planificat și timpul la care bucla a emis comanda. În simulator, întârzierea este introdusă deliberat prin eliminarea unor iterații. Pentru o secvență reală păstrează controalele și telemetria active între tranziții, cu o stare care memorează ce urmează să faci.</p>
<p><strong>Exersează.</strong> Dacă pragul este 105 ms și iterațiile încep la 100 și 120 ms, când se poate emite comanda? Dacă o condiție folosește egalitate exactă, mai este garantată pornirea în exemplul acesta?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=state-entry-vs-schedule&amp;team=1">Mută prima iterație după pauză</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-25">Alege reperul unui temporizator într-o mașină de stări</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/android_studios.pdf#page=189">FIRST · Rularea unui OpMode</a></p>
<h2>12. Linear vs iterative</h2>$atlas_text$),
(999481, 25, $atlas_text$9cb2852ed4704772aeebbbc52cbb8764$atlas_text$, $atlas_text$66d679b03565a8e3b4148a0594d67e15$atlas_text$, 1, $atlas_text$<h2>8. Entry actions</h2>$atlas_text$, $atlas_text$<h3>Durata minimă și fereastra fixă au repere diferite</h3>
<p>Vrei să semnalizezi de la 100 la 200 ms după START. Bucla întârzie și revine abia la 160 ms. Regula corectă depinde de ce ai promis. Dacă ai promis un semnal în acea fereastră, au rămas doar 40 ms. Dacă ai promis că semnalul va dura minimum 100 ms de la aprindere, îl stingi cel mai devreme la 260 ms. Cele două reguli coincid când semnalul pornește la timp.</p>
<p>Notează cu \(t_0\) momentul de START și cu \(t_e\) momentul efectiv al intrării în starea ACTIV. Pentru fereastra fixă \([t_0+100\,\mathrm{ms},t_0+200\,\mathrm{ms})\), definești sfârșitul din același reper ca începutul. Pentru o durată minimă, folosești timpul intrării și durata \(D=100\,\mathrm{ms}\).</p>
\[
t_{\text{sfârșit, fix}}=t_0+200\,\mathrm{ms},\qquad
t_{\text{sfârșit, rel}}=t_e+D .
\]
<table><thead><tr><th>Prima iterație disponibilă</th><th>Fereastră fixă</th><th>Durată de la intrare</th></tr></thead><tbody>
<tr><td>100 ms</td><td>Aprins până la 200 ms</td><td>Aprins până la 200 ms</td></tr>
<tr><td>160 ms</td><td>Aprins până la 200 ms, timp activ 40 ms</td><td>Aprins până la 260 ms, timp activ 100 ms</td></tr>
<tr><td>220 ms</td><td>Fereastră trecută. Semnalul este omis</td><td>Aprins până la 320 ms, timp activ 100 ms</td></tr>
</tbody></table>
<p>Tabelul presupune o iterație exact la fiecare moment de stingere. Pentru ca o stare să rămână activă minimum \(D\), reține timpul la tranziția reală către starea respectivă, apoi verifică <code>elapsed &gt;= duration</code> în iterațiile următoare. În Java, metoda <code>setState()</code> din lecție este un loc potrivit pentru resetarea cronometrului la intrare. Pentru fereastra fixă, compari continuu față de reperul START. Verifică întâi dacă fereastra a expirat înainte să emiți semnalul.</p>
<p>Exemplul descrie un LED de test care poate fi omis. Pentru o acțiune obligatorie, cum ar fi confirmarea unui senzor înainte de a porni un mecanism, stabilește o tranziție pentru termen depășit. De exemplu, intri în FAULT și păstrezi comanda oprită. Faptul că ceasul a trecut de o etapă nu confirmă că acțiunea a fost executată.</p>
<p><strong>Exersează.</strong> La o revenire la 180 ms, calculează durata ambelor semnale. Dacă următoarea verificare după pragul de stingere vine cu 20 ms târziu, cum se schimbă durata măsurată?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=state-entry-vs-schedule">Compară cele două reguli în simulator</a> · <a href="https://ftcprogrammingatlas.com/node/999471">Vezi când ajunge OpMode-ul să verifice pragul</a></p>
<h2>8. Entry actions</h2>$atlas_text$, $atlas_text$<h3>Durata minimă și fereastra fixă au repere diferite</h3>
<p>Vrei să semnalizezi de la 100 la 200 ms după START. Bucla întârzie și revine abia la 160 ms. Regula corectă depinde de ce ai promis. Dacă ai promis un semnal în acea fereastră, au rămas doar 40 ms. Dacă ai promis că semnalul va dura minimum 100 ms de la aprindere, îl stingi cel mai devreme la 260 ms. Cele două reguli coincid când semnalul pornește la timp.</p>
<p>Notează cu \(t_0\) momentul de START și cu \(t_e\) momentul efectiv al intrării în starea ACTIV. Pentru fereastra fixă \([t_0+100\,\mathrm{ms},t_0+200\,\mathrm{ms})\), definești sfârșitul din același reper ca începutul. Pentru o durată minimă, folosești timpul intrării și durata \(D=100\,\mathrm{ms}\).</p>
\[
t_{\text{sfârșit, fix}}=t_0+200\,\mathrm{ms},\qquad
t_{\text{sfârșit, rel}}=t_e+D .
\]
<table><thead><tr><th>Prima iterație disponibilă</th><th>Fereastră fixă</th><th>Durată de la intrare</th></tr></thead><tbody>
<tr><td>100 ms</td><td>Aprins până la 200 ms</td><td>Aprins până la 200 ms</td></tr>
<tr><td>160 ms</td><td>Aprins până la 200 ms, timp activ 40 ms</td><td>Aprins până la 260 ms, timp activ 100 ms</td></tr>
<tr><td>220 ms</td><td>Fereastră trecută. Semnalul este omis</td><td>Aprins până la 320 ms, timp activ 100 ms</td></tr>
</tbody></table>
<p>Tabelul presupune o iterație exact la fiecare moment de stingere. Pentru ca o stare să rămână activă minimum \(D\), reține timpul la tranziția reală către starea respectivă, apoi verifică <code>elapsed &gt;= duration</code> în iterațiile următoare. În Java, metoda <code>setState()</code> din lecție este un loc potrivit pentru resetarea cronometrului la intrare. Pentru fereastra fixă, compari continuu față de reperul START. Verifică întâi dacă fereastra a expirat înainte să emiți semnalul.</p>
<p>Exemplul descrie un LED de test care poate fi omis. Pentru o acțiune obligatorie, cum ar fi confirmarea unui senzor înainte de a porni un mecanism, stabilește o tranziție pentru termen depășit. De exemplu, intri în FAULT și păstrezi comanda oprită. Faptul că ceasul a trecut de o etapă nu confirmă că acțiunea a fost executată.</p>
<p><strong>Exersează.</strong> La o revenire la 180 ms, calculează durata ambelor semnale. Dacă următoarea verificare după pragul de stingere vine cu 20 ms târziu, cum se schimbă durata măsurată?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=state-entry-vs-schedule&amp;team=1">Compară cele două reguli în simulator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-14">Vezi când ajunge OpMode-ul să verifice pragul</a></p>
<h2>8. Entry actions</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_state_schedule_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_state_schedule_patches where public_id=item.public_id order by ordinal loop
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

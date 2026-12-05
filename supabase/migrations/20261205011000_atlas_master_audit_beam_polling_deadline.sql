-- Atlas audit: compare beam polling, debounce confirmation and a transfer deadline.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_beam_polling_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_beam_polling_patches values
(999510, 56, $atlas_text$d9ddc15cb1e2ce95244355a8db670848$atlas_text$, $atlas_text$2cd5d21e7fb9ff462753541678f3c3dd$atlas_text$, 1, $atlas_text$<h2>Surse și continuare</h2>$atlas_text$, $atlas_text$<h3>Un detector poate confirma trecerea după expirarea cererii</h3>
<p>Într-o probă de transfer, înregistrează identificatorul cererii și trei momente de pe același ceas. Notează începutul cererii, expirarea ei și momentul în care detectorul a confirmat trecerea. Păstrează și prima citire candidat a eliberării. Ea îți arată când ai observat schimbarea, în timp ce confirmarea îți arată când ai avut suficiente citiri pentru a o folosi.</p>
<p>Exemplu de replay. Cererea începe la 0 ms și expiră la 70 ms. Bariera se eliberează fizic la 46 ms, software-ul o vede liberă la 60 ms, iar detectorul confirmă la 80 ms. La 70 ms cererea încă nu are o confirmare validată. În politica exemplului, evenimentul ajuns la 80 ms este consemnat ca întârziat. El nu confirmă cererea expirată sau următoarea cerere.</p>
<p>Pentru verificare offline, încearcă o confirmare la 69, 70 și 71 ms. Alege și documentează ordinea pe care o vrei la egalitate. Laboratorul acceptă confirmarea chiar la deadline. Pe robot, ordinea depinde de felul în care consumi evenimentele și verifici expirarea într-o iterație. Evită atribuirea automată a unei observații vechi unei cereri noi. O trecere confirmată prin barieră rămâne distinctă de intrarea în țintă.</p>
<p><strong>Exersează.</strong> Dacă logul conține doar timestamp-ul candidat de 60 ms, cum poți afla dacă programul a avut într-adevăr confirmarea înainte de 70 ms?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=beam-polling-deadline">Schimbă eșantionarea și verifică deadline-ul în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999571">Continuă cu detectorul de trecere</a></p>
<h2>Surse și continuare</h2>$atlas_text$, $atlas_text$<h3>Un detector poate confirma trecerea după expirarea cererii</h3>
<p>Într-o probă de transfer, înregistrează identificatorul cererii și trei momente de pe același ceas. Notează începutul cererii, expirarea ei și momentul în care detectorul a confirmat trecerea. Păstrează și prima citire candidat a eliberării. Ea îți arată când ai observat schimbarea, în timp ce confirmarea îți arată când ai avut suficiente citiri pentru a o folosi.</p>
<p>Exemplu de replay. Cererea începe la 0 ms și expiră la 70 ms. Bariera se eliberează fizic la 46 ms, software-ul o vede liberă la 60 ms, iar detectorul confirmă la 80 ms. La 70 ms cererea încă nu are o confirmare validată. În politica exemplului, evenimentul ajuns la 80 ms este consemnat ca întârziat. El nu confirmă cererea expirată sau următoarea cerere.</p>
<p>Pentru verificare offline, încearcă o confirmare la 69, 70 și 71 ms. Alege și documentează ordinea pe care o vrei la egalitate. Laboratorul acceptă confirmarea chiar la deadline. Pe robot, ordinea depinde de felul în care consumi evenimentele și verifici expirarea într-o iterație. Evită atribuirea automată a unei observații vechi unei cereri noi. O trecere confirmată prin barieră rămâne distinctă de intrarea în țintă.</p>
<p><strong>Exersează.</strong> Dacă logul conține doar timestamp-ul candidat de 60 ms, cum poți afla dacă programul a avut într-adevăr confirmarea înainte de 70 ms?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=beam-polling-deadline&amp;team=1">Schimbă eșantionarea și verifică deadline-ul în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-117">Continuă cu detectorul de trecere</a></p>
<h2>Surse și continuare</h2>$atlas_text$),
(999571, 117, $atlas_text$4e0e9e1b4458e7a88937ae1673041d7b$atlas_text$, $atlas_text$ae17ccfae7ef8389081abef4b997f195$atlas_text$, 1, $atlas_text$<h2>Ce eveniment măsoară efectiv o barieră optică?</h2>$atlas_text$, $atlas_text$<h3>De la pulsul fizic la confirmarea software</h3>
<p>Imaginează-ți o piesă care ține bariera blocată de la 6 până la 46 ms. Programul citește la 0, 20, 40, 60 și 80 ms. Prima citire blocată apare la 20 ms, deși piesa a ajuns mai devreme. Prima citire liberă apare la 60 ms, după ce piesa a trecut. Dacă detectorul cere 10 ms de stabilitate pe fiecare muchie, confirmă blocarea la 40 ms și eliberarea la 80 ms. La 70 ms nu există o citire nouă din care să confirme stabilitatea.</p>
<table><thead><tr><th>Situație</th><th>Ce observă programul</th><th>Ce verifici în replay</th></tr></thead><tbody>
<tr><td>Puls de la 6 la 11 ms, citiri la 0 și 20 ms.</td><td>Ambele citiri sunt libere.</td><td>Programul nu vede pulsul, chiar cu prag de stabilitate zero.</td></tr>
<tr><td>Puls de la 6 la 21 ms, prag de stabilitate 10 ms.</td><td>Citirea de la 20 ms este blocată, cea de la 40 ms este liberă.</td><td>Detectorul cu stabilitate pe ambele muchii nu confirmă blocarea.</td></tr>
<tr><td>Puls de la 6 la 46 ms, aceleași citiri și prag.</td><td>Blocarea se confirmă la 40 ms și eliberarea la 80 ms.</td><td>Trecerea este confirmată, dar după deadline-ul de 70 ms folosit în laborator.</td></tr>
</tbody></table>
<p>În formula laboratorului, <strong>T</strong> este intervalul dintre citiri, iar <strong>D</strong> este timpul minim în care nivelul trebuie să pară stabil. Raportul D/T spune câte intervale sunt necesare. Îl rotunjești în sus pentru că detectorul poate verifica starea doar la următoarea citire. Formula presupune citiri strict periodice, iar nivelul trebuie să rămână același până la confirmare.</p>
<p>Pe robot, loghează timpul fiecărei citiri a canalului digital și nivelul semantic liber/blocat după verificarea polarității senzorului. În gruparea datelor, păstrează separat pulsul nevăzut, pulsul filtrat și confirmarea târzie. Pentru un puls nevăzut ai nevoie de o măsurătoare independentă, fiindcă logul programului arată doar citirile pe care acesta le-a făcut.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=beam-polling-deadline">Compară cele trei cazuri în simulator</a> · <a href="https://ftcprogrammingatlas.com/node/999510">Vezi cum consumă transferul confirmarea</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/10.3.0/com/qualcomm/robotcore/hardware/DigitalChannel.html">FTC SDK · DigitalChannel</a></p>
<h2>Ce eveniment măsoară efectiv o barieră optică?</h2>$atlas_text$, $atlas_text$<h3>De la pulsul fizic la confirmarea software</h3>
<p>Imaginează-ți o piesă care ține bariera blocată de la 6 până la 46 ms. Programul citește la 0, 20, 40, 60 și 80 ms. Prima citire blocată apare la 20 ms, deși piesa a ajuns mai devreme. Prima citire liberă apare la 60 ms, după ce piesa a trecut. Dacă detectorul cere 10 ms de stabilitate pe fiecare muchie, confirmă blocarea la 40 ms și eliberarea la 80 ms. La 70 ms nu există o citire nouă din care să confirme stabilitatea.</p>
<table><thead><tr><th>Situație</th><th>Ce observă programul</th><th>Ce verifici în replay</th></tr></thead><tbody>
<tr><td>Puls de la 6 la 11 ms, citiri la 0 și 20 ms.</td><td>Ambele citiri sunt libere.</td><td>Programul nu vede pulsul, chiar cu prag de stabilitate zero.</td></tr>
<tr><td>Puls de la 6 la 21 ms, prag de stabilitate 10 ms.</td><td>Citirea de la 20 ms este blocată, cea de la 40 ms este liberă.</td><td>Detectorul cu stabilitate pe ambele muchii nu confirmă blocarea.</td></tr>
<tr><td>Puls de la 6 la 46 ms, aceleași citiri și prag.</td><td>Blocarea se confirmă la 40 ms și eliberarea la 80 ms.</td><td>Trecerea este confirmată, dar după deadline-ul de 70 ms folosit în laborator.</td></tr>
</tbody></table>
<p>În formula laboratorului, <strong>T</strong> este intervalul dintre citiri, iar <strong>D</strong> este timpul minim în care nivelul trebuie să pară stabil. Raportul D/T spune câte intervale sunt necesare. Îl rotunjești în sus pentru că detectorul poate verifica starea doar la următoarea citire. Formula presupune citiri strict periodice, iar nivelul trebuie să rămână același până la confirmare.</p>
<p>Pe robot, loghează timpul fiecărei citiri a canalului digital și nivelul semantic liber/blocat după verificarea polarității senzorului. În gruparea datelor, păstrează separat pulsul nevăzut, pulsul filtrat și confirmarea târzie. Pentru un puls nevăzut ai nevoie de o măsurătoare independentă, fiindcă logul programului arată doar citirile pe care acesta le-a făcut.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=beam-polling-deadline&amp;team=1">Compară cele trei cazuri în simulator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-56">Vezi cum consumă transferul confirmarea</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/10.3.0/com/qualcomm/robotcore/hardware/DigitalChannel.html">FTC SDK · DigitalChannel</a></p>
<h2>Ce eveniment măsoară efectiv o barieră optică?</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_beam_polling_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_beam_polling_patches where public_id=item.public_id order by ordinal loop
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

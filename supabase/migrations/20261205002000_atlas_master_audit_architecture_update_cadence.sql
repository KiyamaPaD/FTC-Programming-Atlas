-- Atlas audit: compare component update cadence with measured time.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_architecture_cadence_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_architecture_cadence_patches values
(999535, 81, $atlas_text$f12abe4206a66e5d9ed86f2b46e83e08$atlas_text$, $atlas_text$8c92097e48ef9293716c3f68f4fc0cd8$atlas_text$, 1, $atlas_text$<h2>Regula de alegere a stack-ului</h2>$atlas_text$, $atlas_text$<h3>Trece în hartă și locul din care se face update</h3>
<p>Într-o integrare, verifică separat cine programează comenzi și cine execută schedulerul. O comandă Ivy care a fost programată poate avea nevoie de încă un pas al schedulerului înainte să continue. Într-un OpMode SDK care integrează Ivy direct, bucla ta apelează <code>Scheduler.execute()</code>. Într-un <code>NextOpMode</code> din NextFTC v2, integrarea rulează deja schedulerul și trigger-ele. Un apel manual adăugat în <code>periodic()</code> repetă pasul schedulerului în aceeași iterație exterioară.</p>
<table><thead><tr><th>Ce urmărești</th><th>Unde cauți apelul efectiv</th><th>Ce notezi</th></tr></thead><tbody>
<tr><td>FSM scrisă în OpMode</td><td>Bucla principală sau metoda periodică aleasă</td><td>Numărul iterației și starea înainte/după actualizare</td></tr>
<tr><td>Ivy folosit direct</td><td>Codul care apelează <code>Scheduler.execute()</code></td><td>Numărul apelurilor la scheduler pe iterație</td></tr>
<tr><td>NextFTC v2</td><td>Lifecycle-ul <code>NextOpMode</code></td><td>Ce apelează framework-ul și ce ai adăugat în <code>periodic()</code></td></tr>
<tr><td>Follower Pedro</td><td>Integrarea care apelează <code>follower.update()</code></td><td>Numărul de iterație al followerului și componenta care îl actualizează</td></tr>
</tbody></table>
<p>Începând cu un OpMode pasiv, adaugă un contor de iterații și un contor de apeluri în codul apelant. Dacă în aceeași iterație observi două actualizări ale aceleiași componente, urmărește cele două locuri de apel. Efectul depinde de ce face componenta la fiecare pas. Un follower, un scheduler și un logger sunt responsabilități distincte.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=architecture-update-cadence">Schimbă numărul de apeluri pe iterație în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999540">Continuă cu comparația între arhitecturi</a> · <a href="https://pedropathing.com/docs/ivy/creating-opmodes">Ivy · Scheduling and OpMode use</a> · <a href="https://nextftc.dev/robot/nextopmode/">NextFTC · NextOpMode</a></p>
<h2>Regula de alegere a stack-ului</h2>$atlas_text$, $atlas_text$<h3>Trece în hartă și locul din care se face update</h3>
<p>Într-o integrare, verifică separat cine programează comenzi și cine execută schedulerul. O comandă Ivy care a fost programată poate avea nevoie de încă un pas al schedulerului înainte să continue. Într-un OpMode SDK care integrează Ivy direct, bucla ta apelează <code>Scheduler.execute()</code>. Într-un <code>NextOpMode</code> din NextFTC v2, integrarea rulează deja schedulerul și trigger-ele. Un apel manual adăugat în <code>periodic()</code> repetă pasul schedulerului în aceeași iterație exterioară.</p>
<table><thead><tr><th>Ce urmărești</th><th>Unde cauți apelul efectiv</th><th>Ce notezi</th></tr></thead><tbody>
<tr><td>FSM scrisă în OpMode</td><td>Bucla principală sau metoda periodică aleasă</td><td>Numărul iterației și starea înainte/după actualizare</td></tr>
<tr><td>Ivy folosit direct</td><td>Codul care apelează <code>Scheduler.execute()</code></td><td>Numărul apelurilor la scheduler pe iterație</td></tr>
<tr><td>NextFTC v2</td><td>Lifecycle-ul <code>NextOpMode</code></td><td>Ce apelează framework-ul și ce ai adăugat în <code>periodic()</code></td></tr>
<tr><td>Follower Pedro</td><td>Integrarea care apelează <code>follower.update()</code></td><td>Numărul de iterație al followerului și componenta care îl actualizează</td></tr>
</tbody></table>
<p>Începând cu un OpMode pasiv, adaugă un contor de iterații și un contor de apeluri în codul apelant. Dacă în aceeași iterație observi două actualizări ale aceleiași componente, urmărește cele două locuri de apel. Efectul depinde de ce face componenta la fiecare pas. Un follower, un scheduler și un logger sunt responsabilități distincte.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=architecture-update-cadence&amp;team=1">Schimbă numărul de apeluri pe iterație în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-86">Continuă cu comparația între arhitecturi</a> · <a href="https://pedropathing.com/docs/ivy/creating-opmodes">Ivy · Scheduling and OpMode use</a> · <a href="https://nextftc.dev/robot/nextopmode/">NextFTC · NextOpMode</a></p>
<h2>Regula de alegere a stack-ului</h2>$atlas_text$),
(999540, 86, $atlas_text$12b6b9a2ddec0968b24461830271d1c3$atlas_text$, $atlas_text$8a0a5e155cf95736c6867f3554682dab$atlas_text$, 1, $atlas_text$<h2>Decision matrix</h2>$atlas_text$, $atlas_text$<h3>Compară arhitecturile pe aceeași fereastră de timp</h3>
<p>Adaugă la proba de timeout un jurnal cu momentul pornirii, numărul iterației exterioare, numărul de apeluri la componenta testată și momentul în care a fost observată expirarea. Folosește același scenariu pasiv pentru FSM și varianta command-based, cu un deadline de 100 ms. Pentru test, verifică rezultatul după toate apelurile din fiecare iterație.</p>
<p>Contraprobă. Presupune că mecanismul vechi adună 20 ms la fiecare actualizare. Cu o iterație reală la fiecare 20 ms și două apeluri pe iterație, contorul arată 40, 80, apoi 120 ms. Pragul de 100 ms este observat la 60 ms reali. Cu o iterație reală la fiecare 40 ms și un singur apel, același prag este observat la 200 ms reali. Un deadline bazat pe timpul măsurat este observat la 100 ms în primul caz și la prima verificare de la 120 ms în al doilea.</p>
<p>Măsoară durata prin diferența dintre două citiri <code>System.nanoTime()</code> din același proces. Compară cu deadline-ul în aceleași unități. Acest test verifică o expirare cooperativă. Dacă bucla rămâne blocată, verificarea poate raporta expirarea abia când este din nou executată.</p>
<p><strong>Exersează.</strong> Dacă ambele variante raportează timeout, dar una înregistrează două apeluri pe iterație, ce defect poți localiza chiar dacă ai trecut deja la timpul măsurat?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=architecture-update-cadence">Compară timpul estimat cu timpul măsurat</a> · <a href="https://ftcprogrammingatlas.com/node/999535">Completează harta responsabilităților</a></p>
<h2>Decision matrix</h2>$atlas_text$, $atlas_text$<h3>Compară arhitecturile pe aceeași fereastră de timp</h3>
<p>Adaugă la proba de timeout un jurnal cu momentul pornirii, numărul iterației exterioare, numărul de apeluri la componenta testată și momentul în care a fost observată expirarea. Folosește același scenariu pasiv pentru FSM și varianta command-based, cu un deadline de 100 ms. Pentru test, verifică rezultatul după toate apelurile din fiecare iterație.</p>
<p>Contraprobă. Presupune că mecanismul vechi adună 20 ms la fiecare actualizare. Cu o iterație reală la fiecare 20 ms și două apeluri pe iterație, contorul arată 40, 80, apoi 120 ms. Pragul de 100 ms este observat la 60 ms reali. Cu o iterație reală la fiecare 40 ms și un singur apel, același prag este observat la 200 ms reali. Un deadline bazat pe timpul măsurat este observat la 100 ms în primul caz și la prima verificare de la 120 ms în al doilea.</p>
<p>Măsoară durata prin diferența dintre două citiri <code>System.nanoTime()</code> din același proces. Compară cu deadline-ul în aceleași unități. Acest test verifică o expirare cooperativă. Dacă bucla rămâne blocată, verificarea poate raporta expirarea abia când este din nou executată.</p>
<p><strong>Exersează.</strong> Dacă ambele variante raportează timeout, dar una înregistrează două apeluri pe iterație, ce defect poți localiza chiar dacă ai trecut deja la timpul măsurat?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=architecture-update-cadence&amp;team=1">Compară timpul estimat cu timpul măsurat</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-81">Completează harta responsabilităților</a></p>
<h2>Decision matrix</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_architecture_cadence_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_architecture_cadence_patches where public_id=item.public_id order by ordinal loop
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

-- Atlas audit: distinguish replay evidence from a physical source diagnosis.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_pr_sensor_replay_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_pr_sensor_replay_patches values
(999513, 59, $atlas_text$ade274e267f31909ae1a8031e2bf5c2a$atlas_text$, $atlas_text$33421d424293f7baa6f0c43b228ca02b$atlas_text$, 1, $atlas_text$<h2>Surse pentru verificările practice</h2>$atlas_text$, $atlas_text$<h3>Compară versiunea de bază, PR-ul și revert-ul pe același replay</h3>
<p>Într-un PR care modifică validarea orientării, păstrează o secvență scurtă de intrări și rezultatul așteptat pentru fiecare. Rulează secvența cu build-ul de bază, cu build-ul PR-ului și cu un build rezultat după revert. Păstrează același set de date, aceeași configurație a testului și aceeași ordine a probelor.</p>
<table><thead><tr><th>Probă după numărul 42 și unghiul 30°</th><th>Bază</th><th>PR care elimină verificarea secvenței</th><th>După revert</th></tr></thead><tbody>
<tr><td>43, din nou 30°</td><td>Acceptă</td><td>Acceptă</td><td>Acceptă</td></tr>
<tr><td>42, din nou 30°</td><td>Respinge</td><td>Acceptă</td><td>Respinge</td></tr>
<tr><td>43, valoare NaN</td><td>Respinge</td><td>Respinge</td><td>Respinge</td></tr>
</tbody></table>
<p>Fiecare rând este o probă separată cu aceeași stare inițială. Exemplul arată că simpla rulare cu date curate poate trece pe toate versiunile. Duplicatul separă comportamentele. În PR notează commitul candidat, setul de intrări și prima decizie care diferă. La revert verifică diff-ul invers, repetă testul și confirmă separat ce APK ajunge pe Hub dacă muți proba pe robot.</p>
<p><strong>Exersează.</strong> Dacă revert-ul a refăcut verificarea secvenței, ce rând din tabel este dovada directă? Care rând asigură că încă accepți un unghi repetat de la o probă nouă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pr-sensor-replay-regression">Compară cele trei versiuni în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999575">Continuă cu interpretarea unei anomalii de senzor</a> · <a href="https://docs.github.com/en/pull-requests/how-tos/merge-and-close-pull-requests/reverting-a-pull-request">GitHub · Reverting a pull request</a></p>
<h2>Surse pentru verificările practice</h2>$atlas_text$, $atlas_text$<h3>Compară versiunea de bază, PR-ul și revert-ul pe același replay</h3>
<p>Într-un PR care modifică validarea orientării, păstrează o secvență scurtă de intrări și rezultatul așteptat pentru fiecare. Rulează secvența cu build-ul de bază, cu build-ul PR-ului și cu un build rezultat după revert. Păstrează același set de date, aceeași configurație a testului și aceeași ordine a probelor.</p>
<table><thead><tr><th>Probă după numărul 42 și unghiul 30°</th><th>Bază</th><th>PR care elimină verificarea secvenței</th><th>După revert</th></tr></thead><tbody>
<tr><td>43, din nou 30°</td><td>Acceptă</td><td>Acceptă</td><td>Acceptă</td></tr>
<tr><td>42, din nou 30°</td><td>Respinge</td><td>Acceptă</td><td>Respinge</td></tr>
<tr><td>43, valoare NaN</td><td>Respinge</td><td>Respinge</td><td>Respinge</td></tr>
</tbody></table>
<p>Fiecare rând este o probă separată cu aceeași stare inițială. Exemplul arată că simpla rulare cu date curate poate trece pe toate versiunile. Duplicatul separă comportamentele. În PR notează commitul candidat, setul de intrări și prima decizie care diferă. La revert verifică diff-ul invers, repetă testul și confirmă separat ce APK ajunge pe Hub dacă muți proba pe robot.</p>
<p><strong>Exersează.</strong> Dacă revert-ul a refăcut verificarea secvenței, ce rând din tabel este dovada directă? Care rând asigură că încă accepți un unghi repetat de la o probă nouă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pr-sensor-replay-regression&amp;team=1">Compară cele trei versiuni în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-127">Continuă cu interpretarea unei anomalii de senzor</a> · <a href="https://docs.github.com/en/pull-requests/how-tos/merge-and-close-pull-requests/reverting-a-pull-request">GitHub · Reverting a pull request</a></p>
<h2>Surse pentru verificările practice</h2>$atlas_text$),
(999575, 127, $atlas_text$021ee29d304d681c899b89053c2cc2fc$atlas_text$, $atlas_text$d1320f1ada6abaec62566601df39ea47$atlas_text$, 1, $atlas_text$<h2>Surse oficiale</h2>$atlas_text$, $atlas_text$<h3>Separă cauza anomaliei de răspunsul programului</h3>
<p>Dacă logul arată același cadru de orientare repetat, păstrează secvența și contextul înainte să faci schimbări. Atunci când sursa oferă identificatori de probe, folosește-i împreună cu timpul și starea sursei. Două valori identice ale unghiului pot proveni din două probe diferite când robotul stă pe loc. Un contor nou al buclei nu dovedește că a sosit o probă nouă de la senzor.</p>
<p>Rulează un replay offline cu numărul 42 repetat, apoi cu numărul 43 și același unghi. Adaugă separat un exemplu cu valoare nefinită. Înregistrează <code>ACCEPT</code>, <code>DUPLICATE</code> sau <code>NON_FINITE</code>, plus ce probă păstrează validarea. În această probă, duplicatul și valoarea nefinită trebuie respinse fără a marca ultima citire drept proaspătă.</p>
<p>Dacă doar build-ul PR-ului acceptă duplicatul, testul confirmă o regresie de validare pentru datele folosite. Rămâne o întrebare separată de ce s-a repetat cadrul în timpul incidentului. Verifică separat logurile de alimentare, datele despre resetul IMU și condițiile fizice. Documentația REV menționează un caz de reset al IMU după ESD, însă o urmă de replay poate fi reprodusă atât dintr-un incident capturat, cât și din date sintetice.</p>
<p><strong>Exersează.</strong> Dacă toate build-urile resping aceeași probă invalidă, ce concluzie poți trage despre validare? Ce observație fizică ori log îți mai trebuie pentru cauza incidentului?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pr-sensor-replay-regression">Verifică un duplicat și o valoare NaN</a> · <a href="https://ftcprogrammingatlas.com/node/999513">Revino la comparația bază–PR–revert</a> · <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-operating-system/operating-system-changelog">REV · Control Hub OS Changelog</a></p>
<h2>Surse oficiale</h2>$atlas_text$, $atlas_text$<h3>Separă cauza anomaliei de răspunsul programului</h3>
<p>Dacă logul arată același cadru de orientare repetat, păstrează secvența și contextul înainte să faci schimbări. Atunci când sursa oferă identificatori de probe, folosește-i împreună cu timpul și starea sursei. Două valori identice ale unghiului pot proveni din două probe diferite când robotul stă pe loc. Un contor nou al buclei nu dovedește că a sosit o probă nouă de la senzor.</p>
<p>Rulează un replay offline cu numărul 42 repetat, apoi cu numărul 43 și același unghi. Adaugă separat un exemplu cu valoare nefinită. Înregistrează <code>ACCEPT</code>, <code>DUPLICATE</code> sau <code>NON_FINITE</code>, plus ce probă păstrează validarea. În această probă, duplicatul și valoarea nefinită trebuie respinse fără a marca ultima citire drept proaspătă.</p>
<p>Dacă doar build-ul PR-ului acceptă duplicatul, testul confirmă o regresie de validare pentru datele folosite. Rămâne o întrebare separată de ce s-a repetat cadrul în timpul incidentului. Verifică separat logurile de alimentare, datele despre resetul IMU și condițiile fizice. Documentația REV menționează un caz de reset al IMU după ESD, însă o urmă de replay poate fi reprodusă atât dintr-un incident capturat, cât și din date sintetice.</p>
<p><strong>Exersează.</strong> Dacă toate build-urile resping aceeași probă invalidă, ce concluzie poți trage despre validare? Ce observație fizică ori log îți mai trebuie pentru cauza incidentului?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pr-sensor-replay-regression&amp;team=1">Verifică un duplicat și o valoare NaN</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-59">Revino la comparația bază–PR–revert</a> · <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-operating-system/operating-system-changelog">REV · Control Hub OS Changelog</a></p>
<h2>Surse oficiale</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_pr_sensor_replay_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_pr_sensor_replay_patches where public_id=item.public_id order by ordinal loop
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

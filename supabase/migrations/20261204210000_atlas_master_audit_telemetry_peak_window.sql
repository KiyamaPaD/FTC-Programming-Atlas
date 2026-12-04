-- Atlas audit: compare telemetry reports with control-sample maxima.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_telemetry_peak_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_telemetry_peak_patches values
(999484, 28, $atlas_text$212b0f2578a89e7d5d4e23b579a207a5$atlas_text$, $atlas_text$ec2ec2ad7649bfeaa90e810a0ee6ef8f$atlas_text$, 1, $atlas_text$<h2>28. TelemetryPacket vs MultipleTelemetry</h2>$atlas_text$, $atlas_text$<h3>Un grafic plat poate rata un vârf măsurat de bucla de control</h3>
<p>Imaginează-ți o măsurătoare sintetică de viteză. În mod normal înregistrezi 100 TPS. Între 115 și 135 ms apare un vârf scurt, cu 150 TPS la 125 ms. Bucla citește la fiecare 5 ms, iar codul de telemetrie publică doar ultima probă la fiecare 50 ms. La 100 și 150 ms viteza disponibilă este de 100 TPS. Graficul acelor două rapoarte poate fi plat, deși bucla a măsurat vârful.</p>
<p>Pentru fiecare fereastră, bucla poate acumula maximul probelor pe care le-a văzut. Dacă \(t_{j-1}\) și \(t_j\) delimitează fereastra, iar \(y_k\) este proba de viteză de la \(t_k\), un maxim de fereastră nevidă este:</p>
\[
m_j=\max\{y_k:t_{j-1}<t_k\le t_j\}.
\]
<table><thead><tr><th>Ce trimiți la 150 ms</th><th>Valoare pentru exemplu</th><th>Întrebarea la care răspunde</th></tr></thead><tbody>
<tr><td>Ultima probă de viteză.</td><td>100 TPS</td><td>Cât a indicat proba de la sfârșitul ferestrei?</td></tr>
<tr><td>Maximul probelor dintre 100 și 150 ms.</td><td>150 TPS</td><td>Care a fost cea mai mare valoare măsurată în fereastră?</td></tr>
<tr><td>Momentul probei maxime.</td><td>125 ms</td><td>Când a fost măsurat vârful?</td></tr>
</tbody></table>
<p>În OpMode, actualizează maximul și momentul lui numai când primești o probă nouă și validă. La raportare, trimite chei stabile precum <code>velocity_tps</code>, <code>window_peak_tps</code>, <code>peak_sample_ms</code> și <code>sample_count</code>. Resetează agregarea după închiderea ferestrei. O fereastră fără probe valide trebuie marcată ca lipsă, fără a inventa un zero. Dacă bucla citește repetat același cache, repetările nu adaugă rezoluție măsurătorii.</p>
<p>În laborator, raportarea periodică este o alegere a exemplului. Cadența la care aplicația achiziționează, ritmul raportării și livrarea în browser pot diferi. Verifică pe robot timpii efectivi și datele exportate înainte să deduci un vârf din grafic. Separat, dacă forma vârfului contează, păstrează o captură scurtă de probe brute marcate temporal.</p>
<p><strong>Exersează.</strong> Dacă raportezi la fiecare 25 ms și vârful urcă exact la 125 ms, ce vezi în seria ultimelor probe? Poți deduce durata impulsului dintr-un singur maxim?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=telemetry-peak-window">Mută vârful între punctele raportate</a> · <a href="https://ftcprogrammingatlas.com/node/999515">Formulează o concluzie verificabilă din aceleași date</a> · <a href="https://acmerobotics.github.io/ftc-dashboard/features">FTC Dashboard · Telemetrie și grafice</a></p>
<h2>28. TelemetryPacket vs MultipleTelemetry</h2>$atlas_text$, $atlas_text$<h3>Un grafic plat poate rata un vârf măsurat de bucla de control</h3>
<p>Imaginează-ți o măsurătoare sintetică de viteză. În mod normal înregistrezi 100 TPS. Între 115 și 135 ms apare un vârf scurt, cu 150 TPS la 125 ms. Bucla citește la fiecare 5 ms, iar codul de telemetrie publică doar ultima probă la fiecare 50 ms. La 100 și 150 ms viteza disponibilă este de 100 TPS. Graficul acelor două rapoarte poate fi plat, deși bucla a măsurat vârful.</p>
<p>Pentru fiecare fereastră, bucla poate acumula maximul probelor pe care le-a văzut. Dacă \(t_{j-1}\) și \(t_j\) delimitează fereastra, iar \(y_k\) este proba de viteză de la \(t_k\), un maxim de fereastră nevidă este:</p>
\[
m_j=\max\{y_k:t_{j-1}<t_k\le t_j\}.
\]
<table><thead><tr><th>Ce trimiți la 150 ms</th><th>Valoare pentru exemplu</th><th>Întrebarea la care răspunde</th></tr></thead><tbody>
<tr><td>Ultima probă de viteză.</td><td>100 TPS</td><td>Cât a indicat proba de la sfârșitul ferestrei?</td></tr>
<tr><td>Maximul probelor dintre 100 și 150 ms.</td><td>150 TPS</td><td>Care a fost cea mai mare valoare măsurată în fereastră?</td></tr>
<tr><td>Momentul probei maxime.</td><td>125 ms</td><td>Când a fost măsurat vârful?</td></tr>
</tbody></table>
<p>În OpMode, actualizează maximul și momentul lui numai când primești o probă nouă și validă. La raportare, trimite chei stabile precum <code>velocity_tps</code>, <code>window_peak_tps</code>, <code>peak_sample_ms</code> și <code>sample_count</code>. Resetează agregarea după închiderea ferestrei. O fereastră fără probe valide trebuie marcată ca lipsă, fără a inventa un zero. Dacă bucla citește repetat același cache, repetările nu adaugă rezoluție măsurătorii.</p>
<p>În laborator, raportarea periodică este o alegere a exemplului. Cadența la care aplicația achiziționează, ritmul raportării și livrarea în browser pot diferi. Verifică pe robot timpii efectivi și datele exportate înainte să deduci un vârf din grafic. Separat, dacă forma vârfului contează, păstrează o captură scurtă de probe brute marcate temporal.</p>
<p><strong>Exersează.</strong> Dacă raportezi la fiecare 25 ms și vârful urcă exact la 125 ms, ce vezi în seria ultimelor probe? Poți deduce durata impulsului dintr-un singur maxim?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=telemetry-peak-window&amp;team=1">Mută vârful între punctele raportate</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-61">Formulează o concluzie verificabilă din aceleași date</a> · <a href="https://acmerobotics.github.io/ftc-dashboard/features">FTC Dashboard · Telemetrie și grafice</a></p>
<h2>28. TelemetryPacket vs MultipleTelemetry</h2>$atlas_text$),
(999515, 61, $atlas_text$44919bc535c150accbdc4db775f04d4c$atlas_text$, $atlas_text$4e4452a3748cdf752540544f4bbb99db$atlas_text$, 1, $atlas_text$<h2>Surse pentru verificările practice</h2>$atlas_text$, $atlas_text$<h3>Ce poți afirma despre vârf dintr-un grafic rar?</h3>
<p>Ai două capturi de test pentru un mecanism. În rularea A, graficul trimite valori din 50 în 50 ms. În B, trimite din 25 în 25 ms. În exemplul sintetic, datele de control conțin același vârf de 150 TPS la 125 ms. A raportează 100 TPS în punctele vecine, iar B surprinde vârful. O comparație a maximelor celor două grafice ar sugera că mecanismul s-a schimbat, deși aici singura diferență este raportarea.</p>
<table><thead><tr><th>Afirmație</th><th>Dovada necesară</th></tr></thead><tbody>
<tr><td>„Maximul raportat în A a fost 100 TPS.”</td><td>Exportul Dashboard și politica de raportare pentru A.</td></tr>
<tr><td>„Maximul măsurat în A a fost 150 TPS.”</td><td>Probele de control sau maximele ferestrelor, cu acoperire raportată.</td></tr>
<tr><td>„Configurația B a crescut vârful mecanismului.”</td><td>Rulări repetate cu aceleași condiții și aceeași politică de achiziție, suficientă pentru a observa vârful.</td></tr>
</tbody></table>
<p>Pentru a verifica mai întâi instrumentul, salvează o singură captură de control și construiește ambele serii de afișare din aceeași captură. Dacă rezultatele diferă, datele brute sunt identice prin construcție, iar diferența vine din modul de raportare. Pentru comparația între configurații fizice, păstrează aceleași unități, regulă de filtrare, intervale de analiză și definiție a vârfului. Raportează numărul de probe valide și intervalele în care datele lipsesc. Poți separa apoi variația între rulări de diferența introdusă de instrumentație.</p>
<p>Notează într-o concluzie ce a fost măsurat, cu ce cadență și pe ce interval. „În proba sintetică, maximul probelor la 5 ms a fost 150 TPS, iar ultima valoare publicată la 50 ms a ratat vârful” este o afirmație testabilă. Pentru vârful fizic dintre două măsurători ai nevoie de o măsurare mai fină sau de un model justificat. Un maxim pe fereastră păstrează amplitudinea observată, dar forma și durata impulsului cer probe individuale.</p>
<p><strong>Exersează.</strong> Două configurații raportează același maxim pe fereastră. Ce date suplimentare îți trebuie ca să compari durata depășirii unui prag?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=telemetry-peak-window">Refă comparația pe o singură captură sintetică</a> · <a href="https://ftcprogrammingatlas.com/node/999484">Vezi cum poți raporta maximul din bucla OpMode</a></p>
<h2>Surse pentru verificările practice</h2>$atlas_text$, $atlas_text$<h3>Ce poți afirma despre vârf dintr-un grafic rar?</h3>
<p>Ai două capturi de test pentru un mecanism. În rularea A, graficul trimite valori din 50 în 50 ms. În B, trimite din 25 în 25 ms. În exemplul sintetic, datele de control conțin același vârf de 150 TPS la 125 ms. A raportează 100 TPS în punctele vecine, iar B surprinde vârful. O comparație a maximelor celor două grafice ar sugera că mecanismul s-a schimbat, deși aici singura diferență este raportarea.</p>
<table><thead><tr><th>Afirmație</th><th>Dovada necesară</th></tr></thead><tbody>
<tr><td>„Maximul raportat în A a fost 100 TPS.”</td><td>Exportul Dashboard și politica de raportare pentru A.</td></tr>
<tr><td>„Maximul măsurat în A a fost 150 TPS.”</td><td>Probele de control sau maximele ferestrelor, cu acoperire raportată.</td></tr>
<tr><td>„Configurația B a crescut vârful mecanismului.”</td><td>Rulări repetate cu aceleași condiții și aceeași politică de achiziție, suficientă pentru a observa vârful.</td></tr>
</tbody></table>
<p>Pentru a verifica mai întâi instrumentul, salvează o singură captură de control și construiește ambele serii de afișare din aceeași captură. Dacă rezultatele diferă, datele brute sunt identice prin construcție, iar diferența vine din modul de raportare. Pentru comparația între configurații fizice, păstrează aceleași unități, regulă de filtrare, intervale de analiză și definiție a vârfului. Raportează numărul de probe valide și intervalele în care datele lipsesc. Poți separa apoi variația între rulări de diferența introdusă de instrumentație.</p>
<p>Notează într-o concluzie ce a fost măsurat, cu ce cadență și pe ce interval. „În proba sintetică, maximul probelor la 5 ms a fost 150 TPS, iar ultima valoare publicată la 50 ms a ratat vârful” este o afirmație testabilă. Pentru vârful fizic dintre două măsurători ai nevoie de o măsurare mai fină sau de un model justificat. Un maxim pe fereastră păstrează amplitudinea observată, dar forma și durata impulsului cer probe individuale.</p>
<p><strong>Exersează.</strong> Două configurații raportează același maxim pe fereastră. Ce date suplimentare îți trebuie ca să compari durata depășirii unui prag?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=telemetry-peak-window&amp;team=1">Refă comparația pe o singură captură sintetică</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-28">Vezi cum poți raporta maximul din bucla OpMode</a></p>
<h2>Surse pentru verificările practice</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_telemetry_peak_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_telemetry_peak_patches where public_id=item.public_id order by ordinal loop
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

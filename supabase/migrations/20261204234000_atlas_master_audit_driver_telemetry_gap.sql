-- Atlas audit: compare Robot Controller production and Driver Station observations.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_driver_telemetry_gap_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_driver_telemetry_gap_patches values
(999572, 124, $atlas_text$19b714fe435fa1655cb1948932fe258b$atlas_text$, $atlas_text$0e0135487b4ad6ead4d4b36cf807c93a$atlas_text$, 1, $atlas_text$<h2>Surse oficiale</h2>$atlas_text$, $atlas_text$<h3>Legătura răspunde, dar o valoare din telemetrie stă pe loc</h3>
<p>Pe Driver Station, o valoare precum poziția liftului poate rămâne constantă fiindcă liftul stă într-adevăr pe loc. Pentru a afla dacă apar mesaje noi, afișează și un număr de probă care crește la fiecare măsurătoare diagnostică produsă pe Robot Controller, chiar dacă poziția rămâne aceeași. Pune-l în același mesaj cu starea pe care o urmărești, ca să știi că le-ai citit din aceeași probă.</p>
<p>Notează și un ID al sesiunii ales la INIT. La restart sau la o nouă rulare, contorul poate porni din nou de la zero. ID-ul sesiunii îți spune dacă mai compari probe din aceeași rulare. În plus, înregistrează local pe Robot Controller numărul și timpul fiecărei probe din test. Un contor afișat doar pe Driver Station nu poate demonstra ce a produs robotul cât timp afișajul a stat pe loc.</p>
<table><thead><tr><th>Ce observi</th><th>Ce poți verifica</th></tr></thead><tbody>
<tr><td>Poziția rămâne constantă, numărul probei avansează.</td><td>Primești probe noi cu aceeași valoare a poziției.</td></tr>
<tr><td>Numărul probei stă și pe ecran, și în logul local în același interval.</td><td>Verifică unde se oprește producerea probei în OpMode. Compară cu starea INIT/ACTIVE și cu prima eroare din log. Proba poate fi oprită și prin logica aplicației.</td></tr>
<tr><td>Numărul probei crește în logul local și stă pe ecran.</td><td>Probele sunt produse. Verifică frecvența trimiterii, ce se publică și ce ajunge să fie afișat. Observația singură nu localizează problema la Wi-Fi.</td></tr>
</tbody></table>
<p>Într-un test fără comenzi de mișcare, pornește cu probe emise la 100 ms. În laborator, observă valoarea 2 care rămâne pe Driver Station în ambele scenarii. Caută ce face contorul pe Robot Controller între 300 și 500 ms.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=driver-station-telemetry-gap">Compară cele două pauze în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999574">Continuă cu interpretarea probelor lipsă</a></p>
<h2>Surse oficiale</h2>$atlas_text$, $atlas_text$<h3>Legătura răspunde, dar o valoare din telemetrie stă pe loc</h3>
<p>Pe Driver Station, o valoare precum poziția liftului poate rămâne constantă fiindcă liftul stă într-adevăr pe loc. Pentru a afla dacă apar mesaje noi, afișează și un număr de probă care crește la fiecare măsurătoare diagnostică produsă pe Robot Controller, chiar dacă poziția rămâne aceeași. Pune-l în același mesaj cu starea pe care o urmărești, ca să știi că le-ai citit din aceeași probă.</p>
<p>Notează și un ID al sesiunii ales la INIT. La restart sau la o nouă rulare, contorul poate porni din nou de la zero. ID-ul sesiunii îți spune dacă mai compari probe din aceeași rulare. În plus, înregistrează local pe Robot Controller numărul și timpul fiecărei probe din test. Un contor afișat doar pe Driver Station nu poate demonstra ce a produs robotul cât timp afișajul a stat pe loc.</p>
<table><thead><tr><th>Ce observi</th><th>Ce poți verifica</th></tr></thead><tbody>
<tr><td>Poziția rămâne constantă, numărul probei avansează.</td><td>Primești probe noi cu aceeași valoare a poziției.</td></tr>
<tr><td>Numărul probei stă și pe ecran, și în logul local în același interval.</td><td>Verifică unde se oprește producerea probei în OpMode. Compară cu starea INIT/ACTIVE și cu prima eroare din log. Proba poate fi oprită și prin logica aplicației.</td></tr>
<tr><td>Numărul probei crește în logul local și stă pe ecran.</td><td>Probele sunt produse. Verifică frecvența trimiterii, ce se publică și ce ajunge să fie afișat. Observația singură nu localizează problema la Wi-Fi.</td></tr>
</tbody></table>
<p>Într-un test fără comenzi de mișcare, pornește cu probe emise la 100 ms. În laborator, observă valoarea 2 care rămâne pe Driver Station în ambele scenarii. Caută ce face contorul pe Robot Controller între 300 și 500 ms.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=driver-station-telemetry-gap&amp;team=1">Compară cele două pauze în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-126">Continuă cu interpretarea probelor lipsă</a></p>
<h2>Surse oficiale</h2>$atlas_text$),
(999574, 126, $atlas_text$1bf79a027f7553f1950256fc6b58dee3$atlas_text$, $atlas_text$638566f6f7ffbf2eaf0f0464c0f8c109$atlas_text$, 1, $atlas_text$<h2>Surse oficiale</h2>$atlas_text$, $atlas_text$<h3>Un salt în numărul probei arată ce lipsește din afișaj</h3>
<p>Să presupunem că Robot Controller produce probele 1, 2, 3, 4, 5 și 6 la intervale de 100 ms. Driver Station afișează 1, 2, apoi rămâne la 2 și sare la 6. Între valorile 2 și 6 lipsesc 6 − 2 − 1 = 3 valori intermediare. Dacă logul local conține 3, 4 și 5 din aceeași sesiune, știi că au fost produse. În produsul real, numărul de valori lipsă din afișaj nu este o măsură a numărului de pachete Wi-Fi pierdute. Telemetria poate fi trimisă mai rar decât este produsă.</p>
<p>În al doilea scenariu, producătorul nu mai generează probe între 300 și 500 ms. Contorul local rămâne la 2 și următoarea probă produsă la 600 ms are numărul 3. Până la revenire, Driver Station poate arăta exact aceeași valoare 2 în ambele cazuri. Diferența se vede în înregistrarea locală și, în model, în numărul probei afișate la revenire.</p>
<p>Compară mai întâi ID-ul sesiunii și numerele de probă. Timpii din logul local descriu ritmul producerii. Timpii notați de pe Driver Station descriu intervalele între observațiile de acolo. Fără o bază de timp comună, diferența dintre două timestamp-uri de pe dispozitive diferite nu măsoară latența într-un singur sens. Ping-ul afişat de Driver Station măsoară un schimb dus și întors, separat de proba aplicației.</p>
<p><strong>Exersează.</strong> Dacă observi 14 urmat de 18, care numere lipsesc din afișaj? Dacă logul local le conține pe toate, ce poți afirma despre producător și ce dovadă îți mai trebuie pentru a atribui lipsa rețelei?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=driver-station-telemetry-gap">Variază durata intervalului în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999572">Revino la citirea telemetriei pe Driver Station</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/troubleshooting_wireless_at_events/troubleshooting-wireless-at-events.html">FIRST · Ping Times</a></p>
<h2>Surse oficiale</h2>$atlas_text$, $atlas_text$<h3>Un salt în numărul probei arată ce lipsește din afișaj</h3>
<p>Să presupunem că Robot Controller produce probele 1, 2, 3, 4, 5 și 6 la intervale de 100 ms. Driver Station afișează 1, 2, apoi rămâne la 2 și sare la 6. Între valorile 2 și 6 lipsesc 6 − 2 − 1 = 3 valori intermediare. Dacă logul local conține 3, 4 și 5 din aceeași sesiune, știi că au fost produse. În produsul real, numărul de valori lipsă din afișaj nu este o măsură a numărului de pachete Wi-Fi pierdute. Telemetria poate fi trimisă mai rar decât este produsă.</p>
<p>În al doilea scenariu, producătorul nu mai generează probe între 300 și 500 ms. Contorul local rămâne la 2 și următoarea probă produsă la 600 ms are numărul 3. Până la revenire, Driver Station poate arăta exact aceeași valoare 2 în ambele cazuri. Diferența se vede în înregistrarea locală și, în model, în numărul probei afișate la revenire.</p>
<p>Compară mai întâi ID-ul sesiunii și numerele de probă. Timpii din logul local descriu ritmul producerii. Timpii notați de pe Driver Station descriu intervalele între observațiile de acolo. Fără o bază de timp comună, diferența dintre două timestamp-uri de pe dispozitive diferite nu măsoară latența într-un singur sens. Ping-ul afişat de Driver Station măsoară un schimb dus și întors, separat de proba aplicației.</p>
<p><strong>Exersează.</strong> Dacă observi 14 urmat de 18, care numere lipsesc din afișaj? Dacă logul local le conține pe toate, ce poți afirma despre producător și ce dovadă îți mai trebuie pentru a atribui lipsa rețelei?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=driver-station-telemetry-gap&amp;team=1">Variază durata intervalului în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-124">Revino la citirea telemetriei pe Driver Station</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/troubleshooting_wireless_at_events/troubleshooting-wireless-at-events.html">FIRST · Ping Times</a></p>
<h2>Surse oficiale</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_driver_telemetry_gap_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_driver_telemetry_gap_patches where public_id=item.public_id order by ordinal loop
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

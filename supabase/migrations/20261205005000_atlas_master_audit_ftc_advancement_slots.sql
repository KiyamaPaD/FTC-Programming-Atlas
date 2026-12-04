-- Atlas audit: distinguish qualification ranking, awards and allocated advancement slots.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_ftc_advancement_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_ftc_advancement_patches values
(999030, 4, $atlas_text$c5ed7aeca9ac4d2c957cf19ba42ee8aa$atlas_text$, $atlas_text$c5ed7aeca9ac4d2c957cf19ba42ee8aa$atlas_text$, 1, $atlas_text$<h2>Student ownership — cine trebuie să facă munca?</h2>$atlas_text$, $atlas_text$<h3>Trei rezultate pe care le vei întâlni la primul eveniment</h3>
<p>În timpul calificărilor, urmărești clasamentul meciurilor. După sesiunea de judging, poți vedea premiile echipei. La finalul unui eveniment care oferă avansare, consultă și rezultatul de calificare la următorul nivel. Aceste informații răspund unor întrebări diferite.</p>
<table><thead><tr><th>Ce citești</th><th>Întrebarea la care răspunde</th></tr></thead><tbody>
<tr><td>Clasamentul de calificări.</td><td>Ce poziție are echipa după meciurile de calificare?</td></tr>
<tr><td>Lista de premii.</td><td>Ce recunoaștere a primit echipa la acel eveniment?</td></tr>
<tr><td>Rezultatul de avansare.</td><td>Ce echipe primesc locuri la următorul nivel conform regulilor și alocării evenimentului?</td></tr></tbody></table>
<p>Ia un exemplu din arhiva DECODE. Două echipe pot avea același total de avansare, iar prima departajare din ediția TU32 folosește punctele din premiile jurizate. Totodată, echipa cu totalul cel mai mare poate fi deja calificată, caz în care locurile disponibile trec la echipele eligibile următoare. Încearcă ambele situații în simulator.</p>
<p>Pentru evenimentul tău, caută sezonul și informația oficială de avansare de pe pagina evenimentului. Pentru retrospectiva de echipă, notează separat rezultatul și ce ai învățat din meciuri sau din discuția cu juriul.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ftc-advancement-slots">Compară totalul cu locurile disponibile</a> · <a href="https://ftcprogrammingatlas.com/node/999588">Continuă cu un calcul complet la eveniment</a> · <a href="https://ftc-events.firstinspires.org/">FIRST · FTC Events</a></p>
<h2>Student ownership — cine trebuie să facă munca?</h2>$atlas_text$, $atlas_text$<h3>Trei rezultate pe care le vei întâlni la primul eveniment</h3>
<p>În timpul calificărilor, urmărești clasamentul meciurilor. După sesiunea de judging, poți vedea premiile echipei. La finalul unui eveniment care oferă avansare, consultă și rezultatul de calificare la următorul nivel. Aceste informații răspund unor întrebări diferite.</p>
<table><thead><tr><th>Ce citești</th><th>Întrebarea la care răspunde</th></tr></thead><tbody>
<tr><td>Clasamentul de calificări.</td><td>Ce poziție are echipa după meciurile de calificare?</td></tr>
<tr><td>Lista de premii.</td><td>Ce recunoaștere a primit echipa la acel eveniment?</td></tr>
<tr><td>Rezultatul de avansare.</td><td>Ce echipe primesc locuri la următorul nivel conform regulilor și alocării evenimentului?</td></tr></tbody></table>
<p>Ia un exemplu din arhiva DECODE. Două echipe pot avea același total de avansare, iar prima departajare din ediția TU32 folosește punctele din premiile jurizate. Totodată, echipa cu totalul cel mai mare poate fi deja calificată, caz în care locurile disponibile trec la echipele eligibile următoare. Încearcă ambele situații în simulator.</p>
<p>Pentru evenimentul tău, caută sezonul și informația oficială de avansare de pe pagina evenimentului. Pentru retrospectiva de echipă, notează separat rezultatul și ce ai învățat din meciuri sau din discuția cu juriul.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ftc-advancement-slots&amp;team=1">Compară totalul cu locurile disponibile</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-9">Continuă cu un calcul complet la eveniment</a> · <a href="https://ftc-events.firstinspires.org/">FIRST · FTC Events</a></p>
<h2>Student ownership — cine trebuie să facă munca?</h2>$atlas_text$),
(999588, 9, $atlas_text$4842612f10fdb7cb23ad2f0a70866108$atlas_text$, $atlas_text$18e3e3d32f778047341b047a9493ef67$atlas_text$, 1, $atlas_text$<h2>14. FTC Events — unde vezi programul și rezultatele</h2>$atlas_text$, $atlas_text$<h3>De la clasament și premiu la un loc de avansare</h3>
<p>Exemplu fictiv construit după secțiunea 4.1 din manualul arhivat DECODE 2025–2026, TU32. Punctele din calificări sunt deja calculate din poziții. Valoarea rezultată din selecția alianțelor este adăugată o dată pentru fiecare echipă.</p>
<table><thead><tr><th>Echipă</th><th>Calificări</th><th>Selecție</th><th>Playoff</th><th>Premiu jurizat</th><th>Total</th></tr></thead><tbody>
<tr><td>A</td><td>16</td><td>20</td><td>10</td><td>6</td><td>52</td></tr>
<tr><td>B</td><td>14</td><td>18</td><td>20</td><td>0</td><td>52</td></tr>
<tr><td>C</td><td>15</td><td>19</td><td>40</td><td>0</td><td>74</td></tr></tbody></table>
<p>Ordonează întâi după total. C are 74, deci este prima. A și B au 52. După prima departajare din tabelul 4-2, A trece în fața lui B prin cele 6 puncte de premiu. Dacă există un singur loc și C poate avansa, locul merge la C. Dacă C a avansat deja, locul merge la A. Dacă există două locuri și C rămâne eligibilă, C și A primesc câte unul.</p>
<p>La un eveniment real verifică alocarea oficială, eligibilitatea și rezultatul publicat. Dacă prima departajare nu rezolvă egalitatea, consultă restul criteriilor din tabelul aplicabil. Simulatorul are trei echipe relevante și un set de combinații fără egalități rămase după prima departajare.</p>
<p><strong>Exersează.</strong> Pune premiul echipei A la 0, păstrează un singur loc și marchează C ca deja calificată. Cine primește locul și care este diferența de puncte?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ftc-advancement-slots">Modifică premiul, sloturile și statutul echipei C</a> · <a href="https://ftcprogrammingatlas.com/node/999030">Revino la cele trei tipuri de rezultate</a> · <a href="https://ftc-resources.firstinspires.org/ftc/archive/2026/game/cm-html/DECODE_Competition_Manual_TU32.htm">FIRST · DECODE TU32, tabelele 4-1 și 4-2</a></p>
<h2>14. FTC Events — unde vezi programul și rezultatele</h2>$atlas_text$, $atlas_text$<h3>De la clasament și premiu la un loc de avansare</h3>
<p>Exemplu fictiv construit după secțiunea 4.1 din manualul arhivat DECODE 2025–2026, TU32. Punctele din calificări sunt deja calculate din poziții. Valoarea rezultată din selecția alianțelor este adăugată o dată pentru fiecare echipă.</p>
<table><thead><tr><th>Echipă</th><th>Calificări</th><th>Selecție</th><th>Playoff</th><th>Premiu jurizat</th><th>Total</th></tr></thead><tbody>
<tr><td>A</td><td>16</td><td>20</td><td>10</td><td>6</td><td>52</td></tr>
<tr><td>B</td><td>14</td><td>18</td><td>20</td><td>0</td><td>52</td></tr>
<tr><td>C</td><td>15</td><td>19</td><td>40</td><td>0</td><td>74</td></tr></tbody></table>
<p>Ordonează întâi după total. C are 74, deci este prima. A și B au 52. După prima departajare din tabelul 4-2, A trece în fața lui B prin cele 6 puncte de premiu. Dacă există un singur loc și C poate avansa, locul merge la C. Dacă C a avansat deja, locul merge la A. Dacă există două locuri și C rămâne eligibilă, C și A primesc câte unul.</p>
<p>La un eveniment real verifică alocarea oficială, eligibilitatea și rezultatul publicat. Dacă prima departajare nu rezolvă egalitatea, consultă restul criteriilor din tabelul aplicabil. Simulatorul are trei echipe relevante și un set de combinații fără egalități rămase după prima departajare.</p>
<p><strong>Exersează.</strong> Pune premiul echipei A la 0, păstrează un singur loc și marchează C ca deja calificată. Cine primește locul și care este diferența de puncte?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ftc-advancement-slots&amp;team=1">Modifică premiul, sloturile și statutul echipei C</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-4">Revino la cele trei tipuri de rezultate</a> · <a href="https://ftc-resources.firstinspires.org/ftc/archive/2026/game/cm-html/DECODE_Competition_Manual_TU32.htm">FIRST · DECODE TU32, tabelele 4-1 și 4-2</a></p>
<h2>14. FTC Events — unde vezi programul și rezultatele</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_ftc_advancement_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_ftc_advancement_patches where public_id=item.public_id order by ordinal loop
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

-- Autonomy audit: HuskyLens color evaluation and temporal confirmation.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_huskylens_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_huskylens_patches values
  (999499, 44, $atlas_text$0d831ce4737e954da73d69ed3399d9d2$atlas_text$, $atlas_text$d263e51b27016db02e89da5c80b1b07e$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Măsoară ce a învățat camera, cu probe pe care nu le-a mai văzut</h3>
<p>Pe ecran apare ID 1 când apropii piesa folosită la training. Pentru Auto contează ce se întâmplă cu alte piese, în lumină diferită și cu fundalul terenului. Învață clasele cu <em>Learn Multiple</em> și notează ce ID a primit fiecare. Pentru evaluare, alege alte treceri și poziții decât la training. Păstrează aceeași configurație de cameră până termini seria. Dacă schimbi training-ul sau pragurile folosind probele de evaluare, pregătește o serie nouă pentru verificarea finală.</p>
<p>Pentru fiecare încercare, scrie întâi adevărul fizic (piesa A, piesa B sau nimic în zona intake-ului). Înregistrează o singură decizie a programului la momentul stabilit pentru probă. Dacă citești zece răspunsuri identice când piesa stă nemișcată, ai tot o singură încercare. Tabelul arată rezultate ipotetice pe care le poți calcula de mână.</p>
<table><thead><tr><th>Ce era fizic în zonă</th><th>Programul a ales A</th><th>Programul a ales B</th><th>Fără decizie</th></tr></thead><tbody>
<tr><td>Piesa A</td><td>18</td><td>1</td><td>1</td></tr>
<tr><td>Piesa B</td><td>2</td><td>16</td><td>2</td></tr>
<tr><td>Nimic</td><td>1</td><td>0</td><td>19</td></tr></tbody></table>
<p>Dacă următoarea acțiune pornește numai când ai A, pune două întrebări. Din cele 21 de decizii A, câte au fost corecte? Răspunsul este \(18/21\approx85{,}7\%\), precizia deciziilor A. Din cele 20 de piese A reale, câte au fost găsite? Răspunsul este \(18/20=90\%\), rata de detecție pentru A. În rândul fără piese ai și o declanșare falsă, adică 1 din 20 de probe goale. Dacă grupezi totul într-o singură medie, devine mai greu de văzut când intake-ul reacționează la fundal sau când refuză o piesă bună.</p>
<p>Repetă seria în lumină apropiată de cea a terenului și apoi în condiții diferite. Notează separat detecția brută, candidatul după filtrul spațial și decizia finală. Dacă ID-ul este deja greșit în rezultatul brut, cercetează training-ul, iluminarea și fundalul. Dacă ID-ul e corect până la filtru, uită-te la pragurile și timpul de confirmare.</p>
<p><strong>Exersează.</strong> Calculează precizia și rata de detecție pentru B. Dacă într-o nouă serie robotul tace pe toate probele goale, ce rânduri verifici ca să vezi dacă ai eliminat și detecții utile?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999500">Continuă cu decizia între citiri</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=husky-confirmation-deadline">Încearcă un reflex fals în laborator</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/devices/huskylens/huskylens.html">Ghidul FIRST pentru training și montaj</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Măsoară ce a învățat camera, cu probe pe care nu le-a mai văzut</h3>
<p>Pe ecran apare ID 1 când apropii piesa folosită la training. Pentru Auto contează ce se întâmplă cu alte piese, în lumină diferită și cu fundalul terenului. Învață clasele cu <em>Learn Multiple</em> și notează ce ID a primit fiecare. Pentru evaluare, alege alte treceri și poziții decât la training. Păstrează aceeași configurație de cameră până termini seria. Dacă schimbi training-ul sau pragurile folosind probele de evaluare, pregătește o serie nouă pentru verificarea finală.</p>
<p>Pentru fiecare încercare, scrie întâi adevărul fizic (piesa A, piesa B sau nimic în zona intake-ului). Înregistrează o singură decizie a programului la momentul stabilit pentru probă. Dacă citești zece răspunsuri identice când piesa stă nemișcată, ai tot o singură încercare. Tabelul arată rezultate ipotetice pe care le poți calcula de mână.</p>
<table><thead><tr><th>Ce era fizic în zonă</th><th>Programul a ales A</th><th>Programul a ales B</th><th>Fără decizie</th></tr></thead><tbody>
<tr><td>Piesa A</td><td>18</td><td>1</td><td>1</td></tr>
<tr><td>Piesa B</td><td>2</td><td>16</td><td>2</td></tr>
<tr><td>Nimic</td><td>1</td><td>0</td><td>19</td></tr></tbody></table>
<p>Dacă următoarea acțiune pornește numai când ai A, pune două întrebări. Din cele 21 de decizii A, câte au fost corecte? Răspunsul este \(18/21\approx85{,}7\%\), precizia deciziilor A. Din cele 20 de piese A reale, câte au fost găsite? Răspunsul este \(18/20=90\%\), rata de detecție pentru A. În rândul fără piese ai și o declanșare falsă, adică 1 din 20 de probe goale. Dacă grupezi totul într-o singură medie, devine mai greu de văzut când intake-ul reacționează la fundal sau când refuză o piesă bună.</p>
<p>Repetă seria în lumină apropiată de cea a terenului și apoi în condiții diferite. Notează separat detecția brută, candidatul după filtrul spațial și decizia finală. Dacă ID-ul este deja greșit în rezultatul brut, cercetează training-ul, iluminarea și fundalul. Dacă ID-ul e corect până la filtru, uită-te la pragurile și timpul de confirmare.</p>
<p><strong>Exersează.</strong> Calculează precizia și rata de detecție pentru B. Dacă într-o nouă serie robotul tace pe toate probele goale, ce rânduri verifici ca să vezi dacă ai eliminat și detecții utile?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-45">Continuă cu decizia între citiri</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=husky-confirmation-deadline&amp;team=1">Încearcă un reflex fals în laborator</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/devices/huskylens/huskylens.html">Ghidul FIRST pentru training și montaj</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999500, 45, $atlas_text$f5311c5ad84e6fb1e7ba0fed76d5d446$atlas_text$, $atlas_text$8c0b96be6207dd5b64f293a55eead39c$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Calculează când poate apărea prima decizie</h3>
<p>Presupune că interoghezi senzorul la fiecare 50 ms, iar prima citire în care apare ID-ul potrivit vine la 250 ms. Ceri cel puțin trei citiri consecutive și 120 ms între prima și ultima citire din seria de confirmare. La 350 ms ai a treia citire, dar seria acoperă numai 100 ms. La 400 ms ai a patra citire și 150 ms, deci ambele condiții sunt îndeplinite.</p>
<p>Pentru o perioadă fixă de citire \(P\), diferența de timp dintre prima și a \(n\)-a probă este \((n-1)P\). Dacă cerem minimum \(N\) citiri și o persistență de minimum \(W\), primul răspuns posibil după prima citire bună vine după:</p>
\[
P\max\!\left(N-1,\left\lceil W/P\right\rceil\right).
\]
<p>Paranteza cu colțuri în sus rotunjește către următorul număr întreg dacă fereastra cade între două citiri. Cu \(P=50\,\mathrm{ms}\), \(N=3\) și \(W=120\,\mathrm{ms}\), formula dă 150 ms. Întârzierea dintre intrarea piesei în imagine și prima citire bună vine în plus. Într-un loop cu jitter folosește timestamp-urile host reale și verifică pauza maximă între poll-uri. Aceste calcule descriu răspunsuri I²C. Un rezultat intern înghețat poate trece confirmarea dacă senzorul continuă să trimită același răspuns.</p>
<table><thead><tr><th>Ce vede programul</th><th>Consecință în exemplu</th></tr></thead><tbody>
<tr><td>Reflexia A apare la citirile de la 0 și 50 ms.</td><td>O regulă care acceptă prima citire alege A. Confirmarea cu persistență așteaptă.</td></tr>
<tr><td>Piesa B apare prima dată la 250 ms. Deadline-ul este 500 ms.</td><td>Cu citiri consecutive B, confirmarea ajunge la 400 ms.</td></tr>
<tr><td>Piesa B apare la fel, dar deadline-ul este 350 ms.</td><td>Fallback. La termen nu există încă suficientă persistență.</td></tr>
<tr><td>Reflexia A continuă de la 0 până la citirea de la 150 ms inclusiv.</td><td>Confirmarea poate alege tot A. E nevoie de o probă mai bună sau de separare spațială.</td></tr>
</tbody></table>
<p>În simulator citirea făcută exact la deadline este evaluată înaintea fallback-ului. În OpMode, documentează când citești ceasul și ce faci dacă apelul sincron se termină după termen. O strategie care acceptă doar rezultate la timp trebuie să verifice termenul și după revenirea din citire. Loghează timpul fiecărui poll, candidatul, lungimea seriei și motivul deciziei, ca să poți deosebi ambiguitatea de lipsa timpului.</p>
<p><strong>Exersează.</strong> Dacă B este citită la 250, 300, 350 și 400 ms, dar citirea de la 300 ms e UNKNOWN, când poți confirma cel mai devreme? Ce rezultat observi când o reflexie greșită persistă mai mult decât fereastra de confirmare?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=husky-confirmation-deadline">Reglează durata reflexiei și deadline-ul</a> · <a href="https://ftcprogrammingatlas.com/node/999499">Vezi cum măsori erorile pe probe etichetate</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Calculează când poate apărea prima decizie</h3>
<p>Presupune că interoghezi senzorul la fiecare 50 ms, iar prima citire în care apare ID-ul potrivit vine la 250 ms. Ceri cel puțin trei citiri consecutive și 120 ms între prima și ultima citire din seria de confirmare. La 350 ms ai a treia citire, dar seria acoperă numai 100 ms. La 400 ms ai a patra citire și 150 ms, deci ambele condiții sunt îndeplinite.</p>
<p>Pentru o perioadă fixă de citire \(P\), diferența de timp dintre prima și a \(n\)-a probă este \((n-1)P\). Dacă cerem minimum \(N\) citiri și o persistență de minimum \(W\), primul răspuns posibil după prima citire bună vine după:</p>
\[
P\max\!\left(N-1,\left\lceil W/P\right\rceil\right).
\]
<p>Paranteza cu colțuri în sus rotunjește către următorul număr întreg dacă fereastra cade între două citiri. Cu \(P=50\,\mathrm{ms}\), \(N=3\) și \(W=120\,\mathrm{ms}\), formula dă 150 ms. Întârzierea dintre intrarea piesei în imagine și prima citire bună vine în plus. Într-un loop cu jitter folosește timestamp-urile host reale și verifică pauza maximă între poll-uri. Aceste calcule descriu răspunsuri I²C. Un rezultat intern înghețat poate trece confirmarea dacă senzorul continuă să trimită același răspuns.</p>
<table><thead><tr><th>Ce vede programul</th><th>Consecință în exemplu</th></tr></thead><tbody>
<tr><td>Reflexia A apare la citirile de la 0 și 50 ms.</td><td>O regulă care acceptă prima citire alege A. Confirmarea cu persistență așteaptă.</td></tr>
<tr><td>Piesa B apare prima dată la 250 ms. Deadline-ul este 500 ms.</td><td>Cu citiri consecutive B, confirmarea ajunge la 400 ms.</td></tr>
<tr><td>Piesa B apare la fel, dar deadline-ul este 350 ms.</td><td>Fallback. La termen nu există încă suficientă persistență.</td></tr>
<tr><td>Reflexia A continuă de la 0 până la citirea de la 150 ms inclusiv.</td><td>Confirmarea poate alege tot A. E nevoie de o probă mai bună sau de separare spațială.</td></tr>
</tbody></table>
<p>În simulator citirea făcută exact la deadline este evaluată înaintea fallback-ului. În OpMode, documentează când citești ceasul și ce faci dacă apelul sincron se termină după termen. O strategie care acceptă doar rezultate la timp trebuie să verifice termenul și după revenirea din citire. Loghează timpul fiecărui poll, candidatul, lungimea seriei și motivul deciziei, ca să poți deosebi ambiguitatea de lipsa timpului.</p>
<p><strong>Exersează.</strong> Dacă B este citită la 250, 300, 350 și 400 ms, dar citirea de la 300 ms e UNKNOWN, când poți confirma cel mai devreme? Ce rezultat observi când o reflexie greșită persistă mai mult decât fereastra de confirmare?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=husky-confirmation-deadline&amp;team=1">Reglează durata reflexiei și deadline-ul</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-44">Vezi cum măsori erorile pe probe etichetate</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_huskylens_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_huskylens_patches where public_id=item.public_id order by ordinal loop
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

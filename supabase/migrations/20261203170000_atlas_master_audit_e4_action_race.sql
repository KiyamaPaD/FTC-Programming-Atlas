-- Autonomy audit: Road Runner action ordering and cancellation.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_action_race_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_action_race_patches values
  (999545, 91, $atlas_text$7f2836d0fd5d64ae92266564a7a90110$atlas_text$, $atlas_text$29c29a8a2652bb688a398472ee23632d$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Urmărește ce se întâmplă în apelul în care se termină o acțiune</h3>
<p>Imaginează-ți o rutină care pregătește liftul, apoi deschide un servo. Liftul are un timeout ca să nu rămână comandat la nesfârșit. Când timeout-ul expiră, acțiunea liftului returnează <code>false</code>. Pentru <code>SequentialAction</code>, asta înseamnă că poate apela imediat următorul copil, în același apel al rutinei. Un servo pus direct după lift ar primi comanda chiar dacă liftul nu a ajuns.</p>
<table><thead><tr><th>Iterație</th><th>Rezultat lift</th><th>Secvență simplă</th><th>Secvență cu verificare</th></tr></thead><tbody>
<tr><td>12</td><td>Încă rulează</td><td>Liftul rămâne primul copil.</td><td>Liftul rămâne primul copil.</td></tr>
<tr><td>13</td><td>Terminat prin timeout</td><td>Servo este apelat în iterația 13.</td><td>Acțiunea următoare citește <code>TIMED_OUT</code> și termină fără comandă de servo.</td></tr>
</tbody></table>
<p>Rezultatul liftului se scrie înainte de <code>return false</code>, în aceeași iterație. Următoarea acțiune trebuie să verifice rezultatul înainte să scrie la actuator. Dacă o condiție globală de anulare se verifică doar la începutul buclei, ea nu poate preveni o comandă emisă mai târziu în aceeași iterație. Pentru o rutină mai mare, alege explicit starea următoare atunci când o etapă eșuează.</p>
<h3>Ce se întâmplă într-o cursă între două acțiuni?</h3>
<p>În sursa Road Runner v1.0.1, <code>ParallelAction</code> apelează fiecare copil încă activ și elimină copiii care s-au terminat. <code>RaceAction</code> se termină când găsește primul copil care întoarce <code>false</code>. Evaluarea se oprește la acel copil în iterația de final. Copiii aflați după el în listă nu mai sunt apelați în acea iterație. Cursa nu trimite o comandă fizică de oprire acțiunilor abandonate.</p>
<p>Ia o acțiune care scrie 0,60 la motor la fiecare apel și un timer de 100 ms. La iterații ideale de 20 ms, dacă timerul este primul, la 100 ms se termină și acțiunea motorului nu mai primește apelul de la 100 ms. Motorul poate păstra comanda scrisă la 80 ms. Dacă motorul este primul, el scrie 0,60 și la 100 ms, apoi timerul termină cursa. În ambele ordine, codul care deține motorul trebuie să emită comanda de oprire potrivită mecanismului.</p>
<p>În laborator comparăm cursa simplă cu una în care ownerul preia rezultatul final și scrie zero pentru un mecanism de probă. Zero este comanda aleasă pentru modelul de intake. Pentru lift și alte sarcini, politica fizică de oprire trebuie definită și validată separat. Un timer și o comandă de motor pot rula cooperativ cât timp fiecare apel termină rapid. La o buclă neregulată, timerul este observat la primul apel care ajunge la termen sau îl depășește.</p>
<p><strong>Exersează.</strong> Dacă termenul este 105 ms și iterațiile au loc la fiecare 20 ms, în ce iterație poate fi observată expirarea? În ordinea timer → motor, care este ultima iterație în care motorul a fost apelat?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=action-race-cleanup">Schimbă ordinea copiilor în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999546">Vezi ce trebuie să facă ownerul la anulare</a> · <a href="https://github.com/acmerobotics/road-runner/blob/v1.0.1/road-runner/actions/src/main/kotlin/com/acmerobotics/roadrunner/Actions.kt">Implementarea Actions din Road Runner v1.0.1</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Urmărește ce se întâmplă în apelul în care se termină o acțiune</h3>
<p>Imaginează-ți o rutină care pregătește liftul, apoi deschide un servo. Liftul are un timeout ca să nu rămână comandat la nesfârșit. Când timeout-ul expiră, acțiunea liftului returnează <code>false</code>. Pentru <code>SequentialAction</code>, asta înseamnă că poate apela imediat următorul copil, în același apel al rutinei. Un servo pus direct după lift ar primi comanda chiar dacă liftul nu a ajuns.</p>
<table><thead><tr><th>Iterație</th><th>Rezultat lift</th><th>Secvență simplă</th><th>Secvență cu verificare</th></tr></thead><tbody>
<tr><td>12</td><td>Încă rulează</td><td>Liftul rămâne primul copil.</td><td>Liftul rămâne primul copil.</td></tr>
<tr><td>13</td><td>Terminat prin timeout</td><td>Servo este apelat în iterația 13.</td><td>Acțiunea următoare citește <code>TIMED_OUT</code> și termină fără comandă de servo.</td></tr>
</tbody></table>
<p>Rezultatul liftului se scrie înainte de <code>return false</code>, în aceeași iterație. Următoarea acțiune trebuie să verifice rezultatul înainte să scrie la actuator. Dacă o condiție globală de anulare se verifică doar la începutul buclei, ea nu poate preveni o comandă emisă mai târziu în aceeași iterație. Pentru o rutină mai mare, alege explicit starea următoare atunci când o etapă eșuează.</p>
<h3>Ce se întâmplă într-o cursă între două acțiuni?</h3>
<p>În sursa Road Runner v1.0.1, <code>ParallelAction</code> apelează fiecare copil încă activ și elimină copiii care s-au terminat. <code>RaceAction</code> se termină când găsește primul copil care întoarce <code>false</code>. Evaluarea se oprește la acel copil în iterația de final. Copiii aflați după el în listă nu mai sunt apelați în acea iterație. Cursa nu trimite o comandă fizică de oprire acțiunilor abandonate.</p>
<p>Ia o acțiune care scrie 0,60 la motor la fiecare apel și un timer de 100 ms. La iterații ideale de 20 ms, dacă timerul este primul, la 100 ms se termină și acțiunea motorului nu mai primește apelul de la 100 ms. Motorul poate păstra comanda scrisă la 80 ms. Dacă motorul este primul, el scrie 0,60 și la 100 ms, apoi timerul termină cursa. În ambele ordine, codul care deține motorul trebuie să emită comanda de oprire potrivită mecanismului.</p>
<p>În laborator comparăm cursa simplă cu una în care ownerul preia rezultatul final și scrie zero pentru un mecanism de probă. Zero este comanda aleasă pentru modelul de intake. Pentru lift și alte sarcini, politica fizică de oprire trebuie definită și validată separat. Un timer și o comandă de motor pot rula cooperativ cât timp fiecare apel termină rapid. La o buclă neregulată, timerul este observat la primul apel care ajunge la termen sau îl depășește.</p>
<p><strong>Exersează.</strong> Dacă termenul este 105 ms și iterațiile au loc la fiecare 20 ms, în ce iterație poate fi observată expirarea? În ordinea timer → motor, care este ultima iterație în care motorul a fost apelat?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=action-race-cleanup&amp;team=1">Schimbă ordinea copiilor în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-92">Vezi ce trebuie să facă ownerul la anulare</a> · <a href="https://github.com/acmerobotics/road-runner/blob/v1.0.1/road-runner/actions/src/main/kotlin/com/acmerobotics/roadrunner/Actions.kt">Implementarea Actions din Road Runner v1.0.1</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999546, 92, $atlas_text$79068d3066b249fe8e64907e5026c401$atlas_text$, $atlas_text$67cc287ebc55f7a902ba042f8803aea1$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Anularea software și oprirea fizică au timpi diferiți</h3>
<p>Un senzor poate schimba decizia în timp ce robotul urmează o traiectorie. Pentru a înțelege ce urmează, notează trei momente: când apare cererea, când bucla o observă și când se oprește efectiv mecanismul. Dacă ownerul a verificat senzorul chiar înainte să se schimbe starea, următoarea ocazie poate veni abia la următorul apel. Dacă un copil deține execuția mai mult timp, decalajul poate fi mai mare decât perioada obișnuită a buclei.</p>
<p>Un plan anulat nu mai trebuie apelat în buclele următoare. În plus, ownerul scrie starea de oprire pentru fiecare mecanism pe care îl deține. Comanda ar trebui înregistrată în log, separat de momentul în care viteza măsurată intră în toleranță. Astfel se vede dacă întârzierea a apărut până la emiterea comenzii sau în răspunsul fizic după ea.</p>
<h3>Cât spațiu cere o oprire?</h3>
<p>Estimăm simplificat mișcarea pe o axă. La momentul cererii robotul are viteza \(v_0\). În timpul de reacție \(\tau\), viteza rămâne aproximativ constantă. După reacție presupunem o decelerație de modul constant \(A\gt0\). Primul termen de distanță este \(v_0\tau\). Pentru frânare folosim relația \(0-v_0^2=-2A d_b\), unde \(d_b\) este distanța parcursă de la începutul frânării până la oprire. Distanța totală estimată devine:</p>
\[
d_{\mathrm{oprire}}\approx v_0\tau+\frac{v_0^2}{2A}.
\]
<p>Cu \(v_0=18\,\mathrm{in/s}\), \(\tau=0{,}02\,\mathrm s\) și \(A=24\,\mathrm{in/s^2}\), obții 0,36 in înainte de frânare și 6,75 in în frânare, deci aproximativ 7,11 in în total. Dacă într-o altă probă reacția durează 0,10 s, termenul de reacție urcă la 1,80 in, iar totalul la 8,55 in. Modelul presupune o frânare reproductibilă pe axa aleasă. Comanda zero și o oprire profilată pot avea decelerații diferite pe același robot.</p>
<p>Ghidul Road Runner distinge întreruperea bruscă de oprirea profilată. În primul caz, rutina trece la oprirea motoarelor sau la altă acțiune. În al doilea, trebuie să construiești o evoluție de oprire pornind de la starea curentă a traiectoriei și să păstrezi controlul până la final. În ambele cazuri, dacă strategia ar porni automat următoarea acțiune după un <code>false</code>, acel pas trebuie condiționat de rezultatul pe care îl așteaptă.</p>
<h3>Probează anularea de două ori, cu motive diferite</h3>
<ol>
<li>Cere anulare înainte să înceapă lucrul. Verifică rezultatul, faptul că niciun copil nou nu a pornit și comenzile finale ale subsistemelor.</li>
<li>Cere anulare după ce mecanismul a primit deja o comandă. Notează ultima scriere înaintea cererii, prima comandă de oprire și viteza măsurată până la repaus.</li>
<li>Declanșează un timeout în interiorul unui copil dintr-o secvență. Confirmă că etapa următoare verifică rezultatul chiar în iterația în care precedenta se termină.</li>
</ol>
<p><strong>Exersează.</strong> La aceeași decelerație, ce se întâmplă cu distanța de frânare dacă dublezi viteza? În ce moment trebuie capturată viteza pentru a o folosi în estimarea de mai sus?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=action-race-cleanup">Repetă cursa și urmărește comanda la final</a> · <a href="https://ftcprogrammingatlas.com/node/999545">Vezi ordinea apelurilor într-o iterație</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Anularea software și oprirea fizică au timpi diferiți</h3>
<p>Un senzor poate schimba decizia în timp ce robotul urmează o traiectorie. Pentru a înțelege ce urmează, notează trei momente: când apare cererea, când bucla o observă și când se oprește efectiv mecanismul. Dacă ownerul a verificat senzorul chiar înainte să se schimbe starea, următoarea ocazie poate veni abia la următorul apel. Dacă un copil deține execuția mai mult timp, decalajul poate fi mai mare decât perioada obișnuită a buclei.</p>
<p>Un plan anulat nu mai trebuie apelat în buclele următoare. În plus, ownerul scrie starea de oprire pentru fiecare mecanism pe care îl deține. Comanda ar trebui înregistrată în log, separat de momentul în care viteza măsurată intră în toleranță. Astfel se vede dacă întârzierea a apărut până la emiterea comenzii sau în răspunsul fizic după ea.</p>
<h3>Cât spațiu cere o oprire?</h3>
<p>Estimăm simplificat mișcarea pe o axă. La momentul cererii robotul are viteza \(v_0\). În timpul de reacție \(\tau\), viteza rămâne aproximativ constantă. După reacție presupunem o decelerație de modul constant \(A\gt0\). Primul termen de distanță este \(v_0\tau\). Pentru frânare folosim relația \(0-v_0^2=-2A d_b\), unde \(d_b\) este distanța parcursă de la începutul frânării până la oprire. Distanța totală estimată devine:</p>
\[
d_{\mathrm{oprire}}\approx v_0\tau+\frac{v_0^2}{2A}.
\]
<p>Cu \(v_0=18\,\mathrm{in/s}\), \(\tau=0{,}02\,\mathrm s\) și \(A=24\,\mathrm{in/s^2}\), obții 0,36 in înainte de frânare și 6,75 in în frânare, deci aproximativ 7,11 in în total. Dacă într-o altă probă reacția durează 0,10 s, termenul de reacție urcă la 1,80 in, iar totalul la 8,55 in. Modelul presupune o frânare reproductibilă pe axa aleasă. Comanda zero și o oprire profilată pot avea decelerații diferite pe același robot.</p>
<p>Ghidul Road Runner distinge întreruperea bruscă de oprirea profilată. În primul caz, rutina trece la oprirea motoarelor sau la altă acțiune. În al doilea, trebuie să construiești o evoluție de oprire pornind de la starea curentă a traiectoriei și să păstrezi controlul până la final. În ambele cazuri, dacă strategia ar porni automat următoarea acțiune după un <code>false</code>, acel pas trebuie condiționat de rezultatul pe care îl așteaptă.</p>
<h3>Probează anularea de două ori, cu motive diferite</h3>
<ol>
<li>Cere anulare înainte să înceapă lucrul. Verifică rezultatul, faptul că niciun copil nou nu a pornit și comenzile finale ale subsistemelor.</li>
<li>Cere anulare după ce mecanismul a primit deja o comandă. Notează ultima scriere înaintea cererii, prima comandă de oprire și viteza măsurată până la repaus.</li>
<li>Declanșează un timeout în interiorul unui copil dintr-o secvență. Confirmă că etapa următoare verifică rezultatul chiar în iterația în care precedenta se termină.</li>
</ol>
<p><strong>Exersează.</strong> La aceeași decelerație, ce se întâmplă cu distanța de frânare dacă dublezi viteza? În ce moment trebuie capturată viteza pentru a o folosi în estimarea de mai sus?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=action-race-cleanup&amp;team=1">Repetă cursa și urmărește comanda la final</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-91">Vezi ordinea apelurilor într-o iterație</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_action_race_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_action_race_patches where public_id=item.public_id order by ordinal loop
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

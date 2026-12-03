-- Autonomy audit: Pedro Pathing progress and endpoint confirmation.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_pedro_end_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_pedro_end_patches values
  (999541, 87, $atlas_text$51fdf7fe2a38568fe8cf3f1a7706e827$atlas_text$, $atlas_text$6a8be6c5b27fd78f516789475694550b$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Cât din traseu ai parcurs dacă robotul se află lângă traseu?</h3>
<p>Imaginează-ți o bandă dreaptă de 24 in pe podea. Robotul este la 23,5 in de-a lungul benzii și la 1,2 in în lateral. Dacă duci perpendiculara până la bandă, piciorul ei se află aproape la capăt. Acea proiecție îți spune unde să cauți următorul punct de urmărire. Abaterea laterală îți spune cât mai ai de corectat spre bandă.</p>
<p>Scriem traseul ca \(\gamma(u)=(24u,0)\), unde \(u\) este un număr fără unități între 0 și 1. Coordonatele sunt în inch, iar poziția estimată este \(P=(23{,}5,1{,}2)\). Ca să găsim punctul cel mai apropiat minimizăm pătratul distanței. Pătratul are același minim ca distanța, fiindcă radicalul crește odată cu argumentul:</p>
\[
d^2(u)=(24u-23{,}5)^2+1{,}2^2.
\]
<p>Termenul lateral este constant. Primul pătrat devine zero la \(u=23{,}5/24\approx0{,}9792\), în interiorul segmentului. De-a lungul benzii mai rămân 0,5 in. Până la ținta fizică, cele două abateri sunt perpendiculare, așa că distanța directă este \(\sqrt{0{,}5^2+1{,}2^2}=1{,}30\,\mathrm{in}\). Dacă banda ar fi o curbă, același criteriu de minimizare se aplică, dar lungimea rămasă se măsoară de-a lungul curbei și proiecția se poate schimba brusc lângă două porțiuni apropiate ale aceluiași traseu.</p>
<h3>Ce schimbă Foresight la pragul parametric</h3>
<p>În Pedro Pathing v3.0.2, <code>calculatePath</code> cere mai întâi curbei parametrul apropiat de poziția estimată. Valoarea implicită din <code>ForesightConfig</code> este 0,025, pe care codul o scade din 1 ca să obțină pragul 0,975. Exemplul trece pragul chiar la o abatere laterală de 1,2 in. În ramura de tranziție algoritmul setează ținta la capăt, avansează segmentul, apoi resetează starea pentru faza următoare. Într-un lanț, poate începe calculul pentru segmentul următor chiar în același apel. La ultimul segment, follower-ul observă că nu mai are segmente la următorul update și alege HOLD sau IDLE în funcție de <code>holdEnd</code>.</p>
<p>În <code>calculateHold</code>, parametrul este setat la 1, iar corecția se calculează folosind poziția și viteza estimate. De aceea o valoare de 1 în log poate indica faza de corecție. Citește separat starea follower-ului, eroarea până la pose-ul final și viteză. Pentru proba de pe bandă, înregistrează și poziția proiectată înainte de prag, ca să poți explica diferența dintre cele trei distanțe fără să reconstruiești proiecția dintr-un parametru deja forțat la 1.</p>
<p><strong>Exersează.</strong> Dacă robotul se mută în lateral de la 1,2 la 2,4 in la același x, care dintre cele trei distanțe se schimbă? Dacă x ajunge la 25 in, unde e cel mai apropiat punct de pe segmentul finit și cât mai rămâne de-a lungul lui?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pedro-endpoint-gate">Urmărește finalizarea în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999542">Verifică toleranțele și timeout-ul</a> · <a href="https://github.com/Pedro-Pathing/PedroPathing/blob/v3.0.2/core/src/main/java/com/pedropathing/algorithm/Foresight.java">Foresight v3.0.2</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Cât din traseu ai parcurs dacă robotul se află lângă traseu?</h3>
<p>Imaginează-ți o bandă dreaptă de 24 in pe podea. Robotul este la 23,5 in de-a lungul benzii și la 1,2 in în lateral. Dacă duci perpendiculara până la bandă, piciorul ei se află aproape la capăt. Acea proiecție îți spune unde să cauți următorul punct de urmărire. Abaterea laterală îți spune cât mai ai de corectat spre bandă.</p>
<p>Scriem traseul ca \(\gamma(u)=(24u,0)\), unde \(u\) este un număr fără unități între 0 și 1. Coordonatele sunt în inch, iar poziția estimată este \(P=(23{,}5,1{,}2)\). Ca să găsim punctul cel mai apropiat minimizăm pătratul distanței. Pătratul are același minim ca distanța, fiindcă radicalul crește odată cu argumentul:</p>
\[
d^2(u)=(24u-23{,}5)^2+1{,}2^2.
\]
<p>Termenul lateral este constant. Primul pătrat devine zero la \(u=23{,}5/24\approx0{,}9792\), în interiorul segmentului. De-a lungul benzii mai rămân 0,5 in. Până la ținta fizică, cele două abateri sunt perpendiculare, așa că distanța directă este \(\sqrt{0{,}5^2+1{,}2^2}=1{,}30\,\mathrm{in}\). Dacă banda ar fi o curbă, același criteriu de minimizare se aplică, dar lungimea rămasă se măsoară de-a lungul curbei și proiecția se poate schimba brusc lângă două porțiuni apropiate ale aceluiași traseu.</p>
<h3>Ce schimbă Foresight la pragul parametric</h3>
<p>În Pedro Pathing v3.0.2, <code>calculatePath</code> cere mai întâi curbei parametrul apropiat de poziția estimată. Valoarea implicită din <code>ForesightConfig</code> este 0,025, pe care codul o scade din 1 ca să obțină pragul 0,975. Exemplul trece pragul chiar la o abatere laterală de 1,2 in. În ramura de tranziție algoritmul setează ținta la capăt, avansează segmentul, apoi resetează starea pentru faza următoare. Într-un lanț, poate începe calculul pentru segmentul următor chiar în același apel. La ultimul segment, follower-ul observă că nu mai are segmente la următorul update și alege HOLD sau IDLE în funcție de <code>holdEnd</code>.</p>
<p>În <code>calculateHold</code>, parametrul este setat la 1, iar corecția se calculează folosind poziția și viteza estimate. De aceea o valoare de 1 în log poate indica faza de corecție. Citește separat starea follower-ului, eroarea până la pose-ul final și viteză. Pentru proba de pe bandă, înregistrează și poziția proiectată înainte de prag, ca să poți explica diferența dintre cele trei distanțe fără să reconstruiești proiecția dintr-un parametru deja forțat la 1.</p>
<p><strong>Exersează.</strong> Dacă robotul se mută în lateral de la 1,2 la 2,4 in la același x, care dintre cele trei distanțe se schimbă? Dacă x ajunge la 25 in, unde e cel mai apropiat punct de pe segmentul finit și cât mai rămâne de-a lungul lui?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pedro-endpoint-gate&amp;team=1">Urmărește finalizarea în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-88">Verifică toleranțele și timeout-ul</a> · <a href="https://github.com/Pedro-Pathing/PedroPathing/blob/v3.0.2/core/src/main/java/com/pedropathing/algorithm/Foresight.java">Foresight v3.0.2</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999542, 88, $atlas_text$903f8df712580335bb12acfb5de7be59$atlas_text$, $atlas_text$f9b9e93b445dd66d43cb31542af4916a$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Separă sfârșitul urmăririi de fereastra pentru mecanism</h3>
<p>Robotul ajunge în zona de livrare. Autonomia trebuie să decidă dacă mecanismul poate porni dintr-o poziție suficient de apropiată și stabilă. Pragul parametric permite schimbarea segmentului, inclusiv atunci când proiecția robotului este lângă capăt, dar robotul este încă lateral față de traseu. Pentru acțiunea mecanismului contează direct unde se află robotul și cum se mișcă.</p>
<p>În Pedro Pathing v3.0.2, cu <code>holdEnd=true</code>, bucla trece în HOLD după ultimul segment. Cronometrul începe la primul calcul <code>calculateHold</code> după resetare. <code>isBusy()</code> devine fals când cele trei verificări de eroare și viteză sunt simultan sub limitele lor sau când cronometrul depășește timeout-ul. Comparația din sursă este strictă. Dacă timeout-ul este 100 ms și calculul se repetă exact din 20 în 20 ms, la 100 ms încă nu s-a depășit limita. La 120 ms o depășim. Corecția în HOLD poate continua. Cu <code>holdEnd=false</code>, follower-ul trece în IDLE după consumarea segmentelor, iar acest timeout din HOLD nu este cel care încheie traseul.</p>
<p>Verificarea de viteză din HOLD folosește modulul proiecției vitezei pe direcția către țintă din poziția proiectată la frânare. Când vectorul spre țintă din acea poziție are modul sub \(10^{-3}\), sursa folosește proiecția zero. Pentru mecanism poți cere modulul întregii viteze în plan și separat viteza unghiulară. De exemplu, o mișcare de 4 in/s spre nord are proiecție zero pe o direcție spre est, însă mecanismul vede în continuare o deplasare de 4 in/s.</p>
<h3>Calculează confirmarea din cadre distincte</h3>
<p>Folosim filtrul temporal <code>EndpointGate</code> din lecție. Primul cadru care respectă pragurile deschide fereastra. Fie \(t_0\) timestamp-ul său și \(t_k\) timestamp-ul unui cadru bun ulterior, ambele în milisecunde. Gate-ul confirmă când \(t_k-t_0\ge150\,\mathrm{ms}\), cu cel mult 100 ms între cadre valide consecutive. Un cadru care iese din toleranță închide fereastra. Dacă între două cadre bune există o pauză prea mare, al doilea deschide o fereastră nouă.</p>
<table><thead><tr><th>Timp de la primul HOLD</th><th>Observație idealizată</th><th>Decizie</th></tr></thead><tbody>
<tr><td>100 ms</td><td>Timeout setat la 100 ms și toleranța internă încă ratată.</td><td>Follower-ul poate rămâne ocupat.</td></tr>
<tr><td>120 ms</td><td>Au trecut mai mult de 100 ms.</td><td>Follower-ul poate elibera starea busy. Gate-ul încă așteaptă.</td></tr>
<tr><td>180 ms</td><td>Primul cadru bun pentru mecanism.</td><td>Începe fereastra.</td></tr>
<tr><td>320 ms</td><td>Cadre bune din 20 în 20 ms.</td><td>Au trecut 140 ms, deci mecanismul așteaptă.</td></tr>
<tr><td>340 ms</td><td>Încă un cadru bun.</td><td>Au trecut 160 ms, deci gate-ul confirmă.</td></tr>
</tbody></table>
<p>Dacă după cadrul de la 180 ms primești aceeași măsurătoare la fiecare iterație, timestamp-ul rămâne 180 ms. Diferența dintre timestamp-urile măsurătorilor este încă zero. Folosește timpul achiziției, păstrează o măsură a vechimii pentru autorizare și ține deadline-ul strategiei separat de timerul follower-ului. Un mecanism care așteaptă date proaspete are nevoie și de o decizie explicită când acele date nu mai vin.</p>
<p><strong>Exersează.</strong> La eșantioane bune de la 180, 260, 380, 460 și 540 ms, când începe fereastra care confirmă? Dacă logul spune numai <code>isBusy=false</code>, ce măsurători adaugi pentru a distinge expirarea timerului de o sosire efectivă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pedro-endpoint-gate">Schimbă ritmul măsurătorilor în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999541">Vezi cum începe tranziția de la pragul parametric</a> · <a href="https://pedropathing.com/docs/pathing/reference/constraints">Documentația Pedro pentru constraints</a> · <a href="https://github.com/Pedro-Pathing/PedroPathing/blob/v3.0.2/core/src/main/java/com/pedropathing/follower/Follower.java">Follower v3.0.2</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Separă sfârșitul urmăririi de fereastra pentru mecanism</h3>
<p>Robotul ajunge în zona de livrare. Autonomia trebuie să decidă dacă mecanismul poate porni dintr-o poziție suficient de apropiată și stabilă. Pragul parametric permite schimbarea segmentului, inclusiv atunci când proiecția robotului este lângă capăt, dar robotul este încă lateral față de traseu. Pentru acțiunea mecanismului contează direct unde se află robotul și cum se mișcă.</p>
<p>În Pedro Pathing v3.0.2, cu <code>holdEnd=true</code>, bucla trece în HOLD după ultimul segment. Cronometrul începe la primul calcul <code>calculateHold</code> după resetare. <code>isBusy()</code> devine fals când cele trei verificări de eroare și viteză sunt simultan sub limitele lor sau când cronometrul depășește timeout-ul. Comparația din sursă este strictă. Dacă timeout-ul este 100 ms și calculul se repetă exact din 20 în 20 ms, la 100 ms încă nu s-a depășit limita. La 120 ms o depășim. Corecția în HOLD poate continua. Cu <code>holdEnd=false</code>, follower-ul trece în IDLE după consumarea segmentelor, iar acest timeout din HOLD nu este cel care încheie traseul.</p>
<p>Verificarea de viteză din HOLD folosește modulul proiecției vitezei pe direcția către țintă din poziția proiectată la frânare. Când vectorul spre țintă din acea poziție are modul sub \(10^{-3}\), sursa folosește proiecția zero. Pentru mecanism poți cere modulul întregii viteze în plan și separat viteza unghiulară. De exemplu, o mișcare de 4 in/s spre nord are proiecție zero pe o direcție spre est, însă mecanismul vede în continuare o deplasare de 4 in/s.</p>
<h3>Calculează confirmarea din cadre distincte</h3>
<p>Folosim filtrul temporal <code>EndpointGate</code> din lecție. Primul cadru care respectă pragurile deschide fereastra. Fie \(t_0\) timestamp-ul său și \(t_k\) timestamp-ul unui cadru bun ulterior, ambele în milisecunde. Gate-ul confirmă când \(t_k-t_0\ge150\,\mathrm{ms}\), cu cel mult 100 ms între cadre valide consecutive. Un cadru care iese din toleranță închide fereastra. Dacă între două cadre bune există o pauză prea mare, al doilea deschide o fereastră nouă.</p>
<table><thead><tr><th>Timp de la primul HOLD</th><th>Observație idealizată</th><th>Decizie</th></tr></thead><tbody>
<tr><td>100 ms</td><td>Timeout setat la 100 ms și toleranța internă încă ratată.</td><td>Follower-ul poate rămâne ocupat.</td></tr>
<tr><td>120 ms</td><td>Au trecut mai mult de 100 ms.</td><td>Follower-ul poate elibera starea busy. Gate-ul încă așteaptă.</td></tr>
<tr><td>180 ms</td><td>Primul cadru bun pentru mecanism.</td><td>Începe fereastra.</td></tr>
<tr><td>320 ms</td><td>Cadre bune din 20 în 20 ms.</td><td>Au trecut 140 ms, deci mecanismul așteaptă.</td></tr>
<tr><td>340 ms</td><td>Încă un cadru bun.</td><td>Au trecut 160 ms, deci gate-ul confirmă.</td></tr>
</tbody></table>
<p>Dacă după cadrul de la 180 ms primești aceeași măsurătoare la fiecare iterație, timestamp-ul rămâne 180 ms. Diferența dintre timestamp-urile măsurătorilor este încă zero. Folosește timpul achiziției, păstrează o măsură a vechimii pentru autorizare și ține deadline-ul strategiei separat de timerul follower-ului. Un mecanism care așteaptă date proaspete are nevoie și de o decizie explicită când acele date nu mai vin.</p>
<p><strong>Exersează.</strong> La eșantioane bune de la 180, 260, 380, 460 și 540 ms, când începe fereastra care confirmă? Dacă logul spune numai <code>isBusy=false</code>, ce măsurători adaugi pentru a distinge expirarea timerului de o sosire efectivă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pedro-endpoint-gate&amp;team=1">Schimbă ritmul măsurătorilor în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-87">Vezi cum începe tranziția de la pragul parametric</a> · <a href="https://pedropathing.com/docs/pathing/reference/constraints">Documentația Pedro pentru constraints</a> · <a href="https://github.com/Pedro-Pathing/PedroPathing/blob/v3.0.2/core/src/main/java/com/pedropathing/follower/Follower.java">Follower v3.0.2</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999541, 87, $atlas_text$51fdf7fe2a38568fe8cf3f1a7706e827$atlas_text$, $atlas_text$6a8be6c5b27fd78f516789475694550b$atlas_text$, 2, $atlas_text$<p>parametricCompletion este parametrul curbei; completion descrie progresul pe lungimea segmentului curent. pathIndex spune în ce segment ești. remainingDistance și distanceToEndpoint răspund la întrebări diferite: distanță rămasă de-a lungul traseului, respectiv distanță geometrică până la capăt. La un traseu în formă de U, capătul poate fi aproape în linie dreaptă deși mai ai mult de parcurs.</p>$atlas_text$, $atlas_text$<p>În timpul urmăririi, <code>parametricCompletion</code> indică parametrul curbei, <code>completion</code> exprimă fracția de lungime a segmentului curent, iar <code>remainingDistance</code> raportează distanța rămasă pe curbă. <code>pathIndex</code> identifică segmentul. <code>distanceToEndpoint()</code> dă distanța geometrică de la pose la capătul segmentului cât timp există un tracker. Într-un traseu în formă de U, cele două distanțe pot diferi mult. În HOLD, <code>distanceToEndpoint()</code> întoarce 0 fiindcă tracker-ul a fost eliberat. Pentru eroarea de sosire în această fază calculează distanța între pose-ul estimat și ținta păstrată de strategie.</p>$atlas_text$, $atlas_text$<p>În timpul urmăririi, <code>parametricCompletion</code> indică parametrul curbei, <code>completion</code> exprimă fracția de lungime a segmentului curent, iar <code>remainingDistance</code> raportează distanța rămasă pe curbă. <code>pathIndex</code> identifică segmentul. <code>distanceToEndpoint()</code> dă distanța geometrică de la pose la capătul segmentului cât timp există un tracker. Într-un traseu în formă de U, cele două distanțe pot diferi mult. În HOLD, <code>distanceToEndpoint()</code> întoarce 0 fiindcă tracker-ul a fost eliberat. Pentru eroarea de sosire în această fază calculează distanța între pose-ul estimat și ținta păstrată de strategie.</p>$atlas_text$),
  (999542, 88, $atlas_text$903f8df712580335bb12acfb5de7be59$atlas_text$, $atlas_text$f9b9e93b445dd66d43cb31542af4916a$atlas_text$, 2, $atlas_text$<p>În Foresight 3.0.2, condiția parametrică este apropierea de capătul curbei. După ce aceasta este îndeplinită, urmărirea poate termina când sunt satisfăcute limitele de eroare/viteză sau când expiră timeout-ul de capăt. Prin urmare, timeout-ul poate produce isBusy=false chiar dacă robotul nu este suficient de precis pentru lansare.</p>$atlas_text$, $atlas_text$<p>În Foresight 3.0.2, trecerea pragului parametric avansează segmentul. La capătul traseului, <code>holdEnd</code> stabilește dacă follower-ul intră în HOLD sau IDLE. În HOLD, limitele de eroare și viteză sau expirarea timeout-ului pot schimba <code>isBusy()</code> în fals. Strategia poate măsura separat precizia necesară pentru lansare.</p>$atlas_text$, $atlas_text$<p>În Foresight 3.0.2, trecerea pragului parametric avansează segmentul. La capătul traseului, <code>holdEnd</code> stabilește dacă follower-ul intră în HOLD sau IDLE. În HOLD, limitele de eroare și viteză sau expirarea timeout-ului pot schimba <code>isBusy()</code> în fals. Strategia poate măsura separat precizia necesară pentru lansare.</p>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_pedro_end_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_pedro_end_patches where public_id=item.public_id order by ordinal loop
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

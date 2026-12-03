-- Control audit: terminal constraints, recursive feasibility, and Lyapunov descent.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_mpc_terminal_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_mpc_terminal_patches values
  (999559, 105, $atlas_text$c901b97fc3f4dc335c78ff5a2e61ae9d$atlas_text$, $atlas_text$5d64f104d423e4b5f98e5847717f1ebd$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>Fezabil acum. Dar după ce aplici prima comandă?</h2>
<p>Imaginează-ți o sanie care poate avansa sau reveni cel mult 25 cm într-o iterație. La fiecare iterație alegi doi pași, cu obligația să ajungă exact la reper la final. Dacă sania pornește la 50 cm, planul are o singură variantă. Parcurge 25 cm spre reper, apoi încă 25 cm. După prima comandă te afli fizic la 25 cm de reper. Ai deja un plan pe două iterații pentru noua stare: execuți vechea a doua comandă și apoi rămâi pe loc. Poți căuta un plan mai ieftin, având deja dovada că există cel puțin unul.</p>
<p>Formalizăm cu poziția relativă \(x\), în metri, și deplasarea comandată \(u\), în metri pe interval. Modelul ideal este \(x_{k+1}=x_k+u_k\), cu \(|x_k|\le 1\) și \(|u_k|\le 0{,}25\). Indicele <em>k</em> numără iterațiile. Orizontul este de doi pași, iar restricția terminală este \(x_2=0\), unde indicii 0, 1 și 2 sunt numărați din începutul problemei curente.</p>
<p>Dacă \(x_2=0\), cele două comenzi trebuie să aibă suma \(-x_0\). Din inegalitatea triunghiului, suma lor are modul de cel mult 0,50 m. Pentru orice stare din intervalul [−0,50; 0,50] m există un plan: ia două comenzi de \(-x_0/2\), astfel încât starea intermediară rămâne între starea inițială și reper. Intervalul este deci exact regiunea fezabilă a acestui model. O stare de 0,55 m se află în limitele mecanice alese, însă problema cu sosire în doi pași este infezabilă. Un orizont de trei pași ar permite sosirea din acea stare.</p>
<h3>Cum alegi planul când există mai multe variante?</h3>
<p>Folosim un scor pe pas \(\ell(x_i,u_i)=x_i^2+u_i^2\), cu valorile în unitățile modelului. Poziția intră în cost la începutul pasului, astfel încât exemplul acesta are o convenție diferită față de enumerarea de 27 de secvențe. Folosim \(x_1=x_0+u_0\) și \(u_1=-x_1\), fiindcă a doua comandă trebuie să ducă starea exact la zero.</p>
\[
J=x_0^2+u_0^2+2(x_0+u_0)^2,\qquad
\frac{\mathrm d J}{\mathrm d u_0}=2u_0+4(x_0+u_0).
\]
<p>Derivata se anulează la \(u_0=-2x_0/3\). Derivata a doua este 6, deci acesta este minimul fără limite. Dacă depășește intervalul fezabil, alegem capătul cel mai apropiat. Laboratorul construiește acel interval intersectând limita primei comenzi, limita lui \(u_1=-x_0-u_0\) și limita pentru \(x_1\). Din 0,50 m, prima comandă rămâne −0,25 m. Din 0,25 m, optimul este aproximativ −0,167 m, deci rămân aproximativ 0,083 m. La pasul următor recalculezi iar. Fiecare plan ajunge la zero în doi pași, dar rularea în buclă închisă reduce în acest caz abaterea la o treime pe iterație, fără s-o facă exact zero în timp finit.</p>
<h3>Când dovada încetează să se aplice</h3>
<p>În modelul nominal, poți deplasa mereu secvența veche cu un loc și adăuga comanda zero la capăt. Aceasta este fezabilitatea recursivă. Dacă după prima comandă din 0,50 m apare o deplasare neprevăzută de +0,30 m, poziția măsurată devine 0,55 m. Comanda veche rămasă, urmată de zero, ar ajunge la 0,30 m, iar nici două comenzi maxime în sens invers n-ar atinge reperul. Problema este limita orizontului combinată cu starea măsurată, indiferent cât de rapid rulează solverul.</p>
<p>Pentru un lift real, înlocuiește acest model de deplasare instantanee cu cel puțin poziție și viteză. Un lift poate ajunge cu poziția în intervalul dorit și cu suficientă viteză ca să-l părăsească imediat. Jurnalul experimentului trebuie să păstreze starea măsurată, starea terminală prezisă, statusul, vechimea estimării și acțiunea executată. Un plan infezabil, un timeout și un rezultat întârziat sunt trei evenimente diferite.</p>
<p><strong>Exersează.</strong> Care este regiunea fezabilă dacă ai trei pași și aceeași limită de 0,25 m? Din 0,30 m, care sunt cele două comenzi optime și cât rămâne de parcurs după prima comandă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=mpc-terminal">Variază perturbarea în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999688">Dedu de ce costul poate scădea la fiecare replanificare</a> · <a href="https://underactuated.mit.edu/trajopt.html">MIT Underactuated Robotics, optimizare de traiectorie și MPC</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>Fezabil acum. Dar după ce aplici prima comandă?</h2>
<p>Imaginează-ți o sanie care poate avansa sau reveni cel mult 25 cm într-o iterație. La fiecare iterație alegi doi pași, cu obligația să ajungă exact la reper la final. Dacă sania pornește la 50 cm, planul are o singură variantă. Parcurge 25 cm spre reper, apoi încă 25 cm. După prima comandă te afli fizic la 25 cm de reper. Ai deja un plan pe două iterații pentru noua stare: execuți vechea a doua comandă și apoi rămâi pe loc. Poți căuta un plan mai ieftin, având deja dovada că există cel puțin unul.</p>
<p>Formalizăm cu poziția relativă \(x\), în metri, și deplasarea comandată \(u\), în metri pe interval. Modelul ideal este \(x_{k+1}=x_k+u_k\), cu \(|x_k|\le 1\) și \(|u_k|\le 0{,}25\). Indicele <em>k</em> numără iterațiile. Orizontul este de doi pași, iar restricția terminală este \(x_2=0\), unde indicii 0, 1 și 2 sunt numărați din începutul problemei curente.</p>
<p>Dacă \(x_2=0\), cele două comenzi trebuie să aibă suma \(-x_0\). Din inegalitatea triunghiului, suma lor are modul de cel mult 0,50 m. Pentru orice stare din intervalul [−0,50; 0,50] m există un plan: ia două comenzi de \(-x_0/2\), astfel încât starea intermediară rămâne între starea inițială și reper. Intervalul este deci exact regiunea fezabilă a acestui model. O stare de 0,55 m se află în limitele mecanice alese, însă problema cu sosire în doi pași este infezabilă. Un orizont de trei pași ar permite sosirea din acea stare.</p>
<h3>Cum alegi planul când există mai multe variante?</h3>
<p>Folosim un scor pe pas \(\ell(x_i,u_i)=x_i^2+u_i^2\), cu valorile în unitățile modelului. Poziția intră în cost la începutul pasului, astfel încât exemplul acesta are o convenție diferită față de enumerarea de 27 de secvențe. Folosim \(x_1=x_0+u_0\) și \(u_1=-x_1\), fiindcă a doua comandă trebuie să ducă starea exact la zero.</p>
\[
J=x_0^2+u_0^2+2(x_0+u_0)^2,\qquad
\frac{\mathrm d J}{\mathrm d u_0}=2u_0+4(x_0+u_0).
\]
<p>Derivata se anulează la \(u_0=-2x_0/3\). Derivata a doua este 6, deci acesta este minimul fără limite. Dacă depășește intervalul fezabil, alegem capătul cel mai apropiat. Laboratorul construiește acel interval intersectând limita primei comenzi, limita lui \(u_1=-x_0-u_0\) și limita pentru \(x_1\). Din 0,50 m, prima comandă rămâne −0,25 m. Din 0,25 m, optimul este aproximativ −0,167 m, deci rămân aproximativ 0,083 m. La pasul următor recalculezi iar. Fiecare plan ajunge la zero în doi pași, dar rularea în buclă închisă reduce în acest caz abaterea la o treime pe iterație, fără s-o facă exact zero în timp finit.</p>
<h3>Când dovada încetează să se aplice</h3>
<p>În modelul nominal, poți deplasa mereu secvența veche cu un loc și adăuga comanda zero la capăt. Aceasta este fezabilitatea recursivă. Dacă după prima comandă din 0,50 m apare o deplasare neprevăzută de +0,30 m, poziția măsurată devine 0,55 m. Comanda veche rămasă, urmată de zero, ar ajunge la 0,30 m, iar nici două comenzi maxime în sens invers n-ar atinge reperul. Problema este limita orizontului combinată cu starea măsurată, indiferent cât de rapid rulează solverul.</p>
<p>Pentru un lift real, înlocuiește acest model de deplasare instantanee cu cel puțin poziție și viteză. Un lift poate ajunge cu poziția în intervalul dorit și cu suficientă viteză ca să-l părăsească imediat. Jurnalul experimentului trebuie să păstreze starea măsurată, starea terminală prezisă, statusul, vechimea estimării și acțiunea executată. Un plan infezabil, un timeout și un rezultat întârziat sunt trei evenimente diferite.</p>
<p><strong>Exersează.</strong> Care este regiunea fezabilă dacă ai trei pași și aceeași limită de 0,25 m? Din 0,30 m, care sunt cele două comenzi optime și cât rămâne de parcurs după prima comandă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=mpc-terminal&amp;team=1">Variază perturbarea în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-233">Dedu de ce costul poate scădea la fiecare replanificare</a> · <a href="https://underactuated.mit.edu/trajopt.html">MIT Underactuated Robotics, optimizare de traiectorie și MPC</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999688, 233, $atlas_text$8c5bffe957a24316c27debd98b37550a$atlas_text$, $atlas_text$f294fe2b2e40b4b0a2be4183f4ff5ef7$atlas_text$, 1, $atlas_text$<p><strong>Verificare.</strong>$atlas_text$, $atlas_text$<h3>Când costul optim din MPC devine o funcție Lyapunov</h3>
<p>În timp continuu comparăm variația unei funcții de-a lungul unei traiectorii prin \(\dot V\). În timp discret, vedem starea doar după fiecare pas și comparăm \(V(x_{k+1})-V(x_k)\). Dacă valoarea scade strict la fiecare pas în afara echilibrului, avem o proprietate a dinamicii în buclă închisă. Întrebarea în MPC este de unde găsim o astfel de funcție, când comanda vine dintr-o optimizare nouă la fiecare pas.</p>
<p>Luăm drept candidat \(V_N(x)\), costul minim al unui plan cu <em>N</em> pași care pleacă din starea <em>x</em>. Costul planului adună \(\ell(x_i,u_i)\), penalizarea stării și a comenzii curente, și \(V_f(x_N)\), costul ultimei stări. Cele două funcții au roluri diferite: \(V_N\) vine din optimizarea întregului plan, iar \(V_f\) este un termen ales în proiectare.</p>
<p>Presupunem dinamică nominală exactă, limite și costuri fixe, o soluție optimă fezabilă și o regiune terminală în care există o lege locală \(\kappa_f\). Aceasta păstrează starea în acea regiune, respectă limitele și reduce costul terminal cu cel puțin penalizarea unui pas. Dacă <em>z</em> este o stare terminală și \(f(z,\kappa_f(z))\) este starea obținută prin legea locală, condiția este:</p>
\[
V_f(f(z,\kappa_f(z)))-V_f(z)\le -\ell(z,\kappa_f(z)).
\]
<p>Aplicăm prima comandă din planul optim. Pornind din starea următoare, restul planului vechi rămâne fezabil în modelul nominal. Adăugăm la capăt încă o comandă dată de legea terminală. Scădem costul planului vechi din cel al candidatului nou. Pașii comuni se anulează. Dispare costul primului pas, iar singurii termeni noi sunt penalizarea pasului terminal și variația costului terminal. Împreună sunt cel mult zero prin condiția de mai sus. Optimizarea din noua stare poate doar îmbunătăți candidatul, deci:</p>
\[
V_N(x_{k+1})-V_N(x_k)\le -\ell(x_k,u_k).
\]
<p>În consecință, dacă \(\ell(x,u)\) penalizează strict abaterea stării și \(V_N\) este mărginit inferior, suma penalizărilor de stare pe traiectorie este mărginită. În exemplul pătratic, \(\sum_k x_k^2\) este finit, așa că \(x_k\) tinde la zero. Stabilitatea în sens Lyapunov cere și ca pornirea aproape de zero să dea un cost inițial suficient de mic. În laborator, în vecinătatea originii, calculul dă exact \(V_2(x)=5x^2/3\), iar costul scade și domină \(x^2\). Aceste două margini asigură stabilitatea locală.</p>
<h3>Două condiții terminale, cu calcule</h3>
<p>În laborator cerem \(x_N=0\) și adăugăm comanda zero la capăt. Costul terminal și costul pasului adăugat sunt zero. Din 0,50 m, singurul plan este (−0,25; −0,25) m, cu costul 0,4375. După prima comandă, candidatul (−0,25; 0) m costă 0,125. Diferența, 0,3125, este penalizarea primului pas eliminat. Reoptimizarea scade costul și mai mult, la \(5(0{,}25)^2/3\approx0{,}10417\).</p>
<p>Putem permite și un întreg interval terminal. În același model, alege \(|z|\le 0{,}50\), \(\kappa_f(z)=-z/2\) și \(V_f(z)=2z^2\). Comanda respectă limita de 0,25 m, iar următoarea stare, \(z/2\), rămâne în interval. Rezultă \(V_f(z/2)-V_f(z)=-1{,}5z^2\), în timp ce penalizarea pasului este \(\ell(z,-z/2)=1{,}25z^2\). Scăderea cerută este dovedită pe întregul interval terminal. Alegerea permite ca planul să ajungă într-o zonă din care o altă lege știe deja să continue. Laboratorul implementează cazul cu sosire exactă, pentru care optimul se calculează de mână.</p>
<p>Dacă o perturbație schimbă starea de la care începe pasul următor, candidatul deplasat poate să nu mai respecte limitele. O penalizare terminală mare, singură, nu justifică inegalitatea. Verificarea cere atât existența unui candidat admis, cât și o comparație a costurilor. Graficul din laborator arată costul doar până la ultimul calcul fezabil.</p>
<p><strong>Exersează.</strong> Dacă alegi cost terminal \(V_f(z)=z^2\) și păstrezi legea \(\kappa_f(z)=-z/2\), mai obții scăderea cerută? Ce coeficient minim trebuie pus înainte de \(z^2\) ca inegalitatea să fie adevărată?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999559">Urmărește exemplul MPC de unde provine planul</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=mpc-terminal">Compară costul nominal și costul după perturbare</a> · <a href="https://underactuated.mit.edu/trajopt.html">MIT Underactuated Robotics, MPC și funcții Lyapunov</a></p>
<p><strong>Verificare.</strong>$atlas_text$, $atlas_text$<h3>Când costul optim din MPC devine o funcție Lyapunov</h3>
<p>În timp continuu comparăm variația unei funcții de-a lungul unei traiectorii prin \(\dot V\). În timp discret, vedem starea doar după fiecare pas și comparăm \(V(x_{k+1})-V(x_k)\). Dacă valoarea scade strict la fiecare pas în afara echilibrului, avem o proprietate a dinamicii în buclă închisă. Întrebarea în MPC este de unde găsim o astfel de funcție, când comanda vine dintr-o optimizare nouă la fiecare pas.</p>
<p>Luăm drept candidat \(V_N(x)\), costul minim al unui plan cu <em>N</em> pași care pleacă din starea <em>x</em>. Costul planului adună \(\ell(x_i,u_i)\), penalizarea stării și a comenzii curente, și \(V_f(x_N)\), costul ultimei stări. Cele două funcții au roluri diferite: \(V_N\) vine din optimizarea întregului plan, iar \(V_f\) este un termen ales în proiectare.</p>
<p>Presupunem dinamică nominală exactă, limite și costuri fixe, o soluție optimă fezabilă și o regiune terminală în care există o lege locală \(\kappa_f\). Aceasta păstrează starea în acea regiune, respectă limitele și reduce costul terminal cu cel puțin penalizarea unui pas. Dacă <em>z</em> este o stare terminală și \(f(z,\kappa_f(z))\) este starea obținută prin legea locală, condiția este:</p>
\[
V_f(f(z,\kappa_f(z)))-V_f(z)\le -\ell(z,\kappa_f(z)).
\]
<p>Aplicăm prima comandă din planul optim. Pornind din starea următoare, restul planului vechi rămâne fezabil în modelul nominal. Adăugăm la capăt încă o comandă dată de legea terminală. Scădem costul planului vechi din cel al candidatului nou. Pașii comuni se anulează. Dispare costul primului pas, iar singurii termeni noi sunt penalizarea pasului terminal și variația costului terminal. Împreună sunt cel mult zero prin condiția de mai sus. Optimizarea din noua stare poate doar îmbunătăți candidatul, deci:</p>
\[
V_N(x_{k+1})-V_N(x_k)\le -\ell(x_k,u_k).
\]
<p>În consecință, dacă \(\ell(x,u)\) penalizează strict abaterea stării și \(V_N\) este mărginit inferior, suma penalizărilor de stare pe traiectorie este mărginită. În exemplul pătratic, \(\sum_k x_k^2\) este finit, așa că \(x_k\) tinde la zero. Stabilitatea în sens Lyapunov cere și ca pornirea aproape de zero să dea un cost inițial suficient de mic. În laborator, în vecinătatea originii, calculul dă exact \(V_2(x)=5x^2/3\), iar costul scade și domină \(x^2\). Aceste două margini asigură stabilitatea locală.</p>
<h3>Două condiții terminale, cu calcule</h3>
<p>În laborator cerem \(x_N=0\) și adăugăm comanda zero la capăt. Costul terminal și costul pasului adăugat sunt zero. Din 0,50 m, singurul plan este (−0,25; −0,25) m, cu costul 0,4375. După prima comandă, candidatul (−0,25; 0) m costă 0,125. Diferența, 0,3125, este penalizarea primului pas eliminat. Reoptimizarea scade costul și mai mult, la \(5(0{,}25)^2/3\approx0{,}10417\).</p>
<p>Putem permite și un întreg interval terminal. În același model, alege \(|z|\le 0{,}50\), \(\kappa_f(z)=-z/2\) și \(V_f(z)=2z^2\). Comanda respectă limita de 0,25 m, iar următoarea stare, \(z/2\), rămâne în interval. Rezultă \(V_f(z/2)-V_f(z)=-1{,}5z^2\), în timp ce penalizarea pasului este \(\ell(z,-z/2)=1{,}25z^2\). Scăderea cerută este dovedită pe întregul interval terminal. Alegerea permite ca planul să ajungă într-o zonă din care o altă lege știe deja să continue. Laboratorul implementează cazul cu sosire exactă, pentru care optimul se calculează de mână.</p>
<p>Dacă o perturbație schimbă starea de la care începe pasul următor, candidatul deplasat poate să nu mai respecte limitele. O penalizare terminală mare, singură, nu justifică inegalitatea. Verificarea cere atât existența unui candidat admis, cât și o comparație a costurilor. Graficul din laborator arată costul doar până la ultimul calcul fezabil.</p>
<p><strong>Exersează.</strong> Dacă alegi cost terminal \(V_f(z)=z^2\) și păstrezi legea \(\kappa_f(z)=-z/2\), mai obții scăderea cerută? Ce coeficient minim trebuie pus înainte de \(z^2\) ca inegalitatea să fie adevărată?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-105">Urmărește exemplul MPC de unde provine planul</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=mpc-terminal&amp;team=1">Compară costul nominal și costul după perturbare</a> · <a href="https://underactuated.mit.edu/trajopt.html">MIT Underactuated Robotics, MPC și funcții Lyapunov</a></p>
<p><strong>Verificare.</strong>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_mpc_terminal_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_mpc_terminal_patches where public_id=item.public_id order by ordinal loop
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

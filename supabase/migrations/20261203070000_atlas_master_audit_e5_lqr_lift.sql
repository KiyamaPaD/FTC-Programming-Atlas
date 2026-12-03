-- Control audit: matrix LQR and constrained lift braking.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_lqr_lift_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_lqr_lift_patches values
  (999558, 104, $atlas_text$0eb3bc320a3e289a69be62ee17f7bf6f$atlas_text$, $atlas_text$fefb23639aff40e1885b4b5984d10dbe$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>Două stări. De ce liftul trebuie să știe și viteza</h2>
<p>Imaginează-ți două lifturi aflate la aceeași înălțime, puțin sub reper. Unul urcă repede, celălalt tocmai a început să coboare. Distanța rămasă e aceeași. Primul poate avea nevoie de frânare, iar al doilea de accelerație în sus. Dacă regulatorul primește și viteza, poate deosebi cele două situații chiar din prima măsurătoare.</p>
<p>Luăm un model continuu idealizat. Poziția relativă la reper este <em>p</em>, în metri, viteza este <em>v</em>, în m/s, iar <em>u</em>, în m/s², este accelerația netă pe care presupunem că actuatorul o poate urmări. Pe liftul real, curentul produce cuplu, transmisia îl transformă în forță, iar gravitația și frecarea modifică accelerația. În model presupunem că aceste efecte au fost compensate suficient în jurul punctului de lucru. Comanda <em>u</em> ar avea nevoie de o conversie prin modelul actuatorului înainte să devină tensiune sau duty cycle.</p>
<p>Scriem întâi că viteza schimbă poziția și accelerația schimbă viteza. Cu starea \(x=(p,v)^\mathsf{T}\), aceleași două propoziții devin:</p>
\[
\dot x=Ax+Bu,\qquad
A=\begin{bmatrix}0&1\\0&0\end{bmatrix},\qquad
B=\begin{bmatrix}0\\1\end{bmatrix}.
\]
<p>Vrem să ajungem la \(p=v=0\). Dacă penalizăm \(q_p p^2+q_v v^2+r u^2\) la fiecare moment, integrala acestor penalizări măsoară costul total. Ponderile pozitive convertesc mărimi cu unități diferite în scoruri comparabile. Folosim valorile numerice ale poziției în m, vitezei în m/s și accelerației în m/s². Schimbarea unităților cere și schimbarea ponderilor. Un <em>r</em> mai mare scumpește accelerația, iar un <em>q</em> mai mare scumpește abaterea asociată.</p>
<h3>Din costul viitor la comanda instantanee</h3>
<p>Numim \(V(x)\) costul minim rămas de la starea <em>x</em>. Pe un interval scurt, costul total este costul plătit în acel interval plus costul rămas din starea în care ajungem. Împărțind diferența la durata intervalului și trecând la limită, obținem condiția ca penalizarea instantanee plus variația lui <em>V</em> de-a lungul mișcării să aibă minimul zero.</p>
<p>Căutăm \(V(x)=x^\mathsf{T} P x\), cu <em>P</em> simetrică. Ideea vine din forma pătratică a costului și din dinamica liniară. De exemplu, dublarea stării și a tuturor comenzilor înmulțește costul cu patru. Regula lanțului dă \(\dot V=2x^\mathsf{T}P(Ax+Bu)\). În expresia de minimizat, singurii termeni care depind de <em>u</em> sunt \(ru^2+2x^\mathsf{T}PBu\). Derivata după <em>u</em> este \(2ru+2B^\mathsf{T}Px\), așa că:</p>
\[
u=-Kx,\qquad K=r^{-1}B^\mathsf{T}P.
\]
<p>Cu \(r>0\), expresia este strict convexă în <em>u</em>. Înlocuind comanda de minim în condiția de cost, egalitatea trebuie să fie adevărată pentru orice stare. Matricea formei pătratice trebuie deci să fie zero. Cu <em>Q</em> diagonala ponderilor poziției și vitezei, obținem ecuația Riccati continuă:</p>
\[
A^\mathsf{T}P+PA-PBr^{-1}B^\mathsf{T}P+Q=0.
\]
<p>Pentru modelul nostru, \(B^\mathsf{T}P\) extrage ultimul rând din <em>P</em>. Scriem \(K=(k_p,k_v)\). Elementul stânga sus din ecuație dă \(q_p-rk_p^2=0\). Elementul dreapta jos dă \(2rk_p+q_v-rk_v^2=0\). Alegem soluția stabilizatoare cu ambele câștiguri pozitive:</p>
\[
k_p=\sqrt{q_p/r},\qquad k_v=\sqrt{2k_p+q_v/r}.
\]
<p>Cu ponderile 1, 1 și 100 obținem \(k_p=0{,}1\,\mathrm{s}^{-2}\) și \(k_v=\sqrt{0{,}21}\,\mathrm{s}^{-1}\). Ecuația mișcării în buclă închisă este \(\ddot p+k_v\dot p+k_p p=0\). Suma polilor este negativă și produsul este pozitiv. Pentru rădăcini reale ambele sunt negative, iar pentru rădăcini complexe conjugate partea reală comună este negativă. Cu aceleași câștiguri, un PD pe poziție, la referință constantă și cu viteza disponibilă, cere exact aceeași accelerație. LQR oferă aici o metodă de calcul al câștigurilor dintr-un cost ales.</p>
<p>În cazul general cu mai multe comenzi, <em>r</em> devine matricea pozitiv definită <em>R</em> și \(K=R^{-1}B^\mathsf{T}P\). O condiție standard pentru soluția stabilizatoare la orizont infinit este stabilizabilitatea perechii \((A,B)\) și detectabilitatea perechii \((Q^{1/2},A)\): modurile instabile trebuie să poată fi influențate de intrare și văzute prin stările penalizate. Pentru proiectare în timp discret se folosesc modelul discret și ecuația Riccati discretă din exemplul scalar de mai sus. Eșantionarea câștigului continuu este o alegere distinctă, care cere să verifici din nou polii modelului eșantionat.</p>
<p><strong>Exersează.</strong> Calculează comanda pentru două lifturi la \(p=-0{,}37\,\mathrm m\), unul cu \(v=0{,}8\,\mathrm{m/s}\) și altul cu viteza opusă. Apoi dublează toate cele trei ponderi și verifică dacă se schimbă vreun câștig.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=lift-braking">Încearcă aceleași câștiguri lângă limita liftului</a> · <a href="https://ftcprogrammingatlas.com/node/999561">Compară cu o planificare constrânsă</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>Două stări. De ce liftul trebuie să știe și viteza</h2>
<p>Imaginează-ți două lifturi aflate la aceeași înălțime, puțin sub reper. Unul urcă repede, celălalt tocmai a început să coboare. Distanța rămasă e aceeași. Primul poate avea nevoie de frânare, iar al doilea de accelerație în sus. Dacă regulatorul primește și viteza, poate deosebi cele două situații chiar din prima măsurătoare.</p>
<p>Luăm un model continuu idealizat. Poziția relativă la reper este <em>p</em>, în metri, viteza este <em>v</em>, în m/s, iar <em>u</em>, în m/s², este accelerația netă pe care presupunem că actuatorul o poate urmări. Pe liftul real, curentul produce cuplu, transmisia îl transformă în forță, iar gravitația și frecarea modifică accelerația. În model presupunem că aceste efecte au fost compensate suficient în jurul punctului de lucru. Comanda <em>u</em> ar avea nevoie de o conversie prin modelul actuatorului înainte să devină tensiune sau duty cycle.</p>
<p>Scriem întâi că viteza schimbă poziția și accelerația schimbă viteza. Cu starea \(x=(p,v)^\mathsf{T}\), aceleași două propoziții devin:</p>
\[
\dot x=Ax+Bu,\qquad
A=\begin{bmatrix}0&1\\0&0\end{bmatrix},\qquad
B=\begin{bmatrix}0\\1\end{bmatrix}.
\]
<p>Vrem să ajungem la \(p=v=0\). Dacă penalizăm \(q_p p^2+q_v v^2+r u^2\) la fiecare moment, integrala acestor penalizări măsoară costul total. Ponderile pozitive convertesc mărimi cu unități diferite în scoruri comparabile. Folosim valorile numerice ale poziției în m, vitezei în m/s și accelerației în m/s². Schimbarea unităților cere și schimbarea ponderilor. Un <em>r</em> mai mare scumpește accelerația, iar un <em>q</em> mai mare scumpește abaterea asociată.</p>
<h3>Din costul viitor la comanda instantanee</h3>
<p>Numim \(V(x)\) costul minim rămas de la starea <em>x</em>. Pe un interval scurt, costul total este costul plătit în acel interval plus costul rămas din starea în care ajungem. Împărțind diferența la durata intervalului și trecând la limită, obținem condiția ca penalizarea instantanee plus variația lui <em>V</em> de-a lungul mișcării să aibă minimul zero.</p>
<p>Căutăm \(V(x)=x^\mathsf{T} P x\), cu <em>P</em> simetrică. Ideea vine din forma pătratică a costului și din dinamica liniară. De exemplu, dublarea stării și a tuturor comenzilor înmulțește costul cu patru. Regula lanțului dă \(\dot V=2x^\mathsf{T}P(Ax+Bu)\). În expresia de minimizat, singurii termeni care depind de <em>u</em> sunt \(ru^2+2x^\mathsf{T}PBu\). Derivata după <em>u</em> este \(2ru+2B^\mathsf{T}Px\), așa că:</p>
\[
u=-Kx,\qquad K=r^{-1}B^\mathsf{T}P.
\]
<p>Cu \(r>0\), expresia este strict convexă în <em>u</em>. Înlocuind comanda de minim în condiția de cost, egalitatea trebuie să fie adevărată pentru orice stare. Matricea formei pătratice trebuie deci să fie zero. Cu <em>Q</em> diagonala ponderilor poziției și vitezei, obținem ecuația Riccati continuă:</p>
\[
A^\mathsf{T}P+PA-PBr^{-1}B^\mathsf{T}P+Q=0.
\]
<p>Pentru modelul nostru, \(B^\mathsf{T}P\) extrage ultimul rând din <em>P</em>. Scriem \(K=(k_p,k_v)\). Elementul stânga sus din ecuație dă \(q_p-rk_p^2=0\). Elementul dreapta jos dă \(2rk_p+q_v-rk_v^2=0\). Alegem soluția stabilizatoare cu ambele câștiguri pozitive:</p>
\[
k_p=\sqrt{q_p/r},\qquad k_v=\sqrt{2k_p+q_v/r}.
\]
<p>Cu ponderile 1, 1 și 100 obținem \(k_p=0{,}1\,\mathrm{s}^{-2}\) și \(k_v=\sqrt{0{,}21}\,\mathrm{s}^{-1}\). Ecuația mișcării în buclă închisă este \(\ddot p+k_v\dot p+k_p p=0\). Suma polilor este negativă și produsul este pozitiv. Pentru rădăcini reale ambele sunt negative, iar pentru rădăcini complexe conjugate partea reală comună este negativă. Cu aceleași câștiguri, un PD pe poziție, la referință constantă și cu viteza disponibilă, cere exact aceeași accelerație. LQR oferă aici o metodă de calcul al câștigurilor dintr-un cost ales.</p>
<p>În cazul general cu mai multe comenzi, <em>r</em> devine matricea pozitiv definită <em>R</em> și \(K=R^{-1}B^\mathsf{T}P\). O condiție standard pentru soluția stabilizatoare la orizont infinit este stabilizabilitatea perechii \((A,B)\) și detectabilitatea perechii \((Q^{1/2},A)\): modurile instabile trebuie să poată fi influențate de intrare și văzute prin stările penalizate. Pentru proiectare în timp discret se folosesc modelul discret și ecuația Riccati discretă din exemplul scalar de mai sus. Eșantionarea câștigului continuu este o alegere distinctă, care cere să verifici din nou polii modelului eșantionat.</p>
<p><strong>Exersează.</strong> Calculează comanda pentru două lifturi la \(p=-0{,}37\,\mathrm m\), unul cu \(v=0{,}8\,\mathrm{m/s}\) și altul cu viteza opusă. Apoi dublează toate cele trei ponderi și verifică dacă se schimbă vreun câștig.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=lift-braking&amp;team=1">Încearcă aceleași câștiguri lângă limita liftului</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-107">Compară cu o planificare constrânsă</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999561, 107, $atlas_text$cc41e4f83bfdc48ac3c4ac3b32970516$atlas_text$, $atlas_text$cc41e4f83bfdc48ac3c4ac3b32970516$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>Același lift, două decizii înaintea unei limite</h2>
<p>Un lift care încă urcă se poate afla la câțiva centimetri de un obstacol chiar în momentul în care începi să frânezi. Pentru comparație alegem aceeași stare inițială, același model și aceeași limită de accelerație pentru cele două metode. Ne interesează cât de departe ajunge mecanismul în următoarea secundă și dacă îl putem opri înaintea obstacolului.</p>
<p>Poziția <em>p</em> este măsurată în metri față de obstacolul de la zero. Începem la −0,37 m cu viteza +0,80 m/s. Comanda <em>u</em> este accelerația netă, cu modul de cel mult 1 m/s². O actualizăm la fiecare <em>h</em> = 0,50 s. În interiorul pasului accelerația este constantă, așa că viteza se schimbă liniar, iar deplasarea este integrala ei. Dacă indicele <em>k</em> numerotează pasul, relațiile sunt:</p>
\[
v_{k+1}=v_k+h u_k,\qquad
p_{k+1}=p_k+h v_k+\tfrac12 h^2u_k.
\]
<h3>Feedback din poziție și viteză</h3>
<p>Folosim câștigurile continue din lecția LQR, \(k_p=0{,}1\) și \(k_v=\sqrt{0{,}21}\), în unitățile modelului. Evaluăm comanda la începutul fiecărui pas și o limităm la intervalul admis. La referință fixă, un PD cu aceiași coeficienți și acces la aceeași viteză produce exact aceeași curbă. Înlocuind valorile inițiale, \(u_0=-0{,}1(-0{,}37)-\sqrt{0{,}21}\cdot 0{,}80\approx-0{,}330\,\mathrm{m/s^2}\). După o jumătate de secundă, liftul a ajuns la aproximativ −0,011 m și încă urcă cu 0,635 m/s. Al doilea pas se termină la aproximativ +0,270 m. Limita accelerației a fost respectată la ambele comenzi, iar obstacolul a fost depășit.</p>
<p>Acesta este rezultatul câștigurilor și al perioadei alese. Un PD cu referință profilată și o decizie de frânare mai devreme poate îndeplini cerința. Profilarea, câștigurile și supravegherea limitei sunt părți distincte ale proiectării.</p>
<h3>Alege două comenzi înainte de prima mișcare</h3>
<p>Planificatorul caută accelerațiile \(u_0\) și \(u_1\). Cerem poziție de cel mult −0,01 m după fiecare pas și viteză zero la finalul celor două intervale. Marja de 1 cm este doar o valoare didactică. Relația pentru viteza finală impune \(u_0+u_1=-1{,}60\). Cum fiecare accelerație are modul de cel mult 1, rezultă \(-1\le u_0\le -0{,}60\).</p>
<p>Înlocuim relația dintre cele două comenzi în formula poziției finale. La început aveam −0,37 m, iar la mersul liber timp de o secundă am adăuga 0,80 m. Contribuția primei accelerații apare în ambele deplasări, a doua doar în ultima:</p>
\[
p_2=0{,}43+0{,}375u_0+0{,}125u_1
    =0{,}23+0{,}25u_0.
\]
<p>Condiția \(p_2\le-0{,}01\) cere \(u_0\le-0{,}96\). Verificăm și poziția după primul pas, \(p_1=0{,}03+0{,}125u_0\), care respectă marja pe tot intervalul rămas. Dintre soluții minimizăm \(u_0^2+u_1^2\), o penalizare a efortului. Fără limita de poziție minimul ar împărți frânarea egal, la −0,80 pe interval. Cea mai apropiată valoare admisă este −0,96, deci a doua comandă este −0,64.</p>
<table><thead><tr><th>Plan cu limite</th><th>p (m)</th><th>v (m/s)</th></tr></thead><tbody>
<tr><td>La pornire</td><td>−0,37</td><td>+0,80</td></tr>
<tr><td>După 0,50 s</td><td>−0,09</td><td>+0,32</td></tr>
<tr><td>După 1,00 s</td><td>−0,01</td><td>0</td></tr>
</tbody></table>
<p>Viteza rămâne nenegativă până la oprire, așa că în acest exemplu maximul poziției pe fiecare interval chiar se află la capătul lui. În modele cu inversarea sensului, verifică și punctele interioare cu viteză zero. Într-un MPC aplici prima comandă, măsori din nou și reoptimizezi cu orizontul deplasat. Graficul afișează planul inițial de două comenzi. Pe robot, eroarea de estimare, accelerația disponibilă și întârzierile schimbă poziția de oprire. Marja trebuie fundamentată pe măsurători, iar cazul infezabil cere o politică explicită a mecanismului.</p>
<p><strong>Exersează.</strong> Pornește de la −0,35 m. Cât de aproape ajungi de obstacol dacă frânezi la maxim cât permite acel profil în doi pași, cu oprire exact la final? Verifică apoi cu laboratorul dacă se poate păstra și marja de un centimetru. Pentru comparația pe banc, înregistrează poziția maximă, viteza la frânare și comanda executată, cu aceeași stare inițială și aceeași sarcină.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=lift-braking">Simulează cele două frânări</a> · <a href="https://ftcprogrammingatlas.com/node/999558">Dedu câștigurile LQR folosite aici</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>Același lift, două decizii înaintea unei limite</h2>
<p>Un lift care încă urcă se poate afla la câțiva centimetri de un obstacol chiar în momentul în care începi să frânezi. Pentru comparație alegem aceeași stare inițială, același model și aceeași limită de accelerație pentru cele două metode. Ne interesează cât de departe ajunge mecanismul în următoarea secundă și dacă îl putem opri înaintea obstacolului.</p>
<p>Poziția <em>p</em> este măsurată în metri față de obstacolul de la zero. Începem la −0,37 m cu viteza +0,80 m/s. Comanda <em>u</em> este accelerația netă, cu modul de cel mult 1 m/s². O actualizăm la fiecare <em>h</em> = 0,50 s. În interiorul pasului accelerația este constantă, așa că viteza se schimbă liniar, iar deplasarea este integrala ei. Dacă indicele <em>k</em> numerotează pasul, relațiile sunt:</p>
\[
v_{k+1}=v_k+h u_k,\qquad
p_{k+1}=p_k+h v_k+\tfrac12 h^2u_k.
\]
<h3>Feedback din poziție și viteză</h3>
<p>Folosim câștigurile continue din lecția LQR, \(k_p=0{,}1\) și \(k_v=\sqrt{0{,}21}\), în unitățile modelului. Evaluăm comanda la începutul fiecărui pas și o limităm la intervalul admis. La referință fixă, un PD cu aceiași coeficienți și acces la aceeași viteză produce exact aceeași curbă. Înlocuind valorile inițiale, \(u_0=-0{,}1(-0{,}37)-\sqrt{0{,}21}\cdot 0{,}80\approx-0{,}330\,\mathrm{m/s^2}\). După o jumătate de secundă, liftul a ajuns la aproximativ −0,011 m și încă urcă cu 0,635 m/s. Al doilea pas se termină la aproximativ +0,270 m. Limita accelerației a fost respectată la ambele comenzi, iar obstacolul a fost depășit.</p>
<p>Acesta este rezultatul câștigurilor și al perioadei alese. Un PD cu referință profilată și o decizie de frânare mai devreme poate îndeplini cerința. Profilarea, câștigurile și supravegherea limitei sunt părți distincte ale proiectării.</p>
<h3>Alege două comenzi înainte de prima mișcare</h3>
<p>Planificatorul caută accelerațiile \(u_0\) și \(u_1\). Cerem poziție de cel mult −0,01 m după fiecare pas și viteză zero la finalul celor două intervale. Marja de 1 cm este doar o valoare didactică. Relația pentru viteza finală impune \(u_0+u_1=-1{,}60\). Cum fiecare accelerație are modul de cel mult 1, rezultă \(-1\le u_0\le -0{,}60\).</p>
<p>Înlocuim relația dintre cele două comenzi în formula poziției finale. La început aveam −0,37 m, iar la mersul liber timp de o secundă am adăuga 0,80 m. Contribuția primei accelerații apare în ambele deplasări, a doua doar în ultima:</p>
\[
p_2=0{,}43+0{,}375u_0+0{,}125u_1
    =0{,}23+0{,}25u_0.
\]
<p>Condiția \(p_2\le-0{,}01\) cere \(u_0\le-0{,}96\). Verificăm și poziția după primul pas, \(p_1=0{,}03+0{,}125u_0\), care respectă marja pe tot intervalul rămas. Dintre soluții minimizăm \(u_0^2+u_1^2\), o penalizare a efortului. Fără limita de poziție minimul ar împărți frânarea egal, la −0,80 pe interval. Cea mai apropiată valoare admisă este −0,96, deci a doua comandă este −0,64.</p>
<table><thead><tr><th>Plan cu limite</th><th>p (m)</th><th>v (m/s)</th></tr></thead><tbody>
<tr><td>La pornire</td><td>−0,37</td><td>+0,80</td></tr>
<tr><td>După 0,50 s</td><td>−0,09</td><td>+0,32</td></tr>
<tr><td>După 1,00 s</td><td>−0,01</td><td>0</td></tr>
</tbody></table>
<p>Viteza rămâne nenegativă până la oprire, așa că în acest exemplu maximul poziției pe fiecare interval chiar se află la capătul lui. În modele cu inversarea sensului, verifică și punctele interioare cu viteză zero. Într-un MPC aplici prima comandă, măsori din nou și reoptimizezi cu orizontul deplasat. Graficul afișează planul inițial de două comenzi. Pe robot, eroarea de estimare, accelerația disponibilă și întârzierile schimbă poziția de oprire. Marja trebuie fundamentată pe măsurători, iar cazul infezabil cere o politică explicită a mecanismului.</p>
<p><strong>Exersează.</strong> Pornește de la −0,35 m. Cât de aproape ajungi de obstacol dacă frânezi la maxim cât permite acel profil în doi pași, cu oprire exact la final? Verifică apoi cu laboratorul dacă se poate păstra și marja de un centimetru. Pentru comparația pe banc, înregistrează poziția maximă, viteza la frânare și comanda executată, cu aceeași stare inițială și aceeași sarcină.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=lift-braking&amp;team=1">Simulează cele două frânări</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-104">Dedu câștigurile LQR folosite aici</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_lqr_lift_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_lqr_lift_patches where public_id=item.public_id order by ordinal loop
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

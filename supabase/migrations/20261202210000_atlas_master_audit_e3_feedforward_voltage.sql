-- Master audit E3/03. Connect the motor model to a measured bus and a limited actuator.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_feedforward_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_feedforward_patches values
  (999486, 30, $atlas_text$53fc09d4c220d6d17c54599fb6dfb3de$atlas_text$, $atlas_text$c64b12793d9ef5d4b1fc379350150e74$atlas_text$, 1, $atlas_text$<h3>3. Exemplu numeric: de la țintă la volți și apoi la power</h3>$atlas_text$, $atlas_text$<h4>Elimină curentul ca să vezi de unde vin coeficienții</h4>
<p>Operatorul poate comanda motorului o tensiune, iar profilul de mișcare îi cere o viteză și o accelerație. Între cele două stă curentul. El produce cuplu, iar cuplul trebuie să accelereze inerția și să învingă frecarea. Putem porni de la cuplul necesar, calcula curentul care îl produce și abia apoi afla câți volți trebuie să cerem.</p>
<p>Lucrăm pe același ax, cu viteza \(\omega\) în rad/s și accelerația \(\alpha\) în rad/s². Notăm cu \(J\) inerția echivalentă în kg·m², cu \(b\) coeficientul frecării vâscoase, în N·m per rad/s, și cu \(\tau_c\) mărimea frecării Coulomb, în N·m. Aceasta din urmă se opune mișcării în modelul idealizat. Pentru axul în mișcare, cuplul motorului \(k_t I\) trebuie să acopere toate cele trei contribuții.</p>
\[
k_t I=J\alpha+b\omega+\tau_c\operatorname{sgn}(\omega)
\]
<p>Constanta \(k_t\) este cuplul per amper. Împărțim cuplul necesar la ea și obținem curentul \(I\). Pe partea electrică, rezistența \(R\) în ohmi cere \(RI\) volți, iar rotația produce tensiunea contra-electromotoare \(k_e\omega\), unde \(k_e\) este în V per rad/s. Când termenul inductiv \(L\,\mathrm{d}I/\mathrm{d}t\) este mic pe scara de timp analizată, substituim curentul în \(U\approx RI+k_e\omega\).</p>
\[
\begin{aligned}
U&=\underbrace{\frac{R\tau_c}{k_t}}_{k_S}\operatorname{sgn}(\omega)
  +\underbrace{\left(\frac{Rb}{k_t}+k_e\right)}_{k_V}\omega\\
 &\phantom{{}=}+\underbrace{\frac{RJ}{k_t}}_{k_A}\alpha \quad\text{în modelul redus}
\end{aligned}
\]
<p>Acum poți citi fiecare termen. \(k_A\) crește cu inerția la aceiași parametri electrici. \(k_V\) combină tensiunea pierdută pentru cuplul de frecare vâscoasă și tensiunea contra-electromotoare. \(k_S\) din deducere provine din frecarea Coulomb. Într-un fit experimental, interceptul poate absorbi și alte efecte, de exemplu pierderi de comandă sau abateri ale modelului. La repaus, frecarea statică poate echilibra un interval de cupluri. Semnul accelerației de referință din exemplul Java este o alegere de pornire pentru modelul redus.</p>
<p><strong>Calcul ipotetic.</strong> Cu \(R=0{,}5\,\Omega\), \(k_t=0{,}1\,\mathrm{N\,m/A}\), \(J=0{,}002\,\mathrm{kg\,m^2}\), \(b=0{,}002\) N·m per rad/s, \(k_e=0{,}10\) V per rad/s și \(\tau_c=0{,}04\,\mathrm{N\,m}\), obții \(k_S=0{,}20\) V, \(k_V=0{,}110\) V per rad/s și \(k_A=0{,}010\) V per rad/s². La 100 rad/s cu 50 rad/s², cuplul este \(0{,}10+0{,}20+0{,}04=0{,}34\) N·m. Asta înseamnă 3,4 A, apoi \(0{,}5\cdot3{,}4+10=11{,}70\) V. Aceeași sumă apare din \(0{,}20+11+0{,}50\).</p>
<p><strong>Verifică.</strong> Ce tensiune prezici dacă dublezi inerția și păstrezi viteza și accelerația? Ce coeficient și ce tensiune se schimbă la viteză constantă?</p>
<h3>3. Exemplu numeric: de la țintă la volți și apoi la power</h3>$atlas_text$, $atlas_text$<h4>Elimină curentul ca să vezi de unde vin coeficienții</h4>
<p>Operatorul poate comanda motorului o tensiune, iar profilul de mișcare îi cere o viteză și o accelerație. Între cele două stă curentul. El produce cuplu, iar cuplul trebuie să accelereze inerția și să învingă frecarea. Putem porni de la cuplul necesar, calcula curentul care îl produce și abia apoi afla câți volți trebuie să cerem.</p>
<p>Lucrăm pe același ax, cu viteza \(\omega\) în rad/s și accelerația \(\alpha\) în rad/s². Notăm cu \(J\) inerția echivalentă în kg·m², cu \(b\) coeficientul frecării vâscoase, în N·m per rad/s, și cu \(\tau_c\) mărimea frecării Coulomb, în N·m. Aceasta din urmă se opune mișcării în modelul idealizat. Pentru axul în mișcare, cuplul motorului \(k_t I\) trebuie să acopere toate cele trei contribuții.</p>
\[
k_t I=J\alpha+b\omega+\tau_c\operatorname{sgn}(\omega)
\]
<p>Constanta \(k_t\) este cuplul per amper. Împărțim cuplul necesar la ea și obținem curentul \(I\). Pe partea electrică, rezistența \(R\) în ohmi cere \(RI\) volți, iar rotația produce tensiunea contra-electromotoare \(k_e\omega\), unde \(k_e\) este în V per rad/s. Când termenul inductiv \(L\,\mathrm{d}I/\mathrm{d}t\) este mic pe scara de timp analizată, substituim curentul în \(U\approx RI+k_e\omega\).</p>
\[
\begin{aligned}
U&=\underbrace{\frac{R\tau_c}{k_t}}_{k_S}\operatorname{sgn}(\omega)
  +\underbrace{\left(\frac{Rb}{k_t}+k_e\right)}_{k_V}\omega\\
 &\phantom{{}=}+\underbrace{\frac{RJ}{k_t}}_{k_A}\alpha \quad\text{în modelul redus}
\end{aligned}
\]
<p>Acum poți citi fiecare termen. \(k_A\) crește cu inerția la aceiași parametri electrici. \(k_V\) combină tensiunea pierdută pentru cuplul de frecare vâscoasă și tensiunea contra-electromotoare. \(k_S\) din deducere provine din frecarea Coulomb. Într-un fit experimental, interceptul poate absorbi și alte efecte, de exemplu pierderi de comandă sau abateri ale modelului. La repaus, frecarea statică poate echilibra un interval de cupluri. Semnul accelerației de referință din exemplul Java este o alegere de pornire pentru modelul redus.</p>
<p><strong>Calcul ipotetic.</strong> Cu \(R=0{,}5\,\Omega\), \(k_t=0{,}1\,\mathrm{N\,m/A}\), \(J=0{,}002\,\mathrm{kg\,m^2}\), \(b=0{,}002\) N·m per rad/s, \(k_e=0{,}10\) V per rad/s și \(\tau_c=0{,}04\,\mathrm{N\,m}\), obții \(k_S=0{,}20\) V, \(k_V=0{,}110\) V per rad/s și \(k_A=0{,}010\) V per rad/s². La 100 rad/s cu 50 rad/s², cuplul este \(0{,}10+0{,}20+0{,}04=0{,}34\) N·m. Asta înseamnă 3,4 A, apoi \(0{,}5\cdot3{,}4+10=11{,}70\) V. Aceeași sumă apare din \(0{,}20+11+0{,}50\).</p>
<p><strong>Verifică.</strong> Ce tensiune prezici dacă dublezi inerția și păstrezi viteza și accelerația? Ce coeficient și ce tensiune se schimbă la viteză constantă?</p>
<h3>3. Exemplu numeric: de la țintă la volți și apoi la power</h3>$atlas_text$),
  (999486, 30, $atlas_text$53fc09d4c220d6d17c54599fb6dfb3de$atlas_text$, $atlas_text$c64b12793d9ef5d4b1fc379350150e74$atlas_text$, 2, $atlas_text$<h3>4. Braț versus lift: de unde vine cosinusul?</h3>$atlas_text$, $atlas_text$<h4>Când compensezi feedforward-ul și când compensezi suma</h4>
<p>Să zicem că feedforward cere 6 V, iar feedback-ul a fost calibrat să adauge 1,2 V la o anumită eroare. La 12 V, aceeași corecție de feedback înseamnă 0,10 duty. Când bateria variază, poți păstra acea corecție în volți sau poți păstra fracția 0,10. Cele două alegeri produc comportamente diferite.</p>
<p>Dacă stochezi comanda în duty de referință, pornește de la tensiunea pe care o reprezintă, \(U_{\mathrm{cerut}}=u_{\mathrm{ref}}V_{\mathrm{ref}}\). Aplică apoi relația PWM idealizată \(U_{\mathrm{cerut}}=u_{\mathrm{brut}}V_{\mathrm{bus}}\) și rezolvă pentru duty.</p>
\[
u_{\mathrm{brut}}=u_{\mathrm{ref}}\frac{V_{\mathrm{ref}}}{V_{\mathrm{bus}}}
                =\frac{U_{\mathrm{cerut}}}{V_{\mathrm{bus}}}
\]
<p>Prima scriere pornește dintr-o fracție calibrată la o tensiune aleasă. A doua pornește direct din volți. Referința de 12 V este convenția de calibrare din tabel. Cum ambele expresii dau același duty, aplicarea factorului după împărțirea la bus ar compensa a doua oară. La 10 V, ar transforma eronat 0,72 în 0,864, echivalentul idealizat a 8,64 V în loc de cei 7,20 V ceruți.</p>
<table><thead><tr><th>Baterie</th><th>FF și feedback compensate</th><th>FF compensat, feedback fix la +0,10 duty</th><th>Duty total fix la 0,60</th></tr></thead><tbody>
<tr><td>10 V</td><td>0,720 → 7,20 V</td><td>0,700 → 7,00 V</td><td>0,600 → 6,00 V</td></tr>
<tr><td>12 V</td><td>0,600 → 7,20 V</td><td>0,600 → 7,20 V</td><td>0,600 → 7,20 V</td></tr>
<tr><td>14 V</td><td>0,514 → 7,20 V</td><td>0,529 → 7,40 V</td><td>0,600 → 8,40 V</td></tr>
</tbody></table>
<p>În coloana din mijloc se păstrează 6 V pentru FF. Feedback-ul devine 1,0 V la 10 V și 1,4 V la 14 V, deoarece fracția sa este fixă. Asta schimbă corecția fizică produsă de aceeași eroare. Tabelul reprezintă valori înainte de limitare. Dacă la 10 V plafonul este 0,65, cererea de 0,72 se livrează ca 0,65, adică aproximativ 6,50 V. Pentru un integrator calculat în volți, diferența urmărită este \(6{,}50-7{,}20=-0{,}70\,\mathrm V\).</p>
<p><strong>De la calcul la Java.</strong> <code>SimpleMotorFeedforward.calculate</code> returnează volți. Dacă feedback-ul e tot în volți, aduni cele două rezultate și transmiți suma la <code>VoltageCommand.toPower</code>. Metoda citește <code>busVolts</code> din argument și limitează duty-ul la intervalul simetric dat de <code>maxPower</code>. Pentru un mecanism unidirecțional, aplică regula sa de comandă pozitivă și urmărește în anti-windup ieșirea după această limită. Loghează volții ceruți, tensiunea bus, duty-ul înainte și după limitare și echivalentul aplicat.</p>
<p><strong>Verifică.</strong> Cum se modifică tabelul la 11 V? Dacă <code>maxPower</code> e 0,60, care variantă saturează și cu câți volți?</p>
<h3>4. Braț versus lift: de unde vine cosinusul?</h3>$atlas_text$, $atlas_text$<h4>Când compensezi feedforward-ul și când compensezi suma</h4>
<p>Să zicem că feedforward cere 6 V, iar feedback-ul a fost calibrat să adauge 1,2 V la o anumită eroare. La 12 V, aceeași corecție de feedback înseamnă 0,10 duty. Când bateria variază, poți păstra acea corecție în volți sau poți păstra fracția 0,10. Cele două alegeri produc comportamente diferite.</p>
<p>Dacă stochezi comanda în duty de referință, pornește de la tensiunea pe care o reprezintă, \(U_{\mathrm{cerut}}=u_{\mathrm{ref}}V_{\mathrm{ref}}\). Aplică apoi relația PWM idealizată \(U_{\mathrm{cerut}}=u_{\mathrm{brut}}V_{\mathrm{bus}}\) și rezolvă pentru duty.</p>
\[
u_{\mathrm{brut}}=u_{\mathrm{ref}}\frac{V_{\mathrm{ref}}}{V_{\mathrm{bus}}}
                =\frac{U_{\mathrm{cerut}}}{V_{\mathrm{bus}}}
\]
<p>Prima scriere pornește dintr-o fracție calibrată la o tensiune aleasă. A doua pornește direct din volți. Referința de 12 V este convenția de calibrare din tabel. Cum ambele expresii dau același duty, aplicarea factorului după împărțirea la bus ar compensa a doua oară. La 10 V, ar transforma eronat 0,72 în 0,864, echivalentul idealizat a 8,64 V în loc de cei 7,20 V ceruți.</p>
<table><thead><tr><th>Baterie</th><th>FF și feedback compensate</th><th>FF compensat, feedback fix la +0,10 duty</th><th>Duty total fix la 0,60</th></tr></thead><tbody>
<tr><td>10 V</td><td>0,720 → 7,20 V</td><td>0,700 → 7,00 V</td><td>0,600 → 6,00 V</td></tr>
<tr><td>12 V</td><td>0,600 → 7,20 V</td><td>0,600 → 7,20 V</td><td>0,600 → 7,20 V</td></tr>
<tr><td>14 V</td><td>0,514 → 7,20 V</td><td>0,529 → 7,40 V</td><td>0,600 → 8,40 V</td></tr>
</tbody></table>
<p>În coloana din mijloc se păstrează 6 V pentru FF. Feedback-ul devine 1,0 V la 10 V și 1,4 V la 14 V, deoarece fracția sa este fixă. Asta schimbă corecția fizică produsă de aceeași eroare. Tabelul reprezintă valori înainte de limitare. Dacă la 10 V plafonul este 0,65, cererea de 0,72 se livrează ca 0,65, adică aproximativ 6,50 V. Pentru un integrator calculat în volți, diferența urmărită este \(6{,}50-7{,}20=-0{,}70\,\mathrm V\).</p>
<p><strong>De la calcul la Java.</strong> <code>SimpleMotorFeedforward.calculate</code> returnează volți. Dacă feedback-ul e tot în volți, aduni cele două rezultate și transmiți suma la <code>VoltageCommand.toPower</code>. Metoda citește <code>busVolts</code> din argument și limitează duty-ul la intervalul simetric dat de <code>maxPower</code>. Pentru un mecanism unidirecțional, aplică regula sa de comandă pozitivă și urmărește în anti-windup ieșirea după această limită. Loghează volții ceruți, tensiunea bus, duty-ul înainte și după limitare și echivalentul aplicat.</p>
<p><strong>Verifică.</strong> Cum se modifică tabelul la 11 V? Dacă <code>maxPower</code> e 0,60, care variantă saturează și cu câți volți?</p>
<h3>4. Braț versus lift: de unde vine cosinusul?</h3>$atlas_text$),
  (999507, 53, $atlas_text$27219247d4c2c9ba9c66eaa9d30e8cff$atlas_text$, $atlas_text$4aa1a04e654a175b5618f8d918bf1d84$atlas_text$, 3, $atlas_text$<h2>Ce spun și ce nu spun graficele</h2>$atlas_text$, $atlas_text$<h2>Izolează coeficientul de accelerație</h2>
<p>Într-o probă de menținere, roata ajunge la o viteză aproape constantă. Atunci poți estima panta în funcție de viteză, dar \(k_A\alpha\) e aproape zero pentru orice \(k_A\). Ca să izolezi termenul, imaginează-ți două treceri prin aceeași viteză pozitivă, una la accelerare și una la încetinire, cu același sens de rotație și condiții de sarcină comparabile. În model, părțile care depind de viteză și de semn sunt egale. Scăderea celor două comenzi le elimină.</p>
\[
U_2-U_1=k_A(\alpha_2-\alpha_1)
\]
<p>Exemplu ipotetic la 1.200 TPS. În prima trecere, comanda este 5,0 V și accelerația −500 TPS/s. În a doua, comanda este 7,0 V și accelerația +500 TPS/s. Estimarea este \(k_A=2/1000=0{,}002\) V per TPS/s. Deoarece accelerațiile sunt opuse, media tensiunilor, 6,0 V, estimează comanda de menținere la 1.200 TPS. Dacă accelerațiile au mărimi diferite, folosește oricare dintre cele două probe și scade \(k_A\alpha\) înainte să estimezi tensiunea de menținere.</p>
<p><strong>Unde se rupe metoda.</strong> Dacă încetinirea intră în alt mod de frânare sau dacă două probe folosesc sarcini diferite, tensiunile pot conține o diferență pe care modelul nu o atribuie corect. Dacă estimezi accelerația din viteze zgomotoase, verifică timestamp-urile și întârzierea filtrului înainte să potrivești curba. Un grafic al reziduurilor în funcție de accelerație te ajută să vezi dacă fit-ul ratează sistematic una dintre tranziții.</p>
<p><strong>De la două probe la un set întreg.</strong> Într-o regresie cu trei coloane folosești semnul vitezei, viteza și accelerația. Ai nevoie de variație independentă între coloane. De pildă, dacă toate probele pozitive au exact +500 TPS/s, termenii \(k_S\) și \(500k_A\) sunt două constante care se adună. Oricâte puncte mai colectezi cu aceeași accelerație, obții informație despre suma lor, fără să le poți estima separat. Folosește platouri și rampe cu accelerații diferite și verifică modelul pe o rulare ținută separat.</p>
<p><strong>Exersează.</strong> La aceeași viteză citești 5,4 V la −300 TPS/s și 7,4 V la +700 TPS/s. Calculează \(k_A\) și tensiunea modelată la accelerație zero. Care ar fi rezultatul dacă ai folosi direct media tensiunilor?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999629">Vezi cum se potrivește dreapta kS–kV în Road Runner</a></p>
<h2>Ce spun și ce nu spun graficele</h2>$atlas_text$, $atlas_text$<h2>Izolează coeficientul de accelerație</h2>
<p>Într-o probă de menținere, roata ajunge la o viteză aproape constantă. Atunci poți estima panta în funcție de viteză, dar \(k_A\alpha\) e aproape zero pentru orice \(k_A\). Ca să izolezi termenul, imaginează-ți două treceri prin aceeași viteză pozitivă, una la accelerare și una la încetinire, cu același sens de rotație și condiții de sarcină comparabile. În model, părțile care depind de viteză și de semn sunt egale. Scăderea celor două comenzi le elimină.</p>
\[
U_2-U_1=k_A(\alpha_2-\alpha_1)
\]
<p>Exemplu ipotetic la 1.200 TPS. În prima trecere, comanda este 5,0 V și accelerația −500 TPS/s. În a doua, comanda este 7,0 V și accelerația +500 TPS/s. Estimarea este \(k_A=2/1000=0{,}002\) V per TPS/s. Deoarece accelerațiile sunt opuse, media tensiunilor, 6,0 V, estimează comanda de menținere la 1.200 TPS. Dacă accelerațiile au mărimi diferite, folosește oricare dintre cele două probe și scade \(k_A\alpha\) înainte să estimezi tensiunea de menținere.</p>
<p><strong>Unde se rupe metoda.</strong> Dacă încetinirea intră în alt mod de frânare sau dacă două probe folosesc sarcini diferite, tensiunile pot conține o diferență pe care modelul nu o atribuie corect. Dacă estimezi accelerația din viteze zgomotoase, verifică timestamp-urile și întârzierea filtrului înainte să potrivești curba. Un grafic al reziduurilor în funcție de accelerație te ajută să vezi dacă fit-ul ratează sistematic una dintre tranziții.</p>
<p><strong>De la două probe la un set întreg.</strong> Într-o regresie cu trei coloane folosești semnul vitezei, viteza și accelerația. Ai nevoie de variație independentă între coloane. De pildă, dacă toate probele pozitive au exact +500 TPS/s, termenii \(k_S\) și \(500k_A\) sunt două constante care se adună. Oricâte puncte mai colectezi cu aceeași accelerație, obții informație despre suma lor, fără să le poți estima separat. Folosește platouri și rampe cu accelerații diferite și verifică modelul pe o rulare ținută separat.</p>
<p><strong>Exersează.</strong> La aceeași viteză citești 5,4 V la −300 TPS/s și 7,4 V la +700 TPS/s. Calculează \(k_A\) și tensiunea modelată la accelerație zero. Care ar fi rezultatul dacă ai folosi direct media tensiunilor?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-174">Vezi cum se potrivește dreapta kS–kV în Road Runner</a></p>
<h2>Ce spun și ce nu spun graficele</h2>$atlas_text$),
  (999526, 72, $atlas_text$19c4539412d147fca7600338e907faf3$atlas_text$, $atlas_text$d5f5da6dae6794e692c4cfa6733ae9b6$atlas_text$, 4, $atlas_text$<h3>Urmărește conversia unei tensiuni</h3>$atlas_text$, $atlas_text$<h3>Leagă citirea tensiunii de iterația care a folosit-o</h3>
<p>Presupune că regulatorul cere 7,2 V. Ultima probă de la Hub era 12 V, deci comanda calculată este 0,60. Dacă magistrala a coborât între timp la 10 V, comanda de 0,60 produce aproximativ 6,0 V. Cu o probă actuală, ar fi trebuit să ceri 0,72, dacă plafonul permite. O valoare poate fi plauzibilă și totuși prea veche pentru experimentul analizat.</p>
<p>Înregistrează ora monotonă la care aplicația a terminat citirea și marchează explicit când reutilizezi acea probă. Timpul de recepție poate fi folosit pentru vechimea probei în aplicație. Momentul exact al conversiei în Hub poate fi anterior. Păstrează în același rând din log tensiunea utilizată, vechimea ei, cererea în volți, duty-ul limitat și viteza măsurată. Astfel poți distinge o citire veche de un caz în care tensiunea a fost citită recent, iar duty-ul a atins plafonul.</p>
<p><strong>Urmărește trei cazuri.</strong> O tensiune numeric invalidă oprește calculul raportului. O tensiune validă, dar veche, cere politica de expirare aleasă pentru mecanism. Cu o tensiune validă și proaspătă, o comandă imposibilă rămâne limitată. Pragul de vârstă vine din testele buclei și din dinamica mecanismului. Documentează și costul citirilor dacă vrei să schimbi frecvența.</p>
<p><strong>Exersează.</strong> La o tensiune utilizată de 12 V și una contemporană de 10 V, ce tensiune echivalentă obții dacă plafonul software este 0,55? Se schimbă comanda dacă recalculezi imediat folosind 10 V?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999486">Vezi conversia și comparația la 10, 12 și 14 V</a></p>
<h3>Urmărește conversia unei tensiuni</h3>$atlas_text$, $atlas_text$<h3>Leagă citirea tensiunii de iterația care a folosit-o</h3>
<p>Presupune că regulatorul cere 7,2 V. Ultima probă de la Hub era 12 V, deci comanda calculată este 0,60. Dacă magistrala a coborât între timp la 10 V, comanda de 0,60 produce aproximativ 6,0 V. Cu o probă actuală, ar fi trebuit să ceri 0,72, dacă plafonul permite. O valoare poate fi plauzibilă și totuși prea veche pentru experimentul analizat.</p>
<p>Înregistrează ora monotonă la care aplicația a terminat citirea și marchează explicit când reutilizezi acea probă. Timpul de recepție poate fi folosit pentru vechimea probei în aplicație. Momentul exact al conversiei în Hub poate fi anterior. Păstrează în același rând din log tensiunea utilizată, vechimea ei, cererea în volți, duty-ul limitat și viteza măsurată. Astfel poți distinge o citire veche de un caz în care tensiunea a fost citită recent, iar duty-ul a atins plafonul.</p>
<p><strong>Urmărește trei cazuri.</strong> O tensiune numeric invalidă oprește calculul raportului. O tensiune validă, dar veche, cere politica de expirare aleasă pentru mecanism. Cu o tensiune validă și proaspătă, o comandă imposibilă rămâne limitată. Pragul de vârstă vine din testele buclei și din dinamica mecanismului. Documentează și costul citirilor dacă vrei să schimbi frecvența.</p>
<p><strong>Exersează.</strong> La o tensiune utilizată de 12 V și una contemporană de 10 V, ce tensiune echivalentă obții dacă plafonul software este 0,55? Se schimbă comanda dacă recalculezi imediat folosind 10 V?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-30">Vezi conversia și comparația la 10, 12 și 14 V</a></p>
<h3>Urmărește conversia unei tensiuni</h3>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_feedforward_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_feedforward_patches where public_id=item.public_id order by ordinal loop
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

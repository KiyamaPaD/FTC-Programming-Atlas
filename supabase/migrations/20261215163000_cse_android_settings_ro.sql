begin;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999493) is distinct from '0e6d8e64e6d66e148b1c901eea3c98cf' then raise exception 'Source changed'; end if; end $guard$;
update public.atlas_nodes set content=$cse$<article data-atlas-rewrite="deep-v2" data-atlas-clean="strict-v6">
<h2>REV Hardware Client — firmware, logs, backup și diagnostic</h2>
<p>REV Hardware Client nu este «Git pentru robot». Este unealta de service pentru hardware/firmware/logs/config. Dacă îl folosești corect, te ajută să separi o problemă de firmware/device de o problemă din TeamCode.</p>
<blockquote><p><strong>Pe românește:</strong> Android Studio este atelierul de software; REV Hardware Client este testerul de service și diagnoză al mașinii.</p></blockquote>
<h2>Ce vei ști la final</h2><ul>
<li>știi ce poate face RHC;</li>
<li>diferențiezi firmware/app/code;</li>
<li>descarci logs înainte să pierzi incidentul;</li>
<li>faci update controlat;</li>
<li>documentezi versiuni hardware/software.</li>
</ul>
<h2>Prerechizite</h2><ul>
<li>Cablarea și conectarea hardware-ului FTC</li>
<li>RobotLog & Match Diagnostics — logs care chiar salvează un meci</li>
</ul>
<h2>1. Firmware vs TeamCode</h2>
<p>Firmware-ul rulează pe dispozitive/hub; TeamCode rulează în Robot Controller environment. Update-ul unui firmware poate schimba comportamentul hardware chiar dacă TeamCode rămâne neschimbat.</p>
<h2>2. Logs</h2>
<p>După incident, descarcă logurile cât contextul temporal este cunoscut. Notează ora, OpMode-ul, bateria și acțiunea.</p>
<h2>3. Backup/config</h2>
<p>Folosește funcțiile suportate pentru backup/config unde există, dar nu confunda cu versionarea sursei. Git rămâne sursa pentru cod.</p>
<h2>4. Update discipline</h2>
<p>Nu actualiza firmware în dimineața competiției fără motiv. Versionează și testează stack-ul împreună: SDK/RC app, DS, firmware, libraries.</p>
<h3>Ce poți afla dacă actualizezi separat OS și Driver Station?</h3>
<p>În Hardware Client, înregistrează separat versiunile Driver Hub OS și Driver Station App înainte și după schimbare. Notează și versiunea Robot Controller, commitul TeamCode și dispozitivul folosit. Folosește același gamepad, același port și aceeași procedură de test. Dacă schimbi și cablul, rezultatele următoare includ efectul acestei a treia schimbări.</p>
<table><thead><tr><th>Probă</th><th>Driver Hub OS</th><th>Driver Station App</th><th>Rezultat ipotetic</th></tr></thead><tbody>
<tr><td>1 · Referință</td><td>Vechi</td><td>Veche</td><td>Eșec</td></tr>
<tr><td>2 · OS separat</td><td>Nou</td><td>Veche</td><td>Trece</td></tr>
<tr><td>3 · Aplicație separat</td><td>Vechi</td><td>Nouă</td><td>Netestată</td></tr>
<tr><td>4 · Ambele</td><td>Nou</td><td>Nouă</td><td>Trece</td></tr>
</tbody></table>
<p>Proba 2 arată că versiunea nouă de OS este suficientă pentru testul respectiv alături de aplicația veche, în condițiile înregistrate. Aplicația nouă singură poate încă să fie suficientă, fiindcă proba 3 lipsește. Dacă ai efectuat numai probele 1 și 4, rezultatul ar fi compatibil și cu un efect al aplicației singure sau cu o interacțiune între componente.</p>
<p>Verifică întâi dacă versiunea intermediară este acceptată în documentația producătorului. Matricea arată ce concluzie susține fiecare probă. Poți lăsa o celulă netestată și păstra concluzia limitată la combinațiile încercate. Dacă testul e intermitent, păstrează rezultatul fiecărei încercări și aceeași procedură în fiecare combinație.</p>
<p><strong>Exersează.</strong> Dacă probele 2 și 3 eșuează, iar 4 trece, ce poți afirma despre aceste combinații? Cum se schimbă concluzia dacă în proba 4 s-a folosit alt port USB?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=driver-hub-update-matrix">Compară matricea completă cu update-ul simultan</a> · <a href="https://ftcprogrammingatlas.com/node/999573">Revino la procedura de test pentru gamepad</a> · <a href="https://docs.revrobotics.com/rev-hardware-client/duo/driver-hub/update">REV · Actualizări individuale în Hardware Client</a></p>
<h2>Termeni și unități</h2><table><thead><tr><th>Termen</th><th>Ce înseamnă</th></tr></thead><tbody>
<tr><td><strong>firmware</strong></td><td>software intern al device-ului.</td></tr>
<tr><td><strong>Robot Controller app</strong></td><td>runtime Android/Control Hub.</td></tr>
<tr><td><strong>TeamCode</strong></td><td>codul din TeamCode.</td></tr>
<tr><td><strong>log</strong></td><td>înregistrare temporală a evenimentelor/runtime.</td></tr>
</tbody></table>
<h2>Exemplu calculat — EXEMPLU IPOTETIC</h2>
<p>Dacă după un firmware update hardware-ul se comportă diferit, faptul că TeamCode nu s-a schimbat nu exclude o regresie de firmware sau compatibilitate. Compară explicit versiunile componentelor.</p>
<h2>Documentare reproducibilă</h2>
<div data-atlas-embed="code" data-atlas-id="2152"></div>
<h2>Diagnostic: simptom → cauză → verificare → remediere</h2>
<table><thead><tr><th>Simptom</th><th>Cauză probabilă</th><th>Verifică</th><th>Remediere</th></tr></thead><tbody>
<tr><td>Crash inexplicabil</td><td>firmware/app/runtime</td><td>RHC logs + RobotLog</td><td>corelează timestamp</td></tr>
<tr><td>Update a «stricat» robotul</td><td>version mismatch</td><td>version matrix</td><td>revenire numai pe o cale suportată de producător, apoi retest</td></tr>
<tr><td>Config pierdut</td><td>backup/config management</td><td>export înainte de schimbări</td><td>restaurează controlat</td></tr>
</tbody></table>
<h2>Mini-lab / protocol de testare</h2><ol>
<li>Înainte de update notează toate versiunile.</li>
<li>Fă backup unde este suportat.</li>
<li>Update un singur layer.</li>
<li>Rulează smoke test hardware.</li>
<li>Păstrează logs și commit reference.</li>
<li>Nu declara resolved până nu reproduci testul relevant.</li>
</ol>
<h2>Când NU folosești / când nu tragi concluzia asta</h2><ul>
<li>Nu folosi RHC ca istoric de cod.</li>
<li>Nu actualiza toate componentele simultan dacă investighezi o problemă.</li>
<li>Nu șterge logs înainte de incident review.</li>
</ul>
<h2>Ce să îți notezi</h2><ul>
<li>firmware ≠ TeamCode</li>
<li>version matrix este parte din reproducibilitate</li>
<li>logs întâi, presupuneri după</li>
</ul>
<h2>Surse originale și lectură suplimentară</h2><ul>
<li><strong>[OFICIAL]</strong> <a href="https://docs.revrobotics.com/rev-hardware-client">REV Hardware Client</a> — tooling și device service</li>
<li><strong>[OFICIAL]</strong> <a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/using_log_files/using-log-files.html">FIRST — Using Log Files</a> — log workflow</li>
</ul>
<h2>Mini-recapitulare</h2>
<p>RHC este instrument de service: versiuni, firmware, device diagnostics și logs. Git rămâne istoria codului.</p>
<h2>Verifică-te</h2><ol>
<li>Ce se poate schimba fără o versiune nouă de TeamCode?</li>
<li>De ce version matrix ajută debugging-ul?</li>
<li>Când este riscant un firmware update?</li>
</ol>
<h2>Exercițiu practic</h2>
<p>Creează un template de incident report care include version matrix + timestamp + log path.</p>
<p><strong>Urmează:</strong> Experimentation & Reproducibility.</p>

<section><h2>Exemple complete: inventar și snapshot de hub</h2>
<p>Mai întâi salvează version matrix și backup-ul, apoi fă o singură schimbare și verifică din nou. Nu presupune că orice versiune de firmware permite downgrade; urmează calea suportată de producător. Absența warning-urilor nu dovedește că toate cablurile și toate măsurătorile sunt sănătoase.</p><div data-atlas-embed="media" data-atlas-id="329" contenteditable="false"></div><p><a href="https://docs.revrobotics.com/rev-hardware-client/duo/control-hub/restore" target="_blank" rel="noopener noreferrer">Sursa imaginii — REV Hardware Client — backup confirmat</a></p>
<p>În captura de backup sunt enumerate fișierele gestionate de client. Verifică arhiva și păstrează separat sursele TeamCode în Git. Restore poate suprascrie fișiere; nu îl folosi ca prim pas de diagnostic.</p><h3>Hub firmware inventory</h3><p>FIȘIER COMPLET — HubFirmwareInventory.java. Listează modulele REV Lynx, address, firmware și connection info direct din FTC SDK.</p><div data-atlas-embed="code" data-atlas-id="1996" contenteditable="false"></div><h3>Hub warning snapshot</h3><p>FIȘIER COMPLET — HubWarningSnapshot.java. Afișează warnings expuse de LynxModule. Nu înlocuiește Log Viewer sau Self-Inspect.</p><div data-atlas-embed="code" data-atlas-id="1997" contenteditable="false"></div><h3>Hub electrical snapshot</h3><p>FIȘIER COMPLET — HubElectricalSnapshot.java. Citește input voltage, current și temperatură per LynxModule pentru un snapshot de diagnostic.</p><div data-atlas-embed="code" data-atlas-id="1998" contenteditable="false"></div>
</section>

<section data-cse-module="CSE-06">
<h2>CSE-06 — Stație de diagnostic HDMI pentru Control Hub</h2>
<p>Control Hub este și un calculator Android. Dacă Driver Station nu se conectează, un monitor extern poate oferi o cale locală de observație: vezi ce afișează dispozitivul și poți interacționa cu interfața folosind periferice USB. Această cale este utilă tocmai fiindcă nu depinde de aceeași legătură radio pe care o investighezi. Nu înlocuiește însă verificarea alimentării, jurnalul sau proba finală cu DS. Faptul că vezi Android demonstrează funcționarea unei părți din sistem, nu sănătatea întregului robot.</p>
<h3>Obiective și prerechizite</h3>
<p>La final vei putea pregăti stația fără să confunzi porturile, separa afișarea de intrarea prin mouse, documenta starea locală și alege următoarea verificare pentru patru simptome diferite. Ai nevoie de noțiunile din <a href="https://ftcprogrammingatlas.com/node/999483">cablare și Control Hub</a> și <a href="https://ftcprogrammingatlas.com/node/999490">alimentare și defecte</a>. Procedura este pentru bancul de lucru; nu stabilește ce accesorii sunt permise într-un meci. Pentru utilizarea la eveniment verifică regulile aplicabile și indicațiile personalului tehnic.</p>
<h3>1. Cele patru trasee ale stației</h3>
<p>Desparte mental alimentarea hubului, imaginea, comenzile locale și legătura cu laptopul. Monitorul primește imagine; mouse-ul trimite intrări; laptopul folosește o conexiune de date distinctă. Conectarea unui cablu nu dovedește că toate celelalte trasee sunt active. Un laptop obișnuit are frecvent HDMI de ieșire: nu presupune că mufa lui poate primi imaginea de la Control Hub. Pentru prima probă folosește un monitor cu intrare HDMI cunoscută.</p>
<table><thead><tr><th>Traseu</th><th>Conexiune</th><th>Ce verifică</th></tr></thead><tbody>
<tr><td>Alimentare Control Hub</td><td>Alimentarea normală a robotului, prin traseul de putere prevăzut</td><td>Pornirea hubului, distinctă de alimentarea monitorului</td></tr>
<tr><td>Imagine</td><td>HDMI Control Hub → intrare HDMI monitor</td><td>Ieșirea video și afișarea Android</td></tr>
<tr><td>Intrări locale</td><td>Mouse și tastatură → USB-A Control Hub</td><td>Interacțiunea locală, independent de DS</td></tr>
<tr><td>Date către laptop</td><td>USB-C Control Hub → cablu de date → calculator</td><td>Service prin uneltele potrivite, separat de HDMI</td></tr>
</tbody></table>
<p><a href="https://docs.revrobotics.com/duo-control/control-system-overview/control-hub-basics">Specificațiile REV</a> identifică un USB-A 2.0, un USB-A 3.0, USB-C pentru PC și HDMI pentru afișaj extern. Nu există două porturi USB-A 2.0. MicroSD este pentru extinderea stocării, nu pentru conectarea tastaturii. Inventarul fizic și marcajele sunt mai utile decât culoarea presupusă a unei mufe.</p>
<p><a href="https://ftc-docs.firstinspires.org/control_hard_compon/rc_components/hub/ports/ch-ports.html">FIRST Control Hub Ports</a> distinge USB-C de Mini-USB: Mini-USB comunică direct cu partea I/O pentru firmware. Pentru conectarea uzuală a Control Hub la laptop folosește USB-C, conform <a href="https://docs.revrobotics.com/rev-hardware-client/gs/troubleshooting">REV Hardware Client Troubleshooting</a>. Nu transforma Mini-USB într-o încercare alternativă de acces la desktopul Android.</p>
<h3>2. Trusa minimă și alternativele</h3>
<p>Pregătește monitorul și alimentatorul lui, cablul HDMI potrivit, un mouse USB simplu și, dacă ai de introdus text, o tastatură USB. Pentru service pe calculator adaugă separat un cablu USB de date verificat. Un cablu care încarcă un dispozitiv nu este prin aceasta verificat pentru transfer de date. Etichetează cablurile testate și ține un set de referință, astfel încât înlocuirea să fie un experiment controlat.</p>
<p>Un set mouse/tastatură wireless cu receptor USB poate economisi un port, dacă este recunoscut de dispozitiv. Receptorul rămâne un periferic USB; nu presupune că este necesară asocierea Bluetooth. Compatibilitatea setului concret trebuie verificată. Dacă perifericul complică diagnosticul, revino la un mouse cu fir cunoscut funcțional. Nu instala aplicații sau drivere necunoscute pe hub doar pentru a face un accesoriu să funcționeze.</p>
<p>Un hub USB poate adăuga conexiuni, dar adaugă și un cablu, o componentă și eventual o sursă de alimentare de verificat. Pentru prima observație, minimizează lanțul. Monitorul portabil poate avea propria alimentare și propriile cerințe; HDMI nu înlocuiește automat alimentatorul lui. Nu presupune că portul USB al Control Hub poate susține orice monitor. Urmează documentația accesoriului concret.</p>
<h3>3. Pregătirea fără comenzi de mișcare</h3>
<ol>
<li>Oprește utilizarea robotului și asigură mecanismele. O aplicație care repornește nu trebuie să poată produce o mișcare periculoasă. Păstrează întrerupătorul accesibil.</li>
<li>Cu sistemul oprit, identifică și conectează traseele planificate. Lasă libere mecanismele de cablurile temporare. Nu sprijini robotul pe mufe și nu tensiona HDMI.</li>
<li>Alimentează monitorul conform instrucțiunilor sale și selectează intrarea fizică folosită. Notează dacă ecranul arată propriul meniu sau mesajul No Signal.</li>
<li>Aplică alimentarea normală Control Hub și urmărește secvența, fără a lansa un OpMode. Înregistrează timpul de la pornire până la prima imagine și ce apare.</li>
<li>Verifică separat mișcarea cursorului și o acțiune neutră de navigare. Nu folosi INIT sau START ca test al mouse-ului.</li>
<li>Fotografiază sau transcrie starea relevantă, cu versiunea și ora, înainte de schimbări. Nu include parole ori identificatori privați în materialul public.</li>
</ol>
<p>Ordinea urmărește o stare inițială ușor de descris. Nu reprezintă o promisiune privind timpul de boot sau ecranul implicit al oricărei versiuni OS. Dacă imaginea apare abia după o reconectare, consemnează exact momentul și conexiunea, nu rescrie retrospectiv proba ca o pornire normală.</p>
<h3>4. No Signal nu este același lucru cu un ecran negru</h3>
<p>No Signal este, de regulă, mesajul monitorului că nu primește semnal pe intrarea selectată. Android poate să nu fie încă pornit, cablul poate fi greșit sau monitorul poate asculta altă intrare. Un ecran negru fără mesaj este ambiguu: poate exista semnal cu imagine întunecată, monitorul poate fi în așteptare sau poate exista o problemă pe traseu. Începe prin meniul propriu al monitorului și verifică exact ce raportează.</p>
<table><thead><tr><th>Observație</th><th>Verificare care separă ipotezele</th><th>Limită</th></tr></thead><tbody>
<tr><td>Monitorul nu arată nici propriul meniu</td><td>Alimentarea și comenzile monitorului</td><td>Nu ai încă dovadă despre hub.</td></tr>
<tr><td>Meniul merge, HDMI spune No Signal</td><td>Intrarea selectată, cablul și monitorul pe o sursă cunoscută</td><td>Un cablu verificat reduce ipotezele, nu dovedește bootul Android.</td></tr>
<tr><td>Imagine Android, fără cursor</td><td>Mouse cunoscut și conexiune USB separată</td><td>Imaginea și intrarea sunt trasee diferite.</td></tr>
<tr><td>Android răspunde, RC se închide</td><td>Mesajul exact, momentul și jurnalul aplicației</td><td>Nu rezultă automat un defect de firmware I/O.</td></tr>
</tbody></table>
<p>Schimbă câte o piesă: același monitor și alt cablu, apoi aceeași combinație cu o sursă video cunoscută. Notează rezultatul fiecărei probe. Dacă înlocuiești simultan cablul, monitorul și bateria, obții o configurație nouă, dar pierzi posibilitatea de a atribui rezultatul unei singure schimbări.</p>
<h3>5. Android funcțional, Robot Controller indisponibil</h3>
<p>Un desktop local care răspunde arată că poți folosi o parte a sistemului Android. RC poate să nu fie în prim-plan, să nu fi pornit, să afișeze o eroare sau să se închidă. Aceste stări cer observații diferite. Notează dacă aplicația apare, cât rămâne vizibilă și ce mesaj precedă dispariția. Nu declara „crash” doar fiindcă ai ieșit din aplicație printr-o comandă de navigare.</p>
<p>Dacă RC se închide repetat, păstrează întâi dovezile și versiunea instalată. Repetarea vizuală sugerează un tipar, dar identificarea excepției și a procesului cere loguri. Un ecran filmat poate păstra ordinea evenimentelor; nu înlocuiește stack trace-ul. Continuă cu <a href="https://ftcprogrammingatlas.com/node/999530">RobotLog & Match Diagnostics</a> și cu procedurile ADB când acestea sunt necesare.</p>
<p>Nu începe prin Clear Data, dezinstalare sau Factory Reset. Aceste acțiuni pot modifica datele și configurația care explică problema. Când o procedură oficială justifică o schimbare, notează ce se pierde și păstrează backupul disponibil înainte. O simplă redeschidere a RC poate fi o verificare de observație; repetarea ei fără colectare de date nu identifică o cauză.</p>
<h3>6. Ce poți afla local și ce rămâne de testat</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/self_inspect/new-self-inspect.html">FIRST Self-Inspect</a> arată că raportul RC poate fi consultat direct cu monitor HDMI și mouse USB. Folosește raportul efectiv disponibil în versiunea instalată. Un snapshot local poate ajuta inventarul, dar nu este o certificare completă a robotului și nici o probă a legăturii radio cu Driver Station.</p>
<p>Nu schimba Wi-Fi doar pentru că ai acces la Settings. Scopul inițial al stației este observarea, iar reconfigurarea poate rupe legătura de service. La fel, nu modifica opțiunile de dezvoltator pentru a obține un desktop „mai rapid”. Meniurile și comportamentele trebuie documentate pentru OS-ul concret; inventarul detaliat aparține CSE-07, iar autorizarea USB debugging aparține CSE-08.</p>
<p>Sunetul monitorului, dacă există pe lanțul concret, este separat de avertismentele Driver Station. Absența unui sunet pe HDMI nu dovedește că RC nu funcționează. Nu folosi volumul sau difuzoarele monitorului ca test unic de sănătate. Înregistrează canalul pe care ai auzit un avertisment și aplicația care îl produce.</p>
<h3>7. Mini-laborator pasiv — pregătirea și analiza stației</h3>
<p><strong>Intrări:</strong> o schemă a porturilor, inventarul cablurilor, o fișă de probă și cele trei dosare fictive de mai jos. Poți executa analiza numai pe hârtie. Montajul fizic și fotografiile lui rămân nevalidate în această lecție.</p>
<ol>
<li>Desenează cele patru trasee din tabel și marchează ce alimentare are fiecare dispozitiv. Identifică orice cablu al cărui rol este necunoscut.</li>
<li>Dosarul A: monitorul afișează No Signal, iar RC este accesibil prin altă cale. Propune o verificare a traseului video care nu modifică aplicația.</li>
<li>Dosarul B: Android se vede, mouse-ul nu răspunde. Propune o probă care păstrează traseul HDMI și schimbă numai perifericul de intrare.</li>
<li>Dosarul C: Android răspunde, RC dispare la câteva secunde după deschidere. Scrie ce dovezi păstrezi și ce concluzie amâni până la loguri.</li>
<li>Completează rezultatul așteptat, rezultatul observat sau „neexecutat”, apoi următoarea acțiune și condiția de revenire.</li>
</ol>
<p><strong>Rezultat așteptat:</strong> A conduce la verificarea monitorului/intrării/cablului; B separă afișarea de USB; C cere dovezi despre aplicație, fără atribuirea automată către baterie, Wi-Fi sau firmware. <strong>Revenire:</strong> retrage accesoriile temporare cu sistemul oprit, restabilește montajul documentat și verifică din nou pornirea și legătura cu DS. Nu declara recuperarea robotului numai pe baza imaginii HDMI.</p>
<h3>8. Fișa de service și predarea</h3>
<p>Fișa trebuie să permită altui membru să repete observația: modelul hubului, OS și RC dacă sunt cunoscute, identificatorul monitorului, intrarea, cablul, perifericul USB, topologia și ordinea pornirii. Adaugă momentul primei imagini, starea RC, acțiunile făcute și rezultatele. Pentru un câmp necunoscut scrie „necunoscut”; o versiune presupusă strică mai mult reproducibilitatea decât o lipsă declarată.</p>
<p>Încheie cu trei rubrici: funcții verificate, funcții neverificate și schimbări aplicate. Exemplu fictiv: „Afișaj și mouse funcționale; RC vizibil; comunicația cu DS neverificată; nicio setare modificată.” Această predare este precisă și utilă. Formularea „robot reparat” ar depăși probele. Păstrează separat documentele private și extrasele redactate pentru documentația globală.</p>
<h3>Evaluare și provocare</h3>
<ol><li>De ce HDMI nu înlocuiește cablul USB de date către laptop?</li><li>Ce diferență există între USB-A, USB-C și numele USB 2.0/3.0?</li><li>Ce demonstrează un desktop Android care răspunde și ce nu demonstrează?</li><li>De ce prezența raportului Self-Inspect nu verifică singură pairingul?</li><li>De ce alegi o sursă HDMI cunoscută înainte de reinstalarea RC pentru No Signal?</li></ol>
<p><strong>Master challenge:</strong> ai schimbat simultan monitorul și cablul, iar imaginea a apărut. Construiește două explicații compatibile cu rezultatul și propune comparația care le separă. Adaugă situația în care noul monitor a selectat automat intrarea corectă. Un răspuns bun recunoaște această a treia variabilă și nu atribuie succesul cablului fără verificare.</p>
<p><strong>Glosar:</strong> sursă video — dispozitivul care produce imaginea; intrare HDMI — conectorul receptorului; periferic de intrare — mouse/tastatură; traseu de service — conexiune pentru administrare și diagnostic; observație locală — stare văzută direct pe dispozitiv; configurație de referință — ansamblu documentat cu rezultat cunoscut.</p>
<p><strong>Versiune editorială:</strong> CSE-06 RO, 15 decembrie 2026, Control Hub REV-31-1595. Sursele oficiale sunt legate lângă afirmații. Fotografii autentice ale montajului și capturi pentru OS-ul efectiv: MEDIA REQUIRED; nu sunt fabricate capturi Android. Această extensie nu revendică teste hardware, verificare în browser sau compatibilitate universală a perifericelor. Urmează CSE-07 — Android Settings Complete Tour.</p>
</section>

<section data-cse-module="CSE-07" data-cse-status="documented-core-device-audit-pending">
<h2>CSE-07 — Android Settings: configurare documentată și audit pe versiune</h2>
<p>Setările unui Control Hub influențează mediul în care rulează Robot Controller. Ele nu sunt parametrii PID ai mecanismului și nu trebuie modificate ca un ritual de optimizare. Înainte să schimbi ceva, identifică dispozitivul, stratul software, simptomul și valoarea inițială. Scopul acestui capitol este să poți explica fiecare schimbare și să revii la o configurație cunoscută.</p>
<p><strong>Acoperire:</strong> ghidul de configurare și metoda de audit sunt disponibile în RO. Turul vizual complet al meniurilor Android pentru fiecare versiune OS nu este încă validat. Nu există aici capturi proprii ale unui Control Hub inspectat. O familie de setări din matrice este un obiectiv de verificare, nu o afirmație că meniul există exact sub acel nume pe orice hub. Valorile observate, cele implicite documentate și recomandările sunt trei informații separate.</p>
<h3>1. Trei interfețe care nu trebuie confundate</h3>
<p>Android Settings administrează sistemul de operare și aplicațiile. Robot Controller are propriile ecrane și funcții FTC. Robot Controller Console este interfața de administrare accesibilă prin căile suportate, inclusiv pentru rețeaua emisă de Control Hub. Dacă vezi cuvântul Wi-Fi în două locuri, nu rezultă că acele ecrane fac același lucru. Întreabă ce dispozitiv configurezi și dacă modifici o rețea la care se conectează un client sau punctul de acces al robotului.</p>
<p>Driver Hub este alt dispozitiv. El rulează DS și se conectează la rețeaua robotului. Un pas documentat pentru Android de pe Driver Hub nu devine automat un pas pentru Android de pe Control Hub. Separă cele două fișe, chiar dacă pictogramele seamănă. Pentru montajul local cu monitor și mouse folosește secțiunea <a href="https://ftcprogrammingatlas.com/node/999493">CSE-06 din această lecție</a>; pentru comunicație continuă cu <a href="https://ftcprogrammingatlas.com/node/999574">diagnosticul Wi-Fi</a>.</p>
<h3>2. Identifică versiunea înainte să desenezi harta</h3>
<p>Înregistrează produsul, versiunea Control Hub OS, versiunea Android dacă este afișată, buildul dacă este disponibil, versiunea RC și data observației. Nu confunda Control Hub OS cu firmware-ul Lynx și nu deduce versiunea instalată din versiunea oferită la descărcare. Dacă informația vine dintr-un raport sau din Hardware Client, scrie și sursa ei. Pentru un câmp neconfirmat folosește „necunoscut”.</p>
<p>Un exemplu de fișă, fără valori inventate: „Control Hub REV-31-1595; OS: de completat; Android: de completat; RC: de completat; acces: HDMI și mouse; inventar observat: neexecutat.” Aceasta este o fișă de lucru validă. Eticheta „testat pe toate versiunile” ar necesita probe separate pentru versiunile enumerate. O captură de pe un telefon nu poate completa automat lipsa unei capturi de pe hub.</p>
<h3>3. Clasificarea recomandărilor</h3>
<table><thead><tr><th>Clasificare</th><th>Semnificație în acest ghid</th><th>Ce trebuie notat</th></tr></thead><tbody>
<tr><td>RECOMMENDED</td><td>Verificare sau alegere justificată pentru utilizarea descrisă</td><td>Condițiile în care se aplică și verificarea rezultatului</td></tr>
<tr><td>OPTIONAL</td><td>Adaptare de utilizare, fără beneficiu universal presupus</td><td>Preferința operatorului și efectul observat</td></tr>
<tr><td>LEAVE DEFAULT</td><td>Nu schimba fără un motiv legat de sarcină</td><td>Valoarea implicită numai dacă există sursă; altfel „nedocumentată”</td></tr>
<tr><td>ADVANCED</td><td>Necesită o procedură de diagnostic și înțelegerea efectelor</td><td>Motiv, valoare anterioară, probă și revenire</td></tr>
<tr><td>DO NOT MODIFY WITHOUT DOCUMENTED REASON</td><td>Schimbarea poate altera funcționarea pe care o investighezi</td><td>Dovada care justifică schimbarea și calea de recuperare</td></tr>
</tbody></table>
<p>LEAVE DEFAULT nu înseamnă „știm sigur ce valoare are din fabrică”. Într-un dispozitiv folosit anterior, valoarea curentă poate fi deja modificată. Păstrează-o ca stare observată, compară cu sursa potrivită și nu apăsa reset pentru a afla un default. Clasificările sunt recomandări editoriale pentru operare și diagnostic; nu sunt etichete de meniu inventate pentru Android.</p>
<h3>4. Rețeaua robotului: calea documentată</h3>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/ch-wifi">REV Managing Wi-Fi on the Control Hub</a> documentează accesul la Robot Controller Console și pagina Manage. În fluxul RHC2 descris acolo selectezi Control Hub, apoi Open Console din Program &amp; Manage și Manage în consolă. Acolo sunt administrate numele, parola, banda și canalul punctului de acces. Verifică interfața propriei versiuni înainte de aplicare.</p>
<p>Pregătește o cale de service și consemnează setările relevante înainte de schimbare, fără a publica parola. Aplicarea setărilor de rețea poate cere reconectarea clienților. De aceea o deconectare imediat după schimbarea numelui sau parolei nu este, singură, dovada unui nou defect. Încheie proba prin reconectarea DS la robotul corect și verificarea schimbului de date, fără activarea mecanismelor.</p>
<p><a href="https://docs.revrobotics.com/duo-control/menu/control-hub-gs/updating-wifi-settings">REV Updating Wi-Fi Settings</a> recomandă banda de 5 GHz pentru comunicația în competiție când dispozitivele sunt compatibile. Aceasta nu înseamnă că orice canal este potrivit în orice locație. Respectă instrucțiunile personalului tehnic al evenimentului și verifică funcționarea combinației reale. Nu modifica parametri de rețea nedocumentați ca să urmărești un număr mai mic de ping.</p>
<p>Defaulturile trebuie legate de versiune. <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-operating-system/operating-system-changelog">Changelogul REV</a> documentează migrarea la selectarea automată a canalului în banda de 5 GHz în OS 1.1.2. Acesta este un fapt despre acea versiune și migrare; nu este o măsurătoare a hubului tău. Compară starea curentă cu istoricul și evită concluzia „este default, deci nu poate fi cauza”.</p>
<h3>5. Matricea turului Android — ce verifici efectiv</h3>
<p>Următoarele sunt familii de control care trebuie inventariate pe dispozitiv. Locația exactă și captura pentru Control Hub sunt <strong>DEVICE AUDIT PENDING / MEDIA REQUIRED</strong> până la inspecția unui OS identificat. Dacă o familie nu apare, scrie „neobservată în inventarul executat”, nu inventa o cale alternativă și nu presupune că funcția este absentă din întregul sistem.</p>
<table><thead><tr><th>Familie de verificat</th><th>Rol și recomandare</th><th>Probă și revenire</th></tr></thead><tbody>
<tr><td>Wi-Fi / conectivitate</td><td>RECOMMENDED: identifică rolul ecranului; pentru AP folosește calea REV documentată.</td><td>Notează banda/canalul și confirmă reconectarea; revino prin calea de service pregătită.</td></tr>
<tr><td>Sound / sunet</td><td>OPTIONAL pe CH: inventariază controalele și ieșirea audio reale; nu presupune efect asupra avertismentelor DS.</td><td>Verifică sursa și ieșirea; păstrează valoarea anterioară pentru revenire.</td></tr>
<tr><td>Display / afișaj</td><td>OPTIONAL: lizibilitate pentru monitorul folosit; nu promite câștig de control al robotului.</td><td>Verifică navigarea și afișarea; revino la setarea notată dacă imaginea se degradează.</td></tr>
<tr><td>Apps / aplicații</td><td>RECOMMENDED pentru inventar; modificările stării RC cer procedură separată.</td><td>Notează aplicația și versiunea; nu șterge date pentru simpla inventariere.</td></tr>
<tr><td>Storage / stocare</td><td>RECOMMENDED pentru observație; nu confunda spațiul persistent cu RAM.</td><td>Înregistrează ce raportează ecranul; păstrează datele înaintea unei curățări justificate.</td></tr>
<tr><td>Date &amp; Time</td><td>RECOMMENDED: consemnează ora, fusul și sursa timpului unde sunt disponibile.</td><td>Compară cu o referință; notează corecția pentru interpretarea logurilor.</td></tr>
<tr><td>About / identificare</td><td>RECOMMENDED: versiuni și build, dacă sunt expuse.</td><td>Transcrie etichetele reale; simpla citire nu cere schimbarea valorilor.</td></tr>
<tr><td>Security / securitate</td><td>DO NOT MODIFY WITHOUT DOCUMENTED REASON.</td><td>Identifică cerința de service; nu schimba arbitrar politica de instalare sau acces.</td></tr>
<tr><td>Accessibility / accesibilitate</td><td>OPTIONAL pentru operator; servicii suplimentare doar cu motiv documentat.</td><td>Verifică navigarea necesară persoanei; păstrează adaptările de care depinde.</td></tr>
<tr><td>Developer Options</td><td>ADVANCED; controalele de procese/GPU nu sunt optimizări implicite pentru FTC.</td><td>Inventariază fără a comuta opțiuni; debugging-ul se tratează în CSE-08.</td></tr>
</tbody></table>
<p>Pentru fiecare rând completează separat: locație observată, rol, valoare observată, default documentat sau „nedocumentat”, recomandare, risc concret, pașii de revenire și captura. Nu grupa toate valorile într-un singur screenshot dacă etichetele nu se pot citi. Un tur complet înseamnă și înregistrarea meniurilor suplimentare întâlnite, nu numai bifarea familiilor din acest tabel.</p>
<h3>6. Sunetul: operator, dispozitiv și canal</h3>
<p>Un volum audibil pe Driver Station poate ajuta operatorul să remarce avertismentele. Într-un mediu zgomotos, un volum ridicat, eventual maxim, poate fi o alegere practică dacă este adecvat contextului. Este o recomandare de operare, nu o valoare implicită certificată sau o metodă de a crește performanța robotului. Verifică și mesajul vizual; sunetul singur nu explică motivul unei deconectări.</p>
<p>Pe Control Hub trebuie documentat separat ce control de volum există și unde ajunge sunetul, inclusiv comportamentul monitorului HDMI dacă acesta are ieșire audio. Nu presupune că un slider modificat pe CH schimbă volumul Driver Hub. O fișă bună spune „avertisment auzit pe DS” sau „audio verificat pe monitorul de service”, cu condițiile probei. Absența sunetului pe un monitor fără difuzoare nu este dovada unui crash RC.</p>
<h3>7. Timpul și interpretarea jurnalelor</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-driver-hub/tech-tip-driver-hub.html">FIRST Driver Hub Tips</a> subliniază importanța datei și orei Driver Hub pentru inspecție și interpretarea logurilor. Calea descrisă acolo este pentru Driver Hub: Quick Settings, pictograma Settings, System, Date &amp; Time. Nu o prezenta drept cale verificată pe Control Hub. Pentru CH, inventariază locul real și sursa timpului disponibile pe OS-ul observat.</p>
<p>Când compari loguri de pe două dispozitive, notează diferența dintre ceasuri. Dacă schimbi ora în timpul unei sesiuni, ordinea afișată poate deveni greu de interpretat. Păstrează atât ora anterioară, cât și momentul corecției și identifică evenimente comune. Un interval măsurat de program poate avea altă bază de timp decât data calendaristică. Nu transforma automat toate diferențele dintre timestampuri în latență radio.</p>
<h3>8. Aplicații, stocare și permisiuni</h3>
<p>Inventarierea RC începe prin identificarea aplicației și versiunii, nu prin ștergere. Force Stop, cache, datele aplicației și dezinstalarea sunt operații diferite; nu sunt pași obligatorii într-un checklist de observație. Înaintea unei acțiuni care poate afecta date, documentează ce păstrezi și cum recuperezi configurația. Detaliile și procedurile de diagnostic aparțin CSE-09.</p>
<p><a href="https://support.google.com/android/answer/9431959?hl=en">Ghidul Android despre permisiuni</a> explică administrarea lor pe aplicație, dar unele instrucțiuni depind de versiune și produs. Nu copia opțiuni din Android modern pe Control Hub fără verificare. Corelează o permisiune cu funcția concretă și mesajul observat, păstrează acordările necesare și evită schimbarea simultană a mai multor permisiuni într-o probă de diagnostic.</p>
<h3>9. Opțiunile avansate pot schimba chiar experimentul</h3>
<p><a href="https://developer.android.com/studio/debug/dev-options">Documentația Android pentru Developer Options</a> descrie controale precum Don't keep activities și Background process limit. Primul poate distruge activități când utilizatorul le părăsește, iar al doilea limitează procesele din fundal. Aceste comportamente pot altera ciclul de viață pe care îl investighezi. Nu le modifica drept „boost” general pentru robot.</p>
<p>Separă disponibilitatea generică a unei opțiuni Android de prezența și defaultul ei pe un Control Hub. Nu afirmăm aici că USB debugging sau meniul Developer Options este implicit activ ori inactiv pentru toate versiunile. Verificarea pentru OS-ul identificat și autorizarea calculatorului se fac în CSE-08. Nu dezactiva arbitrar o configurație de service funcțională înainte de a avea o cale de recuperare.</p>
<h3>10. Protocolul unui audit reproductibil</h3>
<ol><li>Asigură robotul și accesează interfața locală prin stația de service documentată, fără OpMode activ.</li><li>Identifică versiunile și deschide o fișă separată pentru CH; nu reutiliza fișa DS.</li><li>Inventariază meniurile de prim nivel și submeniurile relevante prin citire. Fotografiază ecranele reale și transcrie etichetele.</li><li>Completează matricea, inclusiv familiile neobservate și meniurile suplimentare. Nu schimba valori ca să faci inventarul mai complet.</li><li>Pentru o schimbare justificată, scrie ipoteza, valoarea inițială, rezultatul așteptat și pașii de revenire înainte de aplicare.</li><li>Aplică o singură schimbare, verifică funcția afectată și notează rezultatul. Pentru rețea include reconectarea la robotul corect.</li><li>Încheie cu funcții verificate, funcții neverificate și schimbări păstrate. Păstrează datele sensibile în fișa privată.</li></ol>
<p>Captura publică trebuie să aibă produsul și versiunea, legenda, sursa, creditul și drepturile de utilizare. Redactează parola și identificatorii privați. O captură de exemplu din documentația producătorului poate fi legată ca referință; nu este dovadă că inventarul propriu a fost executat. În această etapă sunt oferite linkuri către surse, fără a pretinde un set nou de capturi validate.</p>
<h3>Laborator pasiv și evaluare</h3>
<p><strong>Intrări:</strong> matricea de mai sus și trei dosare fictive. A: după schimbarea parolei DS pierde legătura. B: după modificarea volumului pe CH, avertismentele DS nu sunt mai puternice. C: după activarea unei opțiuni care distruge activitățile, revenirea în aplicație arată alt comportament. Pentru fiecare, separă observația, explicațiile posibile, proba următoare și revenirea documentată.</p>
<p><strong>Rezultat așteptat:</strong> A cere reconectare și verificarea accesului, fără reset general; B cere identificarea dispozitivului și a canalului audio; C cere verificarea schimbării de lifecycle înainte de atribuirea problemei codului robotului. <strong>Rezultat observat:</strong> neexecutat pe hardware; completează analiza proprie. <strong>Revenire:</strong> restaurează numai valoarea anterior documentată prin calea potrivită, apoi verifică funcțiile afectate. Nu folosi Factory Reset ca echivalent al revenirii unei singure setări.</p>
<ol><li>De ce valoarea curentă nu dovedește defaultul?</li><li>Ce diferență există între OS, Android și firmware Lynx în fișa de versiuni?</li><li>De ce o cale de meniu pentru Driver Hub nu certifică aceeași cale pe CH?</li><li>Ce dovezi lipsesc pentru a declara turul complet pe o versiune OS?</li><li>De ce o schimbare de bandă trebuie urmată de verificarea DS, chiar dacă service-ul prin cablu rămâne disponibil?</li></ol>
<p><strong>Master challenge:</strong> construiește două fișe de audit pentru două versiuni OS, folosind numai observații reale atunci când vor fi disponibile. Marchează meniurile identice, cele mutate și cele neobservate. Alege o recomandare care rămâne valabilă în ambele și una care necesită instrucțiuni diferite. Până la probe, celulele rămân necunoscute; nu sunt completate prin presupunere.</p>
<p><strong>Glosar:</strong> valoare observată — ce citești acum; default documentat — stare inițială definită de o sursă pentru o versiune; recomandare — alegere justificată pentru un context; inventar — lista ecranelor observate; rollback — revenire controlată la starea documentată; audit complet — acoperire demonstrată pentru produsul și versiunea declarate.</p>
<p><strong>Stare editorială:</strong> CSE-07 RO, nucleu documentat publicat la 15 decembrie 2026. Turul vizual complet rămâne DEVICE AUDIT PENDING; fotografiile și capturile proprii rămân MEDIA REQUIRED. Nu sunt revendicate defaulturi universale, teste hardware sau o matrice completă pentru toate OS-urile. Extensia EN urmează după etapa RO. Continuarea tehnică: CSE-08 — Developer Options &amp; USB Debugging.</p>
</section>
</article>$cse$ where project_id='ftc-main' and id=999493;
update public.atlas_translations set value=$cse$<blockquote data-cse-translation-status="CSE-07-pending"><p><strong>Romanian expansion available.</strong> The documented CSE-07 core has been added in Romanian; the device-specific visual audit remains pending. The English text below covers the earlier revision.</p></blockquote>
$cse$||value where project_id='ftc-main' and entity_type='node' and entity_id=999493 and field_name='content' and language='en' and position('CSE-07-pending' in value)=0;
commit;
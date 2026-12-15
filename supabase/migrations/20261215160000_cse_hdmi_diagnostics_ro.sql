begin;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999493) is distinct from 'ded954f3d06c2b6fc680d421a31eb3c0' then raise exception 'Source changed'; end if; end $guard$;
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
</article>$cse$ where project_id='ftc-main' and id=999493;
update public.atlas_translations set value=$cse$<blockquote data-cse-translation-status="CSE-06-pending"><p><strong>Romanian expansion available.</strong> CSE-06 has been added in Romanian; the English text below covers the earlier revision.</p></blockquote>
$cse$||value where project_id='ftc-main' and entity_type='node' and entity_id=999493 and field_name='content' and language='en' and position('CSE-06-pending' in value)=0;
commit;
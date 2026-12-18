begin;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999514) is distinct from '65d051182c5c40c9114923be367c046f' then raise exception 'Source changed: 999514'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999530) is distinct from 'b3649c5079a54701f9867e71a45e5670' then raise exception 'Source changed: 999530'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999586) is distinct from 'cba673c8d5b81a30460213819a13f39a' then raise exception 'Source changed: 999586'; end if; end $guard$;
update public.atlas_nodes set content=replace(content,'</article>',$batch$
<section data-cse-module="CSE-34" data-cse-status="documented-maintenance-reliability-device-validation-pending">
<h2>CSE-34 — Mentenanță preventivă și fiabilitate</h2>
<p>Fiabilitatea se construiește prin identificarea configurației, verificări repetabile și urmărirea problemelor care reapar. O listă lungă bifată mecanic nu compensează lipsa unei probe relevante. Scopul capitolului este să legi fiecare verificare de un mod de defectare și de o dovadă observabilă.</p>
<p><strong>Prerechizite:</strong> CSE-15 pentru baseline, CSE-30 pentru izolare și CSE-33 pentru analiza cazurilor. Acesta este un proces de lucru adaptat pentru echipă, nu o cerință oficială de certificare FIRST sau NASA.</p>
<h3>1. Inventarul ca punct de plecare</h3>
<p>Identifică modulele, cablurile critice, porturile, adresele, configurația activă și versiunile instalate. Un înlocuitor fizic poate avea altă adresă sau alt firmware. Dacă inventarul nu este actualizat, o schimbare simplă poate introduce o diferență greu de observat.</p>
<p>Leagă fiecare configurație cunoscută de surse și artefacte: commit, APK, fișiere de configurare și parametri persistenți ai dispozitivelor. Nu păstra doar numele versiunii din cod. Un actuator configurat intern altfel poate schimba comportamentul fără nicio modificare Git.</p>
<h3>2. Verificări legate de evenimente</h3>
<table><thead><tr><th>Moment</th><th>Ce justifică reverificarea</th><th>Dovadă</th></tr></thead><tbody>
<tr><td>După intervenție mecanică</td><td>Conectori, trasee și capete utile modificate</td><td>Inspecție și probă limitată relevantă</td></tr>
<tr><td>După schimbare software</td><td>Build, configurație și funcții afectate</td><td>Identitatea artefactului și rezultate</td></tr>
<tr><td>După impact sau defect</td><td>Condiția care poate fi reapărut</td><td>Cronologie și verificări țintite</td></tr>
<tr><td>Înaintea evenimentului</td><td>Ansamblul final și revenirea</td><td>Repetiție și baseline păstrat</td></tr>
</tbody></table>
<p>Intervalele se aleg după utilizare și recomandările producătorului. Nu inventa un număr universal de meciuri după care se schimbă orice cablu. O piesă cu istoric necunoscut și una cu o deteriorare observată cer decizii diferite.</p>
<h3>3. Conectori, baterie și operator console</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/robot_building/best_practices/robot-best-practices.html">FIRST — Robot Best Practices</a> tratează fixarea bateriei, protejarea traseelor și strain relief, precum și compatibilitatea versiunilor RC/DS. Aceste principii trebuie legate de montajul efectiv, nu bifate doar pentru că schema arată corect.</p>
<p>Inspecția fizică se face în condițiile potrivite, cu alimentarea oprită unde se intervine la conexiuni. Verifică dacă mișcarea normală a mecanismului poate întinde sau prinde cablul. Un conector introdus complet în poziția de repaus poate deveni vulnerabil la capătul cursei.</p>
<p>La stația operatorului, păstrează inventarul gamepad-urilor și al porturilor. Confirmă asocierea logică și starea de alimentare după înlocuire. Un gamepad recunoscut ca dispozitiv USB nu dovedește că a fost atribuit rolului corect în aplicație.</p>
<h3>4. FMEA simplificat</h3>
<p><a href="https://swehb.nasa.gov/spaces/SWEHBVD/pages/140640400/8.5+-+SW+Failure+Modes+and+Effects+Analysis">NASA Software Engineering Handbook — FMEA</a> descrie analiza de la defectarea unei componente către efectele de nivel superior, metodele de detectare și măsurile de control. Folosim această idee pentru o fișă simplificată; nu declarăm conformitate cu procesul NASA.</p>
<table><thead><tr><th>Funcție</th><th>Mod de defectare</th><th>Efect</th><th>Detectare</th><th>Prevenție / răspuns</th></tr></thead><tbody>
<tr><td>Senzor de poziție</td><td>Date rămase vechi</td><td>Decizie bazată pe stare depășită</td><td>Vârstă și validitate</td><td>Politică de expirare și oprire definită</td></tr>
<tr><td>Worker</td><td>Coadă nelimitată</td><td>Latență și consum în creștere</td><td>Dimensiune/coadă și vârsta rezultatului</td><td>Contract de capacitate și oprire</td></tr>
<tr><td>Conexiune</td><td>Contact intermitent</td><td>Pierderea funcției asociate</td><td>Inspecție și cronologie</td><td>Fixare și înlocuire documentată</td></tr>
</tbody></table>
<p>Rândurile sunt exemple didactice, nu defecte măsurate pe un robot. Pentru fiecare mod, adaugă severitatea, plauzibilitatea în condițiile tale și cât de ușor îl observi. O apreciere ordinală trebuie explicată, fără să fie prezentată drept probabilitate statistică.</p>
<h3>5. Prioritizarea fără numere magice</h3>
<p>Un scor poate ordona discuția, dar nu trebuie să ascundă un efect critic cu probabilitate necunoscută. Două riscuri cu același produs numeric pot avea consecințe foarte diferite. Folosește descrierea efectului și barierele disponibile, nu numai o coloană total.</p>
<p>Separă măsurile care previn defectul de cele care îl detectează și de cele care limitează efectul. Un mesaj de eroare nu repară un cablu. Un timeout poate limita secvența, fără să prevină pierderea alimentării. Verifică fiecare măsură pentru funcția pe care o pretinde.</p>
<h3>6. Schimbarea controlată și revenirea</h3>
<p>La fiecare intervenție, notează motivul, componentele modificate și testele necesare. O schimbare târzie trebuie evaluată și după timpul disponibil pentru verificare. Nu prezenta „mai nou” drept sinonim cu „mai sigur pentru configurația finală”.</p>
<p>Păstrează configurația cunoscută funcțional și metoda de revenire. Revenirea sursei nu restaurează automat parametrii scriși într-un servo sau identitatea unui modul. Baseline-ul trebuie să includă și aceste stări externe.</p>
<h3>7. Recurență și închiderea acțiunilor</h3>
<p>Un defect repetat cere legătură cu dosarul precedent. Compară condițiile, nu doar textul erorii. Dacă aceeași acțiune temporară este repetată la fiecare sesiune, ea este un workaround în desfășurare, nu o remediere definitivă demonstrată.</p>
<p>Fiecare acțiune are responsabil, condiție de finalizare și dovadă. „Verificăm cablurile” este prea vag. „Inspectăm traseul afectat, corectăm fixarea și repetăm proba în condițiile documentate” poate fi evaluat de un coleg.</p>
<h3>Laborator și predare</h3>
<p>Alege un subsistem și completează trei moduri de defectare. Pentru fiecare, separă efectul local de efectul asupra robotului și propune o verificare care poate rata defectul. Apoi arată ce informație suplimentară ar reduce acea limită.</p>
<p><strong>Execuție hardware:</strong> neefectuată. Nu s-au efectuat inspecții fizice sau măsurători în acest lot. Rezultatul exercițiului este un plan verificabil, fără bife de mentenanță inventate.</p>
<p><strong>Stare editorială:</strong> CSE-34 RO, 18 decembrie 2026. Proces și FMEA simplificat documentate; aplicarea pe robot, istoricul de utilizare și validarea măsurilor rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. EN ulterior.</p>
</section>


<section data-cse-module="CSE-35" data-cse-status="documented-match-protocol-device-validation-pending">
<h2>CSE-35 — Protocoale înainte și după meci</h2>
<p>Verificarea de 1–2 minute trebuie să confirme o configurație deja pregătită, nu să înlocuiască inspecția completă sau reglajul mecanismelor. Dacă prima probă importantă are loc în coada de intrare, protocolul este folosit prea târziu.</p>
<p><strong>Obiectiv:</strong> să separi pregătirea evenimentului, controlul scurt înainte de meci și analiza de după. Lista este o propunere operațională pentru echipă, nu un formular oficial de inspecție. Condițiile și regulile evenimentului au prioritate pentru acțiunile permise în spațiul de lucru.</p>
<h3>1. Înainte de eveniment: configurația de referință</h3>
<p>Pregătește inventarul de versiuni, configurația hardware, APK-ul și sursa identificată. Verifică restaurarea fișierelor prin metoda suportată și păstrează o copie independentă. Nu confunda arhiva care se deschide cu o restaurare funcțională deja validată.</p>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/robot_building/best_practices/robot-best-practices.html">FIRST — Robot Best Practices</a> leagă fiabilitatea de montaj, alimentare, operator console și gestionarea software-ului. Aplică recomandările relevante produselor tale și confirmă versiunile instalate. Un tabel online nu este inventarul robotului.</p>
<p>Rulează probele mecanice și secvențele complete în mediul potrivit înainte de coadă. Testează și oprirea, reluarea controlată și condițiile de date invalide. Consemnează ce nu a fost verificat; nu lăsa o funcție nouă cu statut ambiguu în configurația de meci.</p>
<h3>2. Roluri și comunicare</h3>
<p>O persoană citește lista, alta confirmă observațiile care îi revin. Evită răspunsul colectiv „cred că da”. Pentru fiecare element important, confirmarea trebuie să se bazeze pe o observație actuală și pe configurația așteptată.</p>
<p>Stabilește cine poate opri pregătirea când apare o neconcordanță și cine decide revenirea la baseline în procesul echipei. Această claritate reduce modificările simultane și comenzile contradictorii. Nu este necesar ca toți să opereze aceeași interfață în același timp.</p>
<h3>3. Un exemplu de control în 90 de secunde</h3>
<table><thead><tr><th>Interval orientativ</th><th>Confirmare</th><th>Oprește continuarea dacă</th></tr></thead><tbody>
<tr><td>0–15 s</td><td>Ținta, identificarea configurației și aplicația așteptată</td><td>Robotul sau configurația nu corespund</td></tr>
<tr><td>15–30 s</td><td>Alimentare observată, mesaje și stări LED cunoscute</td><td>Există avertisment neexplicat relevant</td></tr>
<tr><td>30–45 s</td><td>Gamepad-uri atribuite și controale neutre</td><td>Rol sau intrare neașteptată</td></tr>
<tr><td>45–60 s</td><td>Rutina și opțiunile de start selectate</td><td>Selecția ori condiția de start este neclară</td></tr>
<tr><td>60–75 s</td><td>Date necesare valide și suficient de recente</td><td>Lipsește o condiție cerută de rutină</td></tr>
<tr><td>75–90 s</td><td>Starea mecanică de start și confirmarea echipei</td><td>Există o problemă nerezolvată</td></tr>
</tbody></table>
<p>Intervalele sunt exemplu de organizare, nu limită oficială sau dovadă că orice robot poate fi verificat complet în 90 s. Repetă lista în antrenament și ajustează-o. Nu comprima o verificare esențială pentru a respecta cronometrul.</p>
<p>Confirmarea datelor privește senzorii și funcțiile cerute de rutina selectată. Nu bifa o cameră sau localizare pe care rutina nu le folosește doar pentru a umple lista. În același timp, o valoare veche nu devine validă numai fiindcă apare pe ecran.</p>
<h3>4. Inițializarea și mecanismele</h3>
<p>Inițializarea poate comanda actuatoare, în funcție de cod. Pregătește spațiul și condițiile înainte de INIT. Un buton de interfață nu trebuie tratat drept acțiune fără efect mecanic. Protocolul scurt confirmă rezultatul pregătit, nu descoperă capete prin mișcare completă.</p>
<p>Starea inițială a poziției și selectarea rutinei trebuie să corespundă situației fizice. Nu reseta localizarea într-un punct presupus sau pe partea greșită a terenului. Verificarea matematică și calibrarea au propriile probe, efectuate anterior.</p>
<h3>5. Ce nu devine ritual înainte de fiecare meci</h3>
<p>Ștergerea cache-ului, actualizarea bibliotecilor și reinstalarea aplicației sunt intervenții, nu bife de rutină pentru orice robot. Ele pot modifica starea și pot cere reverificare. Folosește CSE-24 și CSE-31 când există o problemă și o ipoteză concretă.</p>
<p>La fel, schimbarea canalului sau resetarea Wi-Fi trebuie legate de procedură și de contextul evenimentului. Nu modifica toți parametrii de comunicație după o singură valoare de ping. Păstrează observațiile și cere sprijinul tehnic potrivit când problema ține de mediul evenimentului.</p>
<h3>6. Triage în pit</h3>
<p>Prima întrebare este ce nu mai funcționează și ce a rămas accesibil. Urmează CSE-30–32 pentru stratul corect. Păstrează logurile înainte de intervenții unde este posibil și notează momentul oricărei recuperări rapide.</p>
<p>Dacă timpul este scurt, o revenire la configurația cunoscută poate fi o decizie justificată, dar raportul trebuie să o numească revenire. Nu declara cauza demonstrată doar pentru că următoarea pornire reușește. Condiția inițială poate lipsi din proba nouă.</p>
<h3>7. După meci</h3>
<ol><li>Consemnează simptomele și momentul aproximativ, cât sunt proaspete.</li><li>Păstrează logurile și identitatea buildului folosit.</li><li>Inspectează efectele mecanice sau cablurile afectate înainte de următoarea operare.</li><li>Compară așteptarea cu observația, inclusiv ce a funcționat.</li><li>Alege o acțiune concretă și proba de confirmare.</li></ol>
<p>Rezultatul meciului nu este o metrică suficientă pentru calitatea software-ului. O secvență corectă poate fi afectată de condiții externe, iar un rezultat favorabil poate ascunde un defect intermitent. Păstrează datele pe subsisteme.</p>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/troubleshooting_wireless_at_events/troubleshooting-wireless-at-events.html">FIRST — Troubleshooting Wireless at an Event</a> cere dovezi suplimentare pentru atribuirea problemelor radio. Echipa consemnează faptele; deciziile oficiale ale evenimentului nu sunt stabilite de checklist-ul acestei lecții.</p>
<h3>Laborator și evaluare</h3>
<p>Repetă pe hârtie controlul de 90 s pentru două situații: o rutină care cere localizare și una care nu o folosește. Arată ce rânduri sunt comune și ce condiții se schimbă. Dosar suplimentar: apare un avertisment nou la 70 s. Explică de ce finalizarea listei nu anulează problema.</p>
<p><strong>Execuție hardware:</strong> neefectuată. Nu s-au rulat rutine, inițializat mecanisme sau certificat pregătirea unui meci. Adaptarea și repetarea cronometrată pe robot rămân de făcut.</p>
<p><strong>Stare editorială:</strong> CSE-35 RO, 18 decembrie 2026. Protocol propus și delimitat de regulile oficiale; validarea duratei, acoperirii și stării reale de meci rămâne DEVICE VALIDATION PENDING / MEDIA REQUIRED. EN ulterior.</p>
</section>
</article>$batch$) where project_id='ftc-main' and id=999514;
update public.atlas_translations set value=$batch$<blockquote data-cse-translation-status="CSE-34-pending"><p><strong>Romanian expansion available.</strong> CSE-34 documentation has been added in Romanian. The earlier English revision below does not include this expansion; device validation remains pending. The published capstone is not an administered examination.</p></blockquote>
$batch$||value where project_id='ftc-main' and entity_type='node' and entity_id=999514 and field_name='content' and language='en' and position('CSE-34-pending' in value)=0;
update public.atlas_translations set value=$batch$<blockquote data-cse-translation-status="CSE-35-pending"><p><strong>Romanian expansion available.</strong> CSE-35 documentation has been added in Romanian. The earlier English revision below does not include this expansion; device validation remains pending. The published capstone is not an administered examination.</p></blockquote>
$batch$||value where project_id='ftc-main' and entity_type='node' and entity_id=999514 and field_name='content' and language='en' and position('CSE-35-pending' in value)=0;
update public.atlas_nodes set content=replace(content,'</article>',$batch$
<section data-cse-module="CSE-33" data-cse-status="documented-public-cases-local-reproduction-pending">
<h2>CSE-33 — Studii de caz publice și analiza cauzei</h2>
<p>Un studiu de caz este util dacă poți vedea legătura dintre simptom, dovezi, intervenție și rezultat. Nu este suficientă o poveste care se termină cu „am schimbat piesa și a mers”. Capitolul folosește un experiment public raportat de FIRST și scenarii tehnice documentate de FIRST/REV. Aceste categorii sunt etichetate separat; nu sunt incidente observate de autorii acestei lecții.</p>
<p><strong>Prerechizite:</strong> CSE-20 pentru fișa de dovezi, CSE-22 pentru loguri și CSE-30–32 pentru izolare și recuperare. Nu sunt introduse nume de echipe, loguri private sau date interne. Scopul este metoda de raționament, nu atribuirea vinei.</p>
<h3>1. Experiment public: suport metalic pentru Driver Station</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/troubleshooting_wireless_at_events/troubleshooting-wireless-at-events.html">FIRST — Troubleshooting Wireless Issues at an Event</a> raportează o comparație cu un telefon DS pe un stativ metalic și pe o masă din lemn. În experimentul relatat, rata retransmisiilor a fost aproximativ dublă pe stativ, deși operatorul nu a perceput diferența de răspuns.</p>
<p><strong>Dovada publicată:</strong> comparația traficului, nu simpla impresie a operatorului. <strong>Interpretarea sursei:</strong> metalul din apropiere a atenuat și reflectat semnalul. <strong>Limită:</strong> acel rezultat nu stabilește un factor universal de două ori pentru orice suport, telefon sau sală.</p>
<p>Pentru o reproducere locală, definește dispozitivele, orientarea, canalul, durata și instrumentul. Schimbă suportul păstrând celelalte condiții cât mai apropiate. Dacă nu ai măsurarea retransmisiilor, raportează ce metrică ai măsurat efectiv. Nu pretinde că ai repetat experimentul FIRST doar pentru că ai comparat două pinguri.</p>
<h3>2. Problemă documentată: periferic USB și ESD</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/configuring/managing_esd/managing-esd.html">FIRST — Managing ESD</a> avertizează că un eveniment ESD asociat portului USB 2.0 al Control Hub poate afecta Wi-Fi și recomandă USB 3.0 pentru dispozitive precum camera. Aceasta este o problemă descrisă public, nu captura unui incident nou produs în acest audit.</p>
<p>Un simptom de deconectare este compatibil și cu alte cauze. Inventariază portul, cablul, montajul și momentul; verifică logurile și alimentarea. Mutarea camerei poate schimba și traseul cablului ori solicitarea conectorului. Dacă ai schimbat simultan aceste elemente, concluzia trebuie să păstreze ambiguitatea.</p>
<p><strong>Prevenție posibilă:</strong> montaj și rutare conform ghidului, cu verificare după intervenție. <strong>Ce nu facem:</strong> descărcări provocate, șocuri electrice sau deteriorarea cablului pentru a genera un caz. Reducerea frecvenței unei probleme este un rezultat util, fără să demonstreze automat mecanismul fiecărui incident anterior.</p>
<h3>3. Scenariu de configurare: identitatea Servo Hub</h3>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub/configuring-the-servo-hub-with-a-control-hub">REV — Configuring Servo Hub</a> cere ID-uri unice în configurația FTC și descrie pregătirea schimbării prin client. <a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub/troubleshooting">Troubleshooting</a> tratează și diferența dintre ID-ul dispozitivului și cel așteptat de configurație.</p>
<p>Exercițiu derivat: un modul înlocuit are alt ID, iar robotul păstrează configurația veche. Observația „nu răspunde modulul configurat” nu demonstrează că înlocuitorul nu primește energie. Compară identitatea fizică, clientul de service și configurația salvată înainte de firmware recovery.</p>
<p>Acesta este un scenariu didactic bazat pe contractul documentat. Nu avem aici logul unei echipe, numărul încercărilor sau o reparație executată. Un raport real trebuie să includă rezultatul recitirii ID-ului și al probei funcționale, nu doar intenția de a-l schimba.</p>
<h3>4. Scenariu software: aplicația standard și TeamCode</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/ftc_sdk/updating/rc_app/Updating-the-RC-App.html">FIRST — Updating RC App</a> explică faptul că Android Studio construiește aplicația RC cu TeamCode inclus. Înlocuirea ei cu APK-ul standard înlocuiește acel artefact. Blocks/OnBot Java au un model diferit de păstrare a programelor.</p>
<p>Exercițiu derivat: după înlocuirea APK-ului, RC pornește și comunică, dar anumite OpMode-uri lipsesc. Următoarea verificare privește aplicația instalată și proiectul sursă. Nu concluziona că toate fișierele sau configurațiile robotului au fost șterse. Recuperarea trebuie să respecte mediul de dezvoltare, conform CSE-31.</p>
<p>Prevenția este un inventar de baseline: commit, APK, versiuni, configurație și dovada instalării. Un APK numit „final” nu identifică singur sursa, semnătura și condițiile în care a fost verificat.</p>
<h3>5. Fișa comună a unui caz</h3>
<table><thead><tr><th>Câmp</th><th>Conținut necesar</th></tr></thead><tbody>
<tr><td>Statut</td><td>Experiment public, problemă documentată, scenariu sau incident observat</td></tr>
<tr><td>Condiții</td><td>Produs, build, montaj, sarcină și interval</td></tr>
<tr><td>Fapte</td><td>Date brute și observații cu surse</td></tr>
<tr><td>Ipoteze</td><td>Explicații compatibile și informații lipsă</td></tr>
<tr><td>Intervenție</td><td>Ce s-a schimbat efectiv</td></tr>
<tr><td>Rezultat</td><td>Recuperare, cauză susținută și validare separate</td></tr>
<tr><td>Prevenție</td><td>Modificare verificabilă și responsabil</td></tr>
</tbody></table>
<p>Nu completa rezultatul din descrierea unei soluții recomandate de producător. „Procedură disponibilă” și „procedură executată cu rezultat” sunt stări diferite. Un caz cu informații lipsă rămâne util dacă limitele sunt vizibile.</p>
<h3>6. RCA fără certitudine artificială</h3>
<p>Root cause analysis caută o explicație susținută care permite prevenirea recurenței. Întrebările repetate „de ce?” pot organiza investigația, dar nu creează dovezi. O poveste coerentă poate fi greșită dacă sare peste o variabilă nemăsurată.</p>
<p>Separă declanșatorul de condițiile favorizante și de bariera care nu a funcționat. De exemplu, o solicitare mecanică poate expune o conexiune vulnerabilă, iar lipsa unui test după montaj poate permite recurența. Nu reduce analiza la „operatorul a greșit” dacă sistemul și verificările au permis aceeași eroare.</p>
<h3>Laborator și evaluare</h3>
<p>Alege două dintre cazuri și completează fișa. Marchează explicit ce provine din sursa publică și ce este propunerea ta pentru o probă locală. Pentru experimentul FIRST, explică diferența dintre impresia operatorului și metrica măsurată. Pentru scenariul APK, separă recuperarea aplicației de recuperarea codului sursă.</p>
<p><strong>Execuție locală:</strong> cazurile nu au fost reproduse pe hardware. Nu sunt inventate capturi, măsurători sau certificate de remediere. Predarea trebuie să permită altui coleg să identifice sursa fiecărei afirmații și întrebările rămase.</p>
<p><strong>Stare editorială:</strong> CSE-33 RO, 18 decembrie 2026. Cazuri publice și scenarii delimitate; reproducerea, colecția de cazuri observate și media proprie rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. EN ulterior.</p>
</section>
</article>$batch$) where project_id='ftc-main' and id=999530;
update public.atlas_translations set value=$batch$<blockquote data-cse-translation-status="CSE-33-pending"><p><strong>Romanian expansion available.</strong> CSE-33 documentation has been added in Romanian. The earlier English revision below does not include this expansion; device validation remains pending. The published capstone is not an administered examination.</p></blockquote>
$batch$||value where project_id='ftc-main' and entity_type='node' and entity_id=999530 and field_name='content' and language='en' and position('CSE-33-pending' in value)=0;
update public.atlas_nodes set content=content||$batch$
<section data-cse-module="CSE-36" data-cse-status="capstone-published-not-administered">
<h2>CSE-36 — Robot Recovery Challenge: evaluarea finală</h2>
<p>Provocarea finală verifică dacă poți continua o investigație din dovezi și poți justifica o recuperare. Nu premiază schimbarea rapidă a cât mai multor componente. Este o evaluare educațională propusă de Atlas, nu o certificare oficială FIRST, REV sau a unui robot.</p>
<p><strong>Material de lucru:</strong> <a href="https://github.com/KiyamaPaD/FTC-Programming-Atlas/blob/main/docs/cse/robot-recovery-challenge-ro.md">robot-recovery-challenge-ro.md</a>. Fișa conține dosare sintetice și criterii de evaluare. Nu are rezultate completate și nu reprezintă un examen administrat.</p>
<h3>1. Două niveluri de probă</h3>
<p>Partea documentară folosește un inventar fictiv, fragmente și condiții declarate. Partea practică, dacă este organizată, are nevoie de un robot de test identificat, un responsabil și proceduri compatibile. Rezultatul documentar nu se transformă automat în promovarea părții practice.</p>
<p>Defecțiunile de antrenament trebuie alese fără deteriorare: fișier de configurație demonstrativ, date sintetice vechi sau un dosar de loguri. Nu se creează scurtcircuite, ESD, alimentare greșită ori întreruperi de update. Dacă mediul nu permite o probă controlată, evaluarea rămâne pe documente.</p>
<h3>2. Pachetul primit</h3>
<table><thead><tr><th>Element</th><th>Ce trebuie să conțină</th><th>Ce nu presupui</th></tr></thead><tbody>
<tr><td>Inventar</td><td>Produse, versiuni cunoscute și topologie</td><td>Versiuni lipsă completate din memorie</td></tr>
<tr><td>Baseline</td><td>Configurație și artefacte cu proveniență</td><td>Că un fișier numit final este verificat</td></tr>
<tr><td>Dovezi</td><td>Loguri/observații și intervale</td><td>Că fragmentul acoperă tot incidentul</td></tr>
<tr><td>Restricții</td><td>Operații și condiții permise</td><td>Că orice recovery de pe internet se aplică</td></tr>
</tbody></table>
<p>Dacă pachetul este incomplet, identificarea informației lipsă face parte din evaluare. Nu trebuie să ghicești o cauză pentru a produce un raport aparent încheiat. Un plan de verificare precis poate fi răspunsul corect la un dosar insuficient.</p>
<h3>3. Dosarul A: eroare de bind</h3>
<p>Primești numai fragmentul sintetic <code>java.net.BindException: Address already in use</code>. Nu există portul sau proprietarul listener-ului. Folosește CSE-19 și CSE-22 pentru a explica ce se știe, ce lipsește și ce colectare ar separa pornirea repetată de alte explicații.</p>
<p>Nu atribui eroarea unei biblioteci numai după numele ei în stack trace. Nu cere schimbarea parolei Wi-Fi pentru a elibera un endpoint local. Criteriul este alegerea stratului corect și păstrarea necunoscutelor.</p>
<h3>4. Dosarul B: identitate de modul</h3>
<p>În inventarul fictiv, configurația așteaptă un modul la ID 3, iar observația din client indică ID 4 pentru unitatea înlocuită. Nu ai o probă funcțională. Propune verificarea țintei, a compatibilității și a configurației, apoi o schimbare justificată potrivită produsului.</p>
<p>Nu deduce că modulul este defect doar din neconcordanță. Nici schimbarea ID-ului nu certifică toate canalele. CSE-28 și CSE-32 explică diferența dintre identificare și validarea funcției.</p>
<h3>5. Dosarul C: informație veche</h3>
<p>Ceasul sintetic este comun: proba a fost capturată la 100 ms și folosită la 2500 ms. Regula exercițiului acceptă maximum 1000 ms vechime. Calculează vârsta și decide dacă acea probă poate îndeplini regula. Pragul este didactic, nu limită FTC universală.</p>
<p>Răspunsul trebuie să separe invalidarea datelor de diagnosticul transportului. O observație veche nu dovedește singură pierdere Wi-Fi; CSE-23 oferă și modelul unei cozi. Definește ce condiție nouă ar permite reluarea deciziei.</p>
<h3>6. Planul intervenției</h3>
<ol><li>Identifică ținta și baseline-ul.</li><li>Salvează dovezile și descrie intervalul acoperit.</li><li>Formulează cel puțin două ipoteze unde datele permit alternative.</li><li>Alege o verificare care le diferențiază.</li><li>Propune recuperarea și revenirea documentată.</li><li>Definește probele de validare și limitele concluziei.</li></ol>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/troubleshooting-the-control-system">REV — General Troubleshooting</a> este un reper pentru restrângerea sistematică a problemei. <a href="https://swehb.nasa.gov/spaces/SWEHBVD/pages/140640400/8.5+-+SW+Failure+Modes+and+Effects+Analysis">NASA FMEA</a> este reperul conceptual pentru efecte și bariere din CSE-34. Fișa și punctajul Atlas sunt propuneri proprii.</p>
<h3>7. Rubrica propusă</h3>
<table><thead><tr><th>Categorie</th><th>Maxim</th><th>Dovadă</th></tr></thead><tbody>
<tr><td>Identificare și baseline</td><td>20</td><td>Țintă, versiuni și necunoscute explicite</td></tr>
<tr><td>Conservarea dovezilor</td><td>20</td><td>Originale, timp și acoperire</td></tr>
<tr><td>Raționament</td><td>20</td><td>Ipoteze și probă diferențiatoare</td></tr>
<tr><td>Plan de recuperare</td><td>20</td><td>Compatibilitate, efecte și revenire</td></tr>
<tr><td>Validare și predare</td><td>20</td><td>Criterii, rezultate și limite</td></tr>
</tbody></table>
<p>Pragul educațional propus este 80/100, cu respectarea criteriilor critice ale fișei. Punctajul nu compensează date inventate, modificarea țintei greșite sau o intervenție care distruge dovada fără justificare. Evaluatorul consemnează rezultatul pentru partea efectiv administrată.</p>
<h3>8. Debrief și remedierea lacunelor</h3>
<p>După evaluare, revizuiește întâi deciziile care au consumat informație ori au lărgit problema. Leagă fiecare lacună de lecția necesară și repetă numai proba relevantă. Nu cere refacerea tuturor capitolelor pentru o eroare izolată de interpretare.</p>
<p>O reușită pe o singură configurație nu certifică orice model sau firmware. Fișa finală trebuie să spună ce a fost analizat, ce s-a executat și în ce condiții. Publicarea rubricii nu înseamnă că echipa sau robotul a promovat-o.</p>
<h3>Închiderea ramurii RO</h3>
<p>CSE-36 închide lista celor 36 de teme ale roadmap-ului. Închiderea editorială a nucleelor RO este distinctă de auditul complet, traducerea EN și validările hardware/media rămase, inclusiv tururile condiționate de versiune. Inventarul de închidere al repository-ului păstrează aceste diferențe.</p>
<p><strong>Stare editorială:</strong> CSE-36 RO, 18 decembrie 2026. Challenge și rubrică publicate; EXAM NOT ADMINISTERED / DEVICE VALIDATION PENDING. Nu este emisă certificare și nu este pretinsă o recuperare fizică executată. EN ulterior.</p>
</section>
$batch$ where project_id='ftc-main' and id=999586;
update public.atlas_translations set value=$batch$<blockquote data-cse-translation-status="CSE-36-pending"><p><strong>Romanian expansion available.</strong> CSE-36 documentation has been added in Romanian. The earlier English revision below does not include this expansion; device validation remains pending. The published capstone is not an administered examination.</p></blockquote>
$batch$||value where project_id='ftc-main' and entity_type='node' and entity_id=999586 and field_name='content' and language='en' and position('CSE-36-pending' in value)=0;
commit;

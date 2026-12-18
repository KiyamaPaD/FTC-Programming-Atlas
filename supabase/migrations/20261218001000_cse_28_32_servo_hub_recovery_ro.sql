begin;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999474) is distinct from 'd581c870422b357ac76665ed3d67e47a' then raise exception 'Source changed: 999474'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999490) is distinct from '8d2001d9672b5d4430f2e677d6811f9f' then raise exception 'Source changed: 999490'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999530) is distinct from 'e258282692d153834dbf197062ca137b' then raise exception 'Source changed: 999530'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999574) is distinct from '95683d702e8267de0bc42bd2c2b20307' then raise exception 'Source changed: 999574'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999586) is distinct from '7080a8416b790ea93525eb6c745257cc' then raise exception 'Source changed: 999586'; end if; end $guard$;
update public.atlas_nodes set content=content||$batch$
<section data-cse-module="CSE-28" data-cse-status="documented-servo-hub-integration-device-validation-pending">
<h2>CSE-28 — REV Servo Hub și integrarea servourilor</h2>
<p>Servo Hub combină controlul canalelor cu distribuția de putere, dar nu elimină necesitatea unui buget electric și a unei configurații corecte. Un servo care primește comandă nu este automat alimentat în condițiile necesare, iar un LED de canal nu măsoară unghiul real al mecanismului.</p>
<p><strong>Prerechizite:</strong> CSE-27 din această lecție pentru semnal și moduri; <a href="https://ftcprogrammingatlas.com/node/999490">CSE-05</a> pentru alimentare. La final poți documenta topologia FTC, compatibilitatea versiunilor, adresele și comportamentul la disable. Capitolul nu introduce API-uri REVLib în cod FTC.</p>
<h3>1. Rolul dispozitivului și transportul</h3>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub">REV — Servo Hub</a> documentează șase canale și utilizarea în ecosistemele DUO/ION, cu USB, RS485 și CAN. Pentru integrarea cu Control Hub folosește ruta FTC/RS485, nu schema FRC/CAN. Un exemplu pentru roboRIO nu este o procedură FTC doar pentru că dispozitivul are același nume.</p>
<p>Desenează topologia reală: sursă, Servo Hub, Control Hub, Expansion Hub dacă există și servourile pe canale. Separă traseul de comunicație de cel de putere. Astfel, un eșec al unui canal poate fi investigat fără să declari că întreaga comunicație a dispărut.</p>
<h3>2. Funcții disponibile versus funcții viitoare</h3>
<p>Pagina de prezentare delimitează măsurarea curentului pe canal și comutarea puterii ca funcții accesibile prin RHC2/REVLib, fără acces prin FTC SDK în documentația consultată. Tensiunea configurabilă este marcată ca funcție viitoare. Nu transformăm specificația unei capabilități într-un control runtime garantat în proiectul FTC.</p>
<p>La fiecare funcție notează: produs, firmware, client, SDK și metoda de acces. Dacă un buton există în clientul de service, nu rezultă că poți apela aceeași funcție din Java pe robot. Dacă un exemplu online folosește un enum REVLib, verifică platforma înainte de copiere.</p>
<h3>3. Cablarea se verifică prin marcaje</h3>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub/servo-hub-wiring">REV — Servo Hub Wiring</a> arată orientarea pinilor și faptul că grupurile 0–2 și 3–5 sunt oglindite fizic. Masa este către marginea exterioară, semnalul către centru în schema produsului. Verifică marcajele și perspectiva unității, fără să copiezi orientarea primului grup pe al doilea.</p>
<p>În fișă păstrează canalul, numele logic, modelul servo-ului și modul său. O eroare de nume în configurație și un conector inversat sunt probleme diferite. Pregătește cablarea cu alimentarea oprită și verifică fixarea înainte de activarea ieșirilor.</p>
<h3>4. ID și configurație FTC</h3>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub/configuring-the-servo-hub-with-a-control-hub">Ghidul REV de configurare</a> folosește eticheta CAN ID și pentru identificarea setată în client, cu intervalul FTC 1–10 și ID implicit 3. Cere unicitate față de celelalte Servo/Expansion Hub-uri. Eticheta din UI nu schimbă transportul FTC în CAN.</p>
<p>Ghidul pornește de la RC/DS 10.0; acesta este contextul introducerii funcției, nu recomandare de downgrade la acea versiune. Confirmă suportul în perechea RC/DS instalată. Pentru schimbarea ID-ului, urmează pregătirea documentată cu Servo Hub separat de Control Hub și ciclul de alimentare necesar.</p>
<p>Salvează configurația existentă înainte de rescanare: pagina avertizează că Scan poate afecta numele deja atribuite. După schimbarea adresei, configurația robotului și dispozitivul fizic trebuie să corespundă. Nu interpreta o adresă veche din XML ca dovadă că modulul a dispărut electric.</p>
<h3>5. Bugetul de curent</h3>
<p>Prezentarea REV indică 15 A total împărțit între canale și discută separat ratingul pinilor, aproximativ 3 A dependent de conexiune. Pragul unei protecții nu este același lucru cu ratingul conectorului. Nu folosi un prag de declanșare ca obiectiv de funcționare continuă.</p>
<p>Exemplu sintetic: șase sarcini ipotetice de câte 2 A însumează 12 A; patru sarcini de câte 4 A însumează 16 A. Al doilea total depășește 15 A, dar nici primul calcul nu certifică instalația: trebuie verificate fiecare canal, conectorul, cablul, sursa și regimul de lucru. Valorile nu sunt măsurători ale unui model de servo.</p>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub/troubleshooting">Troubleshooting Servo Hub</a> separă supracurentul pe canal de cel total. O protecție care intervine repetat cere investigarea sarcinii și cablării. Nu o trata ca reglaj normal al unei secvențe și nu provoca stall pentru a „testa limita”.</p>
<h3>6. Disable nu înseamnă același lucru pentru toate servourile</h3>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub/channel-power">REV — Channel Power</a> separă puterea de semnal și descrie Disable Behavior: alimentare păstrată fără semnal sau alimentare oprită. Pagina spune că FTC SDK nu oferă control runtime al puterii canalului în forma descrisă. Setarea persistentă trebuie documentată separat de comenzile aplicației.</p>
<p>Nu presupune că păstrarea alimentării garantează menținerea poziției. Același ghid avertizează că răspunsul fără semnal diferă între modele. Definește cerința mecanismului la disable și validează combinația concretă, fără să te bazezi pe numele unei opțiuni.</p>
<h3>7. PWM și LED de canal</h3>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub/channel-pulse">REV — Channel Pulse</a> distinge maparea pozițională de CR și intervalele configurabile. Exemplele de impulsuri nu sunt calibrare universală. Corelează setarea canalului cu modul intern al servo-ului din CSE-27.</p>
<p>LED-ul canalului reflectă comanda/starea canalului, nu feedbackul mecanic. Dacă indică o extremă și mecanismul nu ajunge, verifică alimentarea, sarcina și maparea. Nu bifa „poziție confirmată” doar pe baza culorii.</p>
<h3>Laborator pasiv și predare</h3>
<p>Construiește o fișă fictivă cu două Servo Hub-uri care au același ID. Propune ordinea identificării, salvării configurației și schimbării unei singure adrese. Apoi documentează ce probă ar confirma funcționarea canalelor, separat de simpla detectare a modulului.</p>
<p>Al doilea exercițiu folosește bugetele de curent de mai sus: explică de ce suma este necesară, dar insuficientă. <strong>Execuție hardware:</strong> neefectuată. Nu s-au schimbat ID-uri, configurații sau ieșiri. Capturile oficiale sunt legate prin surse; nu reprezintă un audit fizic propriu.</p>
<p><strong>Stare editorială:</strong> CSE-28 RO, 18 decembrie 2026. Integrare documentată; compatibilitatea pe builduri, cablarea, alimentarea și Disable Behavior pe mecanism rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. EN ulterior.</p>
</section>
$batch$ where project_id='ftc-main' and id=999474;
update public.atlas_translations set value=$batch$<blockquote data-cse-translation-status="CSE-28-pending"><p><strong>Romanian expansion available.</strong> CSE-28 documentation has been added in Romanian. The earlier English revision below does not include this expansion; device and visual validation remain pending.</p></blockquote>
$batch$||value where project_id='ftc-main' and entity_type='node' and entity_id=999474 and field_name='content' and language='en' and position('CSE-28-pending' in value)=0;
update public.atlas_nodes set content=replace(content,'</article>',$batch$
<section data-cse-module="CSE-30" data-cse-status="documented-hardware-isolation-protocol-device-validation-pending">
<h2>CSE-30 — Izolarea defectelor hardware și electrice</h2>
<p>Înlocuirea mai multor componente până când robotul pornește poate recupera funcția, dar poate pierde explicația defectului. Izolarea urmărește o întrebare mai precisă: ce condiție trebuie prezentă pentru a reproduce problema și ce verificare o separă de alternative?</p>
<p><strong>Prerechizite:</strong> CSE-05 din această lecție, <a href="https://ftcprogrammingatlas.com/node/999586">CSE-29 — LED-uri</a> și <a href="https://ftcprogrammingatlas.com/node/999574">CSE-20 — dovezi wireless</a>. Protocolul nu înlocuiește procedurile de măsurare electrică și limitele producătorului. Exercițiile sunt pasive, fără provocarea unui scurtcircuit, stall sau eveniment ESD.</p>
<h3>1. Definește frontiera problemei</h3>
<p>Separă robotul în alimentare, controller Android, I/O, comunicații între module și periferice. Notează ce funcționează în continuare. Dacă DS comunică, dar un modul nu răspunde, investigația nu începe automat cu parola Wi-Fi. Dacă un singur canal cade, nu declara întreaga sursă defectă fără verificare.</p>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/troubleshooting-the-control-system">REV — General Troubleshooting</a> tratează indicatorii ca puncte de pornire și cere un flux care restrânge posibilitățile. Un cod de stare poate orienta către o categorie, fără să identifice componenta exactă. Această distincție este baza protocolului.</p>
<h3>2. Păstrează starea și configurația</h3>
<p>Fotografiază cablarea relevantă, etichetează cablurile și păstrează configurația robotului înainte de modificare. Înregistrează bateria, dispozitivele și versiunile, porturile și sarcina activă. O eroare nouă după scoaterea unui modul poate fi consecința configurației care încă îl așteaptă.</p>
<p>Salvează mesajele și logurile din intervalul inițial. După o intervenție, începe un rând nou în cronologie. Nu combina tensiunea citită după recuperare cu momentul căderii ca și cum ar fi aceeași măsurătoare.</p>
<h3>3. Inspecția fără operarea mecanismului</h3>
<p>Cu alimentarea oprită, verifică fixarea conectorilor, izolarea, cablurile prinse și traseele solicitate mecanic. Folosește marcajele pinilor și schema produsului. Un cablu cu aceeași carcasă nu este automat corect electric sau funcțional pentru alt port.</p>
<p>Nu confunda o inspecție vizuală favorabilă cu o probă sub sarcină. O conexiune intermitentă poate părea bună în repaus. În același timp, nu reproduce problema prin mișcarea cablurilor lângă mecanisme active; pregătește o probă controlată care respectă procedura de service și condițiile mecanice.</p>
<h3>4. Matricea de izolare</h3>
<table><thead><tr><th>Observație</th><th>Variabilă de separat</th><th>Dovadă necesară</th></tr></thead><tbody>
<tr><td>Defectul urmează cablul schimbat</td><td>Cablu versus port</td><td>Aceeași sarcină și același dispozitiv</td></tr>
<tr><td>Defectul rămâne pe un port</td><td>Port versus configurație</td><td>Nume/parametri și periferic confirmat</td></tr>
<tr><td>Apare la pornirea mecanismului</td><td>Putere, vibrație, software</td><td>Cronologie și măsurători separate</td></tr>
<tr><td>Dispare la scoaterea unui periferic</td><td>Periferic, cablu, trafic, alimentare</td><td>Repetare cu variabile documentate</td></tr>
</tbody></table>
<p>„Urmează cablul” este o concluzie susținută numai dacă mutarea nu a schimbat și portul, adaptorul sau sarcina în mod necontrolat. Scrie exact ce ai păstrat. Nu atribui efectul primei componente schimbate într-un grup de trei.</p>
<h3>5. Configurația minimă</h3>
<p>Pregătește o configurație de service care conține doar funcțiile necesare întrebării. Pentru o problemă de detectare a modulului, nu ai nevoie automat de rutina completă de autonomie. Pentru o problemă sub sarcină, simpla pornire fără periferice poate testa doar o parte a lanțului.</p>
<p>Eliminarea unor componente poate produce erori așteptate de hardwareMap. Documentează diferența dintre o eroare indusă de test și defectul inițial. Nu interpreta dispariția aplicației din cauza unui nume lipsă ca dovadă că modulul scos era defect.</p>
<p>Dacă separi un grup mare în două, păstrează dependențele de alimentare și comunicație. Scoaterea unui nod dintr-un lanț poate afecta dispozitivele de după el. Un test de jumătate de sistem trebuie să aibă o topologie funcțională cunoscută.</p>
<h3>6. Expansiune și periferice</h3>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/expansion-hub-troubleshooting">REV — Expansion Hub Troubleshooting</a> pornește de la alimentare, LED, mesaje și comunicația între hub-uri. Folosește CSE-03 pentru topologia RS485 și identificarea modulelor. Adresa, cablul și alimentarea sunt verificări distincte.</p>
<p>La un dispozitiv USB, păstrează portul și adaptorul în inventar. La un senzor, păstrează bus-ul și tipul de driver configurat. „Am schimbat senzorul” nu descrie complet experimentul dacă ai schimbat și cablul, alimentarea sau portul.</p>
<h3>7. Separă brownout, ESD și defectul software</h3>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/control-hub-troubleshooting">REV — Control Hub Troubleshooting</a> recomandă căutarea tiparelor, inclusiv problemele asociate pornirii mecanismelor, și avertizează asupra confuziei dintre corelație și cauză. Folosește datele de alimentare, LED și proces împreună; nu completa o cădere de tensiune care nu a fost observată.</p>
<p>CSE-20 explică avertismentul specific ESD/USB și limitele atribuirii unei deconectări. O schimbare care reduce frecvența problemei este utilă, dar nu trebuie raportată drept demonstrație completă a cauzei. Păstrează și alternativele compatibile cu datele.</p>
<h3>8. Înlocuirea controlată</h3>
<ol><li>Identifică piesa originală și compatibilitatea înlocuitorului.</li><li>Notează starea înainte de schimbare.</li><li>Modifică un singur element sau un grup justificat.</li><li>Repetă aceeași probă și înregistrează rezultatul.</li><li>Revino la configurația precedentă numai unde proba poate fi făcută în condiții potrivite.</li><li>Separă recuperarea funcției de concluzia asupra piesei.</li></ol>
<p>Nu muta o piesă suspectă de defect electric pe un sistem cunoscut bun doar pentru a vedea dacă îl afectează. Înlocuitorul nu trebuie expus unei condiții de alimentare sau unui scurt încă neclarificat. Escalarea către service este un rezultat legitim când proba nu poate fi făcută controlat.</p>
<h3>9. Criteriul de închidere</h3>
<p>O reușită la prima pornire este o probă, nu întreaga validare. Definește ciclurile relevante: pornire, funcție, oprire, reconectare și repetare în condițiile documentate. Nu declara compatibilitate cu sarcina din meci pe baza unui test fără mecanism.</p>
<p>Raportul trebuie să spună ce a fost reparat, ce verificări au trecut și ce rămâne neobservat. Păstrează configurația finală și motivul fiecărei modificări, astfel încât alt membru să nu refacă accidental montajul inițial.</p>
<h3>Laborator pasiv</h3>
<p>Dosar fictiv: problema dispare după schimbarea simultană a bateriei, cablului și portului. Scrie concluzia permisă și trei probe care ar separa factorii. Dosar suplimentar: scoaterea unui modul generează imediat o eroare de configurație. Explică de ce noul mesaj nu identifică automat defectul inițial.</p>
<p><strong>Execuție hardware:</strong> neefectuată. Nu s-au deconectat periferice sau schimbat surse. Planurile trebuie să includă starea inițială, condițiile probei și revenirea documentată.</p>
<p><strong>Stare editorială:</strong> CSE-30 RO, 18 decembrie 2026. Protocol de izolare documentat; măsurătorile, probele electrice și confirmarea pe dispozitive rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. EN ulterior.</p>
</section>
</article>$batch$) where project_id='ftc-main' and id=999490;
update public.atlas_translations set value=$batch$<blockquote data-cse-translation-status="CSE-30-pending"><p><strong>Romanian expansion available.</strong> CSE-30 documentation has been added in Romanian. The earlier English revision below does not include this expansion; device and visual validation remain pending.</p></blockquote>
$batch$||value where project_id='ftc-main' and entity_type='node' and entity_id=999490 and field_name='content' and language='en' and position('CSE-30-pending' in value)=0;
update public.atlas_nodes set content=replace(content,'</article>',$batch$
<section data-cse-module="CSE-31" data-cse-status="documented-software-recovery-decision-flow-device-validation-pending">
<h2>CSE-31 — Recuperarea aplicației RC și a ciclurilor de pornire</h2>
<p>Recuperarea trebuie să spună ce strat este afectat. Relansarea aplicației, revenirea la un APK anterior și recuperarea sistemului de operare au efecte diferite. Un protocol bun încearcă să restabilească funcția fără să piardă identitatea buildului, configurațiile sau dovezile problemei inițiale.</p>
<p><strong>Prerechizite:</strong> CSE-10, CSE-19 și CSE-22 din această lecție; <a href="https://ftcprogrammingatlas.com/node/999493">CSE-14–15</a> pentru recovery și baseline; <a href="https://ftcprogrammingatlas.com/node/999531">CSE-24</a> pentru APK și semnătură. Nu este publicată o secvență universală de taste Android pentru orice produs REV.</p>
<h3>1. Alege nivelul de investigație</h3>
<table><thead><tr><th>Ce observi</th><th>Ce investighezi întâi</th><th>Ce nu rezultă automat</th></tr></thead><tbody>
<tr><td>ADB disponibil, RC cade</td><td>Procesul, excepția și buildul RC</td><td>OS corupt</td></tr>
<tr><td>Consola răspunde, un serviciu web nu pornește</td><td>Serviciul și endpoint-ul local</td><td>Wi-Fi defect</td></tr>
<tr><td>PID-ul RC se schimbă</td><td>Restartul procesului</td><td>Reboot complet</td></tr>
<tr><td>Nicio cale normală de service</td><td>Alimentare, produs și procedura oficială</td><td>Necesitatea unui firmware ales la întâmplare</td></tr>
</tbody></table>
<p>O cale de acces funcțională este o resursă pentru diagnostic. Păstreaz-o și folosește-o pentru colectare. Nu o închide printr-un reset înainte de a nota ce ai putea pierde.</p>
<h3>2. Pachetul minim înainte de intervenție</h3>
<p>Salvează excepția completă, mesajele dinainte, intervalul și identitatea procesului. Păstrează APK-ul relevant, commitul și configurația activă. Dacă nu ai o informație, marcheaz-o necunoscută; nu completa versiunea instalată din release notes.</p>
<p><a href="https://developer.android.com/tools/adb">Android — ADB</a> oferă accesul la ținta selectată; CSE-21 separă clientul, serverul și daemonul. O comandă care repornește serverul ADB de pe calculator nu repornește RC. CSE-22 descrie exportul logurilor fără curățarea lor ca prim pas.</p>
<h3>3. Modul de dezvoltare schimbă planul</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/ftc_sdk/updating/rc_app/Updating-the-RC-App.html">FIRST — Updating the RC App</a> distinge Android Studio de Blocks/OnBot Java. La Android Studio, TeamCode este inclus în aplicația construită. Înlocuirea ei cu APK-ul standard printr-un client de update înlocuiește și codul inclus; actualizarea proiectului se face în fluxul Android Studio.</p>
<p>La Blocks/OnBot Java, programele sunt gestionate separat de APK în modelul descris de FIRST. Nici această distincție nu anulează necesitatea copiei și inventarului. Alege procedura pentru mediul real, fără să aplici aceeași instrucțiune de reinstall tuturor echipelor.</p>
<p>Dosar fictiv: după instalarea unui APK standard, aplicația pornește, dar OpMode-urile echipei lipsesc. Aceasta poate fi o consecință a artefactului instalat, nu dovada că sursele Git au fost șterse. Verifică sursa și APK-ul potrivit înainte de altă intervenție.</p>
<h3>4. Restart, reinstall și restore</h3>
<p>Restartul încearcă o nouă instanță. Reinstall înlocuiește ori reinstalează un artefact, în condițiile platformei. Restore aplică o copie cu acoperire definită. Niciuna nu este sinonimă cu repararea cauzei. Un crash repetabil poate reapărea imediat după restart dacă buildul și condiția rămân aceleași.</p>
<p><a href="https://docs.revrobotics.com/rev-hardware-client/duo/control-hub/restore">REV — Restoring Control Hub Data</a> documentează copia și restaurarea fișierelor în fluxul clientului respectiv. Nu este o imagine completă Android și nu înlocuiește automat sursa Android Studio. Identifică generația clientului și verifică arhiva efectivă înainte de utilizare.</p>
<p>Ștergerea datelor aplicației și dezinstalarea pot modifica starea pe care vrei să o investighezi sau restaurezi. Nu le folosi pentru a forța o pornire fără un plan pentru date și configurații. CSE-09 și CSE-15 explică diferențele de acoperire.</p>
<h3>5. Rollback-ul controlat</h3>
<ol><li>Identifică versiunea și artefactul cunoscut funcțional.</li><li>Verifică proveniența, semnătura și condițiile de instalare.</li><li>Păstrează starea curentă și copia necesară revenirii.</li><li>Aplică procedura potrivită mediului de dezvoltare.</li><li>Confirmă versiunea efectiv instalată și configurația activă.</li><li>Repetă proba care a expus problema, în condiții definite.</li></ol>
<p>Un APK vechi cu date noi nu este automat o combinație validă. Dacă compatibilitatea datelor nu este cunoscută, marcheaz-o și folosește procedura suportată. Nu promite revenire completă doar fiindcă ai păstrat un fișier executabil.</p>
<h3>6. RC, OS și firmware rămân distincte</h3>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-robot-controller-application">REV — Updating RC</a> cere coordonarea versiunilor RC/DS. <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-operating-system">Updating OS</a> descrie un proces diferit, cu produs țintă și alimentare păstrată. <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-firmware">Updating Firmware</a> tratează placa I/O, inclusiv cea integrată în Control Hub.</p>
<p>Nu instala o imagine OS ca remediu implicit pentru un serviciu care încearcă de două ori același bind. Nu aplica recovery ION la DUO. Un produs vechi sau o revizie neacoperită de ghid necesită procedura sa, nu o extrapolare din capturile unui model nou.</p>
<p>Dacă un update este în curs, urmează indicațiile oficiale de finalizare. Recuperarea unei instalări întrerupte este o problemă specifică produsului. Nu provoca întreruperea ca laborator și nu inventa o combinație de butoane pentru a demonstra că „merge recovery”.</p>
<h3>7. Când problema revine</h3>
<p>Compară prima pornire și relansările: același build, aceeași operație, aceleași date? Un nou PID arată o nouă instanță în contextul observat. Frecvența relansării nu identifică singură mecanismul de supraveghere.</p>
<p>Pentru un bind eșuat, CSE-19 cere endpoint și proprietar. Pentru memorie sau ANR, CSE-23 cere contextul resurselor. Nu comprima toate aceste ramuri în „reinstalează RC”. Alege următoarea probă în funcție de dovezi.</p>
<h3>8. Validarea după recuperare</h3>
<p>Confirmă pornirea stabilă, accesul de service, comunicația DS, configurația hardware și funcțiile necesare. Verifică repetarea ciclului de pornire și oprire relevant. Un ecran principal fără eroare nu certifică toate OpMode-urile sau toate perifericele.</p>
<p>Raportul trebuie să separe: acces recuperat, cauză susținută, remediere aplicată și probe trecute. Dacă ai numai primul rezultat, spune asta. Păstrează și problemele rămase pentru continuare.</p>
<h3>Laborator pasiv</h3>
<p>Analizează trei fișe fictive: RC cade cu stack trace, RC pornește după un APK standard dar lipsesc OpMode-uri, iar OS-ul nu ajunge la o cale normală de service. Pentru fiecare alege stratul, copia necesară și procedura de căutat. Explică de ce nu au aceeași remediere.</p>
<p><strong>Execuție hardware:</strong> neefectuată. Nu s-au repornit dispozitive, instalat APK-uri sau aplicat restore/recovery. Exercițiul păstrează necunoscutele și cere un criteriu de succes pentru fiecare intervenție propusă.</p>
<p><strong>Stare editorială:</strong> CSE-31 RO, 18 decembrie 2026. Flux de decizie documentat; reinstalarea, rollback-ul, recovery-ul oficial pe produs și validarea funcțională rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. EN ulterior.</p>
</section>
</article>$batch$) where project_id='ftc-main' and id=999530;
update public.atlas_translations set value=$batch$<blockquote data-cse-translation-status="CSE-31-pending"><p><strong>Romanian expansion available.</strong> CSE-31 documentation has been added in Romanian. The earlier English revision below does not include this expansion; device and visual validation remain pending.</p></blockquote>
$batch$||value where project_id='ftc-main' and entity_type='node' and entity_id=999530 and field_name='content' and language='en' and position('CSE-31-pending' in value)=0;
update public.atlas_nodes set content=replace(content,'</article>',$batch$
<section data-cse-module="CSE-32" data-cse-status="documented-communication-recovery-device-validation-pending">
<h2>CSE-32 — Recuperarea comunicațiilor: Wi-Fi, IP, DS/RC și magistrale</h2>
<p>Robotul conține mai multe rețele de comunicație cu identități și condiții diferite. Un IP, o adresă de modul și o adresă I2C nu se înlocuiesc între ele. Recuperarea începe prin identificarea legăturii afectate, apoi verifică starea înainte de schimbări.</p>
<p><strong>Prerechizite:</strong> CSE-16–20 din această lecție, <a href="https://ftcprogrammingatlas.com/node/999529">CSE-03 — RS485</a> și <a href="https://ftcprogrammingatlas.com/node/999474">CSE-28 — Servo Hub</a>. Protocolul folosește pașii oficiali pentru produs; nu scanează rețele străine și nu schimbă configurații în această etapă.</p>
<h3>1. Alege legătura</h3>
<table><thead><tr><th>Legătură</th><th>Identificare relevantă</th><th>Funcție de verificat</th></tr></thead><tbody>
<tr><td>Client–Control Hub Wi-Fi</td><td>SSID, asociere, bandă/canal</td><td>Acces la rețeaua țintei</td></tr>
<tr><td>IP și serviciu</td><td>IP, rută, protocol, port, cale</td><td>Operația serviciului</td></tr>
<tr><td>DS–RC</td><td>Ținta selectată și versiunile aplicațiilor</td><td>Comunicația de operare</td></tr>
<tr><td>RS485</td><td>Topologie și ID-uri de module</td><td>Răspunsul modulului configurat</td></tr>
<tr><td>I2C</td><td>Bus, adresă, driver</td><td>Citirea senzorului corect</td></tr>
</tbody></table>
<p>În fișă, scrie și ce a rămas funcțional. O consolă care răspunde poate ajuta investigarea unui modul local, dar nu certifică RS485. Un senzor care răspunde nu demonstrează pairing DS–RC. Fiecare probă are o frontieră.</p>
<h3>2. Wi-Fi: ținta efectivă</h3>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/ch-wifi">REV — Managing Wi-Fi</a> documentează access point-ul Control Hub, consola și resetarea setărilor Wi-Fi. Folosește CSE-17 pentru procedura completă și condițiile ei. Confirmă rețeaua curentă și credențiala înainte să inițiezi resetarea.</p>
<p>Păstrează SSID-ul observat și momentul. Dacă un calculator a revenit la altă rețea memorată, accesul către IP-ul local al robotului poate fi afectat fără ca hub-ul să fi fost oprit. Nu numi această observație o defecțiune a tuturor serviciilor.</p>
<p>După schimbarea numelui sau parolei, reconectarea clienților este o etapă a procedurii. După resetarea documentată, banda poate reveni la 2,4 GHz. Verifică configurația nouă în loc să păstrezi implicit valorile de dinainte.</p>
<h3>3. IP, port și URL</h3>
<p><a href="https://docs.revrobotics.com/duo-control/menu/control-hub-gs/connect-to-the-control-hub-robot-control-console">REV — Connect to the Robot Controller Console</a> indică pentru metoda Wi-Fi <code>http://192.168.43.1:8080/</code>. Este acces local; lipsa internetului prin acea rețea nu împiedică în sine consola. Alte căi de service se verifică prin documentația lor.</p>
<p>Dacă pagina nu apare, separă asocierea, configurația IP, ruta și serviciul. Nu folosi <code>/8080</code> ca înlocuitor al portului <code>:8080</code>. Un răspuns HTTP cu o eroare de resursă și imposibilitatea de a stabili comunicația sunt observații diferite.</p>
<p>Un conflict de bind se investighează pe gazda serviciului, conform CSE-19. Schimbarea canalului radio nu eliberează automat un listener ocupat. O pagină servită de o instanță existentă nu dovedește că a doua instanță a pornit corect.</p>
<h3>4. DS și RC</h3>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-robot-controller-application">REV — Updating RC</a> cere coordonarea versiunilor RC/DS. Citește versiunile instalate, nu doar numele fișierelor descărcate. Confirmă că DS este conectat la robotul intenționat.</p>
<p>Accesul laptopului la consolă și comunicația aplicației DS sunt verificări distincte. După recuperare, confirmă configurația și starea de operare fără să presupui că o reconectare reface intenția operatorului. Rutinele trebuie să ceară condițiile potrivite înainte de reluarea acțiunilor.</p>
<h3>5. RS485: topologie și identitate</h3>
<p>Compară schema fizică cu inventarul: modul, alimentare, cablu și ID. Două module cu aceeași identitate pot produce ambiguități de configurare. Pentru Servo Hub, ghidul de integrare folosește eticheta CAN ID în client chiar când topologia FTC este RS485; CSE-28 explică această diferență.</p>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/expansion-hub-troubleshooting">REV — Expansion Hub Troubleshooting</a> cere observarea LED-ului, mesajelor și a comunicației între hub-uri. Folosește aceste observații înainte să schimbi firmware-ul. Dacă ID-ul fizic s-a schimbat, configurația veche nu se actualizează prin simpla păstrare a numelui dispozitivului.</p>
<p>Documentează modificarea cablării cu alimentarea oprită și păstrează traseul lanțului. Scoaterea unui modul poate afecta și nodurile conectate prin el. Un test trebuie să aibă o topologie validă, nu doar mai puține piese.</p>
<h3>6. I2C: bus-ul face parte din identitate</h3>
<p><a href="https://docs.revrobotics.com/duo-control/sensors/i2c">REV — I2C</a> explică faptul că fiecare port I2C al hub-ului este un bus separat și cere adrese unice pe același bus. Două dispozitive cu aceeași adresă pot necesita bus-uri diferite. Verifică adresa și driverul modelului, fără să copiezi valoarea altui senzor.</p>
<p>Exemplu sintetic: senzorii A și B au aceeași adresă numerică. Dacă sunt pe același bus al aceluiași modul, inventarul arată un conflict posibil. Dacă sunt pe bus-uri diferite, simpla egalitate numerică nu este aceeași problemă. Adresa din alt hub trebuie păstrată în propriul context.</p>
<p>Nu presupune că orice senzor permite schimbarea adresei. O opțiune dintr-un driver nu certifică suportul fizic. Confirmă și reprezentarea adresei din documentație înainte să compari numere scrise în convenții diferite. Nu efectua scrieri către registre necunoscute pentru a „reseta bus-ul”.</p>
<h3>7. Datele pot fi vechi chiar dacă legătura revine</h3>
<p>După reconectare, verifică prospețimea probei și identitatea sursei. Un cache sau ultimul rezultat poate rămâne disponibil fără o citire nouă. Nu activa o decizie critică dintr-o observație a cărei vârstă nu este cunoscută.</p>
<p>Separă valoarea, momentul capturii și momentul utilizării. CSE-18 și CSE-23 explică latența și coada. Un timeout local protejează secvența, fără să diagnosticheze automat rețeaua. Pentru comenzi, definește explicit condițiile reluării.</p>
<h3>8. Protocolul de recuperare</h3>
<ol><li>Salvează mesajele, topologia și configurația.</li><li>Identifică legătura și ținta afectate.</li><li>Verifică alimentarea și identificatorii acelei legături.</li><li>Aplică o singură schimbare justificată sau procedura oficială potrivită.</li><li>Confirmă comunicarea și configurația efectivă.</li><li>Verifică date noi și funcția finală, apoi documentează repetarea.</li></ol>
<p>Un reset global poate schimba mai multe legături și poate șterge contextul investigației. Recuperarea rapidă trebuie consemnată ca atare, fără o cauză inventată. Dacă accesul revine, păstrează verificarea funcțională ca etapă separată.</p>
<h3>Laborator pasiv</h3>
<p>Completează patru dosare fictive: laptop pe alt SSID, adresă de modul schimbată fără actualizarea configurației, două adrese I2C identice pe același bus și serviciu web cu bind eșuat. Pentru fiecare, alege stratul corect și explică de ce o resetare Wi-Fi nu este remediere universală.</p>
<p><strong>Execuție hardware:</strong> neefectuată. Nu s-au scanat rețele, schimbat ID-uri, adrese sau drivere. Exercițiul verifică raționamentul pe inventar și pregătește probele, fără să pretindă rezultate fizice.</p>
<p><strong>Stare editorială:</strong> CSE-32 RO, 18 decembrie 2026. Protocol integrat documentar; reconectarea, identificatorii, prospețimea datelor și validarea end-to-end rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. EN ulterior. Ultimul lot: CSE-33–36.</p>
</section>
</article>$batch$) where project_id='ftc-main' and id=999574;
update public.atlas_translations set value=$batch$<blockquote data-cse-translation-status="CSE-32-pending"><p><strong>Romanian expansion available.</strong> CSE-32 documentation has been added in Romanian. The earlier English revision below does not include this expansion; device and visual validation remain pending.</p></blockquote>
$batch$||value where project_id='ftc-main' and entity_type='node' and entity_id=999574 and field_name='content' and language='en' and position('CSE-32-pending' in value)=0;
update public.atlas_nodes set content=content||$batch$
<section data-cse-module="CSE-29" data-cse-status="documented-led-catalog-versioned-device-validation-pending">
<h2>CSE-29 — Catalog de LED-uri: produs, versiune și secvență</h2>
<p>O culoare fără identitatea LED-ului și momentul observării este o descriere incompletă. Catalogul de aici acoperă reperele documentate pentru Control Hub, Expansion Hub, Driver Hub și Servo Hub. Nu este declarată o enciclopedie vizuală complet validată pentru toate produsele și versiunile existente.</p>
<p><strong>Obiectiv:</strong> să treci de la „lumina e albastră” la o observație pe care alt coleg o poate interpreta: produs, LED, culoare, continuu/intermitent, secvență, context și versiune. Pentru diagnostic folosește și <a href="https://ftcprogrammingatlas.com/node/999490">CSE-30</a>, fără să alegi o remediere numai după culoare.</p>
<h3>1. Condițiile tabelului DUO</h3>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/led-blink-codes">REV — Status LED Blink Codes</a> condiționează tabelul Control Hub de RC 6.0+ și OS-ul curent al ghidului; pentru RC 5.5 sau mai vechi trimite la modelul Expansion Hub. Secțiunea EH este pentru firmware 1.7.0+. La Driver Hub contează LED-ul A, B sau de baterie.</p>
<table><thead><tr><th>Dispozitiv / LED</th><th>Observație</th><th>Reper documentat</th></tr></thead><tbody>
<tr><td>CH</td><td>Albastru continuu</td><td>Inițializare ori comunicație așteptată, după context</td></tr>
<tr><td>CH</td><td>Verde continuu</td><td>Comunicație activă cu platforma Android</td></tr>
<tr><td>CH / EH</td><td>Albastru intermitent</td><td>Timeout keep-alive</td></tr>
<tr><td>CH / EH</td><td>Portocaliu intermitent</td><td>Alimentare joasă; poate include alimentarea numai USB</td></tr>
<tr><td>CH, procedura benzii</td><td>Magenta / galben intermitent</td><td>Trecere la 5 GHz / 2,4 GHz</td></tr>
<tr><td>EH</td><td>Albastru continuu</td><td>Inițializare / așteptare RC</td></tr>
<tr><td>EH</td><td>Verde cu flash-uri albastre</td><td>Comunicație; numărul flash-urilor indică adresa</td></tr>
<tr><td>DH, LED A</td><td>Alb intermitent</td><td>Boot OS</td></tr>
<tr><td>DH, LED B</td><td>Verde continuu</td><td>Dispozitiv pornit</td></tr>
<tr><td>DH, baterie</td><td>Roșu intermitent / continuu</td><td>Încărcare / încărcare finalizată</td></tr>
</tbody></table>
<p>Acesta este un rezumat orientativ al sursei condiționate de versiune. Pagina include praguri și imagini pentru verificarea exactă. Nu transforma o indicație de alimentare într-o măsurare precisă a tensiunii. Nu atribui aceeași semnificație tuturor LED-urilor roșii.</p>
<h3>2. Albastrul Control Hub cere context</h3>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/control-hub-troubleshooting">REV — Control Hub Troubleshooting</a> explică albastrul continuu ca lipsă de comunicație RC–I/O și avertizează că nu identifică singur cauza. Tabelul general folosește și formulări despre așteptarea comunicației la boot/în funcționare. Păstrează formularea și contextul sursei consultate; nu o transforma automat în verdict despre Wi-Fi.</p>
<p>O fotografie imediat după alimentare și aceeași culoare persistentă după pornire nu sunt situații echivalente. Notează durata observată, ce a rămas accesibil și evenimentele din loguri. Dacă versiunea nu poate fi identificată, marchează potrivirea cu tabelul drept condiționată.</p>
<h3>3. Servo Hub: LED principal</h3>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/servo-hub/servo-hub-status-led-patterns">REV — Servo Hub Status LED Patterns</a> declară aplicabilitate pentru firmware 24.0.0+. Rezumatul urmează pagina deschisă, nu fragmentele de căutare mai vechi.</p>
<table><thead><tr><th>Model observat</th><th>Reper pentru LED principal</th></tr></thead><tbody>
<tr><td>Magenta intermitent</td><td>Alimentat, fără controller/RHC</td></tr>
<tr><td>Cyan continuu</td><td>Conectat la RHC</td></tr>
<tr><td>Verde, cu flash-uri albastre</td><td>Conectat la controller; flash-uri de adresă</td></tr>
<tr><td>Portocaliu/cyan</td><td>Tensiune joasă</td></tr>
<tr><td>Portocaliu/galben</td><td>Fault CAN</td></tr>
<tr><td>Portocaliu/magenta</td><td>Supracurent</td></tr>
</tbody></table>
<p>Sursa notează că faulturile nu sunt raportate în loguri prin RS485. Absența unui mesaj nu anulează o observație LED validă. Invers, fără identificarea transportului și firmware-ului nu presupune că ai aceeași vizibilitate ca în RHC sau într-un exemplu CAN.</p>
<h3>4. Servo Hub: LED de canal</h3>
<table><thead><tr><th>Model</th><th>Canal pozițional / CR</th></tr></thead><tbody>
<tr><td>Amber continuu</td><td>Centru / neutral</td></tr>
<tr><td>Verde intermitent / continuu</td><td>Spre maxim / maxim al comenzii</td></tr>
<tr><td>Roșu intermitent / continuu</td><td>Spre minim / minim al comenzii</td></tr>
<tr><td>Amber intermitent</td><td>Canal disabled, fără PWM</td></tr>
<tr><td>Amber rapid</td><td>Fault; necesită separarea cauzelor</td></tr>
</tbody></table>
<p>Pentru CR, interpretarea privește comanda de rotație, nu un unghi confirmat. Pentru ambele moduri, tabelul descrie starea canalului și semnalului. Nu este un encoder al mecanismului. CSE-27 și CSE-28 explică de ce puterea, semnalul și mișcarea trebuie evaluate separat.</p>
<h3>5. Cum înregistrezi o secvență</h3>
<p>Notează mai întâi produsul și LED-ul fizic. Descrie ordinea culorilor, dacă există fundal continuu și câte impulsuri apar într-un ciclu. Pentru un model cu flash-uri de adresă, numără mai multe cicluri. Dacă observația este întreruptă, păstrează necunoscut numărul în loc să ghicești.</p>
<p>Un clip scurt poate păstra ritmul mai bine decât o fotografie. Expunerea, balansul de alb și compresia pot schimba aspectul culorii. Păstrează și descrierea observatorului, lumina ambientală și reperul de timp. Nu genera o imagine ca și cum ar fi o captură reală a unui dispozitiv testat.</p>
<h3>6. Același simptom, verificări diferite</h3>
<p>Dosar fictiv A: un LED roșu continuu pe Driver Hub în timpul încărcării. Identificarea lui ca LED de baterie schimbă interpretarea față de un canal Servo Hub. Dosar B: un Servo Hub are verde, dar un canal clipește amber rapid. Starea comunicației principale și faultul canalului pot fi observații simultane.</p>
<p>Nu comprima aceste observații în „hub-ul este verde, deci totul e bine”. Identifică nivelul la care apare problema. Un tabel bun nu înlocuiește schema de putere, configurația sau logurile; ajută să alegi următoarea verificare.</p>
<h3>7. Ce rămâne pentru catalogul complet</h3>
<p>Pentru fiecare produs suplimentar trebuie adăugate sursa, versiunea și capturi proprii identificate. Nu importăm coduri ION, programatoare Axon sau alte revizii ca și cum ar fi universale. Eticheta din roadmap „Complete LED Status Encyclopedia” este obiectivul de acoperire; această etapă publică nucleul verificat documentar și limitele lui.</p>
<p>Actualizarea unei pagini de producător poate modifica formulări sau tabele. Păstrează data consultării și verifică pagina înainte de o intervenție. O contradicție între un fragment indexat și pagina curentă trebuie documentată, fără alegerea convenabilă a culorii care susține ipoteza inițială.</p>
<h3>Laborator și evaluare</h3>
<p>Completează câte o fișă pentru dosarele A și B, apoi pentru un Control Hub albastru cu versiune necunoscută. Scrie: fapt, tabel posibil, condiție lipsă, următoarea verificare. Nu efectua resetări doar pentru a produce culoarea dintr-un manual.</p>
<p><strong>Execuție hardware:</strong> neefectuată. Nu s-au observat sau fotografiat LED-uri reale în acest lot. Tabelele sunt rezumate ale documentației, iar materialele originale sunt accesibile prin legături.</p>
<p><strong>Stare editorială:</strong> CSE-29 RO, 18 decembrie 2026. Catalog documentar condiționat de versiune; acoperirea tuturor produselor, confirmarea pe firmware identificat și media proprie rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. EN ulterior.</p>
</section>
$batch$ where project_id='ftc-main' and id=999586;
update public.atlas_translations set value=$batch$<blockquote data-cse-translation-status="CSE-29-pending"><p><strong>Romanian expansion available.</strong> CSE-29 documentation has been added in Romanian. The earlier English revision below does not include this expansion; device and visual validation remain pending.</p></blockquote>
$batch$||value where project_id='ftc-main' and entity_type='node' and entity_id=999586 and field_name='content' and language='en' and position('CSE-29-pending' in value)=0;
commit;


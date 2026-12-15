begin;
do $guard$ begin
if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999586) is distinct from 'c49db7174d13cdd801c8f412c0fa0192' then raise exception 'Canonical source changed'; end if;
end $guard$;
update public.atlas_nodes set content=$cse$
<h2>Ce este FTC Control System?</h2>

<p><strong>FTC Control System</strong> este ansamblul de dispozitive și aplicații care permit driverilor și programului să controleze robotul.</p>

<p>La nivel de bază, sistemul are două părți principale:</p>

<ul>
  <li><strong>Robot Controller</strong> — partea aflată pe robot, care rulează codul și comunică cu hardware-ul;</li>
  <li><strong>Driver Station</strong> — partea aflată la driveri, de unde selectezi OpMode-ul, pornești sau oprești robotul și primești informații înapoi.</li>
</ul>

<p>În configurația modernă recomandată de FIRST, <strong>REV Control Hub</strong> îndeplinește rolul de Robot Controller, iar <strong>REV Driver Hub</strong> rulează aplicația Driver Station.</p>

<blockquote>
<p><strong>Imaginea mentală:</strong> driverul dă input pe gamepad → Driver Station transmite informația → Robot Controller rulează codul → Control Hub comandă hardware-ul → robotul se mișcă.</p>
</blockquote>

<h2>1. Robot Controller</h2>

<p><strong>Robot Controller-ul</strong> este partea care rulează efectiv programul robotului.</p>

<p>Într-un sistem bazat pe Control Hub, Robot Controller-ul este integrat direct în REV Control Hub. Asta înseamnă că același dispozitiv:</p>

<ul>
  <li>rulează aplicația / runtime-ul FTC Robot Controller;</li>
  <li>rulează OpMode-urile echipei;</li>
  <li>comunică wireless cu Driver Station;</li>
  <li>comunică direct cu motoare, servouri și senzori;</li>
  <li>poate comunica și cu un Expansion Hub pentru hardware suplimentar.</li>
</ul>

<p>Practic, Control Hub-ul este puntea dintre <strong>software</strong> și <strong>robotul fizic</strong>.</p>

<h2>2. Control Hub</h2>

<p><strong>REV Control Hub</strong> combină un computer Android integrat cu hardware-ul necesar pentru controlul robotului.</p>

<p>Pe el găsești porturi pentru mai multe categorii de dispozitive, precum:</p>

<ul>
  <li>DC motors;</li>
  <li>servos;</li>
  <li>digital devices;</li>
  <li>analog devices;</li>
  <li>I²C sensors;</li>
  <li>USB devices;</li>
  <li>conexiuni către alte module compatibile.</li>
</ul>

<p>Nu toate dispozitivele se conectează oriunde. Fiecare tip de port are un rol, iar wiring-ul și configurația software trebuie să corespundă.</p>

<h2>3. Expansion Hub</h2>

<p>Un singur Control Hub nu oferă întotdeauna suficiente porturi pentru un robot complex. În acest caz poate fi adăugat un <strong>REV Expansion Hub</strong>.</p>

<p>Expansion Hub-ul nu înlocuiește Control Hub-ul într-o configurație modernă obișnuită. Rolul lui este să extindă numărul de conexiuni disponibile pentru:</p>

<ul>
  <li>motoare;</li>
  <li>servouri;</li>
  <li>senzori;</li>
  <li>alte dispozitive compatibile.</li>
</ul>

<p>Robot Controller-ul din Control Hub comunică cu Expansion Hub-ul prin conexiunea dintre hub-uri, iar în Hardware Configuration vei putea vedea dispozitivele ambelor module.</p>

<h2>4. Driver Station</h2>

<p><strong>Driver Station</strong> este interfața dintre oameni și robot.</p>

<p>De aici echipa poate:</p>

<ul>
  <li>vedea dacă robotul este conectat;</li>
  <li>vedea starea bateriilor și alte informații de sistem;</li>
  <li>selecta un OpMode;</li>
  <li>inițializa un OpMode;</li>
  <li>porni și opri programul;</li>
  <li>folosi unul sau două gamepad-uri;</li>
  <li>vedea telemetry trimis de robot;</li>
  <li>accesa configurarea și diagnosticul sistemului.</li>
</ul>

<p>În prezent, configurația suportată oficial de FIRST folosește <strong>REV Driver Hub</strong> ca dispozitiv Driver Station. Un telefon Android poate fi legal în anumite configurații conform regulilor curente, dar FIRST precizează că doar REV Control Hub și REV Driver Hub sunt oficial suportate; dacă o echipă folosește telefoane, responsabilitatea pentru testare și troubleshooting îi aparține.</p>

<h2>5. Driver Hub</h2>

<p><strong>REV Driver Hub</strong> este un dispozitiv Android proiectat special pentru rolul de Driver Station în FTC.</p>

<p>Față de un telefon obișnuit, avantajul practic este că este construit pentru acest workflow și include porturi USB-A pentru gamepad-uri, astfel încât nu ai nevoie de adaptoare OTG doar ca să conectezi controllerele.</p>

<p>Driver Hub-ul rulează aplicația <strong>FTC Driver Station</strong>, nu codul robotului.</p>

<blockquote>
<p><strong>Control Hub = pe robot.</strong><br>
<strong>Driver Hub = la driveri.</strong></p>
</blockquote>

<h2>6. Gamepad-urile</h2>

<p>Driverii controlează robotul folosind gamepad-uri conectate la Driver Station.</p>

<p>În configurația actuală, FTC permite folosirea a până la <strong>două gamepad-uri</strong>, iar Competition Manual-ul sezonului definește modelele și condițiile permise. Pentru competiție, gamepad-urile aprobate sunt folosite în mod wired.</p>

<p>În software ele apar în mod normal ca:</p>

<ul>
  <li><code>gamepad1</code> — primul driver;</li>
  <li><code>gamepad2</code> — al doilea driver / operator.</li>
</ul>

<p>Asta permite împărțirea responsabilităților. De exemplu, un driver poate controla drivetrain-ul, iar celălalt mecanismele.</p>

<p>Gamepad-ul trebuie și asignat corect ca Driver 1 sau Driver 2 în Driver Station. Dacă un controller se deconectează, verificarea asignării este unul dintre primele lucruri de făcut.</p>

<h2>7. Cum comunică Driver Station cu robotul?</h2>

<p>Legătura dintre Driver Station și Robot Controller este wireless.</p>

<p>Cu un <strong>Control Hub</strong>, acesta funcționează ca un <strong>Wireless Access Point</strong>. Driver Station se conectează la rețeaua Wi-Fi creată de Control Hub.</p>

<p>Procesul conceptual este:</p>

<ol>
  <li>Control Hub-ul pornește și creează rețeaua sa wireless;</li>
  <li>Driver Station se conectează la acea rețea;</li>
  <li>Driver Station se asociază cu Robot Controller-ul;</li>
  <li>cele două dispozitive schimbă date în timp real;</li>
  <li>input-ul de la gamepad ajunge la OpMode;</li>
  <li>telemetry și status-ul robotului se întorc spre Driver Station.</li>
</ol>

<p>Conexiunea aceasta este critică. Dacă pierzi comunicația, driverul pierde controlul robotului chiar dacă mecanica și codul sunt perfecte.</p>

<h3>Control Hub vs. vechiul sistem cu telefon</h3>

<p>În configurația cu Control Hub se folosește tehnologie de tip <strong>Wireless Access Point</strong>. În configurațiile mai vechi în care un telefon Android funcționează ca Robot Controller, FTC Docs descrie folosirea <strong>Wi-Fi Direct</strong>.</p>

<p>Pentru un membru nou este suficient să rețină diferența de principiu: cu Control Hub, Driver Station se conectează la rețeaua creată de hub.</p>

<h2>8. Pairing — cum știe Driver Station cu ce robot vorbește?</h2>

<p>Driver Station trebuie să fie <strong>paired</strong> cu Robot Controller-ul corect.</p>

<p>Într-un atelier cu mai multe echipe sau mai multe Control Hub-uri, nu vrei ca Driver Station să controleze accidental alt robot.</p>

<p>Pairing-ul stabilește ce Robot Controller este ținta Driver Station-ului.</p>

<p>În aplicația Driver Station există opțiuni pentru metoda de pairing și pentru alegerea Robot Controller-ului. Pentru configurația standard alegi Control Hub și apoi robotul corect.</p>

<h2>9. Hardware Configuration</h2>

<p>Control Hub-ul poate detecta că există dispozitive conectate, dar programul are nevoie de o configurație logică pentru a ști <strong>ce este fiecare dispozitiv și cum se numește</strong>.</p>

<p>Aici intră <strong>Hardware Configuration</strong>.</p>

<p>Un exemplu simplu:</p>

<ol>
  <li>un motor este conectat fizic în Motor Port 0;</li>
  <li>în configurație îl numești <code>frontLeft</code>;</li>
  <li>configurația este salvată pe Robot Controller;</li>
  <li>codul cere dispozitivul cu numele <code>frontLeft</code>;</li>
  <li>SDK-ul știe ce port fizic trebuie controlat.</li>
</ol>

<p>În Java vei vedea mai târziu ceva de forma:</p>

<p><code>hardwareMap.get(DcMotor.class, "frontLeft")</code></p>

<p>Nu trebuie încă să înveți sintaxa. Important este să înțelegi maparea:</p>

<p><strong>componentă fizică → port → Hardware Configuration → nume logic → cod</strong></p>

<p>Dacă numele din configurație și numele din cod nu coincid, OpMode-ul poate da eroare la inițializare.</p>

<h2>10. Configuration file-ul trăiește pe Robot Controller</h2>

<p>Hardware Configuration-ul trebuie să existe pe Robot Controller, deoarece el este dispozitivul care controlează hardware-ul.</p>

<p>Poți însă crea și edita configurația remote din Driver Station atunci când cele două dispozitive sunt conectate.</p>

<p>Când scanezi hardware-ul, Robot Controller-ul poate detecta Control Hub-ul și, dacă este conectat corect, Expansion Hub-ul și dispozitivele asociate.</p>

<h2>11. Ce este un OpMode?</h2>

<p>Un <strong>OpMode</strong> este un program FTC pe care Driver Station îl poate selecta și rula.</p>

<p>Din perspectiva control system-ului, lifecycle-ul simplificat este:</p>

<ol>
  <li>codul este instalat / disponibil pe Robot Controller;</li>
  <li>Driver Station primește lista de OpMode-uri;</li>
  <li>driverul selectează unul;</li>
  <li>apasă <strong>INIT</strong>;</li>
  <li>robotul intră în faza de inițializare;</li>
  <li>apasă <strong>START</strong>;</li>
  <li>OpMode-ul rulează;</li>
  <li>la final sau când este necesar, programul este oprit.</li>
</ol>

<p>Tipurile de OpMode, lifecycle-ul exact și diferența dintre <code>LinearOpMode</code> și <code>OpMode</code> vor aparține secțiunii Programming. Aici vrem doar să știm unde se află programul în sistem.</p>

<h2>12. AUTO și TELEOP</h2>

<p>Într-un meci FTC există perioade în care robotul funcționează autonom și perioade în care este controlat de driveri.</p>

<p>Din perspectiva control system-ului:</p>

<ul>
  <li>în <strong>AUTO</strong>, OpMode-ul execută comportamentul programat fără input uman de control al robotului;</li>
  <li>în <strong>TELEOP</strong>, OpMode-ul citește input-ul de la gamepad-uri și transformă acel input în comenzi pentru robot.</li>
</ul>

<p>Structura exactă a meciului și regulile perioadelor le vom trata în nodul <strong>Cum funcționează un meci FTC</strong>.</p>

<h2>13. Telemetry</h2>

<p><strong>Telemetry</strong> este modul simplu prin care Robot Controller-ul poate trimite informații către Driver Station.</p>

<p>Poți afișa, de exemplu:</p>

<ul>
  <li>poziția unui encoder;</li>
  <li>starea unui senzor;</li>
  <li>valoarea unui target;</li>
  <li>mesaje de debugging;</li>
  <li>starea unui subsystem;</li>
  <li>informații despre autonomous.</li>
</ul>

<p>Conceptual:</p>

<p><strong>robot / cod → telemetry → conexiune wireless → Driver Station → driver / programator</strong></p>

<p>Este una dintre cele mai simple și utile metode de debugging înainte să intrăm în tool-uri mai avansate precum FTC Dashboard.</p>

<h2>14. Versiunile aplicațiilor contează</h2>

<p>FTC Robot Controller și FTC Driver Station evoluează odată cu SDK-ul și cu fiecare sezon.</p>

<p>FIRST recomandă menținerea sistemului într-o stare compatibilă și, foarte important, recomandă ca versiunile Robot Controller și Driver Station să aibă aceleași valori major și minor. Anumite versiuni pot folosi protocoale de comunicație incompatibile între ele.</p>

<p>Cu alte cuvinte, dacă un device este pe o versiune veche iar celălalt pe una nouă, robotul poate avea probleme chiar dacă programul echipei nu s-a schimbat.</p>

<blockquote>
<p><strong>Nu face update-uri majore în dimineața competiției fără motiv și fără timp de testare.</strong> Update → reconnect → configure → test complet.</p>
</blockquote>

<h2>15. Firmware și Android OS</h2>

<p>Control system-ul nu înseamnă doar aplicațiile FTC. Există și:</p>

<ul>
  <li>Control Hub OS / Android OS;</li>
  <li>firmware pentru hub-uri;</li>
  <li>FTC Robot Controller / SDK;</li>
  <li>FTC Driver Station.</li>
</ul>

<p>Aceste componente pot primi actualizări și bug fixes. Înainte de sezon și înainte de evenimente importante este bine să verifici documentația oficială și compatibilitatea, apoi să testezi robotul după orice update.</p>

<h2>16. Self Inspect</h2>

<p>Aplicațiile FTC includ și funcții de <strong>Self Inspect</strong>, care oferă un snapshot rapid al stării control system-ului în raport cu mai multe cerințe și recomandări FTC.</p>

<p>Self Inspect poate ajuta la verificarea unor lucruri precum:</p>

<ul>
  <li>numele dispozitivelor;</li>
  <li>starea conexiunii;</li>
  <li>Wi-Fi;</li>
  <li>anumite versiuni și setări;</li>
  <li>starea generală a Driver Station / Robot Controller.</li>
</ul>

<p>Dar Self Inspect nu înlocuiește Competition Manual-ul sau Inspection Checklist-ul.</p>

<h2>17. Operator Console</h2>

<p>Driver Hub-ul, gamepad-urile și suportul fizic pe care sunt montate formează în practică <strong>Operator Console</strong>-ul echipei.</p>

<p>Un Operator Console bun nu este doar „Driver Hub-ul ținut într-o mână și două controllere în cealaltă”.</p>

<p>Merită să fie:</p>

<ul>
  <li>rigid și ușor de transportat;</li>
  <li>organizat;</li>
  <li>cu USB-urile protejate de smucituri;</li>
  <li>cu cablurile fixate și strain-relieved;</li>
  <li>rapid de pus jos și ridicat la field;</li>
  <li>conform cu regulile sezonului.</li>
</ul>

<p>O deconectare de USB în timpul unui meci poate însemna pierderea gamepad-ului exact când ai nevoie de el.</p>

<h2>18. Ce se întâmplă când apeși un stick?</h2>

<p>Urmărim un exemplu simplu: driverul împinge stick-ul înainte în TELEOP.</p>

<ol>
  <li>gamepad-ul măsoară poziția stick-ului;</li>
  <li>Driver Station citește input-ul;</li>
  <li>valoarea este transmisă wireless către Robot Controller;</li>
  <li>OpMode-ul citește valoarea prin <code>gamepad1</code> sau <code>gamepad2</code>;</li>
  <li>codul calculează comenzile pentru drivetrain;</li>
  <li>Control Hub-ul trimite comenzile către motoare;</li>
  <li>motoarele produc mișcarea robotului;</li>
  <li>eventualele encodere / senzori oferă feedback software-ului;</li>
  <li>telemetry poate trimite informații înapoi către Driver Station.</li>
</ol>

<p>Asta este control system-ul în acțiune.</p>

<h2>19. Troubleshooting — gândește pe straturi</h2>

<p>Când robotul „nu merge”, nu schimba cod random.</p>

<p>Verifică sistemul pe straturi:</p>

<ol>
  <li><strong>Power</strong> — Control Hub-ul și Driver Station au energie?</li>
  <li><strong>Wireless</strong> — Driver Station este conectat la robotul corect?</li>
  <li><strong>Pairing</strong> — apare Robot Controller-ul corect?</li>
  <li><strong>Apps</strong> — versiunile DS și RC sunt compatibile?</li>
  <li><strong>Configuration</strong> — este activă configurația hardware corectă?</li>
  <li><strong>Hardware</strong> — cablurile și porturile sunt corecte?</li>
  <li><strong>OpMode</strong> — apare programul în listă și se inițializează?</li>
  <li><strong>Gamepads</strong> — sunt conectate și asignate?</li>
  <li><strong>Code</strong> — abia acum investighezi logica programului.</li>
</ol>

<p>Ordinea asta economisește enorm de mult timp. Foarte multe „bug-uri de programare” sunt de fapt baterii, USB-uri, configurații sau conexiuni.</p>

<h3>Localizează lipsa răspunsului fără să schimbi codul</h3>
<p>Imaginează-ți că Driver Station arată o conexiune la Control Hub-ul corect, dar Expansion Hub lipsește din detectarea hardware. Verificarea conexiunii cu Driver Station a trecut. Mai ai de separat alimentarea Expansion Hub-ului, comunicația cu modulul și configurația hardware activă.</p>
<ol><li>Înregistrează numele Robot Controller-ului conectat și configurația activă. O configurație salvată exprimă cum ar trebui să fie conectat robotul.</li><li>Verifică indicatorul de stare al Expansion Hub-ului și interpretarea pentru modelul și versiunea lui. Dacă lipsește semnalul de alimentare, inspectează traseul de putere înainte să modifici numele din cod.</li><li>Dacă modulul pare alimentat, compară configurația cu rezultatul detectării din acel moment și inspectează traseul RS-485 cu robotul oprit. Un modul lipsă la detectare justifică investigația pe acea ramură. Simptomul poate avea și alte cauze, inclusiv conectori sau probleme ale modulului.</li><li>Dacă ambele hub-uri sunt detectate, urmărește exact actuatorul și configurația lui până la numele folosit în <code>hardwareMap</code>. Verifică portul și tipul de dispozitiv înainte să rescrii logica OpMode-ului.</li></ol>
<p>Dacă Driver Station pierde conexiunea, nu mai poți folosi ecranul DS drept probă curentă despre RS-485. Pentru concluzia despre module, folosește o urmă locală care acoperă același interval sau așteaptă restabilirea conexiunii și repetă verificarea. O probă luată după reconectare descrie starea de după reconectare.</p>
<p><strong>Exersează.</strong> Dacă atât o lipsă de alimentare, cât și o legătură RS-485 lipsă pot face modulul invizibil, ce observație suplimentară ajută să le deosebești?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=control-hub-link-isolation">Încearcă lipsa de alimentare și lipsa datelor</a> · <a href="https://ftcprogrammingatlas.com/node/999585">Revino la traseele fizice ale robotului</a> · <a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/expansion-hub-troubleshooting">REV · Expansion Hub Troubleshooting</a></p>
<h2>Predarea robotului de la atelier la driver</h2>
<p>Faceți o fișă de pornire pe care o poate urma și un membru nou. Scrieți numele profilului activ, reviziile RC și DS, versiunea programului, porturile motorului și encoderului, sensul fizic și condiția de oprire. Pentru fiecare senzor, adăugați unitatea, un interval observat și ce semnal ar indica un cablu desprins sau o citire veche.</p>
<ol>
<li><strong>Cu robotul oprit:</strong> inspectați fixarea bateriei și a comutatorului, traseele cablurilor, zonele de strivire și piesele mobile. Un coleg pregătește zona și păstrează acces la oprire.</li>
<li><strong>După pornire:</strong> verificați perechea DS–RC, configurația activă și telemetria de repaus. Comparați valorile cu o stare fizică pe care o cunoașteți, de exemplu limit switch liber și apoi apăsat.</li>
<li><strong>Prima mișcare:</strong> pe un suport adecvat și cu supraveghere, probați un subsistem odată la comandă mică. Notați comanda și rezultatul fizic. Repetați după orice inversare de motoare, schimbare a transmisiei sau modificare de cablaj.</li>
<li><strong>Predare:</strong> driverul confirmă că știe să pornească și să oprească OpMode-ul, recunoaște indicațiile de eroare și poate numi versiunea testată. Păstrați ultima configurație și versiunea de cod care au trecut testul.</li>
</ol>
<p><strong>Exercițiu.</strong> Motorul se rotește, dar encoderul rămâne constant. Desenează portul de putere și cel de encoder ca două trasee. Cu robotul în stare sigură verifică portul și numele citit în software, conectorul și unitățile, apoi confirmă la viteză redusă că valoarea răspunde mișcării axului. Abia după aceea reiei calibrarea controllerului.</p>
<p><a href="https://ftc-docs.firstinspires.org/">FTC Docs · configurare și operare</a> · <a href="https://ftc-resources.firstinspires.org/ftc/team">FIRST · inspecție și depanare</a> · <a href="https://ftcprogrammingatlas.com/node/999585">Atlas · arhitectura robotului</a></p>

<h2>20. Greșeli comune</h2>

<ul>
  <li>Driver Station conectat la alt Control Hub;</li>
  <li>Robot Controller și Driver Station pe versiuni incompatibile;</li>
  <li>hardware configuration greșită sau inactivă;</li>
  <li>numele din cod nu corespund cu numele din configuration;</li>
  <li>motor sau senzor mutat pe alt port fără actualizarea configurației;</li>
  <li>gamepad neasignat ca Driver 1 / Driver 2;</li>
  <li>USB tras sau slăbit în timpul meciului;</li>
  <li>Expansion Hub fără conexiune corectă;</li>
  <li>update făcut fără retestarea întregului robot;</li>
  <li>echipa începe debugging-ul direct în cod fără să verifice power și connection.</li>
</ul>

<h2>21. Modelul mental final</h2>

<p>Nu trebuie să memorezi fiecare meniu din Driver Station. Trebuie să înțelegi responsabilitatea fiecărei părți:</p>

<ul>
  <li><strong>Gamepad</strong> — input de la driver;</li>
  <li><strong>Driver Station / Driver Hub</strong> — interfață, control și comunicație;</li>
  <li><strong>Wireless link</strong> — transportă date între driveri și robot;</li>
  <li><strong>Robot Controller / Control Hub</strong> — rulează programul;</li>
  <li><strong>Hardware Configuration</strong> — spune sistemului ce hardware există și cum se numește;</li>
  <li><strong>Expansion Hub</strong> — extinde porturile disponibile;</li>
  <li><strong>motors / servos</strong> — execută mișcarea;</li>
  <li><strong>sensors</strong> — trimit feedback;</li>
  <li><strong>telemetry</strong> — trimite informații înapoi către echipă.</li>
</ul>

<h2>De reținut</h2>

<ul>
  <li>FTC Control System are două roluri principale: <strong>Robot Controller</strong> și <strong>Driver Station</strong>.</li>
  <li>În configurația modernă, Control Hub-ul este Robot Controller-ul, iar Driver Hub-ul rulează Driver Station.</li>
  <li>Control Hub-ul creează rețeaua wireless la care se conectează Driver Station.</li>
  <li>Expansion Hub-ul poate extinde numărul de porturi disponibile.</li>
  <li>Hardware Configuration face legătura dintre porturile fizice și numele folosite în cod.</li>
  <li>Gamepad-urile ajung în cod ca <code>gamepad1</code> și <code>gamepad2</code>.</li>
  <li>OpMode-ul este selectat și controlat din Driver Station, dar rulează pe Robot Controller.</li>
  <li>Telemetry merge în sens invers: de la robot către Driver Station.</li>
  <li>Versiunile RC și DS trebuie ținute compatibile.</li>
  <li>Când ceva nu funcționează, verifică power → connection → configuration → hardware → software, nu invers.</li>
</ul>

<h2>Resurse oficiale</h2>

<ul>
  <li><a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/control_system_intro/The-FTC-Control-System.html" target="_blank" rel="noopener noreferrer"><strong>FTC Docs — Control System Introduction</strong></a></li>
  <li><a href="https://ftc-docs.firstinspires.org/en/latest/control_hard_compon/ds_components/index.html" target="_blank" rel="noopener noreferrer"><strong>FTC Docs — Driver Station Overview</strong></a></li>
  <li><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/configuring/getting_started/getting-started.html" target="_blank" rel="noopener noreferrer"><strong>FTC Docs — Hardware Configuration</strong></a></li>
  <li><a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/wifi_technology/wifi-technology.html" target="_blank" rel="noopener noreferrer"><strong>FTC Docs — Wi-Fi Technology</strong></a></li>
  <li><a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/self_inspect/new-self-inspect.html" target="_blank" rel="noopener noreferrer"><strong>FTC Docs — Self Inspect</strong></a></li>
</ul>

<p><strong>Next:</strong> după ce știm ce este robotul și cum este controlat, putem vedea cum este folosit într-o competiție: <strong>Cum funcționează un meci FTC</strong>.</p>

<!-- atlas-team-workflow-git-training -->
<h3>Inventarul departamentului de programare</h3>
<p>În prima ședință înaintea unei etape, fă harta echipament–configurație–cod. Notează pentru fiecare Hub, motor, encoder, servo, senzor, gamepad și cablu de rezervă modelul, numele din Robot Configuration, portul sau locația, responsabilul și dacă a fost testat. Pune în același inventar linkul către repo, tagul ori commitul validat, exportul aprobat al configurației, profilul de calibrare și instrucțiunile de restaurare. Pentru un defect, scrie „de verificat” sau „scos din uz” și următorul pas. Păstrează accesul și backupurile în spațiul echipei. Fișa păstrează referințe către ele, fără parole sau tokenuri.</p>
<p>Exemplu. Pentru motorul stânga-față, scrie <code>leftFront</code>, portul motorului și portul encoderului, dacă sensul a fost confirmat și în ce build. După schimbarea unui cablu ori a unui senzor, actualizează fișa, Robot Configuration dacă e cazul și checklistul de meci în aceeași revizie. Înainte de concurs verifică rezervele și roagă un coleg să deschidă repo-ul și să identifice ultima versiune testată numai din inventar.</p>
<p><a href="https://ftcprogrammingatlas.com/downloads/competition/inventar-programare.csv">Descarcă modelul CSV pentru programare</a>.</p>
<p><a href="https://ftcprogrammingatlas.com/node/999513">Cum pregătești și urmărești versiunea în GitHub.</a></p>
<section data-cse-module="CSE-01">
<h2>CSE-01 — De la intenție la ieșirea fizică</h2>
<p><strong>Obiective.</strong> Urmărește o comandă până la motor, separă alimentarea de informație și construiește o probă care elimină o ipoteză. Această extensie folosește arhitectura explicată mai sus. Pentru mufe revino la <a href="https://ftcprogrammingatlas.com/node/999483">cablare</a>; pentru comunicația dintre module continuă cu <a href="https://ftcprogrammingatlas.com/node/999529">LynxModule</a>.</p>
<h3>Unde se termină aplicația și începe controlul hardware</h3>
<p>REV descrie în Control Hub o placă Android și o componentă de tip Expansion Hub, care face legătura cu motoarele, servourile și senzorii. Firmware-ul acestei componente este distinct de Android OS. Vezi <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-firmware">explicația oficială REV</a>. Din această separare rezultă o regulă de diagnostic: funcționarea unui nivel nu demonstrează automat funcționarea celorlalte.</p>
<p>Un Android funcțional nu dovedește că OpMode-ul a ajuns la comanda dorită. O telemetrie afișată nu dovedește că portul motorului este corect. Un motor care se rotește nu dovedește că piesa condusă îl urmează fără patinare. Acestea sunt deducții de arhitectură, nu interpretări ale unui anumit LED.</p>
<h3>Ce se întâmplă cu motor.setPower(0.5)</h3>
<p>Următorul traseu este un <strong>model conceptual</strong>, nu descrierea fiecărui mesaj și fir de execuție al unei versiuni SDK:</p>
<ol><li>Execuția ajunge la instrucțiune într-un OpMode.</li><li>Variabila motor trebuie să reprezinte dispozitivul intenționat, prin numele, tipul și portul configurației.</li><li>API-ul primește cererea în contextul modului și direcției configurate.</li><li>Stratul de control o transmite interfeței hardware corespunzătoare.</li><li>Electronica aplică ieșirea în regimul cerut, folosind energia alimentării.</li><li>Motorul și mecanismul răspund potrivit sarcinii, frecării și inerției.</li><li>Un encoder poate furniza o observație asupra arborelui pe care îl măsoară.</li></ol>
<p>Valoarea 0,5 nu garantează jumătate din viteza maximă măsurată pe teren, jumătate din cuplul maxim sau o anumită tensiune constantă. Nici rotația motorului nu identifică singură poziția ieșirii după o transmisie care pierde mișcare. Analiza implementării exacte necesită sursa SDK-ului utilizat și modul motorului din acel program.</p>
<h3>Exemplu ipotetic: două comenzi corecte, o intenție pierdută</h3>
<p>O ramură setează motorul la 0,5, iar alta scrie ulterior zero. Citirea primei linii poate sugera greșit un defect de comunicație. Identifică toate locurile care scriu aceeași ieșire. Un singur proprietar al comenzii pentru fiecare subsistem simplifică verificarea; celelalte componente îi cer o stare sau o țintă.</p>
<p>În jurnal, „buton apăsat” verifică intrarea. „Comanda finală calculată este 0,5” verifică altă etapă. Dacă o interblocare refuză mișcarea, raportează motivul alături de comandă. O valoare intermediară care nu ajunge la ieșire nu trebuie prezentată drept comanda efectivă a subsistemului.</p>
<h3>Unități, raport și arbore măsurat</h3>
<table><thead><tr><th>Observație</th><th>Descrie</th><th>Nu dovedește singură</th></tr></thead><tbody>
<tr><td>Putere comandată</td><td>Cererea către API în modul ales</td><td>Viteza fizică</td></tr>
<tr><td>Ticuri de encoder</td><td>Numărătoarea arborelui citit</td><td>Poziția după o prindere care patinează</td></tr>
<tr><td>Tensiunea bateriei</td><td>Alimentarea observată într-un moment</td><td>Starea fiecărui contact</td></tr>
<tr><td>Telemetrie</td><td>Informația selectată de program</td><td>Etapele neraportate</td></tr>
</tbody></table>
<p><strong>Exemplu ipotetic.</strong> Cu 560 ticuri pe rotație și 1.120 ticuri într-o secundă, arborele citit face două rotații pe secundă, adică 120 rpm. Cu o reducere externă ideală 3:1, ieșirea ar avea 40 rpm. Ipotezele sunt convenția corectă de numărare, raportul corect și absența pierderii de mișcare. Dacă datele encoderului sunt deja exprimate la ieșirea reductorului intern, nu aplica același reductor a doua oară.</p>
<h3>Laborator CSE-01: traseul fără mișcare</h3>
<p><strong>Inputuri și prerechizite.</strong> Schema robotului de antrenament, configurația hardware și codul unui subsistem. Prima parte se execută pe documente, fără activarea robotului. Orice inspecție fizică se face numai în starea de intervenție aprobată de atelier, cu mecanismele sprijinite corespunzător.</p>
<ol><li>Alege un motor și marchează intrarea operatorului, condiția logică, comanda finală, numele din configurație, portul și ieșirea mecanică.</li><li>Identifică toate scrierile comenzii și explică ordinea lor. Dacă există două, precizează care produce ieșirea finală.</li><li>Desenează separat traseul energiei și al informației. Notează pentru fiecare săgeată ce dovadă ai și ce este încă presupus.</li><li>Compară schema cu etichetele fizice numai în condițiile aprobate. Nu schimba cabluri sub alimentare și nu deconecta dispozitive la întâmplare.</li><li>Dă harta unui coleg. Acesta trebuie să găsească aceleași componente fără explicația autorului și să identifice o observație care lipsește.</li></ol>
<p><strong>Rezultat așteptat.</strong> O hartă coerentă și o listă de ipoteze încă nedemonstrate. <strong>Rezultat observat.</strong> Se completează numai după efectuarea probei; nu există un rezultat hardware înregistrat pentru acest exemplu general. <strong>Revenire.</strong> Se înlătură marcajele temporare care nu fac parte din inventar; orice modificare fizică aprobată este restaurată și inspectată înainte de alimentare. Configurația și codul nu se schimbă în acest laborator.</p>
<h3>Evaluare, glosar și provocare</h3>
<p>Explică de ce un ecran Android funcțional nu dovedește funcționarea motorului. Transformă 1.120 ticuri pe secundă în rpm pentru convenția exemplului și numește arborele. Propune o observație care separă o mapare greșită de o transmisie care patinează. Un răspuns bun precizează atât măsura, cât și concluzia pe care măsura nu o permite.</p>
<p><strong>Provocare.</strong> Primești o schemă cu un nume care indică alt port și un calcul care aplică aceeași reducere de două ori. Corectează documentele, justifică schimbările și spune ce verificare fizică mai este necesară. Nu trebuie să pornești un motor ca să identifici o contradicție în documente.</p>
<p><strong>Glosar.</strong> RC este aplicația și rolul de calcul de pe robot; DS este aplicația operatorilor. SDK este stratul software folosit de program. Firmware desemnează aici programul componentei de control hardware, distinct de Android. Un driver de motor este electronica de comandă a puterii; un driver software este o componentă software. Proprietarul comenzii este componenta programului care decide ieșirea finală a subsistemului.</p>
<p><strong>Referințe și versiune.</strong> Extensie RO CSE-01, 15 decembrie 2026. Surse: <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/control_system_intro/The-FTC-Control-System.html">FIRST — arhitectura sistemului</a> și <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-firmware">REV — plăcile Control Hub și firmware</a>. Model conceptual și exemple ipotetice; validarea pe hardware rămâne deschisă. Fotografii autentice suplimentare: MEDIA REQUIRED. Textul existent și resursele sale sunt păstrate.</p>
</section>$cse$ where project_id='ftc-main' and id=999586;
update public.atlas_translations set value=$cse$<blockquote data-cse-translation-status="pending"><p><strong>Romanian expansion available.</strong> The CSE-01 extension is currently available in Romanian. The English text below covers the earlier revision; translation of the new material is pending.</p></blockquote>
$cse$ || value where project_id='ftc-main' and entity_type='node' and entity_id=999586 and field_name='content' and language='en' and position('data-cse-translation-status="pending"' in value)=0;
commit;
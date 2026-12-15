begin;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999483) is distinct from '523eeec446fa6699759bfbccdba5d066' then raise exception 'Source changed'; end if; end $guard$;
update public.atlas_nodes set content=$cse$
<h2>Cablarea și conectarea hardware-ului FTC</h2>

<p>Înainte de <strong>HardwareMap</strong>, trebuie să poți recunoaște rapid cablurile fizice ale robotului. Scopul nodului acesta este foarte practic: să vezi un cablu și să știi <strong>ce este</strong>, <strong>unde intră</strong> și <strong>cu ce NU trebuie confundat</strong>.</p>

<p>Un rookie vede foarte des doar „un cablu de motor” sau „un cablu de senzor”. În realitate, în FTC există mai multe familii de conectori care pot semăna, dar au roluri diferite.</p>

<h2>1. Modelul mental corect</h2>

<table>
  <thead>
    <tr><th>Tip</th><th>Ce transportă</th><th>Exemple</th></tr>
  </thead>
  <tbody>
    <tr><td><strong>Power</strong></td><td>energie electrică</td><td>XT30, motor power, servo power</td></tr>
    <tr><td><strong>Signal</strong></td><td>comandă sau măsurătoare simplă</td><td>PWM servo, analog feedback, digital input</td></tr>
    <tr><td><strong>Data</strong></td><td>comunicație digitală</td><td>I2C, RS485, USB</td></tr>
  </tbody>
</table>

<p>Dacă înveți să separi mental <strong>power</strong>, <strong>signal</strong> și <strong>data</strong>, wiring-ul devine mult mai logic.</p>

<h2>2. Control Hub și familiile mari de porturi</h2>

<div data-atlas-embed="media" data-atlas-id="293"></div>

<p>Nu încerca să memorezi instant toată harta. Reține grupurile:</p>

<ul>
  <li><strong>XT30</strong> = alimentare principală;</li>
  <li><strong>Motor 0–3</strong> = putere pentru DC motors;</li>
  <li><strong>Encoder 0–3</strong> = feedback de poziție / viteză;</li>
  <li><strong>Servo 0–5</strong> = PWM + power + ground;</li>
  <li><strong>I2C</strong> = senzori inteligenți;</li>
  <li><strong>Digital / Analog</strong> = semnale simple;</li>
  <li><strong>RS485</strong> = comunicație între Hubs.</li>
</ul>

<h3>Porturi care seamănă, dar fac lucruri diferite</h3><table><thead><tr><th>Port</th><th>Rol</th><th>Detaliu practic</th></tr></thead><tbody><tr><td>Servo 0–5</td><td>GND + 5V + semnal PWM</td><td>Comandă Servo / CRServo</td></tr><tr><td>+5V POWER</td><td>Alimentare auxiliară</td><td>Nu are semnal PWM; nu comandă poziția unui servo</td></tr><tr><td>RS485</td><td>Date între Control Hub și Expansion Hub</td><td>Separat de alimentarea XT30</td></tr><tr><td>UART</td><td>Interfață de depanare REV</td><td>Nu înlocuiește RS485, chiar dacă mufa seamănă</td></tr><tr><td>Analog</td><td>4 canale, 2 conectori</td><td>Câte două intrări pe conector; verifică pinout-ul și canalul din configurație</td></tr><tr><td>Digital</td><td>8 canale, 4 conectori</td><td>Câte două canale pe conector; conectorul și numărul canalului nu sunt același lucru</td></tr></tbody></table><p>Pentru servo, REV specifică 2 A per pereche de porturi (0–1, 2–3, 4–5) și 5 A total împărțit între servo-uri și ieșirile auxiliare +5V. Nu este un buget independent de 5 A pentru fiecare port. Verifică modelul hub-ului și cerințele servo-ului înainte de alegerea alimentării.</p>
<h2>3. Bateria, switch-ul și XT30</h2>

<div data-atlas-embed="media" data-atlas-id="294"></div>

<p>Traseul de bază este:</p>

<p><strong>Battery → Power Switch → Control Hub</strong></p>

<p>XT30-ul este conectorul de power. Când ai și Expansion Hub, acela poate primi power din același lanț printr-un cablu XT30 separat.</p>

<div data-atlas-embed="media" data-atlas-id="295"></div>

<p><strong>Regulă de siguranță:</strong> când conectezi / deconectezi power, motor sau hub-to-hub, robotul trebuie să fie oprit.</p>

<h2>4. Expansion Hub are nevoie de două cabluri</h2>

<div data-atlas-embed="media" data-atlas-id="296"></div>

<p>Ca să legi un <strong>Expansion Hub</strong> la un <strong>Control Hub</strong>, ai nevoie de:</p>

<ul>
  <li><strong>XT30</strong> pentru power;</li>
  <li><strong>JST PH 3-pin RS485</strong> pentru date.</li>
</ul>

<p>Dacă ai doar XT30, Expansion Hub-ul se poate aprinde, dar fără RS485 nu comunică. Dacă ai doar RS485, dar fără 12V, nu are din ce să pornească.</p>

<h2>5. Cabluri individuale pe care trebuie să le recunoști instant</h2>

<h3>5.1. JST VH 2-pin — motor power pe partea de Hub</h3>

<div data-atlas-embed="media" data-atlas-id="297"></div>

<p>Acesta este cablul / familia de conectori folosită pe porturile <strong>Motor</strong> ale REV Hub-urilor.</p>

<ul>
  <li>este <strong>mai mare</strong> decât un JST PH;</li>
  <li>este <strong>keyed + locking</strong>;</li>
  <li>transportă <strong>power</strong>, nu feedback.</li>
</ul>

<p>Nu îl confunda cu encoderul. Motorul primește putere prin JST VH, dar feedback-ul vine separat.</p>

<h3>5.2. JST PH — familia mică pentru encoder / analog / digital / I2C / RS485</h3>

<div data-atlas-embed="media" data-atlas-id="298"></div>

<p>Aici este una dintre cele mai mari surse de confuzie.</p>

<p><strong>Fizic</strong>, multe cabluri din FTC seamănă pentru că folosesc familia <strong>JST PH</strong>. Dar rolul lor diferă:</p>

<ul>
  <li><strong>4-pin</strong> pentru encoder, analog, digital, I2C;</li>
  <li><strong>3-pin</strong> pentru RS485 sau UART, cu roluri diferite;</li>
  <li>uneori vezi același „stil” de mufă, dar pe porturi total diferite.</li>
</ul>

<p>Concluzia importantă: <strong>nu decide rolul unui cablu doar după faptul că are 4 fire</strong>. Uită-te și la device, și la port.</p>

<h3>5.3. Motor power vs encoder: două lucruri total diferite</h3>

<div data-atlas-embed="media" data-atlas-id="299"></div>

<p>Pe partea de Hub, portul Motor primește <strong>power</strong>. Pentru motorul controlat cu propriul encoder, feedback-ul intră separat în portul Encoder cu același număr, pe același hub. Un encoder independent, precum un pod de odometrie, poate folosi un canal de encoder disponibil fără un motor de putere conectat acolo.</p>

<p>Pe multe motoare goBILDA Yellow Jacket, lucrurile arată așa:</p>

<ul>
  <li>din motor ies <strong>două fire roșu/negru cu bullet connectors</strong> — acestea duc puterea motorului;</li>
  <li>separat există conectorul encoderului — <strong>4-pin JST XH</strong> pe motor.</li>
</ul>

<p>Pentru a ajunge în Hub:</p>

<ul>
  <li>bullet leads trebuie adaptate la <strong>JST VH 2-pin</strong> pentru portul Motor;</li>
  <li>encoderul are nevoie de un cablu <strong>JST XH ↔ JST PH 4-pin</strong> pentru portul Encoder.</li>
</ul>

<p>Diagnostic rapid:</p>

<ul>
  <li><strong>motorul se mișcă, dar ticks rămân neschimbați</strong> → verifică traseul encoderului, portul citit și dacă programul resetează repetat contorul;</li>
  <li><strong>encoderul citește manual, dar motorul nu se mișcă la comandă</strong> → verifică alimentarea, portul, configurația, run mode-ul și power-ul efectiv comandat; apoi caută un blocaj mecanic.</li>
</ul>

<div data-atlas-embed="code" data-atlas-id="1932"></div>

<div data-atlas-embed="code" data-atlas-id="1933"></div>

<h3>5.4. Cablul de encoder goBILDA: cap mic la Hub, cap mare la motor</h3>

<div data-atlas-embed="media" data-atlas-id="300"></div>

<p>Asta este imaginea pe care mulți o caută:</p>

<ul>
  <li><strong>JST PH</strong> = capătul mai mic, intră în Control Hub / Expansion Hub;</li>
  <li><strong>JST XH</strong> = capătul mai mare, intră în encoderul motorului.</li>
</ul>

<p>Dacă cineva spune „cablul de 4 pini cu capul alb mai mare”, de multe ori exact acesta este.</p>

<h3>Encoder separat: conector de 6 pini → port de 4 pini</h3><p>REV Through Bore Encoder V2 (REV-11-3174) are conector JST PH cu 6 pini. Pentru citirea incrementală A/B prin Control Hub / Expansion Hub se folosește adaptorul <a href="https://www.revrobotics.com/rev-31-1815/" target="_blank" rel="noopener noreferrer">REV-31-1815, 6-pin la 4-pin</a> către portul Encoder. Acest traseu nu citește automat ieșirea absolută PWM. Nu deduce pinout-ul numai din numărul sau culoarea firelor; consultă <a href="https://docs.revrobotics.com/rev-crossover-products/sensors/tbe/application-examples" target="_blank" rel="noopener noreferrer">schema producătorului</a>.</p>
<h3>5.5. Servo / PWM cable și prelungitorul de servo</h3>

<div data-atlas-embed="media" data-atlas-id="301"></div>

<p>Un servo clasic folosește <strong>3 fire</strong>:</p>

<ul>
  <li><strong>ground</strong>;</li>
  <li><strong>power</strong>;</li>
  <li><strong>signal</strong>.</li>
</ul>

<p>Prelungitoarele de servo arată aproape la fel; ele doar măresc distanța dintre servo și Hub.</p>

<p><strong>Atenție:</strong> mufa de servo nu este key-ed ca JST-urile, deci orientarea contează. Verifică mereu care pin este GND, care este +5V și care este signal.</p>

<div data-atlas-embed="code" data-atlas-id="1934"></div>

<h3>5.6. Axon analog feedback: încă un fir separat</h3>

<p>La servourile de tip <strong>Axon</strong>, pe lângă cablul clasic de 3 pini, poți avea și <strong>un fir separat pentru analog feedback</strong>.</p>

<p>Aici trebuie separat foarte clar:</p>

<ul>
  <li><strong>servo port</strong> = comanda servo-ului prin PWM;</li>
  <li><strong>analog input</strong> = citirea poziției reale prin firul de feedback analogic.</li>
</ul>

<p>Deci, la un Axon:</p>

<p><strong>servo.setPosition(...)</strong> trimite comanda; semnalul analogic oferă feedback separat, care trebuie calibrat pentru modelul exact. Offset-ul, sensul și eventuala trecere între capetele domeniului contează la transformarea în unghi.</p>

<p>Schema mentală este:</p>

<ul>
  <li>3-pin PWM → în portul Servo;</li>
  <li>analog feedback wire → intrarea de semnal a canalului Analog ales, prin adaptor cu pinout verificat și referință GND comună.</li>
</ul>

<p>Dacă ai și prelungitor pentru acel fir de feedback, el rămâne pe linia de <strong>analog signal</strong>, nu devine „încă un servo cable”.</p>

<p>Pagina Axon pentru analog output nu oferă încă o schemă completă de cablare. Pentru montaj folosește documentația modelului și a adaptorului real; nu presupune culoarea firului, tensiunea maximă sau o conversie universală volt–grad. Pentru MK2, producătorul avertizează că stall current poate depăși alimentarea hub-ului și recomandă reglarea puterii din programator când este necesar.</p>
<h3>5.7. Grounding strap</h3>

<p>Un alt cablu util, mai ales pentru frame grounding, este <strong>resistive grounding strap</strong>.</p>

<p>Acesta are de obicei:</p>

<ul>
  <li><strong>XT30</strong> la un capăt — intră într-un port XT30 liber;</li>
  <li><strong>ring terminal</strong> la celălalt capăt — se prinde de o parte metalică a frame-ului.</li>
</ul>

<p>Nu este un „cable de motor”, nu este „încă un power cable” pentru un mecanism. Este un cablu de grounding cu rol de protecție / control al descărcărilor electrostatice.</p>

<p>Folosește ansamblul resistiv și instrucțiunile producătorului pentru grounding; un fir direct între baterie și șasiu nu este un înlocuitor echivalent.</p>
<h2>6. Tabelul confuziilor clasice</h2>

<table>
  <thead>
    <tr><th>Ce vezi</th><th>Ce este de fapt</th><th>Confuzie frecventă</th></tr>
  </thead>
  <tbody>
    <tr><td>JST VH 2-pin</td><td>motor power pe Hub</td><td>crezi că este encoder</td></tr>
    <tr><td>JST PH 4-pin</td><td>poate fi encoder, analog, digital sau I2C</td><td>crezi că orice 4-pin este „encoder”</td></tr>
    <tr><td>JST PH 3-pin</td><td>RS485 sau UART, după port</td><td>îl confunzi cu servo 3-pin</td></tr>
    <tr><td>servo cable 3-pin</td><td>PWM + power + ground</td><td>îl pui invers pe port</td></tr>
    <tr><td>bullet connectors roșu/negru</td><td>motor leads pe unele motoare goBILDA</td><td>crezi că intră direct în Hub</td></tr>
    <tr><td>JST XH 4-pin pe motor</td><td>conectorul encoderului de pe motor</td><td>îl confunzi cu power</td></tr>
    <tr><td>XT30</td><td>alimentare 12V</td><td>îl tratezi ca pe un cablu de semnal</td></tr>
  </tbody>
</table>

<h2>7. Workflow de testare sigură</h2>

<ol>
  <li>robot OFF;</li>
  <li>verifici cablul, portul și polaritatea;</li>
  <li>conectezi;</li>
  <li>abia apoi pornești robotul;</li>
  <li>testezi întâi cu puteri / mișcări mici;</li>
  <li>urmărești telemetry simplă înainte de logică complexă.</li>
</ol>

<p>Nu depana două subsisteme simultan. Testează întâi alimentarea, apoi mișcarea, apoi feedback-ul.</p>

<h3>Când două cabluri inversate ascund roata greșită</h3>
<p>Pe un șasiu cu două motoare, notează separat unde ajunge cablul de putere al fiecărei roți și unde ajunge cablul său de encoder. În configurația obișnuită, când citești encoderul prin obiectul <code>DcMotor</code> al unui canal, de exemplu 0, citirea vine de la intrarea Encoder 0 a aceluiași Hub. Pentru un encoder dedicat odometriei, asocierea cu motorul de tracțiune nu se presupune. Aici testăm numai perechile motor–encoder de tracțiune.</p>
<p>Într-un exemplu sintetic, numele <code>left_drive</code> este pe canalul 0. Inversăm cablurile de putere și pe cele de encoder. Motor 0 alimentează roata fizică din dreapta, iar encoderul acelei roți intră tot pe canalul 0. La o comandă scurtă pentru stânga, poziția citită ca <code>left_drive</code> urcă cu 100 ticks. Citirea arată credibil, însă se rotește dreapta.</p>
<p>Dacă \(F\) asociază roata cu portul fizic al encoderului, iar \(C^{-1}\) asociază acel port cu numele configurat, feedbackul pentru o roată \(r\) rotită independent se citește sub \(C^{-1}(F(r))\). Proba aceasta ocolește traseul de putere și dezvăluie inversarea ascunsă de prima probă.</p>
<table><thead><tr><th>Probă pe șasiu stabil, fără sarcină</th><th>Montaj corect</th><th>Putere și encodere inversate</th></tr></thead><tbody>
<tr><td>Comandă scurtă pentru <code>left_drive</code>.</td><td>Se mișcă stânga, variază citirea <code>left_drive</code>.</td><td>Se mișcă dreapta, variază tot citirea <code>left_drive</code>.</td></tr>
<tr><td>Rotește fizic stânga, cu ieșirile de motor la zero.</td><td>Variază citirea <code>left_drive</code>.</td><td>Variază citirea <code>right_drive</code>.</td></tr>
</tbody></table>
<p>Pe banc, urmărește mai întâi cablurile cu alimentarea oprită și notează <strong>Hub / Motor / Encoder / roată</strong>. Pentru proba de feedback, folosește un OpMode de citire care ține ieșirile la zero, fără buclă de poziție, doar pe un mecanism de tracțiune care se poate roti liber. Dacă mișcarea manuală cere forță sau mecanismul nu este accesibil în siguranță, verifică fizic traseul cablului cu robotul oprit. Înregistrează <code>getCurrentPosition()</code> înainte și după, întâi pentru o roată, apoi pentru cealaltă. Diferența în ticks este suficientă pentru a identifica intrarea care a reacționat. Zero la ambele citiri rămâne neconcludent: verifică amplitudinea mișcării, canalul folosit și continuitatea cablului înainte de a trage concluzii.</p>
<p><strong>Exersează.</strong> La comanda pentru stânga se mișcă stânga, dar crește citirea pentru dreapta. Dacă porturile din configurație sunt corecte, ce cablu verifici prima dată? Cum confirmi fără să pornești un motor?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=motor-port-mapping">Compară proba de comandă cu rotirea independentă</a> · <a href="https://ftcprogrammingatlas.com/node/999472">Verifică numele, Hub-ul și portul raportate în INIT</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/control_hard_compon/rc_components/hub/ports/ch-ports.html">FIRST · Porturile de motor și encoder</a></p>
<h2>8. Ce trebuie să rămână în cap</h2>

<ul>
  <li><strong>Battery / XT30</strong> = power principal.</li>
  <li><strong>Expansion Hub</strong> are nevoie de <strong>XT30 + RS485</strong>.</li>
  <li><strong>Motor power</strong> și <strong>encoder</strong> sunt două conexiuni diferite.</li>
  <li><strong>JST PH 4-pin</strong> nu înseamnă automat „encoder”; poate fi și analog, digital sau I2C.</li>
  <li><strong>servo 3-pin</strong> este diferit de <strong>RS485 3-pin</strong>.</li>
  <li>la goBILDA, bullet leads ale motorului trebuie adaptate spre portul Motor al Hub-ului;</li>
  <li>la Yellow Jacket, encoderul are frecvent <strong>JST XH pe motor</strong> și <strong>JST PH spre Hub</strong>;</li>
  <li>la Axon, firul analogic de feedback merge în <strong>Analog Input</strong>, nu în servo port.</li>
</ul>

<p>După ce recunoști cablurile și traseele lor, nodul <strong>HardwareMap</strong> are mult mai mult sens, pentru că nu mai mapezi nume abstracte, ci device-uri pe care știi deja unde sunt și cum sunt conectate.</p>

<h3>Surse pentru verificare și media</h3><ul><li><a href="https://docs.revrobotics.com/duo-control/control-system-overview/control-hub-basics" target="_blank" rel="noopener noreferrer">REV — porturi, canale și bugetul de alimentare</a></li><li><a href="https://docs.revrobotics.com/duo-control/control-system-overview/cables-and-connectors/jst-vh-motor-power" target="_blank" rel="noopener noreferrer">REV — JST VH și deblocarea mufei</a></li><li><a href="https://www.revrobotics.com/JST-VH-2-pin-Motor-Cables/" target="_blank" rel="noopener noreferrer">REV — fotografia cablului JST VH 2-pin</a></li><li><a href="https://www.revrobotics.com/JST-PH-4-pin-Sensor-Cables/" target="_blank" rel="noopener noreferrer">REV — fotografia cablului JST PH 4-pin</a></li><li><a href="https://docs.revrobotics.com/duo-control/control-system-overview/cables-and-connectors/jst-ph-sensors-and-rs485" target="_blank" rel="noopener noreferrer">REV — familia JST PH și porturile diferite</a></li><li><a href="https://docs.axon-robotics.com/servos/quickstart" target="_blank" rel="noopener noreferrer">Axon — quickstart și alimentare</a></li><li><a href="https://docs.axon-robotics.com/servos/analog-output" target="_blank" rel="noopener noreferrer">Axon — starea documentației analog output</a></li></ul>

<!-- ftc-components-field-guide -->
<h3>Level shifter, adaptor pasiv, digital cu patru pini și servo cu trei</h3>
<p>Tratează separat conectorul, funcția pinilor, nivelul electric și protocolul. Pe REV Control Hub și Expansion Hub, multe porturi de senzori au JST PH cu patru pini, dar rolurile lor diferă. La un conector digital ai alimentare de senzor, masă și două linii digitale, N și N+1. La I²C ai alimentare, masă, SDA și SCL. La un encoder incremental ai alimentare, masă, A și B în pinout-ul aplicabil. La servo ai masă, alimentarea servo și semnalul de comandă PWM pe conectorul servo cu trei pini. La RS485 și UART poți întâlni JST PH cu trei pini, cu semnale și funcții diferite de cablul unui servo.</p>
<table><thead><tr><th>Caz</th><th>Legătura corectă</th><th>Ce verifici în FTC SDK</th></tr></thead><tbody>
<tr><td>Digital JST PH cu 4 pini → senzor digital compatibil cu 3,3 V și JST PH 4</td><td>Cablul potrivit și maparea N/N+1 din fișa senzorului. Un Touch REV folosește N+1.</td><td>Digital Devices în Robot Configuration, cu tip și canal potrivite. Confirmă cu telemetrie starea liberă și detectată.</td></tr>
<tr><td>Digital JST PH 4 → senzor digital cu 3 fire și carcasă fizic asemănătoare celei servo</td><td>Doar adaptor documentat pentru acel senzor: GND, alimentarea în limita fișelor și un singur semnal pe canalul selectat. Un adaptor pasiv rutează pini. Dacă perifericul are nevoie de logică sau alimentare diferită, alegi convertorul aprobat și pinout-ul exact.</td><td>Dispozitivul rămâne senzor digital. Configurează canalul și polaritatea conform modelului. Cablul fizic cu trei contacte nu definește protocolul.</td></tr>
<tr><td>Digital 4 → actuator servo PWM 3</td><td>Pentru servoul real folosești portul SERVO sau controlerul de servo documentat și permis. Un adaptor pasiv între conectori sau REV Logic Level Converter nu furnizează funcția portului SERVO și nici alimentarea necesară unui actuator.</td><td>Configurează Servo sau CRServo în secțiunea Servos. Comandă și testează subansamblul la cursă limitată și fără efort excesiv, conform documentației.</td></tr>
<tr><td>3,3 V digital/encoder/I²C → periferic compatibil cu familie de semnal la 5 V</td><td>REV-31-1389, când REV și fișa perifericului confirmă utilizarea. Are partea Hub și partea perifericului; poate genera alimentare de 5 V din 3,3 V și schimbă nivelul liniilor documentate. Verifică alimentarea, curentul permis, direcția, frecvența, maparea și compatibilitatea.</td><td>Încadrează dispozitivul la protocolul real: senzor digital, encoder ori I²C. Schimbarea tensiunii nu transformă protocolul. Pentru encoder folosești portul encoder asociat motorului și păstrezi cablul de putere separat.</td></tr>
</tbody></table>
<h4>Verificare pe banc înainte de conectare</h4>
<ol>
<li>Identifică prin documentație capetele cablului, numărul contactelor, cheia conectorului și ordinea pinilor. Între marcajul de pe PCB și desen, notează dacă vederea este dinspre mufă sau dinspre fire.</li>
<li>Cu sistemul deconectat, verifică integritatea cablului și continuitatea fiecărui fir după pinout. Dacă alimentarea trebuie confirmată pe banc, urmează procedura mentorului și evită scurtarea pinilor. Verifică cerințele de tensiune și limita portului înainte să introduci perifericul.</li>
<li>Conectează un singur dispozitiv. În Robot Configuration alege Hub-ul și familia de port corectă. La un conector DIO 0–1, N este 0 și N+1 este 1. Folosește canalul ales în desen, apoi compară cu starea fizică. Dacă două dispozitive ar ocupa același canal, repară configurația sau alege o altă conexiune documentată.</li>
<li>Un senzor active-low poate deveni activ când intrarea trece pe fals, conform fișei. Folosește rezultatul testului fizic ca verificare și nu inversa de două ori un driver care traduce deja starea. Un Axon cu ieșire analogică separată folosește intrarea analogică conform fișelor, iar comanda lui rămâne la portul servo.</li>
</ol>
<p><strong>Exemplu minimal FTC SDK.</strong> Dacă după probă un Magnetic Limit Switch configurat ca Digital Device indică fals la detectare, loghează separat starea citită și interpretarea. Pentru REV Touch Sensor configurat ca tip de senzor, poți citi starea semantică prin interfața TouchSensor.</p>
<pre><code>DigitalChannel home = hardwareMap.get(DigitalChannel.class, "homeMag");
home.setMode(DigitalChannel.Mode.INPUT);

// Apelează în bucla OpMode, după configurarea portului și proba fizică.
boolean rawHigh = home.getState();
boolean magnetDetected = !rawHigh;
telemetry.addData("DIO raw high", rawHigh);
telemetry.addData("Magnet detected", magnetDetected);
telemetry.update();</code></pre>
<h4>Imagini de referință</h4>
<div data-atlas-embed="media" data-atlas-id="496"></div>
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://docs.revrobotics.com/duo-control/sensors/digital">REV · semnale digitale și configurare</a></li>
<li><a href="https://docs.revrobotics.com/duo-control/control-system-overview/cables-and-connectors/jst-ph-sensors-and-rs485">REV · JST PH și RS485</a></li>
<li><a href="https://www.revrobotics.com/rev-31-1389/">REV · Logic Level Converter 31-1389</a></li>
<li><a href="https://www.revrobotics.com/rev-31-1595/">REV · Control Hub și documentație</a></li>
<li><a href="https://gm0.org/en/latest/docs/power-and-electronics/connectors-and-wires.html">Sursă imagine · Conectori JST pentru senzori</a></li>
<li><a href="https://creativecommons.org/licenses/by-nc/2.0/">Licența imaginilor Game Manual 0</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999477">Senzori în FTC</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999711">goBILDA, REV DUO și piesele mecanice FTC</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999714">Ansambluri CAD — mates, cursă și interferențe</a></li>
</ul>

<h3>Ateliere pentru aprofundare</h3><ul><li><a href="https://ftcprogrammingatlas.com/node/999727">Atelier de cabluri — sertizare, lipire și verificare</a></li></ul>
<!-- atlas-cad-print-pre-match -->
<h3>Verificarea înainte de meci</h3><p>După montare sau după o intervenție, verifică mufa și funcția observată în telemetrie.</p><p><a href="https://ftcprogrammingatlas.com/node/999588">Deschide checklistul de programare și pre-match.</a></p>
<section data-cse-module="CSE-02"><h2>CSE-02 — Control Hub în profunzime</h2>
<p><strong>Obiective și prerechizite.</strong> După <a href="https://ftcprogrammingatlas.com/node/999586">arhitectura sistemului</a>, identifică responsabilitățile componentelor interne, interpretează specificațiile fără să confunzi memoria cu stocarea și construiește o fișă de porturi verificabilă. Explicațiile despre cabluri de mai sus rămân baza practică. Nu este necesară desfacerea Hub-ului.</p>
<h3>Două componente, responsabilități diferite</h3>
<p>REV descrie Control Hub ca integrarea unei plăci Android și a unei componente de tip Expansion Hub care comunică cu actuatoarele și senzorii. Android OS și firmware-ul părții de control sunt componente software diferite. Sursa: <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-firmware">REV — Updating Firmware</a>.</p>
<p><strong>Model conceptual.</strong> Programul echipei calculează o cerere, infrastructura de comunicație o transportă, iar electronica de control o aplică. Măsurătorile se întorc către program. Această separare explică de ce un ecran funcțional nu certifică toate ieșirile. Nu descrie fiecare fir, mesaj sau circuit intern și nu este un ghid de reparație a plăcilor.</p>
<p>În diagnosticul unei defecțiuni, întreabă ce dovedește fiecare observație. O aplicație care se deschide arată ceva despre procesul Android, nu despre toate cablurile externe. Un dispozitiv detectat de calculator nu dovedește că OpMode-ul tău este instalat sau că a ajuns la START. O configurație salvată exprimă o asociere dorită, nu inspecția fizică a porturilor în acel moment.</p>
<h3>Procesor, RAM și stocare</h3>
<p>Fișa REV-31-1595 listează RK3328 quad-core Cortex-A53, un procesor TI Cortex-M4, 1 GB LPDDR3 și 8 GB eMMC. Documentul menționează extinderea stocării prin slot SD. Aceste specificații se referă la produsul documentat; verifică identificarea dispozitivului tău. <a href="https://docs.revrobotics.com/duo-control/control-system-overview/control-hub-basics">REV — specificații</a>.</p>
<table><thead><tr><th>Concept</th><th>Model de înțelegere</th><th>Greșeală de evitat</th></tr></thead><tbody>
<tr><td>Procesor</td><td>Execută instrucțiuni și participă la prelucrarea datelor.</td><td>Numărul nucleelor nu garantează durata unui loop sau viteza comunicației.</td></tr>
<tr><td>RAM</td><td>Spațiul de lucru al programelor în execuție.</td><td>Ștergerea unui fișier nu demonstrează rezolvarea unei probleme de memorie a procesului.</td></tr>
<tr><td>Stocare eMMC</td><td>Păstrează sistemul, aplicații și fișiere în limitele organizării Android.</td><td>Capacitatea nominală nu reprezintă spațiul liber disponibil.</td></tr>
<tr><td>Stocare pe card</td><td>O posibilitate documentată de stocare suplimentară.</td><td>Nu transformă cardul în RAM și nu garantează mutarea automată a datelor aplicației.</td></tr>
</tbody></table>
<p>Imaginează un exemplu ipotetic: o aplicație generează multe fișiere de log, dar și multe obiecte temporare în RAM. Sunt două probleme care pot apărea împreună. Prima necesită inspectarea fișierelor și spațiului, a doua analiza memoriei și a programului. Nu alege un reset înainte să identifici care resursă este afectată. Păstrează dovezile necesare, apoi folosește procedura potrivită.</p>
<h3>O fișă de porturi nu este doar o listă de mufe</h3>
<p>Înregistrează eticheta, funcția, dispozitivul conectat, cablul, semnalele și restricțiile. Pentru porturile cu mai multe canale notează separat conectorul fizic și canalul logic. Două semnale într-un conector nu înseamnă două mufe. O etichetă din configurație trebuie urmărită până la canalul real.</p>
<p>Control Hub are câte un USB-A 2.0 și USB-A 3.0; USB-C este documentat pentru conectarea la calculator. HDMI permite afișaj extern. Aceste funcții sunt distincte. Un periferic USB, un laptop și un monitor nu sunt conectate prin aceeași cale doar pentru că toate sunt dispozitive de service. Verifică portul și documentația înainte de alegerea cablului.</p>
<p>Pentru motor, encoder, servo, I2C, digital și analog folosește inventarul de cabluri din această lecție. Nu testa compatibilitatea prin încercări aleatorii. Aceeași familie de conectori poate transporta semnale diferite; potrivirea mecanică nu confirmă pinout-ul, tensiunea sau existența unui driver software.</p>
<h3>Alimentare senzor și semnal senzor</h3>
<p>Specificația REV distinge alimentarea de intrare: la analog este indicată alimentare de 3,3 V și acceptarea unui semnal până la 5 V, cu condiții pentru senzori alimentați separat. Nu generaliza această proprietate la digital, encoder sau I2C. Pentru o conexiune nouă verifică documentația completă a ambelor dispozitive și regulile aplicabile, cu persoana competentă din atelier.</p>
<p>Întrebările corecte sunt: ce tensiune alimentează senzorul, ce tensiune poate produce ieșirea, ce suportă intrarea și care este referința comună? Un adaptor pasiv schimbă geometria conexiunii; nu trebuie presupus că modifică tensiunea. O fotografie a mufei nu rezolvă aceste patru întrebări.</p>
<h3>Diagnostic: delimitarea nivelului care nu răspunde</h3>
<table><thead><tr><th>Observație</th><th>Verificare suplimentară</th><th>Concluzie prematură</th></tr></thead><tbody>
<tr><td>Calculatorul vede dispozitivul</td><td>Starea aplicației RC și versiunea instalată</td><td>Toate funcțiile robotului sunt bune</td></tr>
<tr><td>RC afișează telemetrie</td><td>Actualitatea datelor și configurația dispozitivului citit</td><td>Orice valoare afișată este o probă nouă</td></tr>
<tr><td>Un motor răspunde</td><td>Traseul celorlalte dispozitive și al măsurătorilor</td><td>Toate porturile au fost testate</td></tr>
<tr><td>Un fișier de log există</td><td>Intervalul, sursa și momentul înregistrării</td><td>Fișierul descrie defectul curent</td></tr>
</tbody></table>
<p>Începe cu o observație precisă și alege o singură verificare care separă două ipoteze. Dacă ai schimbat simultan cablul, aplicația și configurația, revenirea sistemului nu identifică singură cauza. Păstrează modificările și rezultatele într-un jurnal, fără parole sau identificatori privați în documentația publică.</p>
<h3>Laborator CSE-02 — inventarul extern al Hub-ului</h3>
<p><strong>Inputuri.</strong> Dispozitiv identificat, fișa oficială, schema robotului și o fișă goală de porturi. Prerechizite: inspecție nealimentată, mecanisme sprijinite și procedura atelierului. Nu se desface carcasa, nu se introduc instrumente în porturi și nu se schimbă cabluri sub alimentare.</p>
<ol><li>Fotografiază orientarea generală și etichetele, fără a publica date private. Marchează în schiță familiile de porturi.</li><li>Alege patru conexiuni cu funcții diferite. Pentru fiecare identifică portul, cablul și destinația; verifică numele din configurație când se aplică.</li><li>Completează separat alimentare, semnal și limită documentată. Pentru câmpurile fără sursă scrie „neconfirmat”, fără să ghicești.</li><li>Compară schema cu dispozitivul: o diferență se notează ca observație, nu se repară automat prin mutarea cablului.</li><li>Un coleg reface traseele folosind numai fișa. Corectați descrierile care au permis interpretări diferite.</li></ol>
<p><strong>Rezultat așteptat.</strong> Inventar care distinge mufa, canalul și funcția. <strong>Observat.</strong> De completat după laborator; nu există validare hardware pentru acest exemplu general. <strong>Verificare.</strong> Fiecare câmp critic are sursă sau marcaj de necunoscut. <strong>Revenire.</strong> Laboratorul nu schimbă configurații sau cabluri; se îndepărtează numai etichetele temporare neaprobate, iar orice intervenție accidentală impune inspecția înainte de utilizare.</p>
<h3>Evaluare și provocare</h3>
<p>Explică de ce 8 GB de stocare nu înseamnă 8 GB RAM. Arată o situație în care un dispozitiv detectat pe USB nu demonstrează funcționarea RC. De ce o intrare analogică tolerantă la un anumit semnal nu autorizează același semnal pe I2C? Identifică în fișă o valoare care necesită confirmare și spune ce document ar putea-o clarifica.</p>
<p><strong>Provocare.</strong> Primești un inventar în care un port este numit după forma mufei, un canal este confundat cu un conector și o capacitate nominală este trecută drept spațiu liber. Corectează clasificările fără a porni robotul. Precizează apoi ce măsurare ar fi necesară pentru fiecare afirmație rămasă.</p>
<p><strong>Glosar.</strong> Host: partea care gestionează perifericul în conexiunea analizată. Canal: o cale logică de semnal, distinctă de conector. RAM: memorie de lucru. eMMC: stocare persistentă. Firmware: programul componentei de control hardware, distinct aici de Android OS.</p>
<p><strong>Surse și stare.</strong> CSE-02, RO, 15 decembrie 2026. <a href="https://docs.revrobotics.com/duo-control/control-system-overview/control-hub-basics">REV — specificații Control Hub</a>; <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-firmware">REV — separarea plăcilor și firmware</a>; <a href="https://ftc-docs.firstinspires.org/en/latest/control_hard_compon/rc_components/hub/ports/ch-ports.html">FIRST — porturi</a>. Exemple conceptuale; MEDIA REQUIRED pentru fotografii suplimentare cu drepturi verificate. Urmează <a href="https://ftcprogrammingatlas.com/node/999529">Expansion Hub și RS485</a>.</p></section>$cse$ where project_id='ftc-main' and id=999483;
update public.atlas_translations set value=$cse$<blockquote data-cse-translation-status="CSE-02-pending"><p><strong>Romanian expansion available.</strong> CSE-02 has been added in Romanian. The English text below covers the earlier revision; the new material is awaiting translation.</p></blockquote>
$cse$||value where project_id='ftc-main' and entity_type='node' and entity_id=999483 and field_name='content' and language='en' and position('CSE-02-pending' in value)=0;
commit;
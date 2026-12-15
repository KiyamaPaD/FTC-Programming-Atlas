begin;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999529) is distinct from '6d44191e56ee2045b31463c685ebe4e9' then raise exception 'Source changed'; end if; end $guard$;
update public.atlas_nodes set content=$cse$<article data-atlas-rewrite="deep-v2" data-atlas-clean="strict-v6">
<h2>LynxModule Deep Dive — hubs, RS-485 și bulk I/O</h2>
<p>Control Hub și Expansion Hub nu sunt doar cutii cu porturi. SDK-ul le vede ca Lynx modules, iar comunicația dintre host, hubs și devices are latență și ordine. Asta explică de ce «mai multe thread-uri de reads» nu creează bandwidth magic.</p>
<blockquote><p><strong>Pe românește:</strong> Ai două depozite conectate pe aceeași rețea logistică. Mai mulți angajați pot cere colete simultan, dar camionul și drumul rămân resurse finite.</p></blockquote>
<h2>Ce vei ști la final</h2><ul>
<li>înțelegi LynxModule ca abstraction;</li>
<li>explici RS-485 link la nivel conceptual;</li>
<li>leagă bulk I/O de bus cost;</li>
<li>nu paralelizezi hardware calls fără motiv;</li>
<li>diagnostichezi module/addresses/firmware.</li>
</ul>
<h2>Prerechizite</h2><ul>
<li>REV Lynx — Bulk Caching AUTO vs MANUAL</li>
<li>FTC SDK Raw I/O — Analog, Digital, I²C și PWM</li>
</ul>
<h2>1. Lynx modules</h2>
<p>REV Control/Expansion Hubs sunt reprezentate în SDK prin hardware Lynx classes. Motor/encoder/digital/analog transactions ajung prin această infrastructură.</p>
<h2>2. RS-485 chain</h2>
<p>Expansion Hub comunică în chain cu Control Hub prin RS-485. Conceptual, este o legătură shared; nu transforma topologia în «două calculatoare independente».</p>
<h2>3. Bulk transactions</h2>
<p>Bulk reads reduc overhead-ul mai multor reads separate. Cache-ul permite mai multor calls software să reutilizeze același snapshot.</p>
<h2>4. Firmware</h2>
<p>Comportamentul low-level depinde de firmware/SDK. În incident reports, version matrix trebuie să includă hub firmware.</p>
<h2>5. Concurrency caveat</h2>
<p>Hardware calls din multiple threads pot concura pentru aceleași locks/transports și pot crește jitter. Paralelizează compute pur, nu bus access din reflex.</p>
<h2>Termeni și unități</h2><table><thead><tr><th>Termen</th><th>Ce înseamnă</th></tr></thead><tbody>
<tr><td><strong>LynxModule</strong></td><td>abstraction REV hub în SDK.</td></tr>
<tr><td><strong>RS-485</strong></td><td>serial differential bus folosit în control system link.</td></tr>
<tr><td><strong>bulk I/O</strong></td><td>tranzacție agregată pentru mai multe valori.</td></tr>
<tr><td><strong>firmware</strong></td><td>cod intern al hub-ului.</td></tr>
<tr><td><strong>transport contention</strong></td><td>mai mulți callers concurează pe aceeași cale de I/O.</td></tr>
</tbody></table>
<h2>Exemplu calculat — EXEMPLU IPOTETIC</h2>
<p>Dacă 3 threads cer câte 4 encoder reads, nu rezultă automat 12 reads simultane în hardware. Stack-ul serial/bus/locks poate tot să serializeze munca și să adauge context switching.</p>
<h2>Exemplu practic</h2>
<div data-atlas-embed="code" data-atlas-id="2211"></div>
<h2>Diagnostic: simptom → cauză → verificare → remediere</h2>
<table><thead><tr><th>Simptom</th><th>Cauză probabilă</th><th>Verifică</th><th>Remediere</th></tr></thead><tbody>
<tr><td>Expansion Hub values lipsesc</td><td>RS485/config/power</td><td>hardware config/status</td><td>cabling/config</td></tr>
<tr><td>Loop slow cu multe reads</td><td>I/O overhead</td><td>section profiling</td><td>bulk/cache</td></tr>
<tr><td>Threading agravează timing</td><td>contention</td><td>single vs multi-thread benchmark</td><td>centralize hardware phase</td></tr>
</tbody></table>
<h2>Mini-lab / protocol de testare</h2><ol>
<li>Inventariază modules.</li>
<li>Notează firmware.</li>
<li>Benchmark read phase.</li>
<li>Testează AUTO vs MANUAL.</li>
<li>Nu schimba threading în același experiment.</li>
<li>Simulează Expansion disconnect doar într-un context sigur.</li>
</ol>
<h2>Când NU folosești / când nu tragi concluzia asta</h2><ul>
<li>Nu face firmware assumptions fără version check.</li>
<li>Nu crea custom Lynx low-level code dacă SDK API rezolvă task-ul.</li>
<li>Nu confundă RS-485 cu USB.</li>
</ul>
<h2>Ce să îți notezi</h2><ul>
<li>hub-ul este parte din runtime model</li>
<li>bus cost există</li>
<li>threads nu multiplică transportul</li>
</ul>
<h2>Surse originale și lectură suplimentară</h2><ul>
<li><strong>[OFICIAL]</strong> <a href="https://javadoc.io/static/org.firstinspires.ftc/Hardware/12.0.0/com/qualcomm/hardware/lynx/LynxModule.html" target="_blank" rel="noopener noreferrer">FTC SDK 12 — LynxModule și bulk caching</a> — bulk I/O</li>
<li><strong>[OFICIAL]</strong> <a href="https://javadoc.io/doc/org.firstinspires.ftc/Hardware/12.0.0">FTC Hardware Javadocs</a> — Lynx classes</li>
</ul>
<h2>Mini-recapitulare</h2>
<p>Lynx Deep Dive explică de ce architecture-ul de hardware reads contează. Optimizezi transportul prin batching/cache, nu prin thread spam.</p>
<h2>Verifică-te</h2><ol>
<li>Ce rol are RS-485 între hubs?</li>
<li>De ce bulk read ajută?</li>
<li>De ce 4 threads nu oferă 4× I/O bandwidth?</li>
</ol>
<h2>Exercițiu practic</h2>
<p>Măsoară hardware read time cu un singur snapshot central vs reads repetate din subsisteme.</p>
<p><strong>Urmează:</strong> RobotLog & Match Diagnostics.</p>

<!-- atlas-operations-v1:start -->
<section data-atlas-ops="operations-v1">
<h2>Completare — Wi-Fi, RS-485 și module fără răspuns</h2>
<p>Wi-Fi leagă Driver Station de Robot Controller. RS-485 leagă modulele de control în configurația Control Hub + Expansion Hub. O întrerupere RS-485 nu este, prin definiție, o deconectare Wi-Fi. DS poate continua să comunice cu aplicația RC în timp ce dispozitivele de pe un anumit modul nu mai răspund. <a href="https://ftc-docs.firstinspires.org/en/latest/control_hard_compon/rc_components/hub/ports/ch-ports.html" target="_blank" rel="noopener noreferrer">[S8]</a> <a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/expansion-hub-troubleshooting" target="_blank" rel="noopener noreferrer">[S21]</a></p>
<p>Identitatea modulului, adresa, configurația activă și alimentarea sunt informații distincte. Un modul absent la inițializare și un modul care dispare în timpul funcționării au istorii diferite. În al doilea caz, comenzile deja planificate și referințele de poziție ale mecanismelor de pe acel modul pot deveni invalide.</p>
<p>O citire bulk reduce costul obținerii unor date dintr-un modul. Nu înlocuiește alimentarea, cablul și răspunsul acelui modul. În modul MANUAL, un cache neinvalidat poate ascunde modificările reale ale observațiilor. E important să se separe „transportul nu a răspuns” de „aplicația a reutilizat un cache”. Această distincție explică de ce un loop rapid poate totuși folosi date vechi.</p>
<p>Codurile LED trebuie citite pentru dispozitivul corect și pentru secvența completă, nu doar după o culoare. REV publică separat semnificațiile pentru Control Hub, Expansion Hub și Driver Hub. Un indicator de alimentare nu dovedește automat că toate straturile de comunicație funcționează. <a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/led-blink-codes" target="_blank" rel="noopener noreferrer">[S22]</a></p>
<p>După revenirea unui modul, o comandă care folosește coordonate vechi trebuie reevaluată. Un mecanism poate avea nevoie de reinițializare și homing; altul poate fi oprit până la o comandă nouă. Recuperarea trebuie să păstreze coerența dintre starea fizică și starea programului, nu doar să facă mesajul să dispară.</p>
<h2>Surse oficiale</h2><ul>
<li>[S8] <a href="https://ftc-docs.firstinspires.org/en/latest/control_hard_compon/rc_components/hub/ports/ch-ports.html" target="_blank" rel="noopener noreferrer">FIRST — Control Hub Ports</a></li>
<li>[S21] <a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/expansion-hub-troubleshooting" target="_blank" rel="noopener noreferrer">REV — Expansion Hub Troubleshooting</a></li>
<li>[S22] <a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/led-blink-codes" target="_blank" rel="noopener noreferrer">REV — LED Blink Codes</a></li>
</ul>
</section>

<!-- atlas-operations-v1:end -->

<section><h2>Ciclu complet de bulk caching</h2>
<div data-atlas-embed="media" data-atlas-id="330" contenteditable="false"></div><p><a href="https://ftc-docs.firstinspires.org/en/latest/control_hard_compon/rc_components/hub/ports/ch-ports.html" target="_blank" rel="noopener noreferrer">Sursa imaginii — Control Hub — porturile frontale</a></p>
<table><thead><tr><th>Mod</th><th>Comportament</th><th>Responsabilitate</th></tr></thead><tbody><tr><td>OFF</td><td>Citirile eligibile nu folosesc cache-ul automat</td><td>Costul tranzacțiilor se măsoară</td></tr><tr><td>AUTO</td><td>SDK golește cache-ul când detectează o comandă eligibilă repetată</td><td>Nu presupune exact o golire la fiecare iterație</td></tr><tr><td>MANUAL</td><td>Cache-ul rămâne până la clearBulkCache()</td><td>O golire per hub la începutul fiecărui ciclu</td></tr></tbody></table><p>Bulk caching acoperă citiri eligibile precum encodere și intrări analog/digital; nu face automat bulk pentru orice senzor I²C, curent sau temperatură. Două hub-uri nu sunt citite simultan. getBulkData() cere o tranzacție nouă și golește cache-ul; la eșec, verifică și isFake() dacă lucrezi direct cu BulkData.</p><h3>Bulk cache manual controlat</h3><p>FIȘIER COMPLET — AtlasBulkSnapshot.java. Exemplu pasiv: motor1/motor2 sunt doar citite, fără setPower. MANUAL: golește fiecare cache exact o dată la începutul ciclului; la final restaurează modurile precedente. Coerența este per hub, nu un snapshot simultan al tuturor hub-urilor/senzorilor.</p><div data-atlas-embed="code" data-atlas-id="2085" contenteditable="false"></div>
</section>

<section><h3>Două citiri din aceeași iterație pot avea timpi diferiți</h3>
<p>În modul <code>MANUAL</code>, o golire a cache-ului permite următoarei citiri eligibile să aducă o probă nouă pentru acel hub. Golirea cache-urilor la începutul iterației nu sincronizează achiziția pe două hub-uri. De exemplu, prima citire de encoder pe A și prima citire pe B pot declanșa tranzacții separate. Citirile care reutilizează cache-ul pot primi o probă preluată mai devreme în aceeași iterație.</p>
<p>Pentru a vedea ordinea apelurilor, înregistrează numărul iterației, sursa, începutul și sfârșitul fiecărei citiri cu același ceas monoton, de exemplu <code>System.nanoTime()</code>. Diferența dintre sfârșit și început măsoară durata apelului. Timestamp-ul luat după un getter din cache nu datează proba din acel cache. Nici timestamp-urile din jurul unei tranzacții de transport nu indică direct momentul intern în care senzorul a măsurat.</p>
<table><thead><tr><th>Din același loop</th><th>Ce notezi</th></tr></thead><tbody>
<tr><td>Poziție encoder A și poziție encoder B pe hub-uri diferite</td><td>Identitatea fiecărui hub și ordinea primelor citiri eligibile după golire.</td></tr>
<tr><td>Tensiune și curent din loggerul de putere</td><td>Sursa fiecărei citiri și faza sarcinii în care a fost făcută. Verifică separat ce oferă API-ul în versiunea folosită.</td></tr>
<tr><td>Aceeași valoare extrasă de două ori din același cache</td><td>Două accesări software ale unei probe. Le poți marca prin același număr de iterație în exemplul cu o golire pe ciclu.</td></tr>
</tbody></table>
<p>Laboratorul ilustrează efectul decalajului dintre probele de putere prin momente alese explicit. Folosește-l ca să vezi ce se întâmplă dacă o citire cade după fereastra de sarcină, chiar dacă ambele valori ajung în același rând.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=power-sample-skew">Compară fazele de sarcină în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999490">Revino la exemplul de cădere a tensiunii</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/Hardware/6.2.1/com/qualcomm/hardware/lynx/LynxModule.BulkCachingMode.html">FTC SDK · Contractul BulkCachingMode</a></p>
<h2>Referințe pentru exemplele verificate</h2>
<ul><li><a href="https://javadoc.io/static/org.firstinspires.ftc/Hardware/12.0.0/com/qualcomm/hardware/lynx/LynxModule.html" target="_blank" rel="noopener noreferrer">FTC SDK 12 — LynxModule</a></li></ul>
</section>
<section data-cse-module="CSE-03"><h2>CSE-03 — Expansion Hub și RS485, de la conectare la diagnostic</h2>
<p><strong>Obiective.</strong> Distinge alimentarea de comunicație, adresa unui modul de numele unui motor și configurația salvată de hardware-ul detectat. Partea de mai sus despre bulk caching este nivelul avansat; protocolul de aici poate fi urmat înaintea optimizării citirilor. Prerechizite: <a href="https://ftcprogrammingatlas.com/node/999586">arhitectura sistemului</a> și <a href="https://ftcprogrammingatlas.com/node/999483">cablarea și Control Hub</a>.</p>
<h3>Două legături externe, două responsabilități</h3>
<p>În configurația Control Hub + Expansion Hub, ghidul REV separă cablul XT pentru alimentare de cablul JST-PH cu trei pini pentru RS485. Acesta este un traseu de comunicație între module, nu conexiunea Wi-Fi dintre Driver Station și Robot Controller. Vezi <a href="https://docs.revrobotics.com/duo-control/menu/adding-more-motors/adding-an-expansion-hub">REV — Adding an Expansion Hub</a>.</p>
<p>Model conceptual: fiecare modul oferă dispozitive la care programul trebuie să poată ajunge. Energia permite funcționarea, iar comunicația permite schimbul de comenzi și date. Dacă observi că DS comunică cu RC, ai verificat o legătură diferită de cea spre modulul extern. Nu deduce dintr-o singură observație că întregul lanț este sănătos.</p>
<p>Înaintea inspecției fizice, oprește operarea robotului și urmează procedura atelierului pentru deconectare și sprijinirea mecanismelor. Nu scoate RS485 sau alimentarea în timpul unei mișcări ca să provoci un defect. Laboratoarele de diagnostic trebuie să protejeze mecanismul înainte să urmărească mesajul software.</p>
<h3>Adresa modulului nu este portul motorului</h3>
<table><thead><tr><th>Identificator</th><th>Rol</th><th>Exemplu conceptual</th></tr></thead><tbody>
<tr><td>Adresa modulului</td><td>Diferențiază modulul în comunicația corespunzătoare</td><td>Modulul extern identificat în configurație</td></tr>
<tr><td>Portul dispozitivului</td><td>Poziția conexiunii pe acel modul</td><td>Motorul conectat în portul 0</td></tr>
<tr><td>Numele logic</td><td>Referința folosită de program</td><td>liftLeft în configurație și hardwareMap</td></tr>
<tr><td>Identificatorul fizic din inventar</td><td>Urmărește piesa reală și revizia</td><td>Eticheta internă a modulului de rezervă</td></tr>
</tbody></table>
<p>Două motoare aflate în portul 0 pe module diferite nu sunt același dispozitiv. În documente, scrie perechea modul–port înainte de numele logic. Într-un desen public folosește etichete neutre; identificatorii privați rămân în inventarul intern.</p>
<h3>Când investighezi adresa și când nu o schimbi</h3>
<p>Wiki-ul FIRST despre două Expansion Hub-uri descrie configurația istorică cu telefon RC. Explică necesitatea adreselor neconflictuale în acea configurație și precizează că un Control Hub are adresă rezervată: pentru un singur Expansion Hub conectat la el nu este necesară schimbarea adresei ca pas obișnuit. Sursa: <a href="https://github.com/FIRST-Tech-Challenge/FtcRobotController/wiki/Using-Two-Expansion-Hubs">FIRST — Using Two Expansion Hubs</a>. Referințele istorice la regulament din acea pagină nu stabilesc eligibilitatea configurației în sezonul curent.</p>
<p>Nu modifica adresele doar fiindcă un modul lipsește. Întâi identifică topologia, alimentarea, conexiunile și configurația activă. O modificare de adresă poate face configurația existentă necorespunzătoare. Înaintea unei asemenea intervenții documentate, păstrează configurația anterioară și notează ce identificator urmează să schimbi. Nu transforma o operație avansată într-un ritual de pornire.</p>
<h3>Configurație așteptată versus detectare observată</h3>
<p>Configurația salvată arată cum programul se așteaptă să găsească robotul. Detectarea arată ce poate identifica sistemul în condițiile respective. Păstrează ambele informații. Dacă rescrii configurația imediat după dispariția unui modul, poți pierde comparația care te ajuta să localizezi problema.</p>
<p>În ghidul REV, adăugarea trece prin Configure Robot, o configurație nouă și Control Hub Portal. Denumirile și ecranele se verifică pentru versiunea instalată. Lucrează într-o copie atunci când experimentezi; nu suprascrie fără motiv configurația care a trecut testele. Confirmă că numele dispozitivelor și modulele corespund schemei înainte să inițializezi programul.</p>
<h3>Un modul absent la pornire și unul pierdut în mers</h3>
<p>Primul caz cere compararea stării inițiale: ce era conectat, ce configurație era activă și ce s-a detectat? Al doilea cere și cronologia: care este ultima observație validă, ce sarcină exista și ce mesaj a apărut? O citire reușită după reconectare nu dovedește ce s-a întâmplat în intervalul întreruperii.</p>
<p>REV recomandă colectarea indicatorilor relevanți: schimbări recente de firmware, comportamentul LED, mesajul RC/DS și problemele dintre module. Folosește <a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/expansion-hub-troubleshooting">ghidul oficial de diagnostic</a>. Nu inventa un cod LED după o singură culoare și nu extrapola o secvență de la alt dispozitiv. Pagina conține și proceduri pentru configurații cu telefon; alege numai procedura potrivită topologiei tale.</p>
<h3>Protocol de izolare fără schimbări simultane</h3>
<ol><li>Înregistrează mesajul exact, momentul, configurația activă și ultima schimbare cunoscută. Salvează logurile înaintea operațiilor care le-ar putea elimina.</li><li>Pregătește robotul pentru intervenție. Urmărește separat alimentarea și RS485 în schema și inspecția aprobate.</li><li>Compară detectarea cu configurația așteptată. Identifică dacă lipsește întregul modul sau numai dispozitivul asociat unui port.</li><li>Dacă procedura atelierului permite substituția, schimbă un singur cablu cu unul compatibil și verificat, numai în stare nealimentată. Notează exact schimbarea.</li><li>Repetă aceeași verificare după pornire, fără activarea mecanismului. Dacă rezultatul diferă, păstrează observația și investighează înainte să declari cauza certă.</li><li>Revino la configurația documentată sau păstrează remedierea aprobată. Mișcarea se testează separat, după inspecție și cu condiții controlate.</li></ol>
<p>Un modul detectat din nou este un criteriu intermediar. Recuperarea completă cere mapare corectă, citiri plauzibile și actuale și comportament verificat al subsistemului. Dacă s-a pierdut referința fizică, revizuiește starea și procedura de homing înainte să reiei o țintă veche.</p>
<h3>Laborator CSE-03 — compară trei dosare de diagnostic</h3>
<p><strong>Input.</strong> Trei fișe didactice: A are DS–RC conectat și modul extern absent; B are ambele module detectate și un nume logic greșit; C are citiri repetate dintr-un cache fără invalidare. Sunt scenarii conceptuale, nu defecte demonstrate pe hardware.</p>
<p><strong>Procedură.</strong> Pentru fiecare fișă, desenează traseul informației, identifică observația deja demonstrată și propune o verificare care separă două ipoteze. La A nu confunda Wi-Fi cu RS485. La B urmărește modulul și portul înainte să înlocuiești cablul. La C verifică politica de cache înainte să declari că transportul nu funcționează. Nu presupune că acestea sunt singurele cauze posibile.</p>
<p><strong>Rezultat așteptat.</strong> Trei ipoteze argumentate, fiecare cu test, rezultat posibil și următor pas. <strong>Observat.</strong> Necompletat până la executarea laboratorului. <strong>Verificare.</strong> Un coleg trebuie să explice ce concluzie nu este permisă de datele fișei. <strong>Revenire.</strong> Exercițiul pe documente nu modifică robotul. O probă fizică ulterioară necesită plan separat, backup și restaurarea/verificarea configurației înainte de operare.</p>
<h3>Evaluare și provocare</h3>
<p>De ce o conexiune DS–RC bună nu demonstrează legătura spre Expansion Hub? Care este diferența dintre adresa modulului și portul motorului? De ce o schimbare de adresă poate afecta o configurație salvată? Ce dovadă separă „modul nedetectat” de „program care citește dispozitivul greșit”?</p>
<p><strong>Provocare.</strong> Primești un jurnal cu două schimbări simultane: cablu înlocuit și configurație recreată. Robotul revine. Scrie ce se poate afirma sigur și ce experiment controlat ar separa ipotezele. Revenirea nu este, singură, dovada că ambele schimbări erau necesare.</p>
<p><strong>Glosar.</strong> Topologie: organizarea conexiunilor. Adresă: identificator în comunicația relevantă. Configurație: asocierea așteptată dintre module, porturi și nume. Detectare: observația disponibilă la verificare. Cache: date reutilizate de software, distincte de o tranzacție nouă.</p>
<p><strong>Stare editorială.</strong> CSE-03 RO; exemple neutre. Hardware nevalidat și capturi suplimentare MEDIA REQUIRED. Sursele sunt legate lângă afirmații. Conținutul avansat și resursele existente sunt păstrate. Urmează <a href="https://ftcprogrammingatlas.com/node/999573">Driver Hub</a>.</p></section>
</article>$cse$ where project_id='ftc-main' and id=999529;
update public.atlas_translations set value=$cse$<blockquote data-cse-translation-status="CSE-03-pending"><p><strong>Romanian expansion available.</strong> CSE-03 is available in Romanian; the English text below covers the earlier revision.</p></blockquote>
$cse$||value where project_id='ftc-main' and entity_type='node' and entity_id=999529 and field_name='content' and language='en' and position('CSE-03-pending' in value)=0;
commit;
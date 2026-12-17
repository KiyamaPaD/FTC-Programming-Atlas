begin;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999530) is distinct from '43d162300a273119e7911bdedc5461a8' then raise exception 'Source changed'; end if; end $guard$;
update public.atlas_nodes set content=replace(content,'</article>',$cse$
<section data-cse-module="CSE-22" data-cse-status="documented-logcat-stacktrace-device-validation-pending">
<h2>CSE-22 — Logcat și analiza stack trace-urilor</h2>
<p>Un log util trebuie să păstreze contextul în care a apărut eroarea. O singură linie roșie poate arăta consecința unei probleme, iar un filtru prea strict poate ascunde evenimentul care a precedat-o. Capitolul construiește un flux de colectare, citire și interpretare, cu separarea observației de explicație.</p>
<p><strong>Prerechizite:</strong> <a href="https://ftcprogrammingatlas.com/node/999469">CSE-21 — stația ADB</a>; CSE-10 și CSE-19 din această lecție pentru procese și bind. <strong>Obiective:</strong> alegi bufferele, păstrezi timestamp/PID/TID, filtrezi fără să pierzi originalul și urmărești lanțul unei excepții. Exemplele sunt neutre și sintetice; nu reproduc un incident privat.</p>
<h3>1. Buffere circulare, nu arhivă permanentă</h3>
<p><a href="https://developer.android.com/tools/logcat">Android — Logcat command-line tool</a> descrie buffere circulare gestionate de logd. Printre ele, main conține majoritatea mesajelor aplicațiilor, system mesaje ale sistemului, iar crash informații despre căderi. Disponibilitatea opțiunilor depinde de Android; începe cu ajutorul dispozitivului și nu presupune toate funcțiile unui Android recent.</p>
<p>Circular înseamnă că datele vechi pot fi înlocuite. Dacă ai colectat târziu, începutul problemei poate lipsi. Un export fără erori nu demonstrează că nu a existat o eroare; poate acoperi alt interval, alt dispozitiv sau alte buffere. Notează aceste limite înainte de interpretare.</p>
<p>Nu curăța bufferele ca prim pas al unei investigații. Păstrează întâi ce există. O probă controlată ulterioară poate avea propria metodă de colectare, dar nu trebuie să distrugă singura urmă a evenimentului inițial.</p>
<h3>2. Export explicit pe ținta corectă</h3>
<p>În exemple, adb reprezintă executabilul deja identificat în CSE-21, iar SERIAL trebuie înlocuit cu transportul ales. Comenzile sunt documentate; nu au fost executate pe robot în această etapă.</p>
<pre><code class="language-text">adb -s SERIAL logcat --help
adb -s SERIAL logcat -b main -b system -b crash -v threadtime -d &gt; "capture_01.txt"
adb -s SERIAL logcat -b crash -v threadtime -d &gt; "crash_01.txt"
</code></pre>
<p><a href="https://android.googlesource.com/platform/system/logging/+/refs/heads/main/logcat/logcat.cpp">Ajutorul din sursa AOSP Logcat</a> documentează selectarea bufferelor prin -b și exportul finit cu -d. Redirecționarea prin &gt; este făcută de shell-ul calculatorului; fișierul exemplului este local. Nu o confunda cu opțiunea -f a uneltei care rulează pe Android.</p>
<p>Folosește nume noi pentru fiecare captură, ca să nu suprascrii originalul. Verifică rezultatul comenzii, existența fișierului, dimensiunea și conținutul. Un fișier creat nu certifică succesul colectării: poate fi gol sau comanda poate avea o eroare separată pe stderr. Înregistrează și mesajele terminalului.</p>
<p>Fără -d, colectarea poate continua până o oprești. Definește intervalul și metoda de oprire. Nu lăsa o sesiune să crească nelimitat doar pentru a obține mai multe date. Pentru comparație, păstrează aceleași buffere, format și condiții.</p>
<h3>3. Citește metadatele înainte de mesaj</h3>
<table><thead><tr><th>Câmp</th><th>Întrebarea</th><th>Limită</th></tr></thead><tbody>
<tr><td>Timestamp</td><td>Când a fost înregistrat mesajul?</td><td>Ceasul și rezoluția nu sunt automat comparabile cu alt dispozitiv.</td></tr>
<tr><td>PID</td><td>Ce proces a emis mesajul?</td><td>Numărul singur nu identifică permanent o instanță.</td></tr>
<tr><td>TID</td><td>Ce thread a emis mesajul?</td><td>Nu reprezintă singur o funcție stabilă a aplicației.</td></tr>
<tr><td>Tag</td><td>Ce componentă a etichetat mesajul?</td><td>Nu este obligatoriu numele pachetului.</td></tr>
<tr><td>Prioritate</td><td>La ce nivel a fost emis?</td><td>Nu este un verdict automat asupra cauzei.</td></tr>
</tbody></table>
<p>Formatul threadtime păstrează dată/timp, PID, TID, prioritate și tag. Un exemplu fictiv de antet este <code>12-17 10:00:00.100 4200 4208 E DemoConfig</code>. Valorile sunt inventate pentru citire; nu identifica un robot real după ele.</p>
<p>La un restart de proces, un filtru fixat pe PID-ul precedent poate rata noua instanță. Leagă identificatorii de evenimentele de pornire și de intervalul capturii. Pentru ceasuri nesincronizate, raportează intervale și incertitudine, după metoda CSE-20.</p>
<h3>4. Priorități și filtre în linia de comandă</h3>
<p>Logcat folosește niveluri precum Verbose, Debug, Info, Warning, Error și Fatal. Un filtru tag:prioritate păstrează nivelul cerut și cele superioare; Silent suprimă afișarea. Filtrul CLI nu este limbajul de căutare din fereastra Android Studio.</p>
<pre><code class="language-text">adb -s SERIAL logcat -v threadtime -d "DemoConfig:D" "*:S"
</code></pre>
<p>Exemplul selectează tagul demonstrativ, nu toate mesajele pachetului. Ghilimelele păstrează expresia cu asterisc ca argument pentru unealtă. Salvează mai întâi o captură mai largă; selecția este o vedere de analiză. Un filtru Error poate elimina tocmai avertismentul sau schimbarea de stare care explică problema.</p>
<p>În sursa AOSP, --pid limitează ieșirea la un proces acolo unde opțiunea este disponibilă. Verifică --help pe țintă înainte de folosire. Nu interpreta lipsa unui mesaj după filtrare ca dovadă că acel eveniment nu s-a produs.</p>
<h3>5. Android Studio: alt limbaj de căutare</h3>
<p><a href="https://developer.android.com/studio/debug/logcat">Android — View logs with Logcat</a> documentează fereastra View → Tool Windows → Logcat și căutări prin tag, package, process, message și level. Expresii precum <code>package:mine</code>, <code>is:crash</code> și <code>is:stacktrace</code> aparțin interfeței IDE; nu se copiază drept opțiuni adb.</p>
<p>package:mine se raportează la pachetele proiectului deschis. Verifică proiectul și dispozitivul selectat. Un tab sau un panou divizat poate avea altă țintă ori interogare. Înainte de export sau captură, consemnează ce privești, nu doar că „Logcat era deschis”.</p>
<p>Documentația precizează și că filtrul age compară timpul cu ceasul calculatorului. Dacă dispozitivul are altă oră, o selecție pe ultimele minute poate induce în eroare. Păstrează datele brute și verifică intervalul real înainte să restrângi căutarea.</p>
<h3>6. Stack trace-ul este o structură</h3>
<p><a href="https://docs.oracle.com/javase/8/docs/api/java/lang/Throwable.html">Java Throwable</a> descrie excepția, snapshot-ul stivei, cauza și excepțiile suprimate. Linia inițială numește excepția și mesajul; cadrele at indică traseul apelurilor. Caused by introduce o cauză înlănțuită, iar Suppressed păstrează o excepție separată asociată celei principale.</p>
<p>Abrevierea „... N more” poate reprezenta cadre comune cu excepția înconjurătoare. Nu este în mod necesar o tăiere accidentală a fișierului. Citește împreună excepția, cauza și cadrele relevante. Un fragment extras după un singur cuvânt poate pierde această structură.</p>
<p>Cea mai adâncă excepție disponibilă este un indiciu tehnic, nu automat cauza completă a incidentului. Mai trebuie explicat de ce programul a ajuns la acea operație cu acele date. Un cadru dintr-o bibliotecă nu dovedește singur că biblioteca este defectă.</p>
<h3>7. Exemplu sintetic de lanț cauzal</h3>
<pre><code class="language-text">EXEMPLU FICTIV — nu captură de pe Android
java.lang.IllegalStateException: Demo configuration rejected
    at demo.Loader.load(Loader.java:20)
    at demo.TraceLab.main(TraceLab.java:8)
    Suppressed: java.lang.RuntimeException: Demo cleanup warning
        at demo.Loader.cleanup(Loader.java:31)
Caused by: java.lang.IllegalArgumentException: Demo value outside range
    at demo.Validator.check(Validator.java:12)
    at demo.Loader.load(Loader.java:18)
    ... 1 more
</code></pre>
<p>Excepția de nivel superior raportează respingerea configurației. Cauza declarată indică o validare de valoare, iar mesajul Suppressed nu trebuie confundat cu acea cauză. Următoarea verificare privește valoarea primită și regula de validare din buildul corespunzător. Exemplul nu permite deducerea valorii reale.</p>
<p>Același stack trace poate fi tipărit după prinderea unei excepții. Prezența lui nu dovedește singură terminarea procesului. Pentru a afirma un crash, caută dovezi privind căderea și viața procesului, nu doar forma textului. Nici absența unui trace Java nu exclude alte tipuri de defecțiune.</p>
<h3>8. De la linia de cod la buildul instalat</h3>
<p>O referință Loader.java:20 este utilă numai dacă sursa corespunde artefactului analizat. După modificări, aceeași linie poate avea alt conținut. Păstrează commitul, buildul, versiunea și identificarea APK-ului, conform CSE-15. O sursă care compilează pe laptop nu certifică versiunea instalată.</p>
<p>Dacă numele au fost transformate prin optimizare sau obfuscare, analiza poate cere artefactele potrivite de mapare. Nu inventa un nume de metodă lipsă. Notează și lipsa numerelor de linie sau a simbolurilor ca limită a dovezilor. Nu schimba dependențe înainte să salvezi starea care a produs captura.</p>
<h3>9. Analiză cauzală fără salturi</h3>
<ol><li>Identifică intervalul afectat și ultimul comportament valid observat.</li><li>Găsește prima schimbare relevantă, nu doar ultimul Error afișat.</li><li>Grupează mesajele după proces, thread și operație, păstrând contextul.</li><li>Urmărește lanțul excepției și operația care a eșuat.</li><li>Formulează o ipoteză și o verificare care o diferențiază de alternative.</li><li>Documentează separat recuperarea accesului și validarea remedierii.</li></ol>
<p>Ordinea temporală susține o investigație, fără să demonstreze automat cauzalitatea. Un timeout poate fi consecința unui serviciu oprit anterior. Două mesaje apropiate pot proveni din operații independente. Păstrează și explicațiile încă posibile în fișa CSE-20.</p>
<h3>Laborator pasiv și predare</h3>
<p>Analizează exemplul fictiv și două variante: captura conține numai linia IllegalStateException; filtrul păstrează numai PID-ul de dinaintea relansării. Pentru fiecare, scrie informația lipsă, concluzia permisă și următoarea colectare necesară. Nu completa din imaginație cadre, PID-uri sau momente absente.</p>
<p><strong>Rezultat așteptat:</strong> distingi cauza declarată de mesajul superior și de Suppressed, apoi explici pierderile produse de selecție. <strong>Execuție hardware:</strong> neefectuată. <strong>Revenire:</strong> laboratorul este pe text și nu schimbă dispozitive. Comenzile de export sunt exemple de aplicat pe o țintă identificată.</p>
<p>Predarea include fișierul original, comanda și rezultatul colectării, ținta, bufferele, formatul, intervalul și buildul. Copia publică exclude datele private; originalul păstrat controlat rămâne separat de fragmentele editate pentru explicație. Capturile de ecran completează fișierul, fără să îl înlocuiască.</p>
<p><strong>Stare editorială:</strong> CSE-22 RO, 17 decembrie 2026. Documentație și exerciții sintetice; exporturile ADB, filtrele IDE pe versiunea instalată și capturile proprii rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. EN după RO. Urmează CSE-23 — Processes, Threads, CPU &amp; Memory.</p>
</section>
</article>$cse$) where project_id='ftc-main' and id=999530;
update public.atlas_translations set value=$cse$<blockquote data-cse-translation-status="CSE-22-pending"><p><strong>Romanian expansion available.</strong> CSE-22 Logcat collection, filtering and stack trace analysis have been added in Romanian. The earlier English revision below does not include this expansion; device collection and IDE validation remain pending.</p></blockquote>
$cse$||value where project_id='ftc-main' and entity_type='node' and entity_id=999530 and field_name='content' and language='en' and position('CSE-22-pending' in value)=0;
commit;

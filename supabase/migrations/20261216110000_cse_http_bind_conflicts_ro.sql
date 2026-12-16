begin;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999530) is distinct from '865658bf108efb9eecc14e88b0b5afda' then raise exception 'Source changed'; end if; end $guard$;
update public.atlas_nodes set content=replace(content,'</article>',$cse$
<section data-cse-module="CSE-19" data-cse-status="documented-http-bind-diagnostics-device-validation-pending">
<h2>CSE-19 — Servere HTTP, porturi și conflicte de bind</h2>
<p>O eroare la pornirea unui server poate apărea în timp ce rețeaua Wi-Fi există și alte funcții ale dispozitivului răspund. Scopul capitolului este să identifici componenta care încearcă să ocupe un endpoint local, să păstrezi dovezile și să verifici o remediere controlată. O excepție cu numele unei biblioteci arată locul unei operații, fără să identifice automat autorul configurației greșite.</p>
<p><strong>Prerechizite:</strong> <a href="https://ftcprogrammingatlas.com/node/999574">CSE-16–18 — rețele și metrici</a>, plus CSE-10 din această lecție pentru procese și restarturi. <strong>Obiective:</strong> deosebești listener-ul de ruta HTTP, interpretezi BindException, construiești inventarul serviciilor și al dependențelor și reproduci local un conflict. Capitolul folosește documentație și exemple generice, fără un incident privat.</p>
<h3>1. Listener, port și rută</h3>
<p>Un listener TCP așteaptă conexiuni pe un endpoint local. O cerere HTTP folosește apoi o cale, precum <code>/</code> sau <code>/dash</code>, pentru a selecta resursa din serviciu. Mai multe rute pot fi gestionate prin același listener. Adăugarea unei pagini nu cere prin definiție un nou server care încearcă să ocupe același port.</p>
<p>Exemplu conceptual: un serviciu acceptă conexiunile pe un port și distribuie cererile către două handlere. Acesta este un model diferit de două obiecte server independente care încearcă să asculte pe același endpoint. În primul caz investighezi înregistrarea rutelor; în al doilea, proprietatea și pornirea listener-elor. Nu deduce modelul numai din aspectul paginii.</p>
<p>Inventarul trebuie să includă dispozitivul, protocolul, adresa locală de bind, portul, biblioteca și componenta responsabilă. În exemplul de laborator folosim loopback: serverul este pe calculatorul care execută programul. Adresa loopback a laptopului nu desemnează hub-ul.</p>
<h3>2. Ce spune BindException</h3>
<p><a href="https://docs.oracle.com/javase/8/docs/api/java/net/BindException.html">Java BindException</a> semnalează eșecul asocierii unui socket cu o adresă și un port local. Documentația enumeră ca situații tipice portul ocupat sau o adresă locală care nu poate fi atribuită. Citește și mesajul concret; nu transforma orice BindException în verdictul „două copii de Dashboard”.</p>
<pre><code class="language-text">EXEMPLU DIDACTIC, nu captură și nu stack trace complet:
java.net.BindException: Address already in use
... NanoHTTPD$ServerRunnable.run(...)
</code></pre>
<p>Acest fragment orientează investigația către bind. Nu oferă singur portul, proprietarul listener-ului existent sau numărul de procese. Completează cu excepția integrală, mesajele din jur, identificarea buildului și momentul pornirii. Dacă adresa sau portul nu apar în dovezi, păstrează-le necunoscute până la verificare.</p>
<h3>3. NanoHTTPD este un indiciu de implementare</h3>
<p>În <a href="https://android.googlesource.com/platform/external/nanohttpd/+/d06acf2b280ff10d396647e3f0f0efe4a65c74af/core/src/main/java/fi/iki/elonen/NanoHTTPD.java">sursa NanoHTTPD păstrată la o revizie fixă în Android</a>, ServerRunnable încearcă bind înainte de bucla de acceptare și reține o excepție de I/O la eșec. Aceasta explică de ce un nume de thread sau o clasă de server poate apărea în diagnostic.</p>
<p>Revizia citată nu este declarată identică bibliotecii din orice APK FTC. Identifică artefactul și versiunea efectiv rezolvată în proiect. Un nume de clasă comun poate apărea în componente diferite. Pentru a atribui cauza, urmărește cine construiește serverul, cine îi cere pornirea și ce endpoint primește.</p>
<p>O buclă de relansare poate repeta aceeași eroare fără să clarifice cauza inițială. Leagă evenimentele de instanță, proces și build folosind metoda din CSE-10. Numărul thread-ului nu este un identificator universal de serviciu și nu trebuie folosit singur pentru comparații între rulări.</p>
<h3>4. Dashboard și Panels: inventar pe produs</h3>
<table><thead><tr><th>Componentă documentată</th><th>Reper Control Hub</th><th>Interpretare</th></tr></thead><tbody>
<tr><td>FTC Dashboard</td><td>http://192.168.43.1:8080/dash</td><td>Portul și calea sunt componente diferite.</td></tr>
<tr><td>Panels</td><td>192.168.43.1:8001</td><td>Punct de acces din documentația produsului; confirmă versiunea.</td></tr>
<tr><td>Server propriu</td><td>Necunoscut până la inventar</td><td>Nu copia portul unui alt serviciu fără plan.</td></tr>
</tbody></table>
<p><a href="https://acmerobotics.github.io/ftc-dashboard/gettingstarted">Dashboard Getting Started</a> oferă URL-ul de mai sus, iar <a href="https://acmerobotics.github.io/ftc-dashboard/javadoc/com/acmerobotics/dashboard/FtcDashboard.html">FtcDashboard Javadoc</a> documentează attachWebServer cu un WebHandlerManager. Aceste repere susțin distincția dintre integrarea cu serverul și pornirea unui listener separat. Nu iniția manual o a doua instanță numai fiindcă pagina nu apare.</p>
<p><a href="https://panels.bylazar.com/docs/com.bylazar.docs/Accessing%20Panels/">Panels — Accessing Panels</a> indică punctul de acces 8001 în conținutul indexat. <a href="https://ftcontrol.bylazar.com/docs/panels/overview/">Documentația anterioară FTControl</a> folosește același reper și trimite explicit la documentația Panels 1.0. Nu tratăm pagina veche drept inventar complet al pluginurilor actuale. Un port diferit nu certifică întreaga compatibilitate a două biblioteci.</p>
<h3>5. Viața unui server și pornirea repetată</h3>
<p>Un server propriu trebuie să aibă un responsabil clar pentru creare, pornire, oprire și tratarea erorilor. Dacă îl construiești în mai multe locuri, două componente pot considera fiecare că trebuie să îl pornească. Dacă îl construiești într-un callback repetat, frecvența acelui callback devine relevantă. Verifică traseul real al apelurilor înainte să modifici portul.</p>
<p>Separă serverul gestionat de aplicație sau bibliotecă de un server pe care îl deții în codul propriu. Nu aplica mecanic aceeași regulă de oprire ambelor. Documentează durata de viață cerută: o activitate, un serviciu sau o operație bine delimitată. Capitolul nu prescrie un hook FTC universal pentru toate bibliotecile.</p>
<p>O cerere de oprire, finalizarea thread-ului și eliberarea resursei sunt etape care trebuie verificate. În cod concurent, o variabilă booleană fără protecția potrivită nu garantează pornire unică. Pentru depanare, loghează identitatea instanței și tranzițiile relevante, cu ritm limitat, fără să inunzi logurile.</p>
<h3>6. Reuse address și TIME_WAIT</h3>
<p><a href="https://docs.oracle.com/javase/8/docs/api/java/net/ServerSocket.html">ServerSocket</a> documentează SO_REUSEADDR și situațiile legate de conexiuni TCP rămase temporar în TIME_WAIT. Opțiunea este configurată înainte de bind, iar comportamentul modificării ei după bind nu este definit de acel contract. Nu rezultă că poți porni arbitrar doi proprietari activi ai aceluiași endpoint.</p>
<p>Prin urmare, „activează reuse” nu este un diagnostic suficient. Mai întâi stabilește dacă ai un listener activ, un ciclu de oprire incomplet sau altă condiție documentată. Nu confunda starea unei conexiuni închise cu un proces care continuă să asculte. Laboratorul de mai jos evită schimburi de date și nu reproduce TIME_WAIT.</p>
<h3>7. Dependențe Gradle versus servere active</h3>
<p><a href="https://docs.gradle.org/current/userguide/viewing_debugging_dependencies.html">Gradle — Viewing Dependencies</a> documentează dependencies și dependencyInsight pentru graful rezolvat, proveniența și selecția versiunilor. O bibliotecă poate ajunge tranzitiv, fără o linie directă în fișierul pe care îl verifici. Două versiuni cerute nu implică automat două copii active ale serverului la runtime.</p>
<pre><code class="language-text">Exemple pentru un proiect și o variantă care au aceste nume:
./gradlew :TeamCode:dependencies --configuration debugRuntimeClasspath
./gradlew :TeamCode:dependencyInsight --configuration debugRuntimeClasspath --dependency dashboard
</code></pre>
<p>Pe Windows se folosește wrapper-ul disponibil, de regulă gradlew.bat. Confirmă numele modulului și configurației din proiect; exemplele nu au fost executate asupra unui proiect de robot în această etapă. Raportul Gradle răspunde ce s-a rezolvat la build, nu cine deține un socket în procesul instalat.</p>
<p>Nu aplica exclude în bloc și nu schimba SDK-ul pentru a elimina un mesaj fără să înțelegi graful. Păstrează commitul, raportul, APK-ul și versiunea instalată. Dacă buildul se schimbă, dar robotul rulează un APK anterior, comparația nu testează remedierea propusă.</p>
<h3>8. Laborator local: endpoint ocupat și eliberat</h3>
<p>Programul Python deschide un listener TCP numai pe <code>127.0.0.1</code>, cu un port temporar ales de sistem, apoi încearcă același endpoint. Nu este server HTTP, nu acceptă clienți și nu contactează robotul. Consultă <a href="https://docs.python.org/3/library/socket.html">documentația Python socket</a> pentru API și diferențele dintre sisteme.</p>
<pre><code class="language-python">import errno
import socket

def local_socket():
    s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    if hasattr(socket, "SO_EXCLUSIVEADDRUSE"):
        s.setsockopt(socket.SOL_SOCKET, socket.SO_EXCLUSIVEADDRUSE, 1)
    return s

with local_socket() as first:
    first.bind(("127.0.0.1", 0))
    first.listen(1)
    address = first.getsockname()
    with local_socket() as second:
        try:
            second.bind(address)
        except OSError as exc:
            assert exc.errno == errno.EADDRINUSE, repr(exc)
            print("CONFLICT_CONFIRMED")
        else:
            raise AssertionError("Expected an occupied endpoint")

with local_socket() as after_close:
    after_close.bind(address)
    after_close.listen(1)
    print("REBIND_AFTER_CLOSE_CONFIRMED")
</code></pre>
<p><strong>Rezultat așteptat:</strong> conflict confirmat cât timp primul listener este activ, apoi bind reușit după închiderea lui. Numărul portului nu este fix. Mesajele și codurile platformei pot diferi; o altă eroare nu trebuie reinterpretată drept succes. O ocupare concurentă de către alt proces poate afecta a doua etapă și cere investigație, nu repetare nelimitată.</p>
<p><strong>Limite și revenire:</strong> blocurile with închid socket-urile la ieșire; nu se modifică setări permanente. Rezultatul local demonstrează mecanismul de bază în mediul rulat. Nu identifică proprietarul unui port pe Android și nu validează integrarea Dashboard/Panels pe hardware. Nu folosi 8080 sau 8001 pentru această demonstrație.</p>
<h3>9. Dosar generic de diagnostic</h3>
<ol><li>Păstrează stack trace-ul complet, logurile dinaintea erorii și identitatea buildului.</li><li>Identifică endpoint-ul solicitat și componenta care încearcă bind.</li><li>Inventariază listener-ele și locurile de pornire; păstrează necunoscutele explicit.</li><li>Compară graful dependențelor cu configurația cunoscută anterior.</li><li>Aplică o schimbare justificată într-o copie de lucru și verifică APK-ul instalat.</li><li>Repetă pornirea și oprirea prevăzute de aplicație; confirmă serviciile necesare și absența repetării erorii.</li></ol>
<p>Dacă portul nu apare în fragment, următoarea sarcină este obținerea lui din configurație sau dovezi suplimentare. Nu ghici portul din numele NanoHTTPD. Dacă aceeași pagină răspunde, verifică ce instanță a servit-o; răspunsul poate proveni tocmai de la listener-ul deja activ.</p>
<p>Un restart care elimină temporar simptomul nu demonstrează corectitudinea ciclului de viață. Păstrează criterii separate pentru recuperarea accesului, reproducerea cauzei și verificarea remedierii. Revenirea la un baseline urmează CSE-15, fără ștergeri Android sau updateuri nediferențiate ca prim pas.</p>
<h3>Evaluare și continuare</h3>
<p><strong>Întrebări:</strong> cum coexistă mai multe rute pe un port? Ce informații lipsesc dintr-o linie BindException? De ce raportul Gradle nu identifică proprietarul socket-ului? De ce SO_REUSEADDR nu înlocuiește gestionarea instanțelor? Ce a demonstrat laboratorul și ce nu a testat? <strong>Master challenge:</strong> completează inventarul serviciilor unui proiect de test cu sursa fiecărei valori și traseul de pornire/oprire, fără să atingi servicii necunoscute.</p>
<p><strong>Glosar:</strong> bind — asociere cu un endpoint local; listener — socket care așteaptă conexiuni; handler — componentă care tratează o cerere; rută — cale HTTP asociată unei funcții; dependență tranzitivă — artefact adus de alt artefact; baseline — configurație de referință documentată.</p>
<p><strong>Stare editorială:</strong> CSE-19 RO, 16 decembrie 2026. Documentație și laborator local; integrarea bibliotecilor, inventarul porturilor pe Android și probele de pornire/oprire pe robot rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. EN după RO. Urmează CSE-20 — Wireless Diagnostics.</p>
</section>
</article>$cse$) where project_id='ftc-main' and id=999530;
update public.atlas_translations set value=$cse$<blockquote data-cse-translation-status="CSE-19-pending"><p><strong>Romanian expansion available.</strong> CSE-19 HTTP servers, bind conflicts and dependency diagnostics have been added in Romanian with a local socket lab. The earlier English revision below does not include this expansion; device integration remains pending.</p></blockquote>
$cse$||value where project_id='ftc-main' and entity_type='node' and entity_id=999530 and field_name='content' and language='en' and position('CSE-19-pending' in value)=0;
commit;

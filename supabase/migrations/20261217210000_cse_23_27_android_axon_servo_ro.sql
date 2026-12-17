begin;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999547) is distinct from '70384eadc9ef84cee760aa47184a7f01' then raise exception 'Source changed: 999547'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999531) is distinct from '7ee01b9ddfb07b677b775aab3d5c2ee7' then raise exception 'Source changed: 999531'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999511) is distinct from '6a2f6641f75837fc2f0260bc2016be11' then raise exception 'Source changed: 999511'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999474) is distinct from '376e56c9505a1c916aafc4f10ba7a85b' then raise exception 'Source changed: 999474'; end if; end $guard$;
update public.atlas_nodes set content=content||$batch$
<section data-cse-module="CSE-23" data-cse-status="documented-process-resource-core-device-validation-pending">
<h2>CSE-23 — Procese, thread-uri, CPU și memorie</h2>
<p>Un robot care reacționează târziu nu are obligatoriu o problemă Wi-Fi. Aplicația poate aștepta un rezultat, poate procesa prea multe imagini sau poate păstra o coadă de lucru care crește. Scopul capitolului este să legi simptomul de resursa și intervalul observat, fără să tratezi orice întârziere ca lipsă de putere de calcul.</p>
<p><strong>Prerechizite:</strong> contractul worker-ului din această lecție, <a href="https://ftcprogrammingatlas.com/node/999530">CSE-10 și CSE-22</a> pentru procese și loguri. La final poți separa CPU, așteptare, memorie și stocare, apoi poți pregăti o comparație reproductibilă. Nu sunt presupuse limite RAM sau praguri de CPU pentru un hub nespecificat.</p>
<h3>1. Procesul nu este thread-ul</h3>
<p><a href="https://developer.android.com/guide/components/processes-and-threads">Android — Processes and threads</a> explică procesul aplicației și thread-ul principal care gestionează în mod obișnuit interfața. Un serviciu Android nu primește automat un worker separat doar pentru că se numește serviciu. Operațiile lungi pe thread-ul UI pot bloca răspunsul interfeței.</p>
<p>În FTC identifică separat thread-ul Android UI, execuția OpMode-ului și worker-ele bibliotecilor. Nu presupune că sunt același thread sau că fiecare are propriul proces. Numele unui callback din cod nu demonstrează contextul lui de execuție. Pentru o problemă concretă, păstrează thread-ul din trace și verifică implementarea versiunii SDK.</p>
<p>Două worker-e în același proces pot împărți obiecte și pot concura pentru resurse. Un proces nou după o cădere nu moștenește automat starea Java din procesul vechi. Când reconstruiești cronologia, leagă PID-ul de instanță și interval, nu de identitatea permanentă a robotului.</p>
<h3>2. CPU ocupat versus thread care așteaptă</h3>
<table><thead><tr><th>Situație conceptuală</th><th>Ce poate face thread-ul</th><th>Ce verifici</th></tr></thead><tbody>
<tr><td>Calcul</td><td>Consumă timp CPU</td><td>Funcția costisitoare și frecvența apelurilor</td></tr>
<tr><td>I/O</td><td>Așteaptă citirea sau scrierea</td><td>Durata operației și resursa accesată</td></tr>
<tr><td>Lock</td><td>Așteaptă alt thread</td><td>Cine deține lock-ul și cât timp</td></tr>
<tr><td>Coadă</td><td>Procesează date vechi</td><td>Vârsta datelor și numărul sarcinilor restante</td></tr>
</tbody></table>
<p>CPU redus nu dovedește răspuns rapid: poți aștepta un lock. CPU ridicat nu identifică singur o funcție: trebuie corelat cu activitatea și intervalul. Procentele instrumentelor pot fi normalizate diferit în raport cu nucleele; consemnează unealta și definiția ei înainte să compari două numere.</p>
<p>Începe cu întrebarea „ce operație a durat?”, nu cu soluția „mai creez un thread”. Un worker suplimentar poate muta așteptarea, poate introduce concurență sau poate dubla producerea de date. Contractul de oprire și proprietatea accesului hardware rămân necesare.</p>
<h3>3. Coada poate îmbătrâni informația</h3>
<p>Model sintetic: o probă apare la fiecare 10 ms, iar un singur worker are nevoie de 25 ms pentru fiecare probă. Dacă le păstrează pe toate, începerile procesării sunt 0, 25, 50, 75 și 100 ms pentru sosirile 0, 10, 20, 30 și 40 ms. Așteptările cresc la 0, 15, 30, 45 și 60 ms.</p>
<p>Acesta este un calcul pe hârtie, nu un benchmark de Control Hub. El arată că lipsa pierderilor nu garantează prospețimea. Pentru un frame de viziune poate fi mai util un rezultat recent decât procesarea tuturor frame-urilor vechi. Pentru evenimente care trebuie păstrate, politica poate fi alta. Definește semantica datelor înainte să alegi politica de coadă.</p>
<p>O coadă limitată trebuie să spună ce se întâmplă la umplere: refuz, înlocuire sau alt comportament documentat. Nu elimina implicit comenzi importante. Măsoară separat timpul de calcul și timpul petrecut în coadă, altfel optimizarea poate viza jumătatea greșită.</p>
<h3>4. RAM, heap și stocare</h3>
<p>RAM este memoria de lucru; spațiul de stocare păstrează fișiere și aplicații. Heap-ul gestionat este numai o parte din memoria procesului. Buffere native, stive și resurse grafice pot conta și ele. Un APK mic nu garantează consum mic în timpul rulării, iar spațiul liber pe disc nu descrie heap-ul disponibil.</p>
<p><a href="https://developer.android.com/topic/performance/memory-overview">Android — Memory management overview</a> descrie recuperarea obiectelor inaccesibile prin garbage collection. GC nu eliberează obiectele care încă sunt accesibile din structurile programului. Frecvența alocărilor și colectările pot influența performanța, fără ca fiecare pauză observată să fie automat GC.</p>
<p>Exemplu conceptual: păstrezi fiecare frame într-o listă pentru depanare și nu limitezi lista. Faptul că procesarea frame-ului s-a terminat nu elimină referința din listă. Investigația privește cine păstrează datele, cât timp și de ce. Nu încerca să rezolvi prin apeluri repetate de colectare fără să corectezi proprietatea resurselor.</p>
<h3>5. Măsurători cu context</h3>
<p><a href="https://developer.android.com/tools/dumpsys">Android — dumpsys</a> documentează meminfo ca snapshot și procstats pentru evoluție. Formatul poate varia între versiuni. PSS distribuie costul paginilor partajate și poate ajuta comparația memoriei proceselor; nu este sinonim cu memoria obiectelor Java.</p>
<pre><code class="language-text">Exemple; SERIAL și PACKAGE se înlocuiesc cu ținta și pachetul confirmat:
adb -s SERIAL shell ps
adb -s SERIAL shell top -h
adb -s SERIAL shell dumpsys meminfo PACKAGE
</code></pre>
<p>ps și top au variante diferite pe sisteme Android diferite; citește ajutorul disponibil înainte să copiezi opțiuni pentru un Linux de desktop. Comenzile sunt documentate pentru colectare, nu au fost executate asupra unui robot în acest lot. Păstrează ieșirea completă și momentul, inclusiv erorile de permisiune sau opțiune.</p>
<p>Compară aceeași etapă a aplicației: după pornire, după un interval de lucru și după oprirea funcției. O singură valoare mare nu demonstrează scurgere de memorie. O creștere persistentă la repetarea aceleiași secvențe justifică investigația, dar trebuie deosebită de cache-ul care se stabilizează.</p>
<h3>6. ANR, crash și latență de control</h3>
<p><a href="https://developer.android.com/topic/performance/issues/anr">Android — ANRs</a> descrie lipsa de răspuns și cauze precum I/O lung, calcul sau așteptarea unui lock pe thread-ul principal. ANR nu este identic unei excepții care termină procesul. Nici o iterație FTC lentă nu trebuie declarată automat ANR Android.</p>
<p>Păstrează diagnosticul la nivelul dovezilor. Dacă ai numai perioade mari între probe, ai măsurat acele perioade. Pentru ANR caută înregistrarea relevantă și stivele; pentru crash, excepția ori dovada nativă și viața procesului. Nu importa un singur timeout Android ca termen universal pentru orice operație FTC.</p>
<h3>7. Plan de comparație</h3>
<ol><li>Identifică buildul, dispozitivul și funcția analizată.</li><li>Definește intrarea și intervalul de măsurare.</li><li>Păstrează latența funcției, vârsta rezultatului și consumul observat separat.</li><li>Schimbă o singură politică: de exemplu rata de publicare sau capacitatea cozii.</li><li>Repetă secvența și verifică oprirea worker-ului și absența acumulării.</li></ol>
<p>Nu concluziona dintr-o singură rulare că soluția este mai rapidă în orice condiție. Instrumentarea însăși are un cost; evită logarea fiecărei operații hardware doar pentru a măsura logarea. Raportează ce ai activat în plus față de configurația normală.</p>
<h3>Laborator și evaluare</h3>
<p>Pentru modelul cozii, calculează momentul terminării fiecărei probe și vârsta ei la publicare. Apoi propune o politică pentru frame-uri recente și una pentru evenimente care nu pot fi omise. Explică de ce aceeași politică nu este potrivită automat ambelor.</p>
<p>Dosar fictiv suplimentar: memoria crește în primele secunde și apoi rămâne aproximativ constantă. Scrie două explicații compatibile și ce repetări lipsesc înainte să afirmi o scurgere. <strong>Rezultat observat pe hardware:</strong> neexecutat. Exercițiile sunt pasive și nu modifică sisteme.</p>
<p><strong>Predare:</strong> definiția metricii, date brute, build, condiții, comparație și limite. Poți explica de ce un thread „ocupat” nu înseamnă mereu CPU ocupat? De ce get-state ADB nu validează resursele aplicației? De ce un cache și o acumulare nelimitată trebuie diferențiate?</p>
<p><strong>Stare editorială:</strong> CSE-23 RO, 17 decembrie 2026. Profilarea, interpretarea ieșirilor pe OS identificat și capturile proprii rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. EN ulterior.</p>
</section>
$batch$ where project_id='ftc-main' and id=999547;
update public.atlas_translations set value=$batch$<blockquote data-cse-translation-status="CSE-23-pending"><p><strong>Romanian expansion available.</strong> CSE-23 documentation has been added in Romanian. The earlier English revision below does not include this expansion; device and visual validation remain pending.</p></blockquote>
$batch$||value where project_id='ftc-main' and entity_type='node' and entity_id=999547 and field_name='content' and language='en' and position('CSE-23-pending' in value)=0;
update public.atlas_nodes set content=replace(content,'</article>',$batch$
<section data-cse-module="CSE-24" data-cse-status="documented-apk-dependency-core-device-validation-pending">
<h2>CSE-24 — APK, Gradle, manifest și conflicte de dependențe</h2>
<p>Buildul, instalarea și funcționarea pe robot sunt trei verificări diferite. O problemă rezolvată în sursă poate rămâne pe dispozitiv dacă APK-ul nou nu a ajuns acolo. Un APK instalat cu succes poate avea totuși o configurație sau un comportament greșit. Capitolul leagă graful de dependențe de artefactul final și de planul revenirii.</p>
<p><strong>Prerechizite:</strong> coordonatele Maven și graful din această lecție, <a href="https://ftcprogrammingatlas.com/node/999493">CSE-15 — baseline</a> și <a href="https://ftcprogrammingatlas.com/node/999530">CSE-19 — conflicte runtime</a>. Nu actualizăm biblioteci într-un proiect de robot pentru acest exemplu; pregătim metoda de diagnostic.</p>
<h3>1. Separă etapele eșecului</h3>
<table><thead><tr><th>Etapă</th><th>Exemplu de întrebare</th><th>Dovadă necesară</th></tr></thead><tbody>
<tr><td>Rezolvare</td><td>De unde vine artefactul?</td><td>Repository, coordonate și raport Gradle</td></tr>
<tr><td>Compilare</td><td>API-ul folosit există?</td><td>Prima eroare și classpath-ul variantei</td></tr>
<tr><td>Împachetare</td><td>Există clase duplicate ori manifest incompatibil?</td><td>Raportul taskului și artefactele implicate</td></tr>
<tr><td>Instalare</td><td>Identitatea și semnătura permit actualizarea?</td><td>Mesajul de instalare și APK-ul identificat</td></tr>
<tr><td>Runtime</td><td>Componenta pornește și funcționează?</td><td>Loguri și probă funcțională</td></tr>
</tbody></table>
<p>Folosește prima defecțiune relevantă a etapei. O excepție de bind după pornire nu este aceeași problemă cu o clasă duplicată la build. Un download eșuat nu este o eroare de logică în TeamCode. Separarea reduce numărul schimbărilor inutile.</p>
<h3>2. Versiunea cerută și versiunea aleasă</h3>
<p><a href="https://docs.gradle.org/current/userguide/viewing_debugging_dependencies.html">Gradle — Viewing Dependencies</a> arată dependencies și dependencyInsight pentru proveniența și selecția artefactelor. Declarațiile directe și cele tranzitive pot cere versiuni diferite. Raportul trebuie citit pentru configurația relevantă; o linie din fișierul de build nu este inventarul complet al runtime-ului.</p>
<pre><code class="language-text">Exemple pentru un proiect care are modulul și configurația indicate:
./gradlew :TeamCode:dependencies --configuration debugRuntimeClasspath
./gradlew :TeamCode:dependencyInsight --configuration debugRuntimeClasspath --dependency GROUP:ARTIFACT
</code></pre>
<p>GROUP:ARTIFACT este un marcaj de înlocuit, nu o bibliotecă reală. Pe Windows folosește wrapper-ul disponibil. Confirmă numele configurației în proiect. Un raport pentru altă variantă poate fi corect și totuși nerelevant pentru APK-ul investigat.</p>
<p>Exemplu fictiv: codul cere biblioteca A, iar A aduce B. Adăugarea directă a altei versiuni B poate schimba selecția. Nu rezultă automat două copii active ale aceleiași biblioteci. Nici alegerea unei singure versiuni nu demonstrează compatibilitatea binară cu toate componentele.</p>
<h3>3. Un exclude trebuie să aibă motiv</h3>
<p>Eliminarea unei dependențe tranzitive poate elimina o implementare necesară. Înainte de exclude, documentează artefactul nedorit, traseul prin care intră și componenta care îl înlocuiește. Dacă nu există înlocuitor compatibil, poți muta eșecul din împachetare în runtime.</p>
<p>Nu rezolva un conflict doar prin „pune ultima versiune peste tot”. Schimbarea Gradle, Android Gradle Plugin, JDK, SDK FTC și biblioteci în aceeași intervenție produce multe variabile. Pentru o migrare reală, citește cerințele fiecărei componente și păstrează o configurație de referință reconstruibilă.</p>
<h3>4. Manifestul final este rezultatul îmbinării</h3>
<p><a href="https://developer.android.com/build/manage-manifests">Android — Manage manifest files</a> explică îmbinarea manifestelor aplicației, variantelor și bibliotecilor. Fișierul pe care îl editezi nu este neapărat singura sursă a manifestului rezultat. Un serviciu sau o permisiune poate proveni dintr-o bibliotecă.</p>
<p>Inspectează rezultatul variantei și raportul de îmbinare. Dacă apare o componentă neașteptată, urmărește proveniența. Nu șterge declarații la întâmplare doar fiindcă numele lor nu apar în TeamCode. O regulă de îmbinare trebuie legată de conflictul concret și de contractul bibliotecii.</p>
<p>În fișa de diagnostic separă identificatorul aplicației de numele vizibil și de namespace-ul sursei. Două proiecte cu nume diferite pot produce artefacte cu aceeași identitate de instalare. Numele folderului nu este o verificare suficientă.</p>
<h3>5. Inspectează APK-ul</h3>
<p><a href="https://developer.android.com/tools/apkanalyzer">Android — apkanalyzer</a> documentează inspectarea identității, versiunii, manifestului și conținutului APK. Aceste comenzi privesc un fișier, nu ceea ce rulează automat pe robot.</p>
<pre><code class="language-text">apkanalyzer apk summary "app-demo.apk"
apkanalyzer manifest print "app-demo.apk"
</code></pre>
<p>Păstrează fișierul exact analizat, calea și amprenta lui, apoi leagă-l de build și de dovada instalării. Un versionName citibil poate fi repetat între builduri. O amprentă a fișierului identifică acel conținut, fără să demonstreze singură corectitudinea funcțională.</p>
<h3>6. Semnătura și actualizarea</h3>
<p><a href="https://developer.android.com/studio/publish/app-signing">Android — Sign your app</a> explică rolul certificatului în actualizarea aplicației. Semnătura compatibilă este o condiție relevantă, alături de identitate și celelalte reguli ale instalării. Un APK compilat pe altă stație poate folosi o cheie diferită; verifică mesajul exact înainte de concluzii.</p>
<p><a href="https://developer.android.com/tools/apksigner">apksigner</a> permite verificarea semnăturii. Un exemplu de inspecție este <code>apksigner verify --print-certs "app-demo.apk"</code>. Nu publicăm chei private sau parole. Verificarea certificatului nu pornește aplicația și nu testează mecanismele.</p>
<p>Dezinstalarea pentru a depăși o incompatibilitate poate afecta datele aplicației. Nu este o operație neutră echivalentă recompilării. Leagă orice intervenție reală de copia și procedura de restaurare CSE-15. În acest lot nu au fost instalate, dezinstalate sau semnate aplicații de robot.</p>
<h3>7. Plan de upgrade și rollback</h3>
<ol><li>Salvează commitul, versiunile, configurațiile și artefactul cunoscut.</li><li>Definește problema pe care schimbarea o rezolvă.</li><li>Verifică cerințele și API-urile afectate.</li><li>Schimbă un grup justificat de componente într-o copie de lucru.</li><li>Compară graful, manifestul și buildul.</li><li>Abia apoi verifică instalarea și probele funcționale pe ținta confirmată.</li></ol>
<p>Rollback-ul sursei și rollback-ul aplicației instalate sunt acțiuni diferite. Datele sau configurațiile schimbate pot necesita propriul plan. Dacă nu cunoști compatibilitatea unei versiuni vechi cu datele noi, nu promite revenire completă doar prin copierea unui APK.</p>
<p>Un cache de build poate accelera reconstrucția; nu este istoricul proiectului. Nu șterge toate cache-urile înainte de a salva mesajele și rapoartele. O intervenție asupra cache-ului trebuie să testeze o ipoteză concretă, fără să substituie analiza dependențelor.</p>
<h3>Laborator pasiv — trei fișe</h3>
<p><strong>A:</strong> sincronizarea dependențelor eșuează înainte de compilare. <strong>B:</strong> APK-ul este produs, dar actualizarea este refuzată din cauza certificatului. <strong>C:</strong> instalarea reușește și apoi un serviciu cade la pornire. Pentru fiecare, identifică etapa, dovada lipsă și o modificare care ar fi prematură.</p>
<p>Nu sunt necesare numere de versiune inventate pentru a rezolva exercițiul. <strong>Rezultat așteptat:</strong> trei planuri distincte. <strong>Execuție reală:</strong> neefectuată; comenzile sunt exemple și necesită un proiect sau APK real. Exercițiul nu schimbă SDK, chei sau dispozitive.</p>
<p><strong>Evaluare:</strong> poți explica diferența dintre requested și selected? De ce un manifest de bibliotecă poate conta? De ce „se instalează” nu înseamnă „funcționează”? Predarea trebuie să permită reconstruirea și identificarea artefactului fără ghicirea stației de build.</p>
<p><strong>Stare editorială:</strong> CSE-24 RO, 17 decembrie 2026. Graful, manifestul, certificatele și probele pe un proiect de robot rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. EN ulterior.</p>
</section>
</article>$batch$) where project_id='ftc-main' and id=999531;
update public.atlas_translations set value=$batch$<blockquote data-cse-translation-status="CSE-24-pending"><p><strong>Romanian expansion available.</strong> CSE-24 documentation has been added in Romanian. The earlier English revision below does not include this expansion; device and visual validation remain pending.</p></blockquote>
$batch$||value where project_id='ftc-main' and entity_type='node' and entity_id=999531 and field_name='content' and language='en' and position('CSE-24-pending' in value)=0;
update public.atlas_nodes set content=replace(content,'</article>',$batch$
<section data-cse-module="CSE-25" data-cse-status="documented-axon-programmer-generations-device-validation-pending">
<h2>CSE-25 — Axon Programmer: generația veche și MK2</h2>
<p>Programatorul de servo este o unealtă de service, nu înlocuitorul Control Hub-ului din robot. Pentru un flux repetabil trebuie să identifici împreună servo-ul, programatorul, software-ul și alimentarea. Un conector care intră fizic nu dovedește compatibilitatea protocolului sau a firmware-ului.</p>
<p><strong>Obiective:</strong> alegi familia corectă, pregătești bancul, separi detectarea programatorului de detectarea servo-ului și documentezi ce ai verificat. CSE-26 din aceeași lecție continuă cu operațiile software. Termenul „MK1” întâlnit în discuții este tratat aici prin documentația arhivată a generației vechi, fără să inventăm o etichetă hardware universală.</p>
<h3>1. Matricea producătorului</h3>
<table><thead><tr><th>Unealtă</th><th>Familie compatibilă documentată</th><th>Familie exclusă explicit</th></tr></thead><tbody>
<tr><td>Servo Programmer din arhivă</td><td>MAX+, MINI+, MICRO+</td><td>MAX MK2, MINI MK2</td></tr>
<tr><td>Programmer MK2</td><td>MAX MK2, MINI MK2</td><td>MAX+, MINI+, MICRO+</td></tr>
</tbody></table>
<p>Surse: <a href="https://docs.axon-robotics.com/archive/programmer">Axon — Servo Programmer, arhivă</a> și <a href="https://docs.axon-robotics.com/servos/programmer">Axon — Programmer MK2</a>. Matricea nu certifică produse care nu sunt enumerate. Păstrează sufixul complet al modelului; MAX și MAX MK2 nu trebuie folosite ca nume interschimbabile într-o fișă tehnică.</p>
<p>În inventar, fotografia etichetei și identificarea generației sunt mai utile decât „servo negru mare”. Dacă modelul nu este lizibil, oprește alegerea firmware-ului și marchează identificarea ca incompletă. Nu transforma asemănarea carcasei în dovadă de compatibilitate.</p>
<h3>2. Ce rol are fiecare piesă</h3>
<p>Calculatorul rulează aplicația de configurare. Programatorul face legătura cu servo-ul și poate avea funcții de testare. Servo-ul păstrează configurația sa, după operațiile suportate. Robotul trimite apoi semnalul de comandă prin controllerul său. Testul trebuie să precizeze pe care dintre aceste legături a avut loc succesul.</p>
<p>„Programator conectat” și „servo detectat” sunt observații diferite. Un cablu de date funcțional către calculator nu certifică alimentarea servo-ului. O mișcare de pe banc nu validează cablul și sursa de pe robot. Această separare explică de ce un rezultat favorabil într-un loc nu încheie întregul diagnostic.</p>
<h3>3. Alimentarea se verifică pe fiecare componentă</h3>
<p>Pagina MK2 documentează USB-C la 5 V, cu recomandare de sursă 3 A, și intrarea XT60 până la 9 V. Aceste limite aparțin programatorului. <a href="https://docs.axon-robotics.com/servos/max">MAX MK2</a> și <a href="https://docs.axon-robotics.com/servos/mini">MINI MK2</a> au propriile specificații, inclusiv intervalul de lucru până la 8,4 V. Limita unei cutii nu anulează limita celeilalte.</p>
<p>Nu alimenta automat programatorul din bateria robotului doar fiindcă ai un adaptor mecanic între conectori. Identifică tensiunea reală și traseul de putere. Dacă există mai multe surse sau un injector, folosește schema suportată de produs, fără să improvizezi legarea ieșirilor de alimentare între ele.</p>
<p><a href="https://docs.axon-robotics.com/servos/quickstart">Axon Quickstart</a> avertizează că sarcina de stall poate depăși capacitatea porturilor Control/Expansion Hub. Un servo care funcționează liber nu certifică același regim cu mecanismul blocat. Bugetul de curent și protecțiile rămân parte din instalația finală.</p>
<h3>4. Semnal, putere și conector</h3>
<p>Identifică semnalul, pozitivul și masa din marcajele și diagrama generației folosite. Nu folosi exclusiv culoarea cablului sau o imagine oglindită. Documentația MK2 distinge conexiunile pentru comanda servo-ului de cele pentru măsurarea semnalului de intrare; aceeași formă a pinilor nu le face echivalente.</p>
<p>Înainte de conectare pregătește fotografia propriei orientări, eticheta portului și traseul cablului. Instrucțiuni precum „dreapta” cer perspectiva din ghid. Dacă aceasta nu poate fi verificată, nu înlocui lipsa prin ghicit. Pagina producătorului are imaginile de referință; aici nu pretindem că am validat orientarea pe o unitate fizică.</p>
<h3>5. Bancul înainte de prima mișcare</h3>
<ol><li>Identifică modelele și compatibilitatea din matrice.</li><li>Documentează sursa, tensiunea și cablul de date.</li><li>Pregătește servo-ul fără o sarcină care poate lovi capete mecanice.</li><li>Separă conexiunea cu calculatorul de conectarea servo-ului.</li><li>Citește configurația înainte să o schimbi.</li><li>Definește oprirea probei și ce rezultat trebuie păstrat.</li></ol>
<p>Acesta este planul de lucru al capitolului, nu o probă executată. Un programator cu joystick poate produce mișcare; tratează activarea ieșirii ca o acțiune distinctă, după verificarea montajului. Nu folosi sweep complet pentru a descoperi unde este limita mecanică a ansamblului.</p>
<h3>6. Testarea standalone și măsurarea PWM</h3>
<p>Ghidul MK2 include mod standalone și măsurarea semnalului PWM. Sunt funcții diferite: într-un caz programatorul comandă servo-ul, în celălalt observă o intrare. Pentru secvența exactă și porturile folosite, urmărește secțiunea corespunzătoare a producătorului, nu instrucțiunile pentru generația arhivată.</p>
<p>O măsurare PWM poate ajuta să separi ce transmite controllerul de ce face actuatorul. Ea nu citește automat unghiul real al mecanismului. În fișă păstrează unitatea: microsecunde, frecvență sau alt indicator afișat. „Semnal bun” fără valoare și metodă este greu de verificat de alt coleg.</p>
<h3>7. Izolează etapa defectă</h3>
<table><thead><tr><th>Simptom</th><th>Primul nivel de verificare</th><th>Concluzie prematură</th></tr></thead><tbody>
<tr><td>Programator absent în aplicație</td><td>Software, cablu de date, detectarea pe calculator</td><td>Servo ars</td></tr>
<tr><td>Programator detectat, servo absent</td><td>Familie, conexiune, alimentare</td><td>Trebuie schimbat firmware-ul</td></tr>
<tr><td>Setările se citesc, mișcarea lipsește</td><td>Starea ieșirii și condițiile de test</td><td>Citirea a eșuat</td></tr>
<tr><td>Merge pe banc, diferit pe robot</td><td>Diferențele de putere, semnal și sarcină</td><td>Biblioteca Java este sigur cauza</td></tr>
</tbody></table>
<p>Păstrează rezultatul înainte să schimbi cablul și software-ul simultan. Dacă ai schimbat două elemente și problema dispare, ai recuperat accesul, dar nu ai izolat neapărat cauza. Notează acest lucru în raport în loc să transformi reușita într-o certitudine despre componenta defectă.</p>
<h3>Laborator pasiv și predare</h3>
<p>Dosar fictiv: servo MINI+ și Programmer MK2. Completează matricea, identifică blocajul de compatibilitate și explică de ce instalarea firmware-ului MINI MK2 nu este remediere. Dosar suplimentar: MAX MK2 funcționează liber pe banc și cedează sub sarcină pe robot. Enumeră diferențele care trebuie documentate înainte de reglaje.</p>
<p><strong>Rezultat așteptat:</strong> două planuri distincte, cu date necunoscute păstrate explicit. <strong>Rezultat hardware:</strong> neexecutat. Nu s-au alimentat programatoare, comandat servouri sau măsurat semnale. La predare, un coleg trebuie să poată identifica uneltele și schema fără să presupună generația.</p>
<p><strong>Stare editorială:</strong> CSE-25 RO, 17 decembrie 2026. Matrice și protocol documentate; compatibilitatea pe unități fizice, cablarea, alimentarea și funcțiile standalone rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. EN ulterior.</p>
</section>


<section data-cse-module="CSE-26" data-cse-status="documented-axon-mk2-software-workflow-visual-audit-pending">
<h2>CSE-26 — Axon Software MK2: citire, editare, scriere și verificare</h2>
<p>Într-o aplicație de configurare, valorile afișate pot reprezenta un fișier deschis, o editare locală sau configurația citită din dispozitiv. Aceste stări trebuie diferențiate. Obiectivul este să poți demonstra ce ai citit, ce ai schimbat și ce a rămas salvat, fără să consideri orice click o modificare confirmată a servo-ului.</p>
<p><strong>Prerechizite:</strong> CSE-25 pentru generații și banc. Acest capitol oferă workflow-ul documentat, nu un tur vizual certificat pe un build instalat. <a href="https://docs.axon-robotics.com/servos/programmer">Pagina Axon Programmer MK2</a> consultată indică Axon Software MK2 v1.1.2 și îl descrie ca beta; acestea sunt repere documentare, nu versiunea testată în această etapă.</p>
<h3>1. Inventarul instalării</h3>
<p>Notează sistemul stației, proveniența pachetului, numele fișierului și versiunea aplicației deschise. Nu presupune că o aplicație cu același logo este varianta pentru generația servo-ului tău. Pagina arhivată a generației vechi este o sursă distinctă și nu certifică meniurile MK2.</p>
<p>Un fișier executabil disponibil nu este probă de instalare reușită. O aplicație pornită nu demonstrează detectarea programatorului. Completează fiecare nivel separat în fișa CSE-25. În acest audit nu s-a descărcat și executat instalatorul Axon.</p>
<h3>2. Harta operațiilor documentate</h3>
<table><thead><tr><th>Operație</th><th>Scop în flux</th><th>Dovadă de păstrat</th></tr></thead><tbody>
<tr><td>Read</td><td>Citirea setărilor servo-ului</td><td>Ținta și rezultatul citirii</td></tr>
<tr><td>Write</td><td>Aplicarea parametrilor editați</td><td>Rezultatul raportat și verificarea ulterioară</td></tr>
<tr><td>Save / Open</td><td>Fișier de configurație</td><td>Nume, proveniență și modelul asociat</td></tr>
<tr><td>Default</td><td>Setări implicite ale fluxului aplicației</td><td>Ce valori s-au schimbat și ce s-a scris efectiv</td></tr>
<tr><td>UPF</td><td>Flux de încărcare firmware/mod</td><td>Fișierul exact și mesajul de finalizare</td></tr>
</tbody></table>
<p>Producătorul documentează Read înaintea editării, Write cu confirmare în log, Save/Open pentru fișiere și UPF pentru schimbarea Servo/CR. Nu presupune din numele Default că ai și salvat deja starea pe dispozitiv. Verifică rezultatul fiecărei operații în buildul folosit.</p>
<h3>3. Citirea configurației inițiale</h3>
<p>După identificarea programatorului și servo-ului, citește configurația înainte să alegi o valoare nouă. Păstrează fișierul și captura relevantă, cu identitatea servo-ului. Dacă ai mai multe actuatoare, folosește un inventar fizic care le separă; două servouri din aceeași familie nu sunt automat aceeași țintă.</p>
<p>Întrebarea „ce era înainte?” trebuie să aibă răspuns înainte de Write. Dacă citirea eșuează, nu completa baseline-ul din valorile implicite ale ferestrei. Un formular populat nu dovedește proveniența lui. Înregistrează explicit dacă valorile provin din Read, Open sau editare.</p>
<h3>4. Parametrii ca grupuri de funcții</h3>
<p>Documentația MK2 enumeră limite, neutral, putere, sensibilitate, soft start, damping, refresh și protecții. Catalogul de mai jos organizează investigația; nu inventează unități, valori inițiale, intervale sau echivalențe între generații.</p>
<table><thead><tr><th>Grup</th><th>Ce vrei să afli</th><th>Ce trebuie verificat</th></tr></thead><tbody>
<tr><td>Geometrie și sens</td><td>Ce comandă produce ce direcție și capete utile?</td><td>Configurație internă plus montaj</td></tr>
<tr><td>Dinamică</td><td>Cum se comportă tranziția?</td><td>Model, mod, firmware și sarcină</td></tr>
<tr><td>Putere/protecții</td><td>Ce limitare este activă?</td><td>Semantica exactă și sursa alimentării</td></tr>
<tr><td>Semnal</td><td>Ce se întâmplă la intrare sau la pierderea ei?</td><td>Funcția documentată pentru acel mod</td></tr>
</tbody></table>
<p>O etichetă similară nu certifică aceeași implementare. De exemplu, un câmp legacy descris într-un anumit fel nu trebuie transformat automat într-un coeficient numeric identic în MK2. Dacă producătorul nu publică semantica completă, marchează acea limită și păstrează setarea cunoscută până la verificare.</p>
<h3>5. O schimbare care poate fi evaluată</h3>
<ol><li>Salvează configurația inițială și motivul intervenției.</li><li>Alege o singură modificare justificată.</li><li>Notează valoarea precedentă și cea propusă.</li><li>Aplică operația suportată și așteaptă rezultatul raportat.</li><li>Recitește configurația unde fluxul o permite.</li><li>Compară și verifică funcția în condiții definite.</li></ol>
<p>Un mesaj de succes la scriere este o dovadă a operației raportate, fără să certifice comportamentul mecanic. O recitire confirmă ce poate observa aplicația; o probă funcțională răspunde altei întrebări. Păstrează aceste niveluri separat în raport.</p>
<p>Exemplu ipotetic: vrei un capăt util diferit, dar schimbi în același timp limitele, inversarea și neutralul. Dacă mecanismul se mișcă altfel, nu mai știi ce a produs efectul. Începe cu o hartă comandă–răspuns și o schimbare controlată, fără sweep complet cu mecanismul atașat.</p>
<h3>6. Fișierele nu sunt servo-ul</h3>
<p>Open aduce informație dintr-un fișier; aceasta nu dovedește că dispozitivul conectat a primit-o. Save păstrează un artefact local; nu demonstrează că el corespunde configurației fizice actuale. În nume și manifest include modelul, identitatea unității, versiunea și data citirii.</p>
<p>O copie utilă trebuie să poată fi atribuită unui servo și unei stări. Nu numi toate fișierele „final”. Păstrează originalul și reviziile, cu motivul schimbării. Dacă ai pierdut proveniența, nu folosi acel fișier drept baseline confirmat.</p>
<h3>7. Schimbarea modului este intervenție de firmware</h3>
<p>Pagina MK2 oferă fișiere distincte pentru MAX/MINI și Servo/CR. Alege perechea model–mod din sursa producătorului; nu deduce compatibilitatea din extensia fișierului. Swerve este încă marcat „coming soon” în pagina consultată și nu este predat aici ca funcție verificată.</p>
<p>Schimbarea firmware-ului și ajustarea unui parametru au efecte și planuri de revenire diferite. Pregătește sursa imaginii, configurația inițială și metoda de verificare înainte de intervenție. Nu testa întreruperea alimentării pentru a afla cum se recuperează dispozitivul. În absența unei proceduri specifice publicate, solicitarea către producător trebuie să conțină modelul, fișierul și logul, fără pași de recovery inventați.</p>
<h3>8. Ieșire dezactivată sau detectare absentă?</h3>
<p>Ghidul MK2 distinge controlul Pulse/Signal Output de Signal Test. Notează ce funcție este activă înainte de interpretare. Dacă aplicația vede servo-ul dar ieșirea de test nu produce mișcare, aceasta este o problemă diferită de absența programatorului în software.</p>
<p>Nu concluziona din lipsa mișcării că Write a eșuat. Verifică starea citită și condițiile de test. Dacă trebuie să reconectezi un dispozitiv, păstrează logul anterior și consemnează momentul; altfel cronologia poate amesteca două sesiuni.</p>
<h3>Laborator pasiv și turul vizual rămas</h3>
<p>Dosar fictiv: ai deschis un fișier, ai modificat un câmp și ai apăsat Save. Poți afirma că servo-ul este configurat? Scrie ce dovezi lipsesc. Al doilea dosar: Write raportează succes, dar mecanismul ratează capătul. Separă confirmarea scrierii de validarea geometriei și alimentării.</p>
<p>Pentru un tur vizual complet trebuie păstrate capturi reale ale buildului instalat, stărilor de conectare, citire, editare, scriere, fișiere și loguri. Capturile oficiale din pagina Axon sunt referințe externe. Nu reprezintă un audit propriu al fiecărui meniu sau comportament.</p>
<p><strong>Stare editorială:</strong> CSE-26 RO, 17 decembrie 2026. Workflow documentat; instalarea, citirea/scrierea, UPF, testarea și turul vizual complet rămân DEVICE VALIDATION PENDING / VISUAL AUDIT PENDING / MEDIA REQUIRED. EN ulterior.</p>
</section>
</article>$batch$) where project_id='ftc-main' and id=999511;
update public.atlas_translations set value=$batch$<blockquote data-cse-translation-status="CSE-25-pending"><p><strong>Romanian expansion available.</strong> CSE-25 documentation has been added in Romanian. The earlier English revision below does not include this expansion; device and visual validation remain pending.</p></blockquote>
$batch$||value where project_id='ftc-main' and entity_type='node' and entity_id=999511 and field_name='content' and language='en' and position('CSE-25-pending' in value)=0;
update public.atlas_translations set value=$batch$<blockquote data-cse-translation-status="CSE-26-pending"><p><strong>Romanian expansion available.</strong> CSE-26 documentation has been added in Romanian. The earlier English revision below does not include this expansion; device and visual validation remain pending.</p></blockquote>
$batch$||value where project_id='ftc-main' and entity_type='node' and entity_id=999511 and field_name='content' and language='en' and position('CSE-26-pending' in value)=0;
update public.atlas_nodes set content=content||$batch$
<section data-cse-module="CSE-27" data-cse-status="documented-servo-internal-control-device-validation-pending">
<h2>CSE-27 — Firmware servo și controlul intern</h2>
<p>Comanda din Java, semnalul electric și poziția mecanismului sunt lucruri diferite. Între ele se află configurarea controllerului, firmware-ul actuatorului, alimentarea și montajul. Capitolul explică această legătură pentru a evita reglajele făcute în stratul greșit.</p>
<p><strong>Obiective:</strong> separi pulse width de frecvență, modul pozițional de CR, comanda de feedback și limitele software de opritoarele mecanice. <a href="https://ftcprogrammingatlas.com/node/999511">CSE-25–26</a> tratează programatoarele și operațiile Axon. Principiile generale de aici nu certifică parametrii interni ai tuturor servourilor.</p>
<h3>1. Lanțul de comandă</h3>
<table><thead><tr><th>Strat</th><th>Exemplu</th><th>Întrebare</th></tr></thead><tbody>
<tr><td>Aplicație</td><td>Poziție normalizată sau comandă CR</td><td>Ce ai cerut?</td></tr>
<tr><td>Controller</td><td>Semnal către actuator</td><td>Ce semnal s-a produs?</td></tr>
<tr><td>Firmware</td><td>Interpretarea semnalului și protecții</td><td>Ce înseamnă intrarea în acel mod?</td></tr>
<tr><td>Mecanică</td><td>Ax, horn, transmisie și sarcină</td><td>Ce mișcare s-a obținut?</td></tr>
<tr><td>Feedback</td><td>Măsurare de poziție, unde există</td><td>Ce ai observat efectiv?</td></tr>
</tbody></table>
<p>Dacă un capăt mecanic nu corespunde comenzii, nu începe prin a presupune o eroare în ultima linie Java. Identifică maparea și setările tuturor straturilor relevante. O schimbare internă a limitelor poate modifica răspunsul fără să se schimbe codul robotului.</p>
<h3>2. Pulse width, perioadă și duty cycle</h3>
<p>Într-un semnal de comandă cu impulsuri, pulse width este durata impulsului, perioada este intervalul dintre începuturi, iar duty cycle este raportul dintre durată și perioadă. Două semnale cu aceeași lățime a impulsului pot avea duty cycle diferit dacă perioada diferă. Nu trata aceste mărimi ca sinonime.</p>
<p><a href="https://docs.revrobotics.com/rev-crossover-products/servo/srs-programmer/switching-operating-modes">REV — Switching Operating Modes</a> documentează pentru SRS un exemplu concret de mapare impuls–unghi și o mapare către sens/viteză în CR. Acesta arată de ce modul contează; intervalele acelui produs nu se transferă automat altui servo.</p>
<p>Exemplu matematic fictiv: 1500 μs într-o perioadă de 20000 μs înseamnă 7,5%, iar într-o perioadă de 10000 μs înseamnă 15%. Acest calcul nu declară ambele frecvențe acceptate de un actuator. Compatibilitatea se verifică în documentația modelului, nu din corectitudinea raportului aritmetic.</p>
<h3>3. Modul pozițional</h3>
<p><a href="https://docs.revrobotics.com/duo-control/hello-robot-java/part-1/programming-servos">REV — Programming Servos</a> descrie servo-ul pozițional ca actuator care urmărește o țintă și încearcă să o mențină. Firmware-ul interpretează comanda în raport cu configurația internă. 0 și 1 din cod nu sunt valori universale în grade pentru toate modelele și modurile.</p>
<p>În modelul conceptual de buclă închisă, ținta și poziția măsurată produc o eroare care influențează acționarea. Acesta este un model explicativ, nu schema internă publicată pentru orice Axon. Nu atribui coeficienți PID sau frecvențe interne fără o sursă specifică.</p>
<p>Comanda setPosition și citirea ultimei comenzi nu demonstrează că axul a ajuns. Criteriul de finalizare al unei secvențe trebuie să spună dacă folosește un timp estimat sau feedback validat. O limită de așteptare este utilă pentru secvență, fără să devină senzor de poziție.</p>
<h3>4. Continuous rotation</h3>
<p>În CR, intrarea este interpretată ca o comandă de rotație, nu ca alegerea unui unghi final. Neutralul și sensul trebuie verificate pentru model și configurare. Același obiect fizic configurat în alt mod poate răspunde diferit la semnal fără ca motorul să fie defect.</p>
<p>Nu te aștepta ca alternarea a două comenzi CR să readucă automat mecanismul în aceleași două poziții. În lipsa unei bucle externe cu măsurare potrivită, deplasarea depinde și de durată și sarcină. Pentru poziții repetabile, definește cerința de măsurare înainte să folosești rotația continuă.</p>
<p>Pagina REV privind configurarea modurilor susține distincția poziție–rotație; procedura REV SRS nu este procedura Axon MK2. Într-un proiect mixt, păstrează inventarul modului efectiv al fiecărui actuator, nu doar tipul Java configurat în hardwareMap.</p>
<h3>5. Deadband și sensibilitate</h3>
<p>Ca model didactic, consideră un regulator care nu corectează o eroare foarte mică. Un deadband mai larg poate reduce unele corecții mici, dar poate permite o abatere mai mare. Implementarea reală și unitatea câmpului trebuie citite pentru produs. Nu interpreta automat un nivel numit „high” ca număr de grade.</p>
<p><a href="https://docs.axon-robotics.com/archive/programmer">Documentația Axon arhivată</a> descrie sensibilitatea și alți parametri legacy. Această explicație nu este dovada că setările MK2 au aceeași scală. Într-un experiment, notează eticheta exactă, valoarea citită și modul înainte să compari două generații.</p>
<p>Nu folosi sensibilitatea pentru a masca un horn slăbit sau o transmisie cu joc. Observă unde apare abaterea: în măsurarea axului, între ax și mecanism sau numai sub sarcină. Un parametru de control nu repară toate aceste situații.</p>
<h3>6. Soft start și damping</h3>
<p><a href="https://docs.axon-robotics.com/servos/max">Axon MAX MK2</a> și <a href="https://docs.axon-robotics.com/servos/mini">MINI MK2</a> enumeră soft start și damping între setările disponibile. Disponibilitatea câmpului nu publică automat algoritmul și unitățile lui. Nu transforma o descriere legacy într-o formulă MK2 garantată.</p>
<p>Conceptual, o pornire mai blândă poate modifica tranziția inițială, iar amortizarea privește răspunsul dinamic. Efectul asupra unui mecanism depinde și de inerție, frecare, alimentare și sarcină. Compară aceeași comandă și aceeași montare înainte și după o modificare.</p>
<p>Nu cere simultan pornire lentă și același timp de sosire ca înainte fără să retestezi secvența. Dacă un automat avansează după o durată fixă, schimbarea dinamicii poate invalida acea durată. Corelează setarea internă cu criteriul de finalizare al aplicației.</p>
<h3>7. Limite, neutral și inversare</h3>
<p>O limită programată, scaleRange în aplicație și un opritor mecanic sunt bariere diferite. Nu le numi aceeași protecție. Dacă un strat inversează sensul, verifică harta efectivă a comenzilor înainte să inversezi și al doilea strat.</p>
<p>Exemplu fictiv: pârghia este montată în oglindă față de cealaltă parte. Soluția nu se alege după aspectul codului, ci după cerința mecanică și maparea fiecărui actuator. Documentează unde se aplică inversarea pentru ca alt coleg să nu o dubleze din greșeală.</p>
<p>Neutralul nu este automat poziția mecanică sigură pentru orice robot. O poziție centrală a actuatorului poate împinge un mecanism într-o zonă nepotrivită. Pregătește testul fără sarcină și cu capete utile definite, nu prin lovirea opritoarelor.</p>
<h3>8. Putere, protecții și semnal pierdut</h3>
<p>O limită de putere în firmware nu este sinonimă cu reglarea tensiunii sursei și nu certifică un curent maxim al întregului robot. Protecțiile pot schimba comportamentul în sarcină; răspunsul observat trebuie analizat împreună cu starea alimentării și timpul.</p>
<p>Documentația legacy Axon descrie protecții și comportamente la pierderea semnalului și avertizează asupra diferențelor CR. Nu transfera automat aceleași opțiuni într-un firmware nou. Definește separat pierderea semnalului cu alimentare prezentă și pierderea alimentării; rezultatele pot fi diferite.</p>
<p>O setare de protecție nu este justificare pentru un test de stall deliberat pe un mecanism necunoscut. Validarea trebuie să respecte procedura și condițiile producătorului. Pentru buget de alimentare și integrarea Servo Hub, continuarea este CSE-28.</p>
<h3>9. Feedback intern versus ieșire externă</h3>
<p><a href="https://docs.axon-robotics.com/servos/analog-output">Axon — Analog Output</a> confirmă utilizarea ieșirii pentru citirea poziției, dar pagina consultată marchează detaliile ca „Docs coming soon”. Nu publică acolo o calibrare universală tensiune–unghi. Nu completăm lipsa cu o formulă prezentată drept specificație.</p>
<p>O calibrare măsurată trebuie să indice modelul, tensiunea, pozițiile de referință, sensul și eventualele discontinuități. Feedbackul actuatorului nu măsoară automat poziția capătului mecanismului după o transmisie cu joc sau alunecare. Păstrează distincția dintre senzor și mărimea de interes.</p>
<h3>Laborator pasiv și evaluare</h3>
<p>Rezolvă calculul duty cycle de mai sus, apoi explică de ce un procent corect nu dovedește compatibilitatea. Construiește două fișe: servo pozițional care nu ajunge sub sarcină și servo în CR folosit ca și cum ar avea ținte unghiulare. Pentru fiecare identifică stratul care trebuie verificat înainte de reglaje.</p>
<p><strong>Rezultat hardware:</strong> neexecutat. Nu s-au schimbat moduri, protecții sau intervale PWM pe dispozitive. Exercițiul separă comanda, măsurarea și interpretarea. Predarea trebuie să includă criteriul de sosire, configurația internă cunoscută și întrebările rămase.</p>
<p><strong>Stare editorială:</strong> CSE-27 RO, 17 decembrie 2026. Principii și contracte documentate; calibrarea, parametrii pe firmware identificat, protecțiile și probele mecanice rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. EN ulterior. Urmează CSE-28 — REV Servo Hub &amp; Servo Ecosystem.</p>
</section>
$batch$ where project_id='ftc-main' and id=999474;
update public.atlas_translations set value=$batch$<blockquote data-cse-translation-status="CSE-27-pending"><p><strong>Romanian expansion available.</strong> CSE-27 documentation has been added in Romanian. The earlier English revision below does not include this expansion; device and visual validation remain pending.</p></blockquote>
$batch$||value where project_id='ftc-main' and entity_type='node' and entity_id=999474 and field_name='content' and language='en' and position('CSE-27-pending' in value)=0;
commit;

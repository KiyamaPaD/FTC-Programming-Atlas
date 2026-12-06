-- Add FTC inventories, Drive Team selection, source management, and GitHub training.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table team_workflow_edits (
  key text primary key, title text unique, public_md5 text, team_md5 text, public_body text, team_body text
) on commit drop;

insert into team_workflow_edits values
  ('git', 'GitHub PR Workflow — branches, review, merge și rollback', '592d133d3309bae2978665c5d8bc7869', 'f56fc3d5f623073eb68d80cf9c61e348', '<h3>Curs GitHub în cinci laboratoare, din Android Studio</h3>
<p>Începe într-un repo de antrenament. Ai nevoie de Git instalat, de acces la repo și de o copie locală a proiectului FTC SDK. Git urmărește modificările pe calculator. GitHub găzduiește repo-ul și discuția din pull request. Arată unui coleg în ce director lucrezi și pe ce branch înainte să scrii cod. Exemplele presupun un branch implicit numit <code>main</code>. Dacă repo-ul tău are alt nume, ia-l din pagina repo-ului sau din <code>git branch -a</code>.</p>
<h4>1. Prima clonă și folderul corect</h4>
<p>În Windows, deschide terminalul PowerShell în folderul părinte unde vrei proiectul sau folosește un terminal obișnuit. Înlocuiește <code>ECHIPA</code> și <code>FTC-ROBOT</code> cu valorile reale. Comanda <code>git clone</code> creează un folder copil. În Android Studio, din <strong>File → Open</strong>, selectează folderul repo-ului care conține <code>settings.gradle</code> sau <code>settings.gradle.kts</code>, <code>gradlew.bat</code> și <code>TeamCode</code>. Așteaptă importul Gradle.</p>
<pre><code>git --version
git clone https://github.com/ECHIPA/FTC-ROBOT.git
cd FTC-ROBOT
git rev-parse --show-toplevel
git status -sb
git remote -v</code></pre>
<p>Deschide <strong>View → Tool Windows → Terminal</strong> în Android Studio. În PowerShell poți folosi <code>Get-Location</code> și <code>Get-ChildItem</code>; pe macOS/Linux, <code>pwd</code> și <code>ls</code>. Pentru o cale Windows cu spații folosește <code>cd "C:\FTC Projects\FTC-ROBOT"</code>. Terminalul poate porni dintr-un folder diferit. Cu <code>git rev-parse --show-toplevel</code> verifici ce repo vede Git. Dacă ai descărcat arhiva ZIP în loc să clonezi, ea poate să nu includă istoricul Git. Folosește o clonă reală pentru curs și mută în ea doar fișierele tale intenționate. Autentifică-te prin mecanismul aprobat de GitHub sau de echipă. Datele de autentificare nu intră în cod și nu se pun în URL-uri.</p>
<h4>2. O modificare mică pe un branch</h4>
<p>Confirmă că directorul de lucru e curat înainte să schimbi branch-ul. Actualizează <code>main</code>, deschide branch nou și editează un fișier de test sau README. După modificare, folosește <code>git diff</code> ca să vezi exact ce ai schimbat. Pentru un fișier nou, <code>git status</code> îl afișează ca neurmărit; după staging, îl vezi cu <code>git diff --staged</code>.</p>
<pre><code>git status -sb
git switch main
git pull --ff-only
git switch -c docs/primul-pr
git status --short
git diff
git add README.md
git diff --staged
git commit -m "Documenteaza pornirea proiectului FTC"
git log -3 --oneline</code></pre>
<p>La un fișier Java adaugi calea reală din Git, de exemplu din <code>TeamCode/src/main/java</code>. Staging-ul este selecția care intră în commit. Verifică să nu incluzi <code>.gradle/</code>, rezultate din <code>build/</code>, configurații locale, parole, tokenuri sau chei. Dacă prima comandă <code>git commit</code> cere identitate, setează <code>git config user.name "Numele tău"</code> și <code>git config user.email "adresa ta sau adresa noreply"</code> în repo-ul de antrenament.</p>
<h4>3. Compilează și deschide pull request-ul</h4>
<p>În PowerShell Windows, din rădăcina proiectului încearcă <code>.\gradlew.bat :TeamCode:assembleDebug</code> dacă modulul FTC este <code>TeamCode</code>. Pe macOS/Linux folosește <code>./gradlew :TeamCode:assembleDebug</code>. Dacă proiectul are alte module sau variante, verifică ce listează Gradle prin <code>projects</code> și <code>tasks</code>. O compilare reușită verifică build-ul, iar comenzile motorului, senzorii și cursa fizică se verifică separat pe banc în condițiile echipei.</p>
<pre><code>git status -sb
git push -u origin docs/primul-pr</code></pre>
<p>În GitHub deschide un PR cu branch de bază <code>main</code> și branch de comparație <code>docs/primul-pr</code>. La descriere scrie ce ai schimbat, cum ai testat, ce mecanism sau OpMode e afectat și ce rămâne de verificat. Un coleg inspectează fila <strong>Files changed</strong> și confirmă rezultatele. Pentru un feedback nou, păstrează branch-ul, creează încă un commit și fă <code>git push</code>; PR-ul se actualizează.</p>
<h4>4. Când apare o problemă</h4>
<ul>
<li><strong>„Not a git repository”.</strong> Verifică folderul deschis, apoi intră în clonă și rulează din nou <code>git rev-parse --show-toplevel</code>.</li>
<li><strong>„Permission denied” la push.</strong> Verifică URL-ul din <code>git remote -v</code>, accesul la repo și autentificarea din terminalul curent. Dacă echipa cere fork și PR, trimite branch-ul la forkul tău.</li>
<li><strong>Repo-ul s-a schimbat pe server.</strong> Rulează <code>git fetch origin</code> și inspectează ce s-a schimbat. <code>git pull --ff-only</code> refuză când istoricul a divergat; nu trata refuzul ca motiv să forțezi push-ul. Dacă apar conflicte, colegii decid cum integrează versiunile înainte de rezolvare și build.</li>
<li><strong>Ai copiat fișiere din Explorer.</strong> Rulează <code>git status --short</code> și verifică pachetul Java și calea fiecărui fișier. După sincronizare, compilează din wrapper. Vezi pașii de diagnosticare din lecția Android Studio.</li>
</ul>
<h4>5. Merge, tag și predare în echipă</h4>
<p>După review aplică metoda de merge convenită. Revino local pe <code>main</code> și rulează <code>git pull --ff-only</code>. Notează commitul pe care l-ați testat. Pentru buildul de concurs, consemnează tagul sau hashul, APK-ul dacă îl arhivați într-un loc aprobat, configurația de robot asociată, data și persoana care l-a verificat. Pentru o schimbare deja publicată, echipa poate folosi un PR de revert și poate confirma build-ul nou. Dacă e nevoie de revenire rapidă pe robot, folosește pachetul validat prin procedura de release a echipei.</p>
<p><strong>Temă.</strong> Dintr-o clonă curată, fă o schimbare mică pe branch, deschide PR, cere review, corectează un comentariu și arată în <code>git log</code> ce a ajuns în <code>main</code>. Al doilea elev trebuie să poată reproduce build-ul din linkul furnizat.</p>
<p><a href="https://docs.github.com/en/get-started/using-github/github-flow">GitHub Flow</a> · <a href="https://docs.github.com/en/get-started/exploring-projects-on-github/contributing-to-a-project">GitHub · clonă, branch, commit și PR</a></p>
<p><a href="{{android}}">Terminalul Android Studio și depanarea fișierelor TeamCode.</a></p>', '<h3>Curs GitHub în cinci laboratoare, din Android Studio</h3>
<p>Începe într-un repo de antrenament. Ai nevoie de Git instalat, de acces la repo și de o copie locală a proiectului FTC SDK. Git urmărește modificările pe calculator. GitHub găzduiește repo-ul și discuția din pull request. Arată unui coleg în ce director lucrezi și pe ce branch înainte să scrii cod. Exemplele presupun un branch implicit numit <code>main</code>. Dacă repo-ul tău are alt nume, ia-l din pagina repo-ului sau din <code>git branch -a</code>.</p>
<h4>1. Prima clonă și folderul corect</h4>
<p>În Windows, deschide terminalul PowerShell în folderul părinte unde vrei proiectul sau folosește un terminal obișnuit. Înlocuiește <code>ECHIPA</code> și <code>FTC-ROBOT</code> cu valorile reale. Comanda <code>git clone</code> creează un folder copil. În Android Studio, din <strong>File → Open</strong>, selectează folderul repo-ului care conține <code>settings.gradle</code> sau <code>settings.gradle.kts</code>, <code>gradlew.bat</code> și <code>TeamCode</code>. Așteaptă importul Gradle.</p>
<pre><code>git --version
git clone https://github.com/ECHIPA/FTC-ROBOT.git
cd FTC-ROBOT
git rev-parse --show-toplevel
git status -sb
git remote -v</code></pre>
<p>Deschide <strong>View → Tool Windows → Terminal</strong> în Android Studio. În PowerShell poți folosi <code>Get-Location</code> și <code>Get-ChildItem</code>; pe macOS/Linux, <code>pwd</code> și <code>ls</code>. Pentru o cale Windows cu spații folosește <code>cd "C:\FTC Projects\FTC-ROBOT"</code>. Terminalul poate porni dintr-un folder diferit. Cu <code>git rev-parse --show-toplevel</code> verifici ce repo vede Git. Dacă ai descărcat arhiva ZIP în loc să clonezi, ea poate să nu includă istoricul Git. Folosește o clonă reală pentru curs și mută în ea doar fișierele tale intenționate. Autentifică-te prin mecanismul aprobat de GitHub sau de echipă. Datele de autentificare nu intră în cod și nu se pun în URL-uri.</p>
<h4>2. O modificare mică pe un branch</h4>
<p>Confirmă că directorul de lucru e curat înainte să schimbi branch-ul. Actualizează <code>main</code>, deschide branch nou și editează un fișier de test sau README. După modificare, folosește <code>git diff</code> ca să vezi exact ce ai schimbat. Pentru un fișier nou, <code>git status</code> îl afișează ca neurmărit; după staging, îl vezi cu <code>git diff --staged</code>.</p>
<pre><code>git status -sb
git switch main
git pull --ff-only
git switch -c docs/primul-pr
git status --short
git diff
git add README.md
git diff --staged
git commit -m "Documenteaza pornirea proiectului FTC"
git log -3 --oneline</code></pre>
<p>La un fișier Java adaugi calea reală din Git, de exemplu din <code>TeamCode/src/main/java</code>. Staging-ul este selecția care intră în commit. Verifică să nu incluzi <code>.gradle/</code>, rezultate din <code>build/</code>, configurații locale, parole, tokenuri sau chei. Dacă prima comandă <code>git commit</code> cere identitate, setează <code>git config user.name "Numele tău"</code> și <code>git config user.email "adresa ta sau adresa noreply"</code> în repo-ul de antrenament.</p>
<h4>3. Compilează și deschide pull request-ul</h4>
<p>În PowerShell Windows, din rădăcina proiectului încearcă <code>.\gradlew.bat :TeamCode:assembleDebug</code> dacă modulul FTC este <code>TeamCode</code>. Pe macOS/Linux folosește <code>./gradlew :TeamCode:assembleDebug</code>. Dacă proiectul are alte module sau variante, verifică ce listează Gradle prin <code>projects</code> și <code>tasks</code>. O compilare reușită verifică build-ul, iar comenzile motorului, senzorii și cursa fizică se verifică separat pe banc în condițiile echipei.</p>
<pre><code>git status -sb
git push -u origin docs/primul-pr</code></pre>
<p>În GitHub deschide un PR cu branch de bază <code>main</code> și branch de comparație <code>docs/primul-pr</code>. La descriere scrie ce ai schimbat, cum ai testat, ce mecanism sau OpMode e afectat și ce rămâne de verificat. Un coleg inspectează fila <strong>Files changed</strong> și confirmă rezultatele. Pentru un feedback nou, păstrează branch-ul, creează încă un commit și fă <code>git push</code>; PR-ul se actualizează.</p>
<h4>4. Când apare o problemă</h4>
<ul>
<li><strong>„Not a git repository”.</strong> Verifică folderul deschis, apoi intră în clonă și rulează din nou <code>git rev-parse --show-toplevel</code>.</li>
<li><strong>„Permission denied” la push.</strong> Verifică URL-ul din <code>git remote -v</code>, accesul la repo și autentificarea din terminalul curent. Dacă echipa cere fork și PR, trimite branch-ul la forkul tău.</li>
<li><strong>Repo-ul s-a schimbat pe server.</strong> Rulează <code>git fetch origin</code> și inspectează ce s-a schimbat. <code>git pull --ff-only</code> refuză când istoricul a divergat; nu trata refuzul ca motiv să forțezi push-ul. Dacă apar conflicte, colegii decid cum integrează versiunile înainte de rezolvare și build.</li>
<li><strong>Ai copiat fișiere din Explorer.</strong> Rulează <code>git status --short</code> și verifică pachetul Java și calea fiecărui fișier. După sincronizare, compilează din wrapper. Vezi pașii de diagnosticare din lecția Android Studio.</li>
</ul>
<h4>5. Merge, tag și predare în echipă</h4>
<p>După review aplică metoda de merge convenită. Revino local pe <code>main</code> și rulează <code>git pull --ff-only</code>. Notează commitul pe care l-ați testat. Pentru buildul de concurs, consemnează tagul sau hashul, APK-ul dacă îl arhivați într-un loc aprobat, configurația de robot asociată, data și persoana care l-a verificat. Pentru o schimbare deja publicată, echipa poate folosi un PR de revert și poate confirma build-ul nou. Dacă e nevoie de revenire rapidă pe robot, folosește pachetul validat prin procedura de release a echipei.</p>
<p><strong>Temă.</strong> Dintr-o clonă curată, fă o schimbare mică pe branch, deschide PR, cere review, corectează un comentariu și arată în <code>git log</code> ce a ajuns în <code>main</code>. Al doilea elev trebuie să poată reproduce build-ul din linkul furnizat.</p>
<p><a href="https://docs.github.com/en/get-started/using-github/github-flow">GitHub Flow</a> · <a href="https://docs.github.com/en/get-started/exploring-projects-on-github/contributing-to-a-project">GitHub · clonă, branch, commit și PR</a></p>
<p><a href="{{android}}">Terminalul Android Studio și depanarea fișierelor TeamCode.</a></p>'),
  ('android', 'Android Studio în FTC — interfață și workflow', '66d2e999170403edad78da712d642f9d', 'cda53081779247b1b64271b92665e1d5', '<h3>După ce muți sau copiezi fișiere TeamCode din File Explorer</h3>
<ol>
<li>Salvează editorul și deschide rădăcina proiectului. Verifică în modul <strong>Project</strong> că fișierele se află sub <code>TeamCode/src/main/java</code> sau în source set-ul prevăzut. Controlează numele clasei, declarația <code>package</code>, importurile, fișierele duplicate și ce a fost mutat ori șters cu <code>git status --short</code>.</li>
<li>Lasă IDE-ul să reîncarce fișierele schimbate pe disc. Dacă ai schimbat <code>build.gradle</code>, <code>settings.gradle</code>, catalogul de versiuni sau dependențele, rulează <strong>Sync Project with Gradle Files</strong>. Pentru fișiere Java, verifică întâi că IDE-ul le vede și rulează compilarea din wrapper. Citește prima eroare din Build Output, nu doar toate importurile roșii care depind de ea.</li>
<li>Dacă build-ul din terminal trece și numai editorul arată erori, verifică SDK/JDK-ul folosit de IDE, redeschide proiectul sau reconstruiește indexul IDE după caz. Dacă terminalul dă aceeași eroare, caută mai întâi dependența lipsă, importul, source set-ul sau versiunea greșită.</li>
<li>Dacă sync-ul și build-ul indică o problemă persistentă de stare locală Gradle, oprește daemon-ul cu <code>.\gradlew.bat --stop</code> pe Windows sau <code>./gradlew --stop</code> pe macOS/Linux. Închide proiectul. În rădăcina proiectului, redenumește cache-ul local <code>.gradle</code> în <code>.gradle.backup</code> ca pas reversibil, apoi redeschide proiectul, fă sync și compilează. Verifică înainte că numele de backup este liber. După confirmare poți curăța copia de cache conform regulilor echipei. Resetarea cache-ului adaugă timp la următorul build și nu repară un import scris greșit.</li>
</ol>
<table><thead><tr><th>Folder sau fișier</th><th>Rol</th><th>Ce faci</th></tr></thead><tbody>
<tr><td><code>.gradle/</code> din rădăcina proiectului</td><td>Starea locală și cache-uri generate de Gradle pentru proiect.</td><td>Îl poți reconstrui selectiv după diagnostic.</td></tr>
<tr><td><code>gradle/</code> fără punct și scripturile <code>gradlew</code>, <code>gradlew.bat</code></td><td>Wrapper-ul, configurația lui și alte resurse de build dacă proiectul le ține acolo.</td><td>Păstrează-le. Sunt necesare pentru reproducerea build-ului.</td></tr>
<tr><td><code>%USERPROFILE%\.gradle</code> sau <code>~/.gradle</code></td><td>Gradle User Home, folosit de mai multe proiecte, dacă nu e configurată altă locație.</td><td>Lasă-l în pace pentru depanarea obișnuită a fișierelor TeamCode. Este o locație separată de cache-ul din repo.</td></tr>
</tbody></table>
<p><a href="https://developer.android.com/build">Android Studio · sincronizarea configurației de build</a> · <a href="https://docs.gradle.org/current/userguide/directory_layout.html">Gradle · directoare și cache</a> · <a href="https://docs.gradle.org/current/userguide/gradle_wrapper.html">Gradle Wrapper</a></p>
<p><a href="{{git}}">Urmează cursul GitHub în cinci laboratoare.</a></p><p><a href="{{program}}">Inventarul programării și configurația robotului.</a></p>', '<h3>După ce muți sau copiezi fișiere TeamCode din File Explorer</h3>
<ol>
<li>Salvează editorul și deschide rădăcina proiectului. Verifică în modul <strong>Project</strong> că fișierele se află sub <code>TeamCode/src/main/java</code> sau în source set-ul prevăzut. Controlează numele clasei, declarația <code>package</code>, importurile, fișierele duplicate și ce a fost mutat ori șters cu <code>git status --short</code>.</li>
<li>Lasă IDE-ul să reîncarce fișierele schimbate pe disc. Dacă ai schimbat <code>build.gradle</code>, <code>settings.gradle</code>, catalogul de versiuni sau dependențele, rulează <strong>Sync Project with Gradle Files</strong>. Pentru fișiere Java, verifică întâi că IDE-ul le vede și rulează compilarea din wrapper. Citește prima eroare din Build Output, nu doar toate importurile roșii care depind de ea.</li>
<li>Dacă build-ul din terminal trece și numai editorul arată erori, verifică SDK/JDK-ul folosit de IDE, redeschide proiectul sau reconstruiește indexul IDE după caz. Dacă terminalul dă aceeași eroare, caută mai întâi dependența lipsă, importul, source set-ul sau versiunea greșită.</li>
<li>Dacă sync-ul și build-ul indică o problemă persistentă de stare locală Gradle, oprește daemon-ul cu <code>.\gradlew.bat --stop</code> pe Windows sau <code>./gradlew --stop</code> pe macOS/Linux. Închide proiectul. În rădăcina proiectului, redenumește cache-ul local <code>.gradle</code> în <code>.gradle.backup</code> ca pas reversibil, apoi redeschide proiectul, fă sync și compilează. Verifică înainte că numele de backup este liber. După confirmare poți curăța copia de cache conform regulilor echipei. Resetarea cache-ului adaugă timp la următorul build și nu repară un import scris greșit.</li>
</ol>
<table><thead><tr><th>Folder sau fișier</th><th>Rol</th><th>Ce faci</th></tr></thead><tbody>
<tr><td><code>.gradle/</code> din rădăcina proiectului</td><td>Starea locală și cache-uri generate de Gradle pentru proiect.</td><td>Îl poți reconstrui selectiv după diagnostic.</td></tr>
<tr><td><code>gradle/</code> fără punct și scripturile <code>gradlew</code>, <code>gradlew.bat</code></td><td>Wrapper-ul, configurația lui și alte resurse de build dacă proiectul le ține acolo.</td><td>Păstrează-le. Sunt necesare pentru reproducerea build-ului.</td></tr>
<tr><td><code>%USERPROFILE%\.gradle</code> sau <code>~/.gradle</code></td><td>Gradle User Home, folosit de mai multe proiecte, dacă nu e configurată altă locație.</td><td>Lasă-l în pace pentru depanarea obișnuită a fișierelor TeamCode. Este o locație separată de cache-ul din repo.</td></tr>
</tbody></table>
<p><a href="https://developer.android.com/build">Android Studio · sincronizarea configurației de build</a> · <a href="https://docs.gradle.org/current/userguide/directory_layout.html">Gradle · directoare și cache</a> · <a href="https://docs.gradle.org/current/userguide/gradle_wrapper.html">Gradle Wrapper</a></p>
<p><a href="{{git}}">Urmează cursul GitHub în cinci laboratoare.</a></p><p><a href="{{program}}">Inventarul programării și configurația robotului.</a></p>'),
  ('gradle', 'Gradle & Maven în FTC — group, artifact, version și transitive dependencies', '4f52bb6feef58d8cdf7c787a11293e38', 'f90f5cb44d4103916b66a37165e12c8f', '<h3>Cache-ul Gradle după schimbări în TeamCode</h3><p><a href="{{android}}">Vezi pașii de diagnosticare și diferența dintre .gradle și gradle.</a></p>', '<h3>Cache-ul Gradle după schimbări în TeamCode</h3><p><a href="{{android}}">Vezi pașii de diagnosticare și diferența dintre .gradle și gradle.</a></p>'),
  ('drive', 'Cum funcționează un meci FTC', '0d08b82b53aa1620a11737ab429b3ae9', '4f8b508536f5267a292247eeb7bcea80', '<h3>Cum alegi driverii, coach-ul și human player-ul</h3>
<p>Folosește rolurile și eligibilitatea din manualul sezonului. În BIOBUZZ TU12, tabelul Drive Team prevede un drive coach și un total partajat de până la trei elevi pentru rolurile de driver și human player. Verifică și regulile specifice meciului înainte să stabilești cine stă în fiecare zonă. Variantele de mai jos sunt propuneri de organizare a echipei.</p>
<table><thead><tr><th>Rol</th><th>Punct de plecare</th><th>Cum verifici potrivirea</th></tr></thead><tbody>
<tr><td>Doi driveri</td><td>Poți porni cu un elev de la asamblare și unul de la programare. Unul conduce șasiul și celălalt operează mecanismele. Împărțirea se decide după aptitudinile perechii.</td><td>Înregistrează curse cu fiecare repartizare, testează comunicarea și notează cine răspunde la un blocaj. Păstrează mapping-ul de gamepad documentat.</td></tr>
<tr><td>Un singur driver</td><td>Primul candidat poate fi elevul care a lucrat mult pe robot, îi cunoaște reacțiile și s-a antrenat regulat. Selectează după rezultate repetate pe robotul de concurs.</td><td>Testează condusul și operarea mecanismelor simultan. Urmărește precizia și revenirea după greșeli, inclusiv în ultimele secunde.</td></tr>
<tr><td>Drive coach</td><td>Alege persoana care stăpânește manualul, regulile sezonului și planul de meci și care poate da indicații scurte și calme.</td><td>Exersează apeluri de timp, priorități, poziția pe teren și reacția la un scenariu cu regulă sau penalizare.</td></tr>
<tr><td>Human player</td><td>Caută rapiditate, îndemânare și precizie, cu respectarea zonei și a succesiunii permise.</td><td>Numără alimentările corecte, greșelile și timpul pe o serie repetabilă. Probează coordonarea cu driverul și oprirea la semnal.</td></tr>
</tbody></table>
<h3>Selecție pe teren cu obstacole și probe egale</h3>
<ol>
<li>Construiește în zona de antrenament un traseu cu slalom printre repere moi, un culoar de strafe, o oprire într-o zonă marcată și un ciclu complet de preluare–predare. Folosește obstacolele doar pe terenul de antrenament și menține zona liberă de oameni.</li>
<li>Stabilește punctajul înainte. De exemplu, acordă 5 puncte pentru un ciclu complet, 3 pentru oprirea în zonă și scade 2 la atingerea unui reper. Folosește timpul drept departajare după punctaj. Toți candidații primesc același timp de familiarizare.</li>
<li>Rulează trei probe punctate pentru fiecare, cu aceeași configurație a robotului, același gamepad și condiții de baterie comparabile. Alternează ordinea candidaților. Pentru duo, schimbă rolurile și măsoară separat perechile, nu aduna doar timpii individuali.</li>
<li>La ultima probă introdu un singur incident controlat, de exemplu un ciclu de preluare ratat. Urmărește cine oprește sau redirecționează corect și cât durează revenirea. Înregistrează timpii, punctele, atingerile și greșelile de comunicare.</li>
<li>Alege titularii și o rezervă după rezultate repetate, constanță și comunicare. Reia proba când un mecanism nou schimbă comenzile importante. Înainte de concurs, faceți o simulare completă de meci cu coach și human player.</li>
</ol>
<p><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · manualul sezonului și rolurile Drive Team</a></p>
', '<h3>Cum alegi driverii, coach-ul și human player-ul</h3>
<p>Folosește rolurile și eligibilitatea din manualul sezonului. În BIOBUZZ TU12, tabelul Drive Team prevede un drive coach și un total partajat de până la trei elevi pentru rolurile de driver și human player. Verifică și regulile specifice meciului înainte să stabilești cine stă în fiecare zonă. Variantele de mai jos sunt propuneri de organizare a echipei.</p>
<table><thead><tr><th>Rol</th><th>Punct de plecare</th><th>Cum verifici potrivirea</th></tr></thead><tbody>
<tr><td>Doi driveri</td><td>Poți porni cu un elev de la asamblare și unul de la programare. Unul conduce șasiul și celălalt operează mecanismele. Împărțirea se decide după aptitudinile perechii.</td><td>Înregistrează curse cu fiecare repartizare, testează comunicarea și notează cine răspunde la un blocaj. Păstrează mapping-ul de gamepad documentat.</td></tr>
<tr><td>Un singur driver</td><td>Primul candidat poate fi elevul care a lucrat mult pe robot, îi cunoaște reacțiile și s-a antrenat regulat. Selectează după rezultate repetate pe robotul de concurs.</td><td>Testează condusul și operarea mecanismelor simultan. Urmărește precizia și revenirea după greșeli, inclusiv în ultimele secunde.</td></tr>
<tr><td>Drive coach</td><td>Alege persoana care stăpânește manualul, regulile sezonului și planul de meci și care poate da indicații scurte și calme.</td><td>Exersează apeluri de timp, priorități, poziția pe teren și reacția la un scenariu cu regulă sau penalizare.</td></tr>
<tr><td>Human player</td><td>Caută rapiditate, îndemânare și precizie, cu respectarea zonei și a succesiunii permise.</td><td>Numără alimentările corecte, greșelile și timpul pe o serie repetabilă. Probează coordonarea cu driverul și oprirea la semnal.</td></tr>
</tbody></table>
<h3>Selecție pe teren cu obstacole și probe egale</h3>
<ol>
<li>Construiește în zona de antrenament un traseu cu slalom printre repere moi, un culoar de strafe, o oprire într-o zonă marcată și un ciclu complet de preluare–predare. Folosește obstacolele doar pe terenul de antrenament și menține zona liberă de oameni.</li>
<li>Stabilește punctajul înainte. De exemplu, acordă 5 puncte pentru un ciclu complet, 3 pentru oprirea în zonă și scade 2 la atingerea unui reper. Folosește timpul drept departajare după punctaj. Toți candidații primesc același timp de familiarizare.</li>
<li>Rulează trei probe punctate pentru fiecare, cu aceeași configurație a robotului, același gamepad și condiții de baterie comparabile. Alternează ordinea candidaților. Pentru duo, schimbă rolurile și măsoară separat perechile, nu aduna doar timpii individuali.</li>
<li>La ultima probă introdu un singur incident controlat, de exemplu un ciclu de preluare ratat. Urmărește cine oprește sau redirecționează corect și cât durează revenirea. Înregistrează timpii, punctele, atingerile și greșelile de comunicare.</li>
<li>Alege titularii și o rezervă după rezultate repetate, constanță și comunicare. Reia proba când un mecanism nou schimbă comenzile importante. Înainte de concurs, faceți o simulare completă de meci cu coach și human player.</li>
</ol>
<p><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · manualul sezonului și rolurile Drive Team</a></p>
'),
  ('event', 'Events & competiții FTC', 'ae75223d700c06ad042657ca71719526', 'd9ef8fbb3f47e2835c0bc521c45630b6', '<h3>Selecție și antrenament înainte de concurs</h3><p><a href="{{drive}}">Probe de selecție pentru driveri, coach și human player.</a></p><p><a href="{{sources}}">Organizarea surselor de lucru și inventarele departamentelor.</a></p>', '<h3>Selecție și antrenament înainte de concurs</h3><p><a href="{{drive}}">Probe de selecție pentru driveri, coach și human player.</a></p><p><a href="{{sources}}">Organizarea surselor de lucru și inventarele departamentelor.</a></p>'),
  ('sources', 'Introducere în FIRST', 'f9a477516993a9e12af34da62f22446c', '67681f40bf78630e9ab0fe6280b1bf1c', '<h3>Unde ținem documentele, codul și deciziile echipei</h3>
<table><thead><tr><th>Loc</th><th>Conținut potrivit</th><th>Cum găsește colegul versiunea curentă</th></tr></thead><tbody>
<tr><td>Google Drive, Docs și Sheets</td><td>Caiet, note de ședință, inventare, rezultate, prezentări și materiale de pregătire.</td><td>Un folder de echipă, un index cu linkuri și responsabil pe fiecare document. Folosește istoricul versiunilor și permisiuni de echipă.</td></tr>
<tr><td>GitHub</td><td>Codul robotului, README, probleme, pull request-uri, documentația versiunilor și linkul către exportul CAD validat.</td><td>Link la commit, tag sau PR. Scrie ce a fost testat, pe ce robot și cine a verificat.</td></tr>
<tr><td>Discord sau WhatsApp Community</td><td>Anunțuri, discuții rapide, convocări și întrebări între departamente.</td><td>Fixează linkul către documentul sau problema oficială. Rezumă decizia acolo, cu autor, dată și următorul pas.</td></tr>
<tr><td>Proiectul CAD nativ</td><td>Modele editabile, ansambluri și revizii pentru fabricație.</td><td>Un identificator de revizie comun în BOM, desen și STEP. Pentru print, indică fișierul, materialul și profilul verificat.</td></tr>
</tbody></table>
<p>Fă o pagină de intrare cu linkurile spre cod, CAD, caiet, inventar, checklist și kanban. Numește responsabilul pentru fiecare categorie și cine îl înlocuiește. Dacă o discuție din chat schimbă designul, actualizează documentul folosit de echipă. Pentru documente de elevi și informații interne, publică doar ceea ce este destinat publicului.</p>
<h3>Brainstorming după Kickoff, înainte de prototipuri</h3>
<ol>
<li>După reveal, citiți regulile care schimbă geometria, punctajul, numărul de elemente și dispoziția echipei pe teren. Notați întrebările deschise și desemnați cine verifică actualizările.</li>
<li>Enumerați strategii de meci înainte să alegeți mecanisme. Fiecare elev propune independent schițe și explică ce problemă rezolvă. Păstrați câteva variante suficient de diferite ca să poată fi comparate.</li>
<li>Evaluați fiecare idee după impact, fezabilitate, timp, risc, service și acces la piese. Punctajul este un sprijin pentru discuție. Pentru fiecare opțiune păstrați ipoteza care poate schimba clasamentul.</li>
<li>Alegeți două sau trei ipoteze pe care le puteți testa ieftin și definiți măsura, termenul și criteriul de acceptare. Marcați dependențele între CAD, mecanică și programare.</li>
<li>Abia după aceea începeți prototiparea. Salvați schița, rezultatele și motivul pentru care ați păstrat sau abandonat o idee. La revizia următoare, refaceți comparația dacă se schimbă jocul, piesa sau constrângerea.</li>
</ol>
<h3>Idei pentru o etapă viitoare</h3>
<p>PR poate avea inventar de echipamente foto/video, materiale media și fișiere de brand, plus checklist pentru aprobarea și publicarea postărilor. Fundraising poate urmări kitul pentru sponsori, materialele de outreach și starea promisiunilor externe, cu acces potrivit informațiilor interne. Alte departamente își pot defini propriile bunuri de lucru, responsabili, predări și verificări înainte de eveniment. Un punct de pornire comun este <strong>obiect, responsabil, locație, starea curentă, ultima verificare și următoarea acțiune</strong>.</p>
<p><a href="https://support.google.com/drive/answer/2409045">Google Drive · activitate și versiuni</a> · <a href="https://docs.github.com/en/get-started/using-github/github-flow">GitHub Flow</a></p>
<p><a href="{{program}}">Inventarul de programare.</a></p><p><a href="{{mechanics}}">Inventarul de mecanică.</a></p><p><a href="{{cad}}">Inventarul CAD.</a></p><p><a href="{{drive}}">Selecția Drive Team.</a></p>', '<h3>Unde ținem documentele, codul și deciziile echipei</h3>
<table><thead><tr><th>Loc</th><th>Conținut potrivit</th><th>Cum găsește colegul versiunea curentă</th></tr></thead><tbody>
<tr><td>Google Drive, Docs și Sheets</td><td>Caiet, note de ședință, inventare, rezultate, prezentări și materiale de pregătire.</td><td>Un folder de echipă, un index cu linkuri și responsabil pe fiecare document. Folosește istoricul versiunilor și permisiuni de echipă.</td></tr>
<tr><td>GitHub</td><td>Codul robotului, README, probleme, pull request-uri, documentația versiunilor și linkul către exportul CAD validat.</td><td>Link la commit, tag sau PR. Scrie ce a fost testat, pe ce robot și cine a verificat.</td></tr>
<tr><td>Discord sau WhatsApp Community</td><td>Anunțuri, discuții rapide, convocări și întrebări între departamente.</td><td>Fixează linkul către documentul sau problema oficială. Rezumă decizia acolo, cu autor, dată și următorul pas.</td></tr>
<tr><td>Proiectul CAD nativ</td><td>Modele editabile, ansambluri și revizii pentru fabricație.</td><td>Un identificator de revizie comun în BOM, desen și STEP. Pentru print, indică fișierul, materialul și profilul verificat.</td></tr>
</tbody></table>
<p>Fă o pagină de intrare cu linkurile spre cod, CAD, caiet, inventar, checklist și kanban. Numește responsabilul pentru fiecare categorie și cine îl înlocuiește. Dacă o discuție din chat schimbă designul, actualizează documentul folosit de echipă. Pentru documente de elevi și informații interne, publică doar ceea ce este destinat publicului.</p>
<h3>Brainstorming după Kickoff, înainte de prototipuri</h3>
<ol>
<li>După reveal, citiți regulile care schimbă geometria, punctajul, numărul de elemente și dispoziția echipei pe teren. Notați întrebările deschise și desemnați cine verifică actualizările.</li>
<li>Enumerați strategii de meci înainte să alegeți mecanisme. Fiecare elev propune independent schițe și explică ce problemă rezolvă. Păstrați câteva variante suficient de diferite ca să poată fi comparate.</li>
<li>Evaluați fiecare idee după impact, fezabilitate, timp, risc, service și acces la piese. Punctajul este un sprijin pentru discuție. Pentru fiecare opțiune păstrați ipoteza care poate schimba clasamentul.</li>
<li>Alegeți două sau trei ipoteze pe care le puteți testa ieftin și definiți măsura, termenul și criteriul de acceptare. Marcați dependențele între CAD, mecanică și programare.</li>
<li>Abia după aceea începeți prototiparea. Salvați schița, rezultatele și motivul pentru care ați păstrat sau abandonat o idee. La revizia următoare, refaceți comparația dacă se schimbă jocul, piesa sau constrângerea.</li>
</ol>
<h3>Idei pentru o etapă viitoare</h3>
<p>PR poate avea inventar de echipamente foto/video, materiale media și fișiere de brand, plus checklist pentru aprobarea și publicarea postărilor. Fundraising poate urmări kitul pentru sponsori, materialele de outreach și starea promisiunilor externe, cu acces potrivit informațiilor interne. Alte departamente își pot defini propriile bunuri de lucru, responsabili, predări și verificări înainte de eveniment. Un punct de pornire comun este <strong>obiect, responsabil, locație, starea curentă, ultima verificare și următoarea acțiune</strong>.</p>
<p><a href="https://support.google.com/drive/answer/2409045">Google Drive · activitate și versiuni</a> · <a href="https://docs.github.com/en/get-started/using-github/github-flow">GitHub Flow</a></p>
<p><a href="{{program}}">Inventarul de programare.</a></p><p><a href="{{mechanics}}">Inventarul de mecanică.</a></p><p><a href="{{cad}}">Inventarul CAD.</a></p><p><a href="{{drive}}">Selecția Drive Team.</a></p>'),
  ('kickoff', 'BIOBUZZ 2026–2027', 'bb83fe2b85921b11e55f00a6e79d8780', '72501bd133d0d7b472e50fd575e3197e', '<h3>Organizarea echipei</h3><p><a href="{{sources}}">Vezi documentele de echipă, brainstormingul după Kickoff și modelele de inventar.</a></p>', '<h3>Organizarea echipei</h3><p><a href="{{sources}}">Vezi documentele de echipă, brainstormingul după Kickoff și modelele de inventar.</a></p>'),
  ('program', 'FTC Control System', '28344f9ccb5e19ca0b63626fdc039969', 'cd3c3538a2c537dea7c26b2e6ad72ccc', '<h3>Inventarul departamentului de programare</h3>
<p>În prima ședință înaintea unei etape, fă harta echipament–configurație–cod. Notează pentru fiecare Hub, motor, encoder, servo, senzor, gamepad și cablu de rezervă modelul, numele din Robot Configuration, portul sau locația, responsabilul și dacă a fost testat. Pune în același inventar linkul către repo, tagul ori commitul validat, exportul aprobat al configurației, profilul de calibrare și instrucțiunile de restaurare. Pentru un defect, scrie „de verificat” sau „scos din uz” și următorul pas. Păstrează accesul și backupurile în spațiul echipei. Fișa păstrează referințe către ele, fără parole sau tokenuri.</p>
<p>Exemplu. Pentru motorul stânga-față, scrie <code>leftFront</code>, portul motorului și portul encoderului, dacă sensul a fost confirmat și în ce build. După schimbarea unui cablu ori a unui senzor, actualizează fișa, Robot Configuration dacă e cazul și checklistul de meci în aceeași revizie. Înainte de concurs verifică rezervele și roagă un coleg să deschidă repo-ul și să identifice ultima versiune testată numai din inventar.</p>
<p><a href="https://ftcprogrammingatlas.com/downloads/competition/inventar-programare.csv">Descarcă modelul CSV pentru programare</a>.</p>
<p><a href="{{git}}">Cum pregătești și urmărești versiunea în GitHub.</a></p>', '<h3>Inventarul departamentului de programare</h3>
<p>În prima ședință înaintea unei etape, fă harta echipament–configurație–cod. Notează pentru fiecare Hub, motor, encoder, servo, senzor, gamepad și cablu de rezervă modelul, numele din Robot Configuration, portul sau locația, responsabilul și dacă a fost testat. Pune în același inventar linkul către repo, tagul ori commitul validat, exportul aprobat al configurației, profilul de calibrare și instrucțiunile de restaurare. Pentru un defect, scrie „de verificat” sau „scos din uz” și următorul pas. Păstrează accesul și backupurile în spațiul echipei. Fișa păstrează referințe către ele, fără parole sau tokenuri.</p>
<p>Exemplu. Pentru motorul stânga-față, scrie <code>leftFront</code>, portul motorului și portul encoderului, dacă sensul a fost confirmat și în ce build. După schimbarea unui cablu ori a unui senzor, actualizează fișa, Robot Configuration dacă e cazul și checklistul de meci în aceeași revizie. Înainte de concurs verifică rezervele și roagă un coleg să deschidă repo-ul și să identifice ultima versiune testată numai din inventar.</p>
<p><a href="https://ftcprogrammingatlas.com/downloads/competition/inventar-programare.csv">Descarcă modelul CSV pentru programare</a>.</p>
<p><a href="{{git}}">Cum pregătești și urmărești versiunea în GitHub.</a></p>'),
  ('mechanics', 'Atelierul FTC — scule, siguranță și buget', '3498c8ef832b3a8c2192a344c84ff360', 'bc138a7beddf88ef1bd9731ad4e2863f', '<h3>Inventarul de mecanică și trusa de pit</h3>
<p>Separă componența robotului de stocul disponibil. Numără piesele montate sau rezervate, rezervele funcționale, cele aflate la reparație și sculele împrumutate. Pentru fiecare poziție scrie familia, dimensiunea, SKU, numărul, cutia, responsabilul și pragul minim. Un șurub M3 × 10 și unul M3 × 12 au rânduri diferite. La rulmenți, curele și butuci adaugă interfața sau profilul. Fă un marcaj distinct pentru piesele indisponibile până la revizie.</p>
<p>Exemplu. Din 20 șuruburi, opt montate și 12 în cutie, ai 12 libere dacă toate sunt utilizabile. Dacă două sunt neconforme, notează 10 libere și scoate-le pe cele deteriorate din cutia de montaj. În pit fă o listă scurtă cu rezerve rapide și locația lor. După concurs renumără, înregistrează ce lipsește și lasă lista de reaprovizionare următorului responsabil.</p>
<p><a href="https://ftcprogrammingatlas.com/downloads/competition/inventar-mecanica.csv">Descarcă modelul CSV pentru mecanică</a>.</p>
', '<h3>Inventarul de mecanică și trusa de pit</h3>
<p>Separă componența robotului de stocul disponibil. Numără piesele montate sau rezervate, rezervele funcționale, cele aflate la reparație și sculele împrumutate. Pentru fiecare poziție scrie familia, dimensiunea, SKU, numărul, cutia, responsabilul și pragul minim. Un șurub M3 × 10 și unul M3 × 12 au rânduri diferite. La rulmenți, curele și butuci adaugă interfața sau profilul. Fă un marcaj distinct pentru piesele indisponibile până la revizie.</p>
<p>Exemplu. Din 20 șuruburi, opt montate și 12 în cutie, ai 12 libere dacă toate sunt utilizabile. Dacă două sunt neconforme, notează 10 libere și scoate-le pe cele deteriorate din cutia de montaj. În pit fă o listă scurtă cu rezerve rapide și locația lor. După concurs renumără, înregistrează ce lipsește și lasă lista de reaprovizionare următorului responsabil.</p>
<p><a href="https://ftcprogrammingatlas.com/downloads/competition/inventar-mecanica.csv">Descarcă modelul CSV pentru mecanică</a>.</p>
'),
  ('cad', 'Din CAD în atelier — desen, BOM și prima piesă', 'ae41ba4f4f19ac7ee6409019cfc1fc91', '50342197f46f0dc2cb5a848c9e4c8c53', '<h3>Inventarul CAD și al exporturilor de fabricație</h3>
<p>Înregistrează pentru fiecare piesă și subansamblu revizia, fișierul nativ sau linkul, exporturile STEP, DXF ori 3MF după caz, unitățile, materialul, profilul de print, cantitatea, piesa pereche și persoana care a validat. Leagă desenul, exportul și rândul din BOM de aceeași revizie. Marchează explicit ce e prototip, ce e în lucru, ce este eliberat pentru fabricație și ce a fost verificat fizic.</p>
<p>Exemplu. Pentru suportul de senzor R02, colegul poate deschide nativul, regăsi STEP-ul în mm, măsura cota etalon și verifica piesa pereche. După fabricarea primei bucăți notează rezultatul, locația fișierului final și persoana care a aprobat montajul. Revizia veche rămâne identificabilă în arhivă pentru a explica modificările și pentru a evita pornirea dintr-un export ambigu.</p>
<p><a href="https://ftcprogrammingatlas.com/downloads/competition/inventar-cad.csv">Descarcă modelul CSV pentru CAD</a>.</p>
', '<h3>Inventarul CAD și al exporturilor de fabricație</h3>
<p>Înregistrează pentru fiecare piesă și subansamblu revizia, fișierul nativ sau linkul, exporturile STEP, DXF ori 3MF după caz, unitățile, materialul, profilul de print, cantitatea, piesa pereche și persoana care a validat. Leagă desenul, exportul și rândul din BOM de aceeași revizie. Marchează explicit ce e prototip, ce e în lucru, ce este eliberat pentru fabricație și ce a fost verificat fizic.</p>
<p>Exemplu. Pentru suportul de senzor R02, colegul poate deschide nativul, regăsi STEP-ul în mm, măsura cota etalon și verifica piesa pereche. După fabricarea primei bucăți notează rezultatul, locația fișierului final și persoana care a aprobat montajul. Revizia veche rămâne identificabilă în arhivă pentru a explica modificările și pentru a evita pornirea dintr-un export ambigu.</p>
<p><a href="https://ftcprogrammingatlas.com/downloads/competition/inventar-cad.csv">Descarcă modelul CSV pentru CAD</a>.</p>
');

create temporary table team_workflow_sources (
  key text, scope text, title text, url text, source_type text,
  primary key(key,scope,url)
) on commit drop;

insert into team_workflow_sources values
  ('git', 'public', 'GitHub Flow', 'https://docs.github.com/en/get-started/using-github/github-flow', 'docs'),
  ('git', 'public', 'GitHub · clonă, branch, commit și PR', 'https://docs.github.com/en/get-started/exploring-projects-on-github/contributing-to-a-project', 'docs'),
  ('git', 'team', 'GitHub Flow', 'https://docs.github.com/en/get-started/using-github/github-flow', 'docs'),
  ('git', 'team', 'GitHub · clonă, branch, commit și PR', 'https://docs.github.com/en/get-started/exploring-projects-on-github/contributing-to-a-project', 'docs'),
  ('android', 'public', 'Android Studio · sincronizarea configurației de build', 'https://developer.android.com/build', 'docs'),
  ('android', 'public', 'Gradle · directoare și cache', 'https://docs.gradle.org/current/userguide/directory_layout.html', 'docs'),
  ('android', 'public', 'Gradle Wrapper', 'https://docs.gradle.org/current/userguide/gradle_wrapper.html', 'docs'),
  ('android', 'team', 'Android Studio · sincronizarea configurației de build', 'https://developer.android.com/build', 'docs'),
  ('android', 'team', 'Gradle · directoare și cache', 'https://docs.gradle.org/current/userguide/directory_layout.html', 'docs'),
  ('android', 'team', 'Gradle Wrapper', 'https://docs.gradle.org/current/userguide/gradle_wrapper.html', 'docs'),
  ('drive', 'public', 'FIRST · manualul sezonului și rolurile Drive Team', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('drive', 'team', 'FIRST · manualul sezonului și rolurile Drive Team', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('sources', 'public', 'Google Drive · activitate și versiuni', 'https://support.google.com/drive/answer/2409045', 'docs'),
  ('sources', 'public', 'GitHub Flow', 'https://docs.github.com/en/get-started/using-github/github-flow', 'docs'),
  ('sources', 'team', 'Google Drive · activitate și versiuni', 'https://support.google.com/drive/answer/2409045', 'docs'),
  ('sources', 'team', 'GitHub Flow', 'https://docs.github.com/en/get-started/using-github/github-flow', 'docs'),
  ('program', 'public', 'Descarcă modelul CSV pentru programare', 'https://ftcprogrammingatlas.com/downloads/competition/inventar-programare.csv', 'other'),
  ('program', 'team', 'Descarcă modelul CSV pentru programare', 'https://ftcprogrammingatlas.com/downloads/competition/inventar-programare.csv', 'other'),
  ('mechanics', 'public', 'Descarcă modelul CSV pentru mecanică', 'https://ftcprogrammingatlas.com/downloads/competition/inventar-mecanica.csv', 'other'),
  ('mechanics', 'team', 'Descarcă modelul CSV pentru mecanică', 'https://ftcprogrammingatlas.com/downloads/competition/inventar-mecanica.csv', 'other'),
  ('cad', 'public', 'Descarcă modelul CSV pentru CAD', 'https://ftcprogrammingatlas.com/downloads/competition/inventar-cad.csv', 'other'),
  ('cad', 'team', 'Descarcă modelul CSV pentru CAD', 'https://ftcprogrammingatlas.com/downloads/competition/inventar-cad.csv', 'other');

create temporary table team_workflow_routes on commit drop as
select e.key,n.id as public_id,t.id as team_node_id
from team_workflow_edits e
join public.atlas_nodes n on n.project_id='ftc-main' and n.title=e.title and n.content_format='html'
join public.atlas_team_nodes t on t.project_id=n.project_id and t.team_id=1
  and t.source_public_node_id=n.id and t.content_format='html';

do $apply$
declare
  item record;
  dest record;
  original_public text;
  original_team text;
  public_body text;
  team_body text;
  marker constant text := '<!-- atlas-team-workflow-git-training -->';
begin
  if (select count(*) from team_workflow_routes) <> (select count(*) from team_workflow_edits)
     or (select count(distinct key) from team_workflow_routes) <> (select count(*) from team_workflow_edits)
  then raise exception 'Missing or conflicting team workflow lessons'; end if;

  for item in select e.*,r.public_id,r.team_node_id
    from team_workflow_edits e join team_workflow_routes r using(key) order by r.public_id
  loop
    select content into strict original_public from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id for update;
    select content into strict original_team from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_node_id for update;
    if position(marker in original_public)>0 and position(marker in original_team)>0 then
      continue;
    end if;
    if md5(original_public) is distinct from item.public_md5
       or md5(original_team) is distinct from item.team_md5 then
      raise exception 'team workflow lesson changed: %',item.title;
    end if;

    public_body := item.public_body;
    team_body := item.team_body;
    for dest in select * from team_workflow_routes loop
      public_body := replace(public_body,'{{'||dest.key||'}}','https://ftcprogrammingatlas.com/node/'||dest.public_id);
      team_body := replace(team_body,'{{'||dest.key||'}}','https://ftcprogrammingatlas.com/#team-1-node-'||dest.team_node_id);
    end loop;
    if public_body like '%{{%' or team_body like '%{{%' then
      raise exception 'Unresolved team workflow links for %',item.title;
    end if;

    insert into public.atlas_document_references(project_id,node_scope,public_node_id,title,url,source_type,sort_order)
    select 'ftc-main','public',item.public_id,r.title,r.url,r.source_type,150
    from team_workflow_sources r where r.key=item.key and r.scope='public'
      and not exists(select 1 from public.atlas_document_references ref where ref.project_id='ftc-main'
        and ref.node_scope='public' and ref.public_node_id=item.public_id and ref.url=r.url);
    insert into public.atlas_document_references(project_id,node_scope,team_id,team_node_id,title,url,source_type,sort_order)
    select 'ftc-main','team',1,item.team_node_id,r.title,r.url,r.source_type,150
    from team_workflow_sources r where r.key=item.key and r.scope='team'
      and not exists(select 1 from public.atlas_document_references ref where ref.project_id='ftc-main'
        and ref.node_scope='team' and ref.team_id=1 and ref.team_node_id=item.team_node_id and ref.url=r.url);

    update public.atlas_nodes set content=original_public||E'\n'||marker||E'\n'||public_body
      where project_id='ftc-main' and id=item.public_id;
    update public.atlas_team_nodes set content=original_team||E'\n'||marker||E'\n'||team_body,
      source_snapshot=public.atlas_public_source_snapshot('ftc-main',item.public_id)
      where project_id='ftc-main' and team_id=1 and id=item.team_node_id;
  end loop;
end
$apply$;

commit;

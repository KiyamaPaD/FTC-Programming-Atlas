begin;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999469) is distinct from '62883f8b1b597ee9f596854ebac76920' then raise exception 'Source changed'; end if; end $guard$;
update public.atlas_nodes set content=$cse$
<h2>Android Studio în FTC — interfață și workflow</h2>
<p><strong>Înainte:</strong> <a href="https://ftcprogrammingatlas.com/node/999032" target="_blank" rel="noopener noreferrer">Introducere în programarea FTC</a>. <strong>Urmează:</strong> <a href="https://ftcprogrammingatlas.com/node/999470" target="_blank" rel="noopener noreferrer">Bazele Java pentru FTC</a>. Pentru dependențe și versiuni, <a href="https://ftcprogrammingatlas.com/node/999531" target="_blank" rel="noopener noreferrer">Gradle &amp; Maven</a> este aprofundare, nu condiție pentru prima deschidere.</p>

<p>În nodul anterior am stabilit ce sunt Java, Android Studio, FTC SDK și TeamCode. Acum facem partea practică: <strong>cum folosești efectiv Android Studio într-o zi normală de programare FTC</strong>.</p>

<p>Scopul nodului este să poți deschide un proiect, să găsești TeamCode, să creezi packages și fișiere Java, să schimbi proiectul deschis, să faci build și deploy și să conectezi Control Hub-ul prin USB sau Wi-Fi.</p>

<blockquote>
<p><strong>Tutorial vizual:</strong> capturile de mai jos sunt făcute direct în Android Studio pe un proiect FTC, astfel încât pașii să corespundă cât mai bine cu ceea ce vei vedea în practică. Interfața se poate schimba ușor între versiuni.</p>
</blockquote>

<h2>1. Welcome Screen — de aici începe tot</h2>

<p>Dacă pornești Android Studio fără un proiect deschis, ajungi în <strong>Welcome Screen</strong>. Pentru FTC, cele mai importante acțiuni sunt:</p>
<ul>
  <li><strong>Open</strong> — deschizi un proiect existent de pe calculator;</li>
  <li><strong>Get from VCS</strong> / opțiunea de version control — clonezi un repository Git;</li>
  <li><strong>Recent Projects</strong> — redeschizi rapid proiecte folosite recent.</li>
</ul>



<h3>Cum deschizi proiectul FTC</h3>
<ol>
  <li>apeși <strong>Open</strong>;</li>
  <li>navighezi la folderul repository-ului FtcRobotController sau al proiectului echipei;</li>
  <li>selectezi <strong>folderul rădăcină al proiectului</strong>, nu TeamCode și nu un singur fișier Java;</li>
  <li>aștepți ca proiectul să se deschidă și Gradle să termine sync-ul / indexing-ul.</li>
</ol>

<blockquote>
<p><strong>Capcană:</strong> dacă deschizi doar folderul TeamCode în loc de root-ul proiectului FTC, Android Studio nu mai vede proiectul Gradle complet și vei avea un setup greșit.</p>
</blockquote>

<p>Poți deschide un proiect nou și din meniul <strong>File → Open</strong>:</p>

<div data-atlas-embed="media" data-atlas-id="282"></div>

<h2>2. Cum citești interfața Android Studio</h2>

<p>La început interfața pare foarte încărcată, dar pentru FTC folosești constant doar câteva zone.</p>

<ul>
  <li><strong>Project</strong> — arborele fișierelor și modulelor proiectului;</li>
  <li><strong>Editor</strong> — zona centrală unde scrii cod;</li>
  <li><strong>Tabs</strong> — fișierele deschise;</li>
  <li><strong>Toolbar</strong> — Run, Debug, run configuration și device selector;</li>
  <li><strong>Terminal</strong> — comenzi Git, adb, Gradle etc.;</li>
  <li><strong>Build</strong> — log-urile de compilare și erorile de build;</li>
  <li><strong>Logcat</strong> — log-uri Android; devine util când investighezi crash-uri și comportament runtime;</li>
  <li><strong>Device Manager</strong> — device-uri Android și tooling asociat.</li>
</ul>

<div data-atlas-embed="media" data-atlas-id="281"></div>

<h2>3. Project view — de ce uneori „nu găsești” fișierele</h2>

<p>Project tool window poate afișa proiectul în mai multe moduri. În funcție de versiunea Android Studio, poți vedea views precum <strong>Android</strong> sau <strong>Project</strong>.</p>

<p>Pentru cine învață FTC, <strong>Project</strong> view este adesea mai intuitiv când vrei să înțelegi structura reală de foldere. Android view poate grupa anumite fișiere logic și poate ascunde detalii ale structurii fizice.</p>

<p>Dacă nu vezi Project tool window, îl poți redeschide din <strong>View → Tool Windows → Project</strong>.</p>



<h2>4. Unde este codul echipei?</h2>

<p>În proiectul FTC, traseul clasic este:</p>
<ol>
  <li><strong>TeamCode</strong></li>
  <li><strong>src</strong></li>
  <li><strong>main</strong></li>
  <li><strong>java</strong></li>
  <li><strong>org.firstinspires.ftc.teamcode</strong></li>
</ol>

<p>Acolo vor ajunge majoritatea claselor scrise de echipă: TeleOp, Autonomous, subsystems, utilities, constants, vision, pathing etc.</p>

<div data-atlas-embed="media" data-atlas-id="284"></div>

<h2>5. Package sau folder?</h2>

<p>În Java, pentru cod, de cele mai multe ori nu vrei doar un folder random. Vrei un <strong>package</strong>.</p>

<p>Exemplu de organizare:</p>
<ul>
  <li><strong>teleop</strong></li>
  <li><strong>auto</strong></li>
  <li><strong>subsystems</strong></li>
  <li><strong>hardware</strong></li>
  <li><strong>util</strong></li>
</ul>

<p>Pentru a crea un package:</p>
<ol>
  <li>click dreapta pe package-ul părinte / zona Java;</li>
  <li><strong>New → Package</strong>;</li>
  <li>scrii numele;</li>
  <li>Android Studio creează structura și package-ul Java corespunzător.</li>
</ol>

<div data-atlas-embed="media" data-atlas-id="285"></div>

<blockquote>
<p><strong>Idee importantă:</strong> pentru cod Java, gândește în packages. Un package ține de namespace-ul Java, nu este doar „un folder ca în Windows Explorer”.</p>
</blockquote>

<h2>6. Cum creezi un fișier / o clasă Java</h2>

<p>Android Studio poate genera automat scheletul unei clase Java.</p>

<ol>
  <li>click dreapta pe package-ul în care vrei clasa;</li>
  <li><strong>New → Java Class</strong>;</li>
  <li>scrii numele, de exemplu <strong>DriveTeleOp</strong>;</li>
  <li>alegi tipul potrivit, de obicei <strong>Class</strong>;</li>
  <li>Android Studio creează fișierul <strong>DriveTeleOp.java</strong> și package declaration-ul.</li>
</ol>

<p>Google documentează exact același flow: în Project window, right click pe un Java file/folder → <strong>New → Java Class</strong>.</p>

<div data-atlas-embed="media" data-atlas-id="286"></div>

<div data-atlas-embed="media" data-atlas-id="287"></div>

<h2>7. Rename, move și delete — lasă IDE-ul să te ajute</h2>

<p>Dacă o clasă este deja folosită în mai multe locuri, este mai sigur să folosești acțiunile de <strong>Refactor</strong> din Android Studio decât să redenumești fișierul manual din File Explorer.</p>

<p>De ce? IDE-ul poate actualiza automat referințele, package-urile și import-urile afectate.</p>

<ul>
  <li><strong>Rename</strong> — schimbă numele simbolului și referințele;</li>
  <li><strong>Move</strong> — mută clasa și poate actualiza package/imports;</li>
  <li><strong>Safe Delete</strong> — verifică dacă simbolul este folosit înainte de ștergere.</li>
</ul>



<h2>8. Cum schimbi proiectul deschis</h2>

<p>Android Studio poate ține proiecte în ferestre separate. Pentru FTC e normal să ai, de exemplu, proiectul sezonului curent și un proiect vechi pentru referință.</p>

<p>Metode uzuale:</p>
<ul>
  <li><strong>File → Open</strong> și alegi alt proiect;</li>
  <li><strong>File → Open Recent</strong> pentru proiectele recente;</li>
  <li>închizi proiectul curent și revii la Welcome Screen, apoi alegi din Recent Projects;</li>
  <li>când Android Studio întreabă, poți deschide proiectul în <strong>New Window</strong> ca să nu închizi ce ai deja.</li>
</ul>



<h2>9. Gradle Sync și Indexing — nu te grăbi să repari ceva care încă se încarcă</h2>

<p>Când deschizi pentru prima dată un proiect FTC, Android Studio poate:</p>
<ul>
  <li>să descarce dependencies;</li>
  <li>să sincronizeze Gradle;</li>
  <li>să indexeze proiectul;</li>
  <li>să genereze informațiile folosite de autocomplete și inspections.</li>
</ul>

<p>În timpul acesta poți vedea temporar import-uri roșii sau autocomplete incomplet. Dacă tocmai ai deschis proiectul, primul lucru este să vezi dacă <strong>Gradle Sync</strong> a terminat înainte să presupui că SDK-ul este stricat.</p>

<div data-atlas-embed="media" data-atlas-id="283"></div>

<h2>10. Build vs Run vs Deploy</h2>

<h3>Build</h3>
<p><strong>Build</strong> transformă sursele proiectului într-o aplicație Android / APK. Gradle compilează codul, procesează resursele și rezolvă task-urile necesare.</p>

<p>Un build este util când vrei doar să verifici dacă proiectul compilează, chiar fără să trimiți nimic pe robot.</p>

<div data-atlas-embed="media" data-atlas-id="288"></div>

<h3>Run</h3>
<p><strong>Run</strong> face mai mult: folosește run configuration-ul selectat, construiește ce este necesar și încearcă să instaleze / ruleze aplicația pe device-ul selectat.</p>

<p>În FTC, target-ul este de obicei <strong>Control Hub-ul</strong> sau device-ul Robot Controller.</p>

<h3>Deploy</h3>
<p>Când spunem informal „deploy pe robot”, ne referim la instalarea noii versiuni a Robot Controller app care conține TeamCode-ul tău pe Control Hub / Robot Controller.</p>

<blockquote>
<p><strong>Regulă mentală:</strong> Build = „compilează proiectul”; Run = „build + instalează/rulează pe device”; Deploy = partea în care noua aplicație ajunge efectiv pe Control Hub.</p>
</blockquote>

<div data-atlas-embed="media" data-atlas-id="289"></div>

<h3>Unde s-a oprit traseul dintre Build și INIT?</h3>
<p>Presupune că Driver Station este conectat la Hub A. Și A, și Hub B pornesc cu versiunea 1. Tocmai ai schimbat marcajul din <code>Deploy Check</code> și te aștepți la versiunea 2. Folosește o dovadă diferită la fiecare etapă.</p>
<table><thead><tr><th>Ce observi</th><th>Ce verifici mai departe</th></tr></thead><tbody>
<tr><td>Build-ul eșuează.</td><td>Deschide ieșirea din Build și citește prima eroare care indică un fișier sau un task. Nu ai un APK nou din această încercare.</td></tr>
<tr><td>Build-ul reușește și A arată versiunea 1.</td><td>Verifică dacă ai executat Run cu configurația TeamCode și dacă ieșirea confirmă instalarea pe A. Compară identitatea țintei în Android Studio cu Hub-ul conectat la Driver Station.</td></tr>
<tr><td>Instalarea a reușit pe B, iar A arată versiunea 1.</td><td>Ai actualizat alt dispozitiv. Selectează A ca țintă și repetă instalarea pe el.</td></tr>
<tr><td>Ai confirmat versiunea 2 pe A, dar testul lipsește din lista TeleOp.</td><td>Verifică dacă fișierul se află în sursele compilate din TeamCode, dacă are <code>@TeleOp</code> și dacă nu păstrează <code>@Disabled</code> dintr-un sample copiat.</td></tr>
</tbody></table>
<p>Dacă OpMode-ul apare în listă, apasă INIT înainte să cauți marcajul în telemetrie. Lista confirmă că OpMode-ul a fost înregistrat. Marcajul confirmă execuția versiunii așteptate a OpMode-ului. Un rând <code>device</code> din <code>adb devices</code> confirmă comunicarea ADB, iar rezultatul instalării se verifică separat în ieșirea Run.</p>
<p><strong>Exersează.</strong> Dacă B primește versiunea 2 și Driver Station rămâne conectat la A, prezice ce versiune vezi după INIT. Apoi presupune că A a primit 2 și că testul are <code>@Disabled</code>. Ce dovadă despre instalare mai poți folosi când marcajul testului lipsește?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ftc-deploy-checkpoint">Separă build-ul, ținta și disponibilitatea OpMode-ului</a> · <a href="https://ftcprogrammingatlas.com/node/999032">Revino la exemplul Deploy Check</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/android_studios.pdf#page=173">FIRST · Sample OpModes</a></p>
<h2>11. Device selector — unde alegi Control Hub-ul</h2>

<p>În toolbar există un selector de device. Android Studio listează device-urile pe care ADB le vede și pe care le poate folosi ca deployment target.</p>

<p>Dacă Control Hub-ul nu apare acolo, problema nu este neapărat codul. Mai întâi verifici conexiunea ADB.</p>

<div data-atlas-embed="code" data-atlas-id="1848"></div>

<p>Dacă lista este goală, ADB nu vede momentan niciun device disponibil.</p>

<div data-atlas-embed="media" data-atlas-id="292"></div>

<h3>Cum citești rezultatul comenzii ADB?</h3><table><thead><tr><th>Ce vezi</th><th>Interpretare / pas următor</th></tr></thead><tbody><tr><td>Un rând terminat cu <code>device</code></td><td>ADB poate comunica cu acel dispozitiv. Verifică și că ai ales hub-ul corect în Android Studio.</td></tr><tr><td>Doar antetul listei</td><td>Nu este listat niciun dispozitiv. Verifică alimentarea, cablul de date și portul USB-C sau conectarea la rețeaua hub-ului.</td></tr><tr><td><code>offline</code></td><td>Dispozitivul este cunoscut, dar transportul ADB nu răspunde normal; verifică legătura și reconectează ținta.</td></tr><tr><td><code>unauthorized</code></td><td>Este o problemă de autorizare ADB, întâlnită mai ales la telefoane. Nu este o eroare Java din OpMode.</td></tr><tr><td><code>adb</code> nu este recunoscut</td><td>Terminalul nu găsește executabilul din Android SDK platform-tools. Terminalul integrat nu îl adaugă automat în orice configurație PATH.</td></tr></tbody></table><p>Exemplul de listă de mai jos este ilustrativ; nu reprezintă o citire de pe robotul vostru.</p><pre><code>List of devices attached
192.168.43.1:5555    device</code></pre>
<h2>12. Deploy prin USB</h2>

<p>Cea mai simplă metodă pentru primul setup este USB:</p>
<ol>
  <li>pornești Control Hub-ul;</li>
  <li>alimentezi Control Hub-ul de la bateria robotului și conectezi laptopul la portul USB-C al hub-ului cu un cablu care transmite date; conectarea USB nu înlocuiește alimentarea normală a robotului;</li>
  <li>aștepți ca Windows / ADB să îl detecteze;</li>
  <li>îl alegi în device selector;</li>
  <li>apeși Run;</li>
  <li>aștepți build + install.</li>
</ol>

<p>Dacă Windows nu vede device-ul, pot conta driver-ele USB. Pentru troubleshooting, Android Studio oferă și <strong>Tools → Troubleshoot Device Connections</strong>.</p>



<h2>13. Wireless ADB pe REV Control Hub</h2>

<p>Aici este o particularitate FTC foarte utilă. FIRST documentează că <strong>Control Hub-ul acceptă automat conexiuni ADB wireless pe portul 5555</strong>.</p>

<ol>
  <li>pornești Control Hub-ul;</li>
  <li>conectezi laptopul la rețeaua <strong>Program &amp; Manage</strong> a Control Hub-ului;</li>
  <li>opțional verifici în browser pagina hub-ului la <strong>192.168.43.1:8080</strong>;</li>
  <li>deschizi Terminal-ul Android Studio;</li>
  <li>rulezi comanda de conectare ADB;</li>
  <li>după succes, Control Hub-ul ar trebui să apară în device selector.</li>
</ol>

<div data-atlas-embed="code" data-atlas-id="1849"></div>

<blockquote>
<p><strong>Important:</strong> laptopul trebuie să fie pe Wi-Fi-ul Control Hub-ului. Dacă ești doar pe Wi-Fi-ul de acasă / școală, adresa 192.168.43.1 nu reprezintă Control Hub-ul tău.</p>
</blockquote>



<h3>Videoclip de referință: Wireless ADB</h3><p>REV Robotics include acest videoclip în resursele pentru Control Hub. Urmărește legătura dintre rețeaua hub-ului, adresa ADB și dispozitivul ales pentru instalare. Interfața din clip poate fi mai veche; pașii text de aici și documentația FIRST rămân reperul pentru setup-ul curent.</p><div data-atlas-embed="media" data-atlas-id="313" contenteditable="false"></div><p><a href="https://www.youtube.com/watch?v=yFbMWZbwuhQ" target="_blank" rel="noopener noreferrer">Deschide videoclipul pe YouTube</a> · <a href="https://www.revrobotics.com/rev-35-1906/" target="_blank" rel="noopener noreferrer">Resursele oficiale REV</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/managing_control_hub/Managing-a-Control-Hub.html#connecting-to-the-control-hub-using-wireless-adb" target="_blank" rel="noopener noreferrer">Instrucțiunile FIRST pentru Wireless ADB</a>.</p>
<h2>14. „Pair Devices Using Wi-Fi” din Android Studio nu este același flow</h2>

<p>Pentru telefoane și device-uri Android moderne, Android Studio are suport nativ pentru <strong>Pair Devices Using Wi-Fi</strong>. Documentația Google îl descrie pentru device-uri cu Android 11+ folosind Wireless Debugging, QR code sau pairing code.</p>

<p><strong>Control Hub-ul FTC are însă propriul flow documentat de FIRST:</strong> rețeaua Program &amp; Manage + ADB pe portul 5555. Pentru Control Hub nu trebuie să forțezi tutorialul generic de Android 11 dacă metoda FTC de mai sus funcționează.</p>

<blockquote>
<p><strong>De reținut:</strong> „wireless debugging Android modern” și „wireless ADB către Control Hub” folosesc aceeași familie de tooling ADB, dar setup-ul practic nu este identic.</p>
</blockquote>

<h2>15. Plugin-ul ADB Wi-Fi — opțional, dar comod</h2>

<p>Există plugin-uri Android Studio care simplifică ADB over Wi-Fi. Unul dintre cele cunoscute este <strong>ADB Wi-Fi</strong> de Yury Polek.</p>

<p>Instalarea tipică:</p>
<ol>
  <li><strong>File → Settings → Plugins</strong> pe Windows/Linux;</li>
  <li>intri în <strong>Marketplace</strong>;</li>
  <li>cauți <strong>ADB Wi-Fi</strong>;</li>
  <li>instalezi plugin-ul și repornești IDE-ul dacă este cerut;</li>
  <li>deschizi tool window-ul ADB Wi-Fi și folosești acțiunea Connect.</li>
</ol>

<p>Plugin-ul este <strong>third-party</strong>, nu o componentă oficială FIRST. Pentru Control Hub, metoda oficială cu terminalul și <strong>adb connect 192.168.43.1:5555</strong> rămâne foarte bună chiar dacă plugin-ul nu funcționează după un update de Android Studio.</p>



<div data-atlas-embed="media" data-atlas-id="290"></div>

<h2>16. Terminal-ul Android Studio</h2>

<p>Nu trebuie să deschizi separat Command Prompt pentru fiecare comandă. Android Studio are Terminal integrat și pornește de obicei direct în folderul proiectului.</p>

<p>În FTC îl vei folosi frecvent pentru:</p>
<ul>
  <li>Git;</li>
  <li>adb;</li>
  <li>comenzi Gradle;</li>
  <li>script-uri ale proiectului;</li>
  <li>diagnostic rapid.</li>
</ul>

<div data-atlas-embed="media" data-atlas-id="291"></div>

<h2>17. Build tool window — primul loc unde te uiți când nu compilează</h2>

<p>Dacă Run eșuează în etapa de build, deschide <strong>Build</strong> tool window. Nu te opri la „BUILD FAILED”; caută prima eroare relevantă din log.</p>

<p>De multe ori cauzele sunt simple:</p>
<ul>
  <li>lipsește un semicolon;</li>
  <li>numele clasei și fișierului nu se potrivesc;</li>
  <li>un import nu poate fi rezolvat;</li>
  <li>ai o metodă / variabilă inexistentă;</li>
  <li>Gradle sync nu s-a terminat;</li>
  <li>ai folosit o API care nu există în versiunea SDK curentă.</li>
</ul>



<h2>18. Autocomplete și Quick Fix — folosește IDE-ul</h2>

<p>Android Studio nu este doar un Notepad mai fancy. IDE-ul poate:</p>
<ul>
  <li>sugera clase și metode;</li>
  <li>adăuga imports;</li>
  <li>semnala type errors;</li>
  <li>genera methods;</li>
  <li>refactoriza;</li>
  <li>naviga la definiția unei clase / metode;</li>
  <li>arăta documentație și type information.</li>
</ul>

<p>Dacă vezi un simbol roșu, verifică sugestiile de quick fix înainte să începi să copiezi imports random de pe internet.</p>



<h2>19. Workflow FTC sănătos într-o sesiune normală</h2>

<ol>
  <li>deschizi proiectul corect;</li>
  <li>aștepți Gradle sync dacă este necesar;</li>
  <li>te conectezi la Control Hub prin USB sau wireless ADB;</li>
  <li>verifici device selector-ul;</li>
  <li>editezi codul în TeamCode;</li>
  <li>faci Build dacă vrei o verificare rapidă de compilare;</li>
  <li>apeși Run pentru build + deploy;</li>
  <li>verifici Driver Station și OpMode-ul;</li>
  <li>testezi;</li>
  <li>citești telemetry / logs;</li>
  <li>modifici și repeți;</li>
  <li>faci commit când ai o stare bună.</li>
</ol>

<blockquote>
<p><strong>Loop-ul real al programatorului FTC:</strong> edit → build → deploy → test → observe → fix → repeat.</p>
</blockquote>

<h2>20. Greșeli clasice de început</h2>

<ul>
  <li>deschizi TeamCode ca proiect separat în loc de root-ul FTC;</li>
  <li>cauți fișiere în Android view și crezi că au dispărut;</li>
  <li>creezi foldere random unde de fapt voiai packages Java;</li>
  <li>redenumești/muți clase din Windows Explorer și rupi package/imports;</li>
  <li>apeși Run fără niciun device selectat;</li>
  <li>crezi că „Build Successful” înseamnă automat că noul cod a ajuns pe robot;</li>
  <li>încerci wireless ADB fără să fii conectat la Wi-Fi-ul Control Hub-ului;</li>
  <li>confunzi Pair Devices Using Wi-Fi pentru telefoane Android moderne cu flow-ul FTC Control Hub;</li>
  <li>depinde tot workflow-ul de un plugin third-party și nu știi comanda adb de bază;</li>
  <li>ignori Build tool window și cauți eroarea în locul greșit.</li>
</ul>

<h2>21. Surse utile</h2>
<ul>
  <li><a href="https://developer.android.com/studio/projects" target="_blank" rel="noopener noreferrer"><strong>Android Developers — Projects overview</strong></a></li>
  <li><a href="https://developer.android.com/studio/write/create-java-class" target="_blank" rel="noopener noreferrer"><strong>Android Developers — Create a Java class</strong></a></li>
  <li><a href="https://developer.android.com/studio/run/device" target="_blank" rel="noopener noreferrer"><strong>Android Developers — Run apps on a hardware device</strong></a></li>
  <li><a href="https://developer.android.com/tools/adb" target="_blank" rel="noopener noreferrer"><strong>Android Developers — ADB</strong></a></li>
  <li><a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/managing_control_hub/Managing-a-Control-Hub.html" target="_blank" rel="noopener noreferrer"><strong>FTC Docs — Managing a Control Hub</strong></a></li>
  <li><a href="https://github.com/y-polek/ADB-Wi-Fi" target="_blank" rel="noopener noreferrer"><strong>ADB Wi-Fi plugin — project page</strong></a></li>
</ul>

<h3>Manual ilustrat</h3><p><a href="https://ftc-docs-cdn.ftclive.org/booklets/en/android_studios.pdf" target="_blank" rel="noopener noreferrer">Android Studio Manual — PDF FIRST</a> este util ca referință descărcabilă. Verifică ediția și cerințele SDK înainte de instalare; capturile voastre existente arată interfața folosită în acest nod.</p>
<h2>De reținut</h2>
<ul>
  <li>Deschide <strong>root-ul proiectului FTC</strong>, nu doar TeamCode.</li>
  <li><strong>Project tool window</strong> este centrul navigării prin fișiere.</li>
  <li>Pentru cod Java, creează în mod normal <strong>packages</strong> și <strong>Java Classes</strong>.</li>
  <li>Folosește Refactor pentru rename/move când codul este deja referențiat.</li>
  <li><strong>Build</strong> verifică / construiește; <strong>Run</strong> construiește și deploy-ează pe device-ul selectat.</li>
  <li>Control Hub-ul trebuie să apară în <strong>device selector</strong> înainte de deploy.</li>
  <li>Wireless ADB FTC: laptop pe rețeaua hub-ului + <strong>adb connect 192.168.43.1:5555</strong>.</li>
  <li>ADB Wi-Fi plugin este doar o comoditate, nu o condiție pentru programarea FTC.</li>
  <li>La erori, uită-te întâi în <strong>Build</strong> tool window și la starea Gradle sync.</li>
</ul>

<p>După ce interfața și workflow-ul nu mai sunt o problemă, următorul pas poate fi un nod dedicat pentru <strong>Java Basics pentru FTC</strong> sau direct structura <strong>OpMode-urilor și FTC SDK</strong>.</p>

<!-- atlas-team-workflow-git-training -->
<h3>După ce muți sau copiezi fișiere TeamCode din File Explorer</h3>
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
<p><a href="https://ftcprogrammingatlas.com/node/999513">Urmează cursul GitHub în cinci laboratoare.</a></p><p><a href="https://ftcprogrammingatlas.com/node/999586">Inventarul programării și configurația robotului.</a></p>

<section data-cse-module="CSE-08" data-cse-status="documented-core-device-validation-pending">
<h2>CSE-08 — Developer Options, USB debugging și autorizarea ADB</h2>
<p>Într-o depanare, întrebarea „vede laptopul robotul?” ascunde mai multe verificări. Terminalul trebuie să găsească unealta, calculatorul trebuie să detecteze dispozitivul, legătura trebuie să permită comunicația, iar comanda trebuie adresată țintei corecte. Abia apoi investighezi aplicația. Dacă amesteci etapele, poți ajunge să modifici TeamCode pentru o eroare de cale sau să reinstalezi RC pentru o autorizare lipsă.</p>
<p>Acest capitol aprofundează conectarea din lecție, cu accent pe observație și colectarea dovezilor. Nu instalează APK-uri și nu pornește OpMode-uri. <strong>Versiunea Control Hub OS este necunoscută pentru dispozitivul de lucru</strong>; nu se declară un default universal pentru Developer Options sau USB debugging. Capturile meniurilor și verificarea fizică rămân de completat. Pentru interfața locală revino la <a href="https://ftcprogrammingatlas.com/node/999493">CSE-06 și CSE-07</a>.</p>
<h3>1. Ce face fiecare componentă</h3>
<p><a href="https://developer.android.com/tools/adb">Documentația Android ADB</a> descrie trei componente: clientul care primește comanda pe calculator, serverul de pe calculator care gestionează comunicația și daemonul adbd de pe Android. Android Studio folosește acest ecosistem, dar un terminal poate folosi altă copie a executabilului. Identifică unealta efectivă înainte de a concluziona că IDE-ul și terminalul văd aceeași stare.</p>
<p>Separă și numele: Developer Options este o familie de setări Android; USB debugging permite calea de depanare USB; autorizarea aprobă accesul calculatorului când mecanismul o cere; depanarea aplicației investighează procesul RC. Nu sunt patru nume pentru același buton. Un hub poate apărea în listă înainte ca aplicația dorită să fie pregătită.</p>
<h3>2. Platform-Tools: începe cu executabilul</h3>
<p><a href="https://developer.android.com/tools/releases/platform-tools">Android SDK Platform-Tools</a> include ADB și poate fi gestionat prin SDK Manager ori descărcat separat de la Google. Pentru o stație cu Android Studio, identifică mai întâi copia SDK folosită de IDE. Notează calea și rezultatul comenzii de versiune. Nu descărca un executabil aleatoriu de pe un forum doar pentru că are același nume.</p>
<p>Exemplele următoare presupun că ai extras sau identificat folderul Platform-Tools la calea demonstrativă. Înlocuiește calea cu cea reală. Nu copia simboluri de prompt precum „$” sau „&gt;” la începutul comenzii. Exemplele nu sunt rezultate obținute pe un robot.</p>
<p><strong>Windows CMD</strong>, cu folder demonstrativ:</p>
<pre><code>cd /d "C:\Android\platform-tools"
adb.exe version
adb.exe devices -l</code></pre>
<p><strong>Windows PowerShell</strong>, același folder demonstrativ:</p>
<pre><code>Set-Location "C:\Android\platform-tools"
.\adb.exe version
.\adb.exe devices -l</code></pre>
<p><strong>macOS/Linux</strong>: deschide terminalul în folderul real Platform-Tools și folosește:</p>
<pre><code>./adb version
./adb devices -l</code></pre>
<p>Prefixul „./” sau „.\” indică executabilul din directorul curent. Dacă mesajul spune că executabilul nu este găsit, verifică folderul și numele înainte de a atinge hubul. Când alegi ulterior să configurezi PATH, consemnează schimbarea; nu este necesară pentru prima probă cu o cale explicită.</p>
<h3>3. Pregătirea conexiunii USB</h3>
<p>Asigură robotul și oprește operarea mecanismelor. Control Hub trebuie să aibă alimentarea normală și cablul de date către laptop. <a href="https://docs.revrobotics.com/rev-hardware-client/gs/troubleshooting">REV Troubleshooting</a> cere USB-C pentru această conexiune, nu Mini-USB. Nu interpreta aprinderea unui LED ca probă că acel cablu transmite date.</p>
<p>Notează portul laptopului, cablul și orice adaptor intermediar. Începe cu un traseu simplu și un cablu cunoscut funcțional. Dacă introduci un dock sau schimbi adaptorul, ai adăugat o variabilă. Pentru „nu apare nimic” prima investigație trebuie să poată separa alimentarea, detectarea fizică și accesul software.</p>
<p><a href="https://developer.android.com/studio/run/device">Android Run apps on a hardware device</a> descrie și pregătirea calculatorului: pe Windows pot fi necesare drivere ADB potrivite; pe Linux contează permisiunile și regulile de acces. O eroare de permisiune pe calculator nu este echivalentă cu refuzul autorizării pe Android. Nu aplica instrucțiuni pentru un telefon de alt producător fără să verifici produsul și sursa.</p>
<h3>4. Build Number și USB debugging: procedură condiționată</h3>
<p><a href="https://developer.android.com/studio/debug/dev-options">Ghidul Android Developer Options</a> documentează activarea prin apăsarea de șapte ori a Build Number atunci când meniul este ascuns. Locația diferă între produse și versiuni. Aceasta este procedura generică Android, nu dovada că un Control Hub nou necesită acest pas. Dacă debugging-ul funcționează deja, nu comuta setările ca ritual.</p>
<ol><li>Identifică produsul și versiunea, dacă poți, fără să schimbi nimic.</li><li>Observă dacă Developer Options există și dacă starea USB debugging poate fi citită. Notează locația reală, nu una presupusă dintr-un tutorial pentru telefon.</li><li>Dacă accesul necesar lipsește, verifică procedura producătorului și folosește metoda generică numai unde se aplică.</li><li>Înainte de activare, notează starea inițială și motivul. După schimbare verifică legătura; nu modifica simultan alte opțiuni.</li><li>Dacă interfața nu corespunde documentației, păstrează necunoscutul și revino la diagnostic prin metodele suportate.</li></ol>
<p>Un screenshot valid pentru manual trebuie să indice modelul, OS-ul observat și data. Un meniu generic Google nu dovedește disponibilitatea tuturor opțiunilor pe hub. Eticheta pentru capturile acestei etape este <strong>MEDIA REQUIRED / DEVICE VALIDATION PENDING</strong>.</p>
<h3>5. Autorizarea calculatorului</h3>
<p>Android documentează un dialog de acceptare a cheii RSA pentru accesul de depanare USB pe dispozitivele care folosesc mecanismul respectiv. Verifică dacă dialogul apare și aprobă numai calculatorul de service pe care îl identifici. Nu promitem același dialog la fiecare conectare sau pentru orice configurație Control Hub. Dacă nu apare, consemnează rezultatul în loc să inventezi un pas executat.</p>
<p>Într-un atelier, numele laptopului nu este suficient pentru o procedură repetabilă: notează stația, copia ADB și ținta observată. Revocarea autorizărilor poate întrerupe accesul de service și cere reautorizare; nu este primul pas pentru o listă goală. Nu șterge chei și nu reseta sistemul doar pentru a forța apariția unei ferestre.</p>
<h3>6. Citește starea înainte de următoarea comandă</h3>
<table><thead><tr><th>Rezultat</th><th>Interpretare pentru investigație</th><th>Următoarea verificare</th></tr></thead><tbody>
<tr><td>Executabil negăsit</td><td>Comanda nu a ajuns la ADB.</td><td>Calea Platform-Tools și sintaxa shell-ului.</td></tr>
<tr><td>Numai antet, fără ținte</td><td>Nu ai o țintă listată în acea probă.</td><td>Alimentare, cablu de date, USB-C și detectarea pe calculator.</td></tr>
<tr><td>unauthorized</td><td>Accesul cere investigarea autorizării.</td><td>Ecranul local și aprobarea calculatorului, unde sunt aplicabile.</td></tr>
<tr><td>offline</td><td>ADB nu comunică normal cu ținta.</td><td>Transportul și starea dispozitivului; apoi repetă lista.</td></tr>
<tr><td>device</td><td>Transportul ADB este disponibil; nu certifică bootul complet sau RC.</td><td>Identitatea țintei și dovada specifică funcției dorite.</td></tr>
<tr><td>Mai multe rânduri</td><td>Există mai multe transporturi sau dispozitive.</td><td>Selectează explicit identificatorul corect.</td></tr>
</tbody></table>
<p>Folosește lista detaliată și înregistrează identificatorul. În exemplele următoare, <code>SERIAL</code> este un marcaj care trebuie înlocuit cu identificatorul real, fără paranteze unghiulare. În CMD folosești <code>adb.exe</code>, în PowerShell <code>.\adb.exe</code>, iar în folderul Platform-Tools pe macOS/Linux <code>./adb</code>.</p>
<pre><code>adb.exe -s SERIAL get-state</code></pre>
<p>Comanda verifică starea transportului selectat; nu testează motoare, configurația hardware sau pairingul DS. Dacă ai același hub conectat prin USB și rețea, explică în fișă transportul ales. Două rânduri nu înseamnă obligatoriu doi roboți fizici. Nu folosi primul identificator din listă doar fiindcă apare sus.</p>
<h3>7. Wireless ADB specific FTC</h3>
<p><a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/android-studio-using-wireless-adb">REV Wireless ADB</a> documentează configurația Control Hub pentru portul 5555. <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/managing_control_hub/Managing-a-Control-Hub.html">FIRST Managing a Control Hub</a> descrie conectarea din rețeaua hubului. Urmează metoda FTC din secțiunea anterioară a lecției, verificând rețeaua și ținta.</p>
<p>Nu confunda acest flux cu pairingul wireless prin cod sau QR din Android modern. Nu activa servicii de rețea și nu rula comenzi care schimbă transportul doar pentru că apar într-un tutorial de telefon. Pentru depanarea accesului, USB este o cale separată utilă; pentru performanța robotului, succesul unei sesiuni ADB nu măsoară latența comenzilor DS.</p>
<h3>8. Colectarea dovezilor: Logcat și bug report</h3>
<p><a href="https://developer.android.com/tools/logcat">Logcat</a> permite citirea mesajelor Android. Exemplul CMD de mai jos solicită un snapshot din bufferele disponibile și îl salvează pe calculator. Folosește un nume nou pentru fiecare probă: redirecționarea „&gt;” poate suprascrie un fișier existent. Verifică înainte destinația curentă și spațiul disponibil.</p>
<pre><code>adb.exe -s SERIAL logcat -b all -d -v threadtime &gt; cse08-proba01-logcat.txt</code></pre>
<p>Disponibilitatea opțiunilor și accesul la buffere depind de dispozitiv. Dacă primești o eroare, păstrează mesajul și consultă ajutorul țintei, fără să cauți acces root. Snapshotul conține numai ce mai este disponibil; un fișier fără excepție nu demonstrează că nu a existat un crash. Nu goli bufferele înainte de a păstra dovezile.</p>
<p><a href="https://developer.android.com/studio/debug/bug-report">Android Capture and read bug reports</a> descrie raportul extins cu loguri și alte date de diagnostic. Cu o țintă selectată poți solicita:</p>
<pre><code>adb.exe -s SERIAL bugreport</code></pre>
<p>Fără o destinație explicită, documentația indică salvarea locală în directorul curent. Verifică ieșirea uneltei și fișierul rezultat; generarea nu are un timp garantat în acest ghid. Nu solicita raportul în timpul operării robotului. Colecția este diagnostic, nu remediere, și poate include date care nu trebuie publicate integral.</p>
<p>Păstrează originalul privat și o copie redactată pentru documentație. Notează intervalul evenimentului, ceasul dispozitivului, transportul, versiunea uneltei și acțiunile făcute. Un fișier mare fără context poate fi mai greu de folosit decât un extras relevant cu sursa clară. Analiza excepțiilor continuă în <a href="https://ftcprogrammingatlas.com/node/999530">RobotLog &amp; Match Diagnostics</a>.</p>
<h3>9. Opțiuni care schimbă experimentul</h3>
<p>Don't keep activities, limitele proceselor background și așteptarea unui debugger sunt controale de dezvoltare, nu o rețetă de accelerare FTC. Pot schimba ciclul de viață sau pornirea aplicației. Nu modifica parametrii GPU, rețeaua ori securitatea ca să „repari tot”. Un experiment bun are o ipoteză, o singură schimbare și o verificare a efectului.</p>
<p>Repornirea serverului ADB de pe calculator poate afecta și alte sesiuni de dezvoltare. Dacă este justificată de diagnostic, consemnează efectul asupra colegilor și aplicațiilor conectate; nu o confunda cu repornirea Android. Nu oferi ca pas implicit instalarea, dezinstalarea, clear data, root sau flashing pentru o simplă eroare de acces.</p>
<h3>10. Laborator pasiv: localizează etapa defectă</h3>
<p><strong>Intrări:</strong> patru transcrieri fictive, fără conectarea unui robot. A: PowerShell spune că adb nu este recunoscut. B: executabilul rulează, lista conține unauthorized. C: lista arată device, dar RC nu rămâne deschis. D: două ținte sunt listate, iar logul salvat aparține alteia decât robotul investigat.</p>
<ol><li>Indică ultima etapă demonstrată pentru fiecare dosar.</li><li>Scrie o verificare următoare care nu șterge date și nu instalează aplicații.</li><li>Marchează concluzia care ar depăși dovezile disponibile.</li><li>Completează rezultatul așteptat, rezultatul observat sau „neexecutat” și revenirea.</li></ol>
<p><strong>Repere:</strong> A cere rezolvarea căii/sintaxei; B cere investigarea autorizării; C separă accesul ADB de starea RC; D cere selecție și identificare explicită. <strong>Rezultat observat:</strong> laborator neexecutat pe hardware. <strong>Revenire:</strong> nu există setări modificate în analiza pasivă; pentru o probă fizică ulterioară restabilește numai schimbările documentate și verifică funcțiile de service afectate.</p>
<h3>Evaluare, provocare și predare</h3>
<ol><li>De ce „device” nu certifică RC sau un OpMode?</li><li>De ce Build Number și autorizarea calculatorului sunt etape diferite?</li><li>Ce diferență există între o eroare PATH și unauthorized?</li><li>De ce alegi ținta înainte de logcat?</li><li>Ce poate pierde o analiză care începe prin golirea logurilor?</li></ol>
<p><strong>Master challenge:</strong> un coleg afirmă „am reinstalat RC și acum merge ADB”, dar a schimbat și cablul. Scrie două explicații compatibile cu relatarea și probele lipsă care le-ar separa. Nu repeta reinstalarea pentru a crea o demonstrație dacă poți verifica întâi cablul și accesul fără modificarea aplicației.</p>
<p>La predare notează unealta, ținta, starea, metoda de conectare, fișierele produse și ce ai schimbat. „ADB funcționează prin USB; RC și DS neverificate” este un rezultat precis. „Robot reparat” necesită verificări suplimentare de aplicație, hardware și operare. Păstrează versiunea OS ca necunoscută până când ai o sursă reală pentru ea.</p>
<p><strong>Glosar:</strong> client — unealta care trimite cererea; server ADB — componenta de pe calculator; adbd — componenta de pe Android; transport — calea de comunicație; autorizare — aprobarea accesului în mecanismul aplicabil; snapshot — colecție la momentul cererii; bug report — raport extins de diagnostic.</p>
<p><strong>Stare editorială:</strong> CSE-08 RO, 15 decembrie 2026. Procedurile sunt documentate; comenzile nu au fost executate pe un robot în acest audit. Capturile și defaulturile pentru OS-ul efectiv rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. Exemplele sunt neutre și fictive. EN urmează după etapa RO. Urmează CSE-09 — Apps, Storage &amp; Permissions.</p>
</section>$cse$ where project_id='ftc-main' and id=999469;
update public.atlas_translations set value=$cse$<blockquote data-cse-translation-status="CSE-08-pending"><p><strong>Romanian expansion available.</strong> CSE-08 has been added in Romanian; the English text below covers the earlier revision. Device-specific validation remains pending.</p></blockquote>
$cse$||value where project_id='ftc-main' and entity_type='node' and entity_id=999469 and field_name='content' and language='en' and position('CSE-08-pending' in value)=0;
commit;
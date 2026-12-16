begin;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999469) is distinct from '7efe4e98d2e33fa385c6ccb295dbd357' then raise exception 'Source changed'; end if; end $guard$;
update public.atlas_nodes set content=content||$cse$
<section data-cse-module="CSE-21" data-cse-status="documented-adb-usb-station-device-validation-pending">
<h2>CSE-21 — Android Debug Bridge: stația de service și conexiunea USB</h2>
<p>Înainte să investighezi aplicația robotului, trebuie să știi ce unealtă rulează calculatorul și către ce țintă trimite comanda. Un mesaj „comanda nu este recunoscută” și un dispozitiv listat offline sunt probleme în etape diferite. Capitolul dezvoltă partea de stație de service; CSE-08 de mai sus rămâne reperul pentru Developer Options și procedurile condiționate de dispozitiv.</p>
<p><strong>Obiective:</strong> identifici pachetul și executabilul ADB, verifici rezolvarea numelui în shell, pregătești PATH fără să pierzi configurația existentă, alegi transportul USB și documentezi autorizarea. <strong>Limita etapei:</strong> nucleul documentat al temei din roadmap, nu certificarea unui laborator hardware complet. Versiunea Control Hub OS nespecificată rămâne necunoscută.</p>
<h3>1. Cele trei componente și două calculatoare conceptuale</h3>
<p><a href="https://developer.android.com/tools/adb">Android — ADB</a> descrie clientul și serverul care rulează pe calculator, respectiv daemonul adbd de pe Android. Serverul local gestionează comunicația, iar clientul îi trimite cererile. Portul local uzual 5037 al serverului ADB nu este portul consolei HTTP a robotului.</p>
<p>Când spui „am repornit ADB”, precizează componenta. Repornirea serverului de pe laptop nu este reboot Android și nu este restartul aplicației RC. O eroare locală de pornire a serverului se investighează pe stație; nu justifică automat schimbarea codului TeamCode. Pentru bind și proprietatea endpoint-urilor, vezi <a href="https://ftcprogrammingatlas.com/node/999530">CSE-19</a>.</p>
<h3>2. Instalarea și proveniența pachetului</h3>
<p><a href="https://developer.android.com/tools/releases/platform-tools">SDK Platform-Tools</a> este pachetul care include ADB. Google recomandă gestionarea prin SDK Manager pentru dezvoltarea Android și oferă arhive separate pentru Windows, macOS și Linux. Pe o stație cu Android Studio, identifică mai întâi SDK-ul folosit de IDE și componenta Android SDK Platform-Tools, înainte să adaugi o copie nouă.</p>
<ol><li>Alege sursa oficială și pachetul sistemului de operare al stației.</li><li>Instalează componenta prin managerul SDK sau extrage arhiva completă într-un director cunoscut.</li><li>Identifică executabilul din platform-tools; nu muta izolat adb.exe din pachet.</li><li>Rulează versiunea prin calea explicită și consemnează rezultatul.</li></ol>
<p>Pagina Google include revizii și canale de distribuție. Apariția unui build Canary în listă nu îl transformă în build stabil testat pe robot. Notează versiunea observată pe stație, nu numărul pe care l-ai văzut primul în release notes. Pachetul Platform-Tools nu este aceeași componentă cu Android SDK Build-Tools, platforma Android sau firmware-ul hub-ului.</p>
<p><a href="https://developer.android.com/tools">Android — Command-line tools</a> organizează uneltele pe pachete SDK. Folosește această hartă când alt coleg spune doar „am instalat SDK-ul”: pentru ADB, întrebarea concretă este dacă există componenta Platform-Tools și unde este copia folosită.</p>
<h3>3. Mai întâi cale explicită, apoi nume scurt</h3>
<p>Căile următoare sunt demonstrative și trebuie înlocuite. Nu includ prompturi care să fie copiate. Spațiul din numele folderului este intenționat: el arată de ce calea executabilului trebuie păstrată ca un singur argument.</p>
<p><strong>CMD:</strong></p>
<pre><code class="language-batch">"C:\FTC Tools\platform-tools\adb.exe" version
"C:\FTC Tools\platform-tools\adb.exe" devices -l
</code></pre>
<p><strong>PowerShell:</strong></p>
<pre><code class="language-powershell">$AdbPath = "C:\FTC Tools\platform-tools\adb.exe"
&amp; $AdbPath version
&amp; $AdbPath devices -l
</code></pre>
<p><a href="https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_operators">Microsoft — about_Operators</a> explică operatorul de apel <code>&amp;</code>. În PowerShell, o cale între ghilimele este un șir; operatorul o invocă. Argumentele precum version se scriu separat, nu în interiorul șirului cu numele executabilului. Nu este necesar Invoke-Expression pentru acest exemplu.</p>
<p>În macOS/Linux folosești executabilul pachetului potrivit, de exemplu <code>./adb version</code> din directorul lui. Schimbarea shell-ului nu schimbă scopul comenzii ADB, dar schimbă regulile prin care ajungi la executabil.</p>
<h3>4. Directorul curent și diferențele dintre shell-uri</h3>
<p><a href="https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_command_precedence">Microsoft — Command Precedence</a> documentează folosirea unei căi explicite sau a prefixului <code>.\</code> pentru executabilul din directorul curent în PowerShell. Când numele nu include o cale, pot interveni aliasuri, funcții și cmdlet-uri înaintea executabilelor.</p>
<p>CMD are alte reguli. <a href="https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/cd">Comanda cd</a> documentează parametrul /d pentru schimbarea unității și directorului. Dacă ai fost pe alt disc, simpla presupunere că te afli în folderul dorit poate strica prima verificare. Citește locația reală înainte să concluzionezi că pachetul lipsește.</p>
<p>Nu copia în terminal șiruri precum PS&gt; sau C:\&gt; dintr-o captură. Ele pot descrie promptul, nu instrucțiunea. Pentru o eroare de sintaxă, păstrează comanda exactă și numele shell-ului; fotografia unei ferestre fără textul introdus poate omite chiar diferența relevantă.</p>
<h3>5. PATH: rezolvarea numelui, fără reinstalare</h3>
<p>PATH este lista de directoare folosite la căutarea executabilelor. Intrarea pentru ADB este directorul platform-tools, nu calea terminată în adb.exe. <a href="https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/path">Microsoft — path</a> explică ordinea căutării CMD și păstrarea intrărilor existente. O cale explicită ocolește această căutare pentru executabilul ales.</p>
<p>Pentru o configurare persistentă, consemnează lista inițială, adaugă directorul confirmat în variabilele de mediu ale utilizatorului și verifică într-un terminal nou. Păstrează celelalte intrări; nu înlocui întreaga listă cu folderul Android. Nu este necesar să modifici PATH global pentru prima probă.</p>
<p>Exemplu opțional, numai pentru sesiunea CMD curentă, cu revenire la valoarea salvată în aceeași sesiune:</p>
<pre><code class="language-batch">set "FTC_ADB_OLD_PATH=%PATH%"
set "PATH=C:\FTC Tools\platform-tools;%PATH%"
where.exe adb.exe
adb.exe version
set "PATH=%FTC_ADB_OLD_PATH%"
set "FTC_ADB_OLD_PATH="
</code></pre>
<p>Exemplul presupune că directorul există și că numele variabilei temporare nu este deja folosit. Nu modifică registrul. Dacă închizi terminalul, variabila temporară nu este un backup persistent. Pentru un diagnostic care cere o anumită copie, folosește în continuare calea explicită și verifică rezultatul.</p>
<h3>6. Mai multe copii ADB și Android Studio</h3>
<p><a href="https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/where">where.exe</a> caută în directorul curent și în PATH. În PowerShell, <code>Get-Command adb -All</code> ajută la observarea comenzilor vizibile, iar numele complet where.exe evită aliasul where pentru Where-Object. Compară rezultatul cu SDK-ul configurat în IDE.</p>
<p>Nu presupune că terminalul integrat folosește automat copia dorită numai fiindcă se află în Android Studio. El rulează un shell, cu mediul său. Două căi găsite nu dovedesc singure două servere active; sunt două executabile disponibile. Notează separat calea clientului, versiunea și starea observată a serverului.</p>
<p>O problemă de compatibilitate între copii nu se rezolvă prin ștergerea tuturor SDK-urilor. Alege copia documentată, salvează dovada și repetă verificarea. Dacă IDE-ul și terminalul raportează diferit, prima sarcină este să demonstrezi ce copie folosește fiecare.</p>
<h3>7. Conexiunea USB și autorizarea</h3>
<p><a href="https://developer.android.com/studio/run/device">Android — Run apps on a hardware device</a> separă pregătirea dispozitivului de detectarea pe calculator: USB debugging unde se aplică, driver Windows unde este necesar și permisiuni/configurare pe Linux. Aceste etape nu sunt înlocuite de PATH. Un executabil găsit corect poate avea în continuare zero ținte.</p>
<p>Pentru Control Hub, ghidul <a href="https://docs.revrobotics.com/duo-control/menu/control-hub-gs/connect-to-the-control-hub-robot-control-console">REV — Connect to the Robot Controller Console</a> arată alimentare normală și legătura USB-C către calculator. Inventariază cablul de date, portul și adaptoarele. Mini-USB-ul de service al I/O nu este traseul USB-C Android din această procedură.</p>
<p><a href="https://developer.android.com/studio/debug/dev-options">Developer Options</a> este ghidul generic pentru setările Android. În CSE-08 sunt deja explicate variația meniurilor și autorizarea condiționată. Nu declarăm USB debugging dezactivat din fabrică și nu cerem reactivarea lui dacă accesul funcționează. Unde apare dialogul RSA, aprobă numai stația identificată; absența dialogului nu este un pas pe care să îl bifezi imaginar.</p>
<h3>8. Catalogul minim: comandă, rezultat, limită</h3>
<p><a href="https://android.googlesource.com/platform/packages/modules/adb/+/refs/heads/main/docs/user/adb.1.md">Manualul ADB din AOSP</a> descrie version, devices, selecția serialului și get-state. În tabel, adb este numele deja rezolvat; înlocuiește-l cu forma potrivită shell-ului și căii tale. SERIAL este marcaj de înlocuit cu identificatorul citit, fără paranteze unghiulare.</p>
<table><thead><tr><th>Comandă</th><th>Ce observi</th><th>Ce nu demonstrează</th></tr></thead><tbody>
<tr><td>adb version</td><td>Versiunea clientului invocat</td><td>Versiunea Android sau APK-ul instalat</td></tr>
<tr><td>adb help</td><td>Comenzile și opțiunile clientului</td><td>Suportul tuturor funcțiilor pe orice dispozitiv</td></tr>
<tr><td>adb devices -l</td><td>Transporturile listate și descrierile lor</td><td>Numărul sigur de roboți fizici</td></tr>
<tr><td>adb -s SERIAL get-state</td><td>Starea transportului selectat</td><td>Funcționarea RC, DS sau a mecanismelor</td></tr>
</tbody></table>
<p>Android documentează că starea device nu garantează finalizarea bootului; offline cere investigarea comunicației. O listă fără ținte se interpretează în contextul acelei probe. Dacă există mai multe transporturi, alege explicit ținta și verifică identitatea înainte de comenzile următoare.</p>
<h3>9. Recuperarea serverului local</h3>
<p>Manualul ADB oferă start-server și kill-server. Acestea privesc serverul de pe calculatorul de dezvoltare, în configurația locală uzuală. Oprirea lui poate afecta și sesiunile altor clienți de pe aceeași stație. Nu folosi secvența la începutul fiecărei comenzi ca ritual și nu o numi reboot al robotului.</p>
<p>Dacă serverul nu răspunde, păstrează mesajul, calea și versiunea, apoi documentează motivul repornirii. Repetă lista după recuperare și selectează din nou ținta necesară. Nu schimba simultan cablul, driverul și executabilul dacă vrei să afli ce a rezolvat problema.</p>
<h3>Laborator pasiv — identifică etapa</h3>
<ol><li><strong>Cale explicită funcțională, nume scurt negăsit:</strong> investighează rezolvarea numelui și PATH, nu APK-ul.</li><li><strong>version răspunde, devices nu listează ținte:</strong> verifică traseul USB și pregătirea calculatorului/dispozitivului.</li><li><strong>Țintă unauthorized:</strong> investighează autorizarea aplicabilă, fără ștergeri sau reseturi automate.</li><li><strong>Două transporturi, comanda este ambiguă:</strong> identifică ținta și folosește selecția explicită.</li></ol>
<p><strong>Rezultat așteptat:</strong> pentru fiecare caz, scrii observația, verificarea și limita concluziei. <strong>Execuție în această etapă:</strong> exemple documentate; nu s-au rulat comenzi ADB, CMD sau PowerShell pe dispozitive. <strong>Revenire:</strong> exercițiul pasiv nu modifică sisteme; exemplul temporar PATH include restaurarea valorii salvate.</p>
<h3>Evaluare și predare</h3>
<p>Predă altui coleg o fișă cu sistemul stației, shell-ul, calea ADB, versiunea observată, metoda USB, identificatorul țintei și rezultatul exact. Nu publica parole sau chei. Explică de ce un executabil disponibil, un transport autorizat și o aplicație funcțională sunt trei verificări diferite. Provocarea finală este reproducerea accesului fără ghicirea unui director sau alegerea primei ținte din listă.</p>
<p><strong>Stare editorială:</strong> CSE-21 RO, 16 decembrie 2026. Proceduri documentate pentru stația ADB; validarea pe CMD/PowerShell, autorizarea, detectarea USB și capturile proprii rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. Nu sunt revendicate instalări, modificări de PATH sau conexiuni executate. EN după RO. Urmează CSE-22 — Logcat &amp; Stack Trace Analysis.</p>
</section>
$cse$ where project_id='ftc-main' and id=999469;
update public.atlas_translations set value=$cse$<blockquote data-cse-translation-status="CSE-21-pending"><p><strong>Romanian expansion available.</strong> CSE-21 ADB workstation setup, shell command resolution and USB workflow documentation have been added in Romanian. The earlier English revision below does not include this expansion; platform and device validation remain pending.</p></blockquote>
$cse$||value where project_id='ftc-main' and entity_type='node' and entity_id=999469 and field_name='content' and language='en' and position('CSE-21-pending' in value)=0;
commit;

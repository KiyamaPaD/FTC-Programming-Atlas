-- Expand all Universal lessons in the public Atlas and its InfotronX mirror.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

do $apply$
declare
  item record;
  global_body text;
  team_body text;
  team_section text;
begin
  for item in
    select * from (values
    (999030::bigint, 4::bigint, '80e91cefa09df1b5b23a19c04e318fa6', '00f92b45b9977085135a73fcc660d4ef', $atlas_html$<h2>Cum folosim Atlasul de aici înainte?</h2>$atlas_html$, $atlas_html$<h2>Primul sezon FTC în România, de la idee la echipă</h2>
<p>Dacă ești elev, caută întâi liceul și echipele din apropiere pe <a href="https://www.natie.ro/teams/">harta Nație Prin Educație</a>. Poți cere o vizită la atelier sau poți aduna un grup pentru o echipă nouă. Dacă reprezinți un liceu, acordă de la început un spațiu cu acces supravegheat, un responsabil adult, ore de lucru realiste și un circuit pentru achiziții și deplasări. Prezintă direcțiunii și ce învață elevii, cine răspunde de atelier și ce se întâmplă cu inventarul între generații.</p>
<h3>Înscrierea are trei confirmări distincte</h3>
<ol>
<li><strong>Eligibilitatea locală.</strong> Ghidul pentru România descrie echipe cu 5–15 liceeni între 13 și 18 ani, afiliate unei instituții de învățământ din România, de obicei un liceu. Recomandarea este de doi sau trei mentori, dintre care cel puțin unul profesor. Pentru o echipă cu elevi din mai multe licee, confirmă cu Nație instituția de afiliere și eligibilitatea componenței. Citește regulamentul local al sezonului înainte de a definitiva lista.</li>
<li><strong>Înscrierea în program.</strong> Începe pe portalul Nație cu formularul echipei din contul de organizare. Ghidul indică fereastra obișnuită 1 iulie–1 octombrie și confirmarea începând cu 1 octombrie. Folosește anunțul sezonului pentru termenele exacte. Dacă pornești după termen, contactează organizatorul pentru opțiunile din sezonul curent și pregătește în paralel un plan de rookie pentru următorul sezon. Ghidul FIRST cere doi lead coaches adulți. Întreabă partenerul local cum se corelează contactele, numărul echipei, înregistrarea FIRST Dashboard și documentele de sezon. Pentru alte țări, pornește de la partenerul de program al regiunii respective.</li>
<li><strong>Înscrierea la eveniment.</strong> După acceptarea echipei, confirmă separat evenimentul, termenul, lista participanților, transportul și documentele cerute. La check-in, responsabilul de logistică trebuie să poată arăta confirmarea evenimentului și documentele solicitate. Păstrează formularele cu acces limitat.</li>
</ol>
<p><strong>Bugetul de pornire.</strong> Pune separat piesele reutilizabile, consumabilele, materialele de test, transportul și costurile de eveniment. Notează cine poate aproba cheltuieli și cine păstrează inventarul. Ghidul Nație descrie și granturi limitate pentru echipe aflate în primul an, inclusiv condiția legată de prima echipă din liceu. Verifică apelul curent și fă un buget viabil înainte de a conta pe grant.</p>
<p><a href="https://www.natie.ro/resources/get-started/">Nație · ghid de înscriere</a> · <a href="https://natie.ro/resources/season-materials/">Nație · materiale și reguli locale</a> · <a href="https://help.firstinspires.org/s/article/How-can-I-start-a-new-team?language=en_US">FIRST · înființarea unei echipe</a> · <a href="https://www.natie.ro/about/contact-us/">Nație · contact</a></p>

<h3>Cum împarți responsabilitățile și cum urmărești munca</h3>
<p>Într-o echipă mică, același elev poate avea mai multe responsabilități. Desemnați câte un titular și o rezervă pentru integrarea robotului, reglarea sistemului de control, logistică, documentație și comunicare. Elevii iau și argumentează deciziile tehnice. Mentorii instruiesc, supraveghează activitățile și ajută echipa să rezolve blocajele. La recrutare, oferiți o sarcină de probă și un coleg de referință, apoi rotiți începătorii prin atelier, documentație și testare.</p>
<table><thead><tr><th>Instrument</th><th>Ce țineți acolo</th><th>Exemplu</th></tr></thead><tbody>
<tr><td>WhatsApp</td><td>Logistică rapidă. Grupul echipei și grupul pentru părinți au scopuri distincte.</td><td>Ora întâlnirii, plecarea spre eveniment, schimbări de sală.</td></tr>
<tr><td>Discord</td><td>Discuții cu istoric. Separați anunțurile, mecanica, programarea, testarea și întrebările membrilor noi.</td><td>În discuția despre un test, puneți link către sarcină, filmare și log.</td></tr>
<tr><td>Trello, GitHub Projects sau aplicație internă</td><td>O singură listă de sarcini: de făcut, în lucru, la verificare, gata. O aplicație proprie merită adoptată dacă echipa poate întreține accesul, backupurile și exportul datelor.</td><td>„Prinderea bateriei”, titular Ana, termen joi, criteriu: inspecție internă și probă de montare cu robotul oprit.</td></tr>
<tr><td>Dosar comun și Git</td><td>Dosarul echipei ține programul, bugetul, portofoliul și dovezile de test. Versiunile CAD, codul și fișierele livrabile au linkuri și proprietari clari.</td><td>Din nota unui test găsești modelul CAD, revizia de firmware și măsurătorile folosite.</td></tr>
<tr><td>Instagram și TikTok</td><td>Comunicare publică. Planificați recrutări, progres, outreach și mulțumiri pentru parteneri.</td><td>Un clip scurt arată o problemă, experimentul echipei și rezultatul măsurat.</td></tr>
</tbody></table>
<p>La întâlnirea săptămânală, fiecare responsabil răspunde cu o dovadă: ce am terminat, ce ne blochează, ce verificăm până data viitoare? Dacă pe Discord ați decis mutarea senzorului, treceți în sarcină cauza, cine schimbă suportul în CAD, cine testează citirile și criteriul de acceptare. Verificați în același loc ce s-a schimbat înainte de asamblare.</p>
<p>Pentru conturile publice, conveniți cu instituția cine deține adresa de recuperare, cine are drepturi de publicare și cine predă accesul la final de sezon. Folosiți autentificare în doi pași, roluri individuale unde există și aprobarea instituției pentru imagini cu elevi. Cereți acordurile aplicabile înainte de publicare. Adresele private, documentele, conversațiile interne și itinerariile detaliate se păstrează în spații cu acces controlat.</p>
<p>Aplicați aceleași reguli de comportament în atelier, la concurs și online. Folosiți canale vizibile pentru comunicarea adult–elev, evitați conversațiile private unu-la-unu și aplicați ghidul Youth Protection la întâlnirile online. Când apare hărțuire sau o problemă de siguranță, sprijiniți persoana afectată și implicați un adult de încredere, instituția sau canalul oficial FIRST, după caz. Pentru o greșeală obișnuită de lucru, discutați faptele și modificați procesul: „Am pierdut măsurătoarea fiindcă nu exista un formular comun. La următorul test, o persoană notează rezultatul înainte să resetăm robotul.”</p>
<p><a href="https://www.firstinspires.org/hubfs/web/about/policy/FIRST-YPP-ProgramGuide.pdf">FIRST · Youth Protection Program Guide</a> · <a href="https://natie.ro/api/files/public/10">Nație · model de organizare</a> · <a href="https://ftc-resources.firstinspires.org/ftc/team">FIRST · resurse pentru echipe</a></p>

<h3>De ce merită să te uiți la sezoanele trecute</h3>
<p>Compară sarcina de joc cu problema de inginerie pe care a produs-o. Deschide arhiva sezonului pentru animație, manual și clarificări, apoi caută în FTC Events un meci, o echipă sau un rezultat din acel an. Din fiecare sezon ia un principiu de proiectare și verifică regulile lui BIOBUZZ înainte să refolosești mecanismul.</p>
<table><thead><tr><th>Sezon</th><th>Provocare de joc</th><th>Ce merită studiat</th></tr></thead><tbody>
<tr><td>2021–2022 · FREIGHT FRENZY</td><td>Transportul încărcăturii și depunerea la niveluri diferite.</td><td>Cum se schimbă stabilitatea când sarcina urcă sau iese în consolă.</td></tr>
<tr><td>2022–2023 · POWERPLAY</td><td>Conuri depuse pe junctions la mai multe înălțimi.</td><td>Rigiditatea unui lift și câte corecții cere driverului alinierea.</td></tr>
<tr><td>2023–2024 · CENTERSTAGE</td><td>Pixeli așezați pe backdrop și formații de punctaj.</td><td>Controlul poziției și al orientării piesei pe tot traseul prin mecanism.</td></tr>
<tr><td>2024–2025 · INTO THE DEEP</td><td>Samples și specimens, cu sarcini de depunere și prindere distincte.</td><td>Cât costă o funcție nouă în timp de ciclu și mecanică suplimentară.</td></tr>
<tr><td>2025–2026 · DECODE</td><td>Artifacts, scor în GOAL și potrivirea MOTIF-ului.</td><td>Când merită să prioritizezi ordinea pieselor față de ritmul de colectare.</td></tr>
<tr><td>2026–2027 · BIOBUZZ</td><td>POLLEN, NECTAR și interacțiuni cu HIVE și FLOWERS.</td><td>Cum schimbi rolul celor doi roboți când se schimbă opțiunile de punctare pe parcursul meciului.</td></tr>
</tbody></table>
<p><strong>Traseul în Atlas.</strong> Citește <a href="/node/999584">Competition Manual</a>, apoi <a href="/node/999585">Robotul FTC</a> și <a href="/node/999586">FTC Control System</a>. Urmărește <a href="/node/999587">un meci</a>, pregătește <a href="/node/999588">primul eveniment</a> și citește <a href="/node/999589">jocul BIOBUZZ</a> împreună cu manualul sezonului.</p>
<p><a href="https://ftc-resources.firstinspires.org/ftc/archive">FIRST · arhiva tuturor sezoanelor</a> · <a href="https://ftc-events.firstinspires.org/seasons">FTC Events · rezultate pe sezoane</a></p>$atlas_html$),
    (999584::bigint, 5::bigint, 'dae02c9de597564bd94cc097a8d9719f', '58d8229e15f148b8bef639ebee734cd3', $atlas_html$<h2>Nu încerca să memorezi tot manualul</h2>$atlas_html$, $atlas_html$<h2>Dosarul oficial al sezonului 2026–2027</h2>
<p>La 5 decembrie 2026, manualul integral BIOBUZZ este la <strong>TU12, publicat pe 3 decembrie</strong>. PDF-ul integral și HTML-ul au aceeași ediție. Fiecare secțiune are și propria revizie: de exemplu, §10 Game Details apare la TU10, §11 Game Rules la TU12 și §12 Robot Construction Rules la TU08. Secțiunile își schimbă numărul de ediție atunci când sunt revizuite. Exemplele DECODE de mai jos provin din arhiva acelui sezon.</p>
<table><thead><tr><th>Dacă ai nevoie de…</th><th>Deschide…</th><th>Ce notezi în documentația echipei</th></tr></thead><tbody>
<tr><td>Ce piesă punctează, când și în ce condiții</td><td>Manualul, §8–11, plus Glossary</td><td>Condiția exactă, faza, imaginea de referință și excepția relevantă.</td></tr>
<tr><td>Legalitatea robotului și inspectarea lui</td><td>§3, §12 și checklistul de inspecție</td><td>Regula, măsurătoarea ori codul componentei și dovada verificării.</td></tr>
<tr><td>O clarificare sau diferența dintre două ediții</td><td>Team Q&amp;A, manualul curent și Combined Team Update</td><td>ID-ul răspunsului, ediția și efectul asupra unei sarcini a echipei. Dacă o întrebare rămâne deschisă, urmați instrucțiunile oficiale pentru trimiterea ei.</td></tr>
<tr><td>Cotele și montajul terenului</td><td>Playing Field Resources, diagramele din §9, ghidul de asamblare și Field Mitigation Guide</td><td>Punctul de referință, unitatea, toleranța și revizia folosită pentru modelul CAD.</td></tr>
<tr><td>Jurizare, premii sau calificare</td><td>§6, §4, §13–15 și pagina evenimentului</td><td>Ce tip de eveniment este, ce documente se depun și câte locuri sunt alocate.</td></tr>
<tr><td>Afiliere, calendar și documente locale</td><td>Nație Prin Educație sau partenerul local</td><td>Regulamentul local, termenul, documentul cerut și confirmarea organizatorului.</td></tr>
</tbody></table>
<p><strong>Exercițiu de revizie.</strong> Echipa a folosit o cotă de teren preluată la kickoff. După TU01, identifică figura 9-10 și compar-o cu modelul echipei. Actualizează desenul și fixture-ul de test împreună. Într-un registru minim scrie data, TU, regula sau figura, ce proiecte atinge, titularul și dovada după verificare. Folosește aceeași metodă la orice schimbare de regulă, inclusiv când rezultatul este „fără impact la noi”.</p>
<p><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · manual, Q&amp;A și resurse de sezon</a> · <a href="https://ftc-resources.firstinspires.org/ftc/game/tu-combined">FIRST · registrul combinat</a> · <a href="/node/999589">Atlas · cronologia TU00–TU12 în BIOBUZZ</a></p>$atlas_html$),
    (999585::bigint, 6::bigint, '52dde07aa004f38a60c8c9ee1a44ec0b', '1b6830dd212e75b506bf3be5d7776d91', $atlas_html$<h2>14. Inspection mindset</h2>$atlas_html$, $atlas_html$<h2>De la o formulă din Atlas la o decizie mecanică</h2>
<p>Începe cu o funcție măsurabilă: robotul ridică o sarcină de 1,2 kg pe o cursă verticală de 0,40 m, fără să se încline sau să depășească limitele de curent stabilite în test. Definește ce înseamnă o încercare reușită și verifică separat viteza, precizia, rigiditatea și timpul de reparație. Când mecanica schimbă raportul de transmisie, comanda și interpretarea encoderului trebuie revizuite împreună.</p>
<table><thead><tr><th>Concept reutilizat</th><th>Întrebarea mecanică</th><th>Verificare pe banc</th></tr></thead><tbody>
<tr><td>Vectori și geometrie</td><td>Unde cade proiecția centrului de masă față de poligonul de sprijin al roților?</td><td>Compară configurația strânsă cu brațul extins. Apropierea proiecției de o muchie reduce marja statică. Accelerația și terenul pot schimba situația în mișcare.</td></tr>
<tr><td>Cuplu și brațul forței</td><td>Ce cuplu produce sarcina în articulație?</td><td>Cu brațul orizontal și masa la 0,25 m, doar sarcina are aproximativ 1,2 × 9,81 × 0,25 = 2,94 N·m. Adaugă contribuția brațului, frecarea și accelerația înainte de alegerea transmisiei.</td></tr>
<tr><td>Energie și putere</td><td>Cât lucru mecanic cere ridicarea?</td><td>1,2 × 9,81 × 0,40 ≈ 4,71 J pentru sarcină. În 0,8 s, puterea mecanică medie utilă este aproximativ 5,89 W. Puterea electrică necesară depinde și de pierderi.</td></tr>
<tr><td>Statistica măsurătorilor</td><td>Se descurcă mecanismul repetat sau doar în demonstrație?</td><td>Notează reușite, timp de ciclu, coliziuni și condițiile de test. Compară aceeași serie cu sarcină și cu baterii în condiții cunoscute.</td></tr>
</tbody></table>
<p>Folosește acest traseu pentru orice mecanism: desen cu dimensiuni, model simplu, probă la energie redusă cu supraveghere, măsurători, decizie și retestare. Pentru revizuire, pune alături schița CAD, lista de piese, versiunea programului și rezultatul testului. Un coleg trebuie să poată remonta mecanismul și să refacă verificarea.</p>
<p><a href="/node/999592">Matematica pentru control FTC</a> · <a href="/node/999521">Inerție și energie de rotație</a> · <a href="/node/999586">Cum pregătești controlul robotului pentru primul test</a></p>$atlas_html$),
    (999586::bigint, 7::bigint, 'ef7a176d5458336004d3c94988634ddd', 'c85a05b4c511c5e0892c9aee4362d910', $atlas_html$<h2>20. Greșeli comune</h2>$atlas_html$, $atlas_html$<h2>Predarea robotului de la atelier la driver</h2>
<p>Faceți o fișă de pornire pe care o poate urma și un membru nou. Scrieți numele profilului activ, reviziile RC și DS, versiunea programului, porturile motorului și encoderului, sensul fizic și condiția de oprire. Pentru fiecare senzor, adăugați unitatea, un interval observat și ce semnal ar indica un cablu desprins sau o citire veche.</p>
<ol>
<li><strong>Cu robotul oprit:</strong> inspectați fixarea bateriei și a comutatorului, traseele cablurilor, zonele de strivire și piesele mobile. Un coleg pregătește zona și păstrează acces la oprire.</li>
<li><strong>După pornire:</strong> verificați perechea DS–RC, configurația activă și telemetria de repaus. Comparați valorile cu o stare fizică pe care o cunoașteți, de exemplu limit switch liber și apoi apăsat.</li>
<li><strong>Prima mișcare:</strong> pe un suport adecvat și cu supraveghere, probați un subsistem odată la comandă mică. Notați comanda și rezultatul fizic. Repetați după orice inversare de motoare, schimbare a transmisiei sau modificare de cablaj.</li>
<li><strong>Predare:</strong> driverul confirmă că știe să pornească și să oprească OpMode-ul, recunoaște indicațiile de eroare și poate numi versiunea testată. Păstrați ultima configurație și versiunea de cod care au trecut testul.</li>
</ol>
<p><strong>Exercițiu.</strong> Motorul se rotește, dar encoderul rămâne constant. Desenează portul de putere și cel de encoder ca două trasee. Cu robotul în stare sigură verifică portul și numele citit în software, conectorul și unitățile, apoi confirmă la viteză redusă că valoarea răspunde mișcării axului. Abia după aceea reiei calibrarea controllerului.</p>
<p><a href="https://ftc-docs.firstinspires.org/">FTC Docs · configurare și operare</a> · <a href="https://ftc-resources.firstinspires.org/ftc/team">FIRST · inspecție și depanare</a> · <a href="/node/999585">Atlas · arhitectura robotului</a></p>$atlas_html$),
    (999587::bigint, 8::bigint, '82591ebaa307e8c1e44bfac83207176f', '71571d01f6a4da60639b97fc73c4f77b', $atlas_html$<h2>20. Modelul mental final</h2>$atlas_html$, $atlas_html$<h2>Coordonarea alianței pe durata unui meci</h2>
<p>Înainte să intrați pe teren, cei doi parteneri își spun pe scurt poziția de start, traseul autonom, ce piesă sau zonă va folosi fiecare și cine cedează dacă traseele se intersectează. Pregătiți un plan de rezervă dacă robotul partener nu poate executa programul obișnuit. La BIOBUZZ, verificați atât rolurile la începutul TELEOP, cât și schimbarea de plan din ultima minută.</p>
<table><thead><tr><th>Moment</th><th>Ce comunicați</th><th>Exemplu</th></tr></thead><tbody>
<tr><td>În queue</td><td>Un acord care poate fi repetat în câteva secunde.</td><td>„Noi pornim din poziția stabilită și rămânem în culoarul acesta. Dacă nu ai traseu compatibil, trecem pe varianta scurtă.”</td></tr>
<tr><td>În meci</td><td>Mesaje scurte despre starea robotului, spațiu și următoarea acțiune.</td><td>„Cedez intrarea” sau „Trecem la planul de rezervă”. Urmați semnalele oficiale ale terenului.</td></tr>
<tr><td>După meci</td><td>Fapte, o ipoteză și o verificare.</td><td>„A fost o oprire după al doilea ciclu. Verificăm logul înainte să schimbăm configurația. Pentru următorul meci păstrăm traseul scurt.”</td></tr>
</tbody></table>
<p>Dacă apare o întrebare de arbitraj, merge membrul autorizat conform procedurii din manualul sezonului. Pregătiți numărul meciului, faza, ce se observă și regula întrebată. Cereți clarificarea criteriului. Păstrați discuția tehnică și respectuoasă, inclusiv când decizia rămâne aceeași. Pentru o situație de siguranță anunțați imediat personalul de teren.</p>
<p><strong>Exercițiu de scouting.</strong> La trei meciuri publice, notează poziția de start, acțiuni reușite din total, durata unui ciclu și o situație în care alianța a schimbat planul. Compară datele pe aceleași criterii și păstrează contextul fiecărui meci. Din trei observații poți formula o ipoteză de strategie, cu incertitudinea la vedere.</p>
<p><a href="https://ftc-events.firstinspires.org/">FTC Events · program și scoruri</a> · <a href="/node/999589">Atlas · regulile și fazele BIOBUZZ</a></p>$atlas_html$),
    (999588::bigint, 9::bigint, '91f01454c16bb736643969fd2fb9a458', 'd998ec7951e50990cd7461a58ff5585c', $atlas_html$<h2>2. Înainte de eveniment</h2>$atlas_html$, $atlas_html$<h2>Planifică primul eveniment din România, de la confirmare până la retrospectivă</h2>
<p>Pornește de la calendarul Nație și de la confirmarea primită de echipă. Pentru fiecare eveniment notează tipul local, tipul oficial FIRST, ora și locul de check-in, documentele, depunerea portofoliului dacă se aplică și condițiile de avansare. Întreabă organizatorul dacă un nume asemănător acoperă alt tip de eveniment decât te aștepți. Calculele DECODE din lecție rămân exemple de arhivă.</p>
<table><thead><tr><th>Când</th><th>Cine răspunde</th><th>Dovadă că a terminat</th></tr></thead><tbody>
<tr><td>După confirmarea locului</td><td>Mentorul și responsabilul de logistică</td><td>Calendar comun cu program, listă, documente și transport. Contactele personale și formularele stau în zona cu acces limitat.</td></tr>
<tr><td>Cu o săptămână înainte</td><td>Elevii din mecanică, control și driving</td><td>Simulare de inspecție pe checklistul oficial. Un meci de antrenament cu queue, start, oprire, reset și schimb de baterie.</td></tr>
<tr><td>Cu o zi înainte</td><td>Responsabilii de pit și de jurizare</td><td>Inventar pe cutii, robot pregătit în configurația verificată, ultima versiune de cod testată și portofoliu conform cerințelor evenimentului.</td></tr>
<tr><td>În ziua concursului</td><td>Coordonatorul de program și un înlocuitor</td><td>Plan vizibil pentru inspecție, judging, queue și pauze. Actualizează programul când organizatorul transmite o schimbare.</td></tr>
<tr><td>După eveniment</td><td>Echipa</td><td>Trei observații cu dovezi, o problemă prioritară, autorul testului următor și data până la care verifică rezultatul.</td></tr>
</tbody></table>
<p><strong>Portofoliu și continuitate.</strong> Pentru fiecare decizie tehnică majoră păstrați problema, două opțiuni plauzibile, criteriul folosit, datele și contribuția elevilor. De exemplu, la un mecanism nou puteți arăta 20 de încercări a câte două configurații, cu aceeași sarcină, și explica de ce ați ales una. La judging, alegeți dovezile relevante pentru întrebarea primită. Încheiați sezonul prin predarea inventarului, accesului la fișiere, listelor de parteneri și problemelor rămase pentru următoarea generație.</p>
<p><a href="https://www.natie.ro/events/">Nație · calendarul local</a> · <a href="https://ftc-events.firstinspires.org/">FTC Events · rezultate oficiale</a> · <a href="/node/999584">Atlas · unde verifici eligibilitatea, judging-ul și avansarea</a></p>$atlas_html$),
    (999589::bigint, 10::bigint, '1e9ff22f7f59b864b704ea0ba11c29fe', '859031dd6c63f7491e876ace28e998c3', $atlas_html$<h2>Resurse oficiale</h2>$atlas_html$, $atlas_html$<h2>Registru de sezon BIOBUZZ, de la TU00 la TU12</h2>
<p><strong>Verificat la 5 decembrie 2026.</strong> Ediția de referință este TU12. Tabelul urmărește schimbările care ar trebui să declanșeze o verificare a echipei. În update-ul original găsești restul schimbărilor și textul marcat. TU00 este retrospectiva de kickoff, iar TU01–TU12 sunt cele 12 actualizări numerotate ulterior.</p>
<table><thead><tr><th>Update</th><th>Ce a schimbat sau clarificat</th><th>Ce revizuiești în echipă</th></tr></thead><tbody>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-00">TU00</a> · kickoff 12 sep., v2 din 17 sep.</td><td>Reorganizare față de DECODE și preview, accent pe intended gameplay, sensul STRATEGIC, Competition Integrity Contract și cerințe BIOBUZZ.</td><td>Asociază fiecare cerință importantă cu regula nouă și marchează reutilizările din sezonul vechi care trebuie reverificate.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-01">TU01</a> · 17 sep.</td><td>Cota de jos a HIVE în fig. 9-10, textul despre cartonașe, exemplul G204 și procedura Question Box.</td><td>Verifică diagrama de teren și cine discută clarificările după meci.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-02">TU02</a> · 24 sep.</td><td>Exemple extinse de sancțiuni, interacțiunea dintre roboți la G420 și reguli pentru membrii drive team, inclusiv G426.</td><td>Exersați rolurile la consolă și scenariile de introducere a rezervelor.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-03">TU03</a> · 1 oct.</td><td>Terminologie outreach, legături pentru juriu și precizări de pregătire a robotului la start.</td><td>Actualizează fișa de pre-meci și verifică documentarea activităților de outreach.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-04">TU04</a> · 8 oct.</td><td>Resurse de judging, documentul despre escaladarea sancțiunilor și semnale audio în §9.11.</td><td>Ascultați semnalele în antrenament și verificați reperul de pe timer.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-05">TU05</a> · 15 oct.</td><td>Field reset, aplicarea limitelor și a controlului pieselor în G407–G408, formularea R403 pentru numărul robotului.</td><td>Rulează cazuri de intrare și ieșire din mecanism și verifică semnalizarea robotului.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-06">TU06</a> · 22 oct.</td><td>Checklist de inspecție, Digital Animation Award, documente despre teren și G401–G402 privind AUTO.</td><td>Stabilește cine și când folosește consola și ce traseu evită să perturbe AUTO-ul advers.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-07">TU07</a> · 29 oct.</td><td>G304 clarifică cele patru POLLEN de preload și poziționarea. G412 și G419 precizează sancțiuni și exemple.</td><td>Faceți un setup complet pe teren înainte de concurs, inclusiv verificarea preload-urilor alocate.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-08">TU08</a> · 5 nov.</td><td>G405 distinge ejectarea deliberată de cazurile enumerate. R612 tratează interfețele electrice, iar T402 clarifică declararea robotului DISABLED.</td><td>Revizuiește legalitatea traseului de putere și cum procedați la oprire.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-09">TU09</a> · 12 nov.</td><td>Field Mitigation Guide actualizat și revizie intermediară G411.</td><td>Actualizează fixture-ul și folosește G411 din TU12 pentru deciziile curente.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-10">TU10</a> · 19 nov.</td><td>Table 10-3 stabilește pragurile RCMP la 16 puncte pentru SWARM și la 4 și 7 TIPS pentru POLLINATOR 1 și 2. FIRST Championship rămâne TBA în acel tabel.</td><td>Scrie categoria evenimentului lângă calculele de RP și verifică eventualele praguri ale unui Premier Event.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-11">TU11</a> · 26 nov.</td><td>Fără schimbări ale manualului în săptămâna respectivă.</td><td>Marchează revizia drept citită.</td></tr>
<tr><td><a href="https://ftc-resources.firstinspires.org/ftc/game/tu-12">TU12</a> · 3 dec.</td><td>G411 precizează restricția privind accesul advers la peste opt elemente, sancțiunea și exemple de joc ofensiv obișnuit.</td><td>Compară două scenarii în fișa de strategie: scor ofensiv obișnuit și limitarea accesului prin acumularea pieselor într-o zonă. Citește exemplele și sancțiunea din regula completă.</td></tr>
</tbody></table>
<p><strong>Exercițiu de integrare.</strong> Alegeți o modificare care atinge două departamente. Pentru G304, mecanica verifică locul și contactul legal al preload-urilor, iar programarea verifică lipsa mișcării după inițializare. Driverul repetă poziționarea. Documentați o probă de setup din fiecare poziție pe care o folosiți și notați regula, ediția și rezultatul.</p>
<p><a href="https://ftc-resources.firstinspires.org/ftc/game/cm-html/BIOBUZZ%20Competition%20Manual%20-%20TU12.htm">FIRST · manualul TU12 în HTML</a> · <a href="https://ftc-resources.firstinspires.org/ftc/game/tu-combined">FIRST · istoricul complet</a> · <a href="/node/999584">Atlas · cum verifici o regulă</a></p>$atlas_html$)
    ) as lessons(public_id, team_node_id, global_md5, team_md5, anchor, section)
    order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id = 'ftc-main' and id = item.public_id and content_format = 'html'
      for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id = 'ftc-main' and team_id = 1 and id = item.team_node_id
        and source_public_node_id = item.public_id and content_format = 'html'
      for update;

    if md5(global_body) is distinct from item.global_md5
        or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since the Universal revision snapshot', item.public_id;
    end if;
    if cardinality(string_to_array(global_body, item.anchor)) <> 2
        or cardinality(string_to_array(team_body, item.anchor)) <> 2 then
      raise exception 'Expected one insertion point in each version of lesson %', item.public_id;
    end if;

    team_section := item.section;
    team_section := replace(team_section, 'href="/node/999030"', 'href="/#team-1-node-4"');
    team_section := replace(team_section, 'href="/node/999521"', 'href="/#team-1-node-67"');
    team_section := replace(team_section, 'href="/node/999584"', 'href="/#team-1-node-5"');
    team_section := replace(team_section, 'href="/node/999585"', 'href="/#team-1-node-6"');
    team_section := replace(team_section, 'href="/node/999586"', 'href="/#team-1-node-7"');
    team_section := replace(team_section, 'href="/node/999587"', 'href="/#team-1-node-8"');
    team_section := replace(team_section, 'href="/node/999588"', 'href="/#team-1-node-9"');
    team_section := replace(team_section, 'href="/node/999589"', 'href="/#team-1-node-10"');
    team_section := replace(team_section, 'href="/node/999592"', 'href="/#team-1-node-138"');
    update public.atlas_nodes
      set content = replace(global_body, item.anchor, item.section || E'\n\n' || item.anchor)
      where project_id = 'ftc-main' and id = item.public_id;
    update public.atlas_team_nodes
      set content = replace(team_body, item.anchor, team_section || E'\n\n' || item.anchor),
          source_snapshot = public.atlas_public_source_snapshot('ftc-main', item.public_id)
      where project_id = 'ftc-main' and team_id = 1 and id = item.team_node_id;
  end loop;
end
$apply$;

commit;

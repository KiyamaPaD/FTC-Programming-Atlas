-- Add mechanical workshops and BIOBUZZ field validation in Global and InfotronX.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table ftc_workshop_lessons (
  lesson_key text primary key, title text unique, public_md5 text, team_md5 text, extension text
) on commit drop;

insert into ftc_workshop_lessons values
  ('atelier', 'Atelierul FTC — scule, siguranță și buget', '16f60308c99b242f80b7fa1f8aac868d', 'ccf89de02fd0839d2a5a7a1f24bf10f5', '<!-- ftc-mechanisms-and-field-workshops -->
<h3>Bandă, adezivi și bride pentru atelier și robot</h3>
<table><thead><tr><th>Consumabil</th><th>Utilizare</th><th>Ce verifici după montaj</th></tr></thead><tbody>
<tr><td>Bandă de mascare, textilă, unilaterală armată și izolatoare electrică</td><td>Trasare și etichetare temporară, protecție sau fixare adecvată tipului, respectiv izolare acolo unde produsul este evaluat pentru circuit. Banda de mascare are rol practic la șabloane.</td><td>Suprafață curată compatibilă, temperatură, reziduuri, frecare la muchii și ce se întâmplă dacă banda se ridică. La un conductor expus, procedeul de reparare trebuie să asigure izolația și retenția documentate.</td></tr>
<tr><td>Dublu adeziv subțire, spumă adezivă și bandă tip VHB</td><td>Fixări ușoare, amortizare locală sau montaj ales după fișa produsului. Spuma poate compensa mici abateri, dar schimbă rigiditatea și grosimea îmbinării.</td><td>Materialele suprafețelor, presiunea de aplicare și timpul indicat, rezistența la decojire și la forfecare, precum și retenția suplimentară unde e necesară.</td></tr>
<tr><td>Cianoacrilat (superglue), epoxidic și adeziv flexibil</td><td>Cianoacrilat pentru îmbinări compatibile cu ajustaj apropiat; epoxidic pentru aplicații justificate de fișă; adezivi flexibili pentru zone care se deplasează.</td><td>Compatibilitate, suprafață, dozare, rezistență la impact, instrucțiuni de protecție și de demontare. Evită contactul cu pielea și ochii și urmează fișa. Unele suprafețe precum bumbacul pot reacționa puternic cu cianoacrilatul.</td></tr>
<tr><td>Bridă zimțată din nylon, reutilizabilă sau colorată</td><td>Prindere de cabluri la cadru, marcaj de grup, acces repetat dacă are deblocare. Alege dimensiuni ca 2,5, 3,6, 4,8 sau 7,6 mm lățime în funcție de loc și fișă, plus lungimea disponibilă și sarcina nominală.</td><td>Lasă destul loc pentru izolație şi înlocuire. Strânge cât să țină traseul fără să strivești cablul, să forțezi conectorul sau să blochezi raza de îndoire.</td></tr>
<tr><td>Bridă cu picior de montaj, suport cu șurub, bază adezivă, clemă P și bandă hook-and-loop</td><td>Poți separa fasciculul de muchie, fixa demontabil ori prinde o buclă de service. Suportul cu șurub preia altfel sarcina decât baza adezivă.</td><td>Acces la montare, suprafață compatibilă și rezistență la smulgere. Lângă o muchie folosește protecție adecvată. Bridele metalice cer atenție la muchii și nu se pun direct pe cabluri fără protecția prevăzută.</td></tr>
</tbody></table>
<p>Măsoară circumferința fasciculului în locul ales și verifică din fișă diametrul de prindere al bridei. Lasă capul bridei în afara traseului pieselor mobile. La o bridă obișnuită, introdu capătul în sensul în care zimții angajează clichetul, reglează cât să nu strângă izolația, apoi taie coada cu un clește pentru tăiere la nivel. Unealta dedicată de tensionare și tăiere poate limita efortul când producătorul o specifică. Controlează la atingere numai după inspecție vizuală și probă fără alimentare. Pentru bateria de tracțiune, urmează suportul mecanic cu reținere proiectată în toate direcțiile și dispozitivele alese pentru sarcină.</p>
<h3>Ladă și cărucior pentru deplasarea robotului</h3>
<p>Măsoară robotul în configurație de transport, plus cea mai înaltă piesă care rămâne montată. Proiectează o ladă de placaj cu colțuri ranforsate sau un cadru metalic cu panouri fixate și muchii protejate. Sub ladă, folosește roți de cărucior cu sarcină nominală adecvată greutății totale, inclusiv conținut și distribuție neuniformă. Două roți fixe și două pivotante schimbă manevrabilitatea față de patru pivotante; alege și frâne potrivite pentru staționare. Fă o rampă sau o platformă joasă numai dacă geometria și sarcina permit transferul controlat. Pentru deplasări în interiorul competiției urmează fluxul și spațiile evenimentului.</p>
<p>În ladă, pune reazeme care sprijină șasiul și păstrează libere turelă, lift și conectori. Folosește puncte de fixare proiectate pentru sarcină și oprește alimentarea conform procedurii. Păstrează bateria și consumabilele după regulile de transport și eveniment. Pe exterior pune mânere, etichetă cu echipa, loc pentru stickere și capac accesibil. Cântărește lada plină, probează praguri și viraje, verifică frânele și notează cine ridică. Un cărucior de pit și consola driverului au roluri distincte în manual.</p>
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/tools-list.html">GM0 · scule</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · manualul și actualizările BIOBUZZ</a></li>
<li><a href="{{lesson-cablare}}">Cablarea și conectarea hardware-ului FTC</a></li>
<li><a href="{{lesson-materiale}}">Tablă, profile, imprimare 3D și fabricație</a></li>
<li><a href="{{lesson-teren}}">Din CAD în atelier — desen, BOM și prima piesă</a></li>
</ul>'),
  ('materiale', 'Tablă, profile, imprimare 3D și fabricație', '603d576d4d033944c30e8b14e08d5856', '9e4f10fb076082223c26595730b1d281', '<!-- ftc-mechanisms-and-field-workshops -->
<h3>Materiale industriale pentru structură, ghidaje și cabluri</h3>
<table><thead><tr><th>Material și formă</th><th>Unde te ajută</th><th>Ce scrii în desen</th></tr></thead><tbody>
<tr><td>Aluminiu extrudat, tablă și placă</td><td>Lonjeroane, canale, perete lateral, plăci personalizate sau elemente îndoite. Aliajul și starea schimbă prelucrabilitatea și comportamentul la formare.</td><td>Aliaj și stare exactă din stoc, grosime, orientare, rază de îndoire după proces, cote față de repere și finisajul muchiilor.</td></tr>
<tr><td>Oțel de construcție, inox, tablă și ax</td><td>Prinderi, elemente subțiri solicitate, axe și componente de uzură în funcție de tip. Oțelul și fierul elementar au roluri distincte; în atelier, „fier” desemnează adesea oțelul.</td><td>Calitatea, grosimea, protecția la coroziune, compatibilitatea galvanică unde contează și tratamentul specificat.</td></tr>
<tr><td>Cupru, alamă și bronz</td><td>Cuprul la conductori și zone termice documentate, alama la inserții sau componente, bronzul la anumite bucșe.</td><td>Secțiune și izolație pentru conductor, familia de aliaj pentru piesă, contact și compatibilitate cu perechea.</td></tr>
<tr><td>Policarbonat, UHMW-PE, acetal și HDPE</td><td>Apărători, rampe și ghidaje. Policarbonatul poate servi la panouri rezistente la impact, iar UHMW și acetalul pot avea avantaj la alunecare în funcție de aplicație.</td><td>Grosime, geometrie de fixare, sarcină și compatibilitate la prelucrare. Pentru materiale cu aderență scăzută evaluează proiectarea fixării mecanice.</td></tr>
<tr><td>Placaj, compozite și panouri sandwich</td><td>Șabloane, ladă și elemente de prototip; panouri de rigidizare când procesul și regulile o permit.</td><td>Tipul panoului, grosimea, orientarea și procesul. Pentru fibră, praf și rășini, atelierul trebuie să dispună de proceduri și protecții potrivite.</td></tr>
</tbody></table>
<p>Pentru o placă laterală de aluminiu compară aceeași masă distribuită într-o placă plată și într-un profil cu muchie îndoită sau cu nervură. Urmărește distanța materialului față de axa neutră în direcția relevantă. O tablă care se aude ca o membrană are o formă și reazeme care îi pot amplifica oscilația. Încearcă scurtarea zonei nesusținute printr-o traversă, rearanjarea șuruburilor ori un profil de rigidizare după verificarea efortului. Verifică și că vibrația nu provine de la un rotor sau un rulment înainte de a trata peretele.</p>
<p>La fabricație poți alege găurire și tăiere mecanică, CNC, debitare laser sau jet de apă, îndoire și îmbinări cu șuruburi, nituri sau sudură acolo unde atelierul poate executa și valida procedeul. MIG/MAG și TIG sunt procese de sudare cu arc, sudarea cu electrod învelit e alt procedeu de arc, iar sudarea în puncte lucrează prin rezistență electrică și presiune între table compatibile. Alegerea ține de material, grosime, acces și reguli. Pentru un cadru FTC cere instruire și lucrare calificată; pentru un prototip demontabil poți compara și plăci cu prinderi mecanice. La predare, cotele din desenul final, limitele de expansiune și piesele admise trebuie verificate față de Competition Manual și checklistul de inspecție.</p>
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/custom-manufacturing/materials-guide.html">GM0 · ghid de materiale</a></li>
<li><a href="https://gm0.org/en/latest/docs/custom-manufacturing/machining.html">GM0 · prelucrări</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · manualul și actualizările BIOBUZZ</a></li>
<li><a href="{{lesson-atelier}}">Atelierul FTC — scule, siguranță și buget</a></li>
<li><a href="{{lesson-mecanisme}}">Șasiu, braț, lift și intake — proiectare mecanică</a></li>
</ul>'),
  ('motoare', 'goBILDA, REV DUO și piesele mecanice FTC', 'e1cc56eb167954c0b03b1fe79a7370c9', '991c1cc08398240dc300e660a22c5121', '<!-- ftc-mechanisms-and-field-workshops -->
<h3>Motoare, roți și unități pentru BOM</h3>
<p>RPM înseamnă rotații pe minut, iar TPS sunt ticuri de encoder pe secundă. Raportul depinde de arborele măsurat și de câte ticuri reprezintă o rotație în configurația SDK și a encoderului. Dacă ai 560 ticuri pe rotație la axul citit, 1.400 TPS înseamnă 150 rpm la acel ax. Dacă ai ulterior o reducere externă 2:1, ieșirea are 75 rpm ideal. Dacă fișa oferă 28 ticuri la axul motorului și o reducere internă reală de 19,2:1, vei avea 537,6 ticuri pe rotație la ieșirea reductorului înaintea altui etaj. Valoarea non-întreagă exprimă raportul mediu. Verifică convenția de numărare, care poate folosi fronturi diferite ale semnalelor în cuadratură. Turația în gol, viteza sub sarcină, curentul și momentul la blocare sunt valori cu condiții distincte.</p>
<p>În inventar distinge motorul DC cu perii cu encoder separat, motorul DC cu reductor planetar, motorul cu reductor cilindric sau ieșire în unghi, motorul fără perii cu driver documentat și servo pozițional ori continuu. Un motor legal pentru sezonul curent are codul exact și configurația acceptată în manual; anumite produse doar asemănătoare pot avea reguli diferite. Un servo cu feedback separat intră la inventar prin model, spline, alimentare, gamă și eventual semnal analogic. Pentru mecanism păstrează masa, turația admisă de componente și accesul la șuruburi, cabluri și reductor.</p>
<p>Roțile de tracțiune controlează aderența longitudinală, roțile omni au role pentru mișcare laterală ușoară, mecanum au role oblice pentru deplasare omnidirecțională, iar roțile conforme și Gecko sunt frecvent analizate pentru intake. Boot wheel și paletele schimbă felul în care este preluat obiectul; spuma și elasticele au compresii și uzuri specifice. Roțile pasive de odometrie urmăresc local mișcarea fără tracțiune. Rolele de ghidare, flanșele și casterele de cărucior au alte scopuri. Pentru flywheel, deosebește roata de contact, discul de inerție, butucul și rotorul de antrenare. Masa, raza, excentricitatea, profilul superficial și fișa de turație contează pentru fiecare. O roată conformă utilă într-un intake lent se califică separat dacă vrei s-o folosești într-un ansamblu rotativ rapid.</p>
<p><strong>Catalog navigabil.</strong> Pornește din secțiunile goBILDA Motion, Structure, Hardware, Wheels, Servos și Linear Motion, respectiv din documentația REV DUO pentru structură, mișcare și control. Pentru fiecare produs nou din stoc înregistrează SKU, familie, funcție, desen, model CAD, material, interfață, sculă, piesa pereche și lista de alternative aprobate. Într-un tabel cu o singură coloană „hub” se confundă ușor butucul de antrenare cu un Control Hub. Folosește un nume care precizează funcția și interfața. Catalogul producătorului rămâne indexul pentru gamele care se schimbă.</p>
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/power-and-electronics/motor-guide/motor-glossary.html">GM0 · catalog de motoare</a></li>
<li><a href="https://www.gobilda.com/">goBILDA · catalog componente</a></li>
<li><a href="https://docs.revrobotics.com/docs/duo/help-and-how-to/build-guides">REV · catalog și ghiduri DUO</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · manualul și actualizările BIOBUZZ</a></li>
<li><a href="{{lesson-transmisii}}">Axe, rulmenți, roți dințate, curele și lanț</a></li>
<li><a href="{{lesson-mecanisme}}">Șasiu, braț, lift și intake — proiectare mecanică</a></li>
<li><a href="{{lesson-cablare}}">Cablarea și conectarea hardware-ului FTC</a></li>
</ul>'),
  ('transmisii', 'Axe, rulmenți, roți dințate, curele și lanț', '9f8e77d61adcc5af4b44fe8d3646d7a4', '11c817c0648e00b4eb9208cb05fbaa32', '<!-- ftc-mechanisms-and-field-workshops -->
<h3>Familii de angrenaje și curele</h3>
<table><thead><tr><th>Familie</th><th>Unde o întâlnești</th><th>Ce controlează montajul</th></tr></thead><tbody>
<tr><td>Roți cilindrice cu dinți drepți și elicoidali</td><td>Arbori paraleli. La elicoidale contactul evoluează pe dinte, iar geometria generează și forță axială.</td><td>Modul sau diametral pitch, unghi de presiune, distanța centrelor, joc și unghiul/înclinarea danturii unde se aplică.</td></tr>
<tr><td>Roată conică, melc, cremalieră și coroană</td><td>Conică pentru axe intersectate conform setului; melc pentru axe încrucișate și reducere; cremalieră pentru rotație–translație; coroană pentru inel de turelă sau etaj planetar.</td><td>Setul pereche, poziția rulmenților, sarcinile axiale, contactul pe cursă și compatibilitatea cu mecanismul de oprire. Autoblocarea unui melc depinde de model și condiții.</td></tr>
<tr><td>Planetar și roată liberă</td><td>Reductor compact cu soare, sateliți, coroană și port-sateliți. O roată intermediară simplă poate schimba sensul la un ansamblu de roți exterioare.</td><td>Ce piesă este fixă, intrarea și ieșirea la planetar. La o roată intermediară simplă, raportul total în modul rămâne așa cum îl dă perechea intrare–ieșire.</td></tr>
<tr><td>Curele sincrone trapezoidale, curbilinii și dublu-danturate</td><td>Familii industriale precum XL/L, T/AT, HTD și Gates PowerGrip GT au profile specifice. Dublu-danturata permite acționare pe ambele fețe când întregul sistem o prevede.</td><td>Pas, profil complet, lățime, cordon, raza minimă, flanșe și catalogul de compatibilitate. Aceeași distanță între dinți nu garantează că două familii au același profil. În FTC, unele kituri sunt etichetate „GT2 2 mm”; folosește SKU-ul perechii.</td></tr>
<tr><td>Curea plată, rotundă și trapezoidală de fricțiune</td><td>Transport, sisteme elastice de intake sau acționări prin frecare unde designul permite alunecare.</td><td>Aderență, întindere, centrare, diametrul de lucru și abaterea reală sub sarcină. O curea de fricțiune poate patina, iar o curea sincronă slab prinsă poate sări dinți.</td></tr>
</tbody></table>
<p>La o reducere de 3:1, sub convenția intrare/ieșire, 900 rpm la intrare înseamnă 300 rpm ideal la ieșire. Momentul disponibil estimat crește cu raportul și se înmulțește cu randamentul. La 0,40 N·m și randament de 0,85, obții aproximativ 1,02 N·m. La două etaje separat de 3:1 și 2:1, multiplici rapoartele și randamentele. Pentru un profil de dinte ales după performanță citește capacitatea pe configurația reală, nu deduce sarcina din forma fotografiei. O transmisie pentru un lift cu reversare are alte cerințe decât o bandă de transport moale.</p>
<h3>PTO. Același actuator, două regimuri mecanice</h3>
<p>Power take-off descrie preluarea cuplului către un alt subansamblu, de exemplu dintr-o transmisie de șasiu către un mecanism permis. Variantele includ cuplaj cu gheare, pinion deplasabil ori alt mecanism selectat pentru sarcina proiectată. Unele dispozitive pot decupla o ieșire, altele mențin ieșiri active simultan prin proiect. Desenează explicit starea fiecărei ieșiri. Specifică geometria de cuplare, alinierea axială, forțele de schimbare, reținerea și ce face ansamblul când cade alimentarea. Modelează trei stări utile: decuplat, tranziție și cuplat confirmat.</p>
<p>La o schemă de laborator cu două rapoarte, probează fără sarcină și cu oprire controlată înainte de schimbarea modului, conform designului. Senzorul de confirmare urmărește poziția mecanismului de cuplare. Comanda servoului nu dovedește că dinții s-au cuplat. Scrie în fișă poziția fiecărui senzor, interblocarea, condițiile de comutare și procedura de recuperare în cazul în care cuplarea rămâne între stări. În competiție verifică manualul actual pentru actuatoare, limite și stările de utilizare. Un gearbox compatibil cu un motor la montaj rămâne de verificat pentru sarcină, ciclu și joc.</p>
<h4>Imagini de referință</h4>
{{media-1}}
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://www.gates.com/content/dam/gates/home/knowledge-center/resource-library/operating-manuals/preventive-maintenance-manual-en.pdf">Gates · identificarea profilurilor de curele</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/gears.html">GM0 · angrenaje</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html">GM0 · curele</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · manualul și actualizările BIOBUZZ</a></li>
<li><a href="https://creativecommons.org/licenses/by-nc/2.0/">Licența imaginilor Game Manual 0</a></li>
<li><a href="{{lesson-lift}}">Ansambluri CAD — mates, cursă și interferențe</a></li>
<li><a href="{{lesson-motoare}}">goBILDA, REV DUO și piesele mecanice FTC</a></li>
<li><a href="{{lesson-flywheel}}">Flywheel Physics — inerție, energie și forța asupra bilei</a></li>
</ul>'),
  ('lift', 'Ansambluri CAD — mates, cursă și interferențe', '567e45a0f1ec005efcdf08511f0dff98', 'cb0149a1e3962a33371771110d40b559', '<!-- ftc-mechanisms-and-field-workshops -->
<h3>Glisiere MiSUMI, REV și Viper. Alege ghidajul, apoi transmisia</h3>
<p>Glisiera poartă sarcina și impune direcția. Șnurul, cureaua sau șurubul conducător produc mișcarea. Alege-le separat. O glisieră telescopică de sertar are curse și zone de prindere proprii, iar un ghidaj liniar cu cărucior are rigiditate, joc și momente admise în funcție de bloc și orientare. MiSUMI este un furnizor de familii diferite, așa că identifică modelul exact. Într-un lift FTC poți întâlni glisiere MiSUMI de sertar montate cu distanțiere, extruzii REV cu elemente de ghidare, Viper Slides goBILDA, ghidaje liniare cu cărucior și soluții cu tuburi stivuite. Modelul și poziția de montaj decid ce sarcini poate prelua, cât poate ieși și ce șuruburi încap.</p>
<p>Pentru doi stâlpi, măsoară paralelismul la bază, mijloc și capăt, apoi probează fiecare parte individual înainte să montezi traversa comună. O traversă care trebuie împinsă lateral ca să i se potrivească găurile poate preîncărca ghidajele. La ridicarea unei piese excentrice, diferența dintre ghidajul din stânga și cel din dreapta poate crește cu înălțimea. Înregistrează ambele poziții și aria de acces a cablului. Adaugă opritoare mecanice conforme cu proiectul, limită software și o procedură de homing care leagă semnalul de poziția fizică. Dacă pierzi alimentarea sau se rupe linia de transmitere, prevede ce oprește căderea în condițiile mecanismului. Cureaua și șnurul transmit forță, iar reținerea la pierdere de energie se verifică separat.</p>
<h3>Șnur continuu și cascadă din fire separate</h3>
<p>Numerotează partea fixă S0 și etajele mobile S1, S2 și S3. Într-o rutare continuă de tipul ilustrat de GM0, firul de extensie pleacă din tambur, trece peste rola de sus a bazei, coboară la rola inferioară a primului etaj, urcă spre rola de sus a aceluiași etaj și continuă către etajul următor după desen. Ancorarea finală închide traseul. Pentru repliere, folosește ruta de retur arătată în schema aleasă, cu fir sau mecanism de retur dedicat. Gravitația poate ajuta într-o orientare verticală, dar robotul se înclină, se poate descărca și liftul poate întâlni frecări inegale. Notează pentru fiecare rolă dacă se mișcă odată cu etajul sau stă pe bază.</p>
<p>La cascadă, linia principală din tambur acționează primul etaj. O linie separată se ancorează pe baza fixă, trece peste o rolă solidară cu etajul unu și se ancorează pe etajul doi. Pentru alte etaje repeți legătura după schema aleasă. Fiecare fir secundar are lungime și ancore proprii. Un desen de lucru numește fiecare punct și marchează ce segment se scurtează. Verifică întâi cu un fir martor și etajele sprijinite, fără alimentare. Etichetează extensie, retur și stânga/dreapta. Abia apoi montezi materialul aprobat și verifici legarea la ancore. Pentru coardă sintetică, capătul poate cere prindere mecanică specificată de fabricant. Nodul și muchiile mici reduc rezistența și pot aluneca, mai ales pe fibre netede; evită să alegi o terminație generică fără probă.</p>
<h3>Tensionare, limitare și ce poate ceda</h3>
<table><thead><tr><th>Implementare</th><th>Avantaj posibil</th><th>Ce măsori înainte de concurs</th></tr></thead><tbody>
<tr><td>Șnur cu tambur canelat sau traseu bine ghidat</td><td>Masă mică și alegere liberă a diametrului tamburului. Poate permite ridicare rapidă la sarcină potrivită.</td><td>Alungire, alunecare la ancoră, înfășurare ordonată, rază efectivă la straturi suprapuse și cât fir rămâne tensionat la inversare.</td></tr>
<tr><td>Curea sincronă cu buclă sau capete prinse</td><td>Pas definit și repetabilitate bună când fixările, fuliile și tensiunea sunt corecte. O construcție întărită poate duce sarcina documentată.</td><td>Compatibilitatea dinților, clamp-ul cu profil adecvat, arcul de înfășurare, atingerea flanșelor, frecare la inversare și rigiditatea suportului.</td></tr>
<tr><td>Șurub conducător, cremalieră și pinion</td><td>Transfer rigid sau geometrie predictibilă pentru anumite curse. Viteza, autoblocarea și eficiența depind de produs și sarcină.</td><td>Joc, efort axial, ungere recomandată, alinierea, reținerea la oprire și închiderea sigură a capetelor.</td></tr>
</tbody></table>
<p>O rolă pe fantă permite reglare și apoi se strânge. Un excentric modifică poziția fără fantă lungă. Un șurub de reglaj împinge suportul controlat și poate avea contrapiuliță. Un braț cu arc urmărește abateri mici pe ramura potrivită a circuitului numai dacă geometria și sarcinile sunt verificate. Într-un sistem reversibil, ramura întinsă se poate schimba la inversare, deci verifică ambele sensuri și capetele. O tensiune prea mare încarcă rulmenții, reduce eficiența și poate îndoi placa. Înainte de reglaj marchează locul inițial și folosește metoda furnizorului. Pentru șnur lasă separație între extensie și retur și urmărește locul unde buclele s-ar putea intersecta. La curea verifică fața pe care rulează fiecare rolă, distanța dintre axe și dacă dinții sar la reversare.</p>
<p><strong>De ce unele lifturi cu șnur merg mai repede.</strong> La 300 rpm și tambur de rază 12 mm, viteza liniei este aproximativ 0,377 m/s. La aceeași viteză de rotație, fulia de curea de 20 de dinți cu pas 2 mm dă 0,200 m/s. Într-un model 1:1, la moment de ieșire identic de 0,60 N·m, tamburul are aproximativ 50 N la fir, iar fulia aproximativ 94 N la curea. Calculele folosesc razele lor. Dacă inversezi diametrele ori rapoartele, poți inversa comparația. Pentru lift în cascadă verifică separat deplasarea cablului și a platformei, pierderile și sarcina din fiecare ramură.</p>
<p><strong>Probă de predat.</strong> Execută mai întâi cursa nealimentată cu etajele asigurate. Măsoară pozițiile la 25%, 50%, 75% și aproape de capăt, apoi revino în aceleași poziții în sens invers. Sub sarcină de probă aprobată, urmărește singurul factor schimbat: configurația firului, a lanțului sau a curelei, tamburul, tensiunea ori rigiditatea. Notează timpul, jocul la reversare, zgomotul, uzura și procedura de schimb în pit. Scoate din uz piesele cu fir încâlcit, deteriorare vizibilă sau dinți lipsă până la verificarea atelierului.</p>
<h4>Imagini de referință</h4>
{{media-1}}
{{media-2}}
{{media-3}}
{{media-4}}
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/linear-motion-guide/rigging.html">GM0 · rutare continuă, cascadă și tensionare</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/linear-motion-guide/drawer-slides.html">GM0 · glisiere telescopice și MiSUMI</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/linear-motion-guide/extrusion-slides.html">GM0 · glisiere pe extruzii</a></li>
<li><a href="https://www.gobilda.com/4-stage-viper-slide-kit-belt-driven-336mm-slides/">goBILDA · Viper de patru etaje cu curea</a></li>
<li><a href="https://www.gobilda.com/content/user_manuals/3210-0002-0004_assembly_instructions.min.pdf">goBILDA · montaj Viper cu șnur</a></li>
<li><a href="https://www.gobilda.com/content/user_manuals/3210-0004-0004_assembly_instructions.min.pdf">goBILDA · montaj Viper cu curea</a></li>
<li><a href="https://www.youtube.com/watch?v=TRyI8FNifdA">goBILDA · demonstrație de asamblare Viper</a></li>
<li><a href="https://creativecommons.org/licenses/by-nc/2.0/">Licența imaginilor Game Manual 0</a></li>
<li><a href="{{lesson-mecanisme}}">Șasiu, braț, lift și intake — proiectare mecanică</a></li>
<li><a href="{{lesson-transmisii}}">Axe, rulmenți, roți dințate, curele și lanț</a></li>
<li><a href="{{lesson-motoare}}">goBILDA, REV DUO și piesele mecanice FTC</a></li>
</ul>'),
  ('mecanisme', 'Șasiu, braț, lift și intake — proiectare mecanică', 'bd90b3d5f23ee807d00c5fe885321bfd', 'ceb97d63e98787eacf7aacaca01476d1', '<!-- ftc-mechanisms-and-field-workshops -->
<h3>Unghiul unui clește, pârghiile și geometria capetelor</h3>
<p>Alege întâi piesa de joc și trei intrări realiste: centrată, deplasată lateral și rotită. Desenează pivotul cleștelui, direcția apropierii, o limită mecanică aprobată și volumul degetului în tot intervalul. În cazul simplu cu două degete simetrice de lungime efectivă ℓ, deschise fiecare cu un unghi θ față de axa de simetrie, separația vârfurilor este 2ℓ sin θ dacă pornesc din același reper ideal. Cu ℓ = 45 mm și deschidere dorită de 70 mm, θ = arcsin(70/90) ≈ 51,1° de fiecare parte. Dacă pivoturile au distanță nenulă, adaug-o sau scade-o conform orientării degetelor, apoi măsoară spațiul între suprafețele care chiar ating piesa. Carcasele degetelor, padurile și forma obiectului schimbă contactul.</p>
<p>Calculează momentul ca forță înmulțită cu brațul perpendicular. La un horn de 20 mm și forță de 25 N din tijă, momentul este 0,50 N·m la 90° între ele, 0,25 N·m la 30° și aproape zero când sunt aliniate. La montaj, un mecanism aproape de punctul mort poate avea avantaj mare într-o direcție, cursă utilă mică sau revenire slabă. Într-o pârghie de clasa I pivotul stă între efort și sarcină; la clasa II sarcina stă între pivot și efort; la clasa III efortul stă între pivot și sarcină. Aplică aceeași construcție geometrică la un clește, un braț de ridicare sau un linkage cu patru bare. Un horn cu două găuri îți permite să probezi două brațe de pârghie. Păstrează același punct de contact și verifică în fiecare poziție.</p>
<h3>Active intake, sortare și rampe de ghidaj</h3>
<table><thead><tr><th>Mecanism</th><th>Ce poate face</th><th>Ce verifici</th></tr></thead><tbody>
<tr><td>Elastice, tuburi flexibile, role din spumă și palete tip boot/kicker</td><td>Urmăresc conturul piesei, o prind la margine și o transportă către rampă. Boot wheel și paleta de transfer pot atinge obiectul pe o porțiune scurtă a rotației.</td><td>Contactul la intrări decalate, compresia, agățarea pieselor, înlocuirea consumabilelor și ce rămâne tensionat la oprire.</td></tr>
<tr><td>Roți Gecko, REV sau alte roți conforme, roți pline aderente și role opuse</td><td>Oferă aderență și sprijin diferit în funcție de diametru, duritate, profil și lățime. O roată mai moale poate adapta contactul când poziția variază.</td><td>Uzura, deformația sub efort, diferența de diametru efectiv în sarcină și turația la transfer. Gecko și Boot Wheel sunt nume de produse goBILDA, cu modele și cote distincte.</td></tr>
<tr><td>Bandă transportoare, tub mecanic, pâlnie și elevator mic</td><td>Mută piesa prin contact mecanic sau o ghidează. O rampă cu laterale progressive poate centra obiectul înainte de senzor. Un tub poate servi drept canal pentru piesele rotunde.</td><td>Gabaritul la coturi, punctele de blocaj, trecerea unui al doilea obiect și locul unde se poate scoate o piesă blocată.</td></tr>
<tr><td>Sortare pasivă</td><td>Fantă, rampă gravitațională, lățime selectivă, opritor sau degete elastice care răspund la geometrie.</td><td>Suprapunerea dimensiunilor, orientarea, viteza de intrare și eșecul recuperabil când o piesă nepotrivită ajunge la deschidere.</td></tr>
<tr><td>Sortare activă</td><td>Senzor de culoare sau distanță plus clapetă, servo, diverter, suport indexat ori role reversibile.</td><td>Timpul senzor–actuator, piesele foarte apropiate, funcționarea în ambele sensuri și o ieșire de recuperare pentru detecție necunoscută.</td></tr>
</tbody></table>
<p>Intake-ul „aspirator” poate fi o comparație pentru rolele care trag piesa într-un canal. Pentru BIOBUZZ, regula R801 restricționează utilizarea sistemelor pneumatice, a generatoarelor de vacuum și a suflantelor de viteză mare. Un tub cu role și rampe este un concept de transport mecanic de evaluat conform manualului, separat de aspirație. Pentru o piesă care se blochează înainte de clapetă, filmează de sus și marchează punctul de contact. O rampă mai abruptă poate centra repede, dar poate frâna obiectul și îl poate întoarce. Probează două unghiuri și păstrează lățimea, suprafața, viteza și pozițiile de intrare identice. O probă cartografiată este mai informativă decât o singură traversare reușită.</p>
<h3>Șasiu de kit, șasiu în H și cadru personalizat</h3>
<p>Un dreptunghi cu două lonjeroane și două traverse oferă repere bune pentru poziția celor patru roți. Un cadru în H, cu traversa mutată în spate, poate lăsa gura de intake deschisă în față. Traversă mai în spate schimbă și poziția reazemelor, rigiditatea la răsucire și volumul componentelor. Efectul asupra centrului de masă depinde de masa traversei și de ce deplasezi odată cu ea. Dacă o traversă de 0,40 kg se mută înapoi cu 120 mm pe un robot de 11 kg, centrul de masă se mută înapoi cu aproximativ 4,36 mm, cu restul fix. Pentru o schimbare mai mare, așezarea bateriei și a liftului poate conta mai mult decât traversa singură. Deosebește cadrul în formă de H de H-drive, care este o configurație de deplasare.</p>
<p>Pe un șasiu custom începe cu gabaritul și orientarea de start din manual, desenează volume pentru roți, baterie, control, mecanism și service, apoi fixează axele de referință. Verifică frontiera rotorilor, cât iese o cheie, traseul piesei și reazemul din jurul rulmenților. Înainte de a strânge sus, măsoară diagonalele și compară garda la sol cu roțile sub sarcină. Dacă un perete lateral vibrează, identifică mai întâi dacă excitația este mișcare de motor, curea, roată dezechilibrată ori o îmbinare liberă. Un perete lat și subțire poate beneficia de o muchie îndoită, nervură, prindere apropiată sau traversă care scurtează deschiderea liberă. Păstrează flexibilitatea acolo unde piesa trebuie să fie conformă.</p>
<p><strong>Diagnostic de vibrații.</strong> Filmează dintr-un punct fix cu un marcaj pe perete. Compară aceeași comandă cu transmisia montată și cu proba separată aprobată a subansamblului. Leagă frecvențele suspecte de rotație: un rotor la 1.500 rpm înseamnă 25 rotații pe secundă, iar o excitație repetată de două ori pe tură poate apărea în jur de 50 Hz. Dacă vârful crește doar într-o bandă îngustă, investighează rezonanța structurală. Verifică șuruburile, distanțierele, alinierea și echilibrarea conform fabricantului. Nu folosi o creștere de turație ca metodă de a trece forțat printr-o vibrație. Repetă proba cu aceeași sarcină și măsoară dacă revizia reduce deplasarea sau doar mută frecvența.</p>
<h4>Imagini de referință</h4>
{{media-1}}
{{media-2}}
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/active-intake/types-of-intakes.html">GM0 · tipuri de intake activ</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/passive-intake-claw.html">GM0 · clești</a></li>
<li><a href="https://www.gobilda.com/intake-wheels/">goBILDA · roțile de intake și Boot Wheel</a></li>
<li><a href="https://www.gobilda.com/gripforce-gecko-wheel-14mm-bore-72mm-diameter-30a-durometer/">goBILDA · GripForce Gecko</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · manualul și actualizările BIOBUZZ</a></li>
<li><a href="https://creativecommons.org/licenses/by-nc/2.0/">Licența imaginilor Game Manual 0</a></li>
<li><a href="{{lesson-lift}}">Ansambluri CAD — mates, cursă și interferențe</a></li>
<li><a href="{{lesson-motoare}}">goBILDA, REV DUO și piesele mecanice FTC</a></li>
<li><a href="{{lesson-flywheel}}">Flywheel Physics — inerție, energie și forța asupra bilei</a></li>
<li><a href="{{lesson-teren}}">Din CAD în atelier — desen, BOM și prima piesă</a></li>
</ul>'),
  ('teren', 'Din CAD în atelier — desen, BOM și prima piesă', 'bc759bbd8a9e5544a353d40e87a86c0b', '507cb50db175ff0bd091ba5760f4620a', '<!-- ftc-mechanisms-and-field-workshops -->
<h3>Atelier de teren. Montaj conform documentelor FIRST</h3>
<p>Începe din pagina Playing Field Resources și fixează revizia. Initial Field Element Assembly Guide descrie asamblarea elementelor. Event Field Setup Guide arată montajul elementelor și al terenului la eveniment. Field Acceptance Checklist stabilește ce cote și funcții se verifică. Ajută și Field Reset Guide pentru starea dintre meciuri și Field Mitigation Guide pentru variații observate. Competition Manual identifică geometria oficială și regulile. Fă o fișă de atelier cu reviziile exacte, data și orientarea față de public. Pentru terenul de antrenament, începe din nominalul fiecărei cote.</p>
<ol>
<li>Identifică A1–F6, îmbinările plăcilor, fața interioară a peretelui și poziția publicului din figurile oficiale. Asamblează dalele și perimetrul conform ghidului. Folosește elementele de ancorare sau chingile exact în configurația prescrisă și verifică dacă podeaua e curată și plană.</li>
<li>Asamblează elementele în ordinea desenului oficial, identifică marcajele și păstrează orientarea. Pentru HIVE, FLOWERS și CELLS, folosește distanțele măsurate din punctele de referință specificate. Pentru benzile de pe teren, distinge muchia interioară a peretelui, rostul dalei și marginea benzii. Nu muta zero-ul riglei când schimbi partea terenului.</li>
<li>Verifică AprilTag-urile în ordinea și orientarea indicate, fără acoperire sau porțiuni deteriorate. Măsoară cotele cu ruletă, nivelă, echer și, dacă este util, fir cu plumb după geometrie. Folosește două persoane pentru citiri lungi și documentează ce față a riglei sau ruletei ai folosit. Pune o fotografie de reper în fișa mecanicii.</li>
<li>Completează Field Acceptance Checklist, inclusiv testele de funcționare și procedurile pentru HIVE. Dacă o cotă sau un test nu trece, corectează după ghid și măsoară din nou. Actualizează documentul înainte de calibrarea autonomiei. La eveniment urmează procedurile personalului organizatoric.</li>
</ol>
<h3>Toleranțe BIOBUZZ și probe deliberate de autonomie</h3>
<p>Competition Manual TU12 indică o toleranță generală de ±1 inch (aproximativ ±2,5 cm) pentru cotele generale relevante și spune că verificările controlate au toleranțe proprii. Field Acceptance Checklist 26–27.3 dă, de exemplu, pentru înălțimea deschiderii superioare FLOWER 21,5 ±0,25 inch, pentru marginea inferioară a deschiderii CELL în poziția verticală 53,5 ±0,50 inch și pentru lățimea LOADING ZONE 11 ±0,125 inch, cu metoda de măsură specificată. Păstrează unitățile sursei. Pentru aceste trei cote, extremele sunt 21,25 / 21,75 inch, 53,00 / 54,00 inch și 10,875 / 11,125 inch. La LOADING ZONE măsoară din interiorul peretelui până la marginea cea mai îndepărtată a benzii, conform checklistului.</p>
<p>Pentru antrenament, fă întâi câteva rulări la nominal. Apoi, când montajul de probă permite o variație controlată, testează apropierea elementului și depărtarea lui în limitele cotei respective. De exemplu, o zonă de oprire care trebuie să rămână înaintea unui element poate avea cazul mai sever când obstacolul este deplasat către robot, iar un mecanism de preluare poate avea cazul mai sever când piesa este mai departe. Pentru un element prea greu de repoziționat conform ghidului, simulează variația în coordonatele de test, în poziția de start sau cu un martor de gabarit. Menține montajul terenului oficial la nominal în limitele cerute. Evită să modifici elementele structurale, AprilTag-urile sau marcajele oficiale pentru a obține o dificultate fictivă.</p>
<p>Într-un test didactic cu o cotă generală de 100 cm și toleranță de ±2,5 cm, compară 97,5, 100 și 102,5 cm pe direcția relevantă. Dacă ai abateri independente pe două axe și ambele sunt permise simultan, poți testa și configurațiile de colț. O variație pe înălțime are sens diferit de una laterală. Pentru mișcare de-a lungul peretelui, calculează clearance-ul minim până la conturul robotului cu extensiile în starea reală. Dacă autonomia merge doar pentru o poziție memorată, folosește valorile măsurate ca date de diagnostic, apoi testează o marjă mai bună și citiri de localizare unde sunt adecvate.</p>
<p>Predarea către programatori conține sistemul de axe, originea, unitățile, pozițiile de start, metoda de măsurare pentru fiecare element, revizia terenului și valoarea observată la rulare. Înregistrează eroarea finală x/y și de unghi, distanța minimă până la obstacol, intervențiile și succesul. Fă aceeași serie cu șasiul încărcat la fel, pe aceeași mochetă și din ambele orientări utile, ca să separi eroarea de teren de eroarea de localizare sau alunecare.</p>
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://ftc-resources.firstinspires.org/ftc/field">FIRST · resursele oficiale de teren</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/field/initialfieldguide">FIRST · ghid inițial de asamblare</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/field/eventfieldguide">FIRST · Event Field Setup Guide</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/field/field-check">FIRST · Field Acceptance Checklist</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · manualul și actualizările BIOBUZZ</a></li>
<li><a href="https://ftcprogrammingatlas.com/downloads/cad-mechanical/biobuzz-field-test-matrix.csv">Atlas · fișă CSV de măsurare și probe BIOBUZZ</a></li>
<li><a href="{{lesson-manual}}">Competition Manual / Game Manual</a></li>
<li><a href="{{lesson-mecanisme}}">Șasiu, braț, lift și intake — proiectare mecanică</a></li>
</ul>'),
  ('cablare', 'Cablarea și conectarea hardware-ului FTC', 'bdff395e0d65ff7f8dfe11ee310076ee', 'a58878c8fe915bc8b1263a9f82fced5e', '<!-- ftc-mechanisms-and-field-workshops -->
<h3>Atelier de cabluri. Tăiere, dezizolare, sertizare și lipire</h3>
<p>Cleștele pe care îl cauți pentru îmbinarea sau montarea unui terminal este de obicei un clește de sertizat, numit și crimper. Cleștele dezizolator scoate izolația, iar cleștele tăietor taie conductorul. Alege înainte de intervenție circuitul, conectorul, lungimea, secțiunea firului și tipul de terminal. Pentru robotul de eveniment verifică manualul actual. În BIOBUZZ TU12, R609 stabilește secțiunile, R610 culorile pentru magistralele specificate, R612 protejează căile critice de modificări prin circuite custom, iar R613 stabilește proveniența alimentării perifericelor. Verifică și regulile privind dispozitivul și cablul utilizat. Folosește cabluri și extensii aprobate unde sunt disponibile. Pentru baterie și traseul principal pornește din piesele și schemele aprobate, fără să deschizi acumulatorul.</p>
<table><thead><tr><th>Sculă</th><th>Operație</th><th>Detaliu de verificat</th></tr></thead><tbody>
<tr><td>Clește diagonal, clește pentru cablu și clește flush-cut</td><td>Taie firul conform capacității sculei. Flush-cut poate tăia coada bridei aproape de corp.</td><td>Muchie fără deformare severă și niciun capăt ascuțit în zona mâinii. Ține separat cleștii fini și cei pentru sârmă dură.</td></tr>
<tr><td>Dezizolator manual pe calibre sau automat</td><td>Îndepărtează izolația fără să secționeze firele de cupru.</td><td>Marcaj AWG/mm², adâncimea și lungimea recomandate, șuvițe intacte.</td></tr>
<tr><td>Clește de sertizat cu matriță de contact</td><td>Închide aripioarele unui terminal deschis pe conductor și pe izolație sau comprimă o mufă izolată, capăt tubular ori manșon, după model.</td><td>Matriță exactă pentru contact și secțiune, orientare, adâncime, probă de retenție conform fișei. Matrițele pentru contacte mici, papuci izolați și ferule rezolvă sarcini diferite.</td></tr>
<tr><td>Patent universal, clește cu vârf lung drept sau curbat</td><td>Ține componentele și permite acces fin. Vârful îngust e util în zonele în care un patent obișnuit obturează vederea.</td><td>Presiunea pe carcasa conectorului. Pentru extras pini folosește instrumentul producătorului; pentru sertizare folosește matrița aprobată.</td></tr>
<tr><td>Letcon cu temperatură controlată, suport, pensetă, lupă și extracție de fum</td><td>Lipire moale a unui terminal ori conductor numai când aplicația și regulile o permit. Stația, vârful și aliajul se aleg după componentă.</td><td>Alimentare izolată de la piesa de lucru, ventilație la sursă, izolație și descărcarea mecanică a îmbinării. Pentru eveniment, E507 cere sculele electrice indicate și interzice flacăra.</td></tr>
</tbody></table>
<h3>Două îmbinări didactice și traseul corect</h3>
<ol>
<li>Cu bateria deconectată și ansamblul protejat, pregătește un conductor martor. Alege secțiunea şi terminalul din documentație. Taie drept și dezizolează pe lungimea prescrisă. Dacă ai crestat sau rupt șuvițe, retează și refă. Pe un contact de sertizare, verifică ce sertizare ține conductorul și ce sertizare susține izolația.</li>
<li>Execută sertizarea cu matrița indicată. Inspectează vizual muchiile, șuvițele și orientarea, apoi folosește proba de retenție prescrisă pe martor. Respectă mecanismul de blocare în carcasă și confirmă că pinul rămâne fix după ce introduci mufa.</li>
<li>Pentru o îmbinare prin lipire pe un circuit didactic permis, fixează conductorii, protejează izolația cu un manșon termocontractabil potrivit, lucrează cu letcon electric și extracție la sursă conform atelierului. Îmbinarea trebuie susținută mecanic, mai ales unde cablul se îndoaie. La lipirea moale, aliajul umple legătura încălzită, iar cuprul de bază nu se topește ca la sudură. Pentru conectorii de putere aprobați urmezi metoda specificată de fabricant. Fluxul coroziv pentru instalații are altă utilizare decât fluxul pentru electronice.</li>
<li>Înainte de conectare măsoară continuitatea fiecărei căi și absența legăturilor între pini nepotriviți. Verifică pinout-ul, polaritatea, culoarea și dacă există etichetă la ambele capete. Prinde fasciculul pe cadru, păstrează o buclă de service și verifică izolarea în zonele de frecare.</li>
</ol>
<p>Opțiunile folosite în practică includ terminal sertizat, manșon de îmbinare cu sertizare și termocontractabil, conector detașabil, lipire moale pe terminal sau pe îmbinare permisă și ansamblu gata făcut de producător. Sudarea cu arc MIG/MAG, TIG ori electrod, sudarea în puncte, brazarea și lipirea moale sunt procese diferite. Primele servesc în principal fabricației structurale sau aplicațiilor specializate, iar pentru electronica de robot alegi dispozitivele și îmbinările documentate. La eveniment limitează-te la operațiile și sculele permise de FIRST și de locație.</p>
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · manualul și actualizările BIOBUZZ</a></li>
<li><a href="https://www.hse.gov.uk/PuBns/indg249.htm">HSE · controlul expunerii la fum de flux</a></li>
<li><a href="https://gm0.org/en/latest/docs/power-and-electronics/connectors-and-wires.html">GM0 · conexiuni și cabluri</a></li>
<li><a href="{{lesson-atelier}}">Atelierul FTC — scule, siguranță și buget</a></li>
<li><a href="{{lesson-manual}}">Competition Manual / Game Manual</a></li>
</ul>'),
  ('flywheel', 'Flywheel Physics — inerție, energie și forța asupra bilei', '698690da788bc77233fab53536a9d870', 'ae0234fdd08c59004bca3979e57eea68', '<!-- ftc-mechanisms-and-field-workshops -->
<h3>Patru configurații FTC și ce se întâmplă cu piesa între ele</h3>
<table><thead><tr><th>Arhitectură</th><th>Traseul piesei</th><th>Ce verifici mecanic</th></tr></thead><tbody>
<tr><td>Un motor, un ax activ, hood fix sau reglabil cu servo</td><td>Roata împinge piesa pe ghidaj. Hood-ul fix dă o geometrie repetabilă; hood-ul mobil controlează traseul și orientarea ieșirii în limitele proiectului.</td><td>Concentricitate, suport în rulmenți, gap în mai multe poziții, rigiditatea ansamblului și unghiul tangent la ieșire în fiecare poziție.</td></tr>
<tr><td>Două motoare pe axul frontal comun, cu hood în spate</td><td>Motoarele contribuie la același ax prin transmisia aleasă. Piesa trece între roată și hood. Un encoder poate citi viteza axului comun, iar monitorizarea pe fiecare motor poate arăta diferențe de sarcină.</td><td>Același sens mecanic, rapoarte efective identice, alinierea celor două transmisii, împărțirea sarcinii, temperatură și tensiunea bateriei.</td></tr>
<tr><td>Două motoare, câte un flywheel frontal și posterior (etaje succesive)</td><td>Primul etaj preia și ghidează piesa, apoi al doilea continuă contactul. Turațiile și diametrele definesc vitezele de contact ale fiecărui etaj.</td><td>Tranziția dintre etaje. O diferență de viteză poate schimba compresia și momentul în care intră a doua piesă. Măsoară fiecare ax și poziția reală de preluare.</td></tr>
<tr><td>Două roți opuse pe orizontală, stânga/dreapta, cu câte un motor</td><td>Accelerează piesa în direcția de ieșire și, la viteze de contact diferite, pot produce o rotație în jurul unei axe aproximativ verticale. Cu două roți opuse sus/jos axa de spin are altă orientare.</td><td>Simetrie, ghidare verticală, gap local, poziția centrului între roți, rigiditate laterală și deformarea plăcilor de suport.</td></tr>
</tbody></table>
<p>Două motoare montate fizic lateral pot antrena același arbore sau două roți diferite. Desenează explicit arborele fiecărui motor, roata contactată și sensul tangentei. Pentru roți opuse, semnul mecanic necesar la arbore poate fi diferit de la stânga la dreapta, în timp ce vitezele suprafețelor ambelor roți în punctele de contact trebuie evaluate în același sens de ieșire. Un stand de probă pentru robotul de competiție urmărește câte o piesă permisă, cu protecții, colectare și condițiile atelierului. Controlează accesul la zonele de prindere, inerția reziduală și gabaritul din manual.</p>
<h3>Unghiul hood-ului. De la geometrie la calibrare</h3>
<p>Un hood fix poate fi un arc continuu sau un ghidaj format din segmente, cu fața de intrare și ieșire definite. Un hood pasiv mobil poate folosi un element elastic pentru a ceda la piese cu variații, dar poziția lui depinde de sarcina aplicată. Un hood comandat cu servo are un pivot și o tijă, două suporturi sincronizate sau un sector dințat. Unghiul arborelui servo și unghiul hood-ului pot avea o legătură neliniară. Pentru proiectare, urmărești traseul centrului piesei. Dacă diferența între două puncte la capătul traseului este Δx = 35 mm și Δz = 20 mm, unghiul estimat al tangentei locale este atan2(20,35) ≈ 29,7°. Acesta nu include alunecarea sau flexul din probă. Măsoară unghiul de ieșire separat când validezi mecanismul în regim.</p>
<p>În CAD, alege pivotul hood-ului, tija, punctul de prindere și intervalul de cursă. Pentru fiecare poziție verifică distanța minimă spre roată, spațiul dintre piese și distanța de la o tijă aproape aliniată la punctul mort. Dacă reglezi unghiul și muți în același timp gap-ul, două efecte se schimbă în test. Definește un reper de măsură pentru unghi, apoi fă un tabel de poziții servo, unghiuri constatate și gap-uri la intrare, la mijloc și la ieșire. Dacă sunt două servouri, stabilește diferențele de zero în ansamblul montat și urmărește dacă se încarcă reciproc. Un horn mai lung schimbă cursa pe aceeași comandă și reduce forța liniară ideală pentru același moment la arbore.</p>
<h3>Turelă activă cu curea sau coroană</h3>
<p>O turelă activă rotește subansamblul prin curea sincronă cu coroană sau un pinion care angrenează un inel dințat. Un shooter fix păstrează lateral orientarea pe șasiu și poate avea în continuare hood reglabil. Pentru un inel de 120 dinți antrenat de un pinion de 15 dinți, reducerea geometrică este 8:1; opt ture ideale ale pinionului înseamnă o tură a inelului. Raportul exact împreună cu encoderul îți dă conversia în grade, iar jocul la reversare, abaterea radială a inelului și deformarea cadrului apar în măsurarea reală. Pentru un sector dințat al hood-ului, raportul local vine din diametrele de pas sau din numărul echivalent de dinți ai cercului complet. Sectorul limitează intervalul mecanic în care există angrenare.</p>
<p>Separă tensionatorul mecanic, care menține contactul curelei în intervalul documentat, de reglajul activ, care închide bucla pe unghi. Pune inelul pe un reazem adecvat, asigură alinierea și măsoară jocul în ambele sensuri. Verifică poziția de referință, limita mecanică, limita software și bucla de cabluri atunci când ansamblul se întoarce. Pentru homing și integrare transmite programării sensul, unitățile, limitele și ce se întâmplă cu mecanismul la pierdere de senzor. La un model autoajustabil, schimbarea direcției poate muta ramura întinsă, deci urmărește tensionatorul în ambele sensuri și la fiecare capăt.</p>
<h4>Imagini de referință</h4>
{{media-1}}
{{media-2}}
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/turrets/index.html">GM0 · turete</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html">GM0 · transmisii cu curea</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · manualul și actualizările BIOBUZZ</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/turrets/full-turret.html">Sursă imagine · Exemplu de turelă FTC 18219</a></li>
<li><a href="https://creativecommons.org/licenses/by-nc/2.0/">Licența imaginilor Game Manual 0</a></li>
<li><a href="{{lesson-transmisii}}">Axe, rulmenți, roți dințate, curele și lanț</a></li>
<li><a href="{{lesson-mecanisme}}">Șasiu, braț, lift și intake — proiectare mecanică</a></li>
<li><a href="{{lesson-lift}}">Ansambluri CAD — mates, cursă și interferențe</a></li>
</ul>'),
  ('manual', 'Competition Manual / Game Manual', 'f7945cb50bd3a9ff6741e6d959b7c1e1', '457a8fd20b2f9cdb86e23c13534717ca', '<!-- ftc-mechanisms-and-field-workshops -->
<h3>Predarea către mecanică și CAD înainte de concurs</h3>
<p>Folosește Competition Manual pentru limitele robotului, configurația de start, expansiune, actuatoare, cabluri, material și regulile de eveniment. Pentru dimensiunile și montajul terenului folosește modelul CAD oficial, Initial Field Element Assembly Guide, Event Field Setup Guide și Field Acceptance Checklist, fiecare la revizia valabilă. Notează regula și revizia pe desen, apoi verifică toleranța exactă pentru caracteristica testată. Bateria, căruciorul și sculele din pit se verifică prin procedurile aplicabile. Volumul de service și poziția mecanismului contează în utilizare, iar probele de autonomie se fac la nominal și la abaterile permise în condiții de antrenament. Lecția de teren include fișa de măsurare și exemplele exacte din checklist.</p>
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · manualul și actualizările BIOBUZZ</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/field">FIRST · resursele oficiale de teren</a></li>
<li><a href="{{lesson-teren}}">Din CAD în atelier — desen, BOM și prima piesă</a></li>
<li><a href="{{lesson-mecanisme}}">Șasiu, braț, lift și intake — proiectare mecanică</a></li>
</ul>');

create temporary table ftc_workshop_media (
  lesson_key text, ordinal integer, media_type text, title text, caption text, url text,
  primary key (lesson_key, ordinal)
) on commit drop;

insert into ftc_workshop_media values
  ('transmisii', 1, 'image', 'Configurație cu roți dințate FTC', 'Urmărește traseul de la intrare la ieșire. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/power-transmission/images/gears/11115-gear-dt.png'),
  ('lift', 1, 'image', 'Rutare continuă · retur', 'Separă traseul de retur de cel de extensie. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/linear-motion-guide/images/rigging/continuous-retraction.png'),
  ('lift', 2, 'image', 'Rutare în cascadă · extensie', 'Urmărește ancora fixă și rola care se deplasează. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/linear-motion-guide/images/rigging/cascade-extension.png'),
  ('lift', 3, 'image', 'Lift cu curea · FTC 7236', 'Identifică fuliile, ghidajele și prinderea bazei. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/linear-motion-guide/images/rigging/7236-belt-driven-elevator.jpg'),
  ('lift', 4, 'image', 'Tensionator de șnur · FTC 13075', 'Observă reglajul poziției și prinderea capătului. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/linear-motion-guide/images/tensioners/13075-string-tensioner.png'),
  ('mecanisme', 1, 'image', 'Intake cu tuburi flexibile', 'Vezi cum sunt distribuite elementele flexibile pe ax. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/active-intake/images/tubing-intake/8393-intake.png'),
  ('mecanisme', 2, 'image', 'Intake cu roți conforme', 'Compară poziția rolelor și zona de preluare. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/active-intake/images/compliant-wheel-intake/2856-intake.png'),
  ('flywheel', 1, 'image', 'Exemplu de turelă FTC 18219', 'Identifică baza și ansamblul rotativ. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/turrets/images/18219-turret.jpg'),
  ('flywheel', 2, 'image', 'Stivă de rulmenți la o turelă', 'Urmărește traseul prin care sunt susținute componentele. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/turrets/images/18219-bearing-stack.png');

create temporary table ftc_workshop_refs (
  lesson_key text, ordinal integer, title text, url text, source_type text
) on commit drop;

insert into ftc_workshop_refs values
  ('atelier', 10, 'GM0 · scule', 'https://gm0.org/en/latest/docs/hardware-components/tools-list.html', 'docs'),
  ('atelier', 20, 'FIRST · manualul și actualizările BIOBUZZ', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('materiale', 10, 'GM0 · ghid de materiale', 'https://gm0.org/en/latest/docs/custom-manufacturing/materials-guide.html', 'docs'),
  ('materiale', 20, 'GM0 · prelucrări', 'https://gm0.org/en/latest/docs/custom-manufacturing/machining.html', 'docs'),
  ('materiale', 30, 'FIRST · manualul și actualizările BIOBUZZ', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('motoare', 10, 'GM0 · catalog de motoare', 'https://gm0.org/en/latest/docs/power-and-electronics/motor-guide/motor-glossary.html', 'docs'),
  ('motoare', 20, 'goBILDA · catalog componente', 'https://www.gobilda.com/', 'docs'),
  ('motoare', 30, 'REV · catalog și ghiduri DUO', 'https://docs.revrobotics.com/docs/duo/help-and-how-to/build-guides', 'docs'),
  ('motoare', 40, 'FIRST · manualul și actualizările BIOBUZZ', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('transmisii', 10, 'Gates · identificarea profilurilor de curele', 'https://www.gates.com/content/dam/gates/home/knowledge-center/resource-library/operating-manuals/preventive-maintenance-manual-en.pdf', 'docs'),
  ('transmisii', 20, 'GM0 · angrenaje', 'https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/gears.html', 'docs'),
  ('transmisii', 30, 'GM0 · curele', 'https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html', 'docs'),
  ('transmisii', 40, 'FIRST · manualul și actualizările BIOBUZZ', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('lift', 10, 'GM0 · rutare continuă, cascadă și tensionare', 'https://gm0.org/en/latest/docs/common-mechanisms/linear-motion-guide/rigging.html', 'docs'),
  ('lift', 20, 'GM0 · glisiere telescopice și MiSUMI', 'https://gm0.org/en/latest/docs/common-mechanisms/linear-motion-guide/drawer-slides.html', 'docs'),
  ('lift', 30, 'GM0 · glisiere pe extruzii', 'https://gm0.org/en/latest/docs/common-mechanisms/linear-motion-guide/extrusion-slides.html', 'docs'),
  ('lift', 40, 'goBILDA · Viper de patru etaje cu curea', 'https://www.gobilda.com/4-stage-viper-slide-kit-belt-driven-336mm-slides/', 'docs'),
  ('lift', 50, 'goBILDA · montaj Viper cu șnur', 'https://www.gobilda.com/content/user_manuals/3210-0002-0004_assembly_instructions.min.pdf', 'docs'),
  ('lift', 60, 'goBILDA · montaj Viper cu curea', 'https://www.gobilda.com/content/user_manuals/3210-0004-0004_assembly_instructions.min.pdf', 'docs'),
  ('lift', 70, 'goBILDA · demonstrație de asamblare Viper', 'https://www.youtube.com/watch?v=TRyI8FNifdA', 'video'),
  ('mecanisme', 10, 'GM0 · tipuri de intake activ', 'https://gm0.org/en/latest/docs/common-mechanisms/active-intake/types-of-intakes.html', 'docs'),
  ('mecanisme', 20, 'GM0 · clești', 'https://gm0.org/en/latest/docs/common-mechanisms/passive-intake-claw.html', 'docs'),
  ('mecanisme', 30, 'goBILDA · roțile de intake și Boot Wheel', 'https://www.gobilda.com/intake-wheels/', 'docs'),
  ('mecanisme', 40, 'goBILDA · GripForce Gecko', 'https://www.gobilda.com/gripforce-gecko-wheel-14mm-bore-72mm-diameter-30a-durometer/', 'docs'),
  ('mecanisme', 50, 'FIRST · manualul și actualizările BIOBUZZ', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('teren', 10, 'FIRST · resursele oficiale de teren', 'https://ftc-resources.firstinspires.org/ftc/field', 'official'),
  ('teren', 20, 'FIRST · ghid inițial de asamblare', 'https://ftc-resources.firstinspires.org/ftc/field/initialfieldguide', 'official'),
  ('teren', 30, 'FIRST · Event Field Setup Guide', 'https://ftc-resources.firstinspires.org/ftc/field/eventfieldguide', 'official'),
  ('teren', 40, 'FIRST · Field Acceptance Checklist', 'https://ftc-resources.firstinspires.org/ftc/field/field-check', 'official'),
  ('teren', 50, 'FIRST · manualul și actualizările BIOBUZZ', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('teren', 60, 'Atlas · fișă CSV de măsurare și probe BIOBUZZ', 'https://ftcprogrammingatlas.com/downloads/cad-mechanical/biobuzz-field-test-matrix.csv', 'other'),
  ('cablare', 10, 'FIRST · manualul și actualizările BIOBUZZ', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('cablare', 20, 'HSE · controlul expunerii la fum de flux', 'https://www.hse.gov.uk/PuBns/indg249.htm', 'official'),
  ('cablare', 30, 'GM0 · conexiuni și cabluri', 'https://gm0.org/en/latest/docs/power-and-electronics/connectors-and-wires.html', 'docs'),
  ('flywheel', 10, 'GM0 · turete', 'https://gm0.org/en/latest/docs/common-mechanisms/turrets/index.html', 'docs'),
  ('flywheel', 20, 'GM0 · transmisii cu curea', 'https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html', 'docs'),
  ('flywheel', 30, 'FIRST · manualul și actualizările BIOBUZZ', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('flywheel', 40, 'Sursă imagine · Exemplu de turelă FTC 18219', 'https://gm0.org/en/latest/docs/common-mechanisms/turrets/full-turret.html', 'community'),
  ('manual', 10, 'FIRST · manualul și actualizările BIOBUZZ', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('manual', 20, 'FIRST · resursele oficiale de teren', 'https://ftc-resources.firstinspires.org/ftc/field', 'official');

create temporary table ftc_workshop_routes (
  lesson_key text primary key, public_id bigint unique, team_node_id bigint unique
) on commit drop;

insert into ftc_workshop_routes
select c.lesson_key, n.id, t.id
from ftc_workshop_lessons c
join public.atlas_nodes n on n.project_id='ftc-main' and n.title=c.title and n.content_format='html'
join public.atlas_team_nodes t on t.project_id=n.project_id and t.team_id=1
  and t.source_public_node_id=n.id and t.content_format='html';

do $apply$
declare
  lesson record;
  dest record;
  medium record;
  public_id bigint;
  team_media_id bigint;
  public_intro text;
  team_intro text;
  public_extension text;
  team_extension text;
  marker text;
  matches integer;
begin
  if (select count(*) from ftc_workshop_routes) <> (select count(*) from ftc_workshop_lessons)
  then raise exception 'Missing or conflicting FTC component lessons'; end if;

  for lesson in select c.*, r.public_id as node_id, r.team_node_id
                from ftc_workshop_lessons c join ftc_workshop_routes r using(lesson_key)
                order by r.public_id
  loop
    select content into strict public_intro from public.atlas_nodes
      where project_id='ftc-main' and id=lesson.node_id for update;
    select content into strict team_intro from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=lesson.team_node_id for update;

    if position('<!-- ftc-mechanisms-and-field-workshops -->' in public_intro) > 0
       and position('<!-- ftc-mechanisms-and-field-workshops -->' in team_intro) > 0
    then continue; end if;
    if md5(public_intro) is distinct from lesson.public_md5
       or md5(team_intro) is distinct from lesson.team_md5
    then raise exception 'Existing FTC lesson changed: %', lesson.title; end if;

    public_extension := lesson.extension;
    team_extension := lesson.extension;
    for dest in select * from ftc_workshop_routes loop
      marker := '{{lesson-'||dest.lesson_key||'}}';
      public_extension := replace(public_extension, marker, 'https://ftcprogrammingatlas.com/node/'||dest.public_id);
      team_extension := replace(team_extension, marker, 'https://ftcprogrammingatlas.com/#team-1-node-'||dest.team_node_id);
    end loop;
    for medium in select * from ftc_workshop_media where lesson_key=lesson.lesson_key order by ordinal loop
      insert into public.atlas_node_media(project_id,node_id,media_type,title,caption,external_url,sort_order)
      values('ftc-main',lesson.node_id,medium.media_type,medium.title,medium.caption,medium.url,300+medium.ordinal*10)
      returning id into public_id;
      insert into public.atlas_team_node_media(project_id,team_id,node_id,media_type,title,caption,external_url,sort_order)
      values('ftc-main',1,lesson.team_node_id,medium.media_type,medium.title,medium.caption,medium.url,300+medium.ordinal*10)
      returning id into team_media_id;
      insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
      values('ftc-main',1,'media',team_media_id,public_id);

      marker := '{{media-'||medium.ordinal||'}}';
      public_extension := replace(public_extension,marker,
        '<div data-atlas-embed="media" data-atlas-id="'||public_id||'"></div>');
      team_extension := replace(team_extension,marker,
        '<div data-atlas-embed="media" data-atlas-id="'||team_media_id||'"></div>');
    end loop;
    if public_extension like '%{{%' or team_extension like '%{{%'
    then raise exception 'Unresolved FTC component links: %', lesson.title; end if;

    insert into public.atlas_document_references(project_id,node_scope,public_node_id,title,url,source_type,sort_order)
    select 'ftc-main','public',lesson.node_id,r.title,r.url,r.source_type,r.ordinal
    from ftc_workshop_refs r
    where r.lesson_key=lesson.lesson_key and not exists (
      select 1 from public.atlas_document_references ref where ref.project_id='ftc-main'
        and ref.node_scope='public' and ref.public_node_id=lesson.node_id and ref.url=r.url
    );
    insert into public.atlas_document_references(project_id,node_scope,team_id,team_node_id,title,url,source_type,sort_order)
    select 'ftc-main','team',1,lesson.team_node_id,r.title,r.url,r.source_type,r.ordinal
    from ftc_workshop_refs r
    where r.lesson_key=lesson.lesson_key and not exists (
      select 1 from public.atlas_document_references ref where ref.project_id='ftc-main'
        and ref.node_scope='team' and ref.team_id=1 and ref.team_node_id=lesson.team_node_id and ref.url=r.url
    );

    update public.atlas_nodes set content=public_intro||E'\n'||public_extension
      where project_id='ftc-main' and id=lesson.node_id;
    update public.atlas_team_nodes set content=team_intro||E'\n'||team_extension,
      source_snapshot=public.atlas_public_source_snapshot('ftc-main',lesson.node_id)
      where project_id='ftc-main' and team_id=1 and id=lesson.team_node_id;
  end loop;
  select count(*) into matches from ftc_workshop_routes r
    join public.atlas_nodes n on n.project_id='ftc-main' and n.id=r.public_id
    join public.atlas_team_nodes t on t.project_id='ftc-main' and t.team_id=1 and t.id=r.team_node_id
    where position('<!-- ftc-mechanisms-and-field-workshops -->' in n.content)>0
      and position('<!-- ftc-mechanisms-and-field-workshops -->' in t.content)>0;
  if matches <> (select count(*) from ftc_workshop_lessons)
  then raise exception 'FTC components course was not updated in both scopes'; end if;
end
$apply$;

commit;

-- Open the existing CAD & Mechanical department in Global and InfotronX.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table cad_curriculum (
  key text primary key, title text unique, x integer, y integer,
  difficulty_id bigint, source text, body text
) on commit drop;

insert into cad_curriculum values
  ('atelier', 'Atelierul FTC — scule, siguranță și buget', 500, 1100, 1, 'https://gm0.org/en/latest/docs/hardware-components/tools-list.html', $atlas_doc$<h2>Atelierul FTC — cum alegi unealta după operație</h2>
<p>În prima zi exersezi pe o piesă de probă: identifici două filete, măsori o placă, montezi două profile și depistezi o prindere care are joc. Apoi vezi cine răspunde de scule, unde sunt piesele neconforme și cum se predă robotul. Lucrează cu robotul oprit, alimentarea deconectată și subansamblele mobile sprijinite înainte de intervenție. Arcurile întinse, curelele în tensiune și un lift ridicat pot păstra energie după oprire.</p>
<table><thead><tr><th>Operație</th><th>Ustensile și rostul lor</th><th>Exemplu FTC</th></tr></thead><tbody>
<tr><td>Trasare și măsurare</td><td>Marker fin, riglă metalică, echer, ruletă, șubler și calibre de filet. Un punctator marchează centrul unei viitoare găuri în materialul potrivit.</td><td>Confirmi dacă două suporturi au găurile la aceeași cotă față de margine.</td></tr>
<tr><td>Asamblare</td><td>Chei imbus cu vârf drept, biți hexagonali lungi, chei fixe și tubulare pentru piulițe, clichet mic și clește potrivit pentru siguranțe de ax.</td><td>Ții piulița pe partea din spate cu tubulara și controlezi șurubul cu imbusul. La șuruburi în locaș, verifici dacă bitul intră complet.</td></tr>
<tr><td>Imobilizare</td><td>Menghină pentru prindere la banc, cleme pentru tablă și bacuri moi pentru protejarea suprafețelor.</td><td>Fixezi profilul înainte de tăiere. Susții tabla pe o suprafață potrivită ca să nu se îndoaie în menghină.</td></tr>
<tr><td>Tăiere și finisare</td><td>Ferăstrău de metal, pilă cu mâner, debavurator, hârtie abrazivă și perie pentru așchii.</td><td>După scurtarea unui profil, marginea trebuie să poată trece pe lângă cablu fără să-i taie izolația.</td></tr>
<tr><td>Găurire și filete</td><td>Mașină de găurit, burghie adecvate materialului, tarod cu suport, dispozitiv de fixare și, dacă atelierul are, mașină de găurit cu coloană.</td><td>La o placă, gaura pentru trecerea unui șurub și gaura pregătită pentru tarod au diametre diferite. Alegi din tabelul filetului și al clasei de montaj.</td></tr>
</tbody></table>
<h3>Șurubelniță electrică, mașină de găurit și impact</h3>
<p>Cu șurubelnița manuală simți cel mai bine când filetul a prins. Cu una electrică economisești timp la șuruburi lungi și repetate. Pornește primele rotații manual, apoi folosește viteza mică și, dacă scula are ambreiaj, setarea joasă pentru apropiere. Fă strângerea finală după specificația ansamblului. Numerele de pe ambreiaj sunt trepte, iar valoarea în N·m depinde de sculă și regim. O mașină de găurit este mai grea și poate aplica mult mai mult cuplu. O mașină cu impact livrează impulsuri și poate deteriora rapid șuruburi mici sau filete în aluminiu.</p>
<p><strong>Trei motive pentru care „dă în gol”.</strong> Dacă auzi clicuri și bitul se oprește, poate patina ambreiajul. Dacă bitul se învârte, dar șurubul stă, verifică dimensiunea bitului și amprenta capului. Dacă șurubul se rotește continuu fără apropierea pieselor, urmărește dacă se învârte piulița sau dacă filetul e smuls. Oprește scula și identifică problema cu unealta manuală înainte de a crește treapta.</p>
<h3>Coș de scule pentru un banc de probă</h3>
<p>Repere de preț din România, verificate în listările consultate pe 5 decembrie 2026. Sumele sunt pentru câte o bucată, fără transport. Prețul și disponibilitatea pot depinde de magazin. Mentorul alege echipamentul de protecție după operație și marcajul produsului. La mașini rotative, fixează piesa, strânge părul și ține mănușile, bijuteriile și hainele largi departe de ax. Folosește utilajele doar după instruire și conform regulilor atelierului.</p>
<table><thead><tr><th>Produs</th><th>Preț reper</th><th>Când îl iei</th></tr></thead><tbody>
<tr><td><a href="https://www.dedeman.ro/ro/set-7-chei-hexagonale-dupu-4210-1-5-8-mm/p/7014403">Set imbus Dupu 4210</a></td><td>19,99 lei</td><td>Primul set ieftin. Compară dimensiunile incluse cu amprentele din kit, mai ales dacă ai șuruburi imperiale.</td></tr>
<tr><td><a href="https://www.dedeman.ro/ro/subler-mecanic-lumytools-lt15110-inox-scala-0-150-mm-precizie-0-02-mm/-m/p/7003719">Șubler mecanic Lumytools LT15110, 150 mm</a></td><td>74,90 lei</td><td>Exterior, interior și adâncime. Alternativă: <a href="https://www.dedeman.ro/ro/subler-digital-lumytools-lt15240-inox-scala-0-150-mm-precizie-0-02-mm/-m/p/7005003">LT15240 digital</a>, 161 lei în listare.</td></tr>
<tr><td><a href="https://www.dedeman.ro/ro/ochelari-de-protectie-easy-touch-policarbonat-incolor/p/1074558">Ochelari Easy Touch</a></td><td>8,66 lei</td><td>Reper de preț per persoană. Confirmă că protecția declarată se potrivește riscului real al operației.</td></tr>
<tr><td><a href="https://www.dedeman.ro/ro/pila-pentru-metal-plata-semifina-mob-0900200201-200-mm/p/7004417">Pilă plată MOB, 200 mm</a></td><td>28,60 lei</td><td>Pentru muchii și finisare. Verifică dacă trebuie adăugat mâner.</td></tr>
<tr><td><a href="https://www.dedeman.ro/ro/minifierastrau-pentru-taiere-universala-pilana-hh-01-300-mm/p/1051350">Miniferăstrău Pilana HH-01</a></td><td>17,01 lei</td><td>Pentru tăieri ocazionale. Pentru utilizare frecventă verifică un cadru rigid, pânza și accesul.</td></tr>
<tr><td><a href="https://www.dedeman.ro/ro/menghina-de-banc-holzer-109/1289-100-mm/p/1074762">Menghină Holzer 109/1289, 100 mm</a></td><td>144,99 lei</td><td>Dacă bancul nu are deja o menghină. Verifică prinderea pe banc și dacă bacurile pot fi protejate.</td></tr>
<tr><td><a href="https://www.dedeman.ro/ro/surubelnita-electrica-skil-sd1e2714vl-cu-1-acumulator-4-v-mandrina-hexagon-1/4-240-rpm-cu-accesorii/p/1117199">Șurubelniță electrică SKIL SD1E2714VL</a></td><td>124,90 lei</td><td>Opțională la montaj repetitiv. Prinderea de 1/4″ desemnează coada bitului. Vârful bitului trebuie ales separat după șuruburile robotului.</td></tr>
</tbody></table>
<p>Primele cinci repere însumează <strong>149,16 lei</strong>. Cu menghina ajungi la <strong>294,15 lei</strong>, iar cu șurubelnița electrică la <strong>419,05 lei</strong>. Acesta e un coș demonstrativ pentru un banc, cu o pereche de ochelari. Bugetul complet depinde de numărul de elevi, sculele deja disponibile, mânere, biți, prinderi și consumabile. Împrumutați întâi sculele rare de la atelierul școlii și cumpărați dubluri pentru imbusurile și tubularele folosite zilnic.</p>
<p><a href="https://gm0.org/en/latest/docs/hardware-components/tools-list.html">Game Manual 0 · lista de scule</a> · <a href="https://www.osha.gov/etools/woodworking/production/machines-tools/drill-press">OSHA · lucrul cu mașina de găurit cu coloană</a> · <a href="{{masurare}}">Continuă cu măsurarea unei piese</a></p>$atlas_doc$),
  ('masurare', 'Șublerul, măsurarea și toleranțele', 1000, 1100, 1, 'https://gm0.org/en/latest/docs/hardware-components/tools-list.html', $atlas_doc$<h2>Șublerul și măsurarea care intră în CAD</h2>
<p>Șublerul măsoară diametre exterioare, dimensiuni interioare, trepte și adâncimi. Are fălci mari pentru exterior, fălci mici pentru interior și o tijă care iese la capăt pentru adâncime. O riglă e bună pentru lungimea profilului. Șublerul te ajută când trebuie să deosebești un ax de 6 mm de unul de 1/4″ (6,35 mm). Pentru toleranțe pe care șublerul nu le poate verifica suficient de bine, alegi un instrument adecvat, de exemplu un micrometru sau un calibru potrivit.</p>
<ol><li>Curăță suprafețele, adu fălcile împreună ușor și verifică zero. La digital confirmă milimetrii.</li><li>Alege fălcile potrivite și aliniază instrumentul cu dimensiunea. Un șubler ținut oblic poate raporta altă valoare, iar strângerea prea mare deformează plasticul.</li><li>Măsoară de câteva ori și din poziții diferite. La un ax, compară două orientări și două secțiuni. Dacă valorile se schimbă, investighează ovalitatea, bavurile sau tehnica de citire.</li><li>Notează nominalul din desen, valorile măsurate, instrumentul și concluzia. De exemplu: „nominal 8 mm, citiri 7,98 / 7,99 / 7,99 mm”. Verifică toleranța piesei înainte să o respingi.</li></ol>
<h3>Nonier, rezoluție și toleranță</h3>
<p>La un șubler cu nonier de 0,02 mm, ultima gradație de pe rigla principală din stânga zeroului nonierului îți dă milimetrii întregi. Dacă sunt 12 mm și a 17-a gradație a nonierului este cea care se aliniază, citești 12 + 17 × 0,02 = 12,34 mm. La digital citești direct valoarea. Ultima zecimală arată rezoluția afișajului. Verificarea unui ajustaj cere și informații despre acuratețea instrumentului și tehnica de măsurare.</p>
<table><thead><tr><th>Caz</th><th>Cum verifici</th></tr></thead><tbody>
<tr><td>Distanța între centrele a două găuri de același diametru</td><td>Măsori diametrul D și distanța totală E dintre marginile exterioare opuse, pe linia centrelor. Distanța centrelor este E − D. De exemplu 21,3 − 5,3 = 16,0 mm. Pentru diametre diferite scazi suma razelor.</td></tr>
<tr><td>Ax 7,98 mm și alezaj 8,05 mm</td><td>Joc diametral 0,07 mm. În modelul concentric ideal, diferența dintre raze este 0,035 mm. Pentru prindere reală contează datele din desen și abaterile ambelor piese.</td></tr>
<tr><td>Gaură de trecere și filet M4</td><td>Găurile cu diametru apropiat nu au aceeași funcție. Identifici filetul cu un calibru de pas și o piesă etalon. Șublerul singur îți oferă doar o indicație de diametru.</td></tr>
<tr><td>Cadru nominal dreptunghiular</td><td>Compari laturile, colțurile și diagonalele. Dacă diagonalele unui cadru cu laturile opuse paralele diferă, cadrul e strâmb. Măsoară din aceleași repere.</td></tr>
</tbody></table>
<p><strong>Probă de atelier.</strong> Măsoară trei distanțiere, grosimea unei table și adâncimea unei găuri oarbe. Apoi compară două găuri măsurând din aceeași muchie de referință. Predă un tabel cu nominal, trei citiri, abatere și o fotografie care arată de unde ai măsurat.</p>
<p><a href="https://gm0.org/en/latest/docs/hardware-components/tools-list.html">Game Manual 0 · instrumente de atelier</a> · <a href="{{filete}}">Cum alegi șurubul și prinderea</a> · <a href="{{cad}}">Cotează apoi piesa în CAD</a></p>$atlas_doc$),
  ('filete', 'Șuruburi, piulițe, șaibe și strângere', 1500, 790, 1, 'https://media.bossard.com/-/media/bossard-group/website/documents/technical-resources/en/f_047_en.pdf', $atlas_doc$<h2>Șurubul, piulița și șaiba au funcții diferite</h2>
<p>Un șurub tras în filet întinde ușor corpul lui și comprimă piesele între cap și piuliță sau filetul din piesă. Această forță inițială se numește <strong>preîncărcare</strong>. Imaginați-vă două plăci pe care le strângi cu mâna înainte să încerci să le deplasezi lateral. Strângerea mai mare crește rezistența la alunecare până la limitele suprafețelor și ale pieselor. Dacă sarcina depășește frecarea, șurubul poate ajunge să apese pe pereții găurii. Pentru poziționare precisă pot fi necesare un umăr, un știft sau o geometrie de ghidare.</p>
<table><thead><tr><th>Piesă</th><th>De ce o folosești</th><th>Ce verifici</th></tr></thead><tbody>
<tr><td>Șurub cu cap cilindric / bombat / înecat</td><td>Acces cu scula, profil redus sau cap la nivelul feței.</td><td>Capul înecat cere locaș potrivit și material suficient sub el. Un cap mic poate presa prea tare plasticul.</td></tr>
<tr><td>Piuliță normală și autoblocantă</td><td>Piulița oferă filet când ai gaură de trecere. Inserția din nylon sau un alt sistem de blocare crește rezistența la rotire.</td><td>Înfiletare completă în zona activă a piuliței conform specificației. Dacă blocarea s-a degradat, înlocuiește piesa.</td></tr>
<tr><td>Șaibă plană sau lată</td><td>Distribuie sarcina pe o zonă mai mare și protejează fața piesei. Poate acoperi o fantă dacă diametrul și rigiditatea sunt potrivite.</td><td>Sub o placă moale o șaibă lată poate reduce imprimarea. Șaiba plană singură nu asigură blocarea filetului.</td></tr>
<tr><td>Distanțier și standoff</td><td>Distanțierul fixează distanța; standoff-ul poate avea filet pentru montaj la unul sau ambele capete.</td><td>Lungimea, rigiditatea și contactul pe fețele potrivite. Un teanc improvizat de șaibe poate produce o cotă greu de repetat.</td></tr>
<tr><td>Set screw și butuc de strângere</td><td>Un șurub fără cap apasă pe ax. Un butuc de strângere prinde circumferința prin comprimare.</td><td>Profilul axului, planul pentru set screw dacă există, accesul bitului și manualul componentei.</td></tr>
<tr><td>Inserție filetată / piuliță captivă</td><td>Permite demontări repetate ale unei piese cu material slab sau cu acces limitat.</td><td>Geometria recomandată de fabricant, sprijinul în material și rezistența la smulgere sau rotire.</td></tr>
</tbody></table>
<h3>Ce înseamnă M4 × 0,7 × 12 și cum alegi lungimea</h3>
<p>M4 este diametrul nominal de 4 mm, 0,7 mm este pasul, iar 12 mm lungimea nominală. La capurile proeminente lungimea se măsoară uzual sub cap. La cele înecate intră de regulă și capul. Verifică fișa produsului. Un M4 și un șurub apropiat în inci pot începe să intre și apoi să agațe. Nu forța. Compară atât diametrul, cât și pasul.</p>
<p>Adună grosimile pieselor, șaibele și grosimea piuliței sau angajarea necesară în filet. Exemplu didactic: două plăci de 2 și 3 mm, două șaibe de 0,8 mm și o piuliță de 4 mm consumă 10,6 mm. Un șurub de 12 mm lasă teoretic 1,4 mm la capăt, înainte de a verifica geometria reală și inserția de blocare. Într-o gaură oarbă verifică și adâncimea utilă. Șurubul poate atinge fundul și da impresia că a strâns, cu piesa încă liberă.</p>
<h3>Cât strângi și cum diagnostichezi o îmbinare</h3>
<p>Folosește cuplul furnizorului pentru combinația material–șurub–filet și pentru condiția de montaj specificată. Un tabel pentru șurub de oțel într-o piuliță de oțel nu poate fi transferat direct la o gaură filetată în aluminiu, plastic imprimat sau un hub. O mare parte din cuplul aplicat se pierde în frecare, iar lubrifierea sau tratamentul filetului pot schimba mult preîncărcarea. Dacă documentația lipsește, cere atelierului o metodă de validare pe piese de probă înaintea unei prinderi critice.</p>
<ul><li><strong>Se învârte în gol:</strong> piulița se rotește odată cu șurubul, filetul e deteriorat sau inserția s-a desprins. Desfaci, inspectezi și înlocuiești piesa cu filetul sau inserția deteriorată.</li><li><strong>Se blochează de la prima tură:</strong> verifici alinierea, pasul și eventualele bavuri. Începi manual.</li><li><strong>Strâns și încă are joc:</strong> caută șurub ajuns la fund, piesă deformată, șaibă care intră în fantă, set screw pe profil nepotrivit sau distanțier prea lung.</li><li><strong>Se slăbește după rulare:</strong> verifică alunecarea pieselor, apoi metoda de retenție recomandată și urmele martor. Marchează relativ capul și piesa după verificare, pentru a putea observa rotația la următoarea inspecție.</li></ul>
<p><strong>Probă.</strong> Pe un ansamblu de exercițiu compară o gaură traversantă cu piuliță și o gaură oarbă filetată. Alege lungimea cu șublerul și arată cum deosebești fizic o prindere lipită de una care a ajuns la fund.</p>
<p><a href="https://media.bossard.com/-/media/bossard-group/website/documents/technical-resources/en/f_047_en.pdf">Bossard · preîncărcare, cuplu și frecare</a> · <a href="{{kituri}}">Prinderi și componente în kiturile FTC</a></p>$atlas_doc$),
  ('kituri', 'goBILDA, REV DUO și piesele mecanice FTC', 2000, 790, 1, 'https://gm0.org/ro/latest/docs/hardware-components/kit-and-hardware-guide/', $atlas_doc$<h2>goBILDA, REV DUO și piesele pe care le vezi pe banc</h2>
<p>Un kit îți dă un sistem de dimensiuni. Compatibilitatea înseamnă să coincidă găurile, axele, suprafețele de sprijin și locul pentru montaj. O echipă poate folosi componente din mai multe sisteme, dacă există interfața potrivită și dacă piesele îndeplinesc cerințele sezonului.</p>
<table><thead><tr><th>Ce vezi</th><th>În goBILDA</th><th>În REV DUO</th></tr></thead><tbody>
<tr><td>Structură</td><td>Profile precum 1120 U-Channel, plăci, console și un tipar de găuri repetabil. Descarcă desenul SKU-ului exact înainte să proiectezi o placă.</td><td>Extrudare de 15 mm cu fante și suporturi repoziționabile. Documentația arată utilizarea șuruburilor M3 cu cap hexagonal în slot.</td></tr>
<tr><td>Prinderi</td><td>În multe componente găsești M4. Citește desenul și distinge găurile de trecere de cele filetate.</td><td>Fixări M3 specifice ecosistemului. Orientează corect capul și păstrează accesul pentru cheie.</td></tr>
<tr><td>Axe și transmisie</td><td>Există produse pentru axul 8 mm REX. REX are profil rotunjit specific, astfel încât alegi explicit ax, butuc și rulment compatibile.</td><td>5 mm hex este întâlnit în sistemul DUO. Verifică ax, rulment, butuc și tipul de pinion sau fulie.</td></tr>
<tr><td>Primul montaj</td><td><a href="https://www.gobilda.com/ftc-starter-kit-2026-2027-season/">FTC Starter Kit 2026–2027</a> are lista exactă de piese și legături la documentație.</td><td><a href="https://docs.revrobotics.com/duo-build/ftc-starter-kit-chain-drivetrain">Ghidul REV pentru șasiu cu lanț</a> arată piesele și ordinea de asamblare.</td></tr>
</tbody></table>
<h3>Dicționar de piese cu exemple</h3>
<ul><li><strong>Profil U</strong>: trei fețe dintr-o singură piesă, folosit ca traversă sau suport. <strong>Placa</strong> este plană și poate lega două elemente pe aceeași față.</li><li><strong>Gusset și colțar</strong>: rigidizează o îmbinare și răspândesc prinderile la o distanță mai mare. Prinderea într-un singur punct poate lăsa ansamblul să pivoteze.</li><li><strong>Ax</strong>: suportă sau transmite rotația. <strong>Butucul</strong> leagă axul de o roată, fulie, braț sau disc. <strong>Cuplajul</strong> leagă două axe și se alege după diametru, profil și abaterea permisă.</li><li><strong>Rulment</strong>: ghidează rotația cu elemente de rostogolire. <strong>Bucșa</strong> ghidează prin suprafețe de alunecare. Poziționează corect sarcina și sprijină componenta după fișa ei.</li><li><strong>Colier de ax, E-clip și distanțier</strong>: controlează poziția pe lungimea axului. Un rulment poate ghida rotația și totuși să permită axului să migreze dacă retenția axială lipsește.</li><li><strong>Pinion de lanț</strong> lucrează cu lanț, <strong>fulia dințată</strong> cu o curea de profil potrivit, iar <strong>roata dințată</strong> angrenează direct cu altă roată. Un diametru asemănător nu garantează compatibilitatea.</li></ul>
<p><strong>Combinare de kituri.</strong> Vrei un profil REV prins pe un cadru goBILDA. Desenează o placă de adaptare cu ambele tipare de găuri, acces la capete și spațiu pentru chei. Dacă două găuri se apropie prea mult, mută adaptorul sau schimbă geometria. Înainte de fabricație, imprimă un șablon la 1:1, verifică-l pe piese și măsoară dacă imprimanta a păstrat scara.</p>
<p>Începe alegerea ecosistemului de la ce ai deja, piese de schimb, scule și termen de aprovizionare. Compară inventarul și documentația actuală pentru REV, goBILDA, Studica, AndyMark, TETRIX sau fabricație proprie. Validează fiecare componentă critică în manualul sezonului, în special reguli de construcție, piese admise, dimensiuni și inspecție.</p>
<p><a href="https://gm0.org/ro/latest/docs/hardware-components/kit-and-hardware-guide/">Game Manual 0 · ghidul kiturilor</a> · <a href="https://docs.revrobotics.com/duo-build/structure/intro/15mm-extrusion">REV · profilul de 15 mm</a> · <a href="https://www.gobilda.com/8mm-rex-shaft-starter-pack/">goBILDA · axe REX</a> · <a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · manualul sezonului</a> · <a href="{{transmisii}}">Alege transmisia</a></p>$atlas_doc$),
  ('transmisii', 'Axe, rulmenți, roți dințate, curele și lanț', 2500, 790, 2, 'https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/index.html', $atlas_doc$<h2>De la motor la roată — axe și transmisii</h2>
<p>Urmărește trei trasee pe mecanism. Cuplul pleacă din motor spre sarcină. Forțele se închid prin axe, rulmenți, plăci și șasiu. Poziția fiecărei piese este ținută prin umeri, distanțiere, siguranțe sau coliere. Poți avea cuplu transmis corect, dar un ax care se plimbă lateral din cauza retenției lipsă.</p>
<table><thead><tr><th>Transmisia</th><th>Când te ajută</th><th>Ce cauți când apar probleme</th></tr></thead><tbody>
<tr><td>Directă</td><td>Puține piese și răspuns simplu. Poate include un cuplaj și ax susținut independent.</td><td>Poți încărca lateral axul reductorului peste ce permite furnizorul. Un montaj forțat poate strica alinierea.</td></tr>
<tr><td>Roți dințate</td><td>Transmit mișcare între axe apropiate. O pereche simplă schimbă sensul de rotație.</td><td>Modul sau diametral pitch incompatibil, distanță între axe eronată, joc prea mic sau dinți care sar sub sarcină.</td></tr>
<tr><td>Curea dințată</td><td>Axe la distanță, cu rulare lină când profilul și tensiunea sunt potrivite.</td><td>Fulia și cureaua trebuie să aibă același profil și pas. Tensiunea prea mare încarcă rulmenții, iar tensiunea prea mică poate duce la sărit de dinți.</td></tr>
<tr><td>Lanț și pinioane</td><td>Traseu adaptabil și transfer între axe separate, inclusiv în prototipuri care își schimbă dimensiunile.</td><td>Pas, alinierea pinioanelor, lungime, uzură, tensiune și acces la verificare. Menține zona de angrenare protejată.</td></tr>
</tbody></table>
<p>Definește raportul de reducere i ca viteza la intrare împărțită la viteza la ieșire. Pentru pinion conducător de 15 dinți și condus de 45, i = 3. La 300 rpm intrare, ieșirea are 100 rpm. Cuplul ideal se triplează, iar cuplul real este aproximativ cuplul de intrare × 3 × randamentul transmisiei în punctul de lucru. La o roată de rază 0,048 m, 100 rpm înseamnă aproximativ 0,503 m/s la periferie. Pe teren apar alunecare și deformări.</p>
<p><strong>Sprijinul axului.</strong> Un ax în consolă mută sarcina departe de sprijin. La 30 N aplicați la 50 mm de suport, momentul este 1,5 N·m. La 20 mm, pentru aceeași forță, devine 0,6 N·m. Mutarea roții mai aproape de rulment sau sprijinul pe două laturi poate reduce flexarea. Când strângerea cadrului face axul să se rotească greu, urmărește coaxialitatea rulmenților. Confirmă și că distanțierul atinge inelul pentru care a fost proiectat, fără să frece pe partea care se mișcă relativ.</p>
<p><strong>Când motorul se aude, dar roata nu merge:</strong> pune semne de referință pe ax și butuc și verifică la o probă controlată. Dacă se deplasează unul față de celălalt, investighează prinderea. Dacă ambii se mișcă dar ieșirea se oprește la inversare, măsoară intervalul mort din reductor, dinți și restul transmisiei. Dacă mișcarea e grea și fără sarcină, verifică mai întâi alinierea și tensiunea. Notează locul unde se pierde mișcarea, apoi corectează o singură cauză.</p>
<p><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/index.html">Game Manual 0 · comparația transmisiilor</a> · <a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html">Curele</a> · <a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/chain.html">Lanțuri</a> · <a href="{{mecanisme}}">Aplică transmisia la un mecanism</a></p>$atlas_doc$),
  ('mecanisme', 'Șasiu, braț, lift și intake — proiectare mecanică', 3000, 790, 2, 'https://gm0.org/en/latest/docs/common-mechanisms/linkages.html', $atlas_doc$<h2>Șasiu, braț, lift și intake — proiectează după cerință</h2>
<p>Scrie o funcție ca test. Un exemplu: „ridică o sarcină de 0,8 kg la cota cerută și o coboară controlat în 10 repetări”. Separă timpul, precizia și rata de reușită. Apoi alegi mecanismul după geometrie, spațiu și resurse, iar motorul după punctul de lucru.</p>
<table><thead><tr><th>Mecanism</th><th>Ce verifici înainte de asamblare</th><th>Probă utilă</th></tr></thead><tbody>
<tr><td>Șasiu</td><td>Diagonale, planeitate, poziția roților și rigiditatea la răsucire. Bateria și componentele grele influențează centrul de masă.</td><td>Verifică dacă toate roțile ating planul și dacă traseul rămâne repetabil cu robotul complet încărcat.</td></tr>
<tr><td>Braț rotativ</td><td>Cuplul la unghiul defavorabil, poziția centrului de masă, opritoare, cabluri și ce spațiu mătură brațul.</td><td>Măsoară abaterea la capăt cu brațul orizontal, cu greutate și fără. La 0,8 kg la 0,30 m, sarcina singură dă aproximativ 2,35 N·m static.</td></tr>
<tr><td>Lift liniar</td><td>Paralelismul șinelor, sarcina în consolă, jocul dintre etaje, ghidarea și accesul la service.</td><td>Compară curentul și viteza fără sarcină și cu sarcină. Dacă se blochează într-o zonă fixă, verifică geometria locală înainte de tuning.</td></tr>
<tr><td>Intake și ghidaj</td><td>Pe unde intră piesa în unghi și ce se întâmplă dacă intră două sau se schimbă sarcina. Păstrează acces la deblocare conform regulilor.</td><td>Notează 20 de intrări din poziții stabilite. Calculează reușite din total, durată și tipul fiecărui blocaj.</td></tr>
<tr><td>Paralelogram și legături articulate</td><td>Poziția pivoților, pozițiile cu transmisie slabă, joc și volumul măturat complet.</td><td>Trasează poziția efectorului pentru mai multe unghiuri. O piesă care intră în șasiu la mijlocul cursei poate părea legală la ambele capete.</td></tr>
</tbody></table>
<p><strong>Stabilitate pe înțeles.</strong> Marchează poligonul de sprijin al roților și proiectează centrul de masă pe sol. Apropierea proiecției de o muchie reduce marja statică. La accelerare, frânare și contact apar efecte dinamice, așa că probezi cu sarcina și traiectoriile reale. Între un lift mai rapid și un robot care se înclină puternic, măsoară durata efectivă a ciclului cu accelerații pe care drive team le poate controla.</p>
<p><strong>Proiect.</strong> Comparați două rapoarte de transmisie pentru același mecanism de probă sau două poziții ale bateriei pentru același șasiu. Înghețați restul geometriei. Definiți criteriile înainte, rulați aceeași secvență, scrieți ce câștigați și ce pierdeți și documentați decizia în Atlas sau dosarul de inginerie.</p>
<p><a href="https://gm0.org/ro/latest/docs/common-mechanisms/drivetrains/index.html">Game Manual 0 · drivetrain</a> · <a href="https://gm0.org/en/latest/docs/common-mechanisms/linkages.html">Game Manual 0 · legături articulate</a> · <a href="{{cad}}">Modelează mecanismul în CAD</a></p>$atlas_doc$),
  ('materiale', 'Tablă, profile, imprimare 3D și fabricație', 1500, 1430, 1, 'https://www.osha.gov/etools/woodworking/production/machines-tools/drill-press', $atlas_doc$<h2>Tablă, profil, plastic imprimat și fabricație</h2>
<p>Tablă înseamnă un semifabricat de grosime mică față de celelalte dimensiuni. Poate fi din oțel sau aluminiu, iar rolul, rigiditatea, tăierea și îndoirea depind de aliaj, stare și grosime. Profilul are secțiune repetată de-a lungul lungimii. Îndoirea unei margini a unei plăci metalice creează o aripă: muți material față de axa neutră și, pentru direcția relevantă, poți crește rigiditatea fără să crești grosimea peste tot.</p>
<table><thead><tr><th>Material și formă</th><th>Unde ajută pe robot</th><th>Întrebare înainte de fabricație</th></tr></thead><tbody>
<tr><td>Profil de aluminiu</td><td>Șasiu, traverse, brate sau rigidizări ușoare.</td><td>La ce secțiune intră forța și cum ajunge în celelalte piese? Poți schimba o traversă fără să desfaci robotul complet?</td></tr>
<tr><td>Tablă de aluminiu sau oțel</td><td>Plăci, suporturi îndoite, montaj. Oțelul poate fi util local când rigiditatea sau uzura justifică masa.</td><td>Ce aliaj și grosime cere piesa? Cum influențează găurile, raza de îndoire, marginea și planeitatea rezistența?</td></tr>
<tr><td>Policarbonat</td><td>Panouri de protecție, ghidaje și probe unde vrei vizibilitate.</td><td>Unde apasă șaibele și unde poate începe deformarea? Păstrează spațiu pentru dilatare și montaj.</td></tr>
<tr><td>Piesă imprimată 3D</td><td>Distanțier, suport de senzor, ghidaj sau șablon. Unele piese funcționale pot folosi imprimarea după probe specifice.</td><td>În ce direcție solicitarea desparte straturile? Poate presa șurubul plasticul în timp? Cum se schimbă la căldură și repetare?</td></tr>
</tbody></table>
<h3>Când tai, când găurești și când schimbi procesul</h3>
<p>Pentru o piesă unică, folosește kitul sau un șablon de trasaj dacă precizia obținută este suficientă. Pentru plăci repetate compară ghidajele, decuparea CNC sau un serviciu extern. Cere furnizorului toleranțele efective, materialele acceptate, raza colțurilor interioare și cerințe pentru desen. În sheet metal, piesa desfășurată depinde de rază, sculă, grosime și compensarea îndoirii. Folosește o mică probă de îndoire înainte de lot. Pentru inserții și găuri imprimate, testează cupoane cu câteva dimensiuni în orientarea și materialul final.</p>
<p><strong>De ce se debavurează.</strong> Bavura poate tăia cabluri, poate împiedica două fețe să stea plan și poate schimba măsurarea. Inspectează vizual și verifică montajul pe o piesă martor după finisare. Atelierul stabilește mașina, prinderea și echipamentul de protecție pentru material. Pentru găurire fixează piesa la banc. Înainte de măsurători, reglaje și îndepărtarea așchiilor, oprește utilajul conform instrucțiunilor sale.</p>
<p><strong>Exemplu de decizie.</strong> Un suport pentru senzor a flexat în test. Compară aceeași piesă cu o aripă îndoită și cu un colțar de kit. Filmează deplasarea capătului la aceeași forță și verifică timpul de înlocuire. Un al doilea test trece cablul prin cursa mecanismului ca să vezi dacă rigidizarea i-a blocat traseul.</p>
<p><a href="https://gm0.org/en/latest/docs/design-skills/cad.html">Game Manual 0 · proiectare și modele de fabricație</a> · <a href="https://www.osha.gov/etools/woodworking/production/machines-tools/drill-press">OSHA · prinderea piesei la găurire</a> · <a href="{{desen}}">Desenul de fabricație și prima piesă</a></p>$atlas_doc$),
  ('cad', 'CAD parametric — schiță, cote și prima piesă', 2000, 1430, 1, 'https://gm0.org/en/latest/docs/design-skills/cad.html', $atlas_doc$<h2>CAD parametric — prima placă desenată de la un reper</h2>
<p>CAD înseamnă proiectare asistată de calculator. Modelezi intenția de proiectare: ce suprafață rămâne reper, ce distanță trebuie păstrată când schimbi o cotă și ce piesă trebuie să se potrivească în ansamblu. Folosește Onshape, Autodesk Fusion sau pachetul CAD agreat de echipă. Planurile educaționale depind de eligibilitate. Verifică și cine poate vedea fișierele în planul ales, mai ales dacă proiectul echipei trebuie să rămână privat.</p>
<ol><li><strong>Parametrii:</strong> placa exemplu are 80 × 40 × 3 mm. Găurile sunt de trecere în exercițiu, Ø4,5 mm, cu centre la (12, 12) și (68, 12) mm față de colțul de referință. Pentru o piesă reală verifică standardul de joc și disponibilitatea procesului.</li><li><strong>Schița:</strong> fixează originea la colțul pe care îl va folosi atelierul și constrânge laturile orizontal/vertical. Cotează lățimea și înălțimea. Definește poziția și diametrul fiecărei găuri.</li><li><strong>Intenția:</strong> dacă distanța față de margine trebuie să rămână 12 mm la ambele capete, cotează a doua gaură față de muchia dreaptă sau exprimă poziția ca lățime − 12. Dacă găurile trebuie compatibile cu un profil existent, păstrează în schimb distanța dintre centre ca parametru.</li><li><strong>Solidul:</strong> extrudează 3 mm și folosește Hole sau o extrudare de eliminare pentru găuri traversante. Modelează racordurile sau teșiturile după funcția lor și după procesul ales.</li><li><strong>Proba:</strong> schimbă lățimea la 90 mm. La montaj simetric, a doua gaură ajunge la x = 78 mm, iar prima rămâne la x = 12 mm. La un tipar fix de 56 mm, ambele găuri pot rămâne la x = 12 și x = 68.</li></ol>
<p><strong>De ce nu îngheață desenul unde trebuie.</strong> O schiță sub-constrânsă are grade de libertate: o linie încă se poate deplasa sau roti. O schiță redundantă impune aceeași relație prin mai multe căi. De exemplu, lungimea de 80, cele două margini de 12 și distanța dintre centre de 56 închid deja același lanț de cote. Ține ca referință dimensiunea calculată și lasă cote conducătoare doar pentru cerințele reale.</p>
<p><strong>Probă.</strong> Derivează două versiuni ale plăcii, una cu margini constante și una cu distanță constantă între găuri. Salvează o revizie, apoi schimbă lățimea în fiecare. Predă capturi cu schițele complet definite și explică de ce noua piesă vine sau nu pe profilul existent.</p>
<p><a href="https://gm0.org/en/latest/docs/design-skills/cad.html">Game Manual 0 · CAD în FTC</a> · <a href="https://www.onshape.com/en/education/plans?content_download_source=Onshape_blog">Onshape · planuri educaționale</a> · <a href="https://www.autodesk.com/support/technical/article/caas/sfdcarticles/sfdcarticles/Is-there-a-free-version-of-Autodesk-Fusion.html">Autodesk · acces Fusion</a> · <a href="{{ansamblu}}">Montează componentele în ansamblu</a></p>$atlas_doc$),
  ('ansamblu', 'Ansambluri CAD — mates, cursă și interferențe', 2500, 1430, 2, 'https://cad.onshape.com/help/Content/Assembly/mates.htm', $atlas_doc$<h2>Ansambluri CAD — mișcare, coliziuni și acces</h2>
<p>O piesă liberă în spațiu are șase grade de libertate: trei translații și trei rotații. Un mate descrie mișcarea relativă permisă între două piese. Ancorează șasiul la origine, așază corect piesele și folosește câte o relație care reflectă funcția mecanică. Importă fișierul furnizorului după SKU, confirmă orientarea și dimensiunea modelului, apoi folosește configurații simplificate pentru piese în care detaliile mici nu afectează proiectarea.</p>
<table><thead><tr><th>Relație</th><th>Ce rămâne liber</th><th>Exemplu</th></tr></thead><tbody>
<tr><td>Fastened</td><td>Nicio mișcare relativă.</td><td>Placă prinsă de șasiu prin șuruburi, modelată ca rigid conectată pentru montaj.</td></tr>
<tr><td>Revolute</td><td>Rotație în jurul unei axe.</td><td>Braț ghidat de rulmenți, cu limite pentru pozițiile utile. Axa mate-ului trebuie să coincidă cu axa fizică.</td></tr>
<tr><td>Slider</td><td>Translație pe o direcție.</td><td>Etaj de lift ghidat liniar, cu cursă minimă și maximă verificată pe componentă.</td></tr>
<tr><td>Cylindrical</td><td>Rotație și translație pe aceeași axă.</td><td>Ax într-un ghidaj unde alunecarea axială chiar este permisă. Dacă axul trebuie reținut axial, modelează și acea constrângere.</td></tr>
</tbody></table>
<p>Verifică volumul măturat de mecanism între poziții, cu piesele vecine și cu cablurile. Pentru revizuire, controlează mai multe unghiuri și pozițiile unde două suprafețe trec cel mai aproape. Verifică separat gabaritul de start, limitele de expansiune aplicabile sezonului, locul pentru conectică, cum intră mâna cu unealta și dacă poți scoate bateria sau motorul. Un model poate avea zero interferențe la capetele cursei și totuși să se lovească de traversă pe la mijloc.</p>
<p><strong>Numere pentru o revizie.</strong> Dacă spațiul nominal dintre două piese este 2 mm, iar deviațiile maxime care micșorează fanta sunt 0,5 mm și 0,4 mm, rămân 1,1 mm în calculul de caz defavorabil, înainte de flex, joc și cabluri. Dacă ai nevoie de 1,5 mm minim, revizuiești desenul sau procesul. Scrie din ce provin abaterile și verifică proba asamblată.</p>
<p><strong>Probă.</strong> Montează în CAD suportul, axul, doi rulmenți, un colier și un braț. Arată o vedere explodată, două poziții de capăt și una intermediară. Desenează locul pe unde intră ciocul șublerului și cheia. Cere unui coleg să găsească o coliziune sau o piesă imposibil de demontat fără să schimbe camera în model la întâmplare.</p>
<p><a href="https://cad.onshape.com/help/Content/Assembly/mates.htm">Onshape · tipuri de mates</a> · <a href="https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html">Game Manual 0 · modelarea robotului</a> · <a href="{{desen}}">Predă o revizie de fabricație</a></p>$atlas_doc$),
  ('desen', 'Din CAD în atelier — desen, BOM și prima piesă', 3000, 1430, 2, 'https://ftc-resources.firstinspires.org/ftc/team', $atlas_doc$<h2>Din CAD în atelier — desen, BOM și prima piesă</h2>
<p>Atelierul trebuie să știe ce produce, în ce material, după ce revizie și față de ce reper verifică piesa. Pachetul minim include ansamblul cu revizie, desenul cotat, fișierul de fabricație dacă se cere și lista de materiale. Un STL descrie o plasă de triunghiuri, un STEP transferă geometrie solidă, un DXF poate reprezenta un contur plan, iar PDF-ul păstrează desenul și notele. Confirmă unitățile, convențiile și formatul cu furnizorul.</p>
<table><thead><tr><th>Document</th><th>Ce trebuie să găsești</th></tr></thead><tbody>
<tr><td>Desenul piesei</td><td>Vederi, material, grosime, cote față de repere, găuri, filete, adâncimi, toleranțe relevante, debavurare și identificarea reviziei.</td></tr>
<tr><td>Bill of Materials (BOM)</td><td>Piese pe ansamblu, cantitate, SKU, alternativă acceptată, furnizor și observații. Scrie explicit dacă pachetul are 1, 4 sau 10 bucăți.</td></tr>
<tr><td>Fișier de producție</td><td>Unități confirmate, contur închis când se cere și orientare potrivită. Revizia din nume trebuie să coincidă cu desenul.</td></tr>
<tr><td>Plan de verificare</td><td>Ce măsori la prima piesă, instrumentul, toleranța și cum probezi montajul pe ansamblul real.</td></tr>
</tbody></table>
<h3>Un proiect cap-coadă pentru două persoane</h3>
<ol><li>Proiectați un suport reglabil pentru un senzor pe un profil de kit. Alegeți o față de referință și măsurați modelul de găuri pe profil și senzor.</li><li>Desenați o variantă simplă, verificați cursa de reglaj și spațiul conectorului. Decideți ce cotă rămâne fixă dacă schimbați suportul.</li><li>Faceți șablon la scară și verificați cu rigla distanța printată. După potrivirea fizică, eliberați revizia A, fabricați o singură piesă și măsurați-o înainte de lot.</li><li>Documentați potrivirea, accesul la șuruburi și dacă senzorul își păstrează poziția după repetarea montajului. Dacă gaura a ieșit deplasată, verificați dacă eroarea vine din reper, șablon, fixare sau proces.</li><li>Salvați revizia B cu motiv, rezultat și data probei. Predați robotului piesa aprobată și codului poziția măsurată a senzorului.</li></ol>
<p><strong>Exemplu de toleranță cumulată.</strong> Într-un spațiu de 30,0 ± 0,2 mm vrei o piesă de 29,7 ± 0,2 mm. Spațiul minim poate fi 29,8 mm, piesa maximă 29,9 mm. Rezultă o interferență de 0,1 mm în cazul defavorabil. Cu o piesă nominală de 29,5 ± 0,2 mm, ai 0,1 mm joc minim în acest calcul. Decide dacă e suficient pentru montaj, bavuri și alte abateri. Cotează dintr-un reper comun când mai multe găuri trebuie să se alinieze cu o piesă COTS.</p>
<p>Înainte de eveniment, revizuiește cu inspectorul intern manualul și checklistul FIRST. Arată robotul la dimensiunile și configurațiile relevante, cu materialele și piesele verificate. Păstrează link la regula valabilă. Ghidurile de kit și modele CAD pot arăta cum se montează o piesă. Eligibilitatea se verifică în documentele oficiale ale sezonului.</p>
<p><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · reguli de construcție și resurse de sezon</a> · <a href="https://ftc-resources.firstinspires.org/ftc/team">FIRST · checklist de inspecție</a> · <a href="{{masurare}}">Reia măsurările pentru prima piesă</a></p>$atlas_doc$);

create temporary table cad_routes (
  key text primary key, public_id bigint unique, team_node_id bigint unique
) on commit drop;

do $apply$
declare
  item record;
  dest record;
  department bigint;
  public_row bigint;
  team_row bigint;
  public_path bigint;
  team_path bigint;
  public_body text;
  team_body text;
  existing_count integer;
begin
  select id into strict department from public.atlas_departments
    where project_id = 'ftc-main' and slug = 'cad-mechanical' and is_active;

  if not exists (
    select 1 from public.atlas_team_departments
      where project_id = 'ftc-main' and team_id = 1 and department_id = department
  ) then raise exception 'CAD & Mechanical is unavailable for InfotronX'; end if;

  select count(*) into existing_count from cad_curriculum c join public.atlas_nodes n
    on n.project_id = 'ftc-main' and n.title = c.title;
  if existing_count > 0 then
    if existing_count <> (select count(*) from cad_curriculum)
      or existing_count <> (
        select count(*) from cad_curriculum c join public.atlas_nodes n
          on n.project_id = 'ftc-main' and n.title = c.title
        join public.atlas_node_departments j on j.project_id = n.project_id and j.node_id = n.id and j.department_id = department
        join public.atlas_team_nodes t on t.project_id = n.project_id and t.team_id = 1
          and t.department_id = department and t.source_public_node_id = n.id
      )
    then raise exception 'Partial or conflicting CAD curriculum'; end if;
    return;
  end if;

  if exists (select 1 from public.atlas_node_departments where project_id = 'ftc-main' and department_id = department)
    or exists (select 1 from public.atlas_team_nodes where project_id = 'ftc-main' and team_id = 1 and department_id = department)
  then raise exception 'CAD & Mechanical changed after layout review'; end if;

  for item in select * from cad_curriculum order by x,y,key loop
    insert into public.atlas_nodes(project_id,title,tag,x,y,width,height,content,content_format,category_id,difficulty_id)
    values('ftc-main',item.title,'CAD & Mechanical',item.x,item.y,350,146,'','html',26,item.difficulty_id)
    returning id into public_row;

    insert into public.atlas_node_departments(project_id,node_id,department_id) values('ftc-main',public_row,department);
    insert into public.atlas_team_nodes(
      project_id,team_id,department_id,title,tag,x,y,width,height,content,content_format,category_id,difficulty_id,
      created_by,source_public_node_id,source_imported_at
    )
    select 'ftc-main',1,department,item.title,'CAD & Mechanical',item.x,item.y,350,146,'','html',26,item.difficulty_id,
      t.created_by,public_row,now()
    from public.atlas_team_nodes t where t.project_id='ftc-main' and t.team_id=1 and t.source_public_node_id=999585
    returning id into strict team_row;

    insert into cad_routes values(item.key,public_row,team_row);
    insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
    values('ftc-main',1,'node',team_row,public_row);
  end loop;

  for item in select * from cad_curriculum c join cad_routes r using(key) loop
    public_body := item.body;
    team_body := item.body;
    for dest in select * from cad_routes loop
      public_body := replace(public_body,'{{'||dest.key||'}}','https://ftcprogrammingatlas.com/node/'||dest.public_id);
      team_body := replace(team_body,'{{'||dest.key||'}}','https://ftcprogrammingatlas.com/#team-1-node-'||dest.team_node_id);
    end loop;
    if public_body like '%{{%' or team_body like '%{{%' then raise exception 'Unresolved lesson link: %',item.key; end if;
    update public.atlas_nodes set content=public_body where project_id='ftc-main' and id=item.public_id;
    update public.atlas_team_nodes set content=team_body,
      source_snapshot=public.atlas_public_source_snapshot('ftc-main',item.public_id)
      where project_id='ftc-main' and team_id=1 and id=item.team_node_id;

    insert into public.atlas_document_references(project_id,node_scope,public_node_id,title,url,source_type,is_primary)
      values('ftc-main','public',item.public_id,'Referință tehnică',item.source,'docs',true);
    insert into public.atlas_document_references(project_id,node_scope,team_id,team_node_id,title,url,source_type,is_primary)
      values('ftc-main','team',1,item.team_node_id,'Referință tehnică',item.source,'docs',true);
  end loop;

  for item in
    select s.public_id spa,s.team_node_id sta,d.public_id dpa,d.team_node_id dta,e.label
    from (values
      ('atelier','masurare','măsoară'),
      ('masurare','filete','alege prinderea'),
      ('filete','kituri','montează piesele de kit'),
      ('kituri','transmisii','transmite mișcarea'),
      ('transmisii','mecanisme','construiește mecanismul'),
      ('masurare','materiale','alege materialul și procesul'),
      ('materiale','cad','proiectează piesa'),
      ('cad','ansamblu','modelează mișcarea'),
      ('ansamblu','desen','predă fabricației'),
      ('mecanisme','desen','verifică proiectul complet')
    ) e(src,dst,label) join cad_routes s on s.key=e.src join cad_routes d on d.key=e.dst
  loop
    insert into public.atlas_edges(project_id,source_id,target_id,label,control_points)
    values('ftc-main',item.spa,item.dpa,item.label,'[]'::jsonb) returning id into public_row;
    insert into public.atlas_team_edges(project_id,team_id,source_id,target_id,label,control_points)
    values('ftc-main',1,item.sta,item.dta,item.label,'[]'::jsonb) returning id into team_row;
    insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
    values('ftc-main',1,'edge',team_row,public_row);
  end loop;

  for item in select * from (values
    ('Mecanică FTC — de la scule la mecanisme','mecanica-ftc',
     'Atelier, măsurători, prinderi, kituri, transmisii, materiale și probe pe mecanisme.',
     array['atelier','masurare','filete','kituri','transmisii','materiale','mecanisme'],10),
    ('CAD FTC — de la cotă la fabricație','cad-ftc',
     'Măsurare, selecția procesului, model parametric, ansamblu, desen și verificarea primei piese.',
     array['masurare','materiale','cad','ansamblu','desen'],20)
  ) paths(title,slug,description,keys,sort_order) loop
    insert into public.atlas_roadmaps(project_id,title,slug,description,department_id,is_active,sort_order)
    values('ftc-main',item.title,item.slug,item.description,department,true,item.sort_order) returning id into public_path;
    insert into public.atlas_team_roadmaps(project_id,team_id,title,description,department_id,is_active,sort_order)
    values('ftc-main',1,item.title,item.description,department,true,item.sort_order) returning id into team_path;
    insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
    values('ftc-main',1,'roadmap',team_path,public_path);

    for dest in select r.*,c.ordinality as pos from unnest(item.keys) with ordinality as c(key,ordinality)
      join cad_routes r using(key)
    loop
      insert into public.atlas_roadmap_steps(project_id,roadmap_id,node_id,position,is_optional)
      values('ftc-main',public_path,dest.public_id,dest.pos,false) returning id into public_row;
      insert into public.atlas_team_roadmap_steps(project_id,team_id,roadmap_id,node_id,position,is_optional)
      values('ftc-main',1,team_path,dest.team_node_id,dest.pos,false) returning id into team_row;
      insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
      values('ftc-main',1,'step',team_row,public_row);
    end loop;
  end loop;
end
$apply$;

commit;

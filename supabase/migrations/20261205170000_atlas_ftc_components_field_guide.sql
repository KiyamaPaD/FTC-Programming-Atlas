-- Expand FTC mechanical and electrical component lessons in Global and InfotronX.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table ftc_component_lessons (
  lesson_key text primary key, title text unique, public_md5 text, team_md5 text, extension text
) on commit drop;

insert into ftc_component_lessons values
  ('atelier', 'Atelierul FTC — scule, siguranță și buget', '919df6d0f1c204505250c8140323a38d', '2cf87dddfdb33e09b7e999162bb1aea9', '<!-- ftc-components-field-guide -->
<h3>Imbusuri, biți, chei și ferăstraie. Cum alegi din trusă</h3>
<table><thead><tr><th>Sculă</th><th>Variante și lucru practic</th><th>Ce verifici înainte</th></tr></thead><tbody>
<tr><td>Imbus (Allen) în L</td><td>Capătul lung ajunge într-un canal, iar brațul lung poate fi folosit și drept pârghie când angajezi capătul scurt. Vârful drept intră pe toată adâncimea. Vârful cu bilă permite acces oblic în limitele indicate de producător.</td><td>Forma locașului, înălțimea și adâncimea disponibilă. Strângerea conform fișei se face cu bit adecvat și sprijin complet.</td></tr>
<tr><td>Imbus în T, mâner tip șurubelniță, bit de 1/4″</td><td>Mânerul în T se rotește ușor în operații repetate. Mânerul de precizie ajută la șuruburi mici. Bitul scurt, lung sau cu prelungitor ajută la acces. Unele mânere rețin magnetic bitul, unele vârfuri rețin șurubul de oțel, altele folosesc bilă, clemă sau frecare.</td><td>Dimensiunea de 1/4″ descrie frecvent coada bitului. Vârful poate fi metric sau imperial. Magnetul depinde de material și poate aduna așchii.</td></tr>
<tr><td>Imbus metric și american (SAE)</td><td>Ține separat cutiile. Exemple metrice uzuale: 1,5, 2, 2,5, 3 și 4 mm. Exemple imperiale: 1/16″ = 1,5875 mm, 3/32″ = 2,38125 mm, 7/64″ = 2,778125 mm și 1/8″ = 3,175 mm.</td><td>Apropierea numerelor poate induce în eroare. Alege bitul după fișa șurubului. Un M3 cu cap cilindric ISO 4762 folosește tipic 2,5 mm, iar un M3 cu cap bombat ISO 7380 folosește tipic 2 mm. Forma capului și modelul exact contează.</td></tr>
<tr><td>Cheie franceză, fixă, inelară și combinată</td><td>Cheia reglabilă vine cu fălci mai scurte, deschidere mare sau cap subțire. Cheia fixă intră lateral. Inelara înconjoară piulița. Combinata le oferă pe ambele. Cheia de țevi, cu fălci zimțate, are alt rol și poate marca piesa.</td><td>Pentru piulițe mici sau strângere repetată, folosește deschiderea exactă și verifică dacă fălcile ating două fețe plane.</td></tr>
<tr><td>Clichet (crichet) și tubulare</td><td>Antrenor de 1/4″ pentru multe operații mici, 3/8″ și 1/2″ pentru alte domenii. Există clichet scurt, cu cap articulat, cu dinți fini, șurubelniță cu clichet, cheie inelară cu clichet și mâner de cuplu calibrat. Tubularele pot fi adânci, scurte, cu 6 sau 12 fețe.</td><td>Dimensiunea pătratului de antrenare diferă de deschiderea tubularei. Alege intervalul instrumentului și verifică unghiul de mișcare și locașul piuliței.</td></tr>
<tr><td>Șurubelnițe și amprente</td><td>Fantă dreaptă, Phillips (PH), Pozidriv (PZ), JIS unde e specificat, Torx (T), Torx cu orificiu, Robertson (pătrat) și hex interior. Un cap rotund, bombat sau înecat descrie forma capului, iar amprenta spune ce sculă intră.</td><td>Notează amprenta și mărimea de pe bit, de exemplu PH1 sau T10. Dacă două vârfuri „în cruce” par compatibile, compară standardul și potrivirea completă.</td></tr>
<tr><td>Bormașină, mașină de găurit cu coloană, burghie</td><td>Burghiu elicoidal pentru materialul indicat, burghiu în trepte pentru tablă unde este potrivit, freză de înecare pentru capuri compatibile, alezor pentru operația de finisare precisă. Pentru lemn, metal și zidărie există geometrii distincte. Citește diametrul înscris și fișa.</td><td>Fixează piesa cu dispozitivul potrivit. Păstrează mâinile, mănușile și hainele largi departe de rotație. Atelierul stabilește protecția, prinderea și parametrii utilajului.</td></tr>
<tr><td>Șmirghel, pilă, debavurator</td><td>Hârtia abrazivă P80 sau P120 îndepărtează mai mult material decât P220 din același sistem de granulație. Un calup păstrează o față mai plană. Pila plată finisează muchii, pila rotundă lucrează pe contururi concave, debavuratorul ia muchia ascuțită.</td><td>Protejează electronica de praf și așchii. Alege metoda de captare și curățare după material și instrucțiunile atelierului. Verifică dimensiunea finală a feței.</td></tr>
<tr><td>Alte unelte de service</td><td>Ferăstrău de metal cu pânza potrivită, menghină cu bacuri moi, clește pentru siguranțe interioare/exterioare, clește cu vârf lung, clește pentru coliere la nivel, tarod cu mâner, calibru de pas, echer și marker martor.</td><td>Scrie pe fișă operația și tipul de piesă. Un clește universal care apasă amprenta unui șurub mic poate deteriora și piesa, și finisajul.</td></tr>
</tbody></table>
<p><strong>Probă de inventar.</strong> Pune pe banc zece șuruburi cunoscute, cu cap cilindric, bombat sau înecat și cu amprente diferite. Completează pentru fiecare: diametru și pas, lungime nominală, cap, bit, sculă pentru piuliță, piesa pe care se folosește și sursa. Apoi identifică un imbus SAE din cutie fără să îl probezi forțat într-o piesă de robot. La o amprentă necunoscută, verifică mai întâi cu lumină, lupă și o piesă identică de probă.</p>
<h4>Imagini de referință</h4>
{{media-1}}
{{media-2}}
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/tools-list.html">Game Manual 0 · scule</a></li>
<li><a href="https://www.osha.gov/etools/woodworking/production/machines-tools/drill-press">OSHA · mașină de găurit cu coloană</a></li>
<li><a href="https://commons.wikimedia.org/wiki/File:Alan_Key.jpg">Sursă imagine · Cheie imbus în L</a></li>
<li><a href="https://commons.wikimedia.org/wiki/File:Tap_and_T-wrench.jpg">Sursă imagine · Tarod și cheie în T</a></li>
<li><a href="{{lesson-suruburi}}">Șuruburi, piulițe, șaibe și strângere</a></li>
<li><a href="{{lesson-senzori}}">Senzori în FTC</a></li>
</ul>'),
  ('suruburi', 'Șuruburi, piulițe, șaibe și strângere', '2df1232a821cadab79e8c684cdf138b4', 'd5a2d4e351d7b18426150b5b7fc93ea8', '<!-- ftc-components-field-guide -->
<h3>Catalog de fixare pentru FTC</h3>
<table><thead><tr><th>Familie</th><th>Când apare</th><th>Ce treci în BOM</th></tr></thead><tbody>
<tr><td>Cap cilindric, bombat și cu flanșă</td><td>Cilindric pentru amprentă mai adâncă, bombat pentru profil redus, flanșă când geometria distribuie contactul conform desenului.</td><td>Filet, lungime, standard cap, material, amprentă și spațiu de acces.</td></tr>
<tr><td>Cap înecat, cap hexagonal exterior și cap în cruce</td><td>Înecat când fața trebuie să rămână netedă și materialul susține locașul. Hex exterior când ai acces cu cheie sau tubulară. Cruce acolo unde îl furnizează producătorul.</td><td>Unghiul locașului pentru cap înecat; dimensiunea între fețe la hex; tipul exact PH/PZ sau alt standard pentru cruce.</td></tr>
<tr><td>Șurub fără cap (grub), shoulder screw și știft</td><td>Grub pentru retenție în montaj specificat, shoulder screw când porțiunea cilindrică netedă poziționează, știft când trebuie să centrezi repetabil două fețe.</td><td>Forma vârfului, dimensiunea și lungimea umărului, ajustajele, zona de contact și metoda de retenție.</td></tr>
<tr><td>Șurub de tablă/plastic, filet metalic și inserție</td><td>Fixare directă numai în materialul și geometria prevăzute; filet metalic cu piuliță sau orificiu proiectat; inserție pentru demontări repetate.</td><td>Dimensiunea găurii conform producătorului, clasa de lungime, materialul bazei și metoda de probă.</td></tr>
<tr><td>Piuliță hex, flanșată, autoblocantă, captivă, T-slot sau nit filetat</td><td>Acces regular, distribuție, rezistență la rotație ori montaj dintr-o singură parte, după model.</td><td>Pas, înălțime, lățime între fețe, angajare, geometria canalului și scula de montaj.</td></tr>
<tr><td>Șaibă plană, lată, shim, distanțier și standoff</td><td>Distribuție de sarcină, reglaj axial fin, distanță între fețe sau prindere prin filet propriu.</td><td>Diametru interior/exterior, grosime ori lungime, filet interior/exterior și piesele pe care le atinge.</td></tr>
</tbody></table>
<p>În desen, M3 clearance înseamnă o gaură de trecere pentru șurub din familia M3. Un locaș cu filet M3 este altă interfață, iar M3 singur nu alege amprenta. Pentru REV Color Sensor V3, cele două găuri de montaj sunt de trecere, la 32 mm între centre. Pentru montaj alegi șurubul și cheia după capul șurubului cumpărat. Șuruburile foarte mici care pot fi vizibile pe partea inferioară a carcasei sunt elemente distincte. Documentația tehnică consultată nu le specifică amprenta și mărimea, deci fișa de service le marchează „neconfirmat” până la răspunsul producătorului. Aceeași distincție se aplică servourilor, motoarelor și altor senzori.</p>
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/fastener-guide.html">GM0 · fasteners</a></li>
<li><a href="https://www.bossard.com/global-en/knowledge-hub/resources/technical-information/preload-and-tightening-torque/">Bossard · cuplu și preîncărcare</a></li>
<li><a href="https://www.revrobotics.com/content/docs/REV-31-1557-DR.pdf">REV · desen Color Sensor V3</a></li>
<li><a href="{{lesson-atelier}}">Atelierul FTC — scule, siguranță și buget</a></li>
<li><a href="{{lesson-kituri}}">goBILDA, REV DUO și piesele mecanice FTC</a></li>
<li><a href="{{lesson-senzori}}">Senzori în FTC</a></li>
</ul>'),
  ('materiale', 'Tablă, profile, imprimare 3D și fabricație', '0dbc97f9e1c56d791ab941ec2297d23e', 'e05850260958a8ab09106e88d48cfc99', '<!-- ftc-components-field-guide -->
<h3>Materiale FDM și proprietatea care hotărăște piesa</h3>
<table><thead><tr><th>Familie de filament</th><th>Probă FTC</th><th>Ce poți afla dintr-un coupon</th></tr></thead><tbody>
<tr><td>PLA / PLA Tough și formule de impact</td><td>Șabloane, machete și piese de probă. Formulele comerciale diferă.</td><td>Planeitate, abaterea găurii, flex și comportament la temperatura anticipată.</td></tr>
<tr><td>PETG (numit frecvent „PTG”) / PCTG</td><td>Ghidaje, suporturi de test și anumite apărători. Proprietățile diferă cu formula.</td><td>Deformare lângă șurub, integritate între straturi, calitatea găurilor și a podurilor.</td></tr>
<tr><td>ABS / ASA</td><td>Carcase și suporturi evaluate la temperatură. ASA se alege uneori pentru expunere UV.</td><td>Contracția, ridicarea colțurilor și cotele după răcire. Imprimanta, ventilația și controlul expunerii se aleg după fișă și atelier.</td></tr>
<tr><td>TPU / TPE</td><td>Element flexibil de intake, pad, protecție, prototip de bandă. Variantele Shore A sunt un mod de a descrie duritatea.</td><td>Forță la deformare, revenire, uzură și menținerea pasului sub tensiune. Duritatea Shore nu îți dă direct durabilitatea dinților.</td></tr>
<tr><td>PA (nylon), PA-CF / PA-GF, PET-CF</td><td>Piese funcționale candidate după verificarea rolului și disponibilității profilului. Fibră scurtă poate mări rigiditatea fișei fără să facă printul izotrop.</td><td>Umiditate, direcția straturilor, fragilitatea la șoc, toleranțele și compatibilitatea cu duza și sistemul de antrenare.</td></tr>
<tr><td>PC și amestecuri PC</td><td>Piese evaluate la temperatură și impact, cu imprimantă, pat și incintă adecvate.</td><td>Stabilitatea dimensiunii și aderența straturilor pentru produsul exact.</td></tr>
<tr><td>PP, HIPS, PVA/BVOH și filamente de suport</td><td>PP pentru aplicații candidate cu flex și aderență dificilă, HIPS și materiale solubile pentru roluri specifice de suport după compatibilitate.</td><td>Deformare, compatibilitate cu celălalt material, uscare, îndepărtarea suportului și repetabilitatea.</td></tr>
</tbody></table>
<p>Scrie marca și formula exactă înainte de a compara două role. Temperatura de deformare, rezistența la tracțiune, alungirea, orientarea specimenului și condiția de umiditate descriu lucruri diferite. Cu o clemă fixată pe banc, o sarcină de probă aprobată și același braț de aplicare, compară două orientări. Notează deplasarea în sarcină, deplasarea după eliberare și dacă rămân fisuri după repetări. Pentru piese din apropierea unei baterii sau a unui motor, verifică deformarea în condiția reală de lucru, după procedura atelierului. Ghidul Prusa și fișa rolei sunt puncte de pornire pentru alegerea profilului.</p>
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://help.prusa3d.com/filament-material-guide">Prusa · ghid de filamente</a></li>
<li><a href="https://gm0.org/en/latest/docs/custom-manufacturing/3d-printing.html">GM0 · imprimare 3D</a></li>
<li><a href="https://www.cdc.gov/niosh/docs/2024-103/">NIOSH · imprimare în școli și makerspace</a></li>
<li><a href="{{lesson-transmisii}}">Axe, rulmenți, roți dințate, curele și lanț</a></li>
<li><a href="{{lesson-ansamblu}}">Ansambluri CAD — mates, cursă și interferențe</a></li>
</ul>'),
  ('kituri', 'goBILDA, REV DUO și piesele mecanice FTC', '79617012f572db82f2b07217ffb856a5', '90c14395646debda5c32410e8d1923e7', '<!-- ftc-components-field-guide -->
<h3>Catalog mecanic. Beam, placă, mount, distanțier și butuc</h3>
<table><thead><tr><th>Piesă</th><th>Rol pe robot</th><th>Interfață de verificat</th></tr></thead><tbody>
<tr><td>Beam, canal U, tub dreptunghiular, profil cu fantă, placă și gusset</td><td>Beam-ul preia sarcina de-a lungul structurii, canalul lasă loc pentru mecanism, tubul poate oferi rigiditate la torsiune, profilul cu fantă permite reglaj, gusset-ul rigidizează un colț.</td><td>Lățime, înălțime, grosime, pas și orientare găuri, acces în interior, planele de referință și rigiditate după asamblare.</td></tr>
<tr><td>Mount de servo lateral, frontal, pe ax îndepărtat sau ServoBlock</td><td>Susține carcasa; pentru brațe cu sarcină laterală poți folosi un ax sau un suport cu rulmenți documentat, ca sarcina să se închidă în cadru. Unele ServoBlocks au variante pentru model Axon MINI.</td><td>Modelul servo, urechi, cote, adâncime bit, spline, șurub central, reazem pentru ax și accesul cablului.</td></tr>
<tr><td>Horn scurt/lung, disc cu găuri și horn de strângere</td><td>Predă rotația unui braț, unei tije sau unui mecanism. Din raza hornului rezultă forța și cursa liniară locală. Într-un caz ideal perpendicular, 0,8 N·m la 20 mm înseamnă 40 N, iar la 40 mm înseamnă 20 N.</td><td>Verifică spline-ul, șurubul central și geometria capetelor cursei. Locul de fixare mai departe de pivot mărește cursa la același unghi.</td></tr>
<tr><td>Butuc cu clemă, butuc cu set screw, butuc flanșat și butuc cu alezaj hex/REX</td><td>Prinde roata sau fulia de ax. Clema strânge circumferința conform modelului. Set screw apasă local. Flanșa aduce un model de găuri. Profilul hex/REX se cuplează geometric.</td><td>Diametru ori profil exact, model de găuri, distanță axială, cuplu admis și acces la cheie.</td></tr>
<tr><td>Butuc cu rulment (idler), colier, cuplaj, distanțier liber și standoff filetat</td><td>Idler-ul se rotește relativ la suport; colierul ține poziția axială; cuplajul unește doi arbori; distanțierul fixează o cotă; standoff-ul poate primi șuruburi din ambele părți.</td><td>Verifică ce se rotește și ce este fix, stiva fețelor, tipul filetului și cotele de service.</td></tr>
</tbody></table>
<h3>Servo REV, goBILDA și Axon</h3>
<p>Familia REV Smart Robot Servo include configurații de funcționare documentate de producător. La goBILDA, seria 2000 include servouri dual mode, cu variante de viteză și cuplu. Un exemplu distinct este modelul 2000-0025-0502, cu cinci ture în modul său pozițional. Compară fiecare SKU înainte de a alege hornul. Axon MAX+ și MINI+ sunt produse din arhivă, pe care echipele le pot numi informal „MK1”. MAX MK2 și MINI MK2 au documentație proprie, precum și port PWM cu trei pini și ieșire analogică separată acolo unde este prevăzută. Folosește numele de pe etichetă și programmerul specific produsului. Pentru cele două servouri de hood, marchează sensul, poziția neutră și distanța reală între punctele de prindere. Verifică unghiul în ansamblu, capetele cursei cu marjă și că brațele nu se opun sub sarcină.</p>
<p>Un servo pozițional folosește un control local al poziției, un servo configurat pentru rotație continuă interpretează comanda în termenii regimului său. Semnalul analogic separat se poate folosi drept măsurătoare fizică dacă încadrezi gama de tensiune și calibrezi pe robot. Un montaj cu braț prins direct de horn poate exercita sarcini laterale pe ieșire. Măsoară cu carcasa fixată rigid și cu rulmentul sau suportul verificat, înainte de a interpreta erorile drept reglaj slab.</p>
<h3>Motoare DC cu reductor</h3>
<p>REV HD Hex cu UltraPlanetary este un exemplu de motor DC cu reductor planetar modular. Modelele goBILDA Yellow Jacket au variante cu reductoare planetare și rapoarte ales din fișă. REV Core Hex este un exemplu unde geometria de ieșire schimbă ambalarea mecanismului. Mai întâlnești angrenaje cilindrice, reductoare la 90°, transmisie proiectată separat sau cuplare directă, în funcție de motor și scop. Compară diametrul și forma axului, flanșa, șuruburile, ieșirea utilă, curentul și viteza în sarcină, encoderul și traseul cablului. Raportul total multiplică rapoartele etajelor. Dacă fișa encoderului oferă ticuri la axul motorului, convertești folosind raportul intern și orice raport extern, dar dacă oferă deja ticuri la ieșire, aplici doar etajele din aval. Confirmă numărătoarea pe mecanism pentru o rotație reală.</p>
<h4>Imagini de referință</h4>
{{media-1}}
{{media-2}}
{{media-3}}
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://www.gobilda.com/servoblocks">goBILDA · ServoBlocks</a></li>
<li><a href="https://www.gobilda.com/2000-series-5-turn-dual-mode-servo-25-2-torque/">goBILDA · servo seria 2000, exemplu</a></li>
<li><a href="https://docs.revrobotics.com/ion-build/motion/servos/smart-robot-servo">REV · Smart Robot Servo</a></li>
<li><a href="https://www.revrobotics.com/rev-41-1600/">REV · HD Hex UltraPlanetary</a></li>
<li><a href="https://docs.axon-robotics.com/archive/max">Axon · MAX+ din arhivă</a></li>
<li><a href="https://docs.axon-robotics.com/servos/max.md">Axon · MAX MK2</a></li>
<li><a href="https://docs.axon-robotics.com/servos/mini.md">Axon · MINI MK2</a></li>
<li><a href="https://gm0.org/en/latest/docs/power-and-electronics/motor-guide/motor-glossary.html">GM0 · familii de motoare</a></li>
<li><a href="https://gm0.org/en/latest/docs/power-and-electronics/servo-guide/usage-tips.html">Sursă imagine · ServoBlock și horn</a></li>
<li><a href="https://creativecommons.org/licenses/by-nc/2.0/">Licența imaginilor Game Manual 0</a></li>
<li><a href="{{lesson-ansamblu}}">Ansambluri CAD — mates, cursă și interferențe</a></li>
<li><a href="{{lesson-cablare}}">Cablarea și conectarea hardware-ului FTC</a></li>
<li><a href="{{lesson-transmisii}}">Axe, rulmenți, roți dințate, curele și lanț</a></li>
</ul>'),
  ('transmisii', 'Axe, rulmenți, roți dințate, curele și lanț', '823ef79f30d2efc8449c0eb274fd4d6e', '1f2e32778204059a36c11d261a76d03e', '<!-- ftc-components-field-guide -->
<h3>Curea imprimată, curea comandată și fulie imprimată</h3>
<p>Într-o curea sincronă comercială, pasul dinților este menținut de construcția produsului. Un exemplu este poliuretanul cu armătură continuă, disponibil în diverse tipuri de cordon și geometrie după catalog. Mai există curele din elastomer cu armături diferite. Un corp mai tare la atingere, un cordon mai rigid și un dinte mai rezistent la uzură sunt proprietăți distincte. Fă alegerea după tensiune, temperatură, viteza curelei, raza minimă de îndoire, contaminare și sistemul de fulii. Fișa Gates pentru HTD5 arată cum se leagă familia de profil, pasul și construcția declarată. O curea deschisă, o buclă sudată și o buclă fără îmbinare comandată pot avea sarcini admise și aplicații diferite.</p>
<p>O bandă imprimată din TPU poate fi o probă pentru un intake lent, un conveyor moale sau o verificare de concept. La o transmisie sincronă, imprimarea FDM poate introduce alungire, variație a pasului, o cusătură locală și rezistență diferită între straturi. Pentru o transmisie critică de șasiu sau flywheel la turație mare, pornește de la curea și fulii documentate, dimensionate și calificate de atelier. O fulie imprimată pentru o probă lentă este o alegere distinctă de imprimarea curelei. Verifică profilul dintelui, concentricitatea, reținerea pe ax și uzura înainte de a decide unde se poate folosi. PETG și ABS pot servi la suporturi și probe de fulie când proiectul și testarea justifică materialul. Duritatea materialului rigid nu îl recomandă automat pentru o buclă care se îndoaie repetat.</p>
<h3>Raport de curea, lungime și mount</h3>
<p>Cu un pas comun p și z dinți, diametrul de pas este p × z / π. Două fulii de 20 și 60 de dinți într-un sistem cu pasul 3 mm au diametre de pas de aproximativ 19,10 și 57,30 mm. Raportul este 60 / 20 = 3. La intrare de 900 rpm vei avea 300 rpm ideal la ieșire. Pentru o curea deschisă pe două fulii, o aproximație de proiect este L ≈ 2C + π(D + d)/2 + (D − d)²/(4C), unde C este distanța axelor, iar D și d sunt diametre de pas. La C = 100 mm, L este aproximativ 323,65 mm, adică aproximativ 108 pași de 3 mm. Verifică lungimile comerciale din familia aleasă, geometria exactă și intervalul de montare și tensionare. Formula aproximează o curea fără rolă de ghidare.</p>
<p>În CAD modelează suportul motorului cu fantă pe linia centrelor, un suport excentric sau o rolă de ghidare proiectată pentru fața curelei pe care o atinge. Verifică înfășurarea pe fulia mică, paralelismul axelor, poziția flanșelor, prinderea șaibelor la capetele fantei și cum scoți cureaua. Folosește o bază rigidă și metoda de tensionare recomandată. La proba lentă marchează o poziție inițială și verifică prin rotație manuală, cu energia deconectată și elementele sprijinite adecvat. Dacă întinzi cureaua și suportul motorului se răsucește, măsoară deplasarea axială și anvelopa în loc să mai crești tensiunea. O rolă cu diametru greșit sau orientată pe fața greșită poate degrada cureaua.</p>
<h3>Roți conice, mecanisme de schimbare a direcției și pinioane</h3>
<p>Bevel gear înseamnă roată dințată conică. Setul goBILDA 3204-0002-0002 are pinion de 14 dinți și roată condusă de 28. Reducerea este 2:1 atunci când antrenezi pinionul și iei ieșirea de la roata mare. Setul schimbă și direcția axei. Poziționează ambele roți din desenul perechii și verifică distanțele de montaj, unghiul axelor, jocul angrenajului, susținerea radială și axială și accesul la coliere. Un bevel gear, un melc și o roată, un angrenaj cilindric și o pereche de fulii au sarcini și geometrie diferite. Două roți dințate se cumpără ca pereche compatibilă după modul/pas, profil, lățime, geometrie și material.</p>
<h4>Imagini de referință</h4>
{{media-1}}
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://www.gates.com/content/dam/documents-library/catalogs/thermoplastic-polyurethane-belt-catalogue-en.pdf">Gates · catalog curele sincrone din poliuretan</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html">GM0 · curele sincrone</a></li>
<li><a href="https://www.gobilda.com/2-1-ratio-bevel-gear-set-8mm-rex-bore-pinion-gear/">goBILDA · set de roți conice 14:28</a></li>
<li><a href="https://creativecommons.org/licenses/by-nc/2.0/">Licența imaginilor Game Manual 0</a></li>
<li><a href="{{lesson-materiale}}">Tablă, profile, imprimare 3D și fabricație</a></li>
<li><a href="{{lesson-kituri}}">goBILDA, REV DUO și piesele mecanice FTC</a></li>
<li><a href="{{lesson-flywheel}}">Flywheel Physics — inerție, energie și forța asupra bilei</a></li>
</ul>'),
  ('ansamblu', 'Ansambluri CAD — mates, cursă și interferențe', 'f1af44e0badfe8bde8862b27ac82c08c', 'dc6e5921e424680756986dfe3bf44904', '<!-- ftc-components-field-guide -->
<h3>Suporturi pentru Control Hub, Expansion Hub și baterie</h3>
<p>REV Control Hub REV-31-1595 și Expansion Hub REV-31-1153 au câte patru găuri de montaj de trecere pentru M3 în desenele oficiale. Ele sunt găuri de prindere ale carcasei și se folosesc împreună cu filetul din standoff ori cu piulița din placa suport. Pentru găurile Hub-ului folosește tipul de șurub ales pentru fixare: dacă alegi M3 ISO 4762, imbusul este tipic de 2,5 mm; pentru M3 ISO 7380 de tip uzual, tipic 2 mm. Confirmă fișa șurubului cumpărat. Trasează modelul după desenul fiecărui SKU și verifică prin șablon la 100%. Folosește lungime și sprijin adecvate, iar cuplul și orientarea se stabilesc după documentație și atelier. Poți instala placa de suport pe distanțiere, cu planul de marcaje vizibil și conectorii accesibili.</p>
<ol>
<li>Importă geometria exactă sau folosește desenul, trasează cele patru axe și verifică gabaritul și orientarea. Modelează volumul mufelor după conectare, zona în care le poți deconecta, butonul, LED-ul și accesul la USB ori RS485 după caz.</li>
<li>Poți proiecta un suport imprimat pentru a poziționa plăcile și cablurile. Verifică rigiditatea și zonele în care șaiba trebuie să se sprijine complet. Păstrează suprafețele și spațiile de ventilație indicate de producător libere. Nu folosi carcasa Hub-ului drept traversă de șasiu și evită trecerea sarcinilor de baterie sau lift prin ea.</li>
<li>Verifică interferența cu capul șurubului, cu unelte lungi și cu cablurile când mecanismul se mișcă. Prinde fasciculul pe un element fix astfel încât îndoirea sau smucirea să nu ajungă în mufă. Fotografiază din aceeași parte atât porturile, cât și prinderea.</li>
<li>Suportul bateriei are o bază, opritoare pe lungime și lățime, retenție verticală și acces pentru schimb. REV publică desenul plăcii 41-1166. La o variantă imprimată, verifică materialul și orientarea în zonele de ancorare, retenția la sarcina proiectată și protecția împotriva muchiilor. Bateria trebuie să poată ieși pe calea de acces fără să îndoi conectorul. Verifică aceste lucruri întâi cu un martor de gabarit sau cu bateria deconectată conform procedurii atelierului.</li>
<li>Testează fără alimentare, cu șasiul sprijinit, dacă bateria ori plăcile se pot deplasa în oricare dintre direcțiile relevante. Verifică prinderile în condițiile documentate pentru robot. Fotografiază opritoarele și punctul de deconectare. Marchează în BOM șuruburile, șaibele, distanțierele, retenția și durata de service.</li>
</ol>
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://revrobotics.eu/content/docs/REV-31-1595-UM.pdf#page=34">REV Control Hub · dimensiuni</a></li>
<li><a href="https://revrobotics.ca/content/docs/REV-31-1153-GS.pdf#page=24">REV Expansion Hub · dimensiuni</a></li>
<li><a href="https://www.revrobotics.com/content/docs/REV-41-1166-DR.pdf">REV · desenul plăcii de baterie 41-1166</a></li>
<li><a href="{{lesson-kituri}}">goBILDA, REV DUO și piesele mecanice FTC</a></li>
<li><a href="{{lesson-materiale}}">Tablă, profile, imprimare 3D și fabricație</a></li>
<li><a href="{{lesson-cablare}}">Cablarea și conectarea hardware-ului FTC</a></li>
</ul>'),
  ('mecanisme', 'Șasiu, braț, lift și intake — proiectare mecanică', '32955137e02231ce0eda6f17ec1849e9', '3b6953fa3df2329048fd68953d814ab1', '<!-- ftc-components-field-guide -->
<h3>Mecanum. De ce robotul poate merge lateral</h3>
<p>Roata are role oblice, montate de obicei la aproximativ 45° în configurația FTC obișnuită. În contactul cu podeaua, o rolă se poate roti liber aproximativ perpendicular pe axa rolei, în planul contactului, iar forța activă se transmite predominant în direcția de rulare constrânsă. Privind efortul transmis la sol, acesta are o componentă longitudinală și una laterală. Dispunerea în X cere două tipuri de orientare a rolelor. Pentru înainte, componentele laterale ale perechilor se compensează. Pentru strafe, schimbarea direcției la perechea potrivită compensează componentele longitudinale. Pentru rotație, contribuțiile produc un moment în jurul centrului. Identifică fiecare roată conform desenului producătorului înainte de a valida semnele în software.</p>
<p>Fixăm convenția robotului cu x înainte, y la stânga, rotație pozitivă anti-orar văzut de sus și ω roată pozitiv când contribuie la mers înainte. Pentru schema X documentată, r este raza efectivă și k = L + W, unde L și W sunt jumătățile distanțelor longitudinale și transversale dintre pozițiile roților. Mărimile comandate pentru FL, FR, RL, RR sunt respectiv (vx − vy − kΩ)/r, (vx + vy + kΩ)/r, (vx + vy − kΩ)/r, (vx − vy + kΩ)/r. Sunt ecuații ideale de viteză într-un cadru centrat, cu role și geometrie simetrice. Semnul motoarelor configurate poate fi diferit de semnul fizic al roții.</p>
<p>Exemplu. r = 0,048 m, k = 0,32 m, vx = 0,48 m/s, vy = 0,24 m/s, Ω = 0,75 rad/s. Rezultă aproximativ [0, 20, 10, 10] rad/s. Dacă plafonul roților este 16 rad/s, înmulțește toate comenzile cu 0,8 pentru a păstra proporțiile, obținând [0, 16, 8, 8]. Transformarea inversă pentru viteza înainte este r(FL+FR+RL+RR)/4. Pentru lateral stânga este r(−FL+FR+RL−RR)/4. Pentru rotație este r(−FL+FR−RL+RR)/(4k). Verifică semnele folosind întâi câte o axă. În cazul real, patinarea, compresia rolelor, frecarea și distribuția maselor pot schimba rezultatul. Măsoară înainte, lateral și rotație pe aceeași mochetă. Calculează separat distanța cerută și cea obținută și documentează când calibrarea dintr-o direcție nu se transferă la alta.</p>
<h3>Centrul de greutate și stabilitatea șasiului</h3>
<p>În câmpul gravitațional aproximativ uniform al atelierului, folosește centrul de masă pentru locul de aplicare echivalent al greutății. Fiecare coordonată este media ponderată cu masele. Dacă șasiul de 8 kg are x = 0, bateria de 1 kg este la x = −0,15 m și mecanismul de 2 kg se mută de la x = 0,04 m la x = 0,25 m, centrul de masă trece de la −0,0064 m la +0,0318 m. Mutarea mecanismului deplasează centrul robotului cu 38 mm, chiar dacă piesa propriu-zisă s-a mișcat cu 210 mm. Calculează y și z la fel pentru pozițiile retrasă și extinsă. Include obiectul preluat și fiecare accesoriu de montaj.</p>
<p>Pe teren orizontal, proiecția greutății trebuie să rămână în poligonul de sprijin pentru echilibru static. Într-un model rigid simplificat, dacă distanța orizontală până la muchia de răsturnare este d și înălțimea centrului de masă este h, accelerația critică estimată în direcția relevantă este g·d/h. La d = 0,10 m și h = 0,30 m rezultă aproximativ 3,27 m/s². Când ridici mecanismul la h = 0,42 m și apropii proiecția la d = 0,07 m, estimarea devine 1,64 m/s². Aceasta este o estimare de limită, nu o comandă de test. Șocurile, flexul, roțile care se descarcă, schimbarea direcției și alunecarea schimbă comportamentul. Pornește de la măsurare statică și probe aprobate sub limită.</p>
<p>Poți măsura coordonata longitudinală pe două perechi de cântare la poziții cunoscute dacă platformele sunt la aceeași înălțime. Adună sarcina de pe puntea din față și cea de pe puntea din spate. Față de puntea din spate, x = D·F_față/(F_față+F_spate), unde D este distanța dintre punți. Aceeași relație folosește citiri în kg dacă sunt proporționale cu forțele. Pentru D = 0,36 m, citiri 5,0 kg față și 6,0 kg spate dau x = 0,164 m. Dacă ridici liftul, repetă proba statică folosind susținerea și procedura atelierului. O baterie grea montată jos și o extensie ușoară pot reduce transferul de sarcină. Confirmă că bateria rămâne accesibilă și că suportul o reține în toate direcțiile.</p>
<h3>Active intake, passive intake și clești</h3>
<p>Un intake activ folosește role, palete, roți conforme, benzi sau transportoare puse în mișcare ca să primească și să deplaseze obiectul. Un intake pasiv poate folosi o pâlnie, lamele elastice, ghidaje geometrice sau clești care se deschid la contact și rețin prin elastic ori mecanism. Un clește comandat de servo este o prindere activă, chiar dacă geometria de intrare și centrare este pasivă. Pentru ambele, testează orientarea obiectului, intrarea din stânga/dreapta, viteza relativă, aderența și ieșirea din blocaj. Într-un clește cu două degete, pune un reper pe pivot și urmărește cum se schimbă brațul perpendicular al forței când degetul se închide. O pastilă moale poate mări contactul dar poate face ca poziția obiectului să varieze. Probează reținerea la accelerații aprobate și observă dacă obiectul pleacă în lateral sau este împins în profunzime.</p>
<p>Pentru un intake activ păstrează o matrice cu trei deplasări laterale și trei unghiuri de intrare, plus timp până la senzor și tipul de blocaj. Compară roți conforme, role cu palete, belt conveyor și ghidaj cu clește, folosind aceeași piesă de joc, aceleași poziții și aceeași procedură. Adaugă ce se întâmplă dacă intră un al doilea obiect, dacă obiectul fuge din clește sau senzorul îl vede înainte ca prinderea să fie completă. Trimite programării stările observabile, semnalul de detecție și limitele mecanice reale.</p>
<h4>Imagini de referință</h4>
{{media-1}}
{{media-2}}
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/software/concepts/kinematics.html">GM0 · cinematica mecanum</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/active-intake/types-of-intakes.html">GM0 · tipuri de intake activ</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/passive-intake-claw.html">GM0 · clești și passive intake</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/drivetrains/holonomic.html">Sursă imagine · Schema orientării roților mecanum</a></li>
<li><a href="https://creativecommons.org/licenses/by-nc/2.0/">Licența imaginilor Game Manual 0</a></li>
<li><a href="{{lesson-ansamblu}}">Ansambluri CAD — mates, cursă și interferențe</a></li>
<li><a href="{{lesson-transmisii}}">Axe, rulmenți, roți dințate, curele și lanț</a></li>
<li><a href="{{lesson-flywheel}}">Flywheel Physics — inerție, energie și forța asupra bilei</a></li>
</ul>'),
  ('senzori', 'Senzori în FTC', '89af23df0c10d35fab5ad0d9ad193474', '51b02a8ca9aa51ea4fea68b1bf5f67b4', '<!-- ftc-components-field-guide -->
<h3>Catalog REV pentru senzori și indicatoare</h3>
<table><thead><tr><th>Dispozitiv</th><th>Semnal și prindere</th><th>Probă și sculă</th></tr></thead><tbody>
<tr><td>REV Touch Sensor REV-31-1425</td><td>Contact mecanic digital. Pe conectorul digital cu două canale folosește N+1, specificat de REV. Montează pe un suport care păstrează cursa utilă fără să preia impactul mecanismului prin buton.</td><td>Verifică liber, apăsat și eliberat în Driver Station. Pentru fixare identifică tipul șurubului propriu și desenul, apoi verifică accesul bitului.</td></tr>
<tr><td>REV Color Sensor V3 REV-31-1557</td><td>I²C. Fața optică trebuie să vadă obiectul, iar un ecran mecanic poate menține lumina și distanța mai constante. Desenul REV indică două găuri de trecere M3, la 32 mm între centre.</td><td>Comparație cu lumină diferită și piesa la distanță controlată. M3 ISO 4762 cere de regulă imbus de 2,5 mm, iar M3 ISO 7380 de 2 mm, dacă acestea sunt șuruburile de montaj alese. Pentru șuruburile mici de sub carcasă, mărimea amprentei nu apare în desenul sau pagina REV consultate.</td></tr>
<tr><td>REV 2m Distance Sensor REV-31-1505</td><td>I²C, Time-of-Flight. Controlează zona câmpului vizual, fața obiectului, reflexia și alinierea. Orice apărătoare din față trebuie verificată optic.</td><td>Măsoară pe materiale mate, închise și lucioase la distanțe cunoscute. Folosește desenul SKU pentru suport și scula după șurubul selectat.</td></tr>
<tr><td>REV Magnetic Limit Switch REV-31-1462</td><td>Digital, active-low. Trei zone de detecție Hall conform REV. Fixează magnetul în mecanism și măsoară pragul la apropiere și depărtare în orientarea reală.</td><td>Verifică polaritatea logică și ce se întâmplă dacă magnetul ori fixarea se deplasează. Un opritor fizic adecvat gestionează capătul mecanic.</td></tr>
<tr><td>REV Digital LED Indicator REV-31-2010</td><td>Ieşire digitală pentru indicator, active-low, cu roșu/verde și portocaliu prin combinația documentată. Pentru Blinkin folosești comanda și cablarea documentată pentru acel produs.</td><td>Testează starea inițială și fiecare canal separat. Un comutator cu LED iluminat are circuit separat pentru iluminare după model, deci identifică produsul înainte de conectare.</td></tr>
<tr><td>Axon MAX/MINI MK2 cu feedback analogic</td><td>Comandă pe cablul servo cu trei pini și semnal analogic separat. Modelează prinderea și cablul astfel încât să poți deconecta fiecare circuit.</td><td>Urmează fișele Axon și ale Hub-ului pentru masă comună, pinout și intervalul electric; confirmă tensiunea și calibrează poziția mecanismului.</td></tr>
</tbody></table>
<p>În fișa mecanică, păstrează SKU, numărul și poziția găurilor, dacă sunt filetate sau de trecere, hardware-ul de montaj și specificația sculei. Adaugă o coloană separată pentru șuruburile carcasei. În lipsa unei fișe de service notezi „neconfirmat” și ceri producătorului informația exactă înainte de desfacere. Pentru componentele de competiție verifică regulile sezoniere înainte de modificare. Pe robot confirmă sensul de declanșare și marja de la punctul de detecție până la capătul fizic.</p>
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://www.revrobotics.com/rev-31-1425/">REV · Touch Sensor</a></li>
<li><a href="https://www.revrobotics.com/content/docs/REV-31-1557-DR.pdf">REV · Color Sensor V3, desen</a></li>
<li><a href="https://www.revrobotics.com/rev-31-1505/">REV · Distance Sensor 2m</a></li>
<li><a href="https://www.revrobotics.com/rev-31-1462/">REV · Magnetic Limit Switch</a></li>
<li><a href="https://docs.revrobotics.com/ion-control/accessories/digital-led-indicator">REV · Digital LED Indicator</a></li>
<li><a href="https://docs.axon-robotics.com/servos/analog-output.md">Axon · ieșirea analogică</a></li>
<li><a href="{{lesson-suruburi}}">Șuruburi, piulițe, șaibe și strângere</a></li>
<li><a href="{{lesson-cablare}}">Cablarea și conectarea hardware-ului FTC</a></li>
<li><a href="{{lesson-ansamblu}}">Ansambluri CAD — mates, cursă și interferențe</a></li>
</ul>'),
  ('cablare', 'Cablarea și conectarea hardware-ului FTC', '5b4728a68a90ee88c8e3d3dfd5bd7313', 'c6545564823d8893ffc8e8c1d834028f', '<!-- ftc-components-field-guide -->
<h3>Level shifter, adaptor pasiv, digital cu patru pini și servo cu trei</h3>
<p>Tratează separat conectorul, funcția pinilor, nivelul electric și protocolul. Pe REV Control Hub și Expansion Hub, multe porturi de senzori au JST PH cu patru pini, dar rolurile lor diferă. La un conector digital ai alimentare de senzor, masă și două linii digitale, N și N+1. La I²C ai alimentare, masă, SDA și SCL. La un encoder incremental ai alimentare, masă, A și B în pinout-ul aplicabil. La servo ai masă, alimentarea servo și semnalul de comandă PWM pe conectorul servo cu trei pini. La RS485 și UART poți întâlni JST PH cu trei pini, cu semnale și funcții diferite de cablul unui servo.</p>
<table><thead><tr><th>Caz</th><th>Legătura corectă</th><th>Ce verifici în FTC SDK</th></tr></thead><tbody>
<tr><td>Digital JST PH cu 4 pini → senzor digital compatibil cu 3,3 V și JST PH 4</td><td>Cablul potrivit și maparea N/N+1 din fișa senzorului. Un Touch REV folosește N+1.</td><td>Digital Devices în Robot Configuration, cu tip și canal potrivite. Confirmă cu telemetrie starea liberă și detectată.</td></tr>
<tr><td>Digital JST PH 4 → senzor digital cu 3 fire și carcasă fizic asemănătoare celei servo</td><td>Doar adaptor documentat pentru acel senzor: GND, alimentarea în limita fișelor și un singur semnal pe canalul selectat. Un adaptor pasiv rutează pini. Dacă perifericul are nevoie de logică sau alimentare diferită, alegi convertorul aprobat și pinout-ul exact.</td><td>Dispozitivul rămâne senzor digital. Configurează canalul și polaritatea conform modelului. Cablul fizic cu trei contacte nu definește protocolul.</td></tr>
<tr><td>Digital 4 → actuator servo PWM 3</td><td>Pentru servoul real folosești portul SERVO sau controlerul de servo documentat și permis. Un adaptor pasiv între conectori sau REV Logic Level Converter nu furnizează funcția portului SERVO și nici alimentarea necesară unui actuator.</td><td>Configurează Servo sau CRServo în secțiunea Servos. Comandă și testează subansamblul la cursă limitată și fără efort excesiv, conform documentației.</td></tr>
<tr><td>3,3 V digital/encoder/I²C → periferic compatibil cu familie de semnal la 5 V</td><td>REV-31-1389, când REV și fișa perifericului confirmă utilizarea. Are partea Hub și partea perifericului; poate genera alimentare de 5 V din 3,3 V și schimbă nivelul liniilor documentate. Verifică alimentarea, curentul permis, direcția, frecvența, maparea și compatibilitatea.</td><td>Încadrează dispozitivul la protocolul real: senzor digital, encoder ori I²C. Schimbarea tensiunii nu transformă protocolul. Pentru encoder folosești portul encoder asociat motorului și păstrezi cablul de putere separat.</td></tr>
</tbody></table>
<h4>Verificare pe banc înainte de conectare</h4>
<ol>
<li>Identifică prin documentație capetele cablului, numărul contactelor, cheia conectorului și ordinea pinilor. Între marcajul de pe PCB și desen, notează dacă vederea este dinspre mufă sau dinspre fire.</li>
<li>Cu sistemul deconectat, verifică integritatea cablului și continuitatea fiecărui fir după pinout. Dacă alimentarea trebuie confirmată pe banc, urmează procedura mentorului și evită scurtarea pinilor. Verifică cerințele de tensiune și limita portului înainte să introduci perifericul.</li>
<li>Conectează un singur dispozitiv. În Robot Configuration alege Hub-ul și familia de port corectă. La un conector DIO 0–1, N este 0 și N+1 este 1. Folosește canalul ales în desen, apoi compară cu starea fizică. Dacă două dispozitive ar ocupa același canal, repară configurația sau alege o altă conexiune documentată.</li>
<li>Un senzor active-low poate deveni activ când intrarea trece pe fals, conform fișei. Folosește rezultatul testului fizic ca verificare și nu inversa de două ori un driver care traduce deja starea. Un Axon cu ieșire analogică separată folosește intrarea analogică conform fișelor, iar comanda lui rămâne la portul servo.</li>
</ol>
<p><strong>Exemplu minimal FTC SDK.</strong> Dacă după probă un Magnetic Limit Switch configurat ca Digital Device indică fals la detectare, loghează separat starea citită și interpretarea. Pentru REV Touch Sensor configurat ca tip de senzor, poți citi starea semantică prin interfața TouchSensor.</p>
<pre><code>DigitalChannel home = hardwareMap.get(DigitalChannel.class, "homeMag");
home.setMode(DigitalChannel.Mode.INPUT);

// Apelează în bucla OpMode, după configurarea portului și proba fizică.
boolean rawHigh = home.getState();
boolean magnetDetected = !rawHigh;
telemetry.addData("DIO raw high", rawHigh);
telemetry.addData("Magnet detected", magnetDetected);
telemetry.update();</code></pre>
<h4>Imagini de referință</h4>
{{media-1}}
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://docs.revrobotics.com/duo-control/sensors/digital">REV · semnale digitale și configurare</a></li>
<li><a href="https://docs.revrobotics.com/duo-control/control-system-overview/cables-and-connectors/jst-ph-sensors-and-rs485">REV · JST PH și RS485</a></li>
<li><a href="https://www.revrobotics.com/rev-31-1389/">REV · Logic Level Converter 31-1389</a></li>
<li><a href="https://www.revrobotics.com/rev-31-1595/">REV · Control Hub și documentație</a></li>
<li><a href="https://gm0.org/en/latest/docs/power-and-electronics/connectors-and-wires.html">Sursă imagine · Conectori JST pentru senzori</a></li>
<li><a href="https://creativecommons.org/licenses/by-nc/2.0/">Licența imaginilor Game Manual 0</a></li>
<li><a href="{{lesson-senzori}}">Senzori în FTC</a></li>
<li><a href="{{lesson-kituri}}">goBILDA, REV DUO și piesele mecanice FTC</a></li>
<li><a href="{{lesson-ansamblu}}">Ansambluri CAD — mates, cursă și interferențe</a></li>
</ul>'),
  ('flywheel', 'Flywheel Physics — inerție, energie și forța asupra bilei', '8bc4c90f34e27bdf51a04f6ce78e5c56', 'f2eb80e7918dd0715c9a83516212b148', '<!-- ftc-components-field-guide -->
<h3>Flywheel FTC. Masa, raza, turația, compresia și rigiditatea</h3>
<p>Calculează inerția totală pe ax ca suma inerțiilor discurilor, roților, butucilor și componentelor rotative. Un disc uniform are J = mR²/2, un inel subțire are J ≈ mR², iar un inel gros are J = m(R_exterior² + R_interior²)/2 pentru distribuție uniformă. Două piese de 500 g pot avea inerții diferite dacă masa este concentrată în locuri diferite. La R = 50 mm, un disc uniform de 500 g are J = 0,000625 kg·m², iar un inel subțire cu aceeași masă și rază are aproximativ 0,00125 kg·m². Raza e didactică. Pentru mecanismul real folosești geometria măsurată, distribuția de masă și datele modelului. În prezența unei reduceri i = ω_motor/ω_ieșire, inerția unei sarcini reflectată la motor este J_ieșire/i² în model ideal. Dacă însumezi pe axul de ieșire, reflectă componentele la referința respectivă.</p>
<p>La 1.500 rpm, ω ≈ 157,08 rad/s. Energia rotorică a discului didactic de mai sus este aproximativ 7,71 J. Dacă după contact viteza scade la 1.350 rpm, energia aceluiași disc devine aproximativ 6,25 J. O diferență de circa 1,47 J este energia pierdută de acel rotor între două momente de observație. Separarea energiei în bilă, deformare, pierderi și energia livrată simultan de motor cere măsurători suplimentare. Nu calcula turația reală plecând direct de la TPS fără ticuri pe rotație, raport și convenția encoderului.</p>
<p>Într-un shooter cu două roți opuse care ating bila, dacă u1 și u2 sunt vitezele tangențiale la cele două contacte în sensul ieșirii, viteza idealizată a centrului este (u1 + u2)/2, iar modulul vitezei unghiulare este |u1 − u2|/(2r_bilă) pentru două contacte fără alunecare și cu geometrii simetrice. Sensul rotației îl stabilești din care roată are viteza tangențială mai mare. Acesta e un model de interpretare. Bila compresibilă schimbă raza de contact, poate patina și poate intra în unghi. Un encoder de motor nu observă direct nici viteza bilei, nici compresia.</p>
<p>La o bilă măsurată de 71 mm și un gap nominal de 62 mm, diferența geometrică totală este 9 mm. Dacă ai 64–65 mm, diferența este 7–6 mm. Pentru diametrul de 91 mm și gap 86 mm, diferența este 5 mm. Aceste cantități sunt diferențe nominale între diametru și gap, nu deformația fiecărei roți sau valoarea de sub sarcină. Măsoară gap-ul pe ambele laturi, filmează unde intră bila, urmărește deplasarea brațului care susține roata și verifică torsiunea turelei. Compară revizii cu o singură schimbare, de exemplu sprijinul brațului ori distanțierele dintre plăci. Protejează zonele de prindere și de rotație, păstrează fixarea rotorului și evaluarea echilibrării în procedura atelierului și verifică regulile sezonului înaintea probelor.</p>
<p>Planul de probă păstrează seriile de o bilă, două bile și apoi patru bile, cu tipul bilei, tensiune, turația pe ambele axe, poziția de intrare și reușita. Raportează separat viteza înainte de contact, minimul după contact și timpul de recuperare. Dacă vitezele se repetă și ținta se mută, verifică ghidajul, gap-ul și poziția turelei înainte să tragi concluzii despre regulator. Dacă a doua bilă ajunge înainte ca viteza să se recupereze, distinge intervalul de transfer de timpul necesar sistemului și păstrează măsurătorile pe fiecare ax. Două axe independente își pot pierde viteza în proporții diferite și acest lucru poate schimba și rotația bilei.</p>
<h4>Documentație și lecții înrudite</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/power-and-electronics/motor-guide/motor-power.html">GM0 · curbe de motor</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · manualul sezonului</a></li>
<li><a href="{{lesson-mecanisme}}">Șasiu, braț, lift și intake — proiectare mecanică</a></li>
<li><a href="{{lesson-transmisii}}">Axe, rulmenți, roți dințate, curele și lanț</a></li>
</ul>');

create temporary table ftc_component_media (
  lesson_key text, ordinal integer, media_type text, title text, caption text, url text,
  primary key (lesson_key, ordinal)
) on commit drop;

insert into ftc_component_media values
  ('atelier', 1, 'image', 'Cheie imbus în L', 'Compară brațul lung cu cel scurt. Richard Wheeler (Zephyris) · CC BY-SA 3.0. Licența este disponibilă la sursă.', 'https://upload.wikimedia.org/wikipedia/commons/a/af/Alan_Key.jpg'),
  ('atelier', 2, 'image', 'Tarod și cheie în T', 'Identifică unealta de filetare și mânerul ei. Omegatron · CC BY-SA 3.0. Licența este disponibilă la sursă.', 'https://upload.wikimedia.org/wikipedia/commons/7/78/Tap_and_T-wrench.jpg'),
  ('kituri', 1, 'image', 'ServoBlock și horn', 'Identifică reazemul axului și fețele de prindere. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/power-and-electronics/servo-guide/images/servoblock.jpg'),
  ('kituri', 2, 'image', 'Motor și reductor REV UltraPlanetary', 'Verifică flanșa motorului și modulul de reducere. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/power-and-electronics/motor-guide/images/glossary/ultrahex.png'),
  ('kituri', 3, 'image', 'Motor goBILDA Yellow Jacket', 'Identifică axul, reductorul și partea cu encoder. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/power-and-electronics/motor-guide/images/glossary/yellow-jacket.png'),
  ('transmisii', 1, 'image', 'Înfășurare a curelei pe fulii', 'Urmărește arcul de contact pe fulia mică. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/power-transmission/images/belt/belt-wrap-2.png'),
  ('mecanisme', 1, 'image', 'Schema orientării roților mecanum', 'Compară cele patru poziții ale rolelor. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/drivetrains/images/holonomic/gobilda-mecanum-direction.png'),
  ('mecanisme', 2, 'image', 'Clește FTC · exemplu de prindere', 'Urmărește pivotul degetelor și fețele care ating piesa. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/images/passive-intake-claw/13075-glyph-claw.png'),
  ('cablare', 1, 'image', 'Conectori JST pentru senzori', 'Compară dimensiunea și cheia conectorilor. Verifică semnalele în pinout. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/power-and-electronics/images/wiring/jst-sensor-connectors.png');

create temporary table ftc_component_refs (
  lesson_key text, ordinal integer, title text, url text, source_type text
) on commit drop;

insert into ftc_component_refs values
  ('atelier', 10, 'Game Manual 0 · scule', 'https://gm0.org/en/latest/docs/hardware-components/tools-list.html', 'docs'),
  ('atelier', 20, 'OSHA · mașină de găurit cu coloană', 'https://www.osha.gov/etools/woodworking/production/machines-tools/drill-press', 'official'),
  ('atelier', 30, 'Sursă imagine · Cheie imbus în L', 'https://commons.wikimedia.org/wiki/File:Alan_Key.jpg', 'community'),
  ('atelier', 40, 'Sursă imagine · Tarod și cheie în T', 'https://commons.wikimedia.org/wiki/File:Tap_and_T-wrench.jpg', 'community'),
  ('suruburi', 10, 'GM0 · fasteners', 'https://gm0.org/en/latest/docs/hardware-components/fastener-guide.html', 'docs'),
  ('suruburi', 20, 'Bossard · cuplu și preîncărcare', 'https://www.bossard.com/global-en/knowledge-hub/resources/technical-information/preload-and-tightening-torque/', 'docs'),
  ('suruburi', 30, 'REV · desen Color Sensor V3', 'https://www.revrobotics.com/content/docs/REV-31-1557-DR.pdf', 'docs'),
  ('materiale', 10, 'Prusa · ghid de filamente', 'https://help.prusa3d.com/filament-material-guide', 'docs'),
  ('materiale', 20, 'GM0 · imprimare 3D', 'https://gm0.org/en/latest/docs/custom-manufacturing/3d-printing.html', 'docs'),
  ('materiale', 30, 'NIOSH · imprimare în școli și makerspace', 'https://www.cdc.gov/niosh/docs/2024-103/', 'official'),
  ('kituri', 10, 'goBILDA · ServoBlocks', 'https://www.gobilda.com/servoblocks', 'docs'),
  ('kituri', 20, 'goBILDA · servo seria 2000, exemplu', 'https://www.gobilda.com/2000-series-5-turn-dual-mode-servo-25-2-torque/', 'docs'),
  ('kituri', 30, 'REV · Smart Robot Servo', 'https://docs.revrobotics.com/ion-build/motion/servos/smart-robot-servo', 'docs'),
  ('kituri', 40, 'REV · HD Hex UltraPlanetary', 'https://www.revrobotics.com/rev-41-1600/', 'docs'),
  ('kituri', 50, 'Axon · MAX+ din arhivă', 'https://docs.axon-robotics.com/archive/max', 'docs'),
  ('kituri', 60, 'Axon · MAX MK2', 'https://docs.axon-robotics.com/servos/max.md', 'docs'),
  ('kituri', 70, 'Axon · MINI MK2', 'https://docs.axon-robotics.com/servos/mini.md', 'docs'),
  ('kituri', 80, 'GM0 · familii de motoare', 'https://gm0.org/en/latest/docs/power-and-electronics/motor-guide/motor-glossary.html', 'docs'),
  ('kituri', 90, 'Sursă imagine · ServoBlock și horn', 'https://gm0.org/en/latest/docs/power-and-electronics/servo-guide/usage-tips.html', 'community'),
  ('transmisii', 10, 'Gates · catalog curele sincrone din poliuretan', 'https://www.gates.com/content/dam/documents-library/catalogs/thermoplastic-polyurethane-belt-catalogue-en.pdf', 'docs'),
  ('transmisii', 20, 'GM0 · curele sincrone', 'https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html', 'docs'),
  ('transmisii', 30, 'goBILDA · set de roți conice 14:28', 'https://www.gobilda.com/2-1-ratio-bevel-gear-set-8mm-rex-bore-pinion-gear/', 'docs'),
  ('ansamblu', 10, 'REV Control Hub · dimensiuni', 'https://revrobotics.eu/content/docs/REV-31-1595-UM.pdf#page=34', 'docs'),
  ('ansamblu', 20, 'REV Expansion Hub · dimensiuni', 'https://revrobotics.ca/content/docs/REV-31-1153-GS.pdf#page=24', 'docs'),
  ('ansamblu', 30, 'REV · desenul plăcii de baterie 41-1166', 'https://www.revrobotics.com/content/docs/REV-41-1166-DR.pdf', 'docs'),
  ('mecanisme', 10, 'GM0 · cinematica mecanum', 'https://gm0.org/en/latest/docs/software/concepts/kinematics.html', 'docs'),
  ('mecanisme', 20, 'GM0 · tipuri de intake activ', 'https://gm0.org/en/latest/docs/common-mechanisms/active-intake/types-of-intakes.html', 'docs'),
  ('mecanisme', 30, 'GM0 · clești și passive intake', 'https://gm0.org/en/latest/docs/common-mechanisms/passive-intake-claw.html', 'docs'),
  ('mecanisme', 40, 'Sursă imagine · Schema orientării roților mecanum', 'https://gm0.org/en/latest/docs/common-mechanisms/drivetrains/holonomic.html', 'community'),
  ('senzori', 10, 'REV · Touch Sensor', 'https://www.revrobotics.com/rev-31-1425/', 'docs'),
  ('senzori', 20, 'REV · Color Sensor V3, desen', 'https://www.revrobotics.com/content/docs/REV-31-1557-DR.pdf', 'docs'),
  ('senzori', 30, 'REV · Distance Sensor 2m', 'https://www.revrobotics.com/rev-31-1505/', 'docs'),
  ('senzori', 40, 'REV · Magnetic Limit Switch', 'https://www.revrobotics.com/rev-31-1462/', 'docs'),
  ('senzori', 50, 'REV · Digital LED Indicator', 'https://docs.revrobotics.com/ion-control/accessories/digital-led-indicator', 'docs'),
  ('senzori', 60, 'Axon · ieșirea analogică', 'https://docs.axon-robotics.com/servos/analog-output.md', 'docs'),
  ('cablare', 10, 'REV · semnale digitale și configurare', 'https://docs.revrobotics.com/duo-control/sensors/digital', 'docs'),
  ('cablare', 20, 'REV · JST PH și RS485', 'https://docs.revrobotics.com/duo-control/control-system-overview/cables-and-connectors/jst-ph-sensors-and-rs485', 'docs'),
  ('cablare', 30, 'REV · Logic Level Converter 31-1389', 'https://www.revrobotics.com/rev-31-1389/', 'docs'),
  ('cablare', 40, 'REV · Control Hub și documentație', 'https://www.revrobotics.com/rev-31-1595/', 'docs'),
  ('cablare', 50, 'Sursă imagine · Conectori JST pentru senzori', 'https://gm0.org/en/latest/docs/power-and-electronics/connectors-and-wires.html', 'community'),
  ('flywheel', 10, 'GM0 · curbe de motor', 'https://gm0.org/en/latest/docs/power-and-electronics/motor-guide/motor-power.html', 'docs'),
  ('flywheel', 20, 'FIRST · manualul sezonului', 'https://ftc-resources.firstinspires.org/ftc/game', 'official');

create temporary table ftc_component_routes (
  lesson_key text primary key, public_id bigint unique, team_node_id bigint unique
) on commit drop;

insert into ftc_component_routes
select c.lesson_key, n.id, t.id
from ftc_component_lessons c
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
  if (select count(*) from ftc_component_routes) <> (select count(*) from ftc_component_lessons)
  then raise exception 'Missing or conflicting FTC component lessons'; end if;

  for lesson in select c.*, r.public_id as node_id, r.team_node_id
                from ftc_component_lessons c join ftc_component_routes r using(lesson_key)
                order by r.public_id
  loop
    select content into strict public_intro from public.atlas_nodes
      where project_id='ftc-main' and id=lesson.node_id for update;
    select content into strict team_intro from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=lesson.team_node_id for update;

    if position('<!-- ftc-components-field-guide -->' in public_intro) > 0
       and position('<!-- ftc-components-field-guide -->' in team_intro) > 0
    then continue; end if;
    if md5(public_intro) is distinct from lesson.public_md5
       or md5(team_intro) is distinct from lesson.team_md5
    then raise exception 'Existing FTC lesson changed: %', lesson.title; end if;

    public_extension := lesson.extension;
    team_extension := lesson.extension;
    for dest in select * from ftc_component_routes loop
      marker := '{{lesson-'||dest.lesson_key||'}}';
      public_extension := replace(public_extension, marker, 'https://ftcprogrammingatlas.com/node/'||dest.public_id);
      team_extension := replace(team_extension, marker, 'https://ftcprogrammingatlas.com/#team-1-node-'||dest.team_node_id);
    end loop;
    for medium in select * from ftc_component_media where lesson_key=lesson.lesson_key order by ordinal loop
      insert into public.atlas_node_media(project_id,node_id,media_type,title,caption,external_url,sort_order)
      values('ftc-main',lesson.node_id,medium.media_type,medium.title,medium.caption,medium.url,200+medium.ordinal*10)
      returning id into public_id;
      insert into public.atlas_team_node_media(project_id,team_id,node_id,media_type,title,caption,external_url,sort_order)
      values('ftc-main',1,lesson.team_node_id,medium.media_type,medium.title,medium.caption,medium.url,200+medium.ordinal*10)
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
    from ftc_component_refs r
    where r.lesson_key=lesson.lesson_key and not exists (
      select 1 from public.atlas_document_references ref where ref.project_id='ftc-main'
        and ref.node_scope='public' and ref.public_node_id=lesson.node_id and ref.url=r.url
    );
    insert into public.atlas_document_references(project_id,node_scope,team_id,team_node_id,title,url,source_type,sort_order)
    select 'ftc-main','team',1,lesson.team_node_id,r.title,r.url,r.source_type,r.ordinal
    from ftc_component_refs r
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
  select count(*) into matches from ftc_component_routes r
    join public.atlas_nodes n on n.project_id='ftc-main' and n.id=r.public_id
    join public.atlas_team_nodes t on t.project_id='ftc-main' and t.team_id=1 and t.id=r.team_node_id
    where position('<!-- ftc-components-field-guide -->' in n.content)>0
      and position('<!-- ftc-components-field-guide -->' in t.content)>0;
  if matches <> (select count(*) from ftc_component_lessons)
  then raise exception 'FTC components course was not updated in both scopes'; end if;
end
$apply$;

commit;

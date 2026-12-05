-- Expand the ten existing CAD & Mechanical lessons for Global and InfotronX.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table cad_course (
  lesson_key text primary key, title text unique, expected_md5 text, extension text
) on commit drop;

insert into cad_course values
  ('atelier', 'Atelierul FTC — scule, siguranță și buget', 'daefe23464b0906b66bcb7739c9f2c3a', '<h3>Galerie și demonstrații</h3>
{{media-1}}
{{media-2}}
<h3>Primul laborator. Pregătește bancul și alege trusa</h3>
<p>Începe cu un profil scurt, două eclise, șuruburi din kit, două piulițe și un distanțier. Obiectivul este să construiești un colț care rămâne la unghiul dorit când îl desfaci și îl montezi din nou. Pune pe banc o tavă pentru piese, o zonă pentru măsurare și o zonă de lucru cu marginea liberă. Alege un operator și un coleg care urmărește instrucțiunile, consemnează măsurătorile și poate semnala oprirea. Schimbați rolurile la a doua montare. Învață să predai același ansamblu altcuiva înainte să exersezi viteza.</p>
<p>Când intervii asupra robotului, faci mai întâi o oprire normală, apoi deconectezi alimentarea după procedura atelierului. Te uiți separat unde ar putea cădea o piesă, unde se întoarce un braț și ce rămâne întins. Sprijini subansamblul într-o poziție stabilă, cu un suport adecvat și cu traseul de lucru liber. Pentru o turelă, zona de interes cuprinde și ceea ce poate prinde între turnantă și cadrul fix. Pentru un lift, include etajele superioare, șnurul și orice contragreutate. Un coleg nou trebuie să poată arăta aceste zone pe robot înainte de a primi o sculă.</p>
<h3>Ce pui în fiecare sertar</h3>
<ul>
<li><strong>Montaj frecvent.</strong> Imbusuri cu capăt drept pentru strângere, imbusuri cu bilă pentru acces înclinat când producătorul permite, tubulare scurte și lungi, prelungitor, clichet mic, chei inelare, biți potriviți și mâner de precizie. O tubulară lungă ajunge la o piuliță când șurubul iese mult din ea. Cheia inelară poate ține piulița într-un spațiu în care diametrul exterior al tubularei ar lovi tabla.</li>
<li><strong>Prindere.</strong> Menghină fixată pe banc, bacuri moi, cleme rapide pentru poziționare, cleme cu șurub pentru strângere controlată, două cale paralele și resturi de material pentru protejarea fețelor. Alegi o prindere suficient de rigidă pentru operație. Verifică dacă scula va avea acces pe întreaga traiectorie și dacă bucata desprinsă va fi sprijinită.</li>
<li><strong>Trasare și inspecție.</strong> Echer de mecanic, riglă metalică, ruletă pentru gabarit, șubler, micrometru când ai nevoie de el, lamă de calibrare, calibre de pas metric și imperial, lanternă și marker lavabil. O lanternă așezată în spatele echerului poate arăta lumina printr-o fantă. Confirmi apoi cu o metodă de măsură potrivită toleranței.</li>
<li><strong>Găurire și finisare.</strong> Burghie adecvate materialului și diametrului, limitator de adâncime atunci când utilajul îl permite, unelte de debavurat, pilă plată și pilă rotundă fiecare cu mâner, perie pentru așchii, tarozi și manerul dedicat. Pentru un tarif de atelier cere să fie inclusă debavurarea, fiindcă o muchie aspră poate rămâne ascunsă imediat sub o bridă de cablu.</li>
<li><strong>Cabluri și întreținere.</strong> Clește pentru dezizolare, clește pentru sertizare cu matrița conectorului, clește de tăiat coliere la nivel, bandă de etichetare și cutie pentru terminale. Ține consumabilele separate de piesele mecanice și urmează documentația conectorului. Foarfeca pentru coliere și cleștele pentru siguranțe de ax rezolvă sarcini diferite.</li>
<li><strong>Verificare în condiții speciale.</strong> O cheie dinamometrică adecvată intervalului mic de cuplu se folosește când ansamblul are specificație și atelierul poate verifica instrumentul. Un comparator cu suport stabil arată abateri la rotirea unui ax. Un extractor dedicat poate elibera o piesă când accesul și geometria permit. Împrumută aceste instrumente și cere instruire înainte de a le introduce în rutina echipei.</li>
</ul>
<h3>Citește accesul înainte să comanzi o sculă</h3>
<p>Ai un șurub în mijlocul unui profil. Introdu o cheie dreaptă cu robotul pregătit pentru intervenție și măsoară spațiul pe axa șurubului. Desenează cercul pe care îl mătură mânerul la rotație. Poți întoarce scula cu un arc de 60 de grade sau ai doar zece? Dacă mânerul se lovește de traversă, caută un bit cu acces axial sau schimbă orientarea șurubului la următoarea revizie. Dacă piulița e inaccesibilă, compară o piuliță captivă, o placă cu filet verificat și o gaură de acces. Presupunerea că orice șurub vizibil poate fi servisat costă timp în pit.</p>
<p>Vezi cum reacționează îmbinarea în primele rotații. Capul trebuie să stea aliniat, scula să intre complet, iar șurubul să pornească ușor cu mâna. La o șurubelniță electrică, verifică direcția, zona de posibilă prindere a degetelor și cursa bitului. Când ajunge aproape de capăt, oprește apropierea. La proba didactică observă diferența dintre ambreiajul care declanșează, bitul care scapă din amprentă și piulița care se rotește cu șurubul. Același zgomot în atelier poate ascunde trei cauze care cer intervenții diferite.</p>
<h3>Laborator ghidat de aproximativ o oră</h3>
<ol>
<li><strong>Pregătire, zece minute.</strong> Sortează materialul după funcție. Etichetează zonele de piese curate, piese la inspecție și piese de aruncat. Fotografiază masa cu sculele așezate în ordinea utilizării. Găsește specificațiile pentru două dimensiuni de șurub din inventarul real. Arată colegului diferența dintre mărimea vârfului bitului și mărimea cozii care intră în suport.</li>
<li><strong>Montaj uscat, zece minute.</strong> Poziționează două profile cu o eclisă. Pune toate șuruburile la loc cu degetele și verifică dacă pot prinde liber. Așază echerul lângă colț și decide dacă fața lui de referință stă pe canal sau pe muchia eclisei. Desenează pe poză unde vei ține piulița și din ce direcție vei intra cu imbusul.</li>
<li><strong>Montaj controlat, cincisprezece minute.</strong> Apropie elementele de fixare gradual, controlând dacă echerul rămâne așezat. Aplică procedura de strângere aprobată. Măsoară poziția față de margine și marchează pe fotografie ordinea de verificare. Dezasamblează proba. Datele obținute se folosesc ca etalon pentru colegul care face montajul al doilea.</li>
<li><strong>Repetare, cincisprezece minute.</strong> Schimbați rolurile. Colegul urmează instrucțiunile scrise și își notează timpii. Dacă folosește altă sculă, cere să explice avantajul de acces. Comparați geometria finală și consemnați dacă una dintre montări a necesitat sprijin suplimentar sau rearanjarea clemelor.</li>
<li><strong>Predare, zece minute.</strong> Curăță sculele și pune fiecare dimensiune în locașul ei. Consemnează ce lipsește, ce s-a tocit și ce piesă trebuie izolată. Pentru montaj repetat, pregătește o trusă mică ce include două chei pentru operațiile cele mai frecvente, tava pentru piese și desenul propriu al colțului, astfel încât al treilea elev să reia proba direct.</li>
</ol>
<h3>Trusa de pit și ce lași lângă banc</h3>
<p>Pregătește înainte de competiție o trusă de pit pentru operațiile aprobate acolo. Pornește de la trei intervenții reale, de exemplu strângere accesibilă la suport, schimb de roată și schimb de distanțier. Pune într-o pungă marcată sculele, șuruburile și piesele de rezervă necesare intervenției. Simulează schimbul fără să ghicești ce lipsește și verifică întâi regulile evenimentului. Dacă pentru o piesă de rezervă trebuie să scoți alte trei subansamble, acea dependență intră în revizia proiectului și în instrucțiunea de schimb.</p>
<p>La atelier, urmărești disponibilitatea intrărilor consumabile și starea sculei după utilizare. Numărarea simplă poate preveni cumpărături greșite. Un set de șapte imbusuri poate conține o singură cheie folosită zilnic, deci al doilea set oferă o singură rezervă pentru acea dimensiune. Dacă echipa lucrează pe două bănci, poți lua individual dimensiunea critică și păstra setul complet într-un loc comun. Pentru materialul de practică refolosește resturi cu muchii finite. Pentru îmbinarea testată folosește piese cunoscute și marchează orice filet deteriorat.</p>
<h3>Cinci simptome din atelier și ce investighezi</h3>
<ul>
<li>Bitul intră puțin într-un cap cu urme. Verifică dacă locașul e murdar, dacă bitul este corect și dacă există suficient acces axial. Forțarea cu o dimensiune apropiată poate rotunji amprenta și poate transforma operația într-o extracție.</li>
<li>Profilul se repoziționează când aplici efort. Oprește și schimbă sprijinul. Marchează poziția clemei și traseul sculei. Un bloc de sprijin pus corect reduce tendința de torsiune și îți lasă control asupra locului în care se mișcă piesa dacă fixarea cedează.</li>
<li>Șublerul îți dă trei numere diferite. Mută piesa în zona curată, inspectează bavura și revino la aliniere. Dacă diferența persistă în același punct, descrie chiar distribuția măsurătorilor înainte să alegi o medie.</li>
<li>Mai multe persoane folosesc aceeași sculă și rămân piese desfăcute pe banc. Pune piesele fiecărui subansamblu într-o tavă etichetată cu revizia. Întâi termini o operație completă, apoi predai scula și ansamblul.</li>
<li>Protecția sau spațiul de lucru împiedică poziționarea. Cere mentorului să aleagă o metodă și o fixare adecvată. Pentru proba de începători înlocuiește operația pe utilaj cu o piesă deja pregătită.</li>
</ul>
<p><strong>Verificare individuală.</strong> Explică de ce un capăt cu bilă poate ajuta la apropiere și de ce ai alege un capăt drept pentru prinderea finală. Desenează accesul pentru două scule și indică distanțele pe robot. Alege trei consumabile pentru următoarea săptămână pe baza operațiilor numărate. La predare, colegul îți citește instrucțiunile cu voce tare și arată locul în care s-ar opri dacă piesa se mișcă. Corectează textul până când amândoi numiți același punct și aceeași sculă.</p>
<h3>Surse și fișiere de lucru</h3><ul>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/tools-list.html">Game Manual 0 · inventar de scule</a></li>
<li><a href="https://www.osha.gov/etools/woodworking/production/machines-tools/drill-press">OSHA · mașină de găurit cu coloană</a></li>
<li><a href="https://commons.wikimedia.org/wiki/File:Repair_tool_kit.jpg">Trusă cu bormașină, chei și clești · Wilfredor</a></li>
<li><a href="https://commons.wikimedia.org/wiki/File:Bench_Vice.jpg">Menghină de banc · SamuelDutta</a></li>
</ul><h4>Atribuirea imaginilor</h4><ul>
<li><a href="https://commons.wikimedia.org/wiki/File:Repair_tool_kit.jpg">Trusă cu bormașină, chei și clești · Wilfredor</a> · <a href="https://creativecommons.org/licenses/by-sa/4.0/">licență</a>.</li>
<li><a href="https://commons.wikimedia.org/wiki/File:Bench_Vice.jpg">Menghină de banc · SamuelDutta</a> · <a href="https://creativecommons.org/licenses/by-sa/4.0/">licență</a>.</li>
</ul>'),
  ('masurare', 'Șublerul, măsurarea și toleranțele', '7e199bc6b8112264b0ca639940912a15', '<h3>Galerie și demonstrații</h3>
{{media-1}}
{{media-2}}
<h3>Primul pas este să stabilești ce măsori</h3>
<p>Ai în mână o placă de aluminiu cu patru găuri și un senzor care se prinde în două. Întrebarea „ce dimensiuni are placa?” poate duce la zece cifre și la un desen care rămâne inutil. Notează întâi ce decizie vei lua. Pentru poziția senzorului îți trebuie fața pe care se așază, originea pentru cote și centrele găurilor care îi fixează orientarea. Pentru a decide ce lungime de șurub încape, îți trebuie grosimea locală și spațiul disponibil în spate. Instrumentul se alege după mărime, toleranță, acces și forma pe care o atinge.</p>
<p>Pune piesa pe fața stabilă și marchează trei repere simple. A este fața pe care placa se așază pe profil. B este muchia lungă care urmărește profilul. C este capătul din stânga văzut dintr-o orientare desenată. Consemnează care este partea superioară. Când dai un număr de forma x = 26 mm, colegul trebuie să poată pune zero exact unde ai pus tu. Dacă muchia este tăiată grosier și montajul se poziționează într-un știft, reperul util poate deveni axa știftului. Lasă o fotografie adnotată și verifică dacă descrierea se potrivește cu montajul real.</p>
<h3>Instrumente și greșeli de citire</h3>
<ul>
<li>Cu ruleta și cu rigla metalică verifici gabaritul general, poziția aproximativă a unei traverse și scara șablonului imprimat. Citește perpendicular pe gradație. Dacă un capăt al riglei a fost uzat, verifică referința sau măsoară diferența între două gradații cunoscute.</li>
<li>Cu echerul verifici dacă există o abatere vizibilă între două fețe. Fața scurtă trebuie să stea în întregime pe reper. Bavura ascunsă sub talpă poate imita un colț prost. Reia cu echerul întors dacă geometria și metoda permit și observă dacă abaterea urmărește instrumentul.</li>
<li>Cu șublerul măsori margini, găuri accesibile, trepte și adâncimi moderate. Fălcile exterioare trebuie să atingă piesa cât mai stabil, fără forțare. La interior, contactul se așază pe diametrul corect, nu pe o coardă scurtă din cauza poziției laterale.</li>
<li>Cu micrometrul exterior verifici grosimi sau diametre atunci când domeniul lui și precizia cerută îl fac potrivit. Folosești forța de apăsare recomandată de fabricant, sprijini instrumentul și lași piesa să se stabilizeze la temperatura de măsurare. Răsucești piesa pentru a vedea dacă orientarea schimbă citirea.</li>
<li>Un set de lame calibrate oferă o metodă pentru o fantă accesibilă, iar un calibru trece/nu trece îți poate oferi decizia pentru o limită declarată. Un burghiu aflat în trusă poate aproxima rapid o gaură, dar coada reală are nevoie de măsurare și testul improvizat are incertitudine proprie.</li>
<li>Un comparator montat pe un suport rigid permite observarea variației când rotești o piesă. Rezultatul include geometria piesei, centrajul și fixarea. Repetă după ce cureți suprafețele și montezi piesa din nou dacă vrei să afli de unde vine variația.</li>
</ul>
<h3>Separă valoarea citită de valoarea acceptată</h3>
<p>Un nominal de 40 mm apare pe desen. Toleranța este 40,00 ± 0,15 mm, deci limitele sunt 39,85 și 40,15 mm. Trei citiri de 40,07, 40,08 și 40,07 mm descriu repetabilitatea din această probă. Media lor este aproximativ 40,073 mm. Asta îți spune cât de apropiate sunt citirile între ele. Ai verifica și instrumentul cu o referință adecvată ca să vezi dacă are un decalaj. Dacă proba este evaluată foarte aproape de limită, consultă regula de decizie a atelierului. O citire de 40,14 mm poate fi neconcludentă dacă incertitudinea relevantă depășește diferența până la 40,15.</p>
<p>Rezoluția este schimbarea minimă pe care o arată scala sau afișajul. Repetabilitatea este împrăștierea citirilor în condiții asemănătoare. Acuratețea și specificația producătorului cer condiții care includ domeniul, modul de măsurare și uneori temperatura. Pentru un prototip din carton diferențe sub câteva zecimi pot avea relevanță mică. Pentru un ansamblu de rulmenți, disputa despre zecimi se rezolvă cu datele desenului și o metodă adecvată, la care atelierul înțelege sursele de abatere.</p>
<h3>Coordonate dintr-o placă de probă</h3>
<p>Ai două găuri de 4,25 și 4,29 mm și poți măsura 20,26 mm între marginile exterioare opuse, aliniat cu centrele. Distanța estimată dintre centre este 20,26 − (4,25 + 4,29) ÷ 2 = 15,99 mm. Această estimare depinde de faptul că instrumentul a atins margini pe aceeași direcție. Dacă găurile sunt decupate neuniform, folosește pini adecvați și măsoară între ei sau cere o metodă optică ori de coordonate, după caz.</p>
<p>Pentru coordonata primei găuri, de la marginea C până la marginea apropiată citești 9,88 mm. Adaugi 2,125 mm și obții aproximativ 12,01 mm. A doua gaură ar avea coordonata estimată de 28,00 mm pe aceeași axă dacă sunt perfect coliniare. Măsoară și distanțele până la muchia B. Dacă rezultă y = 10,02 mm pentru prima și y = 10,37 pentru a doua, distanța pe linia centrelor are o componentă laterală. Desenul final trebuie să reflecte intenția de proiectare, cerința de montaj și abaterile permise. Verifică valorile nominale ale componentei pe care o vei monta.</p>
<h3>Laborator. De la măsurările brute la o piesă verificabilă</h3>
<ol>
<li>Alege o componentă simplă cu două găuri și un conector, de exemplu o placă demonstrativă. Verifică dacă modelul 3D sau desenul oficial există. Într-un tabel distinct marchează datele din fișă și datele culese în atelier, astfel încât sursa fiecărei cote să rămână vizibilă.</li>
<li>Cu robotul în stare de intervenție după procedură, decide ce față de montaj este A și care două direcții formează coordonatele. Așază piesa de probă pe o suprafață curată. Fă o fotografie perpendiculară pe placă, include rigla doar pentru context și adaugă săgeți pentru repere.</li>
<li>Verifică zero și notează instrumentul. Măsoară trei grosimi în puncte distincte și scrie coordonatele punctelor. Pentru repetabilitate, repetă aceeași măsurare de trei ori cu reașezarea sculei. Cele două seturi răspund la întrebări diferite, distribuția locală a grosimii și repetabilitatea metodei.</li>
<li>Cartografiază găurile. Compară cu fișa tehnică și scrie în lista de nelămuriri orice diferență peste pragul ales pentru probă. Cere colegului să refacă citirea fără să îi spui ce valoare ai obținut. Comparați întâi locul din care măsurați și abia apoi numerele.</li>
<li>Desenează anvelopa cablului: lungimea corpului mufei, direcția de introducere și accesul pentru deconectare. O gaură perfect cotată nu salvează un montaj când mufa lovește placa vecină. Păstrează anvelopa ca geometrie de verificare pentru capitolul de ansamblu CAD.</li>
<li>Compară șablonul la scară cu piesa reală. Verifică întâi o distanță de control, de exemplu 60 mm, atât pe orizontală, cât și pe verticală dacă suspectezi scalare. Înregistrează dacă poți trece prin găuri cu șuruburile potrivite și dacă ansamblul se poate strânge în poziția cerută.</li>
<li>Predă o fișă cu dată, orientare, sursă, unități, instrument, fotografii și rezultat. La o cotă controversată, scrie și de ce ai declarat-o utilă montajului. Păstrează datele inițiale când actualizezi desenul deoarece vei avea nevoie de ele dacă partea fizică și modelul se schimbă în ritmuri diferite.</li>
</ol>
<h3>Exerciții cu rezultat</h3>
<p><strong>Ax și rulment.</strong> Ai ax între 7,96 și 7,99 mm, iar piesa pereche are alezaj între 8,01 și 8,04 mm. Cel mai mic joc diametral ideal este 8,01 − 7,99 = 0,02 mm. Cel mai mare este 8,04 − 7,96 = 0,08 mm. Dacă adaugi abaterea de aliniere a două suporturi, alegerea nu mai rezultă doar din aceste două diametre. Verifică planul și suporturile la asamblare. Perechea poate intra separat în fiecare suport și totuși să meargă greu când axele celor două sunt decalate.</p>
<p><strong>Rampă și înălțime.</strong> Un prag are 9,6 mm în centru și 10,2 mm într-un colț. Garda măsurată pe robotul încărcat e 10,0 mm în dreptul plăcii și mai mică la o traversă. Raportează valorile împreună cu poziția. Pentru a verifica trecerea pornești de la traseul de contact și punctul cel mai restrictiv. Dacă schimbi roțile sau înălțimea, refaci proba în aceeași orientare și pe aceeași suprafață.</p>
<p><strong>Diagnoză statistică scurtă.</strong> Patru piese din același lot au 3,16, 3,15, 3,14 și 3,24 mm. Verifică dacă ultima provine dintr-un punct cu bavură, dacă pui instrumentul în altă orientare sau dacă piesa este din alt lot. Reia măsurările fără să elimini valoarea din fișă. O explicație bună indică o observație verificabilă, cine a confirmat-o și rezultatul măsurării după schimbarea metodei.</p>
<p><strong>Criteriu de final.</strong> Dă unei persoane fișa și componenta și cere-i să reconstruiască cele două centre cu aceeași metodă. Comparați rezultatele fără a rotunji devreme și cere-i să arate exact pe piesă unde sunt reperele. Dacă aveți coordonate apropiate, dar origini diferite, desenul încă are nevoie de o vedere orientată și de două săgeți. Dacă metoda dă un rezultat prea incert pentru toleranța cerută, declară că decizia necesită instrument sau proces mai potrivit și reia verificarea.</p>
<h3>Metodă pentru un ax care bate la rotație</h3>
<p>Pe un ax accesibil, întrebarea poate fi dacă se schimbă poziția suprafeței în timp ce îl rotești manual în montaj. O citire cu șublerul în două axe arată diametre, iar măsurarea dintr-un punct fix cu un comparator arată variația față de acest reper. Montează comparatorul conform instrucțiunilor, cu suportul sprijinit pe cadrul fix și cu palpatorul așezat în direcția relevantă. Pregătește ansamblul pentru intervenție și verifică prin rotație manuală. Marchează pozițiile cu abaterile maxime și minime. Diferența lor este variația totală indicată în acea configurație.</p>
<p>Repetă după ce cureți suprafețele de contact, apoi după ce schimbi orientarea sau sprijinul conform montajului. Dacă maximul urmărește marcajul axului, ai o pistă diferită față de proba în care maximul urmărește poziția suportului. Verifică și jocul rulmentului printr-o deplasare radială controlată, fără să depășești condițiile de probă. Notează cât ai obținut, la ce distanță de rulment era palpatorul și dacă citirea se repetă. O deplasare mare la capăt poate fi accentuată de brațul mai lung față de reazem.</p>
<p>Exemplu. Citirile față de zero la patru poziții sunt +0,04, −0,01, −0,05 și +0,02 mm. Între valorile observate ai 0,09 mm. O măsurare doar în patru puncte poate rata un extrem, deci rotește lent pe toată tura și urmărește acul. Dacă toleranța documentată este 0,08 mm în acea configurație, valorile observate justifică investigație. Fără desen și metoda de referință mai ai nevoie de criteriul care leagă acea citire de acceptarea piesei.</p>
<p>În fișa finală păstrează o imagine a montajului de măsurare. Doi elevi pot obține numere diferite din cauza palpatorului sau a sprijinului. Le poți compara corect după ce ai confirmat sensul, poziția și condițiile de contact. Acesta e același principiu folosit pentru offsetul unei roți de odometrie și grosimea unei plăci.</p>
<h3>Surse și fișiere de lucru</h3><ul>
<li><a href="https://ftcprogrammingatlas.com/downloads/cad-mechanical/fisa-masuratori.csv">Fișă CSV de măsurători</a></li>
<li><a href="https://commons.wikimedia.org/wiki/File:Messschieber_digital.jpg">Șubler digital · Strahlehans</a></li>
</ul><h4>Atribuirea imaginilor</h4><ul>
<li><a href="https://commons.wikimedia.org/wiki/File:Messschieber_digital.jpg">Șubler digital · Strahlehans</a> · <a href="https://creativecommons.org/licenses/by-sa/3.0/">licență</a>.</li>
<li><a href="https://www.youtube.com/watch?v=kOhVFZDPITE">Mitutoyo · Citirea nonierului în inch pe YouTube</a></li>
</ul>'),
  ('filete', 'Șuruburi, piulițe, șaibe și strângere', 'e00cf5e8093a4aa30845fc4069783c6d', '<h3>Galerie și demonstrații</h3>
{{media-1}}
{{media-2}}
{{media-3}}
{{media-4}}
<h3>Prindere prin gaură sau în material</h3>
<p>Pe o structură FTC aceeași lungime de șurub poate lucra într-o piuliță metalică, într-un suport filetat de producător sau într-o inserție instalată în plastic. La prinderea prin gaură poți controla direct ce iese dincolo de piuliță, dar ai nevoie de acces pentru a o sprijini. La filetul orb dintr-un bloc ai o suprafață exterioară liberă, iar lungimea utilă se termină înainte de fundul găurii. La inserție contează și legătura inserției cu plasticul. Faptul că șurubul intră ușor confirmă compatibilitatea la înfiletare. Rezistența se verifică prin documentație și prin testul ansamblului la sarcina proiectată.</p>
<p>Filetul are diametru major, diametru minor și pas. Diametrul major măsurat pe piesa fizică poate fi puțin sub nominal. Pasul este distanța axială între vârfurile a două spire succesive. La filete imperiale întâlnești frecvent numărul de spire pe inch, notat TPI. De exemplu, la 32 TPI pasul este 25,4 ÷ 32 = 0,79375 mm. Este apropiat de unele valori metrice, așa că verifici cu un calibru potrivit și cu fișa piesei. În cutia comună etichetează diametru, pas, lungime, cap și codul de comandă.</p>
<h3>Calculează lungimea înainte de montare</h3>
<p>Prindere demonstrativă. Fața frontală are 2,0 mm, eclisa din spate are 3,0 mm, iar șaiba are 0,8 mm. Până la fața piuliței consumi 5,8 mm de sub cap. Dintr-un șurub de 12 mm rămân 6,2 mm pentru piuliță și protruzie. Dacă piulița are profilul exemplar de 4,0 mm, calculul lasă 2,2 mm. Acum verifică dacă prin cei 2,2 mm trece un cablu, dacă piulița este de fapt mai înaltă și dacă toate spirele necesare intră în zona activă de blocare. În aceeași prindere, un șurub parțial filetat poate avea zona netedă ajunsă în dreptul piuliței. Citește desenul, apoi verifică proba.</p>
<p>Într-o gaură oarbă ai alt bilanț. Pentru un șurub de 10 mm care traversează 4 mm de material și 1 mm de șaibă, intrarea nominală este 5 mm. Presupune că fișa indică doar 4 mm de filet util înainte de zona neterminată. Șurubul poate ajunge la fund sau poate bloca pe zona incompletă înainte de a comprima piesa. Rezolvă cu o lungime aprobată și o angajare confirmată. Adăugarea la întâmplare a mai multor șaibe poate sacrifica spațiul de acces și poate schimba încărcarea capului.</p>
<h3>Citește urmele dintr-o îmbinare desfăcută</h3>
<p>O pată lustruită în jurul unei găuri poate arăta frecare sau deplasare. O gaură ovalizată după probă sugerează că s-a transmis sarcină prin contact pe margine. O adâncitură în plastic sub șaibă indică o presiune locală mare sau deformare în timp. Verifică dacă ansamblul s-a mișcat după montaj și dacă sarcina exterioară a urmat traseul gândit. Fotografiază înainte de a șterge sau schimba piesele. La un colț mecanic rigid, o urmă deplasată pe capul șurubului indică mișcare de rotație relativă. Un șurub fără rotație vizibilă poate fi încă slăbit prin tasare, deformare sau ruperea filetului.</p>
<p>Pentru atingerea unui cuplu specificat, citește instrucțiunea exactă, starea filetului, domeniul instrumentului și ordinea de strângere. Condiția uscată, lubrifierea și adezivul pot schimba relația dintre rotirea aplicată și efortul axial. Un produs de blocare chimică se alege după compatibilitate cu materialele și demontare, după indicațiile fabricantului și ale atelierului. Există materiale plastice sensibile la anumite produse. Dacă schema furnizorului prescrie piuliță autoblocantă, respectă angajarea și politica de reutilizare recomandată. Cuplul din mâner nu este măsurarea directă a preîncărcării fără un model și o calibrare validă.</p>
<h3>Laborator cu două prinderi verificate</h3>
<ol>
<li>Alege pe banc două plăci și patru elemente de asamblare aprobate. Începe cu gaură de trecere și acces pe ambele fețe. Desenează sarcina statică de probă și punctul în care împingi ansamblul. Stabilește cu mentorul limita probei pentru piese și echipament.</li>
<li>Construiește o fișă de montaj cu grosimea fiecărui strat. În fotografii marchează șaiba care sprijină suprafața, fața piuliței și direcția sculei. Confirmă că șurubul poate intra manual suficient pentru a începe montajul fără filet strâmb.</li>
<li>Prinde prima variantă conform documentației și marchează fața piesei și capul. Înregistrează distanța dintre două repere. Execută aceeași verificare manuală, în condiții aprobate, pentru varianta a doua. Notează senzația și numărul măsurat ca observații distincte.</li>
<li>Dacă ansamblul s-a mișcat, desfă cu metoda atelierului, păstrează orientarea și uită-te la urmele de sub cap și pe găuri. Controlul poziției poate veni dintr-un opritor geometric, dintr-o pereche de găuri, dintr-un știft sau dintr-o suprafață de reazem. Desenează ce ai schimba și motivează cum se mută traseul forței.</li>
<li>În a doua probă folosește un suport cu gaură oarbă pregătit de atelier. Măsoară adâncimea accesibilă și consultă desenul pentru zona complet filetată. Calculează lungimea pentru fiecare variantă disponibilă. Alege și explică ce variantă poate asigura atât prinderea, cât și spațiul de capăt.</li>
<li>Predă ansamblul colegului împreună cu sculele și instrucțiunea de montaj. Cere-i să identifice o greșeală posibilă de asamblare din desen și să arate cum o detectează fără să deterioreze piesa. Dacă șuruburile arată identic, salvează și identificarea după cod și recipient.</li>
</ol>
<h3>Îmbinarea într-un robot care se lovește de teren</h3>
<p>O prindere poate părea bună după ce o miști o singură dată. Într-un șasiu care frânează și schimbă direcția, sarcinile se repetă și se inversează. Pregătește o probă sub sarcină controlată, cu zonele de risc protejate și fără oameni pe traiectorie. Compară jocul inițial cu jocul după probă. Folosește o poză cu scară și un reper care îți permite să reproduci poziția. Dacă un suport stă mai bine cu patru șuruburi, află și de ce. Poate ai crescut distanța dintre elementele care rezistă la moment ori ai folosit o zonă rigidă. Uneori motivul este dispariția unei deformări locale după adăugarea unei plăci de sprijin.</p>
<p><strong>Exercițiu.</strong> Două șuruburi sunt la 16 mm între centre, iar un suport încărcat lateral ridică un moment idealizat de 1,6 N·m. Dacă îl modelezi doar ca două forțe opuse concentrate, fiecare are modulul 1,6 ÷ 0,016 = 100 N. La distanța de 32 mm, același model dă 50 N. Legătura reală distribuie efortul și prin contactul fețelor, iar șuruburile au forțe și din strângere. Exemplul explică de ce contează amplasarea. Pentru a decide că prinderea rezistă, trebuie să verifici materialul, marginile, sarcinile reale și modul de cedare.</p>
<p><strong>Întrebare de atelier.</strong> Un capac imprimat se demontează des, dar sub el se află un conector greu de protejat. Compară piulița captivă, inserția recomandată de fabricant și șurubul direct în plastic. Argumentează prin numărul de cicluri, acces și riscul de a pierde piese mici în ansamblu. Pregătește o probă unde forța aplicată capacului nu ajunge în conector și unde rămâne posibilă scoaterea piesei fără a forța cablul.</p>
<h3>Găuri cu funcții diferite pe același desen</h3>
<p>Desenează trei secțiuni pe o riglă de probă. Prima arată o gaură de trecere și un șurub cu piuliță. A doua arată un filet în piesă, cu adâncimea zonei utile. A treia arată o degajare pentru un cap de șurub sau pentru șaibă. Cotează fiecare din fișa producătorului și din planul procesului. În probă, observă ce suprafețe opresc șurubul în fiecare situație. La o gaură cu locaș pentru cap cilindric este important să rămână un umăr care sprijină capul. În cazul capului înecat, unghiul și înălțimea capului trebuie verificate împreună.</p>
<p>Un șurub cu filet în partea de preluare a forței poate avea altă secțiune de contact decât corpul neted. Dimensionarea prinderilor critice folosește datele constructorului și fișa materialului. Pentru exercițiul de orientare, introdu o secțiune în CAD prin suprafața de forfecare și marchează ce zonă a șurubului este prezentă acolo. Arată dacă sarcina din mecanism are o componentă transversală sau dacă se bazează predominant pe apăsarea fețelor între ele.</p>
<p>Dacă atelierul pregătește o gaură filetată, citește tabelul exact pentru pas și procedură. Dimensiunea găurii depinde de filet și metodă, iar tarodarea în aluminiu și montarea unei inserții folosesc documentații distincte. La o gaură oarbă desenează fundul și spațiul de proces separat de zona utilă. Verificarea se face cu o piesă etalon sau un calibru potrivit și cu lumina necesară pentru a observa așchii ori urme de filet deteriorat.</p>
<p>La predare, un coleg primește cutia cu componente amestecate și desenele. Trebuie să aleagă piesa pentru fiecare secțiune, să indice unde va ține scula și să măsoare ce rămâne după ce traversează prinderea. Dacă asamblarea cere ținerea unei piulițe în spatele unei traverse, verificarea include traversa montată și calea prin care intră cheia.</p>
<h3>Surse și fișiere de lucru</h3><ul>
<li><a href="https://www.bossard.com/global-en/knowledge-hub/resources/technical-information/preload-and-tightening-torque/">Bossard · documentație tehnică</a></li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/fastener-guide.html">Șurub cu cap cilindric · Game Manual 0</a></li>
</ul><h4>Atribuirea imaginilor</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/fastener-guide.html">Șurub cu cap cilindric · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/fastener-guide.html">Piuliță autoblocantă · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/fastener-guide.html">Șurub cu cap înecat · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/fastener-guide.html">Piuliță pentru fantă · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
</ul>'),
  ('kituri', 'goBILDA, REV DUO și piesele mecanice FTC', '9419101a8851e810bfbb220612c90487', '<h3>Galerie și demonstrații</h3>
{{media-1}}
{{media-2}}
{{media-3}}
{{media-4}}
{{media-5}}
<h3>Cum citești un sistem modular</h3>
<p>Orice ecosistem mecanic vine cu un limbaj de dimensiuni. Îți spune ce poziții de găuri acceptă, ce elemente fixează un ax, cum se așază un motor și cum apar planurile de montaj. Înainte de a decide ce cumperi, urmărește o cale simplă de efort: roata apasă pe ax, axul apasă în rulmenți, rulmenții în suporturi, suporturile în șasiu. Caută exact piesele dintre ele. Un catalog cu sute de repere este mai ușor de folosit dacă îl transformi într-o hartă de interfețe. Pentru fiecare legătură descrii geometria, filetul, dimensiunea, toleranța și cum ajungi cu scula.</p>
<h3>goBILDA. Canal, model de găuri și familii de axe</h3>
<p>Canalul perforat dă repere repetabile pentru distanțe, suporturi și plăci. Uită-te la desenul SKU complet, fiindcă seria, poziția găurilor și forma canalului pot schimba locul în care intră un rulment sau capul șurubului. Familiile goBILDA întâlnite frecvent în FTC includ piese cu model metric și repere de 16 mm ori subdiviziuni pentru unele interfețe, precum și piese pentru axe de tip REX. Verifică fiecare interfață în desen. Modelul de prindere, geometria alezajului și diametrul exterior de sprijin rezolvă sarcini separate.</p>
<p>Deschide desenul unui canal și al unui bearing mount. Marchează în desen fața care poziționează rulmentul. Pune lângă ea desenul axului exact și al butucului. Dacă ai un rulment cu interior rotund și un ax profilat, contează diametrul în zona unde acel ax rulează și construcția recomandată. Dacă ai un profil hexagonal ori REX pentru transmiterea efortului, trebuie să faci potrivirea și pentru elementele care preiau cuplul. Un colier poate stabili poziția axială. Un butuc de antrenare trebuie să preia cuplul în condițiile documentate. Păstrează fiecare piesă cu SKU și revizie în BOM.</p>
<h3>REV DUO. Extruzie cu canal și repere compacte</h3>
<p>Extruzia REV DUO poate permite reglaj de poziție pe lungime, acolo unde ansamblul folosește piulița și elementul de prindere potrivit. Profilul extrudat și profilul perforat se comportă diferit la reglare. Pe un canal perforat alegi dintre poziții discrete ori proiectezi o fantă. Pe extruzie poziția poate fi variată în interiorul fantei, iar două repere fizice te ajută să reproduci montajul. Documentează de unde introduci piulița, câtă cursă rămâne după ce prinzi capacele și pe care latură trebuie să rămână accesul. Biblioteca REV DUO include specificațiile pentru extruzii, tipuri de piese și ghiduri complete de asamblare.</p>
<p>Când citești despre axele hexagonale REV de 5 mm și despre sisteme metrice goBILDA, evită să deduci compatibilitatea după dimensiunea unui singur șurub. Compară profilul, acceptarea rulmentului, lățimea în montaj, locașul axial și prinderea de cadru. Un ax care alunecă în mână printr-o piesă nu garantează momentul transmis sau un suport bun în condițiile jocului. Testul relevant urmărește simultan rotirea, jocul și poziția după sarcină.</p>
<h3>AndyMark, Studica, TETRIX și soluții amestecate</h3>
<p>AndyMark publică produse și componente pentru FTC, inclusiv materiale de teren. Studica și Pitsco TETRIX au familii distincte de elemente. Manualul sezonului decide ce poate fi folosit pe robot. O piesă poate proveni dintr-un catalog larg de robotică și tot trebuie verificată pentru sezon și funcție. Într-un atelier unde există deja trei kituri, pornește din inventar: ce suporturi ai, ce consumabile revin rapid, ce piese găsești în două exemplare și ce documente sunt disponibile public. Uită-te și la sculele pe care le ține echipa în pit. O combinație care cere două chei apropiate, dar diferite, trebuie etichetată ca atare.</p>
<p>Fă o placă de adaptare doar după ce verifici ambele șabloane la scară și poziția fețelor de contact. Cotează găurile față de aceleași repere. Dacă o pereche de găuri este prea aproape de cealaltă, materialul dintre ele poate deveni prea mic pentru sarcină. O fantă pentru reglare trebuie să aibă șaibă și suprafață de strângere adecvate. Dacă transformi o legătură din două piese într-o stivă de patru, verifică rigiditatea și cum vor fi ținute piulițele. Evaluează efectele comune înainte de a afirma că adaptorul este gata.</p>
<h3>Laborator. Un suport de roată în două ecosisteme</h3>
<ol>
<li>Alege o roată, un ax și doi rulmenți dintr-un sistem cunoscut. Pentru fiecare scrie numele, codul și dimensiunea de referință direct din desen. Redă în cuvinte unde se reazemă piesa și ce dimensiune împiedică deplasarea axială.</li>
<li>Desenează ansamblul ca secțiune simplă. Așază piesele de la stânga la dreapta și marchează fața fixă, corpul axului și piesa care se rotește cu el. Măsoară cu șublerul lățimea disponibilă și compară cu lungimea axului din catalog.</li>
<li>Alege un al doilea cadru, de exemplu un profil REV, ca suport alternativ. Păstrează prima variantă fizică intactă până când ai probat șabloanele. Găsește geometria pentru o placă intermediară și fotografiază suprapunerea la scară.</li>
<li>Fă un tabel de piese care să distingă numărul de bucăți folosit pe robot de numărul de bucăți din pachet. Dacă ai patru brațe identice și câte două distanțiere per braț, ai nevoie de opt distanțiere. Dacă pachetul are câte patru, două pachete acoperă exact montajul. Rezerva se trece ca o cantitate separată.</li>
<li>Probează montajul nealimentat. Verifică dacă axul se poate roti de mână și dacă îl poți scoate în direcția planificată. Atinge cu o cheie fiecare șurub și urmărește unde placa de adaptare îl ascunde. Notează în CAD spațiul de service.</li>
<li>Predă cele două variante cu trei date fiecare: masa, timpul de demontare și tipul de piesă care este greu de înlocuit. Evaluează după scop. Pentru robotul de probă disponibilitatea acelei piese poate conta mai mult decât masa. Pentru modulul integrat, accesul de schimb poate schimba întregul desen al cadrului.</li>
</ol>
<p><strong>Exemplu de verificare la comandă.</strong> Lista veche spune „bearing 8 mm”. E insuficientă fiindcă nu precizează lățime, diametrul exterior, eventuală flanșă și condițiile de montaj. Copia din magazie poate intra pe ax și să fie incompatibilă cu locașul de placă. Scrie diametru interior, exterior și lățime, SKU, tipul de protecție dacă este relevant și orientarea elementului. Atașează desenul și urmărește dacă schimbarea furnizorului afectează toate aceste dimensiuni.</p>
<p><strong>Exercițiu de diagnoză.</strong> Un modul nou are roata deplasată cu 2 mm în exterior. Pe desenul vechi, distanțierul era reprezentat generic. Verifică dacă a fost schimbat modelul rulmentului sau poziția colierului și măsoară de la fața fixă a șasiului. Ca remediu, modifică piesa care controlează cota. Mutarea altui suport poate corecta ecartamentul azi și poate introduce o coliziune mâine.</p>
<h3>Atelier de citit fișe tehnice. Cinci piese, o singură secțiune</h3>
<p>În catalog caută mai întâi funcția și abia apoi numele „motor mount”, „pillow block”, „shaft collar”, „spacer” ori „hub”. Un motor mount fixează partea staționară. Un pillow block așază rulmentul în raport cu cadrul. Un shaft collar limitează deplasarea axială cu metoda specificată. Un spacer stabilește distanța dintre fețe sau piese. Un hub leagă o roată ori o fulie de ax atunci când este proiectat pentru transmiterea efortului. În poze se pot asemăna două corpuri curbate cu două șuruburi, deci decizia se ia din schema de montaj.</p>
<p>Pregătește o fișă pentru fiecare articol. Prima linie este codul. A doua e interfața la piesa din stânga. A treia e interfața la piesa din dreapta. Adaugă ce dimensiune îți poate schimba montajul dacă alegi altă familie. Un distanțier de 10 mm cu alt diametru interior poate păstra lungimea și rămâne incompatibil cu șurubul. Un rulment de aceeași lățime și alt diametru exterior poate schimba locașul. Un adaptor de motor cu găuri la același pas și grosime diferită poate deplasa pinionul.</p>
<p>Suprapune pentru un motor două vederi din fișă. În vederea frontală vin diametrele și modelul găurilor de prindere. În secțiune vezi cât iese axul, ce parte este utilizabilă și unde intră corpul motorului. Adaugă un dreptunghi pentru conector și traseul de ieșire al cablului. Pe un șasiu compact, pinii orientați spre perete pot cere o poziție diferită a întregului motor. Șablonul verificat la scară și un model fizic al mufei te ajută să vezi problema înainte de strângerea mecanismului.</p>
<h3>Exercițiu de aprovizionare pe două rute</h3>
<p>Pe traseul A păstrezi canalul existent și comanzi dilatarea colecției de rulmenți, coliere și șuruburi. Pe traseul B refolosești extruzii de la echipă și comanzi adaptorul și uneltele care lipsesc. Calculează costul pentru un modul complet și pentru încă unul de rezervă. Scrie numărul de produse pe pachet, termenul semnalat de furnizor, ce piese sunt deja în sertar și care cote depind de componente personalizate. Dacă o piesă se comandă la set, cantitatea de rezervă poate exista deja în seturi după montarea modulelor. Include și efortul de a verifica o componentă care arată asemănător, dar are alt SKU.</p>
<p>După ce completezi oferta, cere unei persoane să refacă BOM direct din desenul explodat. Ea verifică dacă fiecare reper identifică o piesă și dacă toate elementele pereche apar la același modul. Un rotor de intake, de exemplu, poate avea rulmenți la capete, distanțiere interioare și un colier menționat doar în fotografia finală. Dacă lipsește din lista de achiziții, întârzierea apare după montarea cadrului. Revizuiește documentul înainte de trimitere.</p>
<p>La final, scrie două cerințe de instruire pentru primul montaj cu kitul ales. Exemplu pentru profil cu fantă: elevul arată cum se introduce o piuliță și cum se reproduce poziția cu o riglă. Exemplu pentru canal modular: elevul arată pe desen ce găuri asigură fixarea suportului și ce găuri sunt păstrate pentru acces. Livrarea este completă când echipa poate reasambla modulul folosind documentele și piesele din stocul identificat, cu sculele prevăzute pentru el.</p>
<p><strong>Control de recepție.</strong> Pune produsul lângă fotografia catalogului și verifică numărul de bucăți, SKU, dimensiunea critică și dacă ambalajul include șuruburile. Scrie data, persoana care a verificat și locul din stoc. Lasă o fotografie a etichetei pentru a găsi din nou familia de piese la următoarea comandă.</p>
<h3>Surse și fișiere de lucru</h3><ul>
<li><a href="https://ftc-resources.firstinspires.org/ftc/team">FIRST · resurse pentru echipe</a></li>
<li><a href="https://docs.revrobotics.com/docs/duo/help-and-how-to/build-guides">REV · ghiduri de construcție DUO</a></li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/index.html">GM0 · kituri mecanice</a></li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/gobilda.html">Canal goBILDA · Game Manual 0</a></li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/rev-robotics.html">Extruzie REV DUO · Game Manual 0</a></li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/tetrix.html">Canal TETRIX · Game Manual 0</a></li>
</ul><h4>Atribuirea imaginilor</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/gobilda.html">Canal goBILDA · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/rev-robotics.html">Extruzie REV DUO · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/tetrix.html">Canal TETRIX · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
<li><a href="https://www.youtube.com/watch?v=VEsEABpYYUg">goBILDA · FTC StarterBot Base BIOBUZZ pe YouTube</a></li>
<li><a href="https://www.youtube.com/watch?v=Azqc3gvZ0LM">REV Robotics · Starter Bot BIOBUZZ pe YouTube</a></li>
</ul>'),
  ('transmisii', 'Axe, rulmenți, roți dințate, curele și lanț', '8549ed39eaa80407cd7106adf1ab9986', '<h3>Galerie și demonstrații</h3>
{{media-1}}
{{media-2}}
{{media-3}}
{{media-4}}
<h3>Urmărește traseul dintre arborele motorului și sarcină</h3>
<p>Într-o transmisie ai o intrare, o ieșire și elemente care țin geometria în poziție. De exemplu, motorul rotește un pinion, pinionul rotește o roată condusă, iar butucul leagă roata de un ax susținut în două rulmenți. Dacă unul dintre suporturi se mișcă, dinții își schimbă poziția. Dacă butucul patinează, encoderul motorului poate continua să raporteze rotația intrării când ieșirea încetinește. Desenează explicit locul encoderului. Dacă ai nevoie să știi poziția reală a brațului, procedezi diferit când citești intrarea și când citești ieșirea.</p>
<p>Mai întâi marchează piesele care transmit cuplu. Un profil de ax potrivit, o pană sau un butuc conform desenului pot stabili legătura. Marchează separat ce împiedică deplasarea axială. Apoi vezi în ce direcție reacționează rulmenții, ce fețe le sprijină și cât de aproape de roată se află. Un ax lung și susținut la distanță de sarcină se poate încovoi. Poți investiga printr-o probă statică în care observi jocul la capăt și deplasarea suportului. Izolează fenomenul măsurând separat la piesă și la cadru.</p>
<h3>Raport de transmisie și ordinea calculelor</h3>
<p>Consideră o curea sincronă cu fulie motoare de 18 dinți și o fulie condusă de 54. Definești raportul de reducere i = 54 ÷ 18 = 3. Dacă intrarea are 300 rpm în condiția de interes, ieșirea ideală are 100 rpm. O reducere ideală multiplică momentul de trei ori. Dacă motorul livrează 0,40 N·m la 300 rpm, iar randamentul estimat al transmisiei în acea condiție este 0,85, momentul estimat la ieșire este 0,40 × 3 × 0,85 = 1,02 N·m. Documentează sursa datelor motorului. Curba motorului oferă perechi moment–viteză; cuplul de blocare și turația în gol apar la stări diferite.</p>
<p>Adaugi un al doilea etaj de 20 la 40 de dinți. Raportul total devine 3 × 2 = 6, iar viteza ideală la 300 rpm devine 50 rpm. Dacă randamentele urmărite sunt 0,85 și 0,90, randamentul aproximat al lanțului de putere este 0,765. Arată în desen unde primești rotația de la primul etaj și ce axe sunt solidare. Pentru două roți dințate exterioare, sensul se inversează la fiecare angrenare. Pentru două etaje exterioare succesive sensul final revine. O roată intermediară simplă poate schimba sensul fără să schimbe raportul total în modul obișnuit. Dacă pe axul intermediar ai două roți solidare cu numere diferite de dinți, calculezi două rapoarte.</p>
<h3>Alege tipul transmisiei după geometrie și întreținere</h3>
<ul>
<li><strong>Roți dințate.</strong> Verifică modulul ori pasul declarat, profilul compatibil, lățimea feței, distanța centrelor și jocul specificat. Pentru două roți metrice standard exterioare, fără corecții de profil, o primă estimare a distanței centrelor este m × (z1 + z2) ÷ 2. Pentru perechi reale verifici desenul și indicația producătorului. O mică schimbare în distanță alterează contactul.</li>
<li><strong>Curea sincronă.</strong> Pasul și profilul dinților trebuie să corespundă cu ambele fulii. Urmărește lățimea, alinierea fețelor, spațiul pentru întindere, înfășurarea pe fulia mică și metoda de ajustare. Diametrul exterior diferă de diametrul de pas. Într-un șasiu compact, verifică ce se întâmplă la schimbarea curelei după montarea plăcii laterale.</li>
<li><strong>Lanț și pinioane.</strong> Familia lanțului, pasul și dimensiunea pinionului se aleg împreună. Identifică închizătoarea și procedura recomandată. Lungimea și reglajul țin cont de configurarea transmisiei. Verifică alinierea laterală, punctele de prindere și protecția adecvată pentru probă. Lanțul încărcat poate păstra energie și cu alimentarea oprită.</li>
<li><strong>Angrenaj unghiular.</strong> Schimbi direcția axei când geometria robotului o cere. Suporturile trebuie să păstreze poziționarea cerută și să preia reacțiile conform componentelor. Desenează reperele pentru cote și notează dacă există forțe axiale care cer o reținere dedicată.</li>
<li><strong>Cuplaj și montaj direct.</strong> Conectezi motorul și ieșirea cu puține piese. E util dacă viteza, sarcina și suportul motorului sunt potrivite. Verifică ce încărcări radiale și axiale admite producătorul. Un cuplaj elastic poate tolera anumite abateri, în limite documentate, iar rulmenții rămân responsabili de susținerea mecanismului.</li>
</ul>
<h3>Laborator. De la frecare la probă controlată</h3>
<ol>
<li>Construiește o transmisie scurtă pe banc cu piese documentate. Stabilește pozițiile nominale și trasează pe fiecare fulie sau roată un semn de referință. Înainte de montaj confirmă din fișă sensul de rotație, dimensiunile și cum se reglează prinderea.</li>
<li>Cu energia izolată și elementele sprijinite, rotește intrarea manual. Marchează câte ture ale intrării produc o tură completă a ieșirii. Dacă ieșirea pleacă după o întârziere la schimbarea sensului, măsoară unghiul pierdut, apoi caută jocul pe rând la butuci, dinți și suporturi.</li>
<li>Așază o riglă de referință lângă fețele fuliilor, dacă designul oferă fețe comparabile. Folosește desenul furnizorului pentru a înțelege unde măsori. Corectează această geometrie înainte să schimbi tensiunea. O curea împinsă lateral poate uza flanșa chiar când pare corect întinsă.</li>
<li>Fotografiază transmisia și arată unde se poate face o intervenție. Urmează metoda de tensionare recomandată. Ai nevoie de suporturi care rămân rigide la reglaj și de acces la prinderi în poziția finală. Măsoară încă o dată centrele după strângere.</li>
<li>Execută proba de banc cu instrucțiunea atelierului, ecranul potrivit și încărcare aprobată. Notează viteza intrării și ieșirii la aceeași stare, temperatura dacă are relevanță și eventualul zgomot care apare doar sub sarcină. Oprește și inspectează dacă piesa se deplasează, angrenajul agață sau apar urme neașteptate.</li>
<li>Arată echipei de programare raportul real și poziția encoderului. Dacă ai 560 ticuri pe rotație la axul citit și reducerea suplimentară de 3 la ieșire, obții 1680 de ticuri pentru o rotație ideală a ieșirii, cu convenția corectă de citire. Verifică numărătoarea pe mecanism și indică semnul înainte de a scrie conversia.</li>
</ol>
<p><strong>Un calcul pentru deplasare.</strong> Roata cu diametru efectiv de 96 mm are o circumferință geometrică aproximativă de 301,6 mm. La 100 rpm, viteza fără patinare ar fi circa 0,503 m/s. Pe teren, compresia, rolele și alunecarea schimbă distanța reală. Fă o probă repetată pe o distanță măsurată. Notează masa robotului și suprafața, fiindcă același model poate arăta rezultate diferite pe banc și pe mochetă.</p>
<p><strong>Verificare.</strong> Pregătește trei fotografii cu ax, rulment și colier pe care colegul să indice funcția fiecărei piese. Apoi dă-i o schemă cu un semn la intrare și unul la ieșire. Cere-i să prezică sensul, turația și punctul unde ar măsura jocul. După proba pe banc, identificați ce ipoteză a calculului a fost încălcată și ce măsurătoare o arată.</p>
<h3>Proiect de reglaj. Curea cu două poziții posibile ale motorului</h3>
<p>Pornește cu o placă de test, două fulii documentate și o curea compatibilă. În prima variantă, poziția motorului vine din găuri rotunde. În a doua, o fantă permite deplasarea în direcția centrelor. În ambele, pune în desen un interval de reglaj permis și condițiile la capete. Dacă șuruburile pot ajunge la capătul fantei, verifică ce suprafață preia sarcina și dacă șaiba stă cu totul pe material. În model, alege poziția nominală de lucru undeva în intervalul fezabil. Verifică dacă trebuie eliberate simultan ambele șuruburi și dacă gradația de reglaj rămâne vizibilă când se montează transmisia.</p>
<p>Imaginează că fulia mică are 18 dinți, dar cureaua trece în jurul ei pe un arc de 120°. O aproximație geometrică arată că pe acel arc cad 18 × 120 ÷ 360 = 6 dinți de pas. La 180° ar fi 9. Numărul de dinți implicați efectiv depinde de aliniere, tensionare și de cum intră și ies din contact. Exemplul te ajută să compari înfășurările geometrice. Pentru capacitate și limită verifici documentația fabricantului. O rolă de ghidare poate schimba geometria și sarcinile pe suport. Poziția ei și fața curelei pe care o atinge trebuie să corespundă specificațiilor.</p>
<p>În planul de probă documentezi dimensiunea între axe, poziția fantei și starea curelei. Când vezi că transmisia merge greu imediat după strângere, inspectează schimbarea centrelor și alinierea. Într-un proces stabil calibrezi o singură variabilă pe rând. De exemplu, compari două stări de tensionare cu aceleași fulii și cu aceeași distanță de ghidare laterală, folosind metoda furnizorului. Măsoară viteza reală în regimul cerut și observă urme la marginile curelei după ce ansamblul e oprit în siguranță.</p>
<h3>De ce apar joc și pierderi de poziție</h3>
<p>Imaginează un pivot comandat la 37°. Când te apropii de poziție din stânga citești 36°, iar din dreapta citești 38° la un reper fizic. Encoderul intern poate raporta același număr. Caută jocul mai întâi în secțiunea mecanică. Marchezi intrarea și ieșirea fiecărui etaj și observi cine pleacă primul la schimbarea sensului. O transmisie cu două etaje poate cumula efecte diferite referite la ieșire. Notează unitățile, pozițiile și sensurile; comparația fără sarcină ajută la investigare, iar testul cu sarcina reprezentativă arată dacă efectul contează în utilizare.</p>
<p>Pentru verificarea axului, compară montajul strâns în ambele suporturi cu montajul aliniat manual conform procedurii, fără a-l opera în stare desfăcută. Observă dacă intrarea axului cere forțare, dacă rulmenții sunt în plane paralele și dacă distanțierele împiedică sprijinirea corectă. Un element axial care apasă pe inelul nepotrivit poate crea frecare. Reperele de asamblare îți permit să refaci poziția fără a distruge proba originală.</p>
<p><strong>Predarea datelor.</strong> Dă colegului un tabel care leagă sensul de rotație, raportul, poziția encoderului, împrăștierea la reversare și viteza sub sarcină. Pune pe poză punctele unde au fost aplicate marcaje. Alege două direcții de apropiere pentru trei ținte. Dacă doar una are abatere, explică diferența prin observație și arată în ce etaj se pierde mișcarea. Colegul poate apoi decide cum validează comanda pe poziția fizică și dacă ansamblul are nevoie de revizie înainte de reglarea regulatorului. Pentru piesele consumabile lasă codul și procedura de schimb în revizia transmisiei.</p>
<h3>Comparație la reversare pe un braț de probă</h3>
<p>Folosește ieșirea complet retrasă, o poziție mediană și o poziție în apropierea capătului controlat. Marchează pe cadru cele trei poziții. În fiecare, măsoară unghiul de la care ieșirea începe să se miște când schimbi sensul intrării în condiții de banc aprobate. Înregistrează o măsurare fără sarcină și una cu sarcina reprezentativă. Dacă jocul pare diferit în funcție de unghi, caută și un excentric, o fulie care se deplasează sau o curea cu reglaj care se schimbă pe cursă. Folosești aceleași repere în ambele probe și păstrezi fotografia cu direcția forței. Pentru o intervenție la distanță, colegul poate folosi fișa să repete testul după schimbarea piesei și să compare segmentul precis unde a apărut efectul.</p>
<h3>Surse și fișiere de lucru</h3><ul>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/index.html">GM0 · transmisii</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html">Curea sincronă cu fulie · Game Manual 0</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/gears.html">Roți dințate în angrenare · Game Manual 0</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/chain.html">Pinion pentru lanț · Game Manual 0</a></li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/kit-glossary.html">Colier de ax · Game Manual 0</a></li>
</ul><h4>Atribuirea imaginilor</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html">Curea sincronă cu fulie · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/gears.html">Roți dințate în angrenare · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/chain.html">Pinion pentru lanț · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/kit-glossary.html">Colier de ax · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
</ul>'),
  ('mecanisme', 'Șasiu, braț, lift și intake — proiectare mecanică', '30b60088835bc99821bbbfeba3d9dd43', '<h3>Galerie și demonstrații</h3>
{{media-1}}
{{media-2}}
{{media-3}}
<h3>Transformă strategia de joc în cerințe mecanice</h3>
<p>Începe cu o secvență pe teren, de exemplu deplasare, preluare, ridicare, poziționare și revenire. Pentru fiecare acțiune descrii poziția, dimensiunea obiectului permis de sezon, durata, locul unde se poate bloca și ce face pilotul dacă se întâmplă. Schițează limitele mediului și verifică regulile oficiale ale sezonului înainte de a hotărî gabaritul și extensiile. Scrie criteriile ca valori de verificat. „Lift rapid” poate însemna o cursă de 250 mm repetată de zece ori cu sarcina definită, după o limită de timp stabilită de echipă. După prototip, notează poziția finală în două coordonate și dispersia între încercări.</p>
<h3>Șasiu. Geometria pe care se bazează toate subansamblele</h3>
<p>Schimbul unei traverse afectează mai mult decât masa. Poate muta suportul bateriei, offsetul unui senzor și lungimea traseului de cablu. Modelează un volum pentru fiecare departament și pune în desen reperele pe care toți le folosesc. Pentru un șasiu din profile, verifică diagonalele, contactul roților cu terenul și accesul la șuruburi înainte de a monta toate nivelurile. La mecanum, folosește diagrama producătorului pentru poziția și orientarea roților, apoi verifică deplasarea fizică și semnul motoarelor în regim de probă autorizat.</p>
<p>Planifică distribuția maselor pentru starea în care robotul lucrează. Cu un lift retras centrul de masă e într-un loc, iar cu lift întins și încărcat poate urca și se poate deplasa lateral. Cât timp robotul este static pe o suprafață plană, proiecția centrului de masă în interiorul poligonului de sprijin este o condiție relevantă. La accelerare intră inerția, deformarea și contactul real. Dacă roțile pierd sarcina în timpul mișcării, datele de odometrie și comportamentul pilotului se pot schimba. Exemplul calculează o aproximație de proiect, apoi proba pe robot confirmă limitele de funcționare.</p>
<h3>Braț. Moment, geometrie și traseul cablului</h3>
<p>Imaginează un braț de 0,35 m față de pivot, cu o sarcină de 0,60 kg la capăt. Când brațul este orizontal, contribuția sarcinii la momentul gravitațional este aproximativ 0,60 × 9,81 × 0,35 = 2,06 N·m. Dacă brațul cântărește încă 0,40 kg și centrul său de masă este la 0,16 m, mai adaugi aproximativ 0,63 N·m. Calculul static dă aproximativ 2,69 N·m la pivot pentru orientarea ilustrată. Pentru motor adaugi efectele mișcării, frecării, randamentului, limitelor de curent și condițiilor termice. Confirmi din fișa motorului și din proba reală ce valori sunt sustenabile.</p>
<p>Desenează brațul cu un sector de rotație și marchează ce cablu trece prin acea zonă. Culcă robotul în poziție de intervenție doar după ce susții subansamblele conform procedurii atelierului. Simulează cu un cablu martor lungimea totală, punctul fix și zona care trebuie să rămână flexibilă. O buclă strânsă la capătul inferior poate deveni prea scurtă la mijlocul cursei. O buclă prea mare poate intra în transmisie. Poziția reală a conectorului și a clemelor contează la fel de mult ca forma brațului în CAD.</p>
<h3>Lift, intake și transfer</h3>
<ul>
<li><strong>Lift glisant.</strong> Două ghidaje trebuie să păstreze geometria când apare sarcină laterală. Plasează rulmenții și zonele de ghidare conform fabricantului. Măsoară diferența de poziție stânga–dreapta la bază, la mijloc și aproape de capăt. Dacă se schimbă cu încărcarea, investighează rigiditatea și sincronizarea înainte de a mări puterea.</li>
<li><strong>Lift cu tambur.</strong> La rază constantă, o rotație înfășoară aproximativ 2πr. La 12 mm raza, ai circa 75,4 mm într-un sistem simplu. Când apar straturi suplimentare, raza efectivă crește și conversia dintre rotații și înălțime se schimbă. O multiplicare prin scripeți modifică relația. Marchează traseul efectiv și verifică prin citiri pe tot intervalul.</li>
<li><strong>Intake conformabil.</strong> Alege geometria după obiectul autorizat și după variația poziției de intrare. Probează prototipul cu poziții laterale și orientări documentate. Dacă materialul se comprimă, notează toleranța și forța observată. Pentru o piesă care intră doar pe centru, o rampă sau ghidaj în amonte poate rezolva problema fără să schimbi turația.</li>
<li><strong>Transfer.</strong> Desenează tranziția dintre zone, viteza și pozițiile unde se pot atinge două obiecte. Uită-te la diferența dintre simptomele de intrare, de blocaj intern și de detectare a senzorului. Filmează din lateral o singură trecere lentă controlată înainte de a generaliza de la o serie rapidă.</li>
</ul>
<h3>Proiect de două ședințe. De la machetă la decizie</h3>
<ol>
<li>Alege o sarcină de antrenament simplă, de exemplu ridicarea unei piese ușoare într-o poziție măsurată. Marchează reperele, obstacolele și limitele mecanice. Scrie cum ar trebui să înceteze mișcarea la atingerea unei stări limită, inclusiv operația de oprire din zona de probă.</li>
<li>Fă o machetă din carton ori profile pentru volum. Înregistrează cu o cameră pozițiile fără sarcină la început, mijloc și final. Verifică unde trec mâna, bateria și conectorii. Dacă lucrezi la intake, marchează minimum trei azimuturi de intrare și două poziții laterale pe o grilă simplă.</li>
<li>Compară două concepte sub aceleași condiții. Pentru braț, variază selectiv lungimea sau poziția pivotului și ține fixă sarcina de probă. Pentru lift, compară zonele în care două ghidaje preiau sarcina. Fă o matrice cu criterii de timp, masă, fiabilitate și service. Scrie de ce criteriul cel mai greu are ponderea aleasă.</li>
<li>Construiește subansamblul aprobat cu limitări și protecții adecvate și verifică întâi nealimentat. Înainte de prima activare, echipa mecanică arată colegului de programare cursa fizică, direcția pozitivă și pozițiile în care senzorii raportează limite.</li>
<li>Înregistrați fiecare încercare cu poziția, sarcina, timpul și observația. O probă de zece repetări ajută la observarea dispersiei, dar păstrezi și condițiile ei. Dacă schimbi două variabile simultan, notează faptul ca o revizie distinctă și fă o probă care le separă înainte de a decide cauza.</li>
<li>Predă ansamblul și documentele. Include o fotografie cu muchia de referință, masa sarcinii, limita de comandă măsurată și jocul observat. Dacă poziția se schimbă după o revizie, cere verificarea conversiilor și a ipotezelor din autonomie și control.</li>
</ol>
<p><strong>Întrebare pentru echipă.</strong> Liftul repetă poziția bine gol, însă cu sarcină are eroare mai mare pe partea stângă. Enumeră trei explicații și observația care ar separa fiecare. O diagonală măsurată a cadrului poate indica răsucire. O diferență între senzor și reperul fizic poate indica montaj sau transmisie. O diferență care crește cu ridicarea poate arăta variația geometriei ori o diferență de cursă între părți. Schimbă întâi un singur factor și verifică în aceleași condiții.</p>
<h3>Studiu de caz. Ce înseamnă „merge de zece ori”</h3>
<p>Pregătește o probă cu zece încercări pentru un ansamblu de preluare și ghidare. Definește înainte ce înseamnă succes, de exemplu obiectul ajunge în zona senzorului în maximum timpul stabilit, rămâne în acea zonă și robotul poate repeta fără reset mecanic. Alege două poziții laterale și, pentru fiecare, două orientări relevante. Distribuie încercările între ele și notează ordinea. Dacă toate cele zece sunt pe centru, ai verificat o singură condiție foarte bine. Pentru margini faci probe controlate distincte și arăți ce a schimbat rata de reușită.</p>
<p>Înregistrează și starea inițială: poziția brațului, deschiderea mecanismului, bateria în condițiile documentate și revizia de montaj. La fiecare încercare notează întâi simptomul. „Obiectul atinge ghidajul din stânga după jumătate de cursă” ajută mai mult decât „a ratat”. Dacă rotația rolei pornește după o întârziere, compară momentul comenzii, viteza măsurată și poziția fizică din film. Fă un marcaj vizibil în film pentru sincronizare și folosește aceleași repere când extragi distanțele.</p>
<p>Presupune că varianta cu ghidaj rigid reușește 8 din 10 încercări și că cele două nereușite sunt la intrarea din stânga. Varianta cu ghidaj mobil reușește 9 din 10, dar unul dintre obiecte rămâne blocat în interior. Întreabă ce greșeli sunt ușor de recuperat în meci. Dacă driverul poate relua imediat intrarea, prețul unei ratări poate fi altul decât pentru un blocaj de zece secunde. Alege proba suplimentară care testează revenirea și consemnează punctajul de decizie separat de observațiile brute.</p>
<h3>O legătură cu patru bare pe o machetă de banc</h3>
<p>Poți controla orientarea unei plăci cu două brațe aranjate ca paralelogram. Desenează pivoturile într-un plan, apoi măsoară distanța dintre axele fixe și distanța dintre axele din placa mobilă. Pentru geometria ideală a unui paralelogram, perechile de laturi opuse au lungimi egale. În această configurație placa mobilă își poate păstra orientarea relativă la bază, în domeniul permis. Forma și limitele montaje pot introduce poziții în care barele se aliniază, își schimbă ramura de mișcare sau ating vecini. Verifică pozițiile intermediare înainte de a alege lungimile finale.</p>
<p>Taie doar o machetă de probă cu metoda atelierului sau ia piese pregătite. Folosește elemente de asamblare potrivite și probează nealimentat. Desenează un indicator de unghi pe placă și filmează dintr-o direcție perpendiculară pe plan. Notează deviația în poziția de jos, la jumătate și sus. Adaugă sarcina aprobată și repetă. O diferență între cele două serii poate arăta flex, joc sau montaj asimetric și merită legată de locul unde se vede variația.</p>
<p><strong>Predarea mecanismului către pilot.</strong> Spune unde se află zona în care poate intra obiectul, ce indică senzorul și cum se recunoaște o stare blocată. Alege un comportament de recuperare pe care echipa îl testează. În fișa internă notează ce situații cer oprirea probei. Exersează cu robotul într-o zonă autorizată, confirmă restricțiile sezonului și înregistrează timpul ciclului în condițiile în care a fost obținut. La schimbarea geometriei, marchează la ce stație sau la ce poziție trebuie actualizat instructajul. Documentează modul în care noua piesă se schimbă rapid și piesa de rezervă care reproduce aceeași față de montaj.</p>
<h3>Inspecție înainte de integrare</h3>
<p>În ședința de integrare, verifică fiecare din cele patru interfețe ale mecanismului: montajul pe cadru, alimentarea și cablarea, contactul cu obiectul și limitele de cursă. Pe fiecare interfață, un elev arată ce revizie fizică se află pe robot și care poziții au fost măsurate. Dacă accesul la baterie cere așezarea brațului într-un colț special, documentează starea și metoda aprobată. Dacă un lift are poziția de service diferită de cea de pornire în meci, setează probe pentru ambele și bifează toleranța gabaritului aplicabil. Notează și ce schimbare poate muta un senzor de limită, pentru ca programarea să repete calibrarea după service.</p>
<p>În ultimul minut, arată pilotului o fotografie cu mecanismul în stare bună și una în care un ghidaj este deplasat. Cere-i să numească simptomul observabil și să indice unde poate opri acțiunea conform instructajului. Păstrează observațiile din test împreună cu rezultatele, astfel încât revizia următoare să poată fi evaluată în aceleași condiții.</p>
<h3>Surse și fișiere de lucru</h3><ul>
<li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · resursele și regulile jocului</a></li>
<li><a href="https://ftc18225.nw1robotics.org/resources">FTC 18225 · ghid mecanic</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/drivetrains/holonomic.html">Șasiu mecanum · FTC 731 · Game Manual 0</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/active-intake/types-of-intakes.html">Intake cu role conforme · FTC 11115 · Game Manual 0</a></li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/arms.html">Braț cu pivot · exemplu goBILDA · Game Manual 0</a></li>
</ul><h4>Atribuirea imaginilor</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/drivetrains/holonomic.html">Șasiu mecanum · FTC 731 · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/active-intake/types-of-intakes.html">Intake cu role conforme · FTC 11115 · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/common-mechanisms/arms.html">Braț cu pivot · exemplu goBILDA · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
</ul>'),
  ('materiale', 'Tablă, profile, imprimare 3D și fabricație', 'e1ab3bca75a2d4c22159f491067f7e23', '<h3>Galerie și demonstrații</h3>
{{media-1}}
{{media-2}}
{{media-3}}
{{media-4}}
<h3>Alege procesul pornind de la piesă</h3>
<p>Imaginează același suport de senzor în trei versiuni. O placă de aluminiu se montează rigid și acceptă un număr mare de cicluri de service dacă prinderea este proiectată corect. Un suport imprimat acceptă forme care urmăresc carcasa și ghidaje pentru cablu, deci îl poți revizui repede. Un șablon din carton te lasă să verifici accesul și cotele cu investiție mică. Pentru proba de geometrie începi adesea cu șablonul. Pentru o piesă finală verifici condițiile de sarcină, temperatură, lovituri, planeitate și ce trebuie să poți înlocui în pit.</p>
<p>Tablă înseamnă material, aliaj, grosime și proces. Două bucăți argintii pot răspunde diferit la îndoire și pot avea rigidități diferite în ansamblu din cauza geometriei. O muchie îndoită sau o nervură crește rigiditatea în direcția relevantă. Compară aceeași masă pusă într-o placă plană și într-un profil deschis. În proiectul final, cere atelierului toleranța realistă, raza minimă pentru operație, materialul exact și o probă. Când faci un suport personalizat, arată pe desen direcția de îndoire și fețele care rămân reper. La prelucrări cu utilaje, urmează instruirea, fixarea piesei, protecția și procedura de evacuare a așchiilor ale atelierului.</p>
<h3>Imprimare FDM și procesul de slicer</h3>
<p>Imprimanta FDM depune trasee din material topit. Legăturile dintre trasee și straturi depind de material, profil, geometrie și proces. Desenează forța pe piesă și uită-te unde ar desface straturile. Un suport vertical cu o lamelă subțire solicitată la încovoiere aproape de bază poate ceda la un plan orizontal. În altă orientare, liniile perimetrale pot urmări zona solicitată. Probează două orientări cu aceeași geometrie și măsoară deplasarea în condiții controlate. Alege apoi orientarea care oferă rigiditatea și calitatea de contact necesare.</p>
<p>Pe scurt, modelezi un solid, exportezi STL sau 3MF după cerințele instrumentului, alegi profilul imprimantei și al materialului, orientezi, verifici fiecare zonă critică în preview și abia apoi fabrici. După răcire măsori găurile și fețele, montezi controlat și înregistrezi rezultatul. Păstrează fișierul nativ și profilul de slicer prin care reproduci piesa. Un STL te ajută să refaci forma discretizată, iar fișierul de proiect din slicer păstrează de obicei și informații utile despre orientare și setări, în funcție de format și aplicație.</p>
<h3>Imprimante deschise, închise și cum compari cu piesele tale</h3>
<table><thead><tr><th>Model</th><th>Construcție</th><th>Caz practic de comparat</th></tr></thead><tbody>
<tr><td>Bambu Lab A1 mini</td><td>Platformă mobilă deschisă, volum nominal 180 × 180 × 180 mm</td><td>Suporturi pentru senzori, șabloane, distanțiere de probă. Simulează întâi piesa cea mai lungă, incluzând marginea necesară pe platformă.</td></tr>
<tr><td>Original Prusa MINI+</td><td>Platformă mobilă compactă, în configurația de bază deschisă. Există și opțiune de incintă</td><td>Verifică disponibilitatea consumabilelor, modul de calibrare și cum predai profilul unui elev care folosește PrusaSlicer.</td></tr>
<tr><td>Bambu Lab P1S</td><td>Model închis din seria P1</td><td>Compară fluxul de prototipare pentru piese medii și materialele efectiv aprobate pentru configurația imprimantei. Citește cerințele producătorului înainte de filamente abrazive.</td></tr>
<tr><td>Bambu Lab X1 Carbon</td><td>Model închis din seria X1, retras din fabricație conform anunțului producătorului</td><td>Exemplu de model care poate exista deja la atelier. Verifică întreținerea și disponibilitatea pieselor de schimb când compari cu un aparat nou.</td></tr>
<tr><td>Bambu Lab X2D</td><td>Model documentat oficial cu extrudare principală și auxiliară, cu roluri diferite</td><td>Vezi dacă proiectul chiar are nevoie de suporturi cu material diferit sau dacă atelierul lucrează în principal cu piese simple.</td></tr>
</tbody></table>
<p>Denumirea „X2C” a fost tratată ca posibilă confuzie de model. Pentru o comparație reproducibilă folosește paginile oficiale pentru X2D ori X1 Carbon și citește fișa unității disponibile la școală. Pentru o imprimantă deschisă cu pat mobil, măsoară masa de lucru și cursa fizică necesară în față și în spate. Lasă acces pentru service și mentenanță conform producătorului. O carcasă în jurul imprimantei poate ajuta unele procese și ține anumite părți la distanță, iar controlul expunerii la particule și vapori se planifică după spațiu, material și ghidul laboratorului. Ghidul NIOSH descrie controale la sursă și bune practici pentru makerspace și școli.</p>
<h3>Materiale și ce verifici pe fișa rolei</h3>
<ul>
<li><strong>PLA.</strong> Bun pentru șabloane și prototipuri geometrice atunci când condițiile sunt potrivite. Evaluează deformația sub sarcină și temperatură înainte de utilizare pe robot, mai ales lângă motoare sau în transport la temperaturi ridicate.</li>
<li><strong>PETG.</strong> Candidat pentru piese de test și anumite suporturi. Calitatea podurilor, firele trase între zone și comportamentul la șuruburi se verifică prin probe. Rețeta exactă depinde de material și de imprimantă.</li>
<li><strong>TPU.</strong> Potrivit pentru piese deformabile în aplicații selectate. Alege duritatea și profilul după fișă. Confirmă că traseul de alimentare ales este compatibil cu TPU. Măsoară atât dimensiunea liberă, cât și dimensiunea sub încărcarea definită.</li>
<li><strong>ABS, ASA și materiale tehnice.</strong> Verifică compatibilitatea imprimantei, controlul temperaturii și măsurile de control al expunerii cerute de atelier. Filamentele umplute pot necesita duză și componente rezistente la abraziune, plus depozitare recomandată. Alege pe baza unei nevoi verificate.</li>
</ul>
<h3>Curs practic. Coupon, piesă de test și validare</h3>
<ol>
<li>Creează o placă de probă care include patru găuri în jurul dimensiunii țintă și patru marcaje lizibile. Folosește abateri mici, potrivite scării și procesului. Așază piesa pe pat și verifică unitățile, limitele și straturile.</li>
<li>Alege profilul validat de atelier și materialul cunoscut. Inspectează preview ca să vezi conturul găurilor, pereții fini, îmbinarea între straturi și orice suport. Salvează proiectul cu numele imprimantei și al reviziei. Stabilește zona de operare, protecția și modul de supraveghere.</li>
<li>Fabrică o probă. După răcire măsoară găurile și notează care trec cu șurubul real. Pentru caracteristici precise, verifică și forma, orientarea și eventualele bavuri de prim strat înainte de a introduce o compensare.</li>
<li>Adaptează locașul după observații, apoi imprimă două orientări ale suportului. Pentru o probă de rigiditate sprijină piesa în același fel, folosește sarcina aprobată și măsoară abaterea la aceeași poziție. Repetă după ce o descarci.</li>
<li>Compară rezultatul cu un șablon din tablă sau cu alt material unde este fezabil. Notează timpul total, importanța toleranței și cât durează service-ul. Decide ce piesă va rămâne pe robot și ce variantă păstrezi ca rezervă de prototip.</li>
</ol>
<p><strong>Rezultat de predat.</strong> Dă colegului fișierul nativ, exportul pentru slicer, proiectul salvat, trei fotografii cu orientarea, prima piesă și locul montajului, plus tabelul găurilor. Cere-i să reproducă o configurație de slicing fără să schimbe profilul ales. Dacă apar goluri în preview sau un suport greu de îndepărtat, modifică geometria după observație și revizuiește fișa. Marchează drept necunoscute sarcinile și temperaturile care au rămas fără probă.</p>
<h3>Atelier de slicer. Opt întrebări înainte de imprimare</h3>
<p>Începe cu orientarea feței care va controla poziția pe robot. Dacă piesa se așază pe un profil, o față imprimată plat poate avea avantaj de repetabilitate. Verifică dacă primul strat modifică local conturul. Uneori un șanfren sau o compensare documentată rezolvă proba de potrivire. Pentru o gaură orientată orizontal, uită-te la partea de sus a cercului în preview. Un contur cu profil mai potrivit orientării, un suport temporar ori o altă orientare pot îmbunătăți rezultatul. Hotărârea se verifică prin coupon.</p>
<p>Alege numărul de pereți și verifică secțiunea exactă în zona care suportă șurubul. Pentru o placă subțire, pereții pot ocupa aproape întreaga secțiune, iar valoarea infill-ului are efect mic acolo. Pentru un volum înalt, urmărești sprijinul straturilor de sus, direcția umplerii și starea marginilor. Dacă vrei să compari două valori, imprimă din aceeași rolă și pe același aparat, în condiții cunoscute. Măsoară masa piesei după răcire și compar-o cu deplasarea constatată la proba de rigiditate. Păstrează un model simplu de fișă pentru fiecare experiment.</p>
<p>Uită-te la cusătură și la pontajele în care duza schimbă secțiunea. O urmă în exterior poate conta dacă intră într-un locaș de centrare, iar un defect pe o față ascunsă poate fi acceptabil dacă procesul și cerința de rezistență sunt respectate. Verifică zonele în care suporturile trebuie îndepărtate și dacă rămâne acces cu unealta potrivită. Alege o secțiune deschisă sau o piesă în două bucăți dacă forma actuală creează o cavitate imposibil de inspectat. Pentru varianta multipart intră în BOM și șuruburile sau inserțiile folosite.</p>
<p>Compară timpul estimat cu durata reală și notează întreruperile de la pornire. Pentru o echipă, ritmul de producție include pregătirea plăcii, răcirea și măsurarea. Un suport imprimabil în 30 de minute poate ocupa o oră din proces. Dacă ai opt piese identice, verifică ce se întâmplă dacă una dintre piesele de pe o placă se desprinde după începerea imprimării. Atelierul stabilește cum tratează eșecurile și când preferă loturi mai mici. Păstrează locația fiecărei piese din lot dacă investighezi diferențe între poziții pe platformă.</p>
<h3>Exercițiu de alegere între trei procese</h3>
<p>Ai de livrat un ghidaj în cinci zile. Prima versiune fixează un cablu, a doua ține un senzor și a treia va primi accidental contact repetat cu terenul. Fă un tabel în care compari șablon de carton, termoformare sau debitare într-un material potrivit și print FDM unde e acceptat. La fiecare scrie ce probă demonstrează clar geometria, ce probă arată rigiditatea și cum verifici demontarea. Păstrează în proiect două revizii cu o singură schimbare între ele, astfel încât să poți explica efectul.</p>
<p>Rezultatul practic este un plan care spune de ce ai ales procesul pentru revizia finală și ce materiale ori mașini sunt necesare. Dacă piesa finală trebuie fabricată extern, atașează desenul și datele inițiale ale prototipului, astfel încât verificarea la întoarcere să pornească din aceleași repere. Înainte de expediere verifică eticheta materialului și limita de gabarit. După probă actualizează durata efectivă, consumul și cotele critice din fișa de producție.</p>
<p><strong>Fișa de consum.</strong> Pentru fiecare print scrii materialul, culoarea sau lotul când afectează repetabilitatea, timpul total, masa și poziția pe pat. Dacă se schimbă placa de construcție, notează verificarea de aderență. Dacă piesa trece proba la rece și pierde poziția după test în condițiile reprezentative, păstrează cele două măsurători cu temperaturile reportate și schimbă doar variabila pe care vrei să o investighezi. Repetă apoi cu geometria și sarcina identice.</p>
<h3>Surse și fișiere de lucru</h3><ul>
<li><a href="https://www.cdc.gov/niosh/docs/2024-103/">NIOSH · imprimare în școli și makerspace</a></li>
<li><a href="https://cdn1.bambulab.com/documentation/quick-start-f507128172bdf/Quick%20start%20guide%20-%20A1%20mini-EN.pdf">Bambu Lab · ghidul A1 mini</a></li>
<li><a href="https://bambulab-us.myshopify.com/products/p1s">Bambu Lab · P1S</a></li>
<li><a href="https://blog.bambulab.com/two-extruders-one-purpose-what-is-x2d-direct-drive-extrusion-and-auxiliary-extrusion/">Bambu Lab · X2D și cele două tipuri de extrudare</a></li>
<li><a href="https://blog.bambulab.com/the-x1-series-is-eol-the-standard-it-set-will-remain-forever/">Bambu Lab · încheierea seriei X1</a></li>
<li><a href="https://www.prusa3d.com/en/product/original-prusa-mini-semi-assembled-printer/">Original Prusa MINI+ · detalii</a></li>
<li><a href="https://gm0.org/en/latest/docs/custom-manufacturing/3d-printing.html">GM0 · imprimare 3D</a></li>
<li><a href="https://commons.wikimedia.org/wiki/File:DG_%E6%9D%B1%E8%8E%9E_DongGuan_%E5%8D%97%E5%9F%8E%E5%8D%80_Nancheng_%E9%B4%BB%E7%A6%8F%E8%B7%AF_HongFu_Road_%E6%9D%B1%E8%8E%9E%E4%BA%AC%E6%9D%B1%E5%95%86%E5%A0%B4_JD_Mall_Electronics_Showroom_3D_printers_December_2024_R12S_06_%28cropped%29.jpg">Bambu Lab A1 mini · NAS 238 WMMNO · decupaj Wikimedia</a></li>
</ul><h4>Atribuirea imaginilor</h4><ul>
<li><a href="https://commons.wikimedia.org/wiki/File:DG_%E6%9D%B1%E8%8E%9E_DongGuan_%E5%8D%97%E5%9F%8E%E5%8D%80_Nancheng_%E9%B4%BB%E7%A6%8F%E8%B7%AF_HongFu_Road_%E6%9D%B1%E8%8E%9E%E4%BA%AC%E6%9D%B1%E5%95%86%E5%A0%B4_JD_Mall_Electronics_Showroom_3D_printers_December_2024_R12S_06_%28cropped%29.jpg">Bambu Lab A1 mini · NAS 238 WMMNO · decupaj Wikimedia</a> · <a href="https://creativecommons.org/licenses/by-sa/4.0/">licență</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/custom-manufacturing/3d-printing.html">Piesă împărțită pentru imprimare · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/custom-manufacturing/3d-printing.html">Piesă imprimată după asamblare · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
<li><a href="https://www.youtube.com/watch?v=ANH4Ir29lh0">A1 mini · instalare, slicing și primul print pe YouTube</a></li>
</ul>'),
  ('cad', 'CAD parametric — schiță, cote și prima piesă', 'ce1fd2447f398e828509e05693f7ee36', '<h3>Galerie și demonstrații</h3>
{{media-1}}
{{media-2}}
{{media-3}}
<h3>Alege traseul după produsul pe care trebuie să îl predai</h3>
<p>În toate traseele începi cu un suport demonstrativ de 60 × 28 × 4 mm. Originea stă pe centrul feței, iar două găuri de probă sunt poziționate la x = −16 și x = +16 mm, pe axa centrală. Găurile au diametrul de 4,5 mm în acest exercițiu. Pentru un montaj de robot real folosești cota de trecere și toleranța procesului aprobat. Parametrul distanța dintre găuri este 32 mm și poate deveni 48 mm la o revizie. Vrei să modifici o valoare, să regenerezi și să arăți cum rămâne modelul simetric. Alege un traseu de autorat pentru echipă și folosește același proiect când compari ritmul de învățare.</p>
<table><thead><tr><th>Program</th><th>Rol în traseu</th><th>Dovadă sau resursă</th></tr></thead><tbody>
<tr><td>Onshape</td><td>Schițe constrânse, piese, ansambluri și revizii colaborative în browser.</td><td>Echipa FTC 18225 publică introducere și tutoriale. Sounder Bots prezintă ședințe CAD cu o gheară în Onshape.</td></tr>
<tr><td>Autodesk Fusion</td><td>Modelare parametrică, componente, desene și flux către fabricație.</td><td>Cursurile Autodesk de Fusion și proiectul didactic din această lecție. Confirmă condițiile licenței de echipă.</td></tr>
<tr><td>SOLIDWORKS</td><td>Piese parametrice, ansambluri cu mates și desene cotate.</td><td>Dassault Systèmes publică tutorialul său de robot cu fișier de ansamblu și instructaj.</td></tr>
<tr><td>Blender</td><td>Mesh, studii de volum, prezentare, animație și verificări vizuale.</td><td>Manualul Blender pentru mesh, unități și modificatori. Folosește modelul solid cotat dacă procesul cere STEP sau desen tehnic.</td></tr>
<tr><td>FreeCAD</td><td>Alternativă de autorat pentru schițe și piese parametrice locale.</td><td>Documentația Sketcher și Part Design. Echipa poate încerca același exercițiu și verifica exportul.</td></tr>
</tbody></table>
<p>Aceste exemple arată utilizări și materiale documentate, iar prevalența instrumentelor în FTC rămâne o întrebare separată. Un video al unei echipe confirmă că publică acel flux. Pentru decizia internă, testează lucrul în paralel, recuperarea unei revizii, exportul STEP și accesul de pe dispozitivele reale ale echipei.</p>
<h3>Ședința 1. Schița suportului în Fusion</h3>
<ol>
<li>Deschide un design nou, alege milimetrii, salvează proiectul și lucrează într-o componentă dedicată. În definirea parametrilor, introdu Length = 60 mm, Width = 28 mm, Thickness = 4 mm, Pitch = 32 mm și Hole = 4,5 mm. Numește parametrii ca să fie ușor de găsit când predai fișierul.</li>
<li>Inițiază o schiță pe planul XY. Folosește un dreptunghi centrat la origine și aplică două cote legate de lungime și lățime. Verifică dacă schița se poate deplasa. Dacă dreptunghiul are o poziție liberă, adaugă constrângerea geometrică potrivită. Lasă parametrii să spună ce dimensiuni se pot schimba.</li>
<li>Închide schița și extrudează profilul la Thickness. Pe fața superioară creează schița găurilor cu o axă de construcție. Două centre au distanța Pitch, iar centrul segmentului dintre ele rămâne la origine. Folosește o constrângere de egalitate a diametrelor și cota Hole.</li>
<li>Creează decuparea completă, apoi adaugă racordări doar în zonele unde sunt cerute. Denumește operațiile. Schimbă Pitch la 48, verifică-l din măsurare și revino la 32. Controlează distanța găurilor față de margine pentru ambele revizii. Salvează versiunea care intră în ansamblu.</li>
</ol>
<h3>Ședința 2. Aceeași intenție în SOLIDWORKS și Onshape</h3>
<ol>
<li>În SOLIDWORKS setează unitățile MMGS, pornește schița pe Top Plane și pornește un Center Rectangle din origine. Aplică Smart Dimension la laturi și folosește relațiile necesare. Dacă puncte și muchii se pot mișca, investighează cu relațiile vizibile înainte de a recurge la blocare completă arbitrară.</li>
<li>Cu Extruded Boss/Base stabilește grosimea. Construiește găuri prin tăiere completă sau prin instrumentul Hole Wizard dacă urmezi o definiție din standardul ales. Centrele rămân ancorate prin reguli de simetrie și cote. La revizie, modifică distanța, generează din nou și verifică desenul pentru cote suprascrise.</li>
<li>În Onshape începe cu un document, Part Studio și unități în mm. Folosești Sketch, cote și constrângeri pentru dreptunghi și apoi Extrude pentru grosime. Creează câte o variabilă înaintea operațiilor care o folosesc. Dacă partajezi fișierul, verifică accesul de citire și versiunile care trebuie să fie fixe.</li>
<li>Refă geometria găurilor în Onshape respectând aceeași origine și folosește Extrude Remove ori o funcție de gaură potrivită. Creează o versiune pentru Pitch = 32 și testează 48 în spațiul de lucru. Compară seara dacă dimensiunile, fețele și piesa importată într-un alt fișier au rămas conforme.</li>
</ol>
<h3>Ședința 3. Blender și traseul de predare</h3>
<p>În Blender configurează unitățile și verifică un obiect martor cu dimensiune cunoscută. Creează volumul la dimensiunile exercițiului, plasează cilindrii tăietori după coordonate și aplică un Boolean de tip Difference prin fluxul documentat. Păstrează copia editabilă înainte de a aplica modificatori. Controlează normalele, scara obiectului, muchiile deschise și geometria în aplicația de destinație. Exportă un mesh doar în formatul cerut și măsoară în slicer cei 60 mm așteptați. La o prezentare poți anima montajul și exporta o imagine utilă colegilor. Pentru revizia de fabricație din acest exercițiu produci STEP și desen din modelul solid de referință.</p>
<p>În FreeCAD refaci suportul cu Sketcher, corp Part Design, Pad și Pocket prin tot materialul. Folosește parametri sau un Spreadsheet legat când ai nevoie de cote comune și verifică efectul modificării acestora asupra documentului. Revino la un sketch de bază când importul provine dintr-un STEP fără istoricul original. Modelele furnizorului pot servi pentru gabarit și poziționare cu o geometrie corectă, chiar dacă schițele lor nu sunt disponibile.</p>
<h3>Cum verifici o schiță care se strică</h3>
<p>După o modificare, o operație spune că nu găsește fața. Caută prima eroare din arbore, fiindcă celelalte pot depinde de ea. Un plan de referință stabil poate fi mai potrivit decât o muchie apărută după o rotunjire. Dacă apare o supraconstrângere, verifică dacă distanța este deja derivată din simetrie și dintr-o cotă. Pentru a depana, explică ce poate varia și ce trebuie să rămână. La lucrarea de predare, colegul îți schimbă Pitch de la 32 la 48, măsoară, verifică anvelopa și exportă un STEP nou în aceleași unități. Documentează reglajele care reușesc și schimbările care cer revizuirea piesei.</p>
<h3>Ședința 4. Fante, parametri și variante controlate</h3>
<p>Salvează o copie a piesei de bază. Adaugă un al doilea tip de prindere, cu o gaură rotundă și o fantă care permite reglarea pe direcția x. Păstrează poziția găurii rotunde ancorată în reper. Pentru fantă controlează centrul nominal, lățimea și distanța dintre centrele arcelor de capăt. Lungimea totală a unei fante clasice cu capete semicirculare este distanța dintre centre plus lățimea. Dacă distanța dintre centre este 6 mm și lățimea 4,5 mm, lungimea totală e 10,5 mm. În desen spune care valoare este cotată și ce cursă este relevantă pentru șurubul real.</p>
<p>Ia o șaibă din inventar și măsoară diametrul exterior. Modelează o reprezentare simplă când verifici dacă ea rămâne complet sprijinită aproape de margine. O fantă oferă reglaj, însă distanța până la margine e o cerință critică pentru un suport care preia sarcină. Folosește o cotă de referință ca să arăți cum se schimbă marginea minimă dacă lărgești fanta. Păstrează material și grosime conform cerinței mecanice. Modelul poate regenera corect și tot trebuie verificat la toleranțe și încărcare.</p>
<p>În Fusion construiește fanta în schiță și leagă dimensiunile de parametri. În SOLIDWORKS poți folosi o entitate slot sau o schiță formată din arce și segmente tangente, cu cote care reflectă aceeași intenție. În Onshape compară instrumentul disponibil în interfața curentă și o construcție din arce, linii și constrângeri. Pentru FreeCAD verifică explicit tangenta și simetria unde le cere geometria. În Blender păstrează o copie a operandului boolean și măsoară rezultatul exportat în aplicația de producție. Compară aceeași piesă prin grosime, lungime, lățime, distanța între centre și aria rămasă în jurul fantei.</p>
<h3>Ședința 5. Piesă de furnizor, export și fișă de predare</h3>
<p>Importă un profil real din catalogul selectat. Denumește-l cu SKU, salvează sursa publică și notează data și revizia fișierului. Măsoară o cotă cunoscută pe model și verifică dacă apar găuri sau inscripții care nu sunt reprezentate în geometria simplificată. Când lucrezi cu model furnizat de altă echipă, începe de la aceeași variantă de produs pe care o găsești în inventar. Dacă dimensiunile diferă, confirmă cu producătorul modelul real înainte de a remodela suportul.</p>
<p>Adaugă o vedere cotată a suportului. Rulează schimbarea la 48 mm și verifică dacă desenul se actualizează. Verifică încă o dată modelul după export STEP deschizându-l într-un document separat. În paralel, ia un export de print și compară scara în slicer. Pentru frontul sau spatele piesei lasă o vedere orientată, astfel încât o persoană care primește fișierele să identifice care față se sprijină pe profil. Fă două capturi cu aceleași repere pentru versiunile de 32 și 48.</p>
<h3>Temă de echipă și audit de modelare</h3>
<p>Două persoane fac suportul pornind de la aceeași cerință, fiecare în alt program. Alegeți o sesiune scurtă de lucru individual, apoi comparați diferențele de flux. Un elev poate schimba parametrii de bază rapid, altul poate desena mai repede ansamblul și documentația. Notați punctele la care ați avut nevoie de tutorial, permisiuni, instalare sau suport de la coleg. Faceți schimb de STEP-uri și păstrați modelele parametrice pentru întrebările despre revizie. Măsurați după import și confirmați libertatea rămasă în schițele native. Explicați ce funcție ar bloca o schimbare de grosime și cum ar fi reparată.</p>
<p>Proba este terminată când un elev nou primește o singură cerință modificată, o introduce în model, generează desen, deschide exportul și arată cota schimbată înainte să predea fabricației. Înregistrați timpul, ce formate sunt acceptate de atelier și care traseu rămâne principal pentru echipă. Pentru documentație publică includeți legătura către cursul urmat și captura rezultatului propriu. În acest mod auditul compară date observate și poate fi repetat când echipa schimbă programul sau licența.</p>
<h3>Două verificări pentru desenator la fiecare revizie</h3>
<p>Prima verificare este de scară. Introdu un pătrat de probă cu latura de 20 mm într-un fișier separat și exportă în formatul pe care atelierul îl folosește. Deschide fișierul în aplicația destinatarului și măsoară. Dacă rezultatul este mult diferit, verifică unitatea la export și import. Reia până la o citire coerentă. A doua verificare este de orientare. Adaugă un marcaj temporar la un singur colț al șablonului și urmărește cum apare în desen și după tipărire. În proiectul final folosești codul și vederea orientată în locul acelui marcaj temporar.</p>
<p>Pe un șablon cu găuri simetrice poți rata o oglindire până când adaugi conectorul. Verifică o caracteristică asimetrică înainte de acceptare. Când partajezi fișierul pentru curs, păstrează varianta de plecare, varianta finală și o explicație scurtă a parametrului schimbat. Verificarea permite oricărui elev să refacă proba pe calculatorul propriu, cu instrumentul ales și cu aceleași cote de referință.</p>
<h3>Surse și fișiere de lucru</h3><ul>
<li><a href="https://www.autodesk.com/learn/ondemand/collection/self-paced-learning-for-fusion">Autodesk · curs Fusion în ritm propriu</a></li>
<li><a href="https://blogs.solidworks.com/products/solidworks/robot-cad-tutorial-in-solidworks/">SOLIDWORKS · tutorial CAD robot</a></li>
<li><a href="https://www.onshape.com/en/education/student-resources">Onshape · cursuri și resurse FIRST</a></li>
<li><a href="https://docs.blender.org/manual/en/latest/modeling/meshes/introduction.html">Blender · mesh</a></li>
<li><a href="https://wiki.freecad.org/Sketcher_Workbench">FreeCAD · Sketcher</a></li>
<li><a href="https://www.youtube.com/playlist?list=PLQD2HEVsKM40Z0YShgfN8nUfw7niadZKQ">FTC 18225 · playlist de introducere în FTC</a></li>
<li><a href="https://www.youtube.com/playlist?list=PLwES-SbpsnxyNKoHTASy8uXqNDRqoQ4TD">FIRST Washington · playlist de CAD în Onshape</a></li>
<li><a href="https://ftcprogrammingatlas.com/downloads/cad-mechanical/suport-60x28.svg">Șablon suport 60 × 28 mm în format SVG</a></li>
<li><a href="https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html">Model CAD de placă laterală · Game Manual 0</a></li>
</ul><h4>Atribuirea imaginilor</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html">Model CAD de placă laterală · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
<li><a href="https://www.youtube.com/watch?v=DxhDoqblqRQ">Sounder Bots · CAD Essentials for FTC pe YouTube</a></li>
<li><a href="https://www.youtube.com/watch?v=UUPNkN4GC7E">FTC 18225 · Introducere în Onshape pe YouTube</a></li>
</ul>'),
  ('ansamblu', 'Ansambluri CAD — mates, cursă și interferențe', '1207d56a96127edd4b601ee3e96fbce7', '<h3>Galerie și demonstrații</h3>
{{media-1}}
{{media-2}}
{{media-3}}
<h3>Construiește ansamblul explicit de la bază</h3>
<p>Începe cu placa de referință din lecția de CAD. Adaugă un profil simplificat cu interfața verificată față de această placă. Modelează suportul cu două fețe de montaj și ține separat axul, brațul, dispozitivul de retenție și cablurile reprezentative. Numește exact ce obiect fix reprezintă originea robotului. În orice revizie, criteriul de orientare trebuie să rămână inteligibil și pentru programator. Scrie în desen direcția înainte, stânga robotului și sensul pozitiv al rotației pe care îl măsori. Dacă reperul mecanic se află cu 20 mm mai sus decât reperul de localizare, notează transformarea explicit.</p>
<p>La un proiect colaborativ, rezervă câte o interfață comună pentru subansamble. Brațul primește axa pivotului, montajul și spațiul care poate fi ocupat. Echipa de șasiu primește sarcinile și fețele de prindere. Modelele simplificate conțin ce ai nevoie pentru verificarea acestei interfețe. O roată poate deveni un cilindru de gabarit și suportul electronic poate rămâne un corp major cu volum pentru conectori. Păstrează legătura spre SKU și revizie. Când schimbi varianta, actualizează interfața controlat și verifică dependențele.</p>
<h3>Procedura de mate în trei programe</h3>
<ol>
<li><strong>Onshape.</strong> Inserează piesele din versiunea agreată. Fixează baza și alege mate connectors pe poziții cu semnificație mecanică. Folosește Fastened pentru piesele imobilizate relativ, Revolute pentru pivot și Slider pentru ghidaj. Orientează axele conectorilor, apoi setează limitele din cerință și din geometrie. Animează un singur mate când verifici cursa și caută ce piese îl urmăresc.</li>
<li><strong>Fusion.</strong> Organizează corpurile în componente înainte de a crea relații între ele. Fixează componenta de referință, apoi folosește Joint sau As-Built Joint potrivit stării geometrice. Setează tipul relevant și limitele. Examinează mișcarea și reperele când fixezi piese externe importate. Un corp rigid și o componentă articulată au roluri distincte în proiect.</li>
<li><strong>SOLIDWORKS.</strong> Fixează prima componentă sau leag-o de planele stabile. Pentru un pivot concentric, limitează apoi translația axială prin relația potrivită, păstrând rotația utilă. Pentru limită de unghi alege relația disponibilă și documentată în versiunea utilizată. Urmărește ce piese sunt flotante și ce ar putea glisa accidental când tragi de ansamblu.</li>
</ol>
<p>Dacă un suport este deja rigid legat relativ la bază, mai multe relații pot exprima aceeași condiție și pot deveni incompatibile la schimbarea cotei. Pentru diagnostic oprește câte o relație și urmărește gradele de libertate care reapar. Modelul trebuie să se miște exact în direcțiile plauzibile fizic. Un ansamblu care se rotește în jurul unei axe greșite poate arăta un clearance bun la toate pozițiile simulate. Măsoară axa pe model și pe robot din aceleași repere.</p>
<h3>Interferența verificată la început, pe parcurs și la final</h3>
<p>Pornind de la poziția inițială deschide trei vederi. Vederea laterală arată punctele de apropiere dintre braț și profil. Vederea de sus arată zona accesibilă pentru cabluri. Secțiunea prin pivot arată jocul, umărul axului și distanțierul. Selectează doar vecinii relevanți pentru prima verificare, apoi schimbă selecția ca să includă sursa de posibile coliziuni reale. Un model de șurub cu filet simplificat poate genera intersectări prevăzute în zona găurii. Notează explicit fiecare intersectare acceptată și motivul. O coliziune cu mufa, o traversă sau gabaritul de montaj se tratează distinct.</p>
<p>Presupune că brațul are un clearance de 4 mm când este jos și de 5 mm când este sus. La unghi de mijloc coboară la 0,7 mm. Adaugă un joc al pivotului care permite apropierea cu 0,4 mm și o abatere de montaj a traversei de 0,5 mm în aceeași direcție. Într-un calcul cu ambele extreme active, marginea proiectată devine −0,2 mm înainte de a lua în calcul flexarea. Acesta e punctul pe care îl programezi pentru măsurare fizică. Dacă unghiurile reale diferă de cele din CAD, corelează camera și reperul senzorului cu forma ansamblului.</p>
<p>Modelarea cablului poate porni de la un volum măturat sau o anvelopă cu secțiune simplificată. Dimensiunile conectorului și spațiul necesar de deconectare vin din piesă și din recomandări. Verifică traseul în poziție complet retrasă, extinsă și în zona în care cablul atinge cel mai probabil un colț. Un contact acceptat de designer poate rechiziționa spațiul degetelor pentru service. În model, așază și un corp care reprezintă mânerul cheii sau tubulara pentru operațiile consumatoare de timp.</p>
<h3>Proiect de două ore. Suport, pivot și limită</h3>
<ol>
<li>Lucrează zece minute doar la schița interfețelor. Marchează înălțimea pivotului, dimensiunea axului, lățimea subansamblului și limita de unghi. Adaugă unde se sprijină cablul și ce piese sunt COTS. Alege două cote care vor fi controlate pe piesa fizică.</li>
<li>Importă geometria exactă pentru piesele disponibile și verifică trei dimensiuni din desen. Un model importat în unități greșite poate arăta corect vizual în raport cu el însuși. Compararea cu o cotă cunoscută prinde eroarea înainte să îți dimensionezi restul ansamblului în jurul ei.</li>
<li>Asamblează conform traseului din instrumentul ales. Trage fizic de model, apoi notează relația care controlează fiecare mișcare. Izolează mecanismul de restul robotului pentru a verifica un singur grad de libertate, readu apoi traversele, bateria și volumul conectorilor.</li>
<li>Ia cel puțin cinci secțiuni pe parcursul mișcării sau folosește o verificare continuă documentată dacă instrumentul o permite. Programează poziții în jurul apropierii maxime. Arată pentru fiecare unghi spațiul minim și perechea de suprafețe măsurată. Adaugă abaterile mecanice relevante cu semn.</li>
<li>Produce o vedere explodată și o secvență de montaj. Cere unui coleg să schimbe colierul și axul în simulare și să explice ce element retrage primul. Apoi validează în condiții de banc pe piesele reale, cu robotul pregătit pentru intervenție și verificarea nealimentată înainte de probă.</li>
<li>Salvează revizia pe baza observației. Dacă modelul și realul diferă, marchează clar diferența măsurată, cine o are în responsabilitate și când se verifică din nou. Predă programării limita fizică, limita de comandă verificată, semnul și reperul de zero.</li>
</ol>
<p><strong>Exercițiu de diagnoză.</strong> Mecanismul pare blocat după adăugarea rulmentului din partea opusă. Începe prin a verifica alinierea celor două axe. O constrângere concentrică pe un rulment poate lăsa rotația liberă. Două conexiuni cu orientări decalate pot trimite piese în poziții neprevăzute. Dacă soluționezi mate-ul și modelul se mișcă, confirmă apoi alinierea pe hardware. Rulmenții pot avea axele nominale coincidente în CAD, iar montajul fizic poate avea abateri din fabricație sau fixare. Documentează separat ambele verificări pe aceleași cote de referință.</p>
<h3>Caz complet. Schimbarea unui motor după montaj</h3>
<p>În desenul de ansamblu, motorul intră înainte de traversa finală. După cablare, traversa blochează calea prin care trebuie scos corpul motorului. Tratează retragerea ca pe o mișcare de verificat. Modelează volumul motorului la început, următoarea poziție în care axul iese din cuplaj și poziția în care te apropii de traversă. Adaugă zona rezervată mâinii sau cheii. O vedere explodată care așază fiecare piesă liber în spațiu poate ascunde acest impediment. Construiește secvența reală și arată exact ce element e desfăcut.</p>
<p>Compară mutarea traversei cu păstrarea unei decupări de service aprobate în proiect, ori cu demontarea unui modul mai mare. Pentru fiecare propunere notează timpul de schimb, componentele afectate și ce față de referință post-montaj poate fi pierdută. Într-un suport de senzor, scoaterea unei eclise pentru service poate schimba orientarea camerei. La revenire măsoară din nou transformarea sau folosește un reper de poziționare documentat. Păstrează o explicație scurtă privind ce date are de confirmat programatorul.</p>
<p>La un proiect top-down poți modela traversele și suporturile pornind de la aceleași plane și axe. Această metodă poate ține interfața coerentă la schimbarea gabaritului. Dacă două subansamble se referă fiecare la geometria celuilalt, apare riscul de dependențe circulare. Centralizează numai reperele comune importante și fă referințele într-o singură direcție. Pentru o piesă COTS care se poate schimba, păstrează volumul critic ca interfață, plus geometria exactă legată de SKU. Întreabă ce se întâmplă cu găurile dacă schimbi codul produsului.</p>
<h3>Cabluri, toleranțe și ordinea de strângere</h3>
<p>Secționează ansamblul în zona rulmenților. Măsoară distanța dintre interiorul suporturilor și lungimea stivei dintre fețele selectate. Dacă ai suporturi la 28,0 ± 0,2 mm și o stivă de 27,7 ± 0,15 mm, jocul minim axial calculat este 27,8 − 27,85 = −0,05 mm. Jocul maxim este 28,2 − 27,55 = 0,65 mm. Desenează explicit unde pot apărea acele două extreme. Verifică ce parte preia efortul axial, ce față se sprijină real și ce opțiuni există pentru ajustare fără să preîncarci involuntar o piesă care cere alt montaj.</p>
<p>Apoi pune un cablu pe elementul fix și unul pe partea mobilă. Modelează două trasee realiste pentru punctele de fixare. Un traseu se poate apropia de o muchie aspră în capătul superior, celălalt se poate întinde lângă pivot în poziția de mijloc. Reprezentarea poate fi un corp simplu cu raza de îndoire adecvată cablului și locul conectorului. Pregătește poze de pe robot cu un marcaj în aceleași poziții. Comparația arată ce geometrie trebuia să existe în CAD pentru a prinde problema.</p>
<p><strong>Proba cu altă persoană.</strong> Invitați un elev care nu a făcut modelul. Dați-i trei vederi și cereți să arate cum demontează motorul, unde fixează cablul și ce măsoară când reconectează senzorul. Dacă alege altă direcție de scoatere, urmăriți traiectoria în ansamblu și vedeți dacă modelul permite o procedură mai scurtă. La sfârșit salvați ambele măsurători, jocul la cursă și timpul de service. Trimiteți la următorul nod numai revizia care poate fi reconstruită din fișiere și listă.</p>
<h3>Verificarea interfeței la schimbarea unui rulment</h3>
<p>Un rulment din altă familie poate avea același diametru interior și alt exterior sau altă lățime. Înainte de înlocuire, măsoară pe secțiune unde se așază fața de referință și ce element păstrează distanța axială. Introdu noul model lângă cel vechi și compară lățimea, eventualele flanșe și dacă axul rămâne liber după strângere. Repetă verificarea pentru fața în care ajunge roata, fiindcă deplasarea axială poate reduce spațiul față de cadru sau schimba planul curelei. Verifică și instrucțiunea de montaj a fabricantului.</p>
<p>La final, cere echipei să identifice două dimensiuni care se mută în alte subansamble și să actualizeze fișa lor. Modificarea corpului într-un singur fișier poate deveni vizibilă în ansambluri dependente dacă versiunea este actualizată explicit. După actualizare, verifică din nou combinațiile pentru robotul complet, cu cele mai relevante poziții de cursă și cu piesele vecine fizic montate. Imaginea dinainte și cea de după trebuie să arate același plan și același sens. În fișa finală treci codul exact al noii piese, stiva revizuită și rezultatul inspecției.</p>
<p>În ultima vedere de control marchează pe imagine și instrumentul cu care colegul va confirma cota fizică a ansamblului.</p>
<h3>Surse și fișiere de lucru</h3><ul>
<li><a href="https://cad.onshape.com/help/Content/Assembly/mates.htm">Onshape · mates</a></li>
<li><a href="https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html">GM0 · ansamblu de șasiu</a></li>
</ul><h4>Atribuirea imaginilor</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html">Ansamblu complet de transmisie CAD · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
<li><a href="https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html">Modul de transmisie din model · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
<li><a href="https://www.youtube.com/watch?v=EjxB3MKf9iI">FTC 18225 · Atelier CAD pe YouTube</a></li>
</ul>'),
  ('desen', 'Din CAD în atelier — desen, BOM și prima piesă', '03b7db06b27f58d32a6246b8a2b7d1c2', '<h3>Galerie și demonstrații</h3>
{{media-1}}
<h3>Fișa de fabricație trebuie să răspundă la decizii</h3>
<p>Explică ce trebuie să poată face atelierul cu piesa când deschide desenul. Pentru o placă de senzor, trebuie să recunoască fața de montaj, conturul, găurile, distanța dintre ele, toleranțele de prindere și materialul. Echipa de asamblare are nevoie și de orientarea senzorului, codurile șuruburilor și verificarea cablului. Programatorul vrea poziția instalată și direcția axelor. Pui acele informații în documentul la nivelul potrivit. Desenul piesei definește fabricația. Desenul ansamblului arată montajul și verificările de după.</p>
<h3>Din model la pagină cotată</h3>
<p>Începe cu o vedere principală în care se văd găurile și conturul. Adaugă o vedere laterală pentru grosime, apoi secțiunea care arată un eventual locaș orb, alezaj sau cap înecat. Decide reperele funcționale împreună cu persoana care măsoară. O față de contact poate fi A, o muchie dreaptă B și un capăt C. Desenează convenția de proiecție, unitățile, identificatorul și revizia. Întreabă atelierul ce standard cere pentru format și ce cote preferă pe desen. Un PDF vizual poate fi împărțit tuturor. Geometria pentru CAM se confirmă pentru formatul exact de lucru.</p>
<p>Pentru suportul de 60 × 28 × 4 mm, folosește de exemplu coordonatele x = 14 și 46 mm măsurate din stânga dacă schimbi originea de pe centru pe margine. Centrele găurilor sunt la y = 14 mm față de marginea inferioară, în aceeași vedere. Diferența în x este 32 mm. Confirmă că această origine corespunde montajului. Dacă suportul se așază pe un știft, poate fi mai potrivit să definești poziția celeilalte găuri față de axa știftului. Evită să controlezi aceeași distanță simultan prin cote incompatibile. O cotă de referință poate ajuta lectura dacă e clar identificată.</p>
<p>Dacă două piese intră într-un locaș, calculează stiva în direcția reală. Exemplu didactic. O tavă are interiorul 50,00 ± 0,10 mm, iar o placă 49,60 ± 0,12 mm. Jocul total minim este 49,90 − 49,72 = 0,18 mm. Dacă placa rămâne centrată, împărțirea egală ar da 0,09 mm pe fiecare parte. În montaj, mișcarea laterală poate duce o parte aproape de zero. Dacă ai nevoie de loc pentru cablu pe stânga, poziționează placa cu un reper sau schimbă geometria. Astfel legi toleranța de cerința de funcționare.</p>
<h3>Predarea pachetului către atelier</h3>
<ol>
<li>Salvează revizia în proiectul nativ și generează PDF din același model. Deschide PDF independent și verifică dimensiunile, numele și zonele unde o cotă nu se poate citi. Pentru un șablon de printat, include o linie de scară verificabilă.</li>
<li>Exportă fișierele solicitate. Pentru DXF, verifică în aplicația de destinație unitățile, straturile convenite, conturul continuu și direcțiile. Pentru STEP, verifică solidul și dimensiunea de referință după reimport. Pentru mesh, confirmă discretizarea și unitățile prin deschiderea în slicer.</li>
<li>Construiește BOM și separă cantitatea per produs, numărul de produse făcute, consumabilele și rezerva. Introdu SKU, material, sursa și ce piese sunt acceptate ca alternative. Un furnizor care livrează un alt șurub din același standard poate schimba geometria capului. Validează interfața la schimbare.</li>
<li>Pregătește o fișă pentru prima piesă cu valoare nominală, limite, instrument, metoda de citire și rezultat. Dacă ai două piese stânga și dreapta, confirmă dacă acestea sunt identice, oglindite sau doar se întorc în montaj. Marchează reperele de orientare pe desen și pachete.</li>
<li>Transmiterea se încheie când atelierul confirmă că poate produce exact revizia. Pune cerințele discutate în aceeași versiune a desenului. Notează după conversație cine are sarcina actualizării și ce fișiere trebuie regenerate când apare schimbarea.</li>
</ol>
<h3>Prima piesă și decizia de acceptare</h3>
<p>Prima piesă trebuie măsurată înainte de a produce lotul. Verifică fața de montaj, grosimea, găurile, planeitatea cerută și starea muchiilor. Înregistrează instrumentele și condițiile de probă. Cu montajul oprit și pregătit pentru intervenție, verifică ordinea de introducere și accesul pentru cheie. Dacă una dintre cote apare la limită, aplică regula de decizie a atelierului, folosește o măsurare adecvată și notează cine a aprobat rezultatul. Probează cel puțin o demontare completă când aceasta este criteriu de service.</p>
<p>Alege între ajustare documentată, refabricare și modificare de proiect pe baza cauzei. Un decalaj între găuri se poate datora unui șablon scalat, alegerii unui reper greșit sau unei piese montate invers. O gaură mărită pentru a o face să intre ar putea afecta poziția senzorului la fiecare demontare. Refă proba cu șablonul verificat și corectează întâi sursa repetabilă. Pentru o ajustare aprobată, marchează revizia fizică a piesei și fotografiază ce s-a schimbat înainte de a monta pe robot.</p>
<h3>Proiect final în trei predări</h3>
<ol>
<li><strong>Predarea 1, proiectare.</strong> Alege un senzor demonstrativ, măsoară modelul de găuri și notează conectorul. Schițează suportul pe hârtie și cotează-l față de o origine comună. Decide un criteriu de acceptare pentru joc și accesul mufei. Cere colegului să refacă schița folosind doar reperele descrise.</li>
<li><strong>Predarea 2, fabricație.</strong> Realizează modelul parametric și ansamblul cu spațiu de acces. Produce desenul cotat, BOM și șablonul sau exportul de producție. Alege cu atelierul unul dintre procese și fabrică o singură piesă. O fotografie compară piesa fizică și montajul, cu reperele de aceeași parte.</li>
<li><strong>Predarea 3, integrare.</strong> Verifică prima piesă într-o fișă, montează senzorul și măsoară offsetul față de reperul robotului. Predă valorile programării cu unități și semne. Dacă obții o abatere diferită față de proiect, notează varianta și datele exacte în fișa mecanică, iar echipa validează din nou datele de integrare.</li>
</ol>
<p><strong>Povestea reviziei pentru portofoliu.</strong> Păstrează câte un rezultat măsurabil înainte și după schimbare. De exemplu, „în revizia A mufa cerea ridicarea traversei; în revizia B am mutat suportul, proba a permis schimbarea în 42 de secunde în aceleași condiții”. Atașează desenul și poza care arată intervenția. Notează cine a verificat, tipul șurubului și rezultatul de montaj. Când un evaluator întreabă de ce s-a schimbat geometria, echipa poate arăta abaterea, decizia, experimentul și limitările acelei măsurători.</p>
<h3>Două exemple de BOM și ce se deduce din ele</h3>
<p>Pentru două suporturi de senzor ai nevoie de câte o placă, câte doi șuruburi, două piulițe și un distanțier. Cantitatea instalată este două plăci, patru șuruburi, patru piulițe și două distanțiere. Dacă vrei o rezervă completă, ajungi la trei, șase, șase și trei. Dacă pachetele de șuruburi au câte zece, ai un pachet și patru bucăți peste necesar. Pe fișa de atelier treci numărul instalat și numărul comandat în coloane diferite. Dacă robotul folosește simultan altă lungime la o prindere alăturată, confirmă marcajele pungii și desenul. O listă care spune doar M4 poate duce la amestec între două subansamble.</p>
<p>Pentru un suport realizat extern include în BOM și componentele reutilizabile care vin din echipă. Poți atribui atelierului producția plăcii și echipei montarea inserțiilor sau a elementelor de fixare conform procedurii aprobate. În acest caz, scrie ce inspecții se fac la livrare și după montare. Dacă o suprafață va fi acoperită, măsoară cota la stadiul relevant. Precizează condiția la care desenul se aplică și verifică dacă tratamentul modifică grosimea sau ajustajul într-o zonă importantă.</p>
<h3>Mișcarea unei revizii de la A la B</h3>
<p>Surprinzi o abatere de 1 mm între prima piesă și suportul de referință. Desfaci ipotezele. Verifici la desen cota, la export scara, la atelier prinderea și la asamblare orientarea. O urmă clară a două măsurători de pe aceeași față poate decide dacă problema vine din piesă sau din suport. Când schimbi desenul, adaugă o notă cu motivul și obiectul fizic pe care ai probat. Înlocuiește fișierele de fabricație din pachetul curent pe baza aceleiași revizii și păstrează versiunea anterioară identificabilă pentru comparație.</p>
<p>Urmărește ce se întâmplă cu piesa montată și cu stocul. O placă revizia A poate fi folosită pentru machetă, în timp ce revizia B merge pe robot. Pune marcajul într-un loc lizibil după montaj dacă mecanica și atelierul permit. Un document de predare asociază seria sau marcajul fizic cu poziția pe robot. Dacă ai stânga și dreapta oglindite, folosește nume și imagini clare pentru montaj. O fotografie în care mecanismul e prins ca și în desen reduce riscul ca elevii să compare imagini întoarse.</p>
<h3>Audit de laborator. Un coleg produce prima piesă</h3>
<p>Predă fișierele unei alte persoane decât autorul și roag-o să marcheze când s-a oprit pentru clarificare. Verificați dacă lipsesc unități, cote sau note. Importați DXF și folosiți linia de scară declarată. Pentru un STEP verificați volumul solid și o dimensiune independentă. Pentru un șablon tipărit folosiți o riglă și verificați două direcții înainte de a transfera centrele. La final, colegul îți arată cum citește limitele și unde pune instrumentul. Problemele găsite în această etapă intră în revizie înainte să plece toate piesele în producție.</p>
<p>Ultima fișă conține numele, codul lotului, două vederi, trei măsurători și testul de potrivire. Dacă un criteriu cere fixare fără joc observabil, definește metoda de probă și limita cu care atelierul este de acord. Alege și o probă de repetabilitate după demontare. La integrare, poziția finală măsurată merge în documentul comun de programare. Acea valoare are dată, orientare, unități și revizie. Predarea este verificabilă când un alt membru găsește documentele și poate reproduce montajul și măsurătoarea cu aceleași repere.</p>
<h3>Caz practic. Cota de montaj și cota de fabricație</h3>
<p>O plăcuță are un colț rotunjit pentru acces, două găuri de montaj și un semn vizual pe partea din față. Cota dintre găuri este responsabilă de montaj, iar rotunjirea poate fi responsabilă de spațiul conectorului. Pregătește două teste dedicate. Pentru montaj folosești piesa pereche și ordinea de strângere. Pentru colț verifici anvelopa mufei la introducere și la scoatere. O fotografie din planul deschiderii arată precis locul în care ambele piese se apropie. Atașează măsurătoarea la desenul de ansamblu, pentru că efectul depinde de piesele învecinate.</p>
<p>Dacă atelierul cere o modificare de fabricație, întreabă ce suprafață se schimbă și dacă revizia păstrează valoarea funcțională. Păstrează cota și toleranța care protejează interfața și cere acceptarea echipei pentru schimbarea geometrică permisă. După livrare verifică din nou fișierul folosit și arhivează două dovezi: măsurarea din atelier și poza montajului fizic în orientarea declarată. Cu această pereche poți înțelege de unde vine o diferență la următoarea piesă.</p>
<p>Pentru o piesă fizică respinsă, marchează clar în fișă ce caracteristică a depășit limita și păstrează o măsurătoare repetată. Interpretează rezultatul împreună cu atelierul înainte să comanzi alt lot.</p>
<h3>Surse și fișiere de lucru</h3><ul>
<li><a href="https://ftcprogrammingatlas.com/downloads/cad-mechanical/bom-si-revizii.csv">Fișă CSV BOM și revizii</a></li>
<li><a href="https://ftcprogrammingatlas.com/downloads/cad-mechanical/suport-60x28.svg">Șablon SVG la scară</a></li>
<li><a href="https://ftcprogrammingatlas.com/downloads/cad-mechanical/fisa-masuratori.csv">Fișă CSV de măsurători</a></li>
<li><a href="https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html">Desen cotat pentru o placă de șasiu · Game Manual 0</a></li>
</ul><h4>Atribuirea imaginilor</h4><ul>
<li><a href="https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html">Desen cotat pentru o placă de șasiu · Game Manual 0</a> · <a href="https://creativecommons.org/licenses/by-nc/2.0/">licență</a>.</li>
</ul>');

create temporary table cad_course_media (
  lesson_key text, ordinal integer, media_type text, title text, caption text, url text,
  primary key (lesson_key, ordinal)
) on commit drop;

insert into cad_course_media values
  ('atelier', 1, 'image', 'Trusă cu bormașină, chei și clești', 'Identifică bitul, prelungitorul și cleștele pentru cabluri. Foto: Wilfredor · CC BY-SA 4.0.', 'https://upload.wikimedia.org/wikipedia/commons/a/a4/Repair_tool_kit.jpg'),
  ('atelier', 2, 'image', 'Menghină de banc', 'Compară deschiderea bacurilor și locul de sprijin pentru profil. Foto: SamuelDutta · CC BY-SA 4.0.', 'https://upload.wikimedia.org/wikipedia/commons/c/cb/Bench_Vice.jpg'),
  ('masurare', 1, 'image', 'Șubler digital', 'Arată fălcile pentru exterior, fălcile pentru interior și tija de adâncime. Foto: Strahlehans · CC BY-SA 3.0.', 'https://upload.wikimedia.org/wikipedia/commons/c/c6/Messschieber_digital.jpg'),
  ('masurare', 2, 'youtube', 'Mitutoyo · Citirea nonierului în inch', 'Urmărește alinierea gradațiilor. Exercițiul din lecție folosește un nonier metric.', 'https://www.youtube.com/watch?v=kOhVFZDPITE'),
  ('filete', 1, 'image', 'Șurub cu cap cilindric', 'Verifică accesul axial pentru vârful imbusului. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/hardware-components/images/socket-head.jpg'),
  ('filete', 2, 'image', 'Piuliță autoblocantă', 'Observă inserția din capătul piuliței. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/hardware-components/images/nyloc-nut.jpg'),
  ('filete', 3, 'image', 'Șurub cu cap înecat', 'Identifică suprafața care trebuie să se potrivească în locaș. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/hardware-components/images/countersunk-head.jpg'),
  ('filete', 4, 'image', 'Piuliță pentru fantă', 'Vezi forma părții care intră în profil. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/hardware-components/images/t-slot-nut.jpg'),
  ('kituri', 1, 'image', 'Canal goBILDA', 'Identifică fețele și modelele de găuri care poziționează suportul. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/hardware-components/kit-and-hardware-guide/images/gobilda/gobilda_channel.jpg'),
  ('kituri', 2, 'image', 'Extruzie REV DUO', 'Urmărește profilul canalului și direcția în care intră piulița. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/hardware-components/kit-and-hardware-guide/images/rev-robotics/rev-extrusion.png'),
  ('kituri', 3, 'image', 'Canal TETRIX', 'Compară interfața din fotografie cu familiile discutate în lecție. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/hardware-components/kit-and-hardware-guide/images/tetrix/tetrix-channel.png'),
  ('kituri', 4, 'youtube', 'goBILDA · FTC StarterBot Base BIOBUZZ', 'Identifică pașii de asamblare ai bazei și urmărește accesul la prinderi.', 'https://www.youtube.com/watch?v=VEsEABpYYUg'),
  ('kituri', 5, 'youtube', 'REV Robotics · Starter Bot BIOBUZZ', 'Compară cadrul și poziția subansamblelor cu baza din celălalt clip.', 'https://www.youtube.com/watch?v=Azqc3gvZ0LM'),
  ('transmisii', 1, 'image', 'Curea sincronă cu fulie', 'Urmărește profilul dinților și verifică orientarea marginilor. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/power-transmission/images/belt/belt-and-pulley.png'),
  ('transmisii', 2, 'image', 'Roți dințate în angrenare', 'Vezi zona de contact și distanța centrelor. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/power-transmission/images/gears/correct-gear-mesh.jpg'),
  ('transmisii', 3, 'image', 'Pinion pentru lanț', 'Distinge dantura pinionului de fulia pentru curea. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/power-transmission/images/chain/rev-sprocket-20-tooth.png'),
  ('transmisii', 4, 'image', 'Colier de ax', 'Identifică elementul de retenție axială. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/hardware-components/kit-and-hardware-guide/images/glossary/shaft-collar.png'),
  ('mecanisme', 1, 'image', 'Șasiu mecanum · FTC 731', 'Compară geometria cadrului și accesul la roți. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/drivetrains/images/holonomic/731-mecanum.png'),
  ('mecanisme', 2, 'image', 'Intake cu role conforme · FTC 11115', 'Urmărește forma ghidajului și zona de preluare. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/active-intake/images/compliant-wheel-intake/11115-intake.png'),
  ('mecanisme', 3, 'image', 'Braț cu pivot · exemplu goBILDA', 'Localizează pivotul, punctul de sarcină și zona de cursă. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/common-mechanisms/images/single-arm/gb-single-arm.jpg'),
  ('materiale', 1, 'image', 'Bambu Lab A1 mini', 'Exemplu de imprimantă deschisă, cu platformă mobilă. Foto: NAS 238 WMMNO · decupaj Wikimedia · CC BY-SA 4.0.', 'https://upload.wikimedia.org/wikipedia/commons/1/1c/DG_%E6%9D%B1%E8%8E%9E_DongGuan_%E5%8D%97%E5%9F%8E%E5%8D%80_Nancheng_%E9%B4%BB%E7%A6%8F%E8%B7%AF_HongFu_Road_%E6%9D%B1%E8%8E%9E%E4%BA%AC%E6%9D%B1%E5%95%86%E5%A0%B4_JD_Mall_Electronics_Showroom_3D_printers_December_2024_R12S_06_%28cropped%29.jpg'),
  ('materiale', 2, 'image', 'Piesă împărțită pentru imprimare', 'Observă formele imprimate în secțiuni separate. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/custom-manufacturing/images/3d-printing/printing-multipart.jpg'),
  ('materiale', 3, 'image', 'Piesă imprimată după asamblare', 'Verifică dacă prinderile rămân accesibile după îmbinare. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/custom-manufacturing/images/3d-printing/assembled-multipart.jpg'),
  ('materiale', 4, 'youtube', 'A1 mini · instalare, slicing și primul print', 'Ghid video independent. Folosește manualul oficial pentru procedurile specifice variantei tale.', 'https://www.youtube.com/watch?v=ANH4Ir29lh0'),
  ('cad', 1, 'image', 'Model CAD de placă laterală', 'Recunoaște conturul, reperele și găurile funcționale. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/design-skills/images/cad-tutorial/drivetrain-in-an-hour/dt-inner-plate.jpg'),
  ('cad', 2, 'youtube', 'Sounder Bots · CAD Essentials for FTC', 'Urmărește prima piesă și refă pasul în modelul propriu.', 'https://www.youtube.com/watch?v=DxhDoqblqRQ'),
  ('cad', 3, 'youtube', 'FTC 18225 · Introducere în Onshape', 'Folosește tutorialul după ce ai stabilit unitățile și forma primei piese.', 'https://www.youtube.com/watch?v=UUPNkN4GC7E'),
  ('ansamblu', 1, 'image', 'Ansamblu complet de transmisie CAD', 'Urmărește poziția plăcilor, a roților și traiectoria de service. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/design-skills/images/cad-tutorial/drivetrain-in-an-hour/dt-render.png'),
  ('ansamblu', 2, 'image', 'Modul de transmisie din model', 'Recunoaște fețele de prindere și vecinii care ocupă spațiul la demontare. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/design-skills/images/cad-tutorial/drivetrain-in-an-hour/drive-pod.jpg'),
  ('ansamblu', 3, 'youtube', 'FTC 18225 · Atelier CAD', 'Exemplu de lucru al echipei. Compară alegerile de modelare cu ansamblul tău.', 'https://www.youtube.com/watch?v=EjxB3MKf9iI'),
  ('desen', 1, 'image', 'Desen cotat pentru o placă de șasiu', 'Caută reperele de măsură și distanțele dintre găuri. Game Manual 0 · CC BY-NC 2.0.', 'https://raw.githubusercontent.com/gamemanual0/gm0/1ef047ce037c1e5b7cf9910bdda4612cee58ec40/source/docs/design-skills/images/cad-tutorial/drivetrain-in-an-hour/dt-inner-plate-technical-drawing.jpg');

create temporary table cad_course_refs (
  lesson_key text, ordinal integer, title text, url text, source_type text
) on commit drop;

insert into cad_course_refs values
  ('atelier', 10, 'Game Manual 0 · inventar de scule', 'https://gm0.org/en/latest/docs/hardware-components/tools-list.html', 'docs'),
  ('atelier', 20, 'OSHA · mașină de găurit cu coloană', 'https://www.osha.gov/etools/woodworking/production/machines-tools/drill-press', 'official'),
  ('atelier', 30, 'Trusă cu bormașină, chei și clești · Wilfredor', 'https://commons.wikimedia.org/wiki/File:Repair_tool_kit.jpg', 'community'),
  ('atelier', 40, 'Menghină de banc · SamuelDutta', 'https://commons.wikimedia.org/wiki/File:Bench_Vice.jpg', 'community'),
  ('masurare', 10, 'Fișă CSV de măsurători', 'https://ftcprogrammingatlas.com/downloads/cad-mechanical/fisa-masuratori.csv', 'other'),
  ('masurare', 20, 'Șubler digital · Strahlehans', 'https://commons.wikimedia.org/wiki/File:Messschieber_digital.jpg', 'community'),
  ('masurare', 220, 'Mitutoyo · Citirea nonierului în inch', 'https://www.youtube.com/watch?v=kOhVFZDPITE', 'video'),
  ('filete', 10, 'Bossard · documentație tehnică', 'https://www.bossard.com/global-en/knowledge-hub/resources/technical-information/preload-and-tightening-torque/', 'docs'),
  ('filete', 20, 'Șurub cu cap cilindric · Game Manual 0', 'https://gm0.org/en/latest/docs/hardware-components/fastener-guide.html', 'community'),
  ('kituri', 10, 'FIRST · resurse pentru echipe', 'https://ftc-resources.firstinspires.org/ftc/team', 'official'),
  ('kituri', 20, 'REV · ghiduri de construcție DUO', 'https://docs.revrobotics.com/docs/duo/help-and-how-to/build-guides', 'docs'),
  ('kituri', 30, 'GM0 · kituri mecanice', 'https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/index.html', 'docs'),
  ('kituri', 40, 'Canal goBILDA · Game Manual 0', 'https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/gobilda.html', 'community'),
  ('kituri', 50, 'Extruzie REV DUO · Game Manual 0', 'https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/rev-robotics.html', 'community'),
  ('kituri', 60, 'Canal TETRIX · Game Manual 0', 'https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/tetrix.html', 'community'),
  ('kituri', 240, 'goBILDA · FTC StarterBot Base BIOBUZZ', 'https://www.youtube.com/watch?v=VEsEABpYYUg', 'video'),
  ('kituri', 250, 'REV Robotics · Starter Bot BIOBUZZ', 'https://www.youtube.com/watch?v=Azqc3gvZ0LM', 'video'),
  ('transmisii', 10, 'GM0 · transmisii', 'https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/index.html', 'docs'),
  ('transmisii', 20, 'Curea sincronă cu fulie · Game Manual 0', 'https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html', 'community'),
  ('transmisii', 30, 'Roți dințate în angrenare · Game Manual 0', 'https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/gears.html', 'community'),
  ('transmisii', 40, 'Pinion pentru lanț · Game Manual 0', 'https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/chain.html', 'community'),
  ('transmisii', 50, 'Colier de ax · Game Manual 0', 'https://gm0.org/en/latest/docs/hardware-components/kit-and-hardware-guide/kit-glossary.html', 'community'),
  ('mecanisme', 10, 'FIRST · resursele și regulile jocului', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('mecanisme', 20, 'FTC 18225 · ghid mecanic', 'https://ftc18225.nw1robotics.org/resources', 'community'),
  ('mecanisme', 30, 'Șasiu mecanum · FTC 731 · Game Manual 0', 'https://gm0.org/en/latest/docs/common-mechanisms/drivetrains/holonomic.html', 'community'),
  ('mecanisme', 40, 'Intake cu role conforme · FTC 11115 · Game Manual 0', 'https://gm0.org/en/latest/docs/common-mechanisms/active-intake/types-of-intakes.html', 'community'),
  ('mecanisme', 50, 'Braț cu pivot · exemplu goBILDA · Game Manual 0', 'https://gm0.org/en/latest/docs/common-mechanisms/arms.html', 'community'),
  ('materiale', 10, 'NIOSH · imprimare în școli și makerspace', 'https://www.cdc.gov/niosh/docs/2024-103/', 'official'),
  ('materiale', 20, 'Bambu Lab · ghidul A1 mini', 'https://cdn1.bambulab.com/documentation/quick-start-f507128172bdf/Quick%20start%20guide%20-%20A1%20mini-EN.pdf', 'docs'),
  ('materiale', 30, 'Bambu Lab · P1S', 'https://bambulab-us.myshopify.com/products/p1s', 'docs'),
  ('materiale', 40, 'Bambu Lab · X2D și cele două tipuri de extrudare', 'https://blog.bambulab.com/two-extruders-one-purpose-what-is-x2d-direct-drive-extrusion-and-auxiliary-extrusion/', 'docs'),
  ('materiale', 50, 'Bambu Lab · încheierea seriei X1', 'https://blog.bambulab.com/the-x1-series-is-eol-the-standard-it-set-will-remain-forever/', 'docs'),
  ('materiale', 60, 'Original Prusa MINI+ · detalii', 'https://www.prusa3d.com/en/product/original-prusa-mini-semi-assembled-printer/', 'docs'),
  ('materiale', 70, 'GM0 · imprimare 3D', 'https://gm0.org/en/latest/docs/custom-manufacturing/3d-printing.html', 'docs'),
  ('materiale', 80, 'Bambu Lab A1 mini · NAS 238 WMMNO · decupaj Wikimedia', 'https://commons.wikimedia.org/wiki/File:DG_%E6%9D%B1%E8%8E%9E_DongGuan_%E5%8D%97%E5%9F%8E%E5%8D%80_Nancheng_%E9%B4%BB%E7%A6%8F%E8%B7%AF_HongFu_Road_%E6%9D%B1%E8%8E%9E%E4%BA%AC%E6%9D%B1%E5%95%86%E5%A0%B4_JD_Mall_Electronics_Showroom_3D_printers_December_2024_R12S_06_%28cropped%29.jpg', 'community'),
  ('materiale', 240, 'A1 mini · instalare, slicing și primul print', 'https://www.youtube.com/watch?v=ANH4Ir29lh0', 'video'),
  ('cad', 10, 'Autodesk · curs Fusion în ritm propriu', 'https://www.autodesk.com/learn/ondemand/collection/self-paced-learning-for-fusion', 'docs'),
  ('cad', 20, 'SOLIDWORKS · tutorial CAD robot', 'https://blogs.solidworks.com/products/solidworks/robot-cad-tutorial-in-solidworks/', 'docs'),
  ('cad', 30, 'Onshape · cursuri și resurse FIRST', 'https://www.onshape.com/en/education/student-resources', 'docs'),
  ('cad', 40, 'Blender · mesh', 'https://docs.blender.org/manual/en/latest/modeling/meshes/introduction.html', 'docs'),
  ('cad', 50, 'FreeCAD · Sketcher', 'https://wiki.freecad.org/Sketcher_Workbench', 'docs'),
  ('cad', 60, 'FTC 18225 · playlist de introducere în FTC', 'https://www.youtube.com/playlist?list=PLQD2HEVsKM40Z0YShgfN8nUfw7niadZKQ', 'video'),
  ('cad', 70, 'FIRST Washington · playlist de CAD în Onshape', 'https://www.youtube.com/playlist?list=PLwES-SbpsnxyNKoHTASy8uXqNDRqoQ4TD', 'video'),
  ('cad', 80, 'Șablon suport 60 × 28 mm în format SVG', 'https://ftcprogrammingatlas.com/downloads/cad-mechanical/suport-60x28.svg', 'other'),
  ('cad', 90, 'Model CAD de placă laterală · Game Manual 0', 'https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html', 'community'),
  ('cad', 220, 'Sounder Bots · CAD Essentials for FTC', 'https://www.youtube.com/watch?v=DxhDoqblqRQ', 'video'),
  ('cad', 230, 'FTC 18225 · Introducere în Onshape', 'https://www.youtube.com/watch?v=UUPNkN4GC7E', 'video'),
  ('ansamblu', 10, 'Onshape · mates', 'https://cad.onshape.com/help/Content/Assembly/mates.htm', 'docs'),
  ('ansamblu', 20, 'GM0 · ansamblu de șasiu', 'https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html', 'docs'),
  ('ansamblu', 230, 'FTC 18225 · Atelier CAD', 'https://www.youtube.com/watch?v=EjxB3MKf9iI', 'video'),
  ('desen', 10, 'Fișă CSV BOM și revizii', 'https://ftcprogrammingatlas.com/downloads/cad-mechanical/bom-si-revizii.csv', 'other'),
  ('desen', 20, 'Șablon SVG la scară', 'https://ftcprogrammingatlas.com/downloads/cad-mechanical/suport-60x28.svg', 'other'),
  ('desen', 30, 'Fișă CSV de măsurători', 'https://ftcprogrammingatlas.com/downloads/cad-mechanical/fisa-masuratori.csv', 'other'),
  ('desen', 40, 'Desen cotat pentru o placă de șasiu · Game Manual 0', 'https://gm0.org/en/latest/docs/design-skills/cad-tutorials.html', 'community');

create temporary table cad_course_routes (
  lesson_key text primary key, public_id bigint unique, team_node_id bigint unique
) on commit drop;

insert into cad_course_routes
select c.lesson_key, n.id, t.id
from cad_course c
join public.atlas_nodes n on n.project_id='ftc-main' and n.title=c.title
join public.atlas_node_departments j on j.project_id=n.project_id and j.node_id=n.id
join public.atlas_departments d on d.project_id=j.project_id and d.id=j.department_id
  and d.slug='cad-mechanical' and d.is_active
join public.atlas_team_nodes t on t.project_id=n.project_id and t.team_id=1
  and t.source_public_node_id=n.id and t.department_id=d.id;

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
  if (select count(*) from cad_course_routes) <> (select count(*) from cad_course)
  then raise exception 'Missing or conflicting CAD course nodes'; end if;

  for lesson in select c.*, r.public_id as node_id, r.team_node_id
                from cad_course c join cad_course_routes r using(lesson_key)
                order by r.public_id
  loop
    select content into strict public_intro from public.atlas_nodes
      where project_id='ftc-main' and id=lesson.node_id for update;
    select content into strict team_intro from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=lesson.team_node_id for update;

    if position('<h3>Galerie și demonstrații</h3>' in public_intro) > 0
       and position('<h3>Galerie și demonstrații</h3>' in team_intro) > 0
    then continue; end if;

    -- Normalize existing scope-specific links against the foundation migration.
    public_extension := public_intro;
    team_extension := team_intro;
    for dest in select * from cad_course_routes loop
      marker := '{{'||dest.lesson_key||'}}';
      public_extension := replace(public_extension, 'https://ftcprogrammingatlas.com/node/'||dest.public_id, marker);
      team_extension := replace(team_extension, 'https://ftcprogrammingatlas.com/#team-1-node-'||dest.team_node_id, marker);
    end loop;
    if md5(public_extension) is distinct from lesson.expected_md5
       or md5(team_extension) is distinct from lesson.expected_md5
    then raise exception 'Existing CAD lesson changed: %', lesson.title; end if;

    if lesson.lesson_key = 'filete' then
      public_intro := replace(public_intro, 'https://media.bossard.com/-/media/bossard-group/website/documents/technical-resources/en/f_047_en.pdf', 'https://www.bossard.com/global-en/knowledge-hub/resources/technical-information/preload-and-tightening-torque/');
      team_intro := replace(team_intro, 'https://media.bossard.com/-/media/bossard-group/website/documents/technical-resources/en/f_047_en.pdf', 'https://www.bossard.com/global-en/knowledge-hub/resources/technical-information/preload-and-tightening-torque/');
      update public.atlas_document_references
        set url='https://www.bossard.com/global-en/knowledge-hub/resources/technical-information/preload-and-tightening-torque/'
        where project_id='ftc-main' and url='https://media.bossard.com/-/media/bossard-group/website/documents/technical-resources/en/f_047_en.pdf'
          and ((node_scope='public' and public_node_id=lesson.node_id)
            or (node_scope='team' and team_id=1 and team_node_id=lesson.team_node_id));
    end if;

    public_extension := lesson.extension;
    team_extension := lesson.extension;
    for medium in select * from cad_course_media where lesson_key=lesson.lesson_key order by ordinal loop
      insert into public.atlas_node_media(project_id,node_id,media_type,title,caption,external_url,sort_order)
      values('ftc-main',lesson.node_id,medium.media_type,medium.title,medium.caption,medium.url,medium.ordinal*10)
      returning id into public_id;
      insert into public.atlas_team_node_media(project_id,team_id,node_id,media_type,title,caption,external_url,sort_order)
      values('ftc-main',1,lesson.team_node_id,medium.media_type,medium.title,medium.caption,medium.url,medium.ordinal*10)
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
    then raise exception 'Unresolved CAD media: %', lesson.title; end if;

    insert into public.atlas_document_references(project_id,node_scope,public_node_id,title,url,source_type,sort_order)
    select 'ftc-main','public',lesson.node_id,r.title,r.url,r.source_type,r.ordinal
    from cad_course_refs r
    where r.lesson_key=lesson.lesson_key and not exists (
      select 1 from public.atlas_document_references ref where ref.project_id='ftc-main'
        and ref.node_scope='public' and ref.public_node_id=lesson.node_id and ref.url=r.url
    );
    insert into public.atlas_document_references(project_id,node_scope,team_id,team_node_id,title,url,source_type,sort_order)
    select 'ftc-main','team',1,lesson.team_node_id,r.title,r.url,r.source_type,r.ordinal
    from cad_course_refs r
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
  select count(*) into matches from cad_course_routes r
    join public.atlas_nodes n on n.project_id='ftc-main' and n.id=r.public_id
    join public.atlas_team_nodes t on t.project_id='ftc-main' and t.team_id=1 and t.id=r.team_node_id
    where position('<h3>Galerie și demonstrații</h3>' in n.content)>0
      and position('<h3>Galerie și demonstrații</h3>' in t.content)>0;
  if matches <> (select count(*) from cad_course)
  then raise exception 'CAD course was not updated in both scopes'; end if;
end
$apply$;

commit;

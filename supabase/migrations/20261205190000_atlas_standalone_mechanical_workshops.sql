-- Create nine standalone FTC workshops and move their existing text and media.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table workshop_parts (
  key text primary key, title text unique, parent_title text, anchor_title text,
  x integer, y integer, difficulty_id bigint, intro text, extra text
) on commit drop;

insert into workshop_parts values
  ('atelier', 'Bride, adezivi și căruciorul robotului', 'Atelierul FTC — scule, siguranță și buget', 'Atelierul FTC — scule, siguranță și buget', 500, 1640, 1, 'Recunoști consumabilele de fixare, proiectezi traseul cablurilor și verifici căruciorul încărcat.', '<h3>Rutarea fasciculului în patru zone</h3>
<p>Împarte traseul în zona conectorului, prindere fixă, zonă mobilă și prindere de ieșire. La conector lasă o buclă de service care permite scoaterea mufei fără să tragi de fire. În zona fixă folosește un suport care trimite efortul spre șasiu și păstrează o distanță față de muchia profilului. În zona mobilă lasă lungime verificată la început, la mijloc și la final. În ultima zonă etichetează capătul și fixarea. O singură bridă pusă exact în locul unde cablul se îndoaie poate concentra solicitarea. Mută prinderea pe corpul fix și verifică din nou cursa.</p>
<p>Fă o probă cu un cablu martor și două dimensiuni de bride, de exemplu 2,5 mm și 4,8 mm lățime dacă materialul și traseul permit. Verifică dacă izolația are adâncituri, dacă există spațiu să tai brida fără să tai conductorul și dacă fasciculul se poate deplasa către transmisie. La o bază adezivă, compară timpul de întărire și condiția de suprafață cu fișa. La o prindere care preia efort repetat, evaluează un suport cu șurub. Arată în fotografie punctul în care îl controlezi. Pentru o piesă adezivată pe panou, probează atât forfecarea în plan, cât și tendința de decojire de la colț în condiții de laborator aprobate. Valoarea în plan nu descrie automat efortul necesar desprinderii din colț.</p>
<h3>Desenează căruciorul înainte să alegi roțile</h3>
<p>Desenează amprenta robotului în ladă și distanța față de pereți. Lasă puncte de tragere și ridicare care nu ating mecanismul. Dacă o ladă încărcată are 35 kg și ai patru roți, împărțirea uniformă ideală ar fi 8,75 kg pe roată. În practică, terenul denivelat și poziția încărcăturii pot transfera sarcina către mai puține roți. Compară sarcina de proiectare și montajul cu specificația roților, inclusiv comportamentul la obstacole și frânare. Încărcarea grea stă cât mai jos în configurația validată și se reține de structura lăzii.</p>
<p><strong>Predarea către echipă.</strong> Pune pe interior o fișă cu masa totală, reazemele, ce parte a robotului intră prima și umărul maxim al mecanismului. Schițează cum se așază cablurile și accesoriile, iar pe exterior lasă zona de identificare și stickerele. Simulați un drum scurt de la banc la teren și înapoi cu robotul pregătit de transport. Notați dacă mânerul permite viraje, dacă roțile se frânează și dacă detașarea robotului cere să ridicați de o piesă care nu a fost proiectată ca mâner.</p>'),
  ('cabluri', 'Atelier de cabluri — sertizare, lipire și verificare', 'Cablarea și conectarea hardware-ului FTC', 'Atelierul FTC — scule, siguranță și buget', 1000, 1640, 1, 'Pregătești, verifici și documentezi un cablu martor înainte de integrare.', '<h3>Fă o fișă de cablu înainte să iei cleștele</h3>
<p>Desenează mufele din aceeași orientare, cu cheia conectorului vizibilă, și numerotează pinii după desenul producătorului. Notează capătul A și B, lungimea, culoarea, secțiunea fiecărui fir, familia conectorului și traseul de pe robot. Când desenezi fața mufei și apoi partea firelor, imaginea apare oglindită. Confirmă de două ori pe un cablu martor deconectat. Când alegi între o extensie aprobată și o îmbinare nouă, compară numărul de contacte adăugate, cât spațiu ai pentru service, compatibilitatea și cerințele din manual.</p>
<p>În fișa de verificare consemnează continuitatea pin cu pin, absența scurtului între pinii vecini, retenția la carcasă și eticheta de pe ambele capete. Dacă un semnal dispare când îndoi ușor cablul într-un test de continuitate, caută fire rupte în zona rigidă de ieșire și repetă proba printr-o mișcare controlată. Un conductor prins lângă corpul mufei într-o bridă strânsă poate obosi mai repede. Rutează-l cu o buclă de service, protejează muchia și verifică cursa completă înainte de alimentare.</p>
<h3>Laborator cu cablu martor și probă de traseu</h3>
<ol>
<li>Construiește o probă scurtă din material și terminale documentate. Prima persoană citește fișa și alege matrița, a doua verifică orientarea și starea conductorului. Pune fotografia contactului folosit și notează lungimea de dezizolare conform fișei.</li>
<li>Verifică îmbinarea fără alimentare; dacă ai un terminal care se retrage din carcasă, inspectează blocarea și gabaritul sertizării. Înainte de orice măsurare electrică pe robot, confirmă cu mentorul starea circuitului și folosește instrumentul potrivit.</li>
<li>Repetă proba poziționând cablul pe un profil și trecând lângă un pivot. Marchează zona fixă și zona mobilă. Comparați stânga/dreapta în toate stările mecanice permise cu robotul pregătit pentru intervenție.</li>
</ol>
<p><strong>Ce predai.</strong> O schemă lizibilă, un cablu martor, pinout-ul, rezultatele de continuitate și o fotografie cu prinderea. Dacă ai schimbat materialul sau modelul terminalului, verifică noua fișă și nu reutiliza automat matrița veche. Pentru operațiile la eveniment verifică manualul curent și folosește protecțiile și sistemul de extracție al atelierului.</p>'),
  ('materiale', 'Materiale industriale și fabricația structurii', 'Tablă, profile, imprimare 3D și fabricație', 'Tablă, profile, imprimare 3D și fabricație', 1500, 1840, 2, 'Alegi materiale și procese după sarcină, geometrie și probă.', '<h3>Test comparativ pentru un perete lateral</h3>
<p>Desenează două variante pe aceeași anvelopă. Prima este o placă plată. A doua are o muchie îndoită ori o nervură care se potrivește cu procesul atelierului. Marchează fixările, poziția motorului și unde aplici o sarcină de probă. Cântărește fiecare piesă și măsoară deplasarea sub aceeași sarcină aprobată. Verifică și revenirea după ce iei sarcina. Dacă ținta ta este rigiditatea la o sarcină de contact lateral, nu folosi ca singură probă o încărcare în planul plăcii. Păstrează direcția relevantă pentru robotul real.</p>
<p>Într-o comparație idealizată pentru o secțiune dreptunghiulară, momentul de inerție geometric față de axa centroidală paralelă cu lățimea este I = b·h³/12. Dacă pentru același material și aceeași lățime dublezi dimensiunea h pe direcția de încovoiere, I crește de opt ori, iar masa secțiunii se dublează. La aceeași masă totală, o muchie îndoită poate redistribui materialul și schimba rigiditatea fără același cost de masă. Pentru geometria reală contează direcția de încărcare, elementele de prindere, rugozitatea, găurile și jocul din asamblare. O secțiune deschisă poate răspunde diferit la torsiune decât o secțiune închisă.</p>
<h3>Fișa de prelucrare înainte de comandă</h3>
<ol>
<li>Scrie materialul și starea exactă, grosimea, revizia desenului și cine validează prima piesă. Un aliaj sau o grosime similară ca aspect poate schimba comportamentul la îndoire și toleranța obținută.</li>
<li>Discută geometria atelierului: razele interioare pentru îndoire, diametrele minime, găurile lângă margine, toleranțele, debavurarea și poziția reperului. Folosește o măsură de control pentru scara exportului.</li>
<li>Verifică prima piesă nealimentat pe ansamblu, cu sculele de service disponibile. Compară masa, montajul, rigiditatea și cum se sprijină capul șurubului. Pentru o piesă lângă cablu, confirmă muchiile și păstrează fotografia înainte de predare.</li>
</ol>
<p>Ca temă, ia aceeași rampă și definește două loturi de câte o piesă, unul din policarbonat și unul dintr-un material tehnic adecvat disponibil în atelier. Păstrează geometria și sarcina. Observă prinderea, frecarea cu piesa transportată și urmele după probe. Încheie cu o fișă care spune ce proprietate a decis materialul și ce trebuie revalidat dacă furnizorul îl schimbă. Folosește desenele și documentele de proces ale atelierului pentru orice operație specializată.</p>
<h3>Oțel sau aluminiu la suport, plastic tehnic la ghidaj</h3>
<p>Într-o comparație, păstrează o grilă cu masa, deviația la sarcina de probă, timpul până la fabricație, numărul de operații și accesul la șuruburi. Un suport din oțel poate folosi o geometrie mai mică atunci când procesul și sarcina o permit. O placă de aluminiu mai lată poate oferi altă combinație de masă și rigiditate. Pentru un ghidaj care atinge piesa de joc, urmărește frecarea și urmele după aceleași treceri. Când două materiale sunt potrivite, termenul de obținere și ușurința de înlocuire pot decide revizia de concurs.</p>
<p>Identifică și perechile de materiale care se ating. O bucșă, o șaibă și șurubul pot avea solicitări foarte diferite de panoul de fundal. Într-un suport cu două șuruburi, verifică dacă capul strivește o foaie mai moale sau dacă găurile își schimbă forma după demontare. O șaibă suficient sprijinită poate distribui forța conform proiectului, iar o inserție mecanică poate ajuta dacă piesa se demontează repetat. Compară aceeași prindere înainte și după mai multe cicluri aprobate și păstrează observațiile la inspecția finală.</p>'),
  ('transmisii', 'Angrenaje, profile de curea și PTO', 'Axe, rulmenți, roți dințate, curele și lanț', 'Axe, rulmenți, roți dințate, curele și lanț', 2500, 340, 2, 'Identifici familii compatibile și verifici raportul și cuplarea PTO.', '<h3>Fișa de interfață a unei transmisii</h3>
<p>Desenează lanțul de putere în ordinea motor, reductor intern, arbore, etaj extern și mecanism. Pentru fiecare etaj pune raportul, sensul și arborele pe care vrei să faci calculul. Dacă fișa motorului dă viteza direct la ieșirea reductorului, această valoare intră la transmisia externă fără o nouă împărțire cu reductorul intern. Pentru o roată cilindrică cu modul m, diametrul de pas este m·z în modelul uzual. Două roți de modul 1, cu 20 și 40 de dinți, au diametre de pas de 20 și 40 mm și distanță nominală între axe de 30 mm pentru un set standard fără corecții. Compatibilitatea include unghiul de presiune și profilul. Desenul producătorului decide ajustarea de montaj.</p>
<p>La curea notează pasul, profilul, lățimea, numărul de dinți, lungimea, distanța între axe și tipul de reținere laterală. La roată conică notează perechea, orientarea axelor și distanțele de montaj. Pentru o pereche de pinioane pe lanț notează pasul, alinierea și metoda de retenție a zalei. Pe toate traseele măsoară liberul la inversare. Cu echipamentul nealimentat și sprijinit, marchează la intrare și ieșire un reper și mută ușor direcția momentului conform procedurii. Vezi unde apare mișcarea înainte să transmită. Un joc care se vede la o singură îmbinare are altă cauză decât variația distanței dintre axe în tot cadrul.</p>
<h3>PTO. Tabel de stări pentru mecanică și software</h3>
<p>Construiește o matrice cu comanda de cuplare, starea confirmată, actuatorul alimentat și ieșirea autorizată. În starea decuplată, ieșirea secundară rămâne mecanic izolată conform proiectului. În tranziție, oprești transferul de efort după procedura proiectată, fără să consideri o durată fixă drept confirmare. În cuplat, condiția de confirmare trebuie să fie observabilă. Poți folosi o probă în care oprești înainte de poziția dorită: verifici că mecanismul rămâne în starea de tranziție și că pornirea ieșirii e blocată până la confirmare. Fă această verificare în condiții de banc aprobate și cu protecția punctelor de prindere.</p>
<p>La cuplaj, măsoară jocul axial, cât intră suprafețele care transmit cuplu și spațiul până la obstacole. Dacă geometria nu poate trece la sarcina prezentă, ai nevoie de o stare de detensionare documentată. Pentru mașina de probă predă starea inițială, ordinea de comutare, senzorul, acțiunea la pierdere de alimentare și pașii de revenire. În montajul final, verifică gabaritul și dacă poți demonta subansamblul fără a altera reperele centrale ale șasiului.</p>
<p><strong>Proba de replicare.</strong> Predă unui coleg fișele fuliilor și o fotografie a traseului. Cere-i să identifice care roată conduce, să calculeze raportul și să arate ce mută pentru a regla tensiunea. Dacă răspunsul depinde de care capăt al motorului este privit, adaugă o săgeată de referință. După schimbarea unui etaj, verifică atât viteza, cât și sensul. O piesă nouă cu același număr de dinți poate schimba interfața la arbore sau lățimea ocupată în ansamblu.</p>'),
  ('lift', 'Glisiere FTC — MiSUMI, Viper, șnur și curea', 'Ansambluri CAD — mates, cursă și interferențe', 'Ansambluri CAD — mates, cursă și interferențe', 2500, 1840, 2, 'Compari ghidaje, refaci ruta transmisiei și verifici liftul în ambele sensuri.', '<h3>Reconstruiește schema măsurând lungimea firului</h3>
<p>În desen, alege pozițiile verticale absolute y1 și y2 pentru cele două etaje. Pentru un fir secundar care urcă de la baza fixă până la o rolă pe S1 și coboară către ancora de pe S2, lungimea variabilă, cât timp ambele segmente rămân pe aceeași parte a rolei, este aproximativ 2y1 − y2. Raza rolei și pozițiile fixe ale ancorelor adaugă termeni constanți în acest model. Din inextensibilitatea firului rezultă Δy2 ≈ 2Δy1. Dacă S1 urcă 100 mm, S2 urcă 200 mm față de bază sau 100 mm față de S1. Dacă numeri înălțimea relativă în locul celei absolute, poți crede că etajul nu se deplasează cât trebuie. Marchează în poze reperele pentru ambele măsurători. Refa calculul pentru topologia reală, mai ales dacă o ramură se așază pe altă latură de rolă ori trece printr-un tensionator mobil.</p>
<h3>Protocol de punere în funcțiune pentru un lift cu două ghidaje</h3>
<ol>
<li>Cu liftul asigurat și robotul deconectat, măsoară spațiul dintre ghidaje la trei înălțimi. Verifică fețele de sprijin și repetă după montarea traversei. Marchează poziția neutră a tensionatorului.</li>
<li>Desenează traseul pe o fotografie și numește fiecare ancoră. Filmează o cursă manuală fără încărcare, cu etajele sprijinite conform procedurii. Când inversezi sensul, observă întâi dacă o ramură rămâne liberă și dacă poate atinge un șurub.</li>
<li>La proba controlată, înregistrează la aceleași poziții înălțimea stânga/dreapta, poziția motorului, tensiunea bateriei și timpul. Verifică din nou diferența stânga–dreapta la sarcina aprobată. Limitele și pragurile se stabilesc pe mecanismul propriu, cu atelierul.</li>
<li>Dacă zgomotul apare în aceeași poziție fizică indiferent de viteză, inspectează glisiera, geometria cablului și atingerea flanșei. Dacă apare la inversare în poziții diferite, examinează cât joc asigură ruta de retur și cât se mișcă suportul tensionatorului.</li>
</ol>
<p><strong>Predarea către programare.</strong> Pune în document poziția limitelor, direcția pozitivă și tabelul de ticuri pentru înălțime efectivă. Dacă diametrul de înfășurare crește de la 20 la 24 mm, lungimea de cablu pe tură crește cu 20%. O conversie liniară stabilită la bază poate raporta greșit înălțimea la capăt. Ori păstrezi o rază efectivă constantă prin geometria proiectată, ori calibrezi relația în puncte și verifici în ambele sensuri. Scrie cine a făcut proba și în ce condiții se reia după schimbarea firului sau a curelei.</p>'),
  ('intake', 'Clești, intake activ și sortare', 'Șasiu, braț, lift și intake — proiectare mecanică', 'Șasiu, braț, lift și intake — proiectare mecanică', 3500, 510, 2, 'Calculezi deschiderea cleștelui și verifici preluarea cu o matrice de intrări.', '<h3>Laborator cu nouă intrări și două revizii</h3>
<p>Stabilește o origine la gura de intrare și marchează trei poziții ale obiectului: central, cu 30 mm la stânga și cu 30 mm la dreapta. Pentru fiecare poziție, schimbă orientarea de intrare la −15°, 0° și +15° când forma piesei face orientarea relevantă. Dacă piesa este sferică, folosește unghiul traiectoriei de intrare în locul unghiului propriu. Păstrează suprafața, adâncimea de alimentare și setarea motorului. Decide înainte ce înseamnă succes: piesa intră în ghidaj, trece prin zona de detecție, rămâne în zona de retenție și poate fi predată fără intervenție. Trei treceri repetate în fiecare poziție îți oferă o matrice mai informativă decât o singură lansare.</p>
<p>În revizia A, încearcă o singură geometrie de rampă. În B modifică doar unghiul ei, păstrând roțile și setarea. La fiecare încercare notează punctul de prim contact, locul blocajului, durata până la senzor și dacă piesa a ricoșat. Dacă intrarea de pe stânga e mai slabă, uită-te la poziția ghidajului și la uzura rolei pe acea parte. Schimbă părțile componentelor doar în condiții aprobate și observă dacă abaterea urmărește componenta ori cadrul.</p>
<h3>Calibrează cleștele după obiect, nu după comanda servo</h3>
<p>Fă o schiță cu poziția pivoturilor, suprafețele care ating piesa și poziția în care transmisia se apropie de punctul mort. Dacă fiecare deget măsoară 45 mm, păstrează o distanță suficientă între vârfuri la deschidere și verifică separat unde atinge piesa când brațele ajung la închidere. Măsoară cu un raportor unghiul real la trei comenzi și verifică ce se schimbă când încarci mecanismul. Dacă presiunea crește și piesa se împinge în afară, cauza poate fi unghiul suprafețelor de contact. O mică schimbare a feței padului poate redirecționa forța către interior, dar verificarea se face pe piesa reală, cu protecția punctelor de prindere.</p>
<p>Când gripperul are un arc de revenire, identifică poziția elementului elastic și la ce deschidere e stocat efortul. Când are două servouri, compară mișcarea când fiecare e acționat separat în proba aprobată și când sunt acționate împreună. Un braț montat un dinte mai în față poate pune mecanismul sub efort în repaus. Documentează poziția neutră, capetele de cursă, marja și cum poate intra o a doua piesă fără să blocheze cleștele.</p>
<h3>Sortarea în condiții incerte</h3>
<p>La un transfer activ, rezervă o stare pentru citire necunoscută și o stare pentru două obiecte prea apropiate. Dacă senzorul raportează abia după ce piesa a trecut de locul de decizie, mută punctul de detecție sau încetinește local transferul, apoi măsoară din nou. La un sorter pasiv, geometria terenului și toleranța piesei pot produce ambiguități chiar dacă materialul pare curat în banc. În fișa finală scrie condițiile în care ai obținut separarea, configurația mecanică, revizia senzorului și procedeul de revenire după blocaj. Arată colegilor traseul piesei într-o vedere de sus și una laterală.</p>'),
  ('sasiu', 'Șasiu custom — cadru în H, rigiditate și vibrații', 'Șasiu, braț, lift și intake — proiectare mecanică', 'Șasiu, braț, lift și intake — proiectare mecanică', 3500, 870, 2, 'Proiectezi interfețele șasiului și măsori rigiditatea, centrul de masă și abaterile.', '<h3>Patru cerințe pentru desenul de referință</h3>
<p>Desenează mai întâi pozițiile centrelor roților și pe ce fețe le montezi. Adaugă volumul furcii de intake în stare retrasă și extinsă. Modelează bateria la dimensiunea reală și traseul prin care o scoți. Închide apoi dreptunghiul de gabarit în poziția de inspecție. Aceste patru volume împiedică apariția unei traverse în calea obiectului sau a unui conector. În ansamblu, pune o secțiune la fiecare prindere de roată și notează care distanțier controlează ecartamentul. Pentru o placă custom alegi grosime, material, găuri, accesul cheii și zona care lasă rulmentului sprijin complet.</p>
<h3>Exemplu de transfer dinamic al sarcinii</h3>
<p>Într-un model simplificat al șasiului pe teren orizontal, cu înălțimea centrului de masă h și ampatament L, schimbarea sarcinii verticale între punți la accelerație a are ordinul m·a·h/L. Pentru m = 11 kg, a = 1,5 m/s², h = 0,25 m și L = 0,36 m, rezultă circa 11,46 N transferați dinspre puntea din față către puntea din spate la accelerare înainte. La frânare sensul se inversează. Flexul, rolele și o încărcare care se mută în timpul cursei pot schimba distribuția. Verifică separat reacțiile măsurate static și condițiile dinamice din probă. Scopul calculului e să alegi o limită de verificat și să găsești unde o roată poate pierde aderență, cu teste în condiții aprobate sub limita de răsturnare.</p>
<p>Dacă ai de ales între rigidizare și masă, compară variantele măsurând deformarea cadrului cu aceeași metodă. Pune un reper la fiecare colț, încarcă în condiții de banc aprobate și măsoară deplasarea colțurilor. O traversă mutată spre spate poate păstra gura de intake deschisă, iar o placă în formă de L sau un gusset poate crește rigiditatea locală fără să ocupe același volum. Păstrează desenul și pozele pentru ambele configurații. Înțelegerea se vede când poți arăta unde se închide traseul efortului de la motor spre peretele lateral și apoi către traverse.</p>
<h3>Condiții de probă pentru zgomot și vibrații</h3>
<p>Scrie tipul suprafeței, încărcarea, starea bateriei, revizia rotorului, elementele de prindere și intervalul observat. Înainte de activare, verifică jocul și reținerea tuturor pieselor în stare nealimentată. Pentru comparație folosește poziția aceleiași camere și același reper pe perete. Evită interpretarea frecvenței doar dintr-un film cu rată redusă de cadre, pentru că efectul stroboscopic poate prezenta o frecvență aparentă diferită. Pentru un diagnostic cantitativ, folosește instrumentul de măsură adecvat și datele de turație.</p>
<p><strong>Ce predai.</strong> Include geometria roților, sistemul axelor, dimensiunea utilă a șasiului, gardă la sol în starea încărcată, sensurile pozitive și zonele în care cablurile sau mecanismele se mișcă. Adaugă identificarea punctului de service și timpul de schimb al motorului. După mutarea traversei sau a bateriei, repetă proba de contact a tuturor roților și revizuiește reperul de localizare dacă a fost afectat. Notează cât s-a schimbat centrul de masă, folosind aceeași poziție de start și aceeași referință la ambele măsurători.</p>
<h3>Compară geometria după demontare și remontare</h3>
<p>Verifică diagonalele pe repere marcate, cu bateria și subansamblele deplasate exact ca în configurația documentată. Apoi cere colegului să demonteze și să remonteze traversa conform desenului. Repetă măsurătorile. Dacă valorile se schimbă în urma montajului, verifică ce fețe localizează traversele și ce joc există în găuri. O placă de colț bine orientată poate lăsa aceeași poziție la fiecare montare. Dacă ansamblul permite reglaj, definește mecanic un reper de revenire și marchează-l pe fișă. Nu confunda abaterea la montaj cu torsiunea sub sarcină.</p>
<p>Compară și două rutări pentru cabluri către fiecare motor. Pentru varianta mai scurtă, verifică dacă ajungi la mufe când scoți roata. Pentru varianta în care lași buclă de service, verifică dacă firul poate atinge rola mecanum ori o traversă atunci când robotul se înclină. În ambele cazuri măsoară garda în starea încărcată. La final, include într-o singură imagine reperele pentru lățime, ampatament, controlul diagonalelor și accesul la baterie. Cere altui elev să repete verificarea doar din imagine și să spună ce dimensiuni ar raporta programării.</p><h4>Documentație</h4><ul><li><a href="https://gm0.org/en/latest/docs/common-mechanisms/drivetrains/index.html">GM0 · drivetrain și șasiu</a></li><li><a href="https://gm0.org/en/latest/docs/common-mechanisms/design-tradeoffs.html">GM0 · compromisuri de proiectare</a></li><li><a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · resursele sezonului</a></li></ul>'),
  ('hood', 'Flywheel, hood și turelă — configurații mecanice', 'Flywheel Physics — inerție, energie și forța asupra bilei', 'Șasiu, braț, lift și intake — proiectare mecanică', 4000, 680, 3, 'Compari arhitecturile FTC, calibrezi geometria și documentezi limitele de cursă.', '<h3>Calibrare pe banc înainte de integrarea turelei</h3>
<p>Începe cu o fotografie de profil și un reper rigid pentru măsurarea unghiului. În starea nealimentată, identifică limita mecanică, poziția unde cablurile se apropie și locul unde hood-ul sau placa pot atinge rotorul. Pozițiile de probă trebuie să rămână în intervalul aprobat. Marchează puncte de control pe traseul piesei. Dacă aceeași poziție a servoului dă unghiuri diferite când te apropii din sensuri opuse, ai o probă pentru joc, deformare ori mișcare în montaj. Păstrează turația la zero în verificarea geometriei și fă validarea dinamică separat, cu protecțiile și procedura atelierului.</p>
<p>Într-o fișă simplă, coloanele pot fi comanda servo, unghiul mecanic în grade, gap la intrare, gap la mijloc, gap la ieșire, sensul de apropiere și rezultat. Înainte de a automatiza setarea, verifică dacă menținerea aceluiași unghi la revenire păstrează gap-ul. La designul cu două motoare pe ax comun, loghează separat tensiunea și curentul pe fiecare motor în testul aprobat. Două semnale asemănătoare la viteză pot ascunde sarcini diferite. La două axe independente ai nevoie de măsurarea vitezei fiecăreia, iar o cădere disproporționată poate schimba și rotația piesei.</p>
<h3>Comparație corectă între hood fix și hood reglabil</h3>
<p>Folosește aceeași bilă de joc, aceleași repere și același regim pentru fiecare rând. Notează cine a pus piesa în ghidaj și dacă intrarea a fost centrată. Dacă hood-ul reglabil adaugă masă la turelă, recalculează centrul de masă și măsoară stabilitatea subansamblului la inversare. Un angrenaj mare cu pinion mic crește raportul, iar o abatere mică de unghi a inelului se vede în punctul de ieșire. Ca exemplu de măsurare, un joc de 1° la o rază de 140 mm dă circa 2,44 mm deplasare tangențială locală. Jocul se măsoară în ambele sensuri, din același reper.</p>
<p><strong>Predarea către programare.</strong> Notează ce encoder este pe motor și care măsură reprezintă unghiul fizic. Pentru o turelă cu limită de cablu, verifică traseul în stări intermediare. Include semnalul de referință, limita fizică, cea de comandă, intervalul de hood și eventualele poziții în care unghiuri identice au clearance diferit. Păstrează tabelul din acea revizie chiar dacă schimbi ulterior curbele de comandă. Condițiile de probă trebuie să fie reproductibile pe terenul de antrenament.</p>'),
  ('teren', 'Teren BIOBUZZ — montaj, toleranțe și probe de autonomie', 'Din CAD în atelier — desen, BOM și prima piesă', 'Din CAD în atelier — desen, BOM și prima piesă', 3500, 1430, 2, 'Asamblezi după documentele FIRST și predai măsurările pentru probele de autonomie.', '<h3>Seria nominal–minim–maxim ca experiment</h3>
<p>În fișă separă valoarea din manual, valoarea constatată și variația introdusă pentru test. Păstrează o fotografie cu originea și săgeata pe direcția de deplasare simulată. Un element deplasat lateral cu 10 mm și un robot care pornește lateral cu 10 mm în direcția opusă au același efect relativ doar pentru interfața analizată. Pentru un traseu cu viraje, lucru lângă perete și detecție AprilTag, cele două schimbări pot afecta puncte diferite. Alege ce vrei să izolezi și descrie metoda.</p>
<p>Exemplu. Un robot lasă nominal 42 mm între blatul din față și un element static. Într-un caz didactic cu abatere admisă de 25 mm către robot, marja geometrică ajunge la 17 mm înainte de eroarea de localizare. Dacă localizarea poate avea încă 12 mm eroare în aceeași direcție în condiția măsurată, estimarea devine 5 mm. Calculează și ce se întâmplă cu extensia la viraj, fiindcă partea cea mai apropiată se poate schimba. Pentru cazul de probă folosește toleranța exactă a caracteristicii din checklist. Testează cum reacționează robotul pe variantă nominală și pe variația controlată permisă, apoi treci rezultatul în CSV.</p>
<h3>Fișa de predare a terenului</h3>
<p>Mecanica predă planul orientat, reperele, dimensiunile măsurate, inventarul de elemente și ce a fost ajustat după checklist. Programarea trece revizia traseului, semnul coordonatelor, starea localizării, poziția inițială și rezultatul final. Dacă o probă a necesitat reset manual, păstrează motivul și condiția în care apare. Când terenul e remontat, recontrolează întâi perimetrul și liniile de start, apoi elementele legate de aceeași traiectorie. Pentru o măsurătoare respinsă verifică documentul oficial, piesa și metoda înainte să ajustezi coordonatele din cod.</p>
<p>La o sesiune completă, rulează nominal, poziția limită cea mai apropiată și cea mai îndepărtată, cu aceeași revizie a robotului. Salvează timpul, repetabilitatea și distanța minimă până la obstacol. Dacă rezultatele diferă între laturi, testează sistematic sensul axelor și reperele, poziția etichetelor și tracțiunea. Când diferența se repetă, predă programatorului informațiile împreună cu pozele de teren și cu datele brute. Matricea poate fi completată pe un teren montat nominal când înregistrezi variația printr-un martor sau printr-un caz controlat de poziție.</p>');

create temporary table workshop_baselines (
  title text primary key, public_md5 text, team_md5 text
) on commit drop;

insert into workshop_baselines values
  ('Cablarea și conectarea hardware-ului FTC', 'b1722ff55e11def1e1f93c17afd24435', '2983bf3724a5e81a7a7def22bb37ecfc'),
  ('Flywheel Physics — inerție, energie și forța asupra bilei', '6be2f8abe8b3aa106f6df02299af7d35', '893b2877e8afdaa23924acc7acf520ff'),
  ('Atelierul FTC — scule, siguranță și buget', '62758af5700e93f3a410ae2db378268e', '5e466e51a6c3558708f76597cbc20b21'),
  ('Tablă, profile, imprimare 3D și fabricație', 'df7e1a35094dad9693ee576f049852fb', '0c4de2dcdaf903ea2814f2375eed10bb'),
  ('Axe, rulmenți, roți dințate, curele și lanț', '41b1eaa5967b1a71a856ec5c7684e18e', '3ba58fcac19c034946baed64dd8f4178'),
  ('Ansambluri CAD — mates, cursă și interferențe', '76ee09df3e9ef8790ed23363d107e719', '8367e621c52af39eaeaa776f3accdcfd'),
  ('Șasiu, braț, lift și intake — proiectare mecanică', 'de15e7e2f21279e12d384697f18323a3', 'b3ef10fde1afc563bd66054387edfd94'),
  ('Din CAD în atelier — desen, BOM și prima piesă', '613f68b2dabb0c0f64171b407f00dcb1', '5a77d63d92c2bb2ae3b03b52948f071e');

create temporary table workshop_sources (
  key text, ordinal integer, title text, url text, source_type text,
  primary key(key,url)
) on commit drop;

insert into workshop_sources values
  ('atelier', 1, 'GM0 · scule', 'https://gm0.org/en/latest/docs/hardware-components/tools-list.html', 'docs'),
  ('atelier', 2, 'FIRST · manualul și actualizările BIOBUZZ', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('cabluri', 1, 'FIRST · manualul și actualizările BIOBUZZ', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('cabluri', 2, 'HSE · controlul expunerii la fum de flux', 'https://www.hse.gov.uk/PuBns/indg249.htm', 'official'),
  ('cabluri', 3, 'GM0 · conexiuni și cabluri', 'https://gm0.org/en/latest/docs/power-and-electronics/connectors-and-wires.html', 'docs'),
  ('materiale', 1, 'GM0 · ghid de materiale', 'https://gm0.org/en/latest/docs/custom-manufacturing/materials-guide.html', 'docs'),
  ('materiale', 2, 'GM0 · prelucrări', 'https://gm0.org/en/latest/docs/custom-manufacturing/machining.html', 'docs'),
  ('materiale', 3, 'FIRST · manualul și actualizările BIOBUZZ', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('transmisii', 1, 'Gates · identificarea profilurilor de curele', 'https://www.gates.com/content/dam/gates/home/knowledge-center/resource-library/operating-manuals/preventive-maintenance-manual-en.pdf', 'docs'),
  ('transmisii', 2, 'GM0 · angrenaje', 'https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/gears.html', 'docs'),
  ('transmisii', 3, 'GM0 · curele', 'https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html', 'docs'),
  ('transmisii', 4, 'FIRST · manualul și actualizările BIOBUZZ', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('lift', 1, 'GM0 · rutare continuă, cascadă și tensionare', 'https://gm0.org/en/latest/docs/common-mechanisms/linear-motion-guide/rigging.html', 'docs'),
  ('lift', 2, 'GM0 · glisiere telescopice și MiSUMI', 'https://gm0.org/en/latest/docs/common-mechanisms/linear-motion-guide/drawer-slides.html', 'docs'),
  ('lift', 3, 'GM0 · glisiere pe extruzii', 'https://gm0.org/en/latest/docs/common-mechanisms/linear-motion-guide/extrusion-slides.html', 'docs'),
  ('lift', 4, 'goBILDA · Viper de patru etaje cu curea', 'https://www.gobilda.com/4-stage-viper-slide-kit-belt-driven-336mm-slides/', 'docs'),
  ('lift', 5, 'goBILDA · montaj Viper cu șnur', 'https://www.gobilda.com/content/user_manuals/3210-0002-0004_assembly_instructions.min.pdf', 'docs'),
  ('lift', 6, 'goBILDA · montaj Viper cu curea', 'https://www.gobilda.com/content/user_manuals/3210-0004-0004_assembly_instructions.min.pdf', 'docs'),
  ('lift', 7, 'goBILDA · demonstrație de asamblare Viper', 'https://www.youtube.com/watch?v=TRyI8FNifdA', 'video'),
  ('intake', 1, 'GM0 · tipuri de intake activ', 'https://gm0.org/en/latest/docs/common-mechanisms/active-intake/types-of-intakes.html', 'docs'),
  ('intake', 2, 'GM0 · clești', 'https://gm0.org/en/latest/docs/common-mechanisms/passive-intake-claw.html', 'docs'),
  ('intake', 3, 'goBILDA · roțile de intake și Boot Wheel', 'https://www.gobilda.com/intake-wheels/', 'docs'),
  ('intake', 4, 'goBILDA · GripForce Gecko', 'https://www.gobilda.com/gripforce-gecko-wheel-14mm-bore-72mm-diameter-30a-durometer/', 'docs'),
  ('intake', 5, 'FIRST · manualul și actualizările BIOBUZZ', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('sasiu', 1, 'GM0 · drivetrain și șasiu', 'https://gm0.org/en/latest/docs/common-mechanisms/drivetrains/index.html', 'docs'),
  ('sasiu', 2, 'GM0 · compromisuri de proiectare', 'https://gm0.org/en/latest/docs/common-mechanisms/design-tradeoffs.html', 'docs'),
  ('sasiu', 3, 'FIRST · resursele sezonului', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('hood', 1, 'GM0 · turete', 'https://gm0.org/en/latest/docs/common-mechanisms/turrets/index.html', 'docs'),
  ('hood', 2, 'GM0 · transmisii cu curea', 'https://gm0.org/en/latest/docs/common-mechanisms/power-transmission/belt.html', 'docs'),
  ('hood', 3, 'FIRST · manualul și actualizările BIOBUZZ', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('teren', 1, 'FIRST · resursele oficiale de teren', 'https://ftc-resources.firstinspires.org/ftc/field', 'official'),
  ('teren', 2, 'FIRST · ghid inițial de asamblare', 'https://ftc-resources.firstinspires.org/ftc/field/initialfieldguide', 'official'),
  ('teren', 3, 'FIRST · Event Field Setup Guide', 'https://ftc-resources.firstinspires.org/ftc/field/eventfieldguide', 'official'),
  ('teren', 4, 'FIRST · Field Acceptance Checklist', 'https://ftc-resources.firstinspires.org/ftc/field/field-check', 'official'),
  ('teren', 5, 'FIRST · manualul și actualizările BIOBUZZ', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('teren', 6, 'Atlas · fișă CSV de măsurare și probe BIOBUZZ', 'https://ftcprogrammingatlas.com/downloads/cad-mechanical/biobuzz-field-test-matrix.csv', 'other');

create temporary table workshop_parents (
  title text primary key, public_id bigint unique, team_node_id bigint unique,
  public_intro text, team_intro text, public_chapter text, team_chapter text
) on commit drop;

create temporary table workshop_children (
  key text primary key, public_id bigint unique, team_node_id bigint unique
) on commit drop;

do $apply$
declare
  item record;
  origin record;
  route record;
  link record;
  src record;
  department bigint;
  public_row bigint;
  team_row bigint;
  public_path bigint;
  team_path bigint;
  map_count integer;
  prior_count integer;
  public_body text;
  team_body text;
  public_chassis integer;
  team_chassis integer;
  public_resources integer;
  team_resources integer;
  chapter_marker constant text := '<!-- ftc-mechanisms-and-field-workshops -->';
  chassis_heading constant text := '<h3>Șasiu de kit, șasiu în H și cadru personalizat</h3>';
  media_heading constant text := '<h4>Imagini de referință</h4>';
  media_pattern constant text := 'data-atlas-embed="media" data-atlas-id="([0-9]+)"';
begin
  select id into strict department from public.atlas_departments
    where project_id='ftc-main' and slug='cad-mechanical' and is_active;

  select count(*) into prior_count from workshop_parts p join public.atlas_nodes n
    on n.project_id='ftc-main' and n.title=p.title;
  if prior_count > 0 then
    select count(*) into map_count from workshop_parts p
      join public.atlas_nodes n on n.project_id='ftc-main' and n.title=p.title
      join public.atlas_node_departments j on j.project_id=n.project_id and j.node_id=n.id and j.department_id=department
      join public.atlas_team_nodes t on t.project_id=n.project_id and t.team_id=1
        and t.source_public_node_id=n.id and t.department_id=department;
    if prior_count = (select count(*) from workshop_parts) and map_count = prior_count then
      return;
    end if;
    raise exception 'Conflicting standalone FTC workshops';
  end if;

  for item in select * from workshop_baselines order by title loop
    select n.id, t.id as team_id, n.content, t.content as team_content into strict src
      from public.atlas_nodes n join public.atlas_team_nodes t
        on t.project_id=n.project_id and t.source_public_node_id=n.id and t.team_id=1
      where n.project_id='ftc-main' and n.title=item.title and n.content_format='html' and t.content_format='html'
      for update of n,t;
    if md5(src.content) is distinct from item.public_md5 or md5(src.team_content) is distinct from item.team_md5
       or position(chapter_marker in src.content)=0 or position(chapter_marker in src.team_content)=0 then
      raise exception 'FTC workshop source changed or chapter marker missing: %',item.title;
    end if;
    insert into workshop_parents values(item.title,src.id,src.team_id,
      rtrim(split_part(src.content,chapter_marker,1)),rtrim(split_part(src.team_content,chapter_marker,1)),
      split_part(src.content,chapter_marker,2),split_part(src.team_content,chapter_marker,2));
  end loop;

  for item in select p.*, o.team_node_id from workshop_parts p
    join workshop_parents o on o.title=p.parent_title order by p.x,p.y
  loop
    insert into public.atlas_nodes(project_id,title,tag,x,y,width,height,content,content_format,category_id,difficulty_id)
    values('ftc-main',item.title,'CAD & Mechanical',item.x,item.y,350,146,'','html',26,item.difficulty_id)
    returning id into public_row;

    insert into public.atlas_node_departments(project_id,node_id,department_id)
      values('ftc-main',public_row,department);
    insert into public.atlas_team_nodes(
      project_id,team_id,department_id,title,tag,x,y,width,height,content,content_format,
      category_id,difficulty_id,created_by,source_public_node_id,source_imported_at
    )
    select 'ftc-main',1,department,item.title,'CAD & Mechanical',item.x,item.y,350,146,'','html',
      26,item.difficulty_id,t.created_by,public_row,now()
    from public.atlas_team_nodes t where t.project_id='ftc-main' and t.team_id=1 and t.id=item.team_node_id
    returning id into strict team_row;
    insert into workshop_children values(item.key,public_row,team_row);
    insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
      values('ftc-main',1,'node',team_row,public_row);
  end loop;

  for item in select p.*, c.public_id,c.team_node_id
    from workshop_parts p join workshop_children c using(key) order by p.key
  loop
    select * into strict origin from workshop_parents p where p.title=item.parent_title;
    public_body := origin.public_chapter;
    team_body := origin.team_chapter;
    if item.key in ('intake','sasiu') then
      public_chassis := position(chassis_heading in public_body);
      team_chassis := position(chassis_heading in team_body);
      public_resources := position(media_heading in public_body);
      team_resources := position(media_heading in team_body);
      if public_chassis=0 or team_chassis=0 or public_resources<=public_chassis or team_resources<=team_chassis then
        raise exception 'Intake and chassis headings are missing or out of order';
      end if;
      if item.key='intake' then
        public_body := left(public_body,public_chassis-1)||substring(public_body from public_resources);
        team_body := left(team_body,team_chassis-1)||substring(team_body from team_resources);
      else
        public_body := substring(public_body from public_chassis for public_resources-public_chassis);
        team_body := substring(team_body from team_chassis for team_resources-team_chassis);
      end if;
    end if;

    -- Keep media IDs and the public/team media publication pair while moving them to their new owners.
    update public.atlas_node_media m set node_id=item.public_id
    where m.project_id='ftc-main' and m.node_id=origin.public_id
      and m.id in (select matches[1]::bigint from regexp_matches(public_body,media_pattern,'g') as matches);
    get diagnostics map_count = row_count;
    if map_count <> (select count(distinct matches[1]) from regexp_matches(public_body,media_pattern,'g') as matches)
      then raise exception 'Global media missing for %',item.title; end if;
    update public.atlas_team_node_media m set node_id=item.team_node_id
    where m.project_id='ftc-main' and m.team_id=1 and m.node_id=origin.team_node_id
      and m.id in (select matches[1]::bigint from regexp_matches(team_body,media_pattern,'g') as matches);
    get diagnostics map_count = row_count;
    if map_count <> (select count(distinct matches[1]) from regexp_matches(team_body,media_pattern,'g') as matches)
      then raise exception 'InfotronX media missing for %',item.title; end if;

    public_body := '<h2>'||item.title||'</h2><p>'||item.intro||'</p>'||public_body||item.extra||
      '<p><a href="https://ftcprogrammingatlas.com/node/'||origin.public_id||'">Înapoi la lecția de bază</a></p>';
    team_body := '<h2>'||item.title||'</h2><p>'||item.intro||'</p>'||team_body||item.extra||
      '<p><a href="https://ftcprogrammingatlas.com/#team-1-node-'||origin.team_node_id||'">Înapoi la lecția de bază</a></p>';

    for link in select x.*,c.public_id,c.team_node_id from workshop_parts x join workshop_children c using(key)
      where (item.key,x.key) in (('intake','sasiu'),('sasiu','intake'),('sasiu','teren'),
        ('hood','transmisii'),('lift','transmisii'),('teren','sasiu'),('cabluri','atelier'))
    loop
      public_body := public_body||'<p><a href="https://ftcprogrammingatlas.com/node/'||link.public_id||'">'||link.title||'</a></p>';
      team_body := team_body||'<p><a href="https://ftcprogrammingatlas.com/#team-1-node-'||link.team_node_id||'">'||link.title||'</a></p>';
    end loop;

    if public_body like '%{{%' or team_body like '%{{%' then raise exception 'Unresolved workshop links: %',item.title; end if;

    insert into public.atlas_document_references(project_id,node_scope,public_node_id,title,url,source_type,sort_order)
    select 'ftc-main','public',item.public_id,r.title,r.url,r.source_type,r.ordinal*10
      from workshop_sources r where r.key=item.key;
    insert into public.atlas_document_references(project_id,node_scope,team_id,team_node_id,title,url,source_type,sort_order)
    select 'ftc-main','team',1,item.team_node_id,r.title,r.url,r.source_type,r.ordinal*10
      from workshop_sources r where r.key=item.key;

    update public.atlas_nodes set content=public_body where project_id='ftc-main' and id=item.public_id;
    update public.atlas_team_nodes set content=team_body,
      source_snapshot=public.atlas_public_source_snapshot('ftc-main',item.public_id)
      where project_id='ftc-main' and team_id=1 and id=item.team_node_id;

    select n.id as public_id, t.id as team_id into strict route
      from public.atlas_nodes n
      join public.atlas_node_departments j on j.project_id=n.project_id and j.node_id=n.id and j.department_id=department
      join public.atlas_team_nodes t on t.project_id=n.project_id and t.source_public_node_id=n.id
        and t.team_id=1 and t.department_id=department
      where n.project_id='ftc-main' and n.title=item.anchor_title;
    insert into public.atlas_edges(project_id,source_id,target_id,label,control_points)
    values('ftc-main',route.public_id,item.public_id,'atelier practic','[]'::jsonb) returning id into public_row;
    insert into public.atlas_team_edges(project_id,team_id,source_id,target_id,label,control_points)
    values('ftc-main',1,route.team_id,item.team_node_id,'atelier practic','[]'::jsonb) returning id into team_row;
    insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
      values('ftc-main',1,'edge',team_row,public_row);
  end loop;

  for origin in select * from workshop_parents loop
    public_body := origin.public_intro||E'\n'||'<h3>Ateliere pentru aprofundare</h3><ul>';
    team_body := origin.team_intro||E'\n'||'<h3>Ateliere pentru aprofundare</h3><ul>';
    for link in select p.*,c.public_id,c.team_node_id from workshop_parts p join workshop_children c using(key)
      where p.parent_title=origin.title order by p.y,p.x
    loop
      public_body := public_body||'<li><a href="https://ftcprogrammingatlas.com/node/'||link.public_id||'">'||link.title||'</a></li>';
      team_body := team_body||'<li><a href="https://ftcprogrammingatlas.com/#team-1-node-'||link.team_node_id||'">'||link.title||'</a></li>';
    end loop;
    update public.atlas_nodes set content=public_body||'</ul>' where project_id='ftc-main' and id=origin.public_id;
    update public.atlas_team_nodes set content=team_body||'</ul>',
      source_snapshot=public.atlas_public_source_snapshot('ftc-main',origin.public_id)
      where project_id='ftc-main' and team_id=1 and id=origin.team_node_id;
  end loop;

  insert into public.atlas_roadmaps(project_id,title,slug,description,department_id,is_active,sort_order)
    values('ftc-main','Ateliere aplicate de mecanică și CAD','ateliere-mecanica-cad',
      'De la materiale și cabluri la glisiere, șasiu, intake, turelă și terenul BIOBUZZ.',
      department,true,30) returning id into public_path;
  insert into public.atlas_team_roadmaps(project_id,team_id,title,description,department_id,is_active,sort_order)
    values('ftc-main',1,'Ateliere aplicate de mecanică și CAD',
      'De la materiale și cabluri la glisiere, șasiu, intake, turelă și terenul BIOBUZZ.',
      department,true,30) returning id into team_path;
  insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
    values('ftc-main',1,'roadmap',team_path,public_path);

  for route in select c.*, o.pos from unnest(array[
    'atelier','cabluri','materiale','transmisii','lift','sasiu','intake','hood','teren'
  ]) with ordinality as o(key,pos) join workshop_children c using(key)
  loop
    insert into public.atlas_roadmap_steps(project_id,roadmap_id,node_id,position,is_optional)
      values('ftc-main',public_path,route.public_id,route.pos,false) returning id into public_row;
    insert into public.atlas_team_roadmap_steps(project_id,team_id,roadmap_id,node_id,position,is_optional)
      values('ftc-main',1,team_path,route.team_node_id,route.pos,false) returning id into team_row;
    insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
      values('ftc-main',1,'step',team_row,public_row);
  end loop;
end
$apply$;

commit;

"""Original Romanian PR/FR foundation and four department journal nodes."""
from pathlib import Path
import json,re,html
ROOT=Path(__file__).resolve().parents[2];DOC=ROOT/'docs/pr-fr/ro';DOC.mkdir(parents=True,exist_ok=True)
lessons=[]
def add(key,title,en,dept,body,links=()):
 h='<h2>'+title+'</h2>\n'+body.strip()
 if links:h+='<h3>Documentație și resurse</h3><ul>'+''.join('<li><a href="'+u+'">'+t+'</a></li>' for t,u in links)+'</ul>'
 lessons.append(dict(key=key,title=title,en_title=en,departments=dept,content=h))
def link(key,label):return '<a href="{{node:'+key+'}}">'+label+'</a>'
AW=('FIRST · secțiunea Awards, ediția TU06 BIOBUZZ','https://ftc-resources.firstinspires.org/ftc/game/manual-06')
GAME=('FIRST · manualul curent și actualizările','https://ftc-resources.firstinspires.org/ftc/game')
LAW=('Portal Legislativ · Legea 32/1994 privind sponsorizarea','https://legislatie.just.ro/Public/DetaliiDocumentAfis/204126')
DOOM=('Academia Română · DOOM³, reguli de scriere și pronunțare','https://doom.lingv.ro/studiu_introductiv/reguli_scriere_pronuntare')
add('pr01','PR în FTC — roluri, calendar și legătura cu departamentele','FTC PR — Roles, Calendar and Department Coordination',[5],'''
<p>PR înseamnă relația dintre munca echipei și oamenii care trebuie să o înțeleagă: elevi, părinți, parteneri, comunitate și jurați. Include comunicare, documentare, identitate vizuală și organizarea aparițiilor publice. O fotografie frumoasă are valoare când descrie corect ce s-a făcut și ajunge la publicul potrivit.</p>
<h3>Cine deține informația</h3>
<p>Programarea validează afirmațiile despre software și rezultate. CAD/mecanica validează desenul și schimbarea de mecanism. FR confirmă ce sprijin a fost primit și ce recunoaștere a fost agreată. PR transformă datele în pagini și materiale clare. În unele echipe PR coordonează și FR; aceeași persoană poate avea două roluri, dar bugetul, contractele și promisiunile trebuie urmărite separat. Coordonatorul nu devine automat reprezentantul juridic al instituției.</p>
<table><thead><tr><th>Activitate</th><th>Responsabil de conținut</th><th>Verificare înainte de publicare</th></tr></thead><tbody>
<tr><td>Test de autonomie</td><td>Programare</td><td>Condiții, număr de probe, revizie, limite</td></tr>
<tr><td>Revizie de mecanism</td><td>CAD/mecanică</td><td>Geometrie, motiv, rezultate și fotografie reală</td></tr>
<tr><td>Mulțumire pentru sprijin</td><td>FR + PR</td><td>Primire confirmată, denumire/logo, acord de utilizare</td></tr>
<tr><td>Portofoliu</td><td>Editor PR + autori de departament</td><td>Dovezi, criterii actuale, lizibilitate și date personale</td></tr>
<tr><td>Eveniment public</td><td>Responsabil de eveniment</td><td>Locație, program, acorduri, demonstrație și contact</td></tr></tbody></table>
<h3>Calendarul începe înainte de concurs</h3>
<p>La începutul sezonului se stabilesc folderele, denumirile fișierelor, identitatea vizuală și proprietarul fiecărui canal. Se construiește o machetă de portofoliu cu spații pentru dovezi încă inexistente, marcate intern ca lipsă. La fiecare ședință tehnică se păstrează o înregistrare scurtă; săptămânal, PR colectează schimbările relevante. Lunar, editorul înlocuiește afirmațiile generale cu exemple și date. Ultima săptămână dinaintea evenimentului trebuie să rămână pentru corecturi și export, nu pentru reconstruirea întregului sezon din memorie.</p>
<p>Un flux simplu de fișiere este: Originale → Selectate → În lucru → Verificate → Publicate. Păstrează filmarea originală și proiectul editabil. Pentru fiecare material final notează autorul, data, canalul, versiunea și locul dovezii. Fișierul „final_final_7” nu explică ce variantă a fost publicată; o denumire ca „2027-01-18_intake-test_reel_v03” este mai ușor de urmărit.</p>
<h3>Brief-ul care economisește discuții</h3>
<p>O cerere către PR precizează publicul, mesajul principal, data publicării, sursele disponibile, persoana care verifică și acțiunea așteptată. „Avem nevoie de un afiș” este incomplet. „Afiș pentru demonstrația din bibliotecă: elevi de gimnaziu, sâmbătă 11:00, intrare liberă, înscriere la linkul confirmat, termen joi” permite lucru concret. Dacă ora nu e confirmată, materialul rămâne în lucru.</p>
<p>Pentru accesul la conturi se folosesc permisiuni de rol și recuperare administrată de echipă, cu un adult responsabil unde este necesar. Parolele nu se pun în jurnal sau în prezentarea pentru sponsori. La predarea sezonului se transferă proiectele, licențele, sursele și responsabilitățile, nu doar imaginile exportate.</p>
<p>Traseul continuă cu {{node:pr02}}, {{node:pr03}}, {{node:pr04}} și {{node:pr05}}. Evidența activității PR are propriul {{node:jpr}}; relația cu partenerii pornește din {{node:fr01}}.</p>
''')
add('pr02','Caietul echipei și portofoliul FTC — structură, dovezi și awards','Team Notebook and FTC Portfolio — Structure, Evidence and Awards',[5,1],'''
<p>Jurnalul intern păstrează parcursul complet: încercări, date brute, greșeli, decizii și documente. Portofoliul pentru jurizare selectează dovezile esențiale într-un document limitat de regulile sezonului. Un caiet intern poate avea sute de pagini; selecția trimisă juraților trebuie să respecte cerințele actuale.</p>
<h3>Construiește structura din timp, pornind de la criterii</h3>
<p>Alege un award ca lentilă de organizare și citește criteriile lui înainte să începi designul. Transformă fiecare criteriu într-o întrebare și apoi într-o dovadă: ce decizie, ce rezultat, ce document și cine îl poate explica? Echipa își păstrează obiectivele educaționale și tehnice reale. Un premiu dorit nu justifică activități inventate sau rezultate cosmetizate. Pentru o țintă amplă precum Inspire, documentarea trebuie să acopere și contribuțiile tehnice, și dezvoltarea echipei; doar o campanie media nu acoperă tot parcursul.</p>
<table><thead><tr><th>Afirmație vagă</th><th>Dovadă mai utilă</th><th>Explicația de lângă ea</th></tr></thead><tbody>
<tr><td>„Autonomia este mai bună.”</td><td>Serie comparabilă de probe înainte/după</td><td>Condiții, revizie, câte rulări, ce s-a schimbat</td></tr>
<tr><td>„Am ajutat comunitatea.”</td><td>Activitate cu participanți și rezultat urmărit</td><td>Nevoia, rolul echipei, feedbackul și continuarea</td></tr>
<tr><td>„Mecanism inovator.”</td><td>Alternative, prototipuri și criteriu de alegere</td><td>De ce varianta selectată rezolvă problema</td></tr>
<tr><td>„Echipă sustenabilă.”</td><td>Plan de formare, resurse și predare</td><td>Cine preia rolurile și ce risc rămâne</td></tr></tbody></table>
<h3>Regula ediției trebuie separată de sugestia editorială</h3>
<p>La verificarea din 19 decembrie 2026, secțiunea Awards TU06 pentru BIOBUZZ cere o copertă și cel mult 15 pagini de conținut, A4 sau US Letter; fișierul digital trebuie să fie sub 15 MB. Coperta identifică echipa, dar conținutul ei nu este evaluat pentru criterii. Dovezile relevante trebuie să apară efectiv în document, deoarece jurații nu deschid linkuri ori videoclipuri din portofoliu. Pentru elevi se folosesc prenumele și inițiala numelui. Verifică manualul și instrucțiunile evenimentului înainte de depunere; limitele acestei ediții nu devin reguli permanente ale Atlasului.</p>
<h3>Un cuprins editorial de pornire</h3>
<p>O distribuție ilustrativă pentru 15 pagini de conținut este: 1 pagină identitate și obiective, 1 organizare și formare, 2 definirea problemei și alternative, 3 iterații mecanice, 3 programare și teste, 2 comunitate și impact, 1 resurse și continuitate, 2 sinteză de rezultate și dovezi transversale. Acesta este un exemplu de machetă, nu o distribuție cerută de FIRST. Ajustează spațiul după criterii și după dovezile reale. Nu rezerva automat același număr de pagini fiecărui departament.</p>
<p>O pagină tehnică bună răspunde în ordine: problema, alternativa comparată, decizia, proba, rezultatul și ce urmează. Folosește o fotografie adnotată sau un grafic care chiar susține concluzia. Legenda precizează unitatea și condițiile. Dacă un eșantion are cinci încercări, scrie cinci; nu îl numi demonstrație de fiabilitate generală. Cifrele din portofoliu trebuie să poată fi regăsite în jurnal.</p>
<h3>Editare, paginare și export</h3>
<p>Stabilește o grilă, stiluri de titluri, numerotare și o zonă constantă pentru legende. Verifică pagina la dimensiunea reală și pe ecran, nu doar mărită în editor. Un text microscopic pe o fotografie aglomerată pierde informația. Compară grafice cu aceleași axe când vrei să arăți o schimbare. Exportă PDF cu text selectabil unde fluxul permite și deschide fișierul final pe alt dispozitiv. Controlează ordinea paginilor, diacriticele, mărimea fișierului și lipsa paginilor goale. Dacă folosești AI sau materiale externe, aplică cerințele de creditare ale manualului și drepturile sursei.</p>
<p>Autorul tehnic confirmă faptele, editorul PR verifică exprimarea și aspectul, iar coordonatorul verifică depunerea. Semnarea unei pagini intern nu înseamnă că un rezultat neverificat devine valid. Jurnalele {{node:jprog}}, {{node:jcad}}, {{node:jpr}} și {{node:jfr}} furnizează materialul pe tot parcursul sezonului.</p>
''',[AW,GAME])
add('pr03','Comunicare clară — dicție, conversație, prezentare și interviu','Clear Communication — Diction, Conversations, Presentations and Interviews',[5,4],'''
<p>O explicație bună pornește de la ce are nevoie interlocutorul. Pentru un copil explici ce face robotul și cum îl poate observa în siguranță. Pentru un sponsor explici proiectul, nevoia concretă și pasul următor. Pentru un jurat explici decizia și dovada. Volumul mare al vocii nu înlocuiește propoziția clară.</p>
<h3>O structură care se aude și se înțelege</h3>
<p>Spune mai întâi ideea principală, apoi un exemplu și o concluzie limitată la ceea ce știi. „Am redus variația opririi schimbând metoda de localizare. În seria aceasta, testată din aceeași poziție, eroarea finală a scăzut. Avem încă de verificat comportamentul după contact cu peretele.” Interlocutorul înțelege contribuția fără o listă de acronime.</p>
<p>Stai orientat spre persoană, cu o postură comodă, și lasă pauze între idei. Într-un mediu zgomotos, apropie conversația într-o zonă permisă și mai liniștită. Vorbește pe rând. Colegul poate adăuga informația când primul a terminat, cu o tranziție: „Pot completa cu rezultatul testului?” Dacă nu ai auzit întrebarea, cere repetarea; dacă nu știi răspunsul, spune cine îl poate confirma.</p>
<h3>Pronunțare și formulare în română</h3>
<p>În scris rămâne <strong>el</strong>. În pronunțarea literară, DOOM³ indică începutul [ĭe] pentru forme precum eu, el, ei, ele, ești, este, eram. „Iel” este aici o aproximare ajutătoare pentru rostire, nu o ortografie de folosit în caiet. Regula nu se aplică tuturor cuvintelor cu e: educație, elev, ecran și echipă nu primesc automat un i inițial.</p>
<table><thead><tr><th>Formulare de evitat în prezentarea formală</th><th>Variantă clară</th></tr></thead><tbody>
<tr><td>„Gen, cumva, nush, e foarte wow.”</td><td>„Această schimbare rezolvă blocarea observată la transfer.”</td></tr>
<tr><td>„Decât trei teste.”</td><td>„Doar trei teste.” / „Nu am făcut decât trei teste.”</td></tr>
<tr><td>„Ca și coordonator...”</td><td>„În calitate de coordonator...” sau „Ca responsabil...”</td></tr>
<tr><td>„Am făcut tot.”</td><td>„Eu am lucrat la localizare; colegii au realizat integrarea mecanică.”</td></tr>
<tr><td>„Sigur câștigăm.”</td><td>„Ținta este aceasta; rezultatele actuale susțin doar următoarea concluzie...”</td></tr></tbody></table>
<p>Dicția urmărește inteligibilitatea. Nu ridiculiza accentul regional, bâlbâiala sau alte dificultăți de vorbire ale unui coleg. Poți reduce viteza, scurta propoziția și împărți prezentarea după punctele forte ale fiecăruia. Păstrează firescul: o conversație umană conține și pauze, nu doar fraze memorate.</p>
<h3>Primirea oamenilor la stand</h3>
<p>Deschidere posibilă: „Bună ziua! Suntem echipa [nume], [număr]. Vreți să vedeți ce problemă rezolvă robotul nostru?” Așteaptă răspunsul. Urmează o explicație scurtă, apoi o întrebare: „Vă interesează mai mult partea de construcție sau programarea?” Nu bloca trecerea și nu porni mecanismul lângă vizitatori fără zona și operatorul pregătite. Între conversații, colegii pot avea rol de primire, demonstrație și documentare.</p>
<h3>Răspunsul la o întrebare dificilă</h3>
<p>Clarifică mai întâi ce se cere. „Vă referiți la motivul alegerii senzorului sau la calibrare?” Separă ce ai făcut de ce ai preluat dintr-o bibliotecă. Atribuie contribuțiile colegilor. Când apare o problemă, descrie observația și schimbarea, fără să dai vina pe persoane sau alte echipe. La un interviu, cunoașterea propriei munci contează mai mult decât recitarea unei pagini.</p>
<p>Un pitch de 30 de secunde poate avea patru propoziții: cine suntem, ce facem, un rezultat verificat și ce dorim acum. Pentru FR, ultima propoziție cere un pas concret: o adresă potrivită, o întâlnire sau o discuție despre o nevoie. Scriptul de apel și răspunsurile la refuz se găsesc în {{node:fr02}}.</p>
''',[DOOM,AW])
add('pr04','Design PR — identitate, caiet, stand, tricouri și stickere','PR Design — Identity, Portfolio, Pit, Shirts and Stickers',[5],'''
<p>Identitatea vizuală ajută publicul să recunoască echipa și să citească materialele. Începe cu un sistem mic: logo principal, variantă simplă, culori, unul sau două stiluri de font și reguli de spațiere. Salvează sursa editabilă și drepturile de folosire. Un logo găsit pe internet nu devine disponibil pentru tricouri doar fiindcă poate fi descărcat.</p>
<h3>Grilă, contrast și ierarhie</h3>
<p>Alege ordinea privirii: titlu, fotografie sau desen, explicație, informația de contact. Aliniază marginile și păstrează spațiu liber între grupuri. Repetă aceeași poziție pentru titluri și legende. Folosește contrast suficient și nu transmite o stare doar prin culoare: „confirmat” sau „în lucru” trebuie să apară și în text. Un grafic cere titlu descriptiv, axele cu unități și legenda apropiată. Decorul poate susține mesajul, dar nu trebuie să concureze cu el.</p>
<table><thead><tr><th>Material</th><th>Ce trebuie să se citească</th><th>Predare către producție</th></tr></thead><tbody>
<tr><td>Portofoliu/caiet</td><td>Concluzie, dovadă, legendă și număr de pagină</td><td>PDF verificat, fonturi și imagini corecte</td></tr>
<tr><td>Stand/pit</td><td>Nume, număr de echipă și mesaj principal de la distanță</td><td>Dimensiuni și materiale conforme locației; montaj stabil</td></tr>
<tr><td>Tricou</td><td>Identitate la dimensiunea reală, pe culoarea textilei</td><td>Metodă de print, poziție, mărimi și mostră acceptată</td></tr>
<tr><td>Sticker</td><td>Logo simplificat, contur și text lizibil</td><td>Dimensiune, tăiere, margine de siguranță, adeziv</td></tr>
<tr><td>Postare</td><td>O idee principală și text lizibil pe telefon</td><td>Export separat pentru formatul canalului</td></tr></tbody></table>
<h3>Unelte cu roluri distincte</h3>
<p><strong>Lightshot</strong> capturează și adnotează ecranul; este util pentru o explicație rapidă. Înainte de captură ascunde datele de contact, parolele și documentele private. Nu încărca automat capturi de CRM sau contracte pe un serviciu public. <strong>Lightroom</strong> organizează și ajustează fotografii. <strong>Photoshop</strong> este potrivit pentru compoziție și editare raster. <strong>Illustrator</strong> sau <strong>Inkscape</strong> lucrează cu grafică vectorială. <strong>Canva</strong> poate susține machete colaborative; licența elementelor și condițiile contului trebuie verificate. Pentru paginare lungă, un instrument dedicat precum InDesign sau Scribus poate păstra stiluri și pagini coerente. Alegerea se face după livrabil și accesul echipei.</p>
<h3>Tableta grafică în fluxul de design</h3>
<p>O tabletă grafică cu stylus poate ajuta la ilustrație, măști și retuș fin în aplicația folosită. Pentru alinierea unei pagini, editarea textului sau construirea unui tabel, mouse-ul și tastatura pot fi suficiente. Înainte de achiziție, compară suprafața activă, ergonomia, compatibilitatea driverului cu dispozitivul echipei și funcțiile de presiune acceptate de aplicație. O tabletă cu ecran și una fără ecran au fluxuri diferite; o demonstrație pe echipamentul disponibil poate clarifica alegerea. Echipamentul nu înlocuiește grila, contrastul și feedbackul pe machetă.</p>
<h3>Din machetă în obiectul imprimat</h3>
<p>Pentru stand, desenează mai întâi planul: unde stă robotul, unde intră vizitatorul, unde sunt materialele și cum rămâne liber accesul. Confirmă limitele și regulile evenimentului înainte să comanzi. Un panou mare nu trebuie să ascundă membrii care explică. Fixarea, cablurile și distribuirea stickerelor se pregătesc astfel încât să nu încurce circulația.</p>
<p>Pentru tricouri și stickere, cere furnizorului cerințele exacte: format, profil de culoare, bleed, grosime minimă de linie și contur de tăiere. Nu trata o valoare de bleed sau o rezoluție drept regulă universală. Pentru o fotografie, rezoluția efectivă depinde de numărul de pixeli împărțit la dimensiunea imprimată în inch. Un logo vectorial rămâne mai ușor de scalat decât o captură mică. Păstrează o probă la dimensiunea finală și aprobarea scrisă a machetei.</p>
<p>Logo-urile partenerilor se preiau din fișierul oficial și după regulile agreate, fără deformare sau recolorare arbitrară. Confirmă cu FR ce apariții sunt asumate înainte de print. QR-ul se testează de pe mai multe telefoane și din exportul final; alături poate apărea un URL scurt lizibil. Un QR funcțional nu înlocuiește conținutul cerut în portofoliul pentru jurizare.</p>
''',[
('Lightshot · funcții','https://app.prntscr.com/en/index.html'),('Adobe · Lightroom','https://www.adobe.com/products/photoshop-lightroom.html'),('Canva · Design School','https://www.canva.com/design-school/'),('Inkscape · documentație','https://inkscape.org/learn/')])
add('pr05','Foto și video FTC — filmare, montaj, subtitrări și export','FTC Photo and Video — Capture, Editing, Captions and Export',[5],'''
<p>Un clip începe cu o idee, nu cu un efect. Pentru un mecanism nou, mesajul poate fi „am schimbat geometria pentru a reduce blocarea”. Filmează exact dovada de care ai nevoie: ansamblul, detaliul care s-a schimbat și rezultatul. Păstrează originalele și o versiune fără muzică, pentru alte utilizări ulterioare.</p>
<h3>Planul de cadre</h3>
<p>Înaintea filmării notează mesajul, publicul, locul, persoanele și ce demonstrație este permisă. O secvență scurtă poate combina cadrul general al robotului, planul apropiat al mecanismului și reacția explicată de un membru. Înregistrați separat câteva secunde de sunet ambiental și o voce clară într-un loc liniștit. Curăță obiectivul, ține telefonul stabil și evită lumina puternică din spatele persoanei. Nu filma o probă periculoasă ca să obții un cadru spectaculos.</p>
<h3>Flux de montaj reproductibil</h3>
<ol><li><strong>Import și organizare.</strong> Copiază originalele în foldere pe dată. Denumește secvențele după conținut și păstrează legătura cu jurnalul tehnic. Lucrează pe copii, cu backup.</li><li><strong>Selecție.</strong> Alege cadrele care arată ideea. Înlătură dublele și secvențele în care rezultatul nu poate fi văzut. Un test nereușit poate rămâne dacă explică onest o iterație.</li><li><strong>Montaj de bază.</strong> Pune ideea devreme, apoi dovada și contextul. Taie pauzele fără a crea o afirmație falsă. Un montaj cu încercări reușite selectate se prezintă ca selecție, nu ca dovadă că toate probele au reușit.</li><li><strong>Voce și sunet.</strong> Reglează vocea înainte de muzică. Ascultă pe difuzorul telefonului și în căști; evită distorsiunea și muzica peste explicație. Într-un interviu, sunetul inteligibil este de obicei mai util decât tranzițiile elaborate.</li><li><strong>Text și subtitrări.</strong> Corectează manual numele, termenii FTC și diacriticele. Păstrează rânduri scurte, contrast și spațiu față de comenzile platformei. Verifică varianta reală pe telefon.</li><li><strong>Culoare și export.</strong> Uniformizează expunerea între cadre fără să schimbi informația tehnică. Exportă după formatul și limitele curente ale platformei, apoi deschide fișierul rezultat integral.</li></ol>
<h3>Formate de pornire, nu promisiuni ale platformei</h3>
<p>Pentru un clip vertical, 1080 × 1920 este un punct de pornire uzual al proiectului; pentru o prezentare orizontală, 1920 × 1080. Confirmă cerințele canalului și ale ecranului folosit. Păstrează frecvența cadrelor potrivită materialului și scopului. Slow motion nu repară lipsa cadrelor capturate. Un proiect de montaj și exportul final sunt două livrabile distincte; proiectul trebuie să își poată regăsi media.</p>
<p>DaVinci Resolve are instruire oficială pentru montaj, culoare și sunet. Premiere, CapCut, Kdenlive sau editorul disponibil echipei pot servi același flux de bază, în funcție de funcții, licență și dispozitive. Începe cu tăiere, aranjare, nivel de voce și subtitrări; apoi adaugă efectele care ajută explicația. Nu cere tuturor colegilor un abonament pentru o operație realizabilă cu instrumentele existente.</p>
<h3>Drepturi și persoane filmate</h3>
<p>Folosește muzică și imagini cu drepturi potrivite utilizării. Faptul că un sunet apare într-o aplicație nu dovedește că poate fi exportat și reutilizat comercial pe orice canal. Pentru comunicarea cu sponsori verifică și regulile contului, ale bibliotecii audio și ale beneficiarului. Pentru persoane, mai ales minori și vizitatori, urmează procedura instituției privind filmarea și publicarea. Ascunde ecranele cu date personale, ecusoanele sensibile și documentele de contract.</p>
<p>Înainte de publicare, autorul tehnic validează ce susține clipul, iar editorul verifică numele, subtitrările și drepturile. În jurnal se notează proiectul editabil, fișierul final, versiunea și URL-ul public. Pentru hashtag-uri, trenduri și măsurarea rezultatului continuă în {{node:pr06}}.</p>
''',[('Blackmagic Design · cursuri și fișiere oficiale de montaj','https://www.blackmagicdesign.com/products/davinciresolve/training')])
add('pr06','Social media și outreach — hashtag-uri, trenduri, meme-uri și impact','Social Media and Outreach — Hashtags, Trends, Memes and Impact',[5],'''
<p>O postare trebuie să aibă un public și un scop: explicarea muncii, invitarea la un eveniment, recrutare sau recunoașterea sprijinului. Nu fiecare clip trebuie să vândă o colaborare. O pagină utilă poate alterna explicații, progres, oameni și momente amuzante care păstrează respectul față de echipă.</p>
<h3>Hashtag-uri relevante</h3>
<p>Construiește un grup scurt din subiect, comunitate și identitate. Un exemplu adaptabil este <code>#robotics #FTC #FIRSTTechChallenge #NumeleEchipei</code>, iar într-un context românesc relevant se poate adăuga <code>#natieprineducatie</code>. Un tag precum <code>#fyp</code> nu garantează distribuirea. Nu există un hashtag „celebru” care să repare un clip neclar. Nu sugera că o instituție a aprobat sau susținut postarea doar prin folosirea numelui său.</p>
<table><thead><tr><th>Tip de conținut</th><th>Text de deschidere</th><th>Tag-uri de adaptat</th></tr></thead><tbody>
<tr><td>Explicație tehnică</td><td>„De ce alunecă o roată mecanum în această direcție?”</td><td>Robotica, FTC, mecanismul real, echipa</td></tr>
<tr><td>Iterație</td><td>„Ce am schimbat după blocarea de ieri?”</td><td>FTC, engineering, echipa</td></tr>
<tr><td>Eveniment</td><td>Data, locul și ce poate face vizitatorul</td><td>Comunitate, localitate relevantă, eveniment</td></tr>
<tr><td>Moment amuzant</td><td>O situație de atelier recognoscibilă și explicabilă</td><td>Echipa și subiectul, fără etichete irelevante</td></tr></tbody></table>
<h3>Cum alegi un trend</h3>
<p>Verifică în aceeași săptămână ce apare în comunitatea și regiunea ta. TikTok Creative Center oferă descoperire de trenduri și hashtag-uri; acestea sunt indicii ale platformei, nu garanții de rezultat. Notează data observației și adaptează ideea la povestea reală. Un material didactic nu trebuie să păstreze pentru totdeauna numele unui sunet care a fost popular când a fost scris.</p>
<p>O formulă de meme acceptabilă este contrastul dintre plan și realitatea unui test, cu acordul colegilor: „simularea arată perfect / cablul neconectat descoperit la pornire”. Poți filma o reconstrucție și o poți marca drept scenetă. Nu transforma o persoană în țintă, nu umili echipa adversă și nu publica certuri. Evită glumele sexuale, discriminatorii, despre tragedii sau cele care ar compromite un partener ori un coleg. Dacă poanta funcționează numai prin expunerea unei greșeli personale, schimbă ideea.</p>
<h3>Calendar și verificare editorială</h3>
<p>Planifică idei după activitatea reală: un prototip, un progres documentat, o explicație scurtă, un membru care povestește o decizie, o invitație. Stabilirea a două materiale bune pe săptămână poate fi o regulă internă de pornire, ajustată la resurse; nu este o frecvență optimă universală. Păstrează loc pentru evenimente și corecturi. Responsabilul postării verifică acordurile, informația, sunetul, textul, identitatea și eventualele obligații față de parteneri.</p>
<h3>Impactul se măsoară după scop</h3>
<p>Vizualizările nu înseamnă automat oameni unici și nici înscrieri la atelier. Pentru informare urmărești, după datele disponibile, retenția și salvările. Pentru o invitație urmărești înscrieri și participare, fără să atribui toate înscrierile unei postări dacă nu ai metoda de măsură. Pentru outreach consemnezi ce a învățat publicul, cum ai observat rezultatul și dacă activitatea continuă. Nu aduna audiențe care se suprapun și apoi numi suma „persoane distincte”.</p>
<p>La comentarii răspunde factual și politicos. O întrebare tehnică se trimite colegului potrivit. O eroare publicată se corectează vizibil, proporțional cu efectul ei. Datele private nu se discută în comentarii. Rezultatele și metoda de numărare se păstrează în {{node:jpr}}; portofoliul selectează ce este relevant pentru criterii și pentru sezon.</p>
''',[('TikTok · Creative Center și descoperirea trendurilor','https://ads.tiktok.com/resources/help/article/creative-center?redirected=2'),AW])
add('fr01','Fundraising FTC — nevoi, sponsori și tipuri de colaborare','FTC Fundraising — Needs, Sponsors and Collaboration Types',[4],'''
<p>FR asigură resursele de care echipa are nevoie și păstrează o relație predictibilă cu cei care o sprijină. Începe cu nevoia, nu cu o listă de numere de telefon. Pentru fiecare cerere trebuie să poți explica obiectul, motivul, termenul, costul documentat și cine poate primi legal sprijinul.</p>
<h3>Transformă dorința într-o cerere concretă</h3>
<p>„Avem nevoie de bani pentru robot” este greu de evaluat. O cerere mai clară precizează componentele sau serviciul, legătura cu activitatea și termenul real. Pentru două plăci prelucrate, documentația include desenul cu revizie, materialul și toleranțele validate de mecanică, numărul de bucăți și persoana care poate discuta tehnic. Pentru transport, precizează traseul, perioada, persoanele și bagajele. Nu cere simultan o sumă pentru o componentă și aceeași componentă în natură fără să explici alternativele.</p>
<table><thead><tr><th>Formă de sprijin</th><th>Exemplu</th><th>Ce clarifici</th></tr></thead><tbody>
<tr><td>Financiar</td><td>Contribuție pentru activitatea educațională</td><td>Beneficiar, destinație, documente, termen și confirmarea primirii</td></tr>
<tr><td>Bunuri</td><td>Materiale, scule sau componente</td><td>Specificație, cantitate, proprietate, valoare documentată și predare</td></tr>
<tr><td>Servicii</td><td>Prelucrare, imprimare, grafică ori transport</td><td>Livrabil, responsabil, calitate, termen și forma juridică potrivită</td></tr>
<tr><td>Expertiză</td><td>Mentorat, vizită tehnică, instruire</td><td>Disponibilitate, program, acces și ce învață elevii</td></tr>
<tr><td>Spațiu sau împrumut</td><td>Atelier, sală, echipament temporar</td><td>Utilizare, răspundere, asigurare unde se cere și returnare</td></tr>
<tr><td>Grant sau finanțare competitivă</td><td>Program cu aplicație și raportare</td><td>Eligibilitate, perioadă, buget permis și obligații</td></tr></tbody></table>
<p>Acestea sunt categorii operaționale de colaborare. Nu toate se încadrează juridic în același contract de sponsorizare. Un discount, un împrumut sau un serviciu contra promovare se analizează separat. Încadrarea și documentele se confirmă cu reprezentantul instituției și contabilul înainte de promisiuni.</p>
<h3>De unde începe cercetarea</h3>
<p>Caută legătura dintre activitatea firmei și nevoie: producție pentru piese, logistică pentru transport, IT pentru mentorat, tipografie pentru materiale. Pot exista firme locale, angajatori ai comunității școlare, programe de responsabilitate socială și parteneri ai instituției. O recomandare personală poate deschide discuția, dar nu autorizează folosirea numărului privat al cuiva. Folosește canale profesionale publicate sau o introducere acceptată.</p>
<p>Pentru fiecare organizație notează sursa publică, domeniul, motivul potrivirii, canalul indicat și persoana responsabilă din echipă. Dacă firma are un formular sau calendar de aplicații, respectă-l. Faptul că o companie este mare nu înseamnă că poate răspunde rapid ori că finanțează orice activitate. Evită clasamente inventate de „șanse de sponsorizare”; o prioritate se poate justifica prin potrivire, termen și relația existentă.</p>
<h3>Ce conține prezentarea de o pagină</h3>
<p>Include identitatea echipei și instituția, explicația accesibilă a FTC, proiectul actual, o nevoie precisă, rezultate verificabile și contactul profesional. Separă istoricul de ceea ce urmează să faci. Fotografiile și cifrele trebuie să fie reale. Poți oferi recunoașterea sprijinului în limitele legale și ale acordului; nu promite vânzări, premii sau vizibilitate garantată.</p>
<p>După o discuție pozitivă se confirmă în scris ce este disponibil și cine verifică documentele. O intenție verbală rămâne intenție; un contract semnat rămâne distinct de bani intrați sau bunuri primite. Urmărirea este explicată în {{node:fr03}}, iar limitele contractuale în {{node:fr04}}.</p>
''',[LAW])
add('fr02','Apeluri și emailuri către sponsori — script, revenire și refuz','Sponsor Calls and Emails — Scripts, Follow-up and Refusals',[4,5],'''
<p>Scopul primului apel este să afli dacă există interes și care este pasul potrivit. Nu încerci să închizi un contract într-o conversație cu persoana care răspunde la centrală. Documentează înainte numele firmei, de ce ar fi potrivită, cererea și canalul de contact recomandat.</p>
<h3>Pregătirea conversației</h3>
<p>Alege un loc liniștit. Colegii opresc muzica și discuțiile; o singură persoană vorbește, iar alta poate nota fără să intervină. Nu activa difuzorul într-un grup zgomotos și nu înregistra automat apelul. Ai în față datele echipei, beneficiarul juridic confirmat, nevoia, adresa profesională și calendarul pentru o eventuală întâlnire. Dacă nu poți răspunde la partea fiscală, notezi întrebarea pentru contabil.</p>
<p>Contactează în programul profesional al organizației și în fusul ei orar. Ca regulă internă de pornire se pot alege ferestre precum 10:00–12:00 și 14:00–16:00 în zile lucrătoare, numai dacă se potrivesc firmei. Nu sunt intervale legale sau universal optime. Evită weekendurile, sărbătorile, zilele libere și orele de închidere; o invitație explicită la o anumită oră are prioritate. Un magazin deschis sâmbătă nu înseamnă că persoana responsabilă de parteneriate lucrează atunci.</p>
<h3>Scriptul de deschidere</h3>
<blockquote><p>Bună ziua! Numele meu este [prenume] și vă contactez din partea echipei de robotică [nume], [număr FTC], din cadrul [instituție]. Aveți două minute pentru a vedea dacă există o posibilitate de sprijin pentru proiectul nostru educațional?</p></blockquote>
<p>Cu numele echipei utilizatorului, segmentul poate deveni „din partea echipei InfotronX”. În documentele și șabloanele reutilizabile se păstrează câmpurile de înlocuit. Vorbește calm, spune numele complet al organizației când este necesar și așteaptă răspunsul înainte de prezentare.</p>
<blockquote><p>Construim și programăm un robot pentru FIRST Tech Challenge. În această etapă avem nevoie de [cerere concretă], până la [termen real]. V-am contactat deoarece [legătura relevantă cu activitatea firmei]. Cine gestionează astfel de solicitări și pe ce adresă putem trimite o prezentare scurtă?</p></blockquote>
<h3>Ramificații ale discuției</h3>
<table><thead><tr><th>Răspuns primit</th><th>Răspuns util al echipei</th><th>Înregistrare</th></tr></thead><tbody>
<tr><td>„Nu am timp.”</td><td>„Înțeleg. Există o zi sau un canal mai potrivit?”</td><td>Data convenită ori oprire, fără apel imediat repetat</td></tr>
<tr><td>„Trimiteți un email.”</td><td>Confirmă adresa, subiectul și eventualul termen de revenire.</td><td>Materiale trimise, versiune și următor pas</td></tr>
<tr><td>„Ce sumă doriți?”</td><td>Prezintă necesarul justificat și alternativa utilă în bunuri/servicii.</td><td>Cererea exactă, fără a transforma-o în confirmare</td></tr>
<tr><td>„Nu avem buget.”</td><td>Mulțumește; întreabă despre altă perioadă numai dacă persoana lasă deschisă discuția.</td><td>Refuz sau revenire agreată</td></tr>
<tr><td>„Nu ne mai contactați.”</td><td>„Am înțeles. Vă mulțumesc pentru timpul acordat.”</td><td>Nu mai contacta; se opresc revenirile</td></tr>
<tr><td>Nu răspunde nimeni</td><td>Nu apela repetat în aceeași sesiune.</td><td>Nu răspunde, data și o eventuală revenire rezonabilă</td></tr></tbody></table>
<p>La închidere repetă pasul concret: „Trimit astăzi prezentarea la [adresă] și, dacă este în regulă, revin marți la 11:00.” Confirmarea previne o promisiune ambiguă. Nu insulta persoana după refuz, nici cât crezi că microfonul este închis.</p>
<h3>Emailul de continuare</h3>
<p><strong>Subiect:</strong> Echipa [nume] — solicitare de sprijin pentru [nevoie].</p>
<blockquote><p>Bună ziua, [formulă potrivită]. Vă mulțumesc pentru discuția de astăzi. Suntem [echipă și instituție] și lucrăm la [proiect]. Solicitarea noastră este [obiect, cantitate/sumă, termen], pentru [utilizare]. Atașăm o prezentare scurtă și putem oferi documentele beneficiarului prin canalul potrivit. Dacă propunerea se încadrează în activitatea dumneavoastră, putem stabili o discuție de 15 minute? Vă mulțumim, [nume, rol, contact profesional].</p></blockquote>
<p>Verifică destinatarul și atașamentul înainte de trimitere. Dacă nu există răspuns, respectă întâi termenul promis; în lipsa lui poți adopta intern o revenire după câteva zile lucrătoare, fără serii automate insistente. Confirmă regulile aplicabile contactării și comunicărilor comerciale cu instituția; publicarea unei adrese nu reprezintă o permisiune generală pentru campanii în masă.</p>
''')
add('fr03','CRM pentru sponsori — Excel, statusuri și următoarea acțiune','Sponsor CRM — Excel, Statuses and Next Actions',[4],'''
<p>Un CRM de echipă este evidența relațiilor, nu o listă de firme care trebuie sunate de mai multe persoane. Fiecărei organizații i se atribuie un ID stabil și un responsabil. Istoricul se păstrează separat de starea curentă, astfel încât o revenire să poată fi înțeleasă și de alt coleg.</p>
<p><a href="https://ftcprogrammingatlas.com/downloads/pr-fr/FTC-Atlas-CRM-Sponsori-RO.xlsx">Descarcă modelul Excel pentru sponsori</a>. Conține foi pentru Sponsori, Apeluri, Obligații și Ghid, cu filtre, liste de status și semnalizarea pașilor lipsă sau scadenți. Este gol: nu conține contacte reale sau promisiuni de finanțare.</p>
<h3>Un rând pentru firmă, un rând pentru fiecare contact</h3>
<p>În Sponsori, ID-ul poate fi „SP-001”. Numele, localitatea și sursa publică permit identificarea. Contactul profesional se păstrează numai dacă este necesar, cu acces limitat echipei autorizate. Un coleg nou trebuie să vadă cine răspunde, ce s-a cerut, ce s-a confirmat, ultimul contact, următoarea acțiune și data. În Apeluri, fiecare discuție primește propriul ID și citează ID-ul firmei; astfel nu pierzi prima explicație când actualizezi statusul.</p>
<table><thead><tr><th>Status</th><th>Ce înseamnă</th><th>Ce trebuie să existe</th></tr></thead><tbody>
<tr><td>De cercetat / De sunat</td><td>Nu există încă o discuție relevantă</td><td>Sursă, motivul potrivirii și responsabil</td></tr>
<tr><td>Nu răspunde / De revenit</td><td>Contact nereușit sau discuție amânată</td><td>Istoric și revenire rezonabilă ori convenită</td></tr>
<tr><td>Materiale trimise / Discuție programată</td><td>Pasul este executat sau stabilit</td><td>Versiune trimisă, canal, dată și acțiune</td></tr>
<tr><td>Negociere / Contract în verificare</td><td>Condițiile se discută</td><td>Neclarități, decident și document în lucru</td></tr>
<tr><td>Contract semnat</td><td>Există documentul acceptat de semnatarii autorizați</td><td>Referință, termene și obligații</td></tr>
<tr><td>Sprijin primit</td><td>Banii/bunurile au fost confirmați efectiv</td><td>Dovadă de primire și evidență contabilă adecvată</td></tr>
<tr><td>Respins / Nu mai contacta / Închis</td><td>Flux oprit sau încheiat</td><td>Motiv factual și oprirea revenirilor automate</td></tr></tbody></table>
<h3>Sortarea nu trebuie să rupă istoricul</h3>
<p>Folosește filtrele tabelului și sortează întregul tabel. Nu sorta separat coloana cu numele firmelor. Notele, documentele și contactele se leagă de ID, nu de poziția rândului. Pentru o revizie, păstrează versiunea fișierului într-un spațiu controlat și verifică cine editează. Dacă folosiți Excel online sau Google Sheets, importați o copie și verificați formulele, listele și permisiunile înainte de utilizare comună.</p>
<p>Modelul oferă 200 de rânduri în fiecare registru. Pentru mai multe, extinde împreună tabelul, validările, formulele și intervalele de numărare; foaia Ghid numără firme cu ID, inclusiv cele cărora nu li s-a atribuit încă un status în totalul general. Diferența dintre total și categoriile completate poate indica statusuri lipsă. Coloana Atenție cere atât o dată, cât și o acțiune și oprește fluxul pentru refuzurile sau relațiile închise.</p>
<h3>Sume și obligații</h3>
<p>Cerut, Confirmat și Primit sunt etape diferite. În model, cele trei coloane monetare conțin exclusiv bani în RON. Bunurile și serviciile se descriu cu specificația și documentul lor; o evaluare estimată nu se adună automat la numerarul disponibil. O sponsorizare de componente nu îți plătește factura de transport. Pentru contribuții mixte separă informația în documentele asociate.</p>
<p>Obligațiile au ID, firmă, angajament, termen, responsabil, status și dovadă. „Livrat” cere și data și dovada; marcajul semnalează lipsa lor. O promisiune nouă către un sponsor intră în evidență în aceeași zi. Registrul real nu se publică în Atlas, în portofoliu sau în capturi de ecran. Se păstrează numai datele necesare, pe durata justificată de instituție, cu drepturile de acces potrivite.</p>
''',[('ANSPDCP · protecția datelor','https://www.dataprotection.ro/')])
add('fr04','Contracte și relația cu sponsorii — clauze, obligații și raportare','Sponsorship Agreements — Clauses, Commitments and Reporting',[4],'''
<p>Un contract fixează acordul dintre părți: cine se obligă, ce se transmite sau se execută, când și în ce condiții. O clauză este o prevedere a acelui acord. Pentru o echipă de elevi, numele echipei nu identifică automat o persoană juridică; stabilește beneficiarul real, reprezentantul autorizat și circuitul de verificare înainte să trimiți documente.</p>
<h3>Sponsorizare și alte colaborări</h3>
<p>În România, Legea 32/1994 reglementează sponsorizarea prin bani ori bunuri pentru activități fără scop lucrativ și cere un contract scris cu obiect, valoare, durată și drepturi/obligații. Eligibilitatea beneficiarului trebuie verificată. Recunoașterea numelui sau mărcii sponsorului și publicitatea comercială nu sunt același lucru; legea delimitează promovarea sponsorizării de reclama comercială. Un pachet de servicii publicitare contra plată poate necesita altă încadrare. Nu copia automat o ofertă comercială într-un contract de sponsorizare.</p>
<p>Acest nod oferă o fișă de discuție, nu un contract gata de semnat. Reprezentantul instituției și, după caz, juristul sau contabilul verifică forma aplicabilă. Membrii minori nu sunt desemnați automat să angajeze instituția. Nici un membru major nu capătă drept de semnătură doar prin rolul de coordonator.</p>
<table><thead><tr><th>Clauză sau informație</th><th>Întrebarea concretă</th><th>Risc de evitat</th></tr></thead><tbody>
<tr><td>Părți și reprezentare</td><td>Cine semnează, în numele cui și cu ce mandat?</td><td>Promisiune făcută de o persoană neautorizată</td></tr>
<tr><td>Obiect și destinație</td><td>Ce bani/bunuri susțin ce activitate?</td><td>Descriere ambiguă ori folosire contrară acordului</td></tr>
<tr><td>Valoare și predare</td><td>Sumă, monedă, tranșe, cantități, document de recepție?</td><td>Confundarea intenției cu primirea efectivă</td></tr>
<tr><td>Durată și termene</td><td>Când începe, ce scadențe există și când se încheie?</td><td>Obligații imposibil de executat înaintea evenimentului</td></tr>
<tr><td>Recunoaștere și logo</td><td>Ce utilizare este agreată, cu ce fișier și aprobare?</td><td>Promisiuni comerciale sau folosire neautorizată</td></tr>
<tr><td>Raportare</td><td>Cine trimite ce document și la ce dată?</td><td>Relație abandonată după încasare</td></tr>
<tr><td>Modificare/încetare</td><td>Cum se aprobă o schimbare, amânare ori oprire?</td><td>Decizie unilaterală ascunsă până la termen</td></tr>
<tr><td>Răspundere și dispute</td><td>Ce consecințe au neexecutarea și conflictul?</td><td>Penalități, garanții ori exclusivitate neînțelese</td></tr></tbody></table>
<h3>Fiscalitatea nu se promite din script</h3>
<p>O firmă poate întreba despre facilități fiscale, documente sau registre. Regimul depinde de contribuabil, beneficiar, data și legislația aplicabilă. FR strânge întrebarea și documentele; contabilul confirmă tratamentul actual. Nu promite că orice firmă poate deduce aceeași cotă, că sprijinul „nu costă nimic” sau că o informație veche despre microîntreprinderi este încă valabilă. O explicație fiscală greșită poate deteriora relația chiar dacă proiectul educațional este bun.</p>
<h3>După semnare</h3>
<p>Arhivează documentul semnat cu acces limitat și înregistrează termenele în CRM. Confirmă primirea banilor sau bunurilor prin circuitul beneficiarului. Pentru fiecare obligație există un responsabil și o dovadă: raport trimis, material aprobat, fotografie sau document de recepție, după ce cere acordul. PR primește numai informațiile necesare realizării materialelor, nu toate datele contractuale.</p>
<p>Dacă un termen nu poate fi respectat, anunță persoana responsabilă din timp, propune o soluție realistă și obține modificarea pe calea prevăzută în acord. O schimbare la telefon nu se presupune aprobată doar fiindcă interlocutorul a ascultat-o. La final se trimit mulțumirea și raportul convenit, fără presiune pentru un nou sprijin. Închiderea relației include și ce documente trebuie păstrate în arhiva instituției.</p>
''',[LAW,('ANAF · legislație și informații fiscale actuale','https://www.anaf.ro/'),('ANSPDCP · protecția datelor','https://www.dataprotection.ro/')])
add('jprog','Jurnal de programare — revizii, teste și decizii','Programming Journal — Revisions, Tests and Decisions',[2,5],'''
<p>Jurnalul de programare leagă o problemă observată de o revizie și de rezultatul unei probe. Este sursa din care un coleg poate reface raționamentul, iar PR poate construi o pagină tehnică fără să inventeze explicația. Nu înlocuiește repository-ul și nu trebuie să copieze fiecare linie de cod.</p>
<h3>Ce intră într-o înregistrare</h3>
<table><thead><tr><th>Câmp</th><th>Conținut util</th></tr></thead><tbody>
<tr><td>ID, dată și autori</td><td>O înregistrare stabilă, de exemplu SW-023, cu rolurile contributorilor</td></tr>
<tr><td>Problemă</td><td>Ce ai observat și în ce condiții apare</td></tr>
<tr><td>Revizie</td><td>Commit, versiune de bibliotecă, configurație și hardware relevant</td></tr>
<tr><td>Ipoteză și alternativă</td><td>De ce ar ajuta schimbarea și ce altă opțiune ai comparat</td></tr>
<tr><td>Metodă</td><td>Poziție de start, unități, număr de probe, sarcină și ce rămâne fix</td></tr>
<tr><td>Rezultat</td><td>Date brute, sinteză, erori și cazuri nereușite</td></tr>
<tr><td>Decizie</td><td>Păstrat, respins sau de investigat, cu motiv și responsabil</td></tr></tbody></table>
<h3>Exemplu de înregistrare, cu valori ilustrative</h3>
<p><strong>Problemă:</strong> robotul oprește lateral diferit după un viraj. <strong>Ipoteză:</strong> poziția de pornire nu este resetată consecvent. <strong>Metodă:</strong> aceeași revizie, aceeași poziție fizică și zece rulări cu procedura veche, urmate de zece cu resetarea verificată. Se notează eroarea finală în mm și grade, nu doar „a intrat/a ratat”. <strong>Rezultat:</strong> jurnalul atașează tabelul real și condițiile; înaintea probei, câmpul rămâne necompletat. <strong>Decizie:</strong> se acceptă schimbarea numai după analiza rezultatelor, nu pentru că ipoteza sună plauzibil.</p>
<p>Separă măsurarea de interpretare. „Controlul este instabil” este o interpretare; „viteza oscilează între valorile observate la sarcina X” descrie date. Păstrează unitățile, convențiile de axe, filtrarea și rata de eșantionare unde contează. Dacă o probă a fost întreruptă, rămâne în evidență cu motivul ei. Un grafic fără condiții nu dovedește o îmbunătățire.</p>
<h3>Ce predai către PR și generația următoare</h3>
<p>La finalul sesiunii trimite o sinteză de câteva propoziții, un grafic sau o captură relevantă și ID-ul înregistrării. Autorul confirmă formularea tehnică înainte de includerea în caiet. PR poate simplifica vocabularul, dar nu schimbă zece probe în „fiabil în orice condiție”. Linkurile către cod rămân în arhiva internă; portofoliul include efectiv informația necesară evaluării.</p>
<p>La predare, un coleg trebuie să poată găsi versiunea funcțională, procedura de rulare, limitările și ultima problemă nerezolvată. Nu pune chei, parole, tokenuri sau date private în capturi. Dacă o eroare publică necesită context intern sensibil, documentează tehnic efectul fără relatări personale.</p>
<p><a href="https://ftcprogrammingatlas.com/downloads/pr-fr/Jurnal-Programare-RO.md">Descarcă șablonul jurnalului de programare</a>. Structura portofoliului este în {{node:pr02}}.</p>
''')
add('jcad','Jurnal CAD și mecanică — prototipuri, cote și fabricație','CAD and Mechanics Journal — Prototypes, Dimensions and Manufacturing',[3,5],'''
<p>Jurnalul CAD/mecanică urmărește legătura dintre cerință, model, piesa fabricată și proba pe robot. O randare arată forma, dar nu demonstrează că piesa a fost produsă, că se potrivește sau că rezistă. Fiecare afirmație trebuie legată de stadiul real.</p>
<h3>Înregistrarea unei revizii</h3>
<p>Notează ID-ul mecanismului și revizia, cerința, materialul, fișierul CAD sursă, exportul, desenul și componentele din BOM. Descrie alternativa comparată și motivul selecției: masă, spațiu, timp de fabricație, mentenabilitate sau performanță măsurată. Specifică unitățile și reperele. Dacă schimbi diametrul sau poziția unei găuri, actualizează împreună modelul, desenul și fișierele trimise atelierului.</p>
<table><thead><tr><th>Stadiu</th><th>Dovadă</th><th>Ce nu poate demonstra singur</th></tr></thead><tbody>
<tr><td>Modelare</td><td>Sursă, cote, verificare geometrică</td><td>Rezistență fizică și calitatea fabricației</td></tr>
<tr><td>Fabricare</td><td>Proces, material și revizia piesei</td><td>Compatibilitate cu tot ansamblul</td></tr>
<tr><td>Inspecție</td><td>Măsurători cu metoda și instrumentul</td><td>Comportament sub toate sarcinile</td></tr>
<tr><td>Montaj</td><td>Interfețe, jocuri, prinderi și acces</td><td>Fiabilitate de durată</td></tr>
<tr><td>Probă</td><td>Condiții, rezultat, uzură și probleme</td><td>O garanție în afara condițiilor testate</td></tr></tbody></table>
<h3>Exemplu de legătură cu programarea</h3>
<p>Un intake primește o revizie care mută centrul de masă sau schimbă volumul din fața robotului. Jurnalul nu se oprește la fișierul nou: notează revizia mecanică montată, gabaritul și condiția de test. Programarea primește informația înainte să compare autonomia cu seria anterioară. Dacă rezultatele diferă, se poate verifica dacă schimbarea provine din software, geometrie, masă sau altă condiție.</p>
<p>Pentru o piesă printată păstrează orientarea, materialul, profilul de proces relevant și fișierul fabricat. Pentru o piesă prelucrată păstrează desenul și cerințele agreate cu atelierul. Fotografia trebuie să arate elementul despre care discuți, cu o legendă; o imagine a întregului robot nu explică automat modificarea unui lagăr.</p>
<h3>Din jurnal în portofoliu</h3>
<p>O pagină poate combina două alternative, o fotografie a prototipului, un rezultat și motivul reviziei. Fișierul CAD editabil, datele brute și detaliile de fabricație rămân în arhivă. Păstrează și soluțiile respinse, dacă explică o decizie importantă. Un eșec documentat și corectat poate fi mai informativ decât o succesiune de randări perfecte fără probe.</p>
<p>La sfârșitul sesiunii, marchează clar „model”, „fabricat”, „montat” sau „testat”. Când lipsește o măsurătoare, rămâne o întrebare deschisă cu responsabil. Această separare împiedică apariția în caiet a unei verificări care nu a avut loc.</p>
<p><a href="https://ftcprogrammingatlas.com/downloads/pr-fr/Jurnal-CAD-Mecanica-RO.md">Descarcă șablonul jurnalului CAD/mecanică</a>. Colaborarea editorială este descrisă în {{node:pr01}}.</p>
''')
add('jpr','Jurnal PR — materiale, evenimente și dovezi de impact','PR Journal — Content, Events and Evidence of Impact',[5],'''
<p>Jurnalul PR păstrează scopul, contribuția și rezultatul unei activități. Este util pentru postări, demonstrații, ateliere și documentarea sezonului. O listă de linkuri publicate arată volum de muncă; explicația publicului și a rezultatului arată ce a produs munca.</p>
<h3>Fișa unui material media</h3>
<p>Include ID, dată, obiectiv, public, mesaj, autor, sursa foto/video, drepturi, verificatorul tehnic, versiune și canal. După publicare adaugă URL-ul și data la care ai citit statisticile. Nu compara statisticile unui clip după o zi cu ale altuia după două luni fără să explici diferența. Păstrează proiectul editabil și exportul efectiv publicat.</p>
<h3>Fișa unui eveniment</h3>
<table><thead><tr><th>Secțiune</th><th>Întrebări utile</th></tr></thead><tbody>
<tr><td>Nevoie și public</td><td>De ce există activitatea și cui i se adresează?</td></tr>
<tr><td>Contribuție</td><td>Ce a organizat echipa și ce a făcut partenerul?</td></tr>
<tr><td>Participare</td><td>Ce ai numărat, prin ce metodă și cu ce suprapuneri?</td></tr>
<tr><td>Rezultat</td><td>Ce a înțeles sau a realizat publicul?</td></tr>
<tr><td>Dovadă</td><td>Materiale, feedback, fotografie permisă sau rezultat agregat</td></tr>
<tr><td>Continuare</td><td>Ce relație, activitate sau schimbare urmează?</td></tr></tbody></table>
<p>Exemplu: un atelier are înscrieri, prezențe și feedback. Acestea sunt măsuri diferite. Dacă aceeași persoană participă de trei ori, poți raporta trei participări și, dacă ai o metodă adecvată, o persoană distinctă. Nu inventa un număr de „oameni impactați” pornind de la vizualizări. Pentru rezultate educaționale descrie observația concretă, cum ar fi realizarea unei sarcini sau răspunsul la o întrebare, fără evaluări personale publice.</p>
<h3>Corecturi și acorduri</h3>
<p>Păstrează cine a aprobat faptele și ce limită de publicare există. Acordurile ori datele personale se arhivează în spațiul controlat al instituției, nu în jurnalul public. O corectură notează ce s-a schimbat și unde; nu rescrie istoricul intern ca să pară că informația a fost mereu corectă.</p>
<p>Într-o echipă în care PR coordonează FR, o mulțumire pentru sponsor apare în jurnalul PR ca material și în evidența FR ca obligație îndeplinită. Folosește ID-uri și referințe reciproce, fără să dublezi sume sau audiențe. PR cere din timp materialul departamentelor, iar fiecare autor validează contribuția lui înainte de publicare.</p>
<p><a href="https://ftcprogrammingatlas.com/downloads/pr-fr/Jurnal-PR-RO.md">Descarcă șablonul jurnalului PR</a>. Indicatorii și ideile editoriale sunt în {{node:pr06}}.</p>
''',[AW])
add('jfr','Jurnal FR — discuții, decizii și predarea relațiilor','Fundraising Journal — Conversations, Decisions and Relationship Handover',[4,5],'''
<p>Jurnalul FR explică deciziile din spatele registrului de sponsori. CRM-ul arată cu cine se vorbește și ce urmează; jurnalul păstrează contextul unei cereri, alegerea formei de sprijin și ce s-a învățat din discuții. Documentele contractuale și contabile rămân în arhiva beneficiarului.</p>
<h3>Înregistrarea unei discuții</h3>
<p>Notează data, ID-ul firmei, canalul, participanții cu rol profesional, cererea prezentată, răspunsul factual, documentele trimise și următorul pas agreat. „Nu au buget în perioada aceasta” este util; o apreciere jignitoare despre persoană nu este. Dacă nu ai vorbit cu decidentul, notează asta. O presupunere despre interesul firmei nu trebuie înregistrată ca ofertă confirmată.</p>
<table><thead><tr><th>Eveniment</th><th>Dovadă și acțiune</th></tr></thead><tbody>
<tr><td>Introducere</td><td>Sursa profesională și acordul pentru continuare, unde este cazul</td></tr>
<tr><td>Cerere trimisă</td><td>Versiune, destinatar și nevoie exactă</td></tr>
<tr><td>Condiții discutate</td><td>Ce este confirmat și ce a rămas întrebare</td></tr>
<tr><td>Document verificat</td><td>Cine a verificat și ce versiune se poate semna</td></tr>
<tr><td>Sprijin primit</td><td>Referință de primire, utilizare și obligații</td></tr>
<tr><td>Închidere/predare</td><td>Raport, mulțumire, documente și relația viitoare permisă</td></tr></tbody></table>
<h3>Analiza unui refuz și a unei reușite</h3>
<p>Separă factorii observați de explicațiile presupuse. Poți ști că solicitarea a ajuns după termenul programului; nu poți afirma fără dovadă că firma a refuzat din cauza unui membru. O analiză utilă schimbă ceva concret: cerere mai clară, perioadă potrivită, document corect sau responsabil unic. Un refuz final închide fluxul, nu devine o sarcină de a insista mai mult.</p>
<p>La o colaborare reușită, notează și resursele consumate de echipă, termenele, obligațiile și rezultatul sprijinului. Dacă ai primit material pentru un mecanism, leagă relația de documentul de recepție și de revizia mecanică relevantă. Nu calcula „bani disponibili” din valoarea estimată a pieselor primite.</p>
<h3>Predarea către alt coleg</h3>
<p>Predarea include starea actuală, persoana responsabilă, pasul următor, termenele și locul documentelor. Înainte de transfer verifică cine are drept de acces. O relație cu un sponsor nu trebuie să depindă de contul personal al unui singur elev. Un raport public poate agrega rezultate, fără telefoane, adrese private, clauze confidențiale ori informații comerciale sensibile.</p>
<p>Jurnalul se completează în apropierea discuției, când informația este proaspătă. Consemnarea durează cât să poată continua altcineva relația; nu este necesară transcrierea fiecărui cuvânt. Dacă un punct contractual nu este clar, marchează întrebarea și cine o verifică, apoi evită promisiunea până la răspuns.</p>
<p><a href="https://ftcprogrammingatlas.com/downloads/pr-fr/Jurnal-FR-RO.md">Descarcă șablonul jurnalului FR</a>. Registrul operațional se găsește în {{node:fr03}}, iar noțiunile contractuale în {{node:fr04}}.</p>
''')
# Replace readable cross-links after generated IDs have been assigned by the migration.
for l in lessons:
 def label(m):
  key=m.group(1);return '<a href="{{node:'+key+'}}">'+next(x['title'] for x in lessons if x['key']==key)+'</a>'
 # Existing placeholders in text become readable links; placeholders already inside href remain untouched.
 l['content']=re.sub(r'(?<!href=")\{\{node:([a-z0-9]+)\}\}',label,l['content'])
 (DOC/(l['key']+'.html')).write_text(l['content']+'\n')
(ROOT/'docs/pr-fr/curriculum-ro.json').write_text(json.dumps(lessons,ensure_ascii=False,indent=2)+'\n')
print('Lessons:',len(lessons),'words:',sum(len(re.sub('<[^>]+>',' ',l['content']).split()) for l in lessons))

# Extinderea FTC Programming Atlas

## Conținutul verificat la început

Inventarul public conținea 132 de noduri, 133 de relații, 439 de exemple și 388 de referințe. Spațiul InfotronX avea 132 de noduri. Am inventariat ordinea pașilor pentru cele 26 de Roadmap-uri publice și am verificat perechile folosite de migrare. Analiza editorială a folosit titlurile, secțiunile, fragmentele de cod și sursele publice. Pentru lecțiile extinse am consultat și conținutul efectiv. Cele 16 lecții fără referințe în tabelul dedicat includ lecții care aveau deja unele surse în text. Lipsa din tabel nu dovedește lipsa unei surse.

Nodurile existente despre PID, motoare, autonomie, Kalman scalar, caracterizare, diagnostic și viziune au rămas puncte de intrare. Am adăugat noduri pentru subiectele care aveau o explicație scurtă în lecția-părinte sau care nu aveau o lecție proprie. Nicio comasare nu cerea ștergerea unui identificator în această livrare.

## Noduri noi

| Ramură | Lecții |
| --- | --- |
| Fizică | Electricitate pentru FTC, motor DC cu perii, inductanță și Back EMF |
| Modelare | Modelul motorului DC în spațiul stărilor și funcția sa de transfer |
| Matematică | Funcții de mai multe variabile, transformări liniare, ecuații diferențiale, integrale de contur |
| Control | Limitarea integralei, integrarea condiționată, back-calculation, FTCLib PIDFController 2.1.1 |
| Filtrare | EMA în timp fizic și filtrul trece-jos de ordinul întâi |
| Estimare | Kalman matricial cu unghi și viteză unghiulară, inclusiv forma Joseph |
| Viziune | Urmărirea unui AprilTag cu un suport panoramic, timestamp și cadre întârziate sau pierdute |
| Control avansat | Stabilitate Lyapunov scalară |

Nodul PID robust rămâne punctul comun de comparație pentru cele trei lecții anti-windup. Legătura directă către Pole Placement rămâne în hartă. Lecțiile de viziune folosesc studiul unui suport de cameră pe stand, cu AprilTag fix și prioritate pentru limitele mecanice.

Au fost aprofundate explicațiile despre semantica <code>setPower()</code> în funcție de RunMode, coeficienții din Hub, alegerea senzorului de tensiune, conversia din milivolți și invalidarea cache-ului bulk. Bibliotecile sunt legate în ambele direcții de lecțiile relevante. Două referințe editoriale la o echipă au fost înlocuite în exemplele publice și în copiile lor publicate.

## Biblioteci, cod și hartă

- Biblioteca de formule cuprinde 28 de formule LaTeX copiabile, cu sens, notație, unități, ipoteze, deducere și exemple.
- Biblioteca de laboratoare cuprinde 22 de simulatoare construite pentru această extindere și include simulatorul existent de autonomie. Rezultatele se calculează în browser. Laboratoarele noi au parametri, modele, grafice, limite, exerciții și export CSV al punctelor simulate.
- Patru exemple Java noi sunt publicate în biblioteca de cod. Acoperă EMA dinamic și cele trei metode anti-windup. Sunt clase pentru integrarea într-o buclă existentă.
- O relație locală pentru fiecare nod nou. Harta publică și copia de echipă primesc aceleași poziții și puncte de control. Migrarea verifică spațiul liber pe ambele hărți înainte de inserare.
- Au fost integrate lecțiile în capitolele Hardware, Control loops, Vision, State Estimation, Advanced Control și în parcursurile existente de control și de programare. Parcursul nou de matematică are opt lecții. Actualizarea poziției pașilor păstrează rândurile și identificatorii existenți, inclusiv identificatorii pe care se bazează progresul.

## Acoperirea masterpromptului

| Secțiuni | Implementat, preexistent sau în lucru ulterior |
| --- | --- |
| 0–2 · Obiectiv, audit, pedagogie | Inventar global, verificări editoriale, progresie în lecțiile noi și exemple numerice. Auditul aprofundat al corectitudinii fiecărui exemplu istoric rămâne deschis. |
| 3 · Fizică | Electricitate, Kirchhoff, model baterie, câmp, comutație, semnale A/B, RL, Back EMF și model DC. Flywheel și encodere reutilizate. Lipsesc lecțiile dedicate fiecărui concept de mecanică și o animație a geometriei motorului. |
| 4 · SDK și embedded | Clarificări noi pentru RunMode, citiri ADC, tensiune și cache. Resursele existente acoperă motor, hardware și Lynx. Mai rămân traseul complet Lynx pe clase, validarea sursei SDK 12 pentru fiecare comportament, schema punții H și lecții separate pentru moduri și jitter. |
| 5–6 · Control, feedforward | PID, feedforward și pole placement reutilizate. Audit FTCLib 2.1.1, simulatoare PID, D și compensarea tensiunii. Lipsesc parcursurile separate P/I/D, versiunile exacte pentru toate exemplele hardware, caracterizarea individuală kG/kA și validarea pe hardware a arhitecturilor. |
| 7–8 · Filtre, protecții | Trece-jos, EMA în timp fizic, simulator SMA/EMA/mediană, lecții Kalman scalar și matricial. Cele trei metode anti-windup au lecții și cod Java. Derivative Kick și D filtrat au simulator. Mai rămân Butterworth, notch, Savitzky–Golay, o lecție dedicată aliasingului și o implementare FTC completă pentru D filtrat. |
| 9 · Control discret și hibrid | Simulatoare pentru histerezis cu stare și rampă versus limitator. Lecții existente despre Bang-Bang, FSM, ready și motion profiling. Mai rămân deadband, debounce bazat pe timp și cazuri hibride izolate de arming/dip. |
| 10 · Modelare | Model DC, A/B/C/D/E, funcție de transfer, rădăcini și simulator analitic de ordinul doi. Least Squares reapare în fișa de formule. Mai rămân metodele numerice, RLS, analiza în frecvență și verificarea modelelor cu loguri măsurate. |
| 11 · Kalman | P/Q/R, predicție și corecție matricială, calcul numeric, tipuri de timestamp, cadre repetate și corelații. Două simulatoare pentru un model scalar și un model cu unghi și viteză, observații întârziate și pierdere de cadre. Mai rămân laboratorul de fuziune cu senzori multipli, Luenberger, UKF, fundamentele statistice dedicate și validarea pe Pinpoint/IMU/Limelight. |
| 12–13 · Modern, robust și research | Simulatoare LQR scalar, MPC discret prin enumerare și Lyapunov. Lecțiile State Space, LQR și MPC existente se păstrează. Mai rămân Riccati aprofundat, LQI, LQG, QP, terminal cost, exemplele mecanismelor, adaptiv, SMC, DOB, ADRC, H₂/H∞, variantele MPC și orizonturile de cercetare din 13.8. |
| 14 · Matematică | Gradient, Jacobian, Hessian, determinant, valori proprii, EDO, integrală de contur și legături spre curbele de autonomie. Mai rămân algebra liniară completă, integralele multivariate, analiza vectorială, reziduuri, Laplace/Bromwich/Nyquist, analiza funcțională, EDP și geometria diferențială a suprafețelor și varietăților. |
| 15 · Shooter | Sunt reutilizate lecțiile despre mecanisme independente, caracterizare, inerție, recovery, READY și transfer. Nu au fost livrate toate implementările ShooterOnly, ax comun, tuning modular, code review complet, Axon și Gamepad. |
| 16–17 · Biblioteci | Ambele interfețe sunt integrate. Acoperirea este de 28 de formule și 23 de laboratoare în catalog. Laboratoarele pentru DOB, ADRC, SMC, H∞ și celelalte teme încă deschise nu apar sub formă de intrări goale. |
| 18–19 · Cod și experimente | Patru exemple Java verificate local, afișate cu mecanismul de cod existent. Graficele noi permit exportul datelor simulate. Lipsesc măsurători reale și compararea experimentală controlată a variantelor de shooter. |
| 20 · Hartă și Roadmap | Noduri în clusterele existente, pași opționali integrați și un parcurs matematic separat. Rework-ul de navigare este consemnat la Future Ideas. |
| 21–24 · Surse, frontend și verificări | Surse primare pentru subiectele adăugate, verificare strictă KaTeX, teste pentru modele și build mobil. Exemplele nu sunt prezentate ca testate pe robot. Acoperirea completă a masterpromptului rămâne deschisă. |

## Verificări executate

- Suita proiectului a trecut cu 53 de teste. A trecut și verificarea de release, inclusiv generarea bundle-ului mobil.
- Au trecut 997 de expresii prin KaTeX strict, din lecții și exemple publice validate, formulele bibliotecii, modelele simulatoarelor și lecțiile noi.
- Cele patru clase Java au fost compilate și verificate local pe exemple numerice.
- Tranzacția de probă și publicarea au confirmat perechile de noduri în Global și InfotronX. Verificarea geometrică a eșantionat curbele muchiilor noi între coordonatele folosite de Hartă.
- În browser, sliderul a schimbat efectiv curba estimării Kalman. Căutarea formulelor, randarea determinantului și copierea sursei LaTeX au funcționat. Am inspectat vizual clusterele Kalman și anti-windup în harta publică.
- Un overflow de un pixel producea bare de scroll la unele formule în rând. Barele sunt ascunse pentru formulele în rând, care rămân derulabile. Formulele afișate ca bloc au în continuare o bară când depășesc lățimea.

## Surse tehnice și versiuni

- [FTCLib 2.1.1, sursa regulatorului PIDF](https://github.com/FTCLib/FTCLib/blob/98e921bf9eac506c2bbe80a0cddf51ae33f1cbb6/core/src/main/java/com/arcrobotics/ftclib/controller/PIDFController.java)
- [OpenRC-Turbo 63035e7, model public de referință pentru Lynx](https://github.com/OpenFTC/OpenRC-Turbo/tree/63035e7b37b2b27e9516538a7f35649fb6105f34/Hardware/src/main/java/com/qualcomm/hardware/lynx)
- [FIRST, schimbarea coeficienților PIDF](https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/pidf_coefficients/pidf-coefficients.html)
- [Limelight 3A, FTC Java](https://docs.limelightvision.io/docs/docs-limelight/apis/ftc-programming)
- [WPILib, observatoare și filtre Kalman](https://docs.wpilib.org/en/stable/docs/software/advanced-controls/state-space/state-space-observers.html)
- [University of Michigan, modelul de viteză al motorului DC](https://ctms.engin.umich.edu/CTMS/?example=MotorSpeed&section=SystemModeling)
- [MIT Underactuated Robotics, stabilitate Lyapunov](https://underactuated.mit.edu/lyapunov.html)
- [PedroPathing, Pedro 3](https://pedropathing.com/docs/pathing/pedro3)
- [Road Runner 1.0, tuning](https://rr.brott.dev/docs/v1-0/tuning/)

## Future Ideas

Rework Roadmap cu șapte intrări pentru Voluntar începător, Programator FTC, Control Engineer, Autonomy Engineer, Mathematical Foundations, Advanced Control și Research. Fiecare afișează prerechizitele, separă lecțiile de bază de extensii și păstrează progresul deja înregistrat. Această extindere păstrează navigarea actuală și adaugă direct pașii noi în parcursurile existente.


### Future Ideas — Mathematics, Computer Vision & Engineering Research (25 decembrie 2026)

**Stare: BACKLOG aprobat pentru planificare, nu implementare.** Direcția se aplică întregii documentații FTC Programming Atlas, Global și Team Atlas, RO/EN. Nu creează acum noduri, nu modifică baza de date, navigarea sau lecțiile publicate. Finalizarea parității lingvistice curente rămâne distinctă de noul master audit editorial, matematic și didactic.

#### 1. Filosofia inginerească și primul nod Programming

> „Dacă matematica cedează, intervine fizica. Dacă fizica cedează, intervine informatica. Dacă toate trei cedează, intervin cercetarea, experimentarea și inovația. Apoi repetăm ciclul.”

> “When mathematics falls short, physics steps in. When physics falls short, computer science steps in. When all three fall short, research, experimentation and innovation take over. Then we repeat the cycle.”

Legile matematice și fizice nu cedează literal: modelele, ipotezele, aproximările, măsurătorile și implementările noastre pot deveni insuficiente. Informatica nu înlocuiește fizica; permite simularea, estimarea, controlul, automatizarea și testarea ipotezelor. Robotul FTC este un laborator de cercetare accesibil în care se întâlnesc liceul, studiile universitare și extensiile avansate.

La viitorul audit introductiv, transformă **primul nod al parcursului Programming — Introducere în programarea FTC (Global 999032; verifică perechea Team și ordinea live înainte de editare)** într-o poartă de intrare pentru această filosofie: sloganul, sensul exact, o diagramă a ciclului și un exemplu FTC complet. Preferă rework-ul nodului canonic existent, cu ID-ul, URL-ul, progresul și legăturile păstrate. Adaugă un nod separat numai dacă inventarul și arhitectura demonstrează necesitatea lui. Integrează filosofia natural în celelalte departamente, fără a repeta sloganul mecanic în fiecare lecție.

Ciclul: model matematic → sistem fizic → implementare software → măsurători → analiza erorilor → cercetare → inovație → model îmbunătățit → repetare.

#### 2. Mathematics behind computer vision

Inventariază și consolidează lecțiile existente despre OpenCV, culori, AprilTag, Limelight, camera pose, fuziunea viziunii și localizare. Subiecte candidate, nu listă de noduri noi obligatorii:

- Imaginea ca funcție discretă, matrice și tensor; coordonate pixel, canale RGB/HSV și reprezentări multidimensionale.
- Convoluție și corelație, kernels, filtrare, condiții de margine, derivate discrete, gradient, operator Laplace, muchii și zgomot.
- Transformarea Fourier, domeniul frecvenței și teorema convoluției; FFT numai acolo unde algoritmul sau exemplul o justifică.
- Modelul camerei pinhole, proiecție, parametri intrinseci/extrinseci, distorsiune, calibrare și eroare de reproiecție.
- Coordonate omogene, geometrie proiectivă, omografii și corecții de perspectivă.
- AprilTag clasic: detecție, contururi/patrulatere, eșantionare de biți, codare binară, distanță Hamming, identificare și estimare de poziție; distinge implementările și versiunile.
- Pose estimation, PnP, optimizare numerică, matrici de rotație, quaternioni și grupurile SO(3), SE(2), SE(3), cu convenții de cadre și orientări documentate.
- CNN, feature maps, operații tensoriale și detecție modernă de obiecte: extensie explicit separată de AprilTag clasic. Nu presupune că orice algoritm de cameră folosește Fourier sau rețele neurale.

#### 3. Mathematical modeling of FTC robots

Conectează algebra liniară (valori proprii, diagonalizare, transformări), analiza multivariabilă (Jacobian și Hessian), ecuațiile diferențiale și sistemele dinamice, integrarea numerică și erorile de aproximare, probabilitățile și covarianța, estimarea stării, optimizarea/least squares, identificarea sistemelor, curbele Bézier și curbura, PIDF, stabilitatea și convergența cu drivetrain, shooter, intake, odometrie, localizare, viziune și autonomie.

Spații metrice, puncte fixe și analiză funcțională sunt extensii conceptuale opționale numai dacă legătura este demonstrabilă și utilă (de exemplu convergența unei iterații sub ipoteze explicite). Nu introduce vocabular avansat pentru prestigiu și nu confunda un model discret cu unul continuu.

#### 4. Engineering research & experimental methodology

Explică formularea/validarea ipotezelor, eroarea de model și de măsurare, incertitudinea, zgomotul, perturbațiile, separarea cauzelor mecanice/electrice/software, estimarea parametrilor, experimente controlate, replicabilitatea, statistica, ablațiile și metricile. Un experiment nereușit poate furniza dovezi utile; distinge îmbunătățirea inginerească, cercetarea și descoperirea realmente originală. Nu prezenta rezultate sintetice sau simulate drept măsurători reale.

Studii de caz: recuperarea shooterului sub sarcină, compensarea tensiunii, compresia variabilă, odometria cu drift, AprilTag cu localizare inconsistentă. Pentru fiecare: ipoteză → model → predicție → măsurare → reziduuri/incertitudine → explicații concurente → îmbunătățire. Acestea sunt exemple teoretice explicate, nu probleme date elevului.

#### 5. Master rework transversal RO/EN: rigoare, notație și progresie

**Standard curricular: curs riguros de teorie, de la zero către concepte universitare.** Nu transforma lecțiile în fișe de exerciții, quiz-uri sau checklist-uri de implementare. Exemplele numerice complet rezolvate, demonstrațiile, derivările, figurile, codul explicativ și studiile de caz rămân mijloace de predare. Bibliotecile/laboratoarele distincte rămân resurse separate și opționale; nu șterge datele sau progresul existent.

Pentru fiecare lecție, în ambele limbi:

1. Începe cu intuiția, fenomenul real și prerechizitele. Definițiile elementare preced formula; explicația pentru liceu preced extensia universitară. Fă legături către lecțiile canonice pentru prerechizite, fără reintroduceri lungi și redundante.
2. Introdu fiecare simbol la prima utilizare: semnificație, obiect matematic (scalar, vector, matrice, funcție, tensor etc.), domeniu/codomeniu sau dimensiuni unde este cazul, unități fizice, convenția indicilor, semnelor, axelor, cadrului de referință și timpului. Definește operatorii, notarea derivatei/integralei, constantele și parametrii. Nu presupune că cititorul știe simbolul deoarece l-a întâlnit cândva.
3. Dedu formulele treptat, motivează fiecare transformare și enunță ipotezele care permit aplicarea. Separă identități, definiții, aproximații, relații empirice și rezultate teoretice. Verifică unitățile, limitele, semnele, dimensiunile matricelor, cazurile degenerat/singular și stabilitatea numerică, după relevanță.
4. Adaugă o interpretare fizică/geometrică, diagrame și exemple numerice rezolvate, cu valori și unități explicite. Explică ce reprezintă rezultatul pe robot și ce nu poate demonstra; separă convențiile matematice de contractul concret al API-ului.
5. De exemplu, o integrală curbilinie nu apare direct ca formulă: pornește de la curbă parametrizată, interval, orientare, derivată și lungime de arc; explică ds, d r și dz după tipul integralei; deosebește integrala scalară față de lungimea de arc, integrala câmpului vectorial și integrala complexă de contur. Abia apoi prezintă un exemplu integral rezolvat și justifică legătura FTC, dacă există. Nu amesteca aceste obiecte.
6. Verifică integral ambele versiuni: aceleași concepte, derivări, exemple și valori, limitări, surse și referințe. Traducere semantică naturală, nu rezumat sau modificarea unilaterală a teoriei. Notația tehnică, unitățile, convențiile și semnificația trebuie să fie coerente între RO/EN; păstrează EN implicit Global și RO implicit InfotronX.

#### 6. Audit înainte de implementare și criterii de acceptare

- Înainte de orice extindere, inventariază toate documentele și nodurile live, plus roadmap-uri, relații, bibliotecile de formule/laboratoare, resursele și sursele. Construiește o matrice concept → lecție canonică → prerechizite → lacune → duplicări → verificări RO/EN. Nu presupune că un subiect lipsește doar pentru că nu are titlu propriu.
- Propunere de loturi de audit: (A) inventar/filosofie și introducere; (B) notații matematice și fizice, prerechizite și rigoare; (C) camere și computer vision; (D) modelarea robotului și control; (E) cercetare și metodologie; (F) regresie transversală și paritate finală. Ordinea concretă se fixează după inventar; fiecare etapă se împarte în loturi mici verificabile.
- Pentru fiecare nod, verifică explicit corectitudinea conceptuală, deducerile, calculele, unitățile și semnele, terminologia, sursele primare/academice și coerența grafului. Testează toate formulele prin KaTeX strict, randarea RO/EN desktop și mobil, integritatea linkurilor/embeds și păstrarea contextului Team. Păstrează dovezile în tracker; raportează separat testele offline, browser și hardware. Nu declara auditul final numai pe baza lungimii textului sau absenței diacriticelor RO în EN.
- Reutilizează/importă doar conținut adecvat în Team Atlas; nu suprascrie personalizări legitime. Păstrează arhitectura, datele, ID-urile, permisiunile și progresul. Documentația educațională rămâne distinctă de tracker, taskuri tehnice și checklists interne.
- Obiectiv final: studenții să înțeleagă, modeleze, investigheze și îmbunătățească principiile științifice din spatele robotului, nu doar să copieze cod sau formule.


#### 7. Single source of truth pentru concepte: rememorare contextuală și deep links

- Fiecare concept are o explicație canonică, identificată în registrul conceptelor prin nod și secțiune. Nu copia definiții, demonstrații și capitole întregi în lecții succesive; apariția unui concept într-un context nou adaugă numai explicația nouă.
- La reutilizare, include un reminder scurt, natural și contextual, de exemplu „Mai ții minte [derivata ca rată de variație](...) din lecția de analiză? Aici o aproximăm din doi pixeli vecini.” Nu pune hyperlink-uri fictive sau placeholder în lecțiile publicate. Textul trebuie să indice conceptul, nu „click aici”. Reamintește local simbolurile și convențiile indispensabile pentru a putea urmări lecția fără a naviga compulsiv; recapitularea nu este o a doua lecție.
- Dacă este util, hyperlink-ul deschide nodul canonic **direct la secțiunea relevantă**, nu doar la începutul lecției. Inventariază suportul real al rendererului și routingului Global/Team înainte de implementare. Folosește identificatori de secțiune semantici, stabili și unici, comuni celor două limbi, independenți de titlul tradus; păstrează aliasuri/compatibilitate la redenumire. Nu presupune că un fragment URL va funcționa în routerul actual fără test.
- Respectă limba și contextul de navigare, inclusiv echipa: legătura Team indică secțiunea echivalentă în Team, când există și este autorizată; fallback Global explicit când nu există echivalent. EN/RO nu trebuie să schimbe destinația semantică, să forțeze o altă limbă sau să acceseze date private.
- În audit, verifică destinația, existența anchor-ului, derularea după încărcarea asincronă, navigarea back/forward, accesibilitatea tastaturii și afișarea desktop/mobil, din ambele limbi și spații. Păstrează linkurile existente funcționale; nu altera conținutul doar pentru a reduce numărul de cuvinte. Testează că referințele nu creează dependențe circulare imposibile pentru începători.
- Această regulă se aplică transversal matematicii, fizicii, programării, mecanicii/CAD și restului documentației, nu doar lecțiilor noi. Implementarea suportului pentru deep links și refactorizarea explicațiilor sunt backlog, nu modificări în lotul de paritate lingvistică actual.


#### 8. Advanced SEO, discoverability, global English identity and private Team isolation (25 decembrie 2026)

**Stare: Future Ideas — audit și rework viitor, nu implementare în lotul de paritate curent.** README-ul curent declară deja SEO metadata, canonical URLs, Open Graph, robots.txt, sitemap XML dinamic, URL-uri publice pentru noduri, Netlify Edge Functions (node-seo.js, sitemap.js, i18n-shell.js) și Google Search Console. Acestea sunt un punct de pornire, nu dovada că toate paginile sunt indexate sau că implementarea este completă. Cristi observă că în Google apar momentan numai câteva noduri. Nu duplica infrastructura: verifică mai întâi ce există și ce funcționează live.

- **Inventar de indexabilitate Global:** inventariază toate nodurile publicate, categoriile/departamentele publice (Programming, CAD & Mechanics, PR, Fundraising, Universal și cele adăugate ulterior), roadmap-urile și resursele publice utile. Compară cu URL-urile canonice, sitemap-ul live, răspunsurile HTTP, conținutul HTML inițial, linkurile interne și rapoartele Search Console disponibile. Pentru fiecare pagină păstrează status distinct: eligibilă, descoperită, accesată, indexată, exclusă și motivul, unde datele permit. Sitemap-ul și solicitarea indexării nu garantează includerea ori poziția în Google.
- **Pagini publice individuale și descoperire reală:** fiecare lecție Global publicată trebuie să aibă adresă stabilă, accesibilă fără autentificare, cu titlu/H1 unic, descriere specifică, conținut educațional real disponibil crawlerelor și legături HTML directe către prerechizite, secțiuni canonice și departamentul din care face parte. Auditează SSR/prerandarea/edge HTML existente, răspunsul fără JavaScript, 200/404/redirecturi corecte, canonical, duplicate și URL-uri istorice. Nu servi un shell gol, fake 200, conținut diferit înșelător crawlerelor sau pagini doorway. Hub-uri editoriale pe departamente, breadcrumbs, topic clusters și roadmap-uri crawlable conectează conținutul, fără pagini artificiale sau duplicări.
- **EN-first global, RO păstrat:** la viitorul rework de branding, sloganul, descrierile homepage, metadatele, denumirile, navigarea publică, OG și preview-urile sociale implicite sunt în engleză universală, accesibilă comunității FTC internaționale. Sloganul central este versiunea engleză a Engineering Cycle, cu versiune RO semantic echivalentă. Nu transforma Global într-o copie personalizată a InfotronX și nu elimina RO. Păstrează preferințele lingvistice per spațiu și RO implicit pentru InfotronX. Dacă versiunile lingvistice devin URL-uri indexabile distincte, aplică canonical self-referencing/hreflang reciproc valid (inclusiv x-default unde este adecvat) și lang corect; dacă nu, definește o singură strategie canonică coerentă, fără semnale contradictorii sau redirecturi forțate.
- **SEO tehnic și conținut:** generează sitemap-uri numai din surse publice autorizate, cu URL-uri canonice valide și lastmod bazat pe modificări reale; folosește sitemap index/segmentare doar dacă inventarul sau monitorizarea o justifică. Auditează robots.txt, index directives, redirecturi, OG, imagini cu alt text, Core Web Vitals, mobil, accesibilitate, performanță și structured data (Organization/WebSite, BreadcrumbList, Article/TechArticle sau tipuri potrivite conținutului, date verificabile, fără fake ratings/FAQ). Folosește titluri și descrieri unice, intenții de căutare reale, referințe tehnice și autor/atribuire corectă; evită keyword stuffing, copy duplicat și promisiuni de ranking.
- **Team Atlas este privat, nu un obiectiv SEO:** numai conținutul Global publicat este eligibil pentru indexare. Documentația individuală a echipelor, datele membrilor, invitațiile, progresul, jurnalele, fișierele, atașamentele, drafturile și rutele private trebuie să fie accesibile exclusiv identităților autorizate. Verifică autentificarea, autorizarea pe echipă la server/API, Supabase RLS/storage și accesul direct prin URL/ID, inclusiv cross-team. Nu include rute private, nume/texte de lecții sau resurse Team în sitemap, edge SEO HTML, structured data, preview-uri, search feeds ori public caches. Pentru rutele private, returnează răspunsuri potrivite stării de autentificare și aplică noindex/X-Robots-Tag unde este relevant; nu presupune că robots.txt sau noindex reprezintă o barieră de securitate. Datele private nu trebuie servite crawlerelor nici dacă știu URL-ul. Păstrează cache-urile și metadatele publice/private izolate și nu expune chei privilegiate. Copiile Team ale unei lecții Global rămân private; pagina Global publică este distinctă.
- **Acceptance gates:** inventar complet Global, sitemap-versus-database control (zero rute Team/private), test HTTP și HTML pentru eșantioane din fiecare departament și ideal toate URL-urile eligibile, verificări canonical/hreflang/redirect/robots, structured-data validation, mobile/desktop și Core Web Vitals unde disponibile, probe de acces anonim și cont neautorizat pentru toate tipurile de date private, test cross-team și cache. Actualizează trackerul cu numărul de noduri eligibile/descoperite/indexate după date Search Console și motivele excluderilor. Nu promite indexarea tuturor paginilor, ci rezolvă cauzele controlabile și monitorizează progresul. Auditul nu modifică permisiunile legitime, progresul sau datele private în numele SEO.

#### 9. External FTC libraries — comprehensive documentation and API coverage (27 decembrie 2026)

**Obiectiv viitor:** transformă Atlas într-un ghid interdisciplinar și practic pentru ecosistemul de biblioteci FTC, cu acoperire cât mai completă a funcționalităților publice relevante din documentația oficială a fiecărei biblioteci. Nu copia site-urile sau documentațiile integral: explică original, în ordine pedagogică, cu referințe directe la sursele primare, respectând licențele și atribuirea. Documentația oficială rămâne sursa autoritativă pentru API și compatibilitate.

- Auditează mai întâi nodurile existente și inventarul bibliotecilor, apoi documentația oficială, navigarea între module, referințele API, exemplele, release notes și codul sursă relevant pentru versiunea analizată. Construiește o matrice **bibliotecă → versiune → modul/funcționalitate → sursă oficială → nod/secțiune canonică → stare de acoperire**: acoperit, parțial, lipsă, depășit sau neaplicabil (cu justificare). Urmărește acoperirea aproape integrală a subiectelor utile în FTC, nu numărul de pagini reproduse.
- Biblioteci și ecosisteme candidate, de confirmat prin audit: Pedro Pathing, Road Runner și MeepMeep, FTCLib, NextFTC, Ivy, FTC Dashboard, Sloth/Slothboard/Panels, OpenCV, EasyOpenCV și EOCV-Sim. Include integrarea cu Limelight și goBILDA Pinpoint unde este relevantă; distinge SDK-ul FTC oficial, bibliotecile terțe, instrumentele de simulare și API-urile specifice producătorilor. Extinde lista numai pe baza relevanței și a surselor verificabile.
- Pentru fiecare bibliotecă: rolul și motivația, prerechizitele, instalarea și dependențele Gradle, versiunile compatibile, arhitectura și ciclul de viață, modulele, clasele și interfețele publice, contractele metodelor (parametri, unități, valori returnate, erori, efecte secundare), configurarea și tuning-ul, fluxurile uzuale și avansate, interoperabilitatea, limitele, depanarea, migrarea și API-urile depreciate. Explică atât ce face API-ul, cât și de ce și când este potrivit, cu legături matematice, fizice și software justificate.
- Folosește diagrame originale, exemple explicate de integrare și comparații motivate între soluții, fără a transforma cursul teoretic într-o colecție de exerciții. Verifică exemplele împotriva versiunilor identificate; compilează sau testează offline când este posibil, marchează explicit verificările care necesită hardware real și nu prezenta API-uri presupuse ca funcționale.
- Menține referințe către documentația oficială pentru fiecare modul, inclusiv versiunea/tag-ul/commit-ul atunci când este relevant. Separă explicațiile Atlas de exemplele comunității și de materialele oficiale; notează diferențele între versiuni, evită combinarea sintaxelor incompatibile și planifică audituri periodice ale actualității documentației.
- Extinde nodurile existente înainte de a crea altele; împarte subiectele mari numai dacă progresia educațională o justifică. Pentru noțiunile deja predate, folosește un reminder scurt și hyperlink către secțiunea canonică exactă, nu o nouă explicație redundantă. Păstrează arhitectura și concept graph, paritatea semantică EN/RO (EN implicit pentru Global), nivelurile progresive de dificultate și separarea conținutului global de datele private ale echipelor.
- Planifică audituri viitoare pe biblioteci și module, cu matrice de acoperire și criterii de verificare explicite. Aceasta este o direcție editorială în Future Ideas, nu un task de implementare imediată și nu modifică stadiul auditului bilingv curent.

**Nu începe acest curriculum acum.** Această intrare în Future Ideas reprezintă cerințele pentru viitorul rework și criteriile după care acesta va fi auditat.

### Future Ideas — Android Studio: FTC Development Workspace & Workflow (28 decembrie 2026)

**Prioritate și ordine:** modul editorial programat explicit după finalizarea loturilor curente de paritate EN/RO. Sursa completă a cerințelor este masterpromptul furnizat de autor, `Masterprompt_FTC_Programming_Atlas_Android_Studio.md`, păstrat ca referință de lucru separată. Această intrare sintetizează direcția fără să publice configurații, fișiere ori detalii interne ale unei echipe. Nu implementa modulul și nu modifica trackerul traducerilor în etapa curentă.

**Misiune:** dezvoltă un modul de Programming dedicat mediului de dezvoltare FTC, nu un tutorial Android generic sau un curs de estetică IDE. Transformă experiențele reale și greșelile de configurare într-un ghid original, generalizabil, reproductibil și verificabil. Preferă funcțiile native stabile; justifică fiecare personalizare prin claritate, timp economisit, depanare ori colaborare. Auditează mai întâi conținutul existent despre SDK, instalarea IDE, Gradle, ADB, Git și debugging, apoi extinde nodurile canonice și folosește remindere cu hyperlink către secțiunile exacte. Poziționează modulul după instalare și primul build al SDK-ului, înainte de lecțiile care presupun debugging și implementarea subsistemelor.

#### Acoperire tehnică planificată

1. **Workspace și navigare:** Project/Android views, Editor, Structure, Build/Run, Terminal, Logcat, Gradle, Device Manager/Explorer; layout pentru programare versus depanare, toolbar, teme, fonturi, Sticky Lines și File Colors ca opțiuni. Distinge Run, Debug, Build, Gradle Sync, Apply Changes și Attach Debugger. Explică limitele hot swap pentru FTC și siguranța testării cu robotul imobilizat; debuggerul nu înlocuiește STOP din Driver Station.
2. **Java Code Style și formatter:** separă semantica de formatare și convențiile echipei; exemple independente de subsistem și OpMode, Allman și getter compact ca preferințe, indentare, spaces, wrapping, right margin, păstrarea blocurilor scurte, Apply/OK și verificarea diff-ului înainte de reformatare. Documentează diferențele dintre versiuni, excepțiile nerezolvate și riscurile reformatării masive a SDK-ului ori bibliotecilor. Nu prezenta convențiile estetice drept reguli FTC.
3. **Live Templates și File Templates:** diferențele de scop, context, scheme personale versus proiect, variabile și mecanisme de expansiune. Exemple copiabile de delimitatoare, documentare, subsistem, OpMode și LinearOpMode; diferențiază variabilele Live Templates de sintaxa Velocity/File Templates. Verifică package, nume, adnotarea TeleOp/Autonomous, ciclul de viață, contextul și variantele SDK-only versus FTC Dashboard. Testează generarea fără actuatori și fără instalare inutilă pe robot.
4. **Inspections, Scopes și Keymap:** avertismente IDE versus erori de compilare, spellchecking, utilizări indirecte și false positive; shared/local scopes, Include Recursively și diferența față de Gradle source sets. Navigarea în arbore, Find in Files, Inspect Code, Find Usages, Go to Declaration, Rename, scurtături și abrevieri de acțiuni. Verifică scope-ul și conflictele keymap; Local History nu înlocuiește Git.
5. **Gradle, build și deploy:** Gradle Wrapper, modulele TeamCode/FtcRobotController, variante, dependențe de task-uri și diferențele dintre compilare, assemble, install și rularea OpMode. Configurații Compile Java / Build / Deploy, echivalente CLI pentru Windows și macOS/Linux, verificarea task-urilor disponibile, prima eroare de compilare, ADB și selecția dispozitivului corect. Un build reușit nu validează comportamentul fizic al robotului. Nu impune Clean/Sync după orice editare.
6. **Logcat și diagnostic FTC:** alegerea dispozitivului, query-uri, favorite, package/tag/message/level/age/crash/stacktrace, applicationId versus Java package/namespace, logica AND/OR și limitările filtrării. Exemple originale de filtre pentru Robot Controller, erori, avertismente, crash-uri, stack trace, ferestre temporale și simptome de comunicație hardware. Analizează excepții, porturi ocupate și corelarea logurilor cu telemetria și cablajul; `PROCESS ENDED` nu dovedește singur un crash. Marchează logurile sintetice și distinge testarea pe emulator de validarea pe Control Hub.
7. **Backup, restaurare și colaborare:** Export/Import Settings selectiv, export comun minim, fișiere de proiect pentru scope-uri și run configurations, diferența dintre setări globale și proiect, verificarea restaurării pe altă instalare când este posibil. Nu distribui arhive IDE personale, credențiale, device identifiers, IP-uri, loguri private, codul intern sau fișiere locale. Include o metodologie de reproducere și retestare a bugurilor.

#### Integrare, demonstrații și criterii de acceptare

- Păstrează arhitectura și pedagogia Atlas, EN implicit pentru Global, paritate semantică RO/EN, identificatori tehnici netraduși și excepția de limbă din zona privată. Pentru fiecare secțiune explică intuiția, scopul, pașii expliciți, rezultatul observabil, greșelile și diagnosticul, limitele și referințele; include demonstrații reproductibile și verificări acolo unde se aplică mecanismul existent. Respectă decizia editorială generală de a nu adăuga probleme artificiale sau conținut redundant.
- Demonstrații propuse în masterprompt: layout și diferențe dintre acțiuni IDE; formatter before/after; generare Live/File Templates; scope recursiv și căutare; Compile Java și Build fără dispozitiv; filtre Logcat pe emulator/dispozitiv de test; verificarea exportului și procedurii de restaurare. La implementare adaptează-le formatului Atlas, cu prerechizite, durată estimată, criterii observabile, revenire la starea inițială și fără solicitarea de a publica backup-uri private.
- Verifică sursele primare Android Developers, FTC SDK/FTC Docs, Gradle și JetBrains, raportând versiunea și diferențele dintre IntelliJ IDEA și Android Studio. Nu inventa opțiuni ale interfeței, rezultate, capturi sau teste; verifică exemplele împotriva versiunii relevante. Raportează separat documentarea statică, compilarea, emulatorul, testul hardware și restaurarea efectivă.
- Verifică integrarea în navigare și concept graph, paritatea EN/RO, randarea literală a sintaxei template-urilor, code fences și KaTeX, linkurile, mobile/responsive, testele și build-ul disponibil. Folosește capturi și exemple educaționale autorizate, fără date de echipă. Nu modifica schema DB, autentificarea, progresul sau infrastructura fără justificare; păstrează rollback-ul. Raport final: noduri, fișiere, referințe, locul de acces, paritate, teste reale și limitări.
- **Rezultat urmărit:** un programator care știe să găsească, să scrie, să compileze, să depaneze, să documenteze și să reproducă o soluție; nu un IDE încărcat inutil cu funcții.

#### Addenda — pluginuri opționale și recrearea workspace-ului între calculatoare (28 decembrie 2026)

Referințe de lucru suplimentare furnizate de autor: `Addendum_FTC_Programming_Atlas_Pluginuri.md` și `Addendum_FTC_Programming_Atlas_Restaurare_Workspace.md`. Acestea completează modulul existent, fără a-l rescrie și fără a crea secțiuni redundante.

**Completare la Workspace, Inspections/Scopes și backup:**

- Prezintă concis pluginurile opționale [CodeGlance Pro](https://plugins.jetbrains.com/plugin/18824-codeglance-pro) (minimap și navigare în clase lungi, complementar Structure), [Rainbow Brackets](https://plugins.jetbrains.com/plugin/10080-rainbow-brackets) (evidențierea imbricării; verifică funcțiile/licențele disponibile), [Nyan Progress Bar](https://plugins.jetbrains.com/plugin/8575-nyan-progress-bar/) (exclusiv estetic, fără efect asupra performanței robotului) și [ADB Wi-Fi](https://plugins.jetbrains.com/plugin/14969-adb-wi-fi) (flux de conectare wireless, deployment și Logcat, în limitele compatibilității). Arată Marketplace, instalarea, verificarea versiunilor și licențelor, restart-ul dacă este necesar și dezactivarea pluginurilor inutile ori lente. Nu le transforma în dependențe ale proiectului FTC; separă funcțiile native de extensii.
- Demonstrează valoarea Scopes sub presiunea timpului, printr-un scenariu original de diagnostic într-un subsistem, Autonomous sau TeleOp, combinând Find in Files, Find Usages, Compile Java și Logcat. Scopes sunt native, nu necesită plugin; nu inventa benchmark-uri de timp.
- Verifică explicit dacă exportul comun include lista de pluginuri, schemele, Live/File Templates, abrevierile și filtrele Logcat. Prezența listei nu dovedește includerea binarelor, licențelor sau setărilor complete ale fiecărui plugin. Niciun backup personal nu trebuie publicat.

**Recreate an FTC Workspace on Another Computer — lecție scurtă integrată în Backup, restaurare și colaborare:**

- Coordonator: export selectiv al setărilor destinate echipei (Code Style, Keymap, Live/File Templates, culori și lista pluginurilor, dacă apar) prin File → Manage IDE Settings → Export Settings; păstrează separat backup-ul personal. Verifică ZIP-ul, elimină datele de cont, credențialele, dispozitivele ADB salvate și căile locale. Salvează Shared Scopes și Run Configurations ca fișiere de proiect (de exemplu `.idea/scopes/`, `.run/`, `.idea/runConfigurations/`, dacă există); nu copia indiscriminat `.idea` sau `local.properties`. Distribuie proiectul autorizat, arhiva comună distinctă de setări și manifestul pluginurilor.
- Coleg: instalează Android Studio compatibil, extrage și deschide rădăcina cu `settings.gradle` (nu doar TeamCode), configurează SDK/JDK local, salvează setările personale înainte de import. Verifică Marketplace și instalează pluginurile opționale compatibile, respectând licențele individuale; deschiderea proiectului nu garantează instalarea lor. Folosește File → Manage IDE Settings → Import Settings și selectează ZIP-ul de setări din arhiva proiectului, nu întreaga arhivă a proiectului; importă numai componentele necesare, verifică eventuala propunere de instalare a pluginurilor și repornește când se cere.
- Verifică Plugins → Installed, schema Code Style, Keymap, Live/File Templates, Shared Scopes, Run Configurations și favorite Logcat. Recreează manual componentele lipsă; pentru Logcat folosește filtrele din documentație. Explică remedierea incompatibilităților, importurilor incomplete și diferențelor de căi locale; nu partaja licențe personale.
- Checklist de acceptare: Gradle Sync, `:TeamCode:assembleDebug` fără robot, generarea unui template de test, căutare în scope și verificarea configurărilor. ADB se configurează individual doar la nevoie. Diferențiază verificarea arhivei de restaurarea demonstrată pe alt calculator și de validarea fizică a robotului. Nu marca restaurarea ca reușită fără test efectiv.
- Surse de pornire (reverifică la implementare): [Sharing IDE settings](https://www.jetbrains.com/help/idea/sharing-your-ide-settings.html), [Managing plugins](https://www.jetbrains.com/help/idea/managing-plugins.html), [Run configurations](https://www.jetbrains.com/help/idea/run-debug-configuration.html), [Scopes](https://www.jetbrains.com/help/idea/configuring-scopes-and-file-colors.html). Păstrează paritatea EN/RO, EN implicit pentru Global, și linkurile directe către secțiunile canonice.

**Stare:** Future Ideas — planificat după EN/RO; neimplementat.

# FTC Programming Atlas · Registru de rework

Baseline live capturat pe 2 decembrie 2026 pentru proiectul ftc-main, la commitul 7a4c91756a4aecdaf57c45a6ade284a0717e6c56. Inventarul are 149 de lecții Global și 149 de copii InfotronX, 443 de fragmente, 405 referințe, 88 de media, 150 de relații, 27 de roadmap-uri și 416 pași. Inventarul și hash-urile servesc drept referință de comparare. Un rând inventariat este încă deschis până la trecerea verificărilor aplicabile.

- [Registrul celor 149 de lecții](master-audit/nodes.csv) conține ID-ul Global, ID-ul InfotronX, prioritatea, hash-urile celor două corpuri, verificările individuale și acțiunile restante.
- [Registrul obiectelor și problemelor](master-audit/items.csv) conține câte un rând pentru fiecare fragment, referință, element media, relație, roadmap, pas și problemă. Hash-urile sunt ale inventarului inițial.

## Lot E0 și E1/01

Migrare 20261202190000_atlas_master_audit_e1.sql. Textul este ajustat în ambele spații și păstrează linkurile specifice fiecărui spațiu. Migrarea verifică hash-urile inițiale înainte de modificare și folosește o singură tranzacție. Pentru revenire după publicare, se poate aplica o migrare inversă bazată pe valorile inițiale. Orice editări ulterioare trebuie reconcilate înainte de revenire.

| Domeniu | Finalizate complet | Rămase | Dovezi parțiale |
| --- | ---: | ---: | --- |
| Lecții existente | 0/149 | 149 | 6 lecții în revizie, cu corecții punctuale publicate |
| Lecții noi | 0/0 | 0 | Lot de corecții |
| Probleme A01–A13 | 2/13 | 11 | A01 și A03 închise. A02, A04 și A13 în revizie |
| Fragmente | 0/443 | 443 | 2 clase verificate offline. 1 fragment de integrare actualizat |
| Referințe | 0/405 | 405 | Contractele punctuale verificate la sursă, fără audit integral al rândurilor |
| Media | 0/88 | 88 | Inventariate |
| Relații | 0/150 | 150 | Inventariate |
| Roadmap-uri | 0/27 | 27 | Inventariate |
| Pași | 0/416 | 416 | Inventariați |
| Etape | 1/9 | 8 | E0 inventar și tracker. E1 în lucru |

**ID-uri modificate în lot** 999488, 999522, 999619, 999682, 999689, 999695. Fragmente modificate 2077, 2199, 2320. Lista exactă a ID-urilor rămase, cu prioritatea fiecăruia, este în registrul lecțiilor. În lot nu s-a acordat verdict integral KEEP unui nod.

**Verificări** Comanda `python scripts/master-audit/check_e1.py /cale/către/FTCLib` folosește Java 21 și sursa FTCLib 2.1.1 fixată la commitul 98e921b. Verifică semnul derivatelor, resetarea, primul pas, acumularea cu limite, toleranțele și treapta de referință. Pentru clasele EMA verifică inițializarea, duplicatul, timestamp-ul anterior sau viitor, expirarea, NaN, infinitul, intervalele negative și restartul după pauză. Testele Java rulează offline. Valorile de arc sunt comparate cu integrala analitică și 4 formule modificate trec prin KaTeX strict. Migrarea a trecut proba SQL cu rollback înainte de publicare.

**Restul E1.** A02 cere integrare cu READY și politica mecanismului pe banc. A04 rămâne deschis pentru taxonomia tuturor nodurilor. A13 cere verificare cu SDK 12 și firmware identificat pe Hub, inclusiv revenirea din experiment cu coeficienții inițiali și algoritmul salvat. Observația despre fișierul de semnare este înregistrată separat. Tipul cheii cere confirmare de la responsabilul release-ului.

## Lot E2/01 · Fundamentele matematice

Migrare 20261202200000_atlas_master_audit_e2_math.sql. Patru lecții existente au primit exemple aplicate. În total, 10 din 149 de lecții au avut modificări în loturile E1–E2. Toate 149 rămân de validat integral. Lista de priorități și verificări restante este în registrul individual.

| Nod | Modificare și verificare |
| --- | --- |
| 999592 · Matematică pentru control FTC | O iterație PID într-un tabel cu unități. Verificat numeric rezultatul 0,20 și exemplul cu țintă variabilă. |
| 999685 · Transformări liniare | Trecerea de la deplasarea în reperul robotului la teren și înapoi. Verificat numeric (2,1) → (−1,2). |
| 999684 · Multivariabilă | Diferențiala și estimarea coloanei Jacobianului prin diferențe finite. Verificate rezultatele (4,01; 1) și dimensiunea 2 × 3. |
| 999687 · Ecuații diferențiale | Factor integrant pentru intrare variabilă și comparația Euler cu soluția exactă. Verificat exemplul în care un pas prea mare face simularea să crească. |

Au trecut 18 formule prin KaTeX strict și patru verificări numerice. Lotul E2/01 are zero lecții sau fragmente noi. Contoarele pentru probleme, fragmente, referințe, media, relații, roadmap și pași sunt cele din E1/01. Codul cu integrarea EMA și formulele lecției de arc au fost confirmate în browserul public după E1, iar baza live a confirmat șase actualizări pereche de lecții și trei perechi de fragmente. Testele generale ale proiectului au trecut 53/53 și verificarea de release a generat bundle-ul mobil.

Continuarea E2 rămâne la electricitate, motor, inductanță și modelare. Probele E1 care necesită Hub rămân marcate separat.

## Etape 0–8

| Etapă | Status |
| --- | --- |
| E0 · Baseline și tracker | DONE |
| E1 · Corecții urgente și contracte | IN_PROGRESS |
| E2 · Matematică și fizică | IN_PROGRESS |
| E3 · Control, filtre, shooter | IN_PROGRESS |
| E4 · Autonomie și geometrie | IN_PROGRESS |
| E5 · Estimare, vision și control avansat | IN_PROGRESS |
| E6 · Restul inventarului și deduplicare | Prima revizie publicată. Deduplicarea și verificările integrale rămân deschise. |
| E7 · Hartă, categorii și Roadmap | TODO |
| E8 · Gate final | TODO |

## Lot E2/02 · Fizică și modelul motorului

Migrare 20261202201000_atlas_master_audit_e2_physics.sql. Au fost dezvoltate patru lecții existente. Trei dintre ele apar pentru prima dată în loturile de rework, iar modelul motorului fusese reclasificat în E1. Totalul cumulativ este de 13 lecții cu modificări din 149, toate încă în așteptarea verificării integrale.

| Nod | Modificare |
| --- | --- |
| 999680 · Motor DC cu perii | Exemplu de cuplu la patru unghiuri, cu și fără comutație |
| 999681 · Electricitate | Tensiune la borne, comutare idealizată și comparație de PWM la același duty |
| 999682 · Modelul motorului | Poli continui, factori discreți exacți și instabilitatea numerică a unui pas Euler mare |
| 999683 · Inductanță și Back EMF | Panta curentului la un front PWM și la o schimbare de sarcină |

Rezultatele celor patru exemple au fost verificate numeric, iar formulele adăugate au trecut prin KaTeX strict. Schema de comutare este o idealizare didactică. Măsurarea formei de undă pe Hub rămâne deschisă. Situația domeniilor și a problemelor rămâne cea din raportul E1. Următoarele subiecte E2 sunt prerechizitele de statistică, Laplace și metodele numerice. Găurile rămase și verificările pe fiecare ID sunt în registrul individual.

## Lot E2/03 · Statistică, Laplace și metode numerice

Migrare `20261202202000_atlas_master_audit_e2_bridge.sql`. Patru lecții existente au primit câte un exemplu lucrat. Progres cumulativ: **14/149 de lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**. Inventarul de bază rămâne 149 de lecții, iar cele patru surse publice noi sunt raportate separat de cele 405 referințe inițiale.

| Nod | Modificare | Sursă publică / InfotronX |
| --- | --- | --- |
| 999552 · Estimarea stării | Bias și covarianță din patru perechi de erori, inclusiv efectul unui cadru duplicat | 1693 / 1694 |
| 999619 · Lungimea de arc | Trapez și Simpson pe norma derivatei aceleiași curbe Bézier | 1695 / 1696 |
| 999682 · Modelul motorului | Deducerea transformatei derivatei și efectul condiției inițiale | 1697 / 1698 |
| 999687 · Ecuații diferențiale | Euler, Heun și RK4 pe un pas, cu erorile comparate cu soluția exactă | 1699 / 1700 |

Au trecut toate cele patru exemple din `python scripts/master-audit/check_e2_bridge.py`, cele 53 de teste ale proiectului și 32 de expresii noi prin KaTeX strict. Migrarea a trecut proba SQL cu rollback. Au fost apoi verificate secțiunile și sursele în Global și InfotronX, iar toate cele patru pagini Global au fost deschise în browser și au randat formulele fără fallback. ID-urile, coordonatele, relațiile și pașii roadmap nu au fost modificați.

Rămân deschise integrarea acestor prerechizite în parcursurile existente și verificările integrale pe ID. Exemplele sunt analitice și numerice. Nu includ măsurători pe Hub sau pe robot.

## Lot E2/04 · Ordinea prerechizitelor în Roadmap

Migrare `20261202203000_atlas_master_audit_e2_roadmap_prereqs.sql`. Șase parcursuri ajustate în Global și InfotronX. Cele 67 de perechi de pași păstrează ID-urile și lecțiile asociate. Alte 14 perechi folosesc lecții existente, cu mapare de publicare verificată. Inventarul Global de pași crește de la 416 la 430. Progresul cumulativ al auditului lecțiilor rămâne 14/149 modificate, 0/149 validate integral și 2/13 probleme închise.

| Roadmap Global / InfotronX | Pași | Ordine verificată |
| --- | ---: | --- |
| 97 / 1 · Parcurs recomandat | 17 → 22 | IMU înainte de Mecanum, encodere și matematică înainte de PID. Servo și FSM sunt extensii opționale. |
| 101 / 5 · Control loops și motion | 14 → 16 | Matematică înainte de PID, răspunsul la treaptă înainte de reglaje, EDO și Pole Placement opționale la final. |
| 111 / 15 · State Estimation & Sensor Fusion | 6 → 7 | Kalman scalar, Kalman matricial obligatoriu, Jacobian opțional pentru recapitulare, apoi EKF. |
| 112 / 16 · Advanced Control | 7 → 9 | State Space înainte de modelul motorului. Identificarea sistemului precedă LQR și MPC. |
| 121 / 33 · Fundamente de control FTC | 15 → 17 | Răspunsul la treaptă urmează PID. EDO precedă extensia Pole Placement. |
| 124 / 36 · Fundamente matematice | 8 → 10 | Aplicațiile de modelare și covarianță au pași opționali. Integralele de contur sunt extensia finală. |

Migrarea a trecut proba SQL cu rollback și verificarea după publicare a tuturor celor 81 de perechi. Cele 53 de teste ale proiectului au trecut. Cele șase parcursuri Global au fost deschise în browser și s-a verificat afișarea noii ordini. Migrarea operează pe metadatele și pașii roadmap, în afara tabelelor de progres. A07 rămâne deschis pentru acoperirea completă și reorganizarea generală a parcursurilor în E7.

## Lot E3/01 · Saturație și anti-windup în PIDF

Migrare `20261202204000_atlas_master_audit_e3_anti_windup.sql`. Patru lecții existente aprofundate în Global și InfotronX. Progres cumulativ **18/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**. Etapa E3 este în lucru.

| Nod | Extindere verificată |
| --- | --- |
| 999487 · PID robust | Calculează același pas în cele trei metode, apoi compară comenzile când reapare marja actuatorului. Elimină o adresare specifică echipei. |
| 999690 · Back-calculation | Deducerea reziduului în volți pentru feedforward adunat în afara PI și plafon dinamic după conversie. |
| 999691 · Limitarea contribuției I | Rescalarea stării la schimbarea lui Ki și exemplu cu limită nouă care impune un salt. |
| 999692 · Integrarea condiționată | Tabel pe trei iterații pentru testarea comenzii curente și a candidatului. Inegalitățile din formula regulii de semne sunt escapate pentru HTML. |

Sursa MathWorks despre tracking și feedforward a fost adăugată la PID robust (referințe 1703 / 1704) și verificată la Back-calculation, unde exista deja (1671 / 1672). Patru exemple au trecut calculele de control, iar 18 expresii noi sau corectate au trecut KaTeX 0.19.1 în mod strict. Au trecut 53/53 teste ale proiectului, proba SQL cu rollback și verificarea actualizărilor în ambele spații. Exemplele sunt ipotetice. Validarea pe robot și revizia integrală a celor patru lecții rămân deschise.

## Lot E3/02 · Derivative kick, filtrare și PID 2DOF

Migrare `20261202205000_atlas_master_audit_e3_pid_derivative.sql`. Trei lecții existente aprofundate în Global și InfotronX. Progres cumulativ **20/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

| Nod | Extindere verificată |
| --- | --- |
| 999482 · PID în FTC | Deducerea diferenței de erori, treaptă de 500 TPS în 10 ms și semnul lui D la o cădere de viteză. Trimitere la PID 2DOF. |
| 999487 · PID robust | Tabel pentru D filtrat și măsurare filtrată înainte de PID. Calculează efectul asupra P, I și D și arată de ce duplicarea unei probe poate dubla panta estimată. Trimitere la filtrul trece-jos. |
| 999523 · PID 2DOF | Deducerea contribuțiilor lui beta și gamma. În locul recapitulării repetitive și al fragmentului OpMode, lecția afișează un exemplu de consolă complet. Perechea de fragmente 2200 / 629 păstrează ID-urile. |

Exemplul Java a rulat offline cu OpenJDK 21 alături de clasa TwoDofPid existentă. La saltul țintei rezultă D = 1,25 și 0,00 pentru gamma 1 și 0. La scăderea vitezei rezultă 0,55 în ambele cazuri. MeasurementDerivative a trecut proba numerică pe două eșantioane, respingerea unui interval zero și a unei pauze de 0,5 s și reinițializarea după pauză. Documentația MathWorks despre ponderile 2DOF a fost verificată. Au trecut 53/53 teste ale proiectului, 28 de expresii prin KaTeX strict, proba SQL cu rollback și verificarea că lecțiile, legăturile noi și codul sunt publicate în ambele spații. Browserul a afișat exemplul Java și formula pentru beta din lecția publică. Validarea pe hardware și revizia integrală rămân deschise.

## Lot E3/03 · Feedforward, caracterizare și compensarea tensiunii

Migrare `20261202210000_atlas_master_audit_e3_feedforward_voltage.sql`. Trei lecții existente aprofundate în Global și InfotronX. Progres cumulativ **23/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

| Nod | Extindere verificată |
| --- | --- |
| 999486 · Feedforward în FTC | Deducerea lui kS, kV și kA din ecuațiile motorului și un exemplu verificat prin ambele căi de calcul. Compară trei arhitecturi la 10, 12 și 14 V, dubla compensare și saturația. |
| 999507 · Flywheel Characterization | Izolează kA prin două accelerații la aceeași viteză și explică de ce un set de probe cu accelerație identică nu determină separat kS și kA. Trimitere la regresia Road Runner. |
| 999526 · VoltageSensor și DcMotorEx | Arată efectul reutilizării unei probe vechi și ce câmpuri de log disting acest caz de saturație. Trimitere la conversia dintre volți și duty. |

Surse consultate: documentația WPILib pentru feedforward de motor și unitățile coeficienților, Road Runner 1.0.x pentru ghidul de tuning, RobotCore 11.0.0 pentru interfața VoltageSensor. Au trecut 53/53 teste ale proiectului, 43 de expresii prin KaTeX 0.19.1 strict și proba SQL cu rollback. Clasele existente SimpleMotorFeedforward și VoltageCommand au fost rulate offline cu OpenJDK 21 pe exemplele de tensiune, limitare și intrare invalidă. Am verificat publicarea și linkurile în ambele spații și afișarea deducerii și a tabelului în browserul public. Exemplele sunt ipotetice. Caracterizarea pe hardware și validarea integrală a lecțiilor rămân deschise.

## Lot E3/04 · Boost, histerezis și confirmarea recuperării

Migrare `20261202211000_atlas_master_audit_e3_flywheel_recovery.sql`. Trei lecții existente aprofundate în Global și InfotronX. Progres cumulativ **26/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

| Nod | Extindere verificată |
| --- | --- |
| 999508 · Flywheel Recovery | Două loguri ipotetice comparate la prima intrare în bandă și la confirmare. Definirea markerului și tratarea unei recuperări întrerupte de al doilea contact. |
| 999509 · Shooter READY | Replay cu două axe, benzi de intrare și ieșire, hold comun și pierderea stării la expirarea probei. |
| 999518 · Bang-Bang și TBH | Exemplu cu praguri 60/25 TPS și memorie, plus deducerea pragului la care P + F saturează singur. |

Laboratorul `flywheel-recovery` compară P + F și P + F cu boost pe aceeași plantă, cu cinci parametri reglabili, grafice de viteză și duty și export CSV. Folosește o actualizare exactă a modelului de ordinul întâi la duty constant între eșantioane. Este conectat din lecțiile 999508 și 999518. Simulatorul existent de histerezis rămâne exemplul cu semnal de eroare prescris. Sursa WPILib a fost consultată pentru contextul controlului bang-bang.

Au trecut **54/54 teste**, verificarea de release, build-ul web mobil, 8 expresii KaTeX, replay-ul Java offline pentru READY și histerezis și proba SQL cu rollback. Datele și graficele din lot folosesc modele ipotetice. Măsurătorile pe robot și revizia integrală a lecțiilor rămân deschise.

## Lot E3/05 · Indicatori la treaptă și Pole Placement pentru PI

Migrare `20261202212000_atlas_master_audit_e3_pi_pole_placement.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **28/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

| Nod | Extindere verificată |
| --- | --- |
| 999495 · Step Response & Tuning Lab | Șase probe ipotetice, praguri interpolate, rise time 0,265 s, overshoot 10% și intrare în bandă confirmată după hold. |
| 999627 · Pole Placement | Aceiași poli −2 și −4 pentru două configurații PI. Deducerea răspunsurilor prin condițiile inițiale, funcția de transfer și efectul zeroului. |

Laboratorul `pi-pole-placement` are trei controale și grafice de viteză și tensiune cerută, cu câștigurile PI și depășirea estimată afișate. Lecțiile trimit una la alta și simulatorul trimite și la PID robust. Muchia existentă PID robust → Pole Placement a fost confirmată în Global și InfotronX. Paralela cu PI de viteză și efectul zeroului include sursa University of Michigan CTMS.

Au trecut **55/55 teste**, verificarea de release, build-ul web mobil, 39 de expresii prin KaTeX strict, replay-ul Java offline și proba SQL cu rollback. Modelul PI este liniar, continuu și fără limitarea tensiunii. Estimarea parametrilor și comparația cu măsurători FTC rămân deschise.

## Lot E3/06 · PI eșantionat, cercul unitate și jitter

Migrare `20261202213000_atlas_master_audit_e3_sampled_pi.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **29/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

| Nod | Extindere verificată |
| --- | --- |
| 999627 · Pole Placement | Deducerea matricei discrete cu intrare menținută și integrare dreptunghiulară. Calculează polii la 20, 750 și 800 ms și deduce condiția de trecere prin cercul unitate. |
| 999551 · Loop jitter și deadlines | Separă perioada buclei, intervalul dintre probe și vârsta datelor. Exemplu cu probe reutilizate și protocol pentru replay cu o singură pauză. |

Laboratorul `pi-sampled` leagă perioada de eșantionare de punctele vitezei și poziția polilor în planul z. Are serie de referință la 20 ms, cerc unitate și valoarea modulului maxim. Sursa University of Michigan CTMS explică discretizarea cu zero-order hold. Modelul folosește perioadă constantă, câștiguri fixe și comandă nesaturată. Pauzele izolate și aplicarea pe robot rămân de verificat cu loguri reale.

Au trecut **56/56 teste**, verificarea de release, build-ul web mobil, 33 de expresii prin KaTeX strict și proba SQL cu rollback.

## Lot E3/07 · Identificarea modelului și validarea pe o rulare separată

Migrare `20261202214000_atlas_master_audit_e3_motor_identification.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **30/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

| Nod | Extindere verificată |
| --- | --- |
| 999560 · System Identification | Câștig de 200 TPS/V din două platouri, pragul de 63,2% și interpolarea constantei de timp la 0,412 s din probele exemplului. |
| 999507 · Flywheel Characterization | Separarea platourilor de treapta dinamică și de rularea de validare. Urmărirea tensiunii aplicate și a reziduurilor din tranzient. |

Laboratorul `motor-identification` folosește o treaptă de calibrare și o a doua treaptă sintetică, cu timpi reglabili și grafice de predicție și reziduuri. Calculează RMSE pe primele două secunde. Lecțiile trimit una la alta, iar laboratorul trimite și la Pole Placement. Sursa University of Michigan CTMS explică metoda pragului pentru motorul DC. Au trecut **57/57 teste**, verificarea de release, build-ul web mobil, 11 expresii KaTeX și proba SQL cu rollback. Probele din simulator sunt sintetice și folosesc platouri cunoscute exact. Calibrarea pe hardware rămâne deschisă.

## Lot E5/01 · Controlabilitate, observabilitate și feedback de stare

Migrare `20261202215000_atlas_master_audit_e5_state_rank.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **31/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

| Nod | Extindere verificată |
| --- | --- |
| 999557 · State-Space Control | Deducerea matricelor de rang pentru lift, senzor de poziție versus senzor de viteză și două comenzi care schimbă poziția și lasă viteza finală la zero. |
| 999682 · Modelul motorului DC | Determinanții pentru cuplajul curent–viteză și exemplu cu feedback de stare pentru polii −3 și −5. Legătură cu lecția de Pole Placement pentru PI. |

Laboratorul `state-observability` compară trei stări inițiale sub aceeași accelerație. Pozițiile A și B pleacă din același punct și se despart când vitezele sunt opuse. Vitezele A și C se suprapun, deși pozițiile rămân la 20 cm distanță. Sursa University of Michigan CTMS prezintă condițiile de rang și plasarea polilor. Au trecut **58/58 teste**, verificarea de release, build-ul web mobil, 34 de expresii prin KaTeX strict și proba SQL cu rollback. Modelul exclude limitele actuatorului, iar verificarea cu senzori pe robot rămâne deschisă.

## Lot E5/02 · Observatorul liftului și legătura cu filtrul Kalman

Migrare `20261202220000_atlas_master_audit_e5_lift_observer.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **32/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999557 · State-Space Control. Observator discret cu inovație din poziție. Deducerea matricei erorii și calculul câștigurilor din polii 0,6 și 0,7.
- 999696 · Kalman matricial. Legătura dintre corecția Kalman la pasul curent și actualizarea într-o singură ecuație, cu L = A_d K_k pentru aceeași convenție temporală.

Laboratorul `lift-observer` compară viteza reală din model, viteza din două citiri de poziție și observatorul. Polii și abaterea alternantă a poziției sunt reglabile. Sursa University of Illinois ECE 486 documentează structura Luenberger și dinamica erorii. Au trecut **59/59 teste**, 25 de expresii KaTeX, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Accelerația este cunoscută exact în simulare, iar datele encoderului sunt sintetice. Verificarea pe robot rămâne deschisă.

## Lot E5/03 · Calibrarea lui R, alegerea lui Q și diagnosticarea filtrului Kalman

Migrare `20261202221000_atlas_master_audit_e5_kalman_tuning.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **33/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999554 · Kalman scalar. Estimarea lui R din cinci citiri la o referință fixă, separarea biasului și raportarea inovației la abaterea standard anticipată.
- 999696 · Kalman matricial. Deducerea matricei Q pentru accelerație necunoscută constantă pe interval și independentă de la un interval la altul.

Laboratorul scalar existent are control independent pentru amplitudinea zgomotului, RMSE față de starea sintetică, varianță înainte și după corecție și un grafic al câștigurilor aplicate. În golurile de observație nu apar puncte de câștig. Sursa Welch și Bishop descrie estimarea covarianțelor. Au trecut **60/60 teste**, 27 de expresii KaTeX, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Datele simulatorului sunt sintetice și calibrarea pe robot rămâne deschisă.

## Lot E5/04 · EKF, cadre întârziate și refacerea traiectoriei

Migrare `20261202222000_atlas_master_audit_e5_camera_replay.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **35/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999555 · EKF. Corecția de heading la captură schimbă proiecția a două deplasări succesive și impune reevaluarea Jacobienilor pe traiectoria refăcută.
- 999694 · Limelight și predicție. Politică pentru un cadru nou, duplicat, prea vechi sau primit în afara ordinii.

Laboratorul `kalman-camera` compară două filtre pe aceleași cadre și afișează erorile unghiulare. La întârziere zero estimările coincid. La 80 ms, corecția la captură reduce eroarea absolută medie pe porțiunea testată cu rotație constantă. Referința WPILib ilustrează compensarea latenței în fuziunea de poziție. Au trecut **61/61 teste**, verificarea numerică, randarea KaTeX, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Laboratorul folosește un model simplificat al unghiului și cadre sintetice cu întârziere constantă. Validarea cu loguri de pe robot rămâne deschisă.

## Lot E5/05 · Scorul Mahalanobis și jurnalul deciziilor Limelight

Migrare `20261202223000_atlas_master_audit_e5_vision_gating.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **37/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999556 · Vision Fusion. Conturul XY de 95% și două inovații de aceeași lungime, cu scoruri de 1,6 și 14,4 la corelația +0,8. Exemplu de verificare a pragului pe rulări separate.
- 999502 · Limelight Result Validity. Replay în patru probe, cu motive distincte de respingere pentru duplicate, cadre prea vechi și inovații mari.

Laboratorul `vision-gating` afișează elipsa și decizia pentru fiecare punct. Testul verifică scorul tuturor punctelor de pe contur și inversarea deciziilor când corelația își schimbă semnul. Au trecut **62/62 teste**, verificarea KaTeX, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Laboratorul presupune o inovație XY gaussiană calibrată. Datele etichetate de pe robot rămân de colectat.

## Lot E5/06 · Repere AprilTag și punctul urmărit de odometrie

Migrare `20261202224000_atlas_master_audit_e5_camera_frames.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **39/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999503 · AprilTag Geometry. Reconstrucția plană a centrului robotului din poziția cunoscută a tagului, observația camerei și offsetul monturii.
- 999489 · Odometrie. Exemplu la trei heading-uri și diagnostic pentru un decalaj care se rotește cu șasiul.

Laboratorul `camera-offset` afișează tagul, lentila și centrul reconstruit. Verificarea numerică acoperă patru orientări și montura fără offset. Au trecut **63/63 teste**, randarea KaTeX, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Laboratorul folosește un model plan cu observație ideală și montură aliniată unghiular. Calibrarea monturii 3D pe robot rămâne deschisă.

## Lot E5/07 · LQR matricial și frânarea înaintea unei limite

Migrare `20261203070000_atlas_master_audit_e5_lqr_lift.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **41/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999558 · LQR. Deducerea ecuației Riccati continue din costul viitor, câștigurile de poziție și viteză pentru un lift, interpretarea unităților și echivalența cu PD la referință constantă.
- 999561 · PID vs LQR vs MPC. Aceeași stare inițială și aceeași limită de accelerație. Feedback-ul ales depășește obstacolul în simulare, iar planul constrâns alege frânarea în două etape. Lecția explică și cazul în care problema devine infezabilă.

Laboratorul `lift-braking` calculează poziția, viteza și accelerația. Cele două grafice de mișcare folosesc soluția exactă în interiorul fiecărui pas. Exemplul numeric și testul de margine au trecut, împreună cu **64/64 teste**, **38 expresii KaTeX** din corpul lecțiilor, reziduul Riccati, verificarea polilor eșantionați, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Sursa matematică este capitolul LQR din *Underactuated Robotics* (MIT), deja legat în ambele lecții.

Relațiile State Space → LQR → comparație există în ambele hărți. Cele trei perechi de roadmap-uri 112/16, 118/22 și 120/32 așază comparația după LQR și MPC. Lotul păstrează coordonatele, relațiile și pașii roadmap. Modelul idealizat și comparația în simulare rămân de completat cu date măsurate pe un lift FTC.

## Lot E5/08 · Fezabilitate recursivă și stabilitate Lyapunov în MPC

Migrare `20261203080000_atlas_master_audit_e5_mpc_terminal.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **43/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999559 · MPC. Deducerea regiunii fezabile pentru orizontul de doi pași, minimizarea în raport cu prima comandă și reconstrucția candidatului din planul anterior. Exemplul distinge o problemă infezabilă de un timeout.
- 999688 · Stabilitate Lyapunov. Scăderea costului optim dovedită prin deplasarea candidatului, cu exemple pentru egalitate terminală și regiune invariantă cu feedback terminal.

Laboratorul `mpc-terminal` compară starea, costul și deplasarea comandată. Testele verifică inegalitatea de scădere la fiecare pas nominal și oprirea la ieșirea din regiunea fezabilă. Au trecut **65/65 teste**, **44 expresii KaTeX** din corpul lecțiilor, exemplul pentru feedback terminal, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Sursa matematică este capitolul despre optimizarea traiectoriilor din *Underactuated Robotics* (MIT), legat în ambele lecții.

Lecțiile au linkuri reciproce. Pe hartă rămân lângă prerechizitele proprii, State Space și ecuații diferențiale. Parcursurile 112/16 și 120/32 au deja MPC urmat de Lyapunov în Global și InfotronX. Laboratorul folosește un model scalar cu o perturbare simulată. Probele cu măsurători reale și comportamentul de rezervă pe mecanism rămân deschise.

## Lot E5/09 · Localizare comună și asocierea reperelor

Migrare `20261203090000_atlas_master_audit_e5_landmark_association.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **45/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999562 · Localizare, cartografiere și SLAM. Două observații și o deplasare odometrică incompatibile sunt reconciliate prin minime pătrate, cu origine ancorată și estimare comună a robotului și reperului.
- 999563 · Asocierea reperelor. Trei ipoteze de poziție, asocieri distincte, vizibilitate, scoruri egale și diferența dintre cel mai bun candidat și probabilitatea unei ipoteze.

Laboratorul `landmark-association` permite scoaterea celei de-a doua detecții și modificarea distanței sale. Sunt testate cazul cu trei ipoteze, egalitatea scorurilor, limita pragului și o asociere unică. Au trecut **66/66 teste**, **20 expresii KaTeX** din corpul lecțiilor, calculul numeric al reziduurilor, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Sursa suplimentară este lucrarea lui Zhang și colaboratorii despre SLAM cu asocieri necunoscute, ICRA 2023. Laboratorul folosește un model 1D idealizat. Replay-ul cu cadre FTC etichetate rămâne deschis.

Hărțile păstrează traseul Vision Fusion → Localizare → Asocierea reperelor → Pose Graph. Ordinea Localizare → Asociere este deja prezentă în cele trei perechi de roadmap-uri 113/17, 118/22 și 120/32. Legăturile noi din lecții duc la perechea corespunzătoare din fiecare spațiu.

## Lot E5/10 · Loop closure robust și corecții globale în FTC

Migrare `20261203100000_atlas_master_audit_e5_loop_closure.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **47/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999564 · Pose Graph. Eliminarea pose-ului intermediar, deducerea efectului pierderii Huber și comparația numerică pentru o închidere corectă și una falsă.
- 999565 · SLAM în FTC. Calculul transformării map–odom la timpul capturii, verificarea semnului printr-o țintă de teren și protocol de replay pentru corecții globale în prezența unui follower.

Laboratorul `loop-closure` calculează soluțiile pătratică și Huber din același model 1D și afișează traseele și costurile. Au trecut **67/67 teste**, **20 de expresii KaTeX**, verificarea numerică a transformării, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Surse consultate: documentația estimatorului Huber din GTSAM și ROS REP-105 pentru repere, folosite ca referințe de arhitectură și matematică. Testele cu loguri de pe robot și follower activ rămân deschise.

Relația Pose Graph → SLAM în FTC și ordinea din parcursurile 113/17, 118/22 și 120/32 au fost verificate în Global și InfotronX. Legăturile noi din lecții trimit către perechea din spațiul curent și către laborator.

## Lot E5/11 · Originea clusterelor AprilTag și vârsta cadrelor

Migrare `20261203110000_atlas_master_audit_e5_vision_timing.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **49/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999567 · AprilTag Clusters. Exemplu geometric pentru diferența dintre centrul unui sticker și originea clusterului. Documentația FIRST pentru SDK 12.0 confirmă o detecție per cluster și metadate pentru detecțiile de cluster întoarse de procesor.
- 999568 · Vision Performance. Diferența dintre debitul raportat de `getFps()` și vârsta unei observații. Exemplu de buget temporal dedus din viteza robotului, plus protocol de măsurare înainte și după schimbarea unei singure setări.

Laboratorul `vision-frame-age` compară FIFO și cadrul cel mai recent într-un worker idealizat. Au trecut **68/68 teste**, **15 expresii KaTeX**, verificările numerice ale unghiului și bugetului temporal, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Surse consultate: FIRST FTC Docs pentru clustere, pose și VisionPortal. Valorile simulatorului provin din modelul de coadă, iar măsurătorile pe webcam și Control Hub rămân deschise.

Prerechizitele din harta Global și InfotronX și ordinea celor două lecții din parcursurile 115/19 și 120/32 au fost verificate. Legăturile noi sunt în corpul lecțiilor și în laborator.

## Lot E4/01 · Subdivizarea Bézier și continuitatea la îmbinare

Migrare `20261203120000_atlas_master_audit_e4_bezier_joins.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **51/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999620 · Bézier. Subdivizarea de Casteljau cu demonstrația că bucățile reparametrizate recompun exact curba și un exemplu numeric la un sfert din parametru.
- 999621 · Continuitate. Derivatele locale la tăietură, invarianța curburii și un contraexemplu în care tangenta se păstrează, iar curbura sare.

Laboratorul `bezier-join` folosește aceeași geometrie pătratică precum laboratorul de autonomie și afișează curba originală, cele două bucăți, norma derivatei și curbura cu semn. Au trecut **69/69 teste**, **65 expresii KaTeX**, comparația a 808 puncte pe curba originală și pe bucăți, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Au fost consultate documentațiile Pedro Pathing pentru controale și Road Runner 1.0 pentru îmbinări. Efectul asupra profilului temporal și al heading-ului rămâne de verificat într-o traiectorie executată pe robot.

Ordinea Bézier → Continuitate apare deja în parcursurile 109/13, 117/21 și 120/32. Sunt păstrate coordonatele și muchiile ramurilor Bézier și Hermite. Legăturile noi dintre lecții și laborator folosesc spațiul curent.

## Lot E4/02 · Hermite cubic și quintic la schimbarea de bandă

Migrare `20261203130000_atlas_master_audit_e4_hermite.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **53/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999622 · Hermite cubic. Exemplu plan cu tangente orizontale, conversia numerică în Bézier și deducerea saltului de curbură între dreaptă și cubică.
- 999628 · Hermite quintic. Rezolvarea sistemului general de șase condiții, conversia în șase puncte de control Bézier și comparația cu datele interne ale builderului. Verificat `Builders.kt` la tagul Road Runner core v1.0.1.

Laboratorul `hermite-transition` compară traseul, curbura cu semn și accelerația normală la viteză reglabilă. Aceeași implementare quintică alimentează cazul implicit din laboratorul de autonomie. Au trecut **70/70 teste**, **59 de expresii KaTeX**, verificarea numerică a celor șase condiții pentru cinci quintice, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Laboratorul folosește un model geometric și o viteză fizică presupusă. Măsurarea unui profil executat pe robot rămâne deschisă.

Relația Hermite cubic → Hermite quintic există pe ambele hărți, iar lecțiile rămân consecutive în perechile de parcursuri 109/13, 117/21 și 120/32. Legăturile noi trimit către perechea din spațiul curent și către laborator.

## Lot E4/03 · Curbură, heading și profilul de viteză

Migrare `20261203140000_atlas_master_audit_e4_path_speed.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **55/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999623 · Curbură și accelerație laterală. Deducerea descompunerii accelerației, a plafonului de viteză în viraj și a distanței de frânare.
- 999625 · Traseu, heading și traiectorie. Același arc cu heading fix și variabil, limita de translație rezultată din viteza unghiulară și trecerile înainte și înapoi pentru profilarea vitezei. Exemplul avansat urmează după proba introductivă.

Laboratorul `path-speed-budget` calculează viteza, accelerația laterală, rotația șasiului și durata cu pornire și oprire din repaus. Au trecut **71/71 teste**, **41 de expresii KaTeX**, verificările limitelor între punctele de eșantionare, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Surse consultate: OpenStax pentru accelerație tangențială și normală, respectiv ghidul Road Runner 1.0 pentru constrângeri variabile. Modelul are limite independente și nu reprezintă cinematica roților unui robot anume. Validarea cu date măsurate rămâne deschisă.

Prerechizitele fiecărei lecții și cele două perechi de parcursuri comune 109/13 și 120/32 au fost verificate. Legăturile noi trimit la exemplul complementar și la laborator din spațiul curent.

## Lot E4/04 · Ipotezele regresiei în Pedro și Road Runner

Migrare `20261203150000_atlas_master_audit_e4_regression.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **57/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999626 · Pedro AutoTune. Deducerea pantei cu platou eronat, regresia în fereastra 10–80% și interpretarea termenilor din modelul de oprire. Fereastra și estimarea platoului au fost verificate în `ForesightTuner.java` la tagul Quickstart v3.0.2.
- 999629 · Road Runner Forward Ramp. Exemplu cu reziduu zero pe rampă și eroare în validare la accelerație zero. Deducerea efectului termenului omis, rangul datelor și conversia pantei. Etichetele și axele regresiei au fost verificate în `road-runner-ftc` v0.1.25.

Laboratoarele `regression-plateau` și `regression-ramp-bias` reutilizează ajustarea liniară a laboratorului de autonomie. Au trecut **73/73 teste**, **47 de expresii KaTeX**, 319 combinații de platou și perturbație, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Datele sunt sintetice. Rulările de validare pe robot rămân deschise.

Prerechizitele din ambele hărți și ordinea din perechile de parcursuri 109/13, 117/21 și 120/32 au fost verificate. Legăturile noi trimit la exemplul complementar și la laborator din spațiul curent.

## Lot E4/05 · Markeri și confirmarea checkpointului

Migrare `20261203160000_atlas_master_audit_e4_checkpoint.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **59/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999624 · Markeri. Exemplu cu marker programat înaintea trecerii măsurate, semantica `afterDisp` și `afterTime` verificată în Road Runner v1.0.1, diferența dintre parametrul Bézier și distanță, cu trimitere la condițiile Pedro.
- 999591 · Prima autonomie. Tabel pentru sosire, abatere, deadline și alunecare în pauză, cu exemple pentru momentul în care comanda spre parcare poate pleca.

Laboratorul `autonomy-checkpoint` compară profilul planificat cu progresul într-un model scalar cu întârziere, confirmare și deadline. Au trecut **74/74 teste**, **11 expresii KaTeX** din corpul lecțiilor, exemplul parametric numeric, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Modelul tratează poziția drept cunoscută exact și simplifică oprirea. Telemetria, heading-ul, eroarea estimatorului și alunecarea pe robot rămân de verificat pe teren.

Au fost verificate prerechizitele din ambele hărți și pozițiile din cele două perechi de parcursuri comune 109/13 și 120/32. Legăturile noi trimit la aplicația complementară și la laborator din spațiul curent.

## Lot E4/06 · Road Runner Actions, ordine și anulare

Migrare `20261203170000_atlas_master_audit_e4_action_race.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **61/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999545 · Road Runner Actions. Tabel pentru continuarea în aceeași iterație după timeout și exemplu cu ordinea copiilor din RaceAction. Semantica SequentialAction, ParallelAction și RaceAction este verificată în implementarea Road Runner v1.0.1.
- 999546 · Road Runner cancellation. Diferența dintre cerere, reacția software și oprirea fizică. Deducerea distanței de oprire într-un model cu reacție și decelerație constantă, cu protocol de probă și log.

Laboratorul `action-race-cleanup` afișează apelurile și comanda rămasă, cu și fără oprirea explicită. Au trecut **75/75 teste**, **10 expresii KaTeX**, două calcule de distanță, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Laboratorul simulează comanda și timerul, iar viteza și frânarea robotului rămân de măsurat.

Muchia Actions → Tuning și ordinea acestora din perechile 109/13, 117/21 și 120/32 au fost verificate în Global și InfotronX. Lecțiile trimit la aplicația complementară și la laboratorul din spațiul curent.

## Lot E4/07 · Pedro 3, progres și confirmarea sosirii

Migrare `20261203180000_atlas_master_audit_e4_pedro_end.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **63/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999541 · Pedro 3 Deep Dive. Proiecția pe un segment, abaterea laterală și distanța până la țintă, cu exemplu numeric. Explică tranziția FOLLOW → HOLD/IDLE și valoarea zero returnată de `distanceToEndpoint()` când tracker-ul lipsește.
- 999542 · Pedro 3 Constraints. Corectează descrierea finalizării în v3.0.2 și dezvoltă pragul strict al timerului, proiecția vitezei în HOLD și fereastra calculată din măsurători distincte. Include un tabel de timp și exerciții.

Laboratorul `pedro-endpoint-gate` compară timeout-ul cu confirmarea din cadre noi. Au trecut **76/76 teste**, verificarea KaTeX, exemplul numeric, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Laboratorul utilizează date sintetice și începe la primul calcul HOLD. Probele pe robot rămân deschise.

Coordonatele și muchiile vecine au fost verificate în Global și InfotronX. Deep Dive precedă Constraints în parcursurile 109/13, 117/21 și 120/32. Legăturile noi trimit la aplicația complementară și la laborator din spațiul curent.

## Lot E4/08 · Pose handoff și rotația field-centric

Migrare `20261203190000_atlas_master_audit_e4_pose_handoff.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **65/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999498 · Autonomous → TeleOp Pose Handoff. Caz cu 6 in deplasare după salvare, tabel de diagnostic și deducerea offsetului care păstrează heading-ul terenului după reset. Semantica `resetYaw()` a fost verificată în documentația FIRST pentru Universal IMU.
- 999566 · Kinematics & Coordinate Transforms. Deducerea erorii de comandă prin compunerea rotațiilor, cu exemplu la 10° și legătura dintre navigarea spre o țintă fixă și schimbarea originii.

Laboratorul `pose-handoff-frames` compară vectorul spre marcaj și direcția stickului. Au trecut **77/77 teste**, **27 de expresii KaTeX**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Probele pe robot rămân deschise.

Coordonatele, muchiile vecine și pozițiile din roadmap au fost verificate în ambele spații. Lecțiile trimit una la alta în text și la laboratorul din spațiul curent.

## Lot E4/09 · Pinpoint și diagnosticul localizării înainte de tuning

Migrare `20261203200000_atlas_master_audit_e4_pinpoint.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **67/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999496 · Pinpoint V2. Deducerea semnelor offseturilor din mișcarea la rotație și a erorii de teren prin integrarea proiecțiilor. Exemplul explică abaterea de la 90° și 180° și compensarea ei la 360°. Convențiile au fost verificate în ghidul goBILDA 0001 și documentația Pedro.
- 999497 · Pedro Pathing. Deducerea distanței fizice la un endpoint cu scară incorectă și probă separată pentru scară, offseturi și control. Include comparația dintre eroarea raportată și măsurarea independentă pe teren.

Laboratorul `pinpoint-offset-scale` separă rotația de translație. Au trecut **78/78 teste**, **31 de expresii KaTeX**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Modelele sunt idealizate, iar probele pe robot rămân deschise.

Coordonatele și muchiile vecine au fost verificate în ambele spații. Pinpoint precedă lecția de Follower în parcursurile 102/6, 114/18 și 120/32. Ambele lecții trimit una la alta în text și la laboratorul din spațiul curent.

## Lot E4/10 · Replanificare, coridor și referință în timp

Migrare `20261203210000_atlas_master_audit_e4_replan.sql`. Două lecții existente aprofundate în Global și InfotronX. Progres cumulativ **69/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999543 · Pedro 3 AutoTune, Debugging și Dynamic Pathing. Deducerea distanței de la centrul obstacolului la segment, cazul segmentului degenerat și exemplul în care un start nou schimbă marja de la +1 la −3 in.
- 999544 · Road Runner 1.0.x. Separarea erorii inițiale de geometrie și urmărirea unei traiectorii în timp. Exemplu pentru același endpoint cu două starturi și viteze deduse prin regula lanțului. API-ul TimeTrajectory 1.0.1 și ghidul de urmărire au fost verificate.

Laboratorul `route-replan-clearance` compară coridorul geometric cu referința temporală. Au trecut **79/79 teste**, **39 de expresii KaTeX**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Laboratorul ilustrează un segment cu obstacol fix și profil cubic didactic. Probele pe robot rămân deschise.

Coordonatele, muchiile vecine și pozițiile din parcursurile 109/13, 117/21 și 120/32 au fost verificate în Global și InfotronX. Lecțiile trimit la aplicația complementară și la laborator din spațiul curent.

## Lot E4/11 · Tangenta Bézier și întoarcerea pe aceeași linie

Migrare `20261203220000_atlas_master_audit_e4_tangent.sql`. Lecția 999630 a fost aprofundată în Global și InfotronX. Progres cumulativ **70/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**. Toate lecțiile inventariate în E4 au acum o primă revizie.

Lecția deduce derivata pătratică, compară capătul cu derivată nulă și întoarcerea în interior și leagă tangenta geometrică de heading și de continuitatea la îmbinare. Laboratorul `bezier-tangent-reversal` urmărește poziția și derivata semnată. Au trecut **80/80 teste**, **20 de expresii KaTeX**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Probele pe robot rămân deschise.

Coordonatele, muchiile vecine și pozițiile din parcursurile 109/13, 117/21 și 120/32 au fost verificate în Global și InfotronX. Lecția trimite la continuitate și la laborator din spațiul curent.

## Lot E5/12 · HuskyLens, evaluare și timp de confirmare

Migrare `20261203230000_atlas_master_audit_e5_huskylens.sql`. Lecțiile 999499 și 999500 au fost aprofundate în Global și InfotronX. Progres cumulativ **72/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999499 · HuskyLens în FTC. Separă evaluarea de training și calculează precizia și rata de detecție dintr-un tabel cu două clase și probe goale. Procedura Learn Multiple a fost verificată în ghidul FIRST.
- 999500 · Robust HuskyLens Detection. Deducerea timpului minim de confirmare și diferența dintre contorul de citiri, persistență și deadline. Laboratorul `husky-confirmation-deadline` compară o reflexie scurtă, o reflexie persistentă și fallback-ul.

Au trecut **81/81 teste**, **12 expresii KaTeX**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Datele laboratorului sunt sintetice. Probele pe robot rămân deschise.

Coordonatele, muchia dintre lecții și ordinea în parcursurile 103/7, 115/19 și 120/32 au fost verificate în Global și InfotronX.

## Lot E5/13 · HSV, distanță circulară și măști de culoare

Migrare `20261204000000_atlas_master_audit_e5_hue.sql`. Lecțiile 999504 și 999594 au fost aprofundate în Global și InfotronX. Progres cumulativ **74/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999504 · VisionPortal & OpenCV. Intervalele incluse ale măștii roșii, pragurile S și V și integrarea în procesorul existent.
- 999594 · Matematica senzorului de culoare. Deducerea distanței circulare și exemplu cu două citiri aproape neutre. Capitolul 6 Vision include lecția ca pas opțional după VisionPortal în ambele spații.

Laboratorul `hue-circular-mask` compară diferența liniară, diferența circulară și trecerea prin mască. Au trecut **82/82 teste**, **10 expresii KaTeX**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Pragurile sunt didactice. Probele cu imagini de pe robot rămân deschise.

## Lot E5/14 · Limelight, heading de teren și erori corelate

Migrare `20261204010000_atlas_master_audit_e5_shared_yaw.sql`. Lecțiile 999501 și 999505 au fost aprofundate în Global și InfotronX. Progres cumulativ **76/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999501 · Limelight 3A. Două orientări fizice pentru a determina semnul și offsetul yaw, verificare pe o a treia direcție și un protocol staționar de diagnostic pentru MegaTag2.
- 999505 · Vision + Odometry Fusion. Deducerea termenului de covarianță, exemplu cu dispersii egale și măsurarea erorilor pereche față de teren.

Laboratorul `vision-shared-uncertainty` compară covarianța zero cu erori corelate. Au trecut **83/83 teste**, **27 de expresii KaTeX**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Modelul este scalar și idealizat. Probele cu camera și odometria pe robot rămân deschise.

Coordonatele, muchiile vecine și pozițiile din parcursurile 103/7, 115/19 și 120/32 au fost verificate în ambele spații. Lecțiile trimit una la alta în text și la laborator din spațiul curent.

## Lot E5/15 · Filtru complementar și timpul observației

Migrare `20261204020000_atlas_master_audit_e5_heading_delay.sql`. Lecțiile 999553 și 999693 au fost aprofundate în Global și InfotronX. Progres cumulativ **78/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**. Toate lecțiile inventariate în E5 au acum o primă revizie.

- 999553 · Complementary Filter. Deducerea erorii staționare după corecție și separarea derivei gyro de latența unui reper.
- 999693 · Stand panoramic cu Limelight. Exemplu de măsurare cu marker fix și rotație manuală, alinierea unghiurilor la timpul capturii și interpolarea encoderului.

Laboratorul `complementary-heading-delay` compară integrarea gyro, corecția cu observația veche și transportul în prezent. Au trecut **84/84 teste**, **35 de expresii KaTeX**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Modelul presupune rotație uniformă și observare periodică. Probele pe robot și verificarea codului de integrare a standului rămân deschise.

Coordonatele, muchiile vecine și pozițiile din roadmap au fost verificate în ambele spații. Lecțiile trimit la aplicația complementară și la laborator din spațiul curent.

## Lot E3 · Inversarea sensului și profilul asimetric

Migrare `20261204030000_atlas_master_audit_e3_asymmetric_profile.sql`. Lecțiile 999516 și 999519 au fost aprofundate în Global și InfotronX. Progres cumulativ **80/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999516 · Slew Rate Limiting. Derivarea unui pas care frânează până la zero, apoi accelerează în sens opus. Exemplu comparat cu limitarea algebrică.
- 999519 · Motion Profiles. Deducerea vitezei de vârf pentru limite diferite de accelerație și frânare. Exemplu de țintă nouă cu distanță insuficientă pentru oprire.

Laboratorul `asymmetric-motion-profile` compară inversarea și profilul de poziție. Au trecut **85/85 teste**, **31 de expresii KaTeX**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Probele pe robot rămân deschise.

Coordonatele, muchiile vecine și ordinea în parcursurile 101/5, 114/18, 120/32 și 121/33 au fost verificate în ambele spații. Lecțiile trimit la aplicația complementară și la laborator din spațiul curent.

## Lot E3 · Monitorizarea curentului și confirmarea unui blocaj

Migrare `20261204040000_atlas_master_audit_e3_intake_current.sql`. Lecțiile 999512 și 999517 au fost aprofundate în Global și InfotronX. Progres cumulativ **82/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999512 · Intake Jam Detection. Au fost adăugate alinierea observată a măsurărilor și un exemplu de confirmare la limita ferestrei. A fost corectată și o formulare specifică echipei.
- 999517 · Current-Aware Motor Control. Deducerea RMS ponderat cu durata, comparație la același curent mediu și limitele citirilor FTC host.

Laboratorul `intake-current-persistence` compară curentul efectiv cu verdictul detectorului. Au trecut **86/86 teste**, **4 expresii KaTeX noi**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Modelul este idealizat. Probele pe robot rămân deschise.

Coordonatele, muchia și pozițiile în parcursurile 104/8, 116/20 și 120/32 au fost verificate în ambele spații. Lecțiile trimit una la alta în text și la laborator din spațiul curent.

## Lot E3 · Homing și prioritatea evenimentelor

Migrare `20261204050000_atlas_master_audit_e3_homing_priority.sql`. Lecțiile 999570 și 999576 au fost aprofundate în Global și InfotronX. Progres cumulativ **84/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999570 · Mechanism State Machines. Tabel pentru STOP simultan cu confirmarea originii și separarea între comanda actuatorului și evenimentul de reset.
- 999576 · Homing și limite. Cronologia contactului instabil, polaritatea citirii brute și estimarea distanței de oprire înaintea confirmării.

Laboratorul `homing-contact-priority` compară comanda și evenimentele la contact și STOP. Au trecut **87/87 teste**, **11 expresii KaTeX noi**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Probele pe robot rămân deschise.

Coordonatele, muchiile vecine și pozițiile lecțiilor au fost verificate în ambele spații. Lecțiile trimit una la alta în text și la laborator din spațiul curent.

## Lot E2 și E6 · Integrale de contur și yaw acumulat

Migrare `20261204060000_atlas_master_audit_contour_imu.sql`. Lecțiile 999686 și 999478 au fost aprofundate în Global și InfotronX. Progres cumulativ **86/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**. Toate cele opt lecții E2 au primit completări și sunt în revizie.

- 999686 · Integrale de contur. Deducerea părților reală și imaginară din forma polară, indicele de înfășurare și diferența dintre o singularitate în interiorul cercului și una pe arc.
- 999478 · IMU și orientarea robotului. Eroarea de heading față de țintă, rotația totală recuperată din citiri, ambiguitatea la eșantionare și efectul resetării reperului.

Laboratorul existent `contour` compară unghiul principal și rotația continuă când centrul cercului se deplasează. Au trecut **88/88 teste**, **29 de expresii de lecție în KaTeX**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Verificarea codurilor existente și probele IMU fizice rămân deschise.

Parcursurile și muchiile vecine au fost verificate în ambele spații. Legătura interdisciplinară este disponibilă în textul lecțiilor și în laborator.

## Lot E6 · Motor DC, semnale A/B și estimarea vitezei

Migrare `20261204070000_atlas_master_audit_encoder_velocity_window.sql`. Lecțiile 999473 și 999485 au fost aprofundate în Global și InfotronX. Progres cumulativ **88/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999473 · Motoare DC. Traseul comenzii și cel al feedback-ului, tabel de diagnostic și protocol care compară estimări calculate din același log. Titlul despre alegerea comenzii a fost rescris neutru.
- 999485 · Encodere. Secvențele A/B, determinarea semnului, deducerea erorii de cuantizare față de viteza medie și efectul ferestrei de măsurare la o oprire.

Laboratorul `encoder-velocity-window` simulează contorul și estimarea vitezei pentru două sensuri și ferestre între 20 și 300 ms. Au trecut **89/89 teste**, **16 expresii KaTeX ale lecțiilor**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Probele pe robot și revizia integrală a codurilor existente rămân deschise.

Muchia Motor–Encoder, coordonatele și pozițiile în parcursuri au fost verificate în ambele spații. Lecțiile trimit una la alta în text și la laborator din spațiul curent.

## Lot E6 · Gamepad și vizibilitatea evenimentelor în telemetrie

Migrare `20261204080000_atlas_master_audit_gamepad_event_visibility.sql`. Lecțiile 999475 și 999476 au fost aprofundate în Global și InfotronX. Progres cumulativ **90/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999475 · Gamepad. Detecția discretă a frontului, efectul poziției apăsării între probe, exemplu pentru eliberarea ratată și precizarea că un toggle reacționează la frontul detectat.
- 999476 · Telemetry și debugging. Cronologia unui eveniment care nu apare în câmpul de stare, contorul persistent, momentul ultimului front și verificarea acceptării comenzii de către subsistem.

Laboratorul `gamepad-event-visibility` compară starea disponibilă în SDK, probele OpMode și cadrajul de telemetrie într-un model idealizat. Au trecut **90/90 teste**, **5 expresii KaTeX ale lecțiilor**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Probele pe Driver Station cu hardware real și revizia integrală a codurilor existente rămân deschise.

Coordonatele, muchiile vecine și pozițiile din parcursuri au fost verificate în ambele spații. Legătura dintre lecții este disponibilă în text și în laborator.

## Lot E6 · Bulk caching și vârsta datelor

Migrare `20261204090000_atlas_master_audit_bulk_cache_freshness.sql`. Lecțiile 999491 și 999492 au fost aprofundate în Global și InfotronX. Progres cumulativ **92/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999491 · REV Lynx Bulk Caching. Cronologia a două Hub-uri când unul păstrează o captură veche, consecința în odometrie și evidența separată a iterațiilor și achizițiilor.
- 999492 · Data Validity & Freshness. Timpul real al probei, prag inclusiv și deducerea unui buget de vârstă din deplasarea maximă admisă.

Laboratorul `bulk-cache-freshness` permite omiterea invalidării pe un Hub și separă poziția raportată de vârsta probei și la repaus. Au trecut **91/91 teste**, **10 expresii KaTeX ale lecțiilor**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Probele pe două Hub-uri reale și revizia integrală a codurilor existente rămân deschise.

Coordonatele, muchiile vecine și pozițiile din parcursuri au fost verificate în ambele spații. Lecțiile trimit una la alta în text și în laborator.

## Lot E6 · Perioada buclei și gruparea depășirilor

Migrare `20261204100000_atlas_master_audit_loop_overrun_clusters.sql`. Lecțiile 999524 și 999494 au fost aprofundate în Global și InfotronX. Progres cumulativ **94/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999524 · FTC Runtime. Două secvențe cu distribuții identice și serii diferite de depășiri. Calculul diferenței dintre începuturile iterațiilor și al lungimii maxime a unei serii.
- 999494 · Experimentation & Reproducibility. Comparație A/B/A pe rulări, convenția p95, prag declarat înainte de probă și coloane CSV care păstrează ordinea.

Laboratorul `loop-overrun-clusters` compară întârzieri izolate și grupate, cu buget reglabil. Au trecut **92/92 teste**, **9 expresii KaTeX ale lecțiilor**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Probele pe Control Hub și revizia integrală a codurilor existente rămân deschise.

Coordonatele, muchiile vecine și pozițiile din parcursuri au fost verificate în ambele spații. Lecțiile trimit una la alta în text și în laborator.

## Lot E6 · OpModes și timpul unei stări

Migrare `20261204110000_atlas_master_audit_state_entry_vs_schedule.sql`. Lecțiile 999471 și 999481 au fost aprofundate în Global și InfotronX. Progres cumulativ **96/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999471 · OpModes. Diferența dintre trecerea unui prag temporal și prima iterație care poate acționa.
- 999481 · State machines. Fereastra globală, durata minimă de la intrare și tratamentul etapelor expirate.

Laboratorul `state-entry-vs-schedule` compară cele două reguli pentru același semnal și aceeași pauză. Au trecut **93/93 teste**, **6 expresii KaTeX ale lecțiilor**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Probele pe Control Hub și revizia integrală a codurilor existente rămân deschise.

Coordonatele, muchiile vecine și pozițiile din parcursuri au fost verificate în ambele spații. Lecțiile trimit una la alta în text și în laborator.

## Lot E6 · Mecanum field-centric și cadre de coordonate

Migrare `20261204120000_atlas_master_audit_mecanum_coordinate_frames.sql`. Lecțiile 999479 și 999527 au fost aprofundate în Global și InfotronX. Progres cumulativ **98/149 lecții modificate**, **0/149 validate integral**, **2/13 probleme închise**.

- 999479 · Mecanum drive. Deducerea rotației inverse prin proiecții pe axele șasiului și testul de strafe la heading ±90°.
- 999527 · Navigation Types. Exemplu calculat pentru transformarea unui punct și a unui vector între teren și robot, formula inversă și rolul unităților Pose2D.

Laboratorul `field-robot-point-vector` compară o țintă fixă și o comandă de direcție în timp ce utilizatorul mută și rotește șasiul. Au trecut **94/94 teste**, **25 expresii KaTeX ale lecțiilor**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Probele pe robot și revizia integrală a codurilor existente rămân deschise.

Coordonatele, muchiile vecine și pozițiile din parcursuri au fost verificate în ambele spații. Lecțiile trimit una la alta în text și în laborator.

## Lot E6 · Calibrare analogică și validarea între capete

Migrare `20261204130000_atlas_master_audit_analog_calibration_validation.sql`. Lecțiile 999477 și 999528 au fost aprofundate în Global și InfotronX. Progres cumulativ **100/149 lecții modificate**, **49 fără rework** (42 în E6 și 7 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999477 · Senzori în FTC. Deducerea calibrării din fracția de cursă, verificare pe poziții interioare și protocol cu probe de referință din ambele sensuri.
- 999528 · FTC SDK Raw I/O. Conversia treptei de cuantizare din volți în grade, ipotezele limitei de jumătate de treaptă și comparația cu eroarea mapării.

Laboratorul `analog-calibration-validation` modelează abaterea la mijloc, cuantizarea și verificarea toleranței pe nouă poziții de referință. Au trecut **95/95 teste**, **30 expresii KaTeX în cele patru completări**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Probele pe Hub cu un senzor și revizia integrală a fragmentelor Java rămân deschise.

Muchia dintre lecții, relațiile vecine și pozițiile din parcursuri au fost verificate în ambele spații. Lecțiile trimit una la alta în text și în laborator.

## Lot E6 · HardwareMap, porturi de motor și feedback

Migrare `20261204140000_atlas_master_audit_motor_port_mapping.sql`. Lecțiile 999472 și 999483 au fost aprofundate în Global și InfotronX. Progres cumulativ **102/149 lecții modificate**, **47 fără rework** (40 în E6 și 7 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999472 · HardwareMap. Traseul nume–Hub–port–roată, cazuri de diagnostic când INIT reușește și verificarea portului prin contractul SDK 12.
- 999483 · Cablarea FTC. Două conexiuni inversate care lasă telemetria aparent corectă și probă de feedback independentă de comanda motorului.

Laboratorul `motor-port-mapping` permite inversarea independentă a numelor configurate, a cablurilor de putere și a cablurilor de encoder. Au trecut **96/96 teste**, **26 expresii KaTeX în cele patru completări**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Probele pe Hub cu un șasiu și revizia integrală a fragmentelor Java rămân deschise.

Muchia dintre lecții, relațiile vecine și pozițiile din parcursuri au fost verificate în ambele spații. Lecțiile trimit una la alta în text și în laborator.

## Lot E6 · Worker, vârsta rezultatului și revizia țintei

Migrare `20261204150000_atlas_master_audit_worker_result_age.sql`. Lecțiile 999547 și 999548 au fost aprofundate în Global și InfotronX. Progres cumulativ **104/149 lecții modificate**, **45 fără rework** (38 în E6 și 7 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999547 · Threads în FTC. Diferența dintre durata calculului și vârsta la final sau la consum. Comparație între FIFO și o singură probă în așteptare, înlocuită de ultima probă disponibilă.
- 999548 · Shared State. Verificarea sesiunii, secvenței, vârstei și reviziei țintei înainte de aplicare. Exemplu cu un rezultat proaspăt pentru ținta anterioară și probă A → B → A.

Laboratorul `worker-result-age` compară lungimea cozii, vârsta la finalizare și rezultatele acceptate când se schimbă ținta. Au trecut **97/97 teste**, **22 expresii KaTeX în cele patru completări**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Măsurătorile pe Hub și revizia integrală a fragmentelor Java rămân deschise.

Muchia dintre lecții, relațiile vecine și pozițiile din parcursuri au fost verificate în ambele spații. Lecțiile trimit una la alta în text și în laborator.

## Lot E6 · Watchdog local și rearmare după revenirea datelor

Migrare `20261204160000_atlas_master_audit_watchdog_rearm.sql`. Lecțiile 999514 și 999577 au fost aprofundate în Global și InfotronX. Progres cumulativ **106/149 lecții modificate**, **43 fără rework** (36 în E6 și 7 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999514 · Runtime Safety & Watchdogs. Diferența dintre termenul heartbeatului, detecția efectivă în buclă și oprirea comandată sau observată fizic. Exemplu cu un termen de 80 ms și detecție abia la 140 ms.
- 999577 · Oprire, restart și reluare. Tabel pentru recuperarea datelor, neutru observat și o apăsare nouă. Explică prioritatea STOP și revalidarea contextului.

Laboratorul `watchdog-rearm` compară termenul, prima verificare după pauză și reluarea cu sau fără rearmare explicită. Au trecut **98/98 teste**, **8 expresii KaTeX în cele două copii ale completărilor cu formule**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Măsurătorile pe Hub și revizia integrală a fragmentelor Java rămân deschise.

Relațiile vecine și pozițiile din parcursuri au fost verificate în ambele spații. Lecțiile trimit una la alta în text și în laborator.

## Lot E6 · Servo, confirmarea poziției și feedback proaspăt

Migrare `20261204170000_atlas_master_audit_servo_arrival_feedback.sql`. Lecțiile 999474 și 999511 au fost aprofundate în Global și InfotronX. Progres cumulativ **108/149 lecții modificate**, **41 fără rework** (35 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999474 · Servos în FTC. Diferența dintre comanda de poziție, timpul estimat de deplasare și confirmarea fizică înainte de un pas dependent.
- 999511 · Axon MAX MK2. Fereastra de confirmare în toleranță, reset la absența probelor proaspete și logarea motivului.

Laboratorul `servo-arrival-feedback` compară timerul cu confirmarea analogică într-un model cu viteză reglabilă, cursă limitată și întrerupere a probelor. Au trecut **99/99 teste**, **16 expresii KaTeX în cele patru completări**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Calibrarea și măsurătorile pe banc, precum și revizia integrală a fragmentelor Java, rămân deschise.

Muchia dintre lecții, relațiile vecine și pozițiile din parcursuri au fost verificate în ambele spații. Lecțiile trimit una la alta în text și în laborator.

## Lot E6 · Cerințele unui grup secvențial și revenirea comenzii implicite

Migrare `20261204180000_atlas_master_audit_command_group_requirements.sql`. Lecțiile 999536 și 999539 au fost aprofundate în Global și InfotronX. Progres cumulativ **110/149 lecții modificate**, **39 fără rework** (33 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999536 · Command Architecture. Alegerea între rezervarea șasiului până la final și eliberarea lui după aliniere, cu condiție de finalizare și diagnostic pe iterații.
- 999539 · FTCLib Command-Based. Reuniunea cerințelor, diferența dintre inițializare și execuție pentru comanda implicită și efectul unei întreruperi asupra copilului activ.

Laboratorul `command-group-requirements` compară o secvență cu două comenzi programate separat. Au trecut **100/100 teste**, **6 expresii KaTeX în cele două copii ale completărilor cu formule**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Proba într-un OpMode pasiv pe Hub și revizia integrală a fragmentelor Java rămân deschise.

Muchia dintre lecții, relațiile vecine și pozițiile din parcursuri au fost verificate în ambele spații. Lecțiile trimit una la alta în text și în laborator.

## Lot E6 · Contendența unui lock și vârsta snapshotului

Migrare `20261204190000_atlas_master_audit_lock_snapshot_freshness.sql`. Lecțiile 999549 și 999550 au fost aprofundate în Global și InfotronX. Progres cumulativ **112/149 lecții modificate**, **37 fără rework** (31 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999549 · Mutex, Semaphore și Deadlock. Timpii cererii, achiziției și eliberării pentru un lock ținut de worker. Diferența dintre așteptare și omiterea unei citiri opționale.
- 999550 · Producer–Consumer & ExecutorService. Vârsta calculată de la captură, copia coerentă înainte de lucru și decizia de fallback pentru un rezultat expirat.

Laboratorul `lock-snapshot-freshness` compară verificările amânate de lock cu citirea dintr-un snapshot imuabil publicat atomic. Au trecut **101/101 teste**, **12 expresii KaTeX în cele patru completări**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Măsurătorile pe Hub și revizia integrală a fragmentelor Java rămân deschise.

Muchia dintre lecții, relațiile vecine și pozițiile din parcursuri au fost verificate în ambele spații. Lecțiile trimit una la alta în text și în laborator.

## Lot E6 · Loguri cu ordine explicită și replay al tranzițiilor

Migrare `20261204200000_atlas_master_audit_replay_event_order.sql`. Lecțiile 999530 și 999569 au fost aprofundate în Global și InfotronX. Progres cumulativ **114/149 lecții modificate**, **35 fără rework** (29 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999530 · RobotLog & Match Diagnostics. Timpul monoton, timpul afișat și secvența ownerului. Schema minimă pentru reproducerea unui incident cu timestampuri egale.
- 999569 · Simulation & Offline Testing. Replay cu stare inițială și intrări ordonate. Verificarea tranzițiilor surprinde o activare tranzitorie chiar și când starea finală coincide.

Laboratorul `replay-event-order` compară ordinea înregistrată cu o reconstrucție greșită când evenimentele au același timp afișat. Au trecut **102/102 teste**, **4 expresii KaTeX în cele două copii ale completării cu formule**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Proba cu un log real pe Hub și revizia integrală a fragmentelor Java rămân deschise.

Relațiile vecine și pozițiile din parcursuri au fost verificate în ambele spații. Lecțiile trimit una la alta în text și în laborator.

## Lot E6 · Vârfuri de telemetrie și dovezi măsurabile

Migrare `20261204210000_atlas_master_audit_telemetry_peak_window.sql`. Lecțiile 999484 și 999515 au fost aprofundate în Global și InfotronX. Progres cumulativ **116/149 lecții modificate**, **33 fără rework** (27 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999484 · FTC Dashboard. Diferența dintre ultima probă raportată, maximul pe fereastră și momentul măsurării maximului.
- 999515 · FTC Research Methodology. Comparație între două serii de afișare obținute dintr-o singură captură și delimitarea concluziilor despre mecanism.

Laboratorul `telemetry-peak-window` compară ultima probă cu maximul pe fereastră, folosind aceeași serie de control. Au trecut **103/103 teste**, **10 expresii KaTeX în cele două copii ale completării cu formule**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Proba de achiziție și export pe Hub și revizia integrală a fragmentelor Java rămân deschise.

Relațiile vecine și pozițiile din parcursuri au fost verificate în ambele spații. Lecțiile trimit una la alta în text și în laborator.

## Lot E6 · Classpath-uri Gradle și furnizorii unei clase

Migrare `20261204220000_atlas_master_audit_gradle_classpath_providers.sql`. Lecțiile 999531 și 999532 au fost aprofundate în Global și InfotronX. Progres cumulativ **118/149 lecții modificate**, **31 fără rework** (25 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999531 · Gradle & Maven. Selecția independentă a versiunii la compilare și rulare, cu două rapoarte `dependencyInsight`.
- 999532 · Dependency Conflicts. Excludere pe căi distincte, verificarea clasei în JAR sau AAR și diferența dintre unicitate și compatibilitate binară.

Laboratorul `gradle-classpath-providers` compară selecția versiunii și numărul furnizorilor aceleiași clase. Au trecut **104/104 teste**, verificarea formulei KaTeX, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Cinci scenarii au fost confirmate separat cu Gradle 8.14.3 pe un depozit Maven local sintetic, cu configurații explicite și JAR-uri inspectate pentru clasa duplicată. Verificarea într-un build Android FTC rămâne deschisă.

Muchia dintre lecții, relațiile vecine și pozițiile din parcursuri au fost verificate în ambele spații. Lecțiile trimit una la alta în text și în laborator.

## Lot E6 · Referințe Java și scrierea comenzilor pe servo

Migrare `20261204230000_atlas_master_audit_servo_command_ownership.sql`. Lecțiile 999470 și 999480 au fost aprofundate în Global și InfotronX. Progres cumulativ **120/149 lecții modificate**, **29 fără rework** (23 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999470 · Bazele Java pentru FTC. Identitatea referințelor, identificarea canalului prin controler și port, plus un exemplu cu două servo-uri.
- 999480 · Arhitectura codului FTC. Dashboard și gamepad ca surse de ținte, validarea perechii înainte de scriere și comanda rămasă în cazul unei scrieri suplimentare.

Laboratorul `servo-command-ownership` compară comenzile dintr-un ciclu pe cele două canale. Au trecut **105/105 teste**, verificarea formulei KaTeX, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Exemplul `HoodPair` a trecut șase verificări cu un stub Java pentru servo. Proba cu un Hub și două servo-uri calibrate rămâne deschisă.

Muchia dintre lecții și pozițiile din parcursuri au fost verificate în ambele spații. Lecțiile trimit una la alta în text și în laborator.

## Lot E6 · De la TeamCode la OpMode-ul de pe Hub

Migrare `20261204233000_atlas_master_audit_deploy_checkpoint.sql`. Lecțiile 999032 și 999469 au fost aprofundate în Global și InfotronX. Progres cumulativ **122/149 lecții modificate**, **27 fără rework** (21 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999032 · Introducere în programarea FTC. Exemplul Deploy Check arată în telemetrie ce versiune a OpMode-ului rulează după INIT.
- 999469 · Android Studio. Diagnostic pe etape pentru un build eșuat, o instalare pe alt Hub și un OpMode care lipsește din listă.

Laboratorul `ftc-deploy-checkpoint` separă APK-ul construit, versiunea instalată pe fiecare Hub și versiunea observată după INIT. Au trecut **106/106 teste**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Exemplul Java a fost verificat cu stub-uri pentru ordinea apelurilor și adnotare. Proba completă cu Android Studio, Hub și Driver Station rămâne deschisă.

Muchia dintre lecții și ordinea lor în parcursurile comune au fost verificate în ambele spații. Lecțiile trimit una la alta în text și în laborator.

## Audit didactic · Cum se citesc și se reconstruiesc formulele

Feedbackul testerilor din 5 decembrie 2026 indică două blocaje. Unele notații rămân neclare la prima apariție, iar unele formule sunt date fără pașii de care cititorul are nevoie ca să le poată reconstrui. Verificarea acoperă matematica și fizica, inclusiv formulele folosite în control, autonomie, localizare și senzori.

### Criterii de revizie

1. Pornește de la întrebarea concretă. Arată ce se măsoară sau se calculează și ce schimbare ar trebui să observe cititorul.
2. La prima apariție, citește formula în cuvinte. Definește simbolurile, indicii, reperele, semnul și unitățile, inclusiv când aceeași literă are alt sens în altă lecție. De exemplu, `i` este un index într-o sumă, iar în `z = x + iy` este unitatea imaginară. Alege notații diferite când apar împreună.
3. Dedu fiecare formulă folosită în exerciții din definiția sau legea de la care pornește. Arată pașii dintre expresii, ipotezele și locul unde intervine aproximația. Pentru definiții și legi empirice, precizează ce reprezintă, când se aplică și verifică printr-un exemplu. Când demonstrația depinde de materie avansată, dă întâi ideea și leagă demonstrația completă ca aprofundare.
4. Adaugă un exemplu numeric cu unități și o întrebare de transfer în care schimbi o singură condiție. Dacă un tester poate reproduce formula, dar se blochează când schimbi datele, notează pasul lipsă și completează-l în lecție.
5. Leagă lecția, fișa de formule și laboratorul. Un tester trebuie să poată explica ce controlează, să anticipeze ce se va întâmpla și să justifice rezultatul. Verifică Global, InfotronX, KaTeX și utilizarea pe mobil.

### Laboratoare de matematică

| Prioritate | Temă | Experiment și explicație |
| --- | --- | --- |
| Prima rundă | Integrala definită · 999592 | Publicat. Mută capetele și schimbă numărul de dreptunghiuri. Explică `a`, `b`, `f(x)`, `dx`, `Δx` și diferența dintre acumulare cu semn și arie geometrică. |
| Prima rundă | Lungime de arc · 999619 | Publicat. Explicația existentă pornește de la Pitagora. Completarea deduce rolul modulului în pasul parametrului la întoarcere. În `autonomy` poți compara aproximările cu un număr diferit de coarde. |
| Prima rundă | Numere complexe și contur · 999686 | Publicat. Explică punctul `z = x + iy`, rotația prin `i` și deduce `dz = z′(t)dt`. Laboratorul `contour` arată și partea reală, care poate fi nenulă când arcul este deschis. |
| Următoarea rundă | Derivată, Jacobian și Hessian · 999684 | Mută secanta către tangentă. Schimbă fiecare intrare a unei funcții și vezi coloana Jacobianului. Construiește apoi o derivată de ordinul doi din două pante apropiate. |
| Următoarea rundă | Vectori, matrice, Bézier și Hermite | Pornește cu proiectarea pe o axă, rotația unui vector și interpolarea punctelor. Extinde laboratoarele de autonomie cu deducerea relațiilor de pantă, a condițiilor la capete și a coeficienților. |
| Următoarea rundă | Ecuații diferențiale și probabilități | Dedu pasul Euler din aproximația locală a derivatei și compară cu soluția exactă. Într-un laborator separat, schimbă distribuția și varianța unui senzor și compară efectul unui bias cu zgomotul de medie zero. |

### Laboratoare de fizică și electronică

| Temă | Experiment și explicație |
| --- | --- |
| Tensiune, curent, energie și PWM | Extinde `pwm` și `rl`. Pentru un rezistor, compară tensiunea medie, curentul RMS și puterea medie. Dedu încălzirea medie pornind de la puterea instantanee și marchează ce ipoteze se schimbă la motor. |
| Motor DC, inductanță și Back EMF | Extinde `back-emf` și `rl`. Dedu bilanțul de tensiuni și urmărește separat curentul, viteza și căderile de tensiune. Schimbă câte o mărime și arată ce se întâmplă imediat și în regim staționar. |
| Baterie și putere | Extinde `sag` și `power-sample-skew`. Compară tensiunea la borne cu tensiunea în gol și măsoară efectul sincronizării citirilor pentru produsul dintre tensiune și curent. |
| Rotație, inerție și transmisii | Extinde `flywheel` cu distribuția aceleiași mase la raze diferite. Dedu dependența de rază la pătrat din energia maselor în rotație. Definește raportul transmisiei înainte de a raporta inerția la celălalt arbore. |
| Măsurare și calibrare | Extinde `adc` și `analog-calibration-validation`. Compară cuantizarea, zgomotul, decalajul de zero și eroarea de calibrare. Cere utilizatorului să identifice care dintre ele se schimbă când crește rezoluția. |

### Alte audituri și verificări deschise

| Audit | Lucrări de continuat |
| --- | --- |
| Structură, harta conceptelor și editorial | Continuă A04–A11 după registrul de probleme. Verifică taxonomia, sensul relațiilor, lecțiile introductive absente din roadmap, referințele, ilustrațiile, paritatea și redundanța. Confirmă perechile de fragmente duplicate înainte de consolidare. |
| Cod și release | Continuă A02, A12 și A13. Identifică exemplele executabile, versiunile FTC SDK și dependențele. Compilează acolo unde există context complet și verifică contractele API. Clasificarea fișierului JKS rămâne la responsabilul de release, în KEY-01. |
| Validare pe robot | Colectează loguri pentru mecanisme, control, estimare și autonomie. Documentează condițiile, unitățile, versiunea codului și comparația cu modelul. Înregistrează separat verificarea offline și proba fizică. |
| Parcursuri mai avansate | Revizuiește golurile în Laplace, transformata Z, Fourier, eșantionare, Bode și Nyquist, probabilități și geometria reperelor SO/SE. Leagă fiecare aprofundare de o problemă din Atlas și de prerechizitele ei. |
| Impact și portofoliu FTC | Documentează feedbackul testerilor, rezultatele exercițiilor de transfer și studiile de caz cu date de pe robot. Verifică ediția manualului înainte de folosirea portofoliului la un eveniment. |

### Primul lot didactic · Integrala definită

Migrare `20261205014000_atlas_didactic_integral_notation.sql`. Lecția 999592 primește citirea formulei simbol cu simbol, trecerea de la dreptunghiuri la acumulare și un exemplu cu capetele inversate. Lecția trimite la fișa `definite-integral` și laboratorul `definite-integral-rectangles`. Au trecut **120/120 teste** și proba SQL cu rollback pentru Global și InfotronX. Validarea cu testeri a explicațiilor, următoarele loturi de matematică și laboratoarele de fizică rămân deschise.

### Al doilea lot didactic · Lungime și deplasare pe o curbă

Migrare `20261205015000_atlas_didactic_arc_contour.sql`, lecțiile 999619 și 999686. Deducerea lui `2πi` trece acum explicit prin sinus, cosinus și regula `i² = −1`. Deducțiile existente despre Simpson și numărul de înfășurări rămân în lecțiile lor. Au fost extinse două laboratoare existente. Cel de arc variază numărul de coarde, iar cel de contur explică schimbarea distanței față de origine în plus față de schimbarea direcției. Au trecut **120/120 teste** cu verificări noi în cazurile existente și proba SQL cu rollback pentru Global și InfotronX. Verificarea cu voluntarii rămâne deschisă.

## Lot E6 · Probe lipsă pe Driver Station

Migrare `20261204234000_atlas_master_audit_driver_telemetry_gap.sql`. Lecțiile 999572 și 999574 au fost aprofundate în Global și InfotronX. Progres cumulativ **124/149 lecții modificate**, **25 fără rework** (19 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999572 · Driver Station. Număr de probă și ID de sesiune pentru diagnosticarea unui afișaj care stă pe loc.
- 999574 · Comunicații FTC. Compararea logului local cu probele observate și diferența dintre probe lipsă și pachete pierdute.

Laboratorul `driver-station-telemetry-gap` compară o pauză de producere cu una de livrare. Au trecut **107/107 teste**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Muchia dintre lecții și ordinea lor în parcursurile comune au fost verificate în ambele spații. Captura pereche de pe Robot Controller și Driver Station rămâne de verificat pe banc.

## Lot E6 · Teste după actualizarea Driver Hub

Migrare `20261204235000_atlas_master_audit_driver_hub_update_matrix.sql`. Lecțiile 999573 și 999493 au fost aprofundate în Global și InfotronX. Progres cumulativ **126/149 lecții modificate**, **23 fără rework** (17 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999573 · Driver Hub. Procedură repetabilă de test pentru alocarea gamepadului și recepția intrării în OpMode.
- 999493 · REV Hardware Client. Inventarul versiunilor și matricea de comparație pentru actualizarea OS și a aplicației Driver Station.

Laboratorul `driver-hub-update-matrix` compară o actualizare simultană cu probe separate. Au trecut **108/108 teste**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Lecțiile trimit una la alta în text și în laborator. Pozițiile din parcursuri au fost verificate în ambele spații. Proba pe Driver Hub fizic cu versiuni suportate rămâne deschisă.

## Lot E6 · Momentele de citire în diagnosticul de putere

Migrare `20261204235500_atlas_master_audit_power_sample_skew.sql`. Lecțiile 999490 și 999529 au fost aprofundate în Global și InfotronX. Progres cumulativ **128/149 lecții modificate**, **21 fără rework** (15 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999490 · Power Diagnostics. Exemplu numeric în care căderea de tensiune este captată, iar curentul este citit după sfârșitul sarcinii.
- 999529 · LynxModule Deep Dive. Diferența dintre durata măsurată a unui apel, timpul probei din cache și citirile pe hub-uri diferite.

Laboratorul `power-sample-skew` arată efectul decalajului dintre citirile de tensiune și curent. Au trecut **109/109 teste**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Pozițiile din parcursuri au fost verificate în ambele spații. Proba cu loggerul pe un Hub fizic rămâne deschisă.

## Lot E6 · Cod activ după hot reload și APK instalat

Migrare `20261205000000_atlas_master_audit_sloth_reload_provenance.sql`. Lecțiile 999533 și 999534 au fost aprofundate în Global și InfotronX. Progres cumulativ **130/149 lecții modificate**, **19 fără rework** (13 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999533 · Sloth. Urmărirea marcajului de cod la upload, după încheierea OpMode-ului, după restart și după instalare completă.
- 999534 · Slothboard, FTC Dashboard și Panels. Separarea marcajului de cod, a valorii primite din browser și a rezultatului calculat în OpMode.

Laboratorul `sloth-reload-provenance` compară o schimbare eligibilă, o clasă pinned și o dependență. Au trecut **110/110 teste**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Muchia dintre lecții și ordinea în parcursurile comune au fost verificate în ambele spații. Proba Sloth și Slothboard pe un Hub fizic rămâne deschisă.

## Lot E6 · Cerințele Ivy și instanța Mechanism în NextFTC

Migrare `20261205001000_atlas_master_audit_ivy_mechanism_requirement_identity.sql`. Lecțiile 999537 și 999538 au fost aprofundate în Global și InfotronX. Progres cumulativ **132/149 lecții modificate**, **17 fără rework** (11 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999537 · Ivy. Conflict declarat printr-un requirement partajat, politică la egalitate și comportament la prioritate diferită.
- 999538 · NextFTC. Succesiunea de la instanța Mechanism înregistrată până la comenzile legate de gamepad, cu o probă fără actuatoare.

Laboratorul `ivy-mechanism-requirement-identity` compară o cheie comună cu două chei pentru același canal fizic. Au trecut **111/111 teste**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Cinci cazuri de lifecycle au trecut separat cu Ivy core 1.1.1 în Java. Muchia și ordinea din parcursurile comune au fost verificate în ambele spații. Integrarea NextFTC pe un Hub fizic rămâne deschisă.

## Lot E6 · Cine actualizează componentele și cum se măsoară expirarea

Migrare `20261205002000_atlas_master_audit_architecture_update_cadence.sql`. Lecțiile 999535 și 999540 au fost aprofundate în Global și InfotronX. Progres cumulativ **134/149 lecții modificate**, **15 fără rework** (9 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999535 · FTC Library Map. Harta apelurilor de actualizare pentru FSM, Ivy, NextFTC și Pedro, cu verificarea apelurilor duplicate.
- 999540 · FSM vs Ivy vs NextFTC vs FTCLib. Aceeași probă de expirare pentru arhitecturi diferite și diferența dintre timpul din contor și timpul măsurat.

Laboratorul `architecture-update-cadence` compară numărul de apeluri, perioada iterației și momentul de expirare. Au trecut **112/112 teste**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Pozițiile din parcursuri au fost verificate în ambele spații. Proba cu un OpMode instrumentat pe Hub rămâne deschisă.

## Lot E6 · Când se evaluează un rezultat din AUTO

Migrare `20261205003000_atlas_master_audit_decode_scoring_checkpoints.sql`. Lecțiile 999584 și 999587 au fost aprofundate în Global și InfotronX. Progres cumulativ **136/149 lecții modificate**, **13 fără rework** (7 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999584 · Competition Manual. Un exemplu de citare a sezonului, reviziei, secțiunii și excepției aplicabile tipului de eveniment.
- 999587 · Cum funcționează un meci FTC. Cronologie pentru finalul AUTO, momentul când o piesă îndeplinește criteriul și momentul de evaluare AUTO PATTERN.

Laboratorul `decode-scoring-checkpoints` folosește exemplul istoric DECODE TU32 și compară tranziția standard cu cea de la FIRST Championship. Au trecut **113/113 teste**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Lecțiile trimit una la alta în text și în laborator. Perechea nu avea pași în roadmap în niciunul dintre cele două spații la momentul verificării. Revizia completă a exemplelor pentru sezonul activ rămâne deschisă.

## Lot E6 · Alimentarea și legăturile sistemului de control

Migrare `20261205004000_atlas_master_audit_control_hub_link_isolation.sql`. Lecțiile 999585 și 999586 au fost aprofundate în Global și InfotronX. Progres cumulativ **138/149 lecții modificate**, **11 fără rework** (5 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999585 · Robotul FTC. Separarea cablului de alimentare XT30, a legăturii RS-485 și a porturilor de actuator pe fiecare hub.
- 999586 · FTC Control System. Trierea după conexiunea Driver Station, alimentarea modulului, detectare și configurație.

Laboratorul `control-hub-link-isolation` compară trei pierderi de alimentare sau comunicație cu efecte diferite asupra observațiilor. Au trecut **114/114 teste**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Lecțiile trimit una la alta în text și în laborator. Perechea nu avea pași în roadmap în niciunul dintre cele două spații la momentul verificării. Proba cu un Control Hub și un Expansion Hub pe banc rămâne deschisă.

## Lot E6 · Clasament, premii și locuri de avansare

Migrare `20261205005000_atlas_master_audit_ftc_advancement_slots.sql`. Lecțiile 999030 și 999588 au fost aprofundate în Global și InfotronX. Progres cumulativ **140/149 lecții modificate**, **9 fără rework** (3 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999030 · Introducere în FIRST. Cele trei tipuri de rezultate la primul eveniment și pagina oficială unde poți căuta avansarea.
- 999588 · Events & competiții FTC. Calcul fictiv cu date furnizate, total de avansare, departajarea prin premiu și distribuirea locurilor.

Laboratorul `ftc-advancement-slots` compară alocarea locurilor în exemplul istoric DECODE TU32. Au trecut **115/115 teste**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Lecțiile trimit una la alta în text și în laborator. Poziția lecției Introducere în FIRST a fost verificată în parcursul introductiv Global și InfotronX. Verificarea integrală a exemplelor pentru sezonul și evenimentul activ rămâne deschisă.

## Lot E6 · Replay pentru regresii de validare și diagnostic ESD

Migrare `20261205010000_atlas_master_audit_pr_sensor_replay_regression.sql`. Lecțiile 999513 și 999575 au fost aprofundate în Global și InfotronX. Progres cumulativ **142/149 lecții modificate**, **7 fără rework** (1 în E6 și 6 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999513 · GitHub PR Workflow. Aceleași intrări rulate înainte de PR, cu PR-ul și după revert, cu verificarea separată a APK-ului.
- 999575 · ESD în FTC. Diferența dintre repetarea valorii și repetarea probei, plus ce arată replay-ul despre reacția software.

Laboratorul `pr-sensor-replay-regression` compară o probă nouă, un duplicat și o valoare NaN. Au trecut **116/116 teste**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Într-un repository de probă, `git revert` a refăcut rezultatul de bază și a păstrat un commit ulterior fără legătură. Pozițiile din parcursuri au fost verificate în ambele spații. Verificarea cu un log fizic și build identificat rămâne deschisă.

## Lot E3 · Pulsul barierei optice și deadline-ul transferului

Migrare `20261205011000_atlas_master_audit_beam_polling_deadline.sql`. Lecțiile 999510 și 999571 au fost aprofundate în Global și InfotronX. Progres cumulativ **144/149 lecții modificate**, **5 fără rework** (1 în E6 și 4 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999510 · Shooter și Transfer Timing. Timp candidat, momentul confirmării, expirarea cererii și ce înseamnă o confirmare întârziată.
- 999571 · Beam-break. Citiri discrete și timp de stabilitate, cu cazuri de puls ratat, filtrat și confirmat târziu.

Laboratorul `beam-polling-deadline` compară semnalul, citirile, confirmarea și deadline-ul. Au trecut **117/117 teste**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Pozițiile în parcursuri au fost verificate în ambele spații. Proba de eșantionare și asociere cu cererile de transfer pe robot rămâne deschisă.

## Lot E3 · Compararea configurațiilor la calibrarea shooterului

Migrare `20261205012000_atlas_master_audit_shooter_calibration_blocks.sql`. Lecțiile 999520 și 999525 au fost aprofundate în Global și InfotronX. Progres cumulativ **146/149 lecții modificate**, **3 fără rework** (1 în E6 și 2 în E3), **0/149 validate integral**, **2/13 probleme închise**.

- 999520 · Shooter Mechanics. Comparație A/B în intervale comune de tensiune, cu ordine alternată și observații separate pentru intrarea piesei și rezultatul la țintă.
- 999525 · Shooter Calibration Lab. Un exemplu de paradox al lui Simpson cu numărători, procente pe condiții și o alocare egală a probelor.

Laboratorul `shooter-calibration-blocks` arată cum se schimbă clasamentul total când muți probe între două condiții ale bateriei. Au trecut **118/118 teste**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Fiecare lecție apare în trei parcursuri în fiecare spațiu. Proba cu serii A/B pe robot rămâne deschisă.

## Ultimul lot E3 și E6 · Axe de shooter, inerție și calendarul de reguli BIOBUZZ

Migrare `20261205013000_atlas_master_audit_final_flywheel_biobuzz.sql`. Lecțiile 999506, 999521 și 999589 au fost revizuite în Global și InfotronX. Progres cumulativ **149/149 lecții modificate**, **0 fără rework**, **0/149 validate integral**, **2/13 probleme închise**. Acest lot închide lista de lecții care mai aveau nevoie de rework.

- 999506 · Dual Independent Shooter & Backspin. Două viteze independente, două estimări ale unei viteze comune și ce ascunde media.
- 999521 · Flywheel Physics. Răspuns la impuls, inerție echivalentă și deducerea pătratului raportului de transmisie din energia de rotație.
- 999589 · BIOBUZZ. Actualizare din TU02 la TU12 (3 decembrie 2026), preload obligatoriu de patru POLLEN, pragurile RP regionale, G409/G411 și exercițiul la 61 s și 60 s pentru G410 și G426/G427.

Laboratorul `flywheel-axis-coupling` compară o perturbare pe axe independente cu aceeași perturbare pe ax comun. Au trecut **119/119 teste**, verificarea release-ului, build-ul web mobil și proba SQL cu rollback. Fiecare lecție de shooter are câte patru poziții în parcursuri în fiecare spațiu. BIOBUZZ nu are poziții în parcursuri în niciunul dintre cele două spații. Proba fizică pe cele două topologii și verificarea ediției manualului pentru fiecare eveniment rămân deschise.

## Al treilea lot didactic · Opt laboratoare de matematică și fizică

Laboratoarele sunt grupate în Matematică și Fizică și hardware în biblioteca de studiu. Fiecare explică simbolurile, deduce relația folosită și oferă o întrebare pentru un al doilea set de date. Am păstrat modelele idealizate și legăturile către lecțiile existente.

| Domeniu | Laborator | Verificare cheie |
| --- | --- | --- |
| Matematică | [Secantă și tangentă](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=derivative-secant-limit) | La parabolă, diferența dintre pantele secantei și tangentei este chiar pasul h. |
| Matematică | [Aproximația cu Jacobianul](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=jacobian-arm-local-error) | Pentru brațul la unghi fix, schimbarea lungimii este aproximată exact. O schimbare mare a unghiului introduce eroare. |
| Matematică | [Termenul mixt din Hessian](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=hessian-mixed-area) | Contribuția mixtă a ariei este ΔxΔy și dispare dacă una dintre schimbări este zero. |
| Matematică | [Alarme false și evenimente rare](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=sensor-base-rate) | Un senzor ipotetic cu sensibilitate de 90% dă aproximativ 32% alarme corecte în scenariul inițial. |
| Fizică | [PWM și încălzirea rezistorului](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=pwm-resistor-heating) | La aceeași tensiune medie, modelul inițial dă 12 W pentru PWM și 6 W pentru tensiunea constantă. |
| Fizică | [Unghiul forței și cuplul](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=lever-force-projection) | La 90° și −90° cuplurile au aceeași mărime și semne opuse. La 180° cuplul este zero. |
| Fizică | [Distribuția masei și inerția](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=rotor-mass-radius) | Dublarea razei la masă și viteză unghiulară fixe multiplică energia cu patru în modelul maselor punctiforme. |
| Fizică | [Lucru mecanic și putere](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=lift-work-vs-power) | Două ridicări ideale au același lucru total. Cea de două ori mai rapidă cere de două ori puterea medie. |

Au trecut **122/122 teste**, inclusiv verificările de mai sus, KaTeX strict, verificarea release-ului și generarea bundle-ului web mobil. Verificarea cu voluntarii și laboratoarele rămase din plan rămân deschise.

## Al patrulea lot didactic · Pasul Euler, proiecția pe segment și două aplicații de fizică

| Domeniu | Laborator | Verificare cheie |
| --- | --- | --- |
| Matematică | [Pasul Euler și stabilitatea](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=euler-decay-step) | La k = 1,5, cu patru pași pe șase secunde, factorul Euler este −1,25. Soluția exactă scade, iar aproximația oscilează cu amplitudine crescătoare. |
| Matematică | [Proiecția pe un segment](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=point-segment-projection) | Produsul scalar dă proiecția pe dreaptă. Pentru proiecția în afara traseului, capătul relevant este punctul cel mai apropiat de pe segment. |
| Fizică | [Raport, viteză și cuplu](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=gear-ratio-power) | La raport 3, 90 rad/s și 0,3 N·m la intrare devin 30 rad/s și 0,9 N·m la ieșire în modelul ideal. |
| Fizică | [Încărcarea unui divizor de tensiune](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=voltage-divider-loading) | Două rezistențe de 10 kΩ dau 2,5 V fără sarcină la o sursă de 5 V. O intrare de 10 kΩ conectată la ieșire reduce tensiunea la aproximativ 1,67 V. |

Au trecut **124/124 teste**, inclusiv verificările de mai sus, KaTeX strict, verificarea release-ului și generarea bundle-ului web mobil. Evaluarea didactică cu voluntarii rămâne deschisă.

## Al cincilea lot didactic · Geometrie de bază pe teren

Categoria **Geometrie de bază** include 18 fișe și trei laboratoare. Fișele pornesc de la Pitagora și măsurarea diagonalei și continuă cu triunghiuri dreptunghice, asemănare, teoremele sinusurilor și cosinusului, arie, mediane, bisectoare, cercuri și teste de apartenență.

| Laborator | Verificare cheie |
| --- | --- |
| [Diagonala pe teren](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=field-right-triangle) | Catetele 90 și 120 cm dau o diagonală de 150 cm și o înălțime de 72 cm pe ipotenuză. |
| [Triunghi din două distanțe și un unghi](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=field-triangle-cosines) | La unghi de 90°, teorema cosinusului dă aceeași distanță ca Pitagora. |
| [Apartenența prin arii](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=point-in-polygon-areas) | În dreptunghi, punctele de interior și contur păstrează suma ariilor, dar o muchie confirmă conturul. Forma în L folosește triunghiurile unei partiții. O diagonală de partiționare poate trece prin interior. |

Au trecut **126/126 teste**, inclusiv cazurile de frontieră, KaTeX strict, verificarea release-ului și generarea bundle-ului web mobil.

## Al șaselea lot didactic · Teoreme de triunghi, cerc și patrulater

Categoria **Geometrie de bază** primește opt fișe. Ceva și Menelaus dezvoltă concurența și coliniaritatea. Mediatoarea și dreapta lui Euler explică locuri geometrice și relații între centre. Puterea punctului, criteriul de inscriptibilitate, Ptolemeu și Varignon leagă cercurile și patrulaterele de măsurători.

- [Laboratorul lui Ceva](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=ceva-three-lines) arată când produsul rapoartelor este 1 și cele trei drepte se întâlnesc.
- [Laboratorul puterii punctului](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=circle-point-power) arată intersecțiile, distanțele cu semn și puterea punctului la schimbarea direcției secantei.

Au trecut **128/128 teste**, inclusiv verificarea formulelor cu KaTeX strict, verificarea release-ului și generarea bundle-ului web mobil.

## CAD & Mechanical · Extinderea primelor zece lecții

Migrare `20261205160000_atlas_cad_mechanical_course.sql`. Lecțiile create în migrarea anterioară primesc conținut extins în Global și InfotronX, pe aceleași noduri și în cele două roadmap-uri existente. Numărul de cuvinte include textul vizibil al introducerii și capitolelor, fără URL-uri, atribuiri sau etichete HTML.

| Global | InfotronX | Lecție | Cuvinte |
| --- | --- | --- | ---: |
| 999707 | 252 | Atelier, scule și siguranță | 2.079 |
| 999708 | 253 | Șubler, măsurare și toleranțe | 2.026 |
| 999709 | 254 | Șuruburi, piulițe, șaibe și strângere | 2.002 |
| 999710 | 255 | Materiale, imprimare 3D și fabricație | 2.000 |
| 999711 | 256 | goBILDA, REV DUO și alte kituri | 2.031 |
| 999712 | 257 | CAD parametric și prima piesă | 2.010 |
| 999713 | 258 | Axe, rulmenți și transmisii | 2.019 |
| 999714 | 259 | Ansambluri CAD și interferențe | 2.014 |
| 999715 | 260 | Șasiu, braț, lift și intake | 2.008 |
| 999716 | 261 | Desen, BOM și prima piesă | 2.044 |

Media per spațiu cuprinde 24 de imagini tehnice și 7 clipuri. Fiecare imagine are atribuire, sursă și licență. Traseul CAD are cinci ședințe cu modelare, export și verificare, plus cursuri și playlisturi externe. Pachetul de atelier include șablonul la scară și fișele CSV. Pozele și exemplele descriu situații didactice, iar probele fizice pe robot și instruirea de atelier rămân de făcut de echipă.

## Componente FTC · Atelier, mecanică și cablare

Migrare `20261205170000_atlas_ftc_components_field_guide.sql`. Zece lecții sunt completate în Global și InfotronX. Opt lecții de mecanică, scule și fizică primesc cataloage de piese și exemple lucrate, iar nodurile de senzori și cablare primesc fișe REV și regulile de interfațare. Sunt asociate nouă fotografii și scheme cu atribuire.

| Noduri Global | Conținut adăugat |
| --- | --- |
| 999707, 999709 | Imbus metric/SAE, amprente, clichete, chei, scule de atelier și catalog de prinderi |
| 999710, 999713 | Filamente, curele TPU și comerciale, calcul de raport și lungime, fante de reglaj și roți conice |
| 999711, 999714 | Profile, butuci, distanțiere, actuatoare, mounts de servo, Hub-uri și baterie |
| 999715, 999521 | Cinematică mecanum, centru de masă, intake activ/pasiv și fizica flywheel-ului |
| 999477, 999483 | Catalog de senzori, pinout, adaptoare, logic level converter și exemplu DIO |

Găurile de montaj ale Color Sensor V3 sunt documentate de REV. Amprenta și mărimea șuruburilor inferioare ale carcasei rămân neconfirmate. Probele pe robot și selecția exactă a hardware-ului pentru fiecare SKU se fac conform fișelor și procedurilor atelierului.

## Ateliere FTC · Mecanisme, service și teren BIOBUZZ

Migrare `20261205180000_atlas_mechanism_workshops_and_field.sql`. Zece lecții în Global și InfotronX sunt completate cu nouă fotografii și scheme, un tutorial video de montaj și o fișă CSV de măsurare a terenului.

| Noduri Global | Subiecte |
| --- | --- |
| 999714, 999713 | Glisiere MiSUMI, REV și Viper, rutări continue și în cascadă, tensionatoare, tipuri de angrenaje și curele, PTO |
| 999715, 999521 | Geometria cleștilor, intake activ și sortare, șasiu în H și vibrații, cele patru configurații de flywheel, hood și turelă |
| 999707, 999710, 999711, 999483 | Consumabile, cărucior, materiale industriale, roți, RPM și TPS, operații și reguli de cablare |
| 999716, 999584 | Ghiduri oficiale BIOBUZZ, toleranțe pe caracteristici și testarea autonomiei |

Valorile exacte din CSV sunt scrise în inch și urmează Field Acceptance Checklist 26–27.3. Nominalul, extremele de test și mobilitatea elementelor sunt documentate distinct. Probele fizice de teren și mecanism rămân activități de atelier.

## CAD & Mechanical · Ateliere ca lecții separate

Migrare `20261205190000_atlas_standalone_mechanical_workshops.sql`. Capitole din opt lecții existente au fost mutate în nouă noduri accesibile din hartă și din lecțiile de bază. Traseul **Ateliere aplicate de mecanică și CAD** le grupează în Global și InfotronX. Textul mutat păstrează media, atribuirea și documentația. Lecțiile noi adaugă probe, exemple și criterii de predare.

| Atelier | Probă adăugată |
| --- | --- |
| Bride, adezivi și căruciorul robotului | Rutare în patru zone și calcul orientativ al sarcinii pe roți |
| Atelier de cabluri | Fișă de cablu, verificare pin cu pin și probă de traseu |
| Materiale industriale | Test comparativ pentru perete lateral și controlul primei piese |
| Angrenaje, profile de curea și PTO | Fișă de interfață, joc la inversare și matrice de cuplare |
| Glisiere FTC | Calcul cinematic pentru cascadă, verificare în ambele sensuri și calibrare |
| Șasiu custom | Transfer de sarcină, verificare după remontare și probe de vibrație |
| Clești, intake activ și sortare | Matrice cu nouă poziții de intrare și calibrarea cleștelui |
| Flywheel, hood și turelă | Calibrare de unghi, joc, gap și limite de cursă |
| Teren BIOBUZZ | Teste nominal–minim–maxim și predarea datelor pentru autonomie |

## POST-MASTER AUDIT I · Lot 01

Inventarul live înaintea modificărilor a fost recitit la arborele `b13bee0bb11a116f7d6276cb3d7033ffaa64651d`.

| Indicator | Valoare înainte de lot |
| --- | ---: |
| Lecții Global / InfotronX | 168 / 168 |
| Corpuri Global, cuvinte după eliminarea HTML și numărarea grupurilor de litere | 241.702 |
| Fragmente / media / referințe Global | 443 / 137 / 584 |
| Roadmap-uri / pași Global | 30 / 452 |
| Relații / relații fără etichetă Global | 169 / 100 |
| Lecții fără category_id / fără referință dedicată | 93 / 15 |
| Octeți ai reprezentării text JSON a snapshot-urilor InfotronX | 2.810.735 |

Cifra cuvintelor depinde de tokenizare. Dimensiunea JSON caracterizează datele stocate, iar traficul HTTP și timpii de încărcare necesită măsurare distinctă. Baseline-ul Master Audit I și registrul său de 149 de lecții rămân documente istorice. [Registrul suplimentar](master-audit/nodes-post-i.csv) adaugă 19 perechi de lecții CAD & Mechanical și păstrează reviziile tehnice și verificările pe hardware la TODO până la existența dovezilor.

### Reconciliere cu registrul de probleme

| Constatare | Registru și stare după Lotul 01 |
| --- | --- |
| POST-I-01 · 19 lecții noi | Registru suplimentar adăugat. Validarea individuală rămâne deschisă. |
| POST-I-02, 04, 16 · taxonomie și prerechizite | A04 · 93 valori nule confirmate. Analiza taxonomiei rămâne deschisă. |
| POST-I-03 · etichete și semantica muchiilor | A08 · 100 etichete goale confirmate. Remediere deschisă. |
| POST-I-05 · Universal | A07 · migrarea FTC Rookie introduce șapte lecții în ambele spații. Sezonul este opțional. Acoperirea altor parcursuri se urmărește în A07. |
| POST-I-06 · referințe | A05 · 15 lecții fără referință dedicată confirmate. Sursele rămân de revizuit. |
| POST-I-07, 08 · cod duplicat și embed-uri | A06 și A12 · perechile și locurile propuse sunt păstrate ca verificări deschise, cu ID-urile din audit. |
| POST-I-09 · semnul LaTeX în opt modele | A12 · eliminat semnul inițial din toate cele opt modele și adăugată verificarea de regresie. Asocierile formule–laboratoare rămân deschise. |
| POST-I-10 · snapshot-uri | A13 · harta omite `source_snapshot`. Comparația îl cere pentru singurul nod Team selectat, împreună cu corpurile și codurile actuale. Aplicarea rămâne dezactivată dacă încărcarea eșuează. |
| POST-I-11 · CI | A13 · workflow pentru push și PR. Joburile native așteaptă verificările web. Starea runnerului GitHub se urmărește separat de testele locale. |
| POST-I-12 · semnare Android | KEY-01 · clasificare deschisă la responsabilul release-ului. Workflow-ul de release înlocuiește fișierul local cu secretul configurat. Aceasta confirmă fluxul de build, fără să identifice cheia din istoricul Git. |
| POST-I-13 și 14 · validare | A12 și A13 · compilarea cu SDK, verificarea hardware și rezultatele experimentale rămân deschise conform registrului. |
| POST-I-15 · proiecte CAD native | Backlog curricular · verifică fișierele existente înainte de definirea proiectelor și a criteriilor de acceptare. |

Verificările din Post-Master Audit I au fost reconciliate cu ID-urile din registrul disponibil. Un registru separat, cu ID-uri proprii pentru Master Audit II, nu a fost identificat în repo sau în documentele disponibile căutării. Nu au fost create issue-uri duplicate.

### Paritate și comportament verificat

- `IDENTICAL` indică text normalizat echivalent. Au fost confirmate 167 de perechi.
- `INTENTIONAL_TEAM_OVERRIDE` indică o diferență justificată. Lecția 999588 / Team 9 păstrează checklistul InfotronX cu pragul intern de 12,8 V, în timp ce Global permite pragul stabilit de fiecare echipă.
- `PENDING_SYNC` se folosește când o actualizare comună este încă în curs într-unul dintre spații.
- `UNEXPECTED_DIFFERENCE` se folosește când revizia găsește o abatere fără justificare documentată. Nicio diferență de text normalizat de acest tip în inventarul recitit.

Ordinea punctelor din CSV era regrupată după valoarea x. Exportul păstrează acum ordinea fiecărei serii, inclusiv valorile x repetate. Biblioteca transmite contextul Team la navigare și revenire. Legăturile către noduri Team folosesc maparea existentă pentru InfotronX, iar celelalte echipe folosesc referințele Global când catalogul nu are o mapare proprie.

**Teste.** 135 teste locale, verificare de release și build web mobil. Proba SQL pentru FTC Rookie a trecut cu rollback. Testele acoperă KaTeX, ordinea CSV, ruta Team, încărcarea unui singur baseline și eșecul controlat al comparației. Acest lot conține opt corecții de model LaTeX, un roadmap pe spațiu și zero schimbări de lecții, fragmente, muchii sau progres. Testarea pe robot, performanța HTTP pe sesiune reală și verificarea restaurării release-ului rămân deschise.

**Următoarele verificări.** Taxonomie, sensul muchiilor, sursele, embed-urile și deduplicarea codului. Reverifică separat paginarea, căutarea în biblioteca de studiu, combinațiile de parametri, internaționalizarea și identitatea actuatorilor DualShooter. Pentru Supabase, analizează constatările de schemă și acces înaintea schimbărilor. Proiectele CAD native și dovezile de învățare rămân în planul curricular.

**Verificare după publicare.** [Commitul de implementare](https://github.com/KiyamaPaD/FTC-Programming-Atlas/commit/a39f101c15cacf0e8ac6fcfde77e69ecc3623e9a) a trecut [prima rulare Atlas checks](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/47630660751). Migrarea a fost aplicată, iar verificarea live a confirmat roadmap-ul Global 132 și roadmap-ul Team 44, cu șapte pași corespondenți și sezonul opțional. Inventarul Global a ajuns la 31 de roadmap-uri și 459 de pași. Verificarea HTTP a confirmat că pagina principală și biblioteca publică livrează versiunile actualizate ale scripturilor. Testarea interactivă în browser și pe hardware rămâne deschisă.

## POST-MASTER AUDIT I — LOT 02 · Taxonomie și hartă

Punct de plecare: `361551bbd861fa8d97da760dd14d10707e8dafb9`. Baseline verificat live în ambele spații.

| ID existent | Verificare și intervenție |
| --- | --- |
| A04 / POST-I-02 | 93 de lecții Global aveau categoria necompletată. Alocarea fiecăreia folosește o categorie existentă. Clasificările Team deja populate sunt păstrate, inclusiv taxonomia specifică InfotronX. |
| A04 / POST-I-04 și POST-I-16 | Cele 19 lecții CAD & Mechanical plecau din categoria Global FTC Fundamentals. Pentru grupul Mechanical sunt folosite cinci categorii noi și categoria existentă Competition Workflow pentru atelierul de teren. Global și InfotronX folosesc aceleași slugs pentru aceste 19 lecții. Revizuirea dificultății rămâne deschisă. |
| A08 / POST-I-03 | 100 de legături Global și 100 Team erau fără etichetă. Sunt completate după conținutul destinației. Cele șapte etichete Mechanical care depășeau spațiul dintre carduri au fost scurtate. |
| A08 / POST-I-16 | Au fost pregătite opt relații între departamente și o relație suplimentară de la transmisii la glisiere. Relațiile interdisciplinare sunt disponibile în conexiunile lecției, iar filtrul grafului afișează muchia când ambele capete sunt vizibile. |

[Migrarea](../supabase/migrations/20261206121000_atlas_taxonomy_graph.sql) include verificări de baseline pentru categoriile și etichetele vizate, mapare pentru relațiile noi și verificări înainte de commit. Proba SQL cu rollback a trecut. Verificarea geometrică offline a folosit pozițiile live pentru cele 19 carduri Mechanical, dimensiunile etichetelor folosite de renderer și 8.241 de eșantioane pe traseele Bézier ale celor 20 de muchii interne. Nu a găsit intersecții între etichete, între etichete și carduri ori între trasee și carduri terțe. Verificarea privește geometria standard a departamentului. Layouturile personale pot avea alte poziții.

**Teste.** 135 teste locale trecute. Lotul nu schimbă corpul lecțiilor, ID-urile sau coordonatele. Roadmap-urile, formulele, laboratoarele și fragmentele rămân la inventarul anterior. Checklistul InfotronX rămâne particularizat. Captura interactivă în browser, validarea lecțiilor și validarea hardware se urmăresc separat.

**Verificare după publicare.** Migrarea este live în Global și InfotronX. Fiecare spațiu are 168 de lecții și 178 de relații, cu zero categorii lipsă și zero etichete goale. Verificarea cap la cap confirmă paritatea celor 178 de relații, inclusiv etichetele. Hashurile corpurilor lecțiilor și ale geometriei cardurilor sunt identice cu baseline-ul. În browserul public, lecția Flywheel afișează categoria „Șasiuri și mecanisme”, iar secțiunea Details afișează legătura „calibrează lansarea” către Shooter Calibration Lab. InfotronX a fost verificat prin SQL. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/47631879863) a trecut pentru commitul de implementare.

## POST-MASTER AUDIT I — LOT 03 · Surse și fragmente de cod

Punct de plecare: `105dc8285331979eb3a672b12400f875673923ad`. Verificarea live confirmă 15 lecții Global și 15 lecții InfotronX fără fișe de referință dedicate.

| ID existent | Verificare și intervenție |
| --- | --- |
| A05 / POST-I-06 | 16 fișe de referință pe spațiu acoperă 15 lecții. Matematica pentru control are două fișe, pentru derivată și integrală. Validarea cuprinde accesibilitatea surselor și potrivirea lor cu secțiunea predată. |
| A06 / POST-I-07 | Ambele perechi sunt echivalente după normalizarea spațiilor în Global și InfotronX. Lecția Dependency Conflicts afișează o singură dată exemplul Slothboard cu SDK exclus și trimite la lecția Slothboard pentru exemplul Road Runner. Verificarea a găsit opt revizii istorice care folosesc ID-urile unor copii. Fragmentele rămân în bibliotecă pentru rezolvarea referințelor istorice. Duplicarea a fost eliminată din corpul lecțiilor curente. |
| A12 / POST-I-08 | TrackingIntegrator, LimitedIntegral, ConditionalIntegration și TimeBasedEma sunt afișate în corpul lecțiilor, lângă explicația formulei sau regula de actualizare. Fiecare embed indică ID-ul din spațiul propriu. |

[Migrarea](../supabase/migrations/20261210190000_atlas_lesson_references_and_embeds.sql) verifică hashurile celor cinci lecții editate, corespondența Global–Team și unicitatea inserțiilor. Proba SQL cu rollback a trecut. Au trecut 135 de teste de proiect și un test Java offline care compilează și execută cele patru fragmente numerice cu valori de referință. Fragmentele Groovy au fost comparate textual și rămân exemple condiționate de graful de dependențe. Validarea Android Gradle, FTC SDK și hardware rămâne deschisă. Formulele, laboratoarele, roadmap-urile și relațiile au același inventar.

**Verificare după publicare.** Global și InfotronX au fiecare zero lecții fără referințe dedicate. Global a ajuns la 600 de fișe. Verificarea SQL a găsit opt embed-uri Java noi în cele două spații și zero embed-uri de cod fără fragment asociat dintre 882 inspectate. Pragul intern de 12,8 V din checklistul InfotronX este păstrat. În browserul public, lecția Back-calculation afișează clasa TrackingIntegrator și butonul de copiere în secțiunea Java. InfotronX a fost verificat prin SQL. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48623771203) a trecut pentru commitul de implementare.

## POST-MASTER AUDIT I — LOT 04 · Fișe și laboratoare de geometrie

Punct de plecare: `60ecfef534a93ec11b3ac94846cf7cc9e59463b5`. A12 / POST-I-09 urmărește separat corectarea artefactelor KaTeX și potrivirea fișelor cu laboratoarele. Cele opt artefacte din Lotul 01 sunt în continuare acoperite de test.

| Fișă | Situație înainte de lot | Construcție publicată |
| --- | --- | --- |
| Leibniz | Diagrama teoremei cosinusului | Punct mobil P, centru de greutate G, calcul separat pentru suma distanțelor, minim și termenul 3PG². |
| Stewart | Diagrama teoremei cosinusului | Ceviană AD, segmente BD și DC, coordonate pentru A și comparația lungimii măsurate cu formula. |
| Ptolemeu | Diagonala unui triunghi dreptunghic | Patrulater pe un cerc cu vârful D reglabil radial. Compară produsul diagonalelor cu suma produselor laturilor opuse. |
| Varignon | Laborator pentru apartenența la poligon | Mijloacele laturilor și diagonalele, perechi de lungimi și raportul ariilor. |
| Menelaus | Fără laborator dedicat | Secantă prin D, E și F, cu F pe prelungire și produsul rapoartelor orientate afișat. |
| Dreapta lui Euler | Fără laborator dedicat | O, G și H din construcțiile lor geometrice, caz dreptunghic și caz echilateral cu raport nedeterminat. |

Fiecare fișă și laborator se leagă reciproc prin catalogul de studiu. Diagramele au axe la aceeași scară, etichete de puncte și valori numerice sub grafic. Coordonatele pot fi exportate prin fluxul CSV existent. Verificările includ puncte P din exterior, capetele segmentului BC, cazul neinscriptibil, ariile din coordonate, semnele pe prelungiri și configurația echilaterală. Surse de verificare pentru [Stewart](https://mathworld.wolfram.com/StewartsTheorem.html), [Ptolemeu](https://mathworld.wolfram.com/PtolemysTheorem.html), [Varignon](https://mathworld.wolfram.com/VarignonsTheorem.html), [Menelaus](https://mathworld.wolfram.com/MenelausTheorem.html) și [dreapta lui Euler](https://mathworld.wolfram.com/EulerLine.html).

**Teste.** 139 teste locale, inclusiv verificări KaTeX stricte, legături fișă–laborator și cazuri numerice pentru toate cele șase modele. Acest lot adaugă șase laboratoare la catalogul static partajat. Fără migrare SQL. Niciun nod, fragment Java, roadmap sau relație din graful lecțiilor nu a fost editat.

**Verificare după publicare.** Site-ul livrează versiunea 225 a bibliotecii. Catalogul conține 55 de fișe și 110 intrări de laborator, dintre care 109 cu simulare integrată și un simulator de autonomie separat. În browser am urmat linkul din [fișa Leibniz](https://ftcprogrammingatlas.com/study-library.html?view=formulas&entry=triangle-leibniz) spre [laborator](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=leibniz-centroid). La deplasarea pe X de la 2 la 2,25 u, valoarea 3PG² a crescut de la 15 la 18,188 u², iar diferența dintre membri a rămas zero la precizia afișată. Am verificat celelalte cinci modele și legăturile prin testele offline. Buildul web mobil și verificarea de release au trecut. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48626274009) a trecut pentru commitul de implementare.

## POST-MASTER AUDIT I — LOT 05 · Căutare și paginare în biblioteca de studiu

Punct de plecare: `4996b91c427b10998d144c07decce991c19e9b7e`. A12 urmărește găsirea și verificarea materialelor, iar A13 urmărește paginarea datelor și performanța aplicației.

- Catalogul căuta în titlu, categorie, rezumat și titlurile lecțiilor conectate. Indexul include acum variabile, ipoteze, deducții, exemple, notație matematică, întrebări și controale ale laboratoarelor. Căutarea ignoră diferențele de majuscule și diacritice, normalizează notații uzuale precum `k_V` și acordă prioritate titlurilor relevante.
- Catalogul filtrează toate intrările înainte de a afișa câte 12 rezultate. Paginile invalide sunt limitate la intervalul disponibil sau reluate de la prima pagină. Modificarea filtrului pornește de la prima pagină.
- Parametrii URL păstrează textul, categoria, pagina și contextul Team. Deschiderea unei fișe și revenirea din ea duc la același set de rezultate. La schimbarea între formule și laboratoare rămâne textul de căutare, iar categoria și pagina pornesc de la valorile implicite în noul catalog.
- Confirmat prin inspecție statică: interogările pentru legăturile nod–departament Global și mai multe seturi din bootstrap-ul Team încă nu paginează la nivel Supabase. Acest punct rămâne deschis în A13. Paginarea catalogului de studiu operează asupra catalogului static.

**Teste.** 142 teste locale, incluzând căutarea în câmpuri noi, prioritatea titlului, paginile fără omisiuni și serializarea contextului. Verificările de release și build web mobil au trecut. Cele 55 de fișe și 110 intrări de laborator folosesc același conținut. Fără migrare SQL.

**Verificare după publicare.** Site-ul servește biblioteca v226. În browser, catalogul de laboratoare cu `team=1` a afișat 1–12 din 110, apoi 13–24 pe pagina 2. Deschiderea laboratorului PWM și revenirea prin „Înapoi la rezultate” au păstrat pagina 2 și contextul Team. Căutarea `raza relativ` a reluat pagina 1 și a găsit laboratorul Ptolemeu după eticheta controlului, cu textul căutat și echipa în URL. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48627208774) a trecut pentru commitul de implementare.

## POST-MASTER AUDIT I — LOT 06 · Paginarea datelor Supabase

Punct de plecare: `f2b8081320e9a44b439cf68abafacc1f5a7d9044`. A13 urmărește accesul complet la colecțiile Atlas și comportamentul la schimbarea echipei.

- Citirea Global include acum și paginarea legăturilor nod–departament. Fișierele, codul și resursele media din documentele Global se citesc integral când sunt deschise.
- Citirea inițială Team parcurge paginile pentru noduri, relații, categorii, dificultăți, taguri, roadmap-uri, pași, referințe și stări de revizuire. Fiecare interogare păstrează filtrul de proiect, ID-ul echipei capturat și o ordine deterministă. Comparația cu sursa Global, atașamentele Team, progresul roadmap și bookmark-urile folosesc aceeași citire paginată. Stările citit/necitit foloseau deja paginare.
- Prima cerere obține totalul exact pentru a putea continua și dacă plafonul configurat în API este sub 1.000. Următoarea pagină pornește de la numărul de rânduri primite. La eșecul unei pagini, citirea nu oferă o listă parțială drept rezultat complet. Citirile asociate unei sesiuni depășite se opresc după răspunsul aflat în curs. Paginarea folosește offset și nu constituie o tranzacție cu snapshot între cereri.
- Inventarul live verificat read-only include 168 legături Global nod–departament, respectiv 168 noduri, 178 relații, 459 pași de roadmap și 599 referințe în InfotronX. Nu s-a constatat o trunchiere provocată de depășirea limitei pentru aceste colecții la dimensiunea curentă. Testul peste limită folosește date simulate.
- Listele administrative separate de bootstrap, inclusiv contextul de membri și numărătorile agregate de echipă, rămân de verificat în A13. Listele cu limită deliberată, precum istoricul de revizii, păstrează limita existentă.

**Teste.** 146 teste locale trecute. Verificările simulează 1.253 de rânduri cu plafon API de 500, capăt de pagină exact, eșecul citirii, schimbarea echipei și legături Global nod–departament aflate pe pagini ulterioare. Verificarea de release și buildul web mobil au trecut. Fără migrare SQL.

**Verificare după publicare.** Site-ul servește runtime-ul v153. API-ul public a răspuns cu HTTP 206 și intervalele `0–1/168` și `2–3/168` la două cereri ordonate pentru legăturile nod–departament. În browser, lecția Global Back-calculation și exemplul ei Java s-au încărcat. Traseul Team autentificat nu a fost testat în browser. Comportamentul cu mai multe pagini și o sesiune Team schimbată este acoperit de testele offline. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48629117571) a trecut pentru commitul de implementare.

## POST-MASTER AUDIT I — LOT 07 · Registrul echipelor și administrare

Punct de plecare: `269b09dd2e63c638fcfd52635212c389f7c5457f`. A13 urmărește paginarea listelor administrative rămase în Lotul 06.

- Paginarea acoperă apartenențele, invitațiile proprii și ale echipei, lista echipelor și legăturile cu departamentele. Interogările pentru mai multe echipe grupează cel mult 100 de ID-uri într-un filtru REST. Fiecare grup este paginat separat, cu ordine stabilă. Filtrele și drepturile existente rămân aplicate. Răspunsurile unui cont sau registru depășit sunt ignorate.
- Totalurile de noduri și roadmap-uri din administrare folosesc toate paginile. Un total de zero confirmat și un total indisponibil se afișează distinct.
- Coada administratorilor cere direct toate cererile în așteptare, cu paginare. Anterior, selectarea ultimelor 100 de cereri înainte de filtrarea în așteptare putea ascunde cereri vechi. Contul citește separat până la 20 dintre cererile proprii recente. Când aceeași cerere este prezentă în ambele liste, se folosește un singur rând.
- Testele offline acoperă 205 ID-uri în grupuri de 100, peste 1.000 de membri și cereri, filtrele unui utilizator obișnuit, un contor cu eroare și oprirea citirii invitațiilor la schimbarea contextului.

**Teste.** 150 teste locale. Verificarea release-ului și buildul web mobil au trecut. Cheile pentru ordinea de paginare au fost verificate read-only în schema live. Fără migrare SQL. Testele nu demonstrează comportamentul UI în sesiunea de administrator printr-o autentificare reală.

**Verificare după publicare.** Site-ul servește runtime-ul v154 și modulul nou al registrului echipelor. Verificarea read-only a găsit o echipă activă și zero cereri în așteptare dincolo de vechea limită de 100. Cazul de trunchiere a fost reprodus în testele cu date simulate. Interfața administrativă autentificată rămâne de verificat într-o sesiune reală. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48630358540) a trecut pentru commitul de implementare.

## POST-MASTER AUDIT I — LOT 08 · Combinații de parametri în laboratoare

Punct de plecare: `143cd0ffdf0b1eedf557a06fd4a30214fa2ecd0c`. A12 urmărește validarea combinațiilor din controalele modelelor interactive.

- Verificarea generală trece de la o singură extremă modificată la produsul cartezian al valorilor minime, implicite și maxime. Completează cu combinații reproductibile pe grila glisoarelor și elimină combinațiile repetate. Rularea acoperă 9.850 de configurații distincte în 109 laboratoare integrate. Verifică și graficele secundare, graficele suplimentare, domeniile axelor, etichetele și valorile afișate.
- Laboratorul de energie a flywheel-ului afișa doar primii 30 J chiar când energia inițială disponibilă era mai mare. Graficul ajunge acum la oprirea teoretică, arată energia inițială și marchează proba fixă de 9 J. Cu J = 0,02 kg·m² și viteza inițială de 200 rad/s, energia disponibilă este 400 J și viteza la capătul curbei este zero în model.
- Verificările numerice țintite compară verdictul modelului de beam-break cu o simulare discretă independentă, inclusiv criteriul la deadline. Pentru traseu sunt testate simultan raze, accelerații laterale și rotații diferite, cu limitele de viteză, accelerație tangențială și viteză unghiulară. Compensarea PWM este verificată pentru tensiunea disponibilă mai mică decât ținta.
- Catalogul rămâne la 110 intrări. Simulatorul de autonomie separat nu intră în grila testului generic. Acoperirea este numerică, cu date sintetice.

**Teste.** 152 teste locale, verificarea release-ului și buildul web mobil. Schimbarea se publică prin biblioteca web partajată Global–Team. Fără migrare SQL.

**Verificare după publicare.** Biblioteca servește versiunea 227. În [laboratorul public](https://ftcprogrammingatlas.com/study-library.html?view=labs&entry=flywheel), am mutat ambele glisoare la maxim și am verificat valoarea de 400 J și legenda probei la 9 J. Verificarea punctului final de viteză zero este acoperită de testul numeric. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48631981841) a trecut pentru commitul de implementare.

## POST-MASTER AUDIT I — LOT 09 · Global în engleză și copiere în Team Atlas

Punct de plecare: `9bbdc113a17166a8a76ee5cb9c2e17f110333fc6`. Tabelul de traduceri Global era gol. Acțiunea de copiere din interfață era dezactivată, iar procedura veche copia HTML-ul cu identificatorii publici ai atașamentelor.

- Global în modul EN afișează titlurile celor 168 de lecții și ale celor 31 de roadmap-uri. Sunt publicate opt rezumate introductive și două traduceri integrale, Cubic Hermite Splines și The Tangent to a Bézier Curve. Când o lecție are doar rezumat sau are numai textul românesc, cititorul indică explicit limba corpului. Descrierile roadmap-urilor, notele pașilor și restul corpurilor rămân de tradus. Identitatea, rutele canonice, codul și sursa română rămân separate de afișarea EN.
- În meniul unei lecții Global, membrii cu drept de editare pot alege echipa, departamentul și între una și 24 de lecții. Copiile sunt editabile local. Se păstrează sursa română, referințele, media externă și relațiile dintre lecțiile copiate în aceeași operație. Fragmentele de cod sunt opționale. Embed-urile și linkurile interne primesc ID-urile noilor copii când au corespondent. Fișierele care rămân în Global sunt accesibile prin lecția sursă. Copierea nu importă roadmap-uri sau progres.
- Migrarea verifică autorizarea în departamentul destinație și omite lecțiile deja copiate. InfotronX păstrează lecțiile, preferințele de limbă și particularizările actuale. Proba SQL cu rollback a verificat refuzul pentru utilizatorul fără drepturi, copierea codului, media, referințele, relația, opțiunea fără cod și păstrarea editărilor la repetarea operației.

**Teste.** 154 teste locale, verificarea release-ului și buildul web mobil. Două migrări, pentru procedura de copiere și datele de traducere Global.

**Verificare după publicare.** Am confirmat în Supabase 168 de lecții Global și 168 InfotronX, 168 de titluri EN, opt rezumate și două corpuri integrale EN. Site-ul servește versiunea 155. În browser, lecția publică [Cubic Hermite Splines](https://ftcprogrammingatlas.com/node/999622/spline-hermite-cubic-pozitii-si-tangente) a afișat titlul și corpul în engleză în modul EN. Copierea a fost verificată în SQL cu rollback, iar fluxul din interfața autentificată rămâne de verificat. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48635333065) a trecut pentru commitul de implementare.

## POST-MASTER AUDIT I — LOT 10 · Roadmap-uri Global bilingve

Punct de plecare: `11b40f580700636fee96cba889761b9b3690a31d`. În modul EN, catalogul Global prelua titlurile din JavaScript, iar descrierile și notele rămâneau în română. Editorul de traduceri folosea deja chei de roadmap, dar tabelul de traduceri nu accepta acel tip de entitate.

- Migrarea adaugă tipul `roadmap` la tabelul existent și completează cele 31 de titluri, 31 de descrieri și 81 de note existente. Descrierile generice moștenite au fost adaptate subiectului fiecărui roadmap pentru publicul Global. Traducerile deja salvate de editori sunt păstrate.
- Catalogul citește traducerile în modul EN. Sursa română rămâne disponibilă în editor, iar ID-urile, ordinea, stările opționale și asocierea progresului rămân aceleași. InfotronX nu este afectat de migrare.
- Proba SQL cu rollback a verificat că rolul public poate citi 31 de titluri, 31 de descrieri și 81 de note. Testul de regresie acoperă alegerea textului în EN, fallback-ul românesc, păstrarea sursei pentru editor și asocierea unei note cu roadmap-ul ei.

**Teste.** 155 teste locale, verificarea release-ului și buildul web mobil. O migrare SQL. Traducerea integrală a lecțiilor și verificarea în browser a fluxului Team autentificat rămân deschise.

**Verificare după publicare.** Site-ul servește versiunea 156. Citirea publică din Supabase confirmă 31 de titluri, 31 de descrieri și 81 de note. În [Global → Roadmaps](https://ftcprogrammingatlas.com/?lang=en), am deschis Programming Foundations și am verificat titlul, descrierea și ambele note EN. Titlul static al secțiunii, „Roadmaps globale”, apare încă în română. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48880620379) a trecut pentru commitul de implementare.

## POST-MASTER AUDIT I — LOT 11 · Introducere în programarea FTC, în engleză

Punct de plecare: `5e17936c29f1d26a749de793c987f143a4e06688`. Lecția Global `999032` avea titlu și rezumat în engleză. Acest lot adaugă traducerea corpului, cu toate cele 17 secțiuni, exercițiul Deploy Check, cele opt fragmente încorporate, fotografia și cele 14 linkuri. Codul și metadatele atașamentelor rămân la sursă. Au fost verificate [cerințele SDK 12.0](https://github.com/FIRST-Tech-Challenge/FtcRobotController/releases/tag/v12.0). Titlul și descrierea secțiunii Global Roadmaps sunt traduse în interfață.

Migrarea verifică hash-ul lecției-sursă și păstrează traducerile deja salvate de editori. Scrie doar traducerea Global. Proba SQL cu rollback a confirmat accesul public și inventarul celor 17 secțiuni, 9 embed-uri și 14 linkuri. Au trecut 155 de teste locale, verificarea release-ului și buildul web mobil. Traducerea celorlalte lecții și verificarea copierii prin interfața Team autentificată rămân deschise.

**Verificare după publicare.** Site-ul servește versiunea 157. În browser, [Introduction to FTC Programming](https://ftcprogrammingatlas.com/node/999032/introducere-in-programarea-ftc) a afișat corpul EN până la secțiunea 17, exemplele încorporate și exercițiul Deploy Check cu marcajul `check-02`. Descrierile originale ale fragmentelor apar în română. Supabase confirmă trei corpuri Global traduse integral și același hash al sursei românești pentru lecția 999032. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48882372587) a trecut pentru commitul de implementare.

## POST-MASTER AUDIT I — LOT 12 · Android Studio pentru FTC, în engleză

Punct de plecare: `adaf123e8477b095b94ee4c471c16754aa2de5eb`. Corpul lecției Global `999469` este tradus în engleză, incluzând cele 21 de secțiuni, diagnosticul Build–INIT, ADB, tabelele și depanarea după mutarea fișierelor TeamCode. Traducerea păstrează cele 15 embed-uri, 21 de linkuri și exemplul de ieșire ADB. Am verificat [instrucțiunile FIRST pentru Control Hub](https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/managing_control_hub/Managing-a-Control-Hub.html) și [structura cache-urilor Gradle](https://docs.gradle.org/current/userguide/directory_layout.html).

- În cititorul Global EN sunt disponibile titlurile și legendele pentru 14 materiale media, plus titlurile și descrierile pentru 10 fragmente de cod, din lecțiile Android Studio și Introducere în programarea FTC. Cititorul cere traduceri doar pentru atașamentele lecției deschise, când corpul EN există. Codul, media și metadatele-sursă rămân separate de afișarea tradusă.
- Migrarea verifică hash-ul lecției românești și păstrează traducerile editoriale existente. Sunt vizate exclusiv traduceri Global. Testul de regresie verifică ID-urile atașamentelor din lecția curentă și că traducerea nu modifică codul sau URL-ul de origine.

**Teste.** 156 teste locale, verificarea release-ului și buildul web mobil. O migrare SQL. Verificarea autentificată a copierii în Team Atlas și traducerea celorlalte lecții rămân deschise.

**Verificare după publicare.** Site-ul servește v158, iar inventarul indică patru corpuri de lecție Global în engleză. În [Android Studio for FTC](https://ftcprogrammingatlas.com/node/999469/android-studio-in-ftc-interfata-si-workflow), am verificat tabelul Build–INIT, fragmentul ADB, legendele capturii Gradle și ale videoclipului REV, precum și secțiunea `.gradle.backup`. Hash-ul sursei românești este identic. Legendele traduse sunt disponibile în cititorul lecției; biblioteca separată folosește metadatele originale. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48883381806) a trecut.

## POST-MASTER AUDIT I — LOT 13 · Bazele Java pentru FTC, în engleză

Punct de plecare: `789778c6f8740326f8bee67a1f0a8a6ce1b9c391`. Am tradus corpul lecției Global `999470`, cu 20 de secțiuni numerotate, exemplul complet și recapitularea. Rămân aceleași 13 fragmente de cod, cele două tabele, exercițiul despre maparea servo-urilor și cele 11 linkuri. Cititorul Global EN afișează și titlurile și explicațiile celor 13 fragmente. Codul, comentariile și mesajele din exemplul Java descărcabil rămân la sursă. Textul explică în engleză valorile din ieșire.

Migrarea verifică hash-ul lecției românești și păstrează traducerile existente. Scrie exclusiv date de traducere Global. Verificările testează citirea publică a corpului și a metadatelor, fără schimbarea sursei. Fișierul `AtlasJavaBasicsDemo.java` a fost compilat cu `-source 8 -target 8` și rulat pe Java 21. Ieșirea a confirmat 2, 2,5, 1,0, ținta 12,5 înainte și după reasignarea parametrului local și valoarea 0,8 după apel. Testul nu implică SDK sau hardware.

**Teste.** 156 teste locale, verificarea release-ului și buildul web mobil. O migrare SQL. Traducerea continuă cu OpModes. Verificarea fluxului de copiere într-un Team Atlas autentificat rămâne deschisă.

**Verificare după publicare.** Global are cinci corpuri de lecție traduse integral. În [Java Basics for FTC](https://ftcprogrammingatlas.com/node/999470/bazele-java-pentru-ftc), cititorul EN afișează exemplul despre împărțirea întreagă, secțiunea despre referințe și servo-uri, titlul localizat al exemplului complet și linkul către fișierul Java. SQL a confirmat hash-ul neschimbat al sursei românești. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48886520542) a trecut.

## POST-MASTER AUDIT I — LOT 14 · Cinci lecții Global EN pentru primele comenzi pe robot

Punct de plecare: `9b98e015914cee491cad6dfde6a4863e35f9544c`. Publicăm împreună OpModes (999471), HardwareMap (999472), DC Motors (999473), Servos (999474) și Gamepads (999475). Versiunile EN acoperă toate cele 104 secțiuni numerotate și păstrează 6 tabele, 60 de apariții de linkuri și toate cele 50 de atașamente încorporate. Am comprimat recapitulările repetitive și am păstrat exercițiile, valorile și formulele. Cele 44 de fragmente și 6 materiale media au titlurile și explicațiile traduse în cititor. Codul și fișierele sursă sunt aceleași.

Migrarea verifică hash-urile surselor românești, păstrează traducerile editoriale existente și scrie exclusiv în catalogul de traduceri Global. Proba read-only din tranzacția anulată după verificare a confirmat că rolul public poate citi 5 corpuri, 88 de câmpuri pentru fragmente și 12 pentru media. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Nu există schimbări ale runtime-ului. Probele didactice pe robot rămân neverificate în acest lot.

**Verificare după publicare.** În cititorul EN am verificat cronometrul dintre iterații la OpModes, roata inversată la HardwareMap, răspunsul encoderului la DC Motors, confirmarea cursei la Servos și eșantionarea apăsărilor plus NeutralRearmGate la Gamepads. Supabase confirmă 10 lecții cu text EN în Global și toate cele cinci hash-uri ale surselor românești neschimbate. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48889634495) a trecut.

## POST-MASTER AUDIT I — LOT 15 · Telemetrie, senzori, IMU, mecanum și subsisteme în Global EN

Punct de plecare: `82a3cef1e490c08583ddbf02bab9ec342b7f6ca1`. Am tradus lecțiile 999476–999480, cu 127 de secțiuni numerotate, 8 tabele, 52 de apariții ale linkurilor, 42 de fragmente și 4 materiale media încorporate. Versiunea EN păstrează exercițiile numerice, formulele, contractele de test și codul inline HoodPair. Unele recapitulări au fost comprimate. Cititorul EN are titluri și explicații traduse pentru toate cele 46 de elemente încorporate.

Proba SQL în tranzacție anulată a confirmat accesul public la 5 corpuri, 84 de câmpuri pentru fragmente și 8 pentru media. Migrarea verifică hash-urile surselor românești și păstrează traducerile editoriale existente. Am verificat numeric calibrarea analogică, acumularea yaw la traversarea limitei ±180°, transformarea field-centric și limita slow mode. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Lotul nu schimbă runtime-ul și nu include probe pe robot.

**Verificare după publicare.** În browser am confirmat eșantionarea telemetriei, punctul de verificare al senzorului analogic, acumularea yaw, transformarea field-forward la mecanum și exemplul Dashboard cu o singură cale de comandă pentru perechea de servo-uri. Supabase confirmă 15 corpuri EN în Global și aceleași hash-uri pentru sursele românești ale celor cinci lecții. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48890923167) a trecut.

## POST-MASTER AUDIT I — LOT 16 · State machines, PID, cablare, Dashboard și encodere în Global EN

Punct de plecare: `37bd7d8a08e213555a03944e90712329c566becb`. Am tradus lecțiile 999481–999485. Versiunile EN păstrează 88 de secțiuni numerotate, 18 tabele, 56 de apariții ale linkurilor, codul inline de diagnostic și cele 46 de elemente încorporate. Titlurile și explicațiile a 31 de fragmente și 15 materiale media sunt disponibile în cititor. Am condensat unele recapitulări, păstrând ipotezele, formulele, exemplele și limitele probelor.

Migrarea verifică hash-urile surselor RO, păstrează traducerile editoriale existente și actualizează numai traducerile Global. În proba SQL cu rollback, rolul public a citit 5 corpuri, 62 câmpuri pentru fragmente și 30 pentru media. Am verificat numeric fereastra fixă față de durata de la intrare, contribuțiile PID, vârful dintre eșantioanele afișate în Dashboard și conversiile pentru encodere. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Probele pe robot rămân deschise.

**Verificare după publicare.** Toate cele cinci lecții au afișat în Global EN exemplele verificate, cu 36 de formule randate și zero elemente KaTeX de eroare. Supabase confirmă 20 de corpuri EN și aceleași hash-uri pentru cele cinci surse românești. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48892213626) a trecut.

## POST-MASTER AUDIT I — LOT 17 · Feedforward, PID robust, viteză, odometrie și alimentare în Global EN

Punct de plecare: `75e7ecd99126e01b513d29881a91a750f8532bf4`. Am tradus lecțiile 999486–999490, cu 23 de secțiuni numerotate, 13 tabele, 45 de apariții ale linkurilor și toate cele 30 de elemente încorporate. Titlurile și explicațiile pentru 27 de fragmente și 3 materiale media sunt disponibile în cititor. Am comprimat unele recapitulări și am păstrat ipotezele modelelor, exemplele calculate și limitele probelor.

Migrarea verifică hash-urile celor cinci surse românești, păstrează traducerile editoriale existente și scrie doar traduceri în Global. În proba SQL cu rollback, rolul public a citit 5 corpuri, 54 câmpuri pentru fragmente și 6 pentru media. Am verificat numeric conversia în volți, interpolarea feedforward, cele trei politici anti-windup, viteza în RPM, integrarea unui arc și estimarea rezistenței pe același interval de sarcină. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Lotul nu include probe fizice pe robot.

**Verificare după publicare.** Cele cinci lecții Global EN afișează exemplele verificate, cu 81 de formule randate și zero erori KaTeX. Supabase confirmă 25 de corpuri EN și aceleași hash-uri pentru cele cinci surse românești. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48903022711) a trecut.


## POST-MASTER AUDIT I — LOT 18 · Achiziții, diagnoză și experimente în Global EN

Punct de plecare: `297e40bb64ee0bac0c5c4a3cd5065e4e54e4144c`. Am tradus lecțiile 999491–999495 despre Lynx, validitatea datelor, REV Hardware Client, A/B/A și răspunsul la treaptă. Am păstrat cele 16 tabele, cele 31 de apariții ale linkurilor și cele 26 de resurse încorporate. Am condensat unele recapitulări și am tradus titlurile și descrierile a 24 de fragmente și două materiale media.

Migrarea verifică hash-urile surselor românești, păstrează traducerile existente și adaugă câmpuri EN în Global. În proba SQL cu rollback, rolul public a citit 5 lecții, 48 de câmpuri pentru fragmente și 4 pentru media. Am verificat numeric vârsta probelor, bugetul de prospețime, p95 și seriile de depășiri, plus interpolarea pragurilor, overshoot și durata de menținere. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea hardware rămâne deschisă.

**Verificare după publicare.** Cele cinci lecții Global EN afișează secțiunile de control, cu 24 de formule randate și zero erori KaTeX. Supabase confirmă 30 de corpuri EN și aceleași hash-uri pentru cele cinci surse românești. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48906479029) a trecut.


## POST-MASTER AUDIT I — LOT 19 · Localizare, transfer de pose și HuskyLens în Global EN

Punct de plecare: `b4c8e3ea34fda05a545c76c8d3d11327e3bc5efd`. Am tradus lecțiile 999496–999500 despre Pinpoint V2, Pedro Pathing, transferul Auto–TeleOp și HuskyLens. Am condensat unele recapitulări și am păstrat cele 7 tabele, cele 39 de apariții ale linkurilor și cele 28 de resurse încorporate. Titlurile și descrierile pentru 25 de fragmente și 3 materiale media sunt disponibile în engleză.

Migrarea verifică hash-urile celor cinci surse RO și păstrează traducerile editoriale existente. În proba SQL cu rollback, rolul public a citit 5 corpuri, 50 de câmpuri de fragmente și 6 câmpuri media. Am verificat numeric rezoluția podului, efectul offsetului la rotație, eroarea de scară, distanța de oprire, transferul de heading, matricea de clasificare și termenul de confirmare. Au trecut 156 de teste, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** Cele cinci lecții Global EN afișează exemplele verificate, cu 50 de formule randate și zero erori KaTeX. Supabase confirmă 35 de corpuri EN și aceleași hash-uri pentru cele cinci surse românești. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48907389943) a trecut.


## POST-MASTER AUDIT I — LOT 20 · Limelight, AprilTag, OpenCV și fuziune în Global EN

Punct de plecare: `3b28051b87819221848b60b987d086139186c225`. Am tradus lecțiile 999501–999505. Am condensat unele explicații și am păstrat exercițiile, exemplele de calcul, cele 6 tabele, cele 41 de apariții ale linkurilor și toate cele 27 de resurse încorporate. Cititorul include titluri și descrieri EN pentru 23 de fragmente și 4 materiale media.

Migrarea verifică hash-urile surselor RO și păstrează traducerile existente. Proba SQL cu rollback a confirmat accesul public la 5 corpuri, 46 de câmpuri pentru fragmente și 8 pentru media. Am verificat numeric orientarea MegaTag2, efectul latenței, transformarea poziției camerei, masca HSV circulară și corecția de pose cu erori corelate. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** Cele cinci lecții Global EN afișează exemplele verificate, cu 46 de formule randate și zero erori KaTeX. Supabase confirmă 40 de corpuri EN și aceleași hash-uri pentru cele cinci surse românești. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48908160478) a trecut.


## POST-MASTER AUDIT I — LOT 21 · Flywheel, READY și transferul pieselor de joc în Global EN

Punct de plecare: `ce287d31994c82e4ec8d5b32c45b0d3566900235`. Lotul traduce lecțiile 999506–999510. Am condensat explicații și recapitulări, păstrând exemplele de calcul, exercițiile, cele 6 tabele, 29 de apariții ale linkurilor și 25 de resurse încorporate. Am tradus titlurile și descrierile celor 23 de fragmente și două materiale media.

Migrarea verifică hash-urile surselor RO și păstrează traducerile editoriale existente. În proba SQL cu rollback, rolul public a citit 5 corpuri, 46 de câmpuri pentru fragmente și 4 pentru media. Am verificat numeric cinematica de contact, estimarea parametrilor de feedforward, recuperarea, fereastra comună READY, cadența și expirarea cererilor. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** Cele cinci lecții Global EN afișează exemplele verificate, cu 38 de formule randate și zero erori KaTeX. Supabase confirmă 45 de corpuri EN și aceleași hash-uri pentru cele cinci surse românești. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48971476183) a trecut.


## POST-MASTER AUDIT I — LOT 22 · Axon, intake, GitHub, watchdog-uri și research în Global EN

Punct de plecare: `993a1e6879ddfbf8701f875e32074cc3e8e1c735`. Lotul traduce lecțiile 999511–999515. Am condensat explicații și recapitulări, păstrând exercițiile, cele cinci laboratoare GitHub, cele trei blocuri de comenzi, 16 tabele, 38 de apariții ale linkurilor și 24 de resurse încorporate. Am tradus titlurile și descrierile celor 23 de fragmente și ale capturii GitHub. Am clarificat cronologia exemplului Axon: ultima probă înaintea pauzei este la 360 ms, deci vârsta ajunge la 40 ms la 400 ms.

Migrarea verifică hash-urile surselor RO și păstrează traducerile existente. În proba SQL cu rollback, rolul public a citit 5 corpuri, 46 de câmpuri pentru fragmente și 2 pentru media. Am verificat numeric interpolarea, ferestrele de confirmare, replay-ul PR, întârzierea watchdog-ului și efectul eșantionării asupra vârfului raportat. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** Cele cinci lecții Global EN afișează exemplele verificate, cu 9 formule randate și zero erori KaTeX. Supabase confirmă 50 de corpuri EN și aceleași hash-uri pentru cele cinci surse românești. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48972828212) a trecut.


## POST-MASTER AUDIT I — LOT 23 · Rampe, curent, profiluri și probe de mecanică în Global EN

Punct de plecare: `7bf21ef4d044f4a800b350629d3996d910b6f88b`. Lotul traduce lecțiile 999516–999520. Am condensat explicații și recapitulări, păstrând exercițiile, blocul Java, 9 tabele, 27 de apariții ale linkurilor și 22 de resurse încorporate. Am tradus titlurile și descrierile celor 20 de fragmente și ale celor două materiale media.

Migrarea verifică hash-urile surselor RO și păstrează traducerile existente. În proba SQL cu rollback, rolul public a citit 5 corpuri, 40 de câmpuri pentru fragmente și 4 pentru media. Am verificat numeric rampa, inversarea, RMS, saturația, actualizarea Take-Back-Half, profilurile de mișcare și compresia nominală. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** Cele cinci lecții Global EN afișează exemplele verificate, cu 77 de formule randate și zero erori KaTeX. Supabase confirmă 55 de corpuri EN și aceleași hash-uri pentru cele cinci surse românești. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/48977211824) a trecut.


## POST-MASTER AUDIT I — LOT 24 · Inerție, EMA, PID 2DOF, runtime și calibrare în Global EN

Punct de plecare: `0310b13015634715506d189ebec55081c01f6d01`. Lotul traduce lecțiile 999521–999525. Am condensat explicații și recapitulări, păstrând exemplele de calcul, exercițiile, cele 6 tabele, 35 de apariții ale linkurilor și toate cele 14 resurse încorporate. Am tradus titlurile și descrierile celor 12 fragmente și ale celor două materiale media.

Migrarea verifică hash-urile surselor RO și păstrează traducerile existente. Proba SQL cu rollback a confirmat accesul public la 5 corpuri, 24 de câmpuri pentru fragmente și 4 pentru media. Am verificat exemplele de energie, EMA, PID 2DOF, statistici de loop și paradoxul lui Simpson. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** Cele cinci lecții Global EN afișează exemplele verificate, cu 94 de formule randate și zero erori KaTeX. Supabase confirmă 60 de corpuri EN și aceleași hash-uri pentru cele cinci surse românești. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49024458979) a trecut.


## POST-MASTER AUDIT I — LOT 25 · FTC SDK, Lynx și RobotLog în Global EN

Punct de plecare: `63930072efcd43881b448b2ae549513af4f190f5`. Lotul traduce lecțiile 999526–999530. Am condensat explicații și recapitulări, păstrând exercițiile, cele 14 tabele, 52 de apariții ale linkurilor și toate cele 18 resurse încorporate. Am tradus titlurile și descrierile celor 16 fragmente și ale celor două materiale media.

Migrarea verifică hash-urile surselor RO și păstrează traducerile existente. Proba SQL cu rollback a confirmat accesul public la 5 corpuri, 32 de câmpuri pentru fragmente și 4 pentru media. Am verificat numeric compensarea tensiunii, conversiile de unități și cadre, calibrarea analogică, cuantizarea ADC, reprezentarea adreselor I²C și ordinea din replay. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** Cele cinci lecții Global EN afișează exemplele verificate, cu 23 de formule randate și zero erori KaTeX. Supabase confirmă 65 de corpuri EN și aceleași hash-uri pentru cele cinci surse românești. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49032331733) a trecut.


## POST-MASTER AUDIT I — LOT 26 · Gradle, Sloth și harta bibliotecilor în Global EN

Punct de plecare: `1e49a11e8da83691086ef8a2be428360e243beb8`. Lotul traduce lecțiile 999531–999535. Am condensat explicații și recapitulări, păstrând exercițiile, cele 18 tabele, 36 de apariții ale linkurilor, blocul de comenzi Gradle și toate cele 14 resurse încorporate. Am tradus titlurile și descrierile celor 12 fragmente și ale celor două capturi Sloth.

Migrarea verifică hash-urile surselor RO și păstrează traducerile existente. Proba SQL cu rollback a confirmat accesul public la 5 corpuri, 24 de câmpuri pentru fragmente și 4 pentru media. Am verificat numărul de provideri pe cele două classpath-uri și exemplul de configurare live cu rezultat 6 → 12. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** Cele cinci lecții Global EN afișează exemplele și toate cele 18 tabele. Am confirmat în browser și cele două capturi Sloth. Supabase confirmă 70 de corpuri EN și aceleași hash-uri pentru cele cinci surse RO. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49033145978) a trecut.


## POST-MASTER AUDIT I — LOT 27 · Arhitectura comenzilor și alegerea framework-ului în Global EN

Punct de plecare: `0d5f6fb538884e96a04d31f24584157696515348`. Lotul traduce lecțiile 999536–999540. Am condensat explicații și recapitulări, păstrând exercițiile, cele 17 tabele, 32 de apariții ale linkurilor și toate cele 12 fragmente încorporate. Titlurile și descrierile celor 12 fragmente sunt disponibile și în engleză.

Migrarea verifică hash-urile surselor RO și păstrează traducerile existente. Proba SQL cu rollback a confirmat accesul public la 5 corpuri și 24 de câmpuri pentru fragmente. Am verificat calculele pentru revenirea comenzii implicite în exemplul FTCLib și pentru timeout cu timp măsurat față de numărul de apeluri. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** În browser am confirmat conținutul EN în toate cele cinci lecții, toate cele 17 tabele și 12 fragmente, plus trei formule randate fără erori KaTeX. Supabase confirmă 75 de corpuri EN și aceleași hash-uri pentru cele cinci surse RO. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49034243649) a trecut.


## POST-MASTER AUDIT I — LOT 28 · Pedro 3 și Road Runner 1.0.x în Global EN

Punct de plecare: `72a7979e6c144e01bbff7cfb42e15bad135e5d09`. Lotul traduce lecțiile 999541–999545. Am condensat explicații și recapitulări, păstrând exercițiile, cele 12 tabele, 71 de apariții ale linkurilor, 17 fragmente și patru videoclipuri. Titlurile și descrierile resurselor sunt disponibile și în engleză.

Migrarea verifică hash-urile surselor RO și păstrează traducerile existente. Proba SQL cu rollback a confirmat accesul public la 5 corpuri, 34 de câmpuri pentru fragmente și 8 pentru media. Am verificat valorile din exemplele Bézier, de frânare, de confirmare a stabilității, de proiecție pe segment, de profil temporal și de expirare a unui RaceAction. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** În browser am confirmat conținutul EN în toate cele cinci lecții, toate cele 12 tabele, 17 fragmente și patru videoclipuri încorporate, plus 65 de formule randate fără erori KaTeX. Supabase confirmă 80 de corpuri EN și aceleași hash-uri pentru cele cinci surse RO. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49035834457) a trecut.


## POST-MASTER AUDIT I — LOT 29 · Road Runner și concurență în Global EN

Punct de plecare: `2b01e802b7fe06fb2ded050af79c74d0d398ac0a`. Lotul traduce lecțiile 999546–999550. Am condensat explicații și recapitulări, păstrând exercițiile, cele 9 tabele, 36 de apariții ale linkurilor și toate cele 17 fragmente. Am tradus titlurile și descrierile fragmentelor.

Migrarea verifică hash-urile surselor RO și păstrează traducerile existente. Proba SQL cu rollback a confirmat accesul public la 5 corpuri și 34 de câmpuri pentru fragmente. Am verificat exemplele de conversie, distanță de oprire, vârstă a probelor, așteptare la lock și creștere a cozii. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** În browser am confirmat conținutul EN în toate cele cinci lecții, toate cele 9 tabele și 17 fragmente, plus 23 de formule randate fără erori KaTeX. Supabase confirmă 85 de corpuri EN și aceleași hash-uri pentru cele cinci surse RO. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49037240390) a trecut.


## POST-MASTER AUDIT I — LOT 30 · Timing și estimarea stării în Global EN

Punct de plecare: `745e45a4c42a32b24324e7ce3baea419b3a733f7`. Lotul traduce lecțiile 999551–999555. Am condensat explicații și recapitulări, păstrând exercițiile, cele 4 tabele, 23 de apariții ale linkurilor, 10 fragmente și videoclipul MathWorks. Am tradus titlurile și descrierile resurselor.

Migrarea verifică hash-urile surselor RO și păstrează traducerile existente. Proba SQL cu rollback a confirmat accesul public la 5 corpuri, 20 de câmpuri pentru fragmente și 2 pentru media. Am verificat exemplele de timing, covarianță, latență și derivă, Kalman scalar cu măsurători lipsă și reluarea traiectoriei EKF. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** În browser am confirmat conținutul EN în toate cele cinci lecții, toate cele 4 tabele, 10 fragmente și videoclipul MathWorks, plus 129 de formule randate fără erori KaTeX. Verificarea locală strictă KaTeX confirmă aceleași 129 de formule. Migrarea recuperată corespunde exact celor cinci corpuri publicate. Supabase confirmă 90 de corpuri EN și aceleași hash-uri pentru cele cinci surse RO. [GitHub Actions](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49041396397) a trecut.

**Continuare preluată în Lotul 31:** 999556–999560 — Vision Fusion, State-Space Control, LQR, MPC și System Identification.


## POST-MASTER AUDIT I — LOT 31 · Vision Fusion, State-Space, LQR, MPC și identificare în Global EN

Punct de plecare: `ac435adedbbc2bbcc0ce0ffb4212860e0909482d`. Lotul traduce lecțiile 999556–999560. Am condensat explicații și recapitulări, păstrând calculele, exercițiile, tabelul de dimensiuni, cele 33 de apariții ale linkurilor, șapte fragmente și videoclipul MathWorks. Titlurile și descrierile celor opt resurse sunt disponibile în EN. Versiunea EN repară și lipsa barei inverse din comanda LaTeX `\qquad` a ecuației observatorului.

Migrarea verifică hash-urile surselor RO, păstrează traducerile existente și adaugă numai traduceri Global. Proba SQL cu rollback a confirmat accesul public la cinci corpuri, 14 câmpuri pentru fragmente și două pentru media. Am verificat numeric scorurile Mahalanobis și schimbarea corelației, discretizarea ZOH, rangurile și polii observatorului, calculele Riccati/LQR, costurile și fezabilitatea MPC, precum și fit-ul și interpolarea constantei de timp. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** În browser am confirmat conținutul EN în toate cele cinci lecții, tabelul, cele șapte fragmente (inclusiv schema CSV) și videoclipul MathWorks. Cele 93 de formule se randează fără erori KaTeX și trec verificarea locală strictă. Supabase confirmă 95 de corpuri EN, aceleași hash-uri pentru cele cinci surse RO și corespondența exactă dintre traducerile publicate și migrare.

[GitHub Actions pentru Lotul 31](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49042536120) a trecut.

**Continuare preluată în Lotul 32:** 999561–999565 — PID vs LQR vs MPC, Localization vs Mapping vs SLAM, Landmarks & Data Association, Pose Graph & Loop Closure și SLAM în FTC.


## POST-MASTER AUDIT I — LOT 32 · Comparație de control și fundamente SLAM în Global EN

Punct de plecare: `61906cfc6b4df9794199e52a59c860cccfeb87b5`. Lotul traduce lecțiile 999561–999565. Am condensat explicații și recapitulări, păstrând calculele, exercițiile, cele șase tabele, 35 de apariții ale linkurilor, trei fragmente și diagrama GTSAM. Titlurile și descrierile celor patru resurse sunt disponibile în EN; atribuirea și sursa diagramei sunt păstrate.

Migrarea verifică hash-urile surselor RO, păstrează traducerile existente și adaugă numai traduceri Global. Proba SQL cu rollback a confirmat accesul public la cinci corpuri, șase câmpuri pentru fragmente și două pentru media. Am verificat numeric comparația frânării liftului, transformarea reperului, minimizarea comună robot–reper, scorurile de asociere, distribuirea corecției de graf, ramurile Huber și transformarea map–odom. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** În browser am confirmat conținutul EN în toate cele cinci lecții, toate cele șase tabele, trei fragmente și încărcarea efectivă a imaginii GTSAM cu legenda EN. Cele 31 de formule se randează fără erori KaTeX și trec verificarea locală strictă. Supabase confirmă 100 de corpuri EN, aceleași hash-uri pentru cele cinci surse RO și corespondența exactă dintre traducerile publicate și migrare.

**Continuare preluată în Lotul 33:** 999566–999570 — Kinematics & Coordinate Transforms, AprilTag Clusters & SDK 12.0, Vision Performance & Camera Lifecycle, Simulation & Offline Testing și Mechanism State Machines.


## POST-MASTER AUDIT I — LOT 33 · Cinematică, vision, replay și mecanisme în Global EN

Punct de plecare: `b3d79bc2ecffc9f9747f576ef1602205a498c972`. Lotul traduce lecțiile 999566–999570, păstrând exemplele, exercițiile, cele 12 tabele, 29 de apariții ale linkurilor, zece fragmente și două imagini. Titlurile și descrierile celor 12 resurse sunt disponibile în EN. Migrarea verifică hash-urile surselor RO și păstrează traducerile existente.

Proba SQL cu rollback a confirmat accesul public la cinci corpuri, 20 de câmpuri pentru fragmente și patru pentru media. Am verificat transformările și round-trip-ul, cinematica mecanum, normalizarea, unghiul până la sticker, vârsta cadrelor și ordinea evenimentelor în replay. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** Browserul a confirmat toate cele cinci lecții EN, 12 tabele, zece fragmente și încărcarea ambelor imagini cu legende EN. Cele 18 formule se randează fără erori KaTeX și trec verificarea strictă locală. Supabase confirmă 105 corpuri EN, sursele RO neschimbate și corespondența exactă dintre migrare și traducerile publicate.

[GitHub Actions pentru Lotul 33](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49102720645) a trecut.

**Continuare preluată în Lotul 34:** 999571–999575 — Beam-break Projectile Detection, Driver Station, Driver Hub, Comunicații FTC și ESD.


## POST-MASTER AUDIT I — LOT 34 · Beam-break, dispozitive operator și diagnostic în Global EN

Punct de plecare: `e29ab4c86da248c76d60efd13507ad7c8bf679c1`. Lotul traduce lecțiile 999571–999575. Am condensat explicații și recapitulări, păstrând exemplele, exercițiile, cele 12 tabele, 50 de apariții ale linkurilor, nouă fragmente și trei imagini. Titlurile și descrierile celor 12 resurse sunt disponibile în EN, cu atribuirea imaginilor păstrată.

Migrarea verifică hash-urile surselor RO, păstrează traducerile existente și adaugă numai traduceri Global. Proba SQL cu rollback a confirmat accesul public la cinci corpuri, 18 câmpuri pentru fragmente și șase pentru media. Am verificat dwell time, polling/debounce, confirmarea și livrarea întârziată, frecvența afișării, media intervalelor și numerele lipsă din telemetrie. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** Browserul a confirmat toate cele cinci lecții EN, 12 tabele, nouă resurse text/cod (inclusiv stack trace-ul explicat) și încărcarea efectivă a celor trei imagini cu legende EN. Formula de dwell se randează fără erori KaTeX și trece verificarea strictă locală. Supabase confirmă 110 corpuri EN, aceleași hash-uri pentru cele cinci surse RO și corespondența exactă dintre migrare și traducerile publicate.

[GitHub Actions pentru Lotul 34](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49103422145) a trecut.

**Continuare preluată în Lotul 35:** 999576, 999577, 999584, 999585, 999586 — Homing și limite, Oprire/restart, Competition Manual, Robotul FTC și FTC Control System.


## POST-MASTER AUDIT I — LOT 35 · Homing, lifecycle și fundamente FTC în Global EN

Punct de plecare: `4abacdbfca826cb68195c13d25caeb3f794361c5`. Lotul traduce lecțiile 999576, 999577, 999584, 999585 și 999586, păstrând exemplele, exercițiile, cele 12 tabele, 65 de apariții ale linkurilor, patru fragmente și opt imagini. Titlurile și descrierile celor 12 resurse sunt disponibile în EN. Referințele manualului sunt datate explicit; TU02 este prezentat ca reper istoric, iar exemplele de reguli rămân dependente de sezon.

Migrarea verifică hash-urile surselor RO, păstrează traducerile existente și adaugă numai traduceri Global. Proba SQL cu rollback a confirmat accesul public la cinci corpuri, opt câmpuri pentru fragmente și 16 pentru media. Am verificat conversia encoder–deplasare, contactul și confirmarea homingului, prioritatea STOP, rearmarea neutră, distanța de oprire și calculele mecanice. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă; exemplul de homing este pentru axă orizontală și rămâne @Disabled.

**Verificare după publicare.** Browserul a confirmat toate cele cinci lecții EN, 12 tabele, patru fragmente și încărcarea efectivă a celor opt imagini cu legende EN. Formula se randează fără erori KaTeX și trece verificarea strictă locală. Supabase confirmă 115 corpuri EN, aceleași hash-uri pentru cele cinci surse RO și corespondența exactă dintre migrare și traducerile publicate.

[GitHub Actions pentru Lotul 35](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49105689195) a trecut.

**Continuare preluată în Lotul 36:** 999587, 999588, 999589, 999591, 999592 — Meciul FTC, Events & competiții, BIOBUZZ 2026–2027, Prima autonomie completă și Matematică pentru control FTC.


## POST-MASTER AUDIT I — LOT 36 · Meciuri, competiții, BIOBUZZ, autonomie și matematică în Global EN

Punct de plecare: `7cd84c4771ea60a12119e402678f991210aac221`. Lotul traduce lecțiile 999587, 999588, 999589, 999591 și 999592. Am condensat explicații și recapitulări, păstrând exemplele, exercițiile, cele 11 tabele, 76 de apariții ale linkurilor, trei fragmente, patru videoclipuri și două imagini. Titlurile și descrierile celor nouă resurse sunt disponibile în EN. Exemplele de regulament păstrează explicit edițiile TU12 și DECODE TU32, iar registrul de sezon păstrează data de 5 decembrie 2026 a sursei; traducerea nu revendică o reverificare a ultimei ediții a regulamentului.

Migrarea verifică hash-urile surselor RO, păstrează traducerile existente și adaugă numai traduceri Global. Proba SQL cu rollback a confirmat accesul public la cinci corpuri, șase câmpuri pentru fragmente și 12 pentru media. Am verificat totalurile și exercițiul de avansare, SWARM, conversia TPS–RPM, panta și acumularea erorii, contribuțiile PID, efectul timpului de eșantionare, eroarea de pose, sosirea înaintea deadline-ului și respingerea după alunecare în pauză. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă; exemplele de autonomie rămân @Disabled.

**Verificare după publicare.** Browserul a confirmat toate cele cinci lecții EN, 11 tabele, trei fragmente, patru videoclipuri încorporate și încărcarea efectivă a ambelor imagini cu legende EN. Cele 58 de formule se randează fără erori KaTeX și trec verificarea strictă locală. Supabase confirmă 120 de corpuri EN, aceleași hash-uri pentru cele cinci surse RO și corespondența exactă dintre migrare și traducerile publicate.

[GitHub Actions pentru Lotul 36](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49107562938) a trecut.

**Continuare preluată în Lotul 37:** 999594, 999619, 999620, 999621, 999623 — Matematica senzorului de culoare, Lungimea de arc, Curba Bézier, Continuitatea între curbe și Curbura/accelerația laterală.


## POST-MASTER AUDIT I — LOT 37 · Clasificare de culoare și geometria curbelor în Global EN

Punct de plecare: `d81bb88da4ed4d648530e9d1408243aaf27492dc`. Lotul traduce lecțiile 999594, 999619, 999620, 999621 și 999623, păstrând demonstrațiile, exemplele, exercițiile, cele trei tabele, 23 de apariții ale linkurilor și imaginea clasificării RGB. Titlul și legenda imaginii sunt disponibile în EN. Referințele API păstrează versiunile discutate în sursă, Pedro 3.0.2 și Road Runner 1.0.1.

Migrarea verifică hash-urile surselor RO, păstrează traducerile existente și adaugă numai traduceri Global. Proba SQL cu rollback a confirmat accesul public la cinci corpuri și două câmpuri pentru media. Am verificat normalizarea și clasamentele RGB, marja de respingere, saturația și distanța circulară hue, identitățile subdivizării De Casteljau pe eșantioane, derivatele locale și raportul curburilor, integrala analitică de referință, trapezele/Simpson și coardele, încadrarea prin poligoane de control și bugetele de accelerație/viteză/frânare. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** Browserul a confirmat toate cele cinci lecții EN, trei tabele și încărcarea efectivă a imaginii cu legenda EN. Cele 199 de formule se randează fără erori KaTeX și trec verificarea strictă locală. Supabase confirmă 125 de corpuri EN, aceleași hash-uri pentru cele cinci surse RO și corespondența exactă dintre migrare și traducerile publicate.

[GitHub Actions pentru Lotul 37](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49157259408) a trecut.

**Continuare preluată în Lotul 38:** 999624–999628 — Markeri în autonomie, Traseu/heading/traiectorie, Regresie în Pedro AutoTune, Pole placement pentru PI de viteză și Hermite quintic în Road Runner.


## POST-MASTER AUDIT I — LOT 38 · Markeri, traiectorii, AutoTune, PI și Hermite quintic în Global EN

Punct de plecare: `90f010f431734d5ca3787c20bac790bbffbb04d5`. Lotul traduce lecțiile 999624–999628, păstrând demonstrațiile, exemplele, exercițiile, cele trei tabele și 29 de apariții ale linkurilor. Acest grup nu conține resurse media sau fragmente încorporate. Referințele API păstrează versiunile discutate în sursă, Pedro 3.0.2 și Road Runner 1.0.1.

Migrarea verifică hash-urile surselor RO, păstrează traducerile existente și adaugă numai traduceri Global. Proba SQL cu rollback a confirmat accesul public la cinci corpuri. Am verificat programarea și confirmarea markerilor, fracția parametrică, plafonul datorat heading-ului și fezabilitatea scalară a vitezelor, eroarea estimării platoului, regresia opririi, ponderile modurilor PI cu feedforward, depășirea și polii modelului eșantionat. Reconstrucția quintică a trecut cele șase condiții la capete și comparația cu forma Bézier pentru mai multe seturi de date. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă; pragurile de eșantionare din exemplu sunt ale modelului și ordinii sale de actualizare.

**Verificare după publicare.** Browserul a confirmat toate cele cinci lecții EN și trei tabele. Cele 143 de formule se randează fără erori KaTeX și trec verificarea strictă locală. Supabase confirmă 130 de corpuri EN, aceleași hash-uri pentru cele cinci surse RO și corespondența exactă dintre migrare și traducerile publicate.

[GitHub Actions pentru Lotul 38](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49276448521) a trecut.

**Continuare preluată în Lotul 39:** 999629, 999680, 999681, 999682, 999683 — Regresie liniară Road Runner kS/kV, Motor DC cu perii, Electricitate pentru FTC, Modelul matricial/funcția de transfer a motorului și Inductanță/Back EMF.


## POST-MASTER AUDIT I — LOT 39 · Regresie, motor DC, electricitate și Back EMF în Global EN

Punct de plecare: `77c19d0b2e0790646b352d16a213ae8352a4e8a7`. Lotul traduce lecțiile 999629, 999680, 999681, 999682 și 999683. Am păstrat demonstrațiile, exemplele, exercițiile, tabelul de măsurări și 24 de apariții ale linkurilor. Acest grup nu conține resurse media sau fragmente încorporate. Referința Forward Ramp păstrează versiunea discutată în sursă, rr:ftc:0.1.25.

Migrarea verifică hash-urile surselor RO, păstrează traducerile existente și adaugă numai traduceri Global. Proba SQL cu rollback a confirmat accesul public la cinci corpuri. Am verificat regresia OLS și confuzia viteză–accelerație, conversia kV, cuplul și comutația, bilanțurile putere/energie, echilibrele motorului cu și fără sarcină, actualizarea Euler din stările vechi, răspunsul Laplace, polii continui/discreți, plasarea polilor prin feedback de stare și răspunsurile RL/Back EMF. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă; cifrele circuitelor și motoarelor sunt exemplele ipotetice ale lecțiilor.

**Verificare după publicare.** Browserul a confirmat toate cele cinci lecții EN și tabelul. Cele 138 de formule se randează fără erori KaTeX și trec verificarea strictă locală. Supabase confirmă 135 de corpuri EN, aceleași hash-uri pentru cele cinci surse RO și corespondența exactă dintre migrare și traducerile publicate.

[GitHub Actions pentru Lotul 39](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49277748651) a trecut.

**Continuare preluată în Lotul 40:** 999684–999688 — Funcții de mai multe variabile, Transformări liniare, Integrale de contur, Ecuații diferențiale și Stabilitate Lyapunov.


## POST-MASTER AUDIT I — LOT 40 · Multivariabile, transformări, contururi, ODE și Lyapunov în Global EN

Punct de plecare: `bf6869dd488d51cfd8232579da0bf6624f639e56`. Lotul traduce lecțiile 999684–999688, păstrând demonstrațiile, exemplele, exercițiile, tabelul de integrare numerică și 22 de apariții ale linkurilor. Acest grup nu conține resurse media sau fragmente încorporate. Exemplul MPC explicitează dinamica scalară, limita de comandă și costul de etapă confirmate în implementarea laboratorului.

Migrarea verifică hash-urile surselor RO, păstrează traducerile existente și adaugă numai traduceri Global. Proba SQL cu rollback a confirmat accesul public la cinci corpuri. Am verificat Taylor/Jacobianul și eroarea de heading, transformările și modurile proprii, integralele complexe prin cuadratură pe contururi nesingulare, Euler/Heun/RK4 și condițiile inițiale, anularea termenilor elastici din derivata energiei și scăderea costului MPC pentru stări fezabile, inclusiv inegalitatea terminală. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Validarea pe robot rămâne deschisă; argumentele de stabilitate păstrează ipotezele și domeniul modelului nominal.

**Verificare după publicare.** Browserul a confirmat toate cele cinci lecții EN și tabelul. Cele 140 de formule se randează fără erori KaTeX și trec verificarea strictă locală. Supabase confirmă 140 de corpuri EN, aceleași hash-uri pentru cele cinci surse RO și corespondența exactă dintre migrare și traducerile publicate.

[GitHub Actions pentru Lotul 40](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49279460563) a trecut.

**Continuare preluată în Lotul 41:** 999689–999693 — FTCLib PIDFController 2.1.1, Anti-windup back-calculation, Limitarea contribuției integrale, Integrarea condiționată și Limelight 3A cu suport panoramic.


## POST-MASTER AUDIT I — LOT 41 · FTCLib PIDF, anti-windup și urmărire panoramică în Global EN

Punct de plecare: `c0273ae88b07e39518f7f789402fcb99cbae032c`. Lotul traduce lecțiile 999689–999693, păstrând exemplele, exercițiile, tabelul de ordine a actualizărilor, 15 apariții ale linkurilor și trei fragmente Java. Titlurile și descrierile fragmentelor sunt disponibile în EN; codul canonic rămâne identic. Semantica FTCLib este explicit legată de versiunea 2.1.1.

Migrarea verifică hash-urile surselor RO, păstrează traducerile existente și adaugă numai traduceri Global. Proba SQL cu rollback a confirmat accesul public la cinci corpuri și șase câmpuri pentru fragmente. Am verificat numeric contribuțiile PIDF și cazurile de țintă/perioadă, back-calculation și reziduul după feedforward/limitare în volți, clamparea și schimbarea Ki, regula condiționată la ambele limite și diferența dintre comanda curentă și candidat. Pentru standul Limelight am verificat conversia rad/s–TPS, interpolarea encoderului și alinierea captură–citire, inclusiv trecerea unghiului prin ±180°. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Compilarea Java este validarea anterioară descrisă în sursă; în acest lot au fost reverificate aritmetica și regulile, fără modificarea fragmentelor. Validarea pe robot rămâne deschisă.

**Verificare după publicare.** Browserul a confirmat toate cele cinci lecții EN, tabelul și trei fragmente. Cele 56 de formule se randează fără erori KaTeX și trec verificarea strictă locală. Supabase confirmă 145 de corpuri EN, aceleași hash-uri pentru cele cinci surse RO și corespondența exactă dintre migrare și traducerile publicate.

[GitHub Actions pentru Lotul 41](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49281475307) a trecut.

**Continuare preluată în Lotul 42:** 999694, 999695, 999696, 999707, 999708 — Limelight timestamp/predicție, EMA și frecvență, Kalman unghi/viteză, Atelier FTC și Șubler/măsurare/toleranțe.


## POST-MASTER AUDIT I — LOT 42 · Latență, EMA, Kalman și primele ateliere mecanice în Global EN

Punct de plecare: `02909bab53af90babcaff5fee608417d4208c629`. Lotul traduce lecțiile 999694, 999695, 999696, 999707 și 999708. Am păstrat exemplele, exercițiile, cele cinci tabele, 51 de apariții ale linkurilor, fragmentul EMA, cinci imagini și videoclipul Mitutoyo. Titlurile și descrierile celor șapte resurse sunt disponibile în EN, cu atribuirea și licențele imaginilor păstrate. Atelierul are 2293 de cuvinte, iar lecția de măsurare 2020, cu explicații suplimentare de predare și verificare a coordonatelor. Prețurile sunt explicit un reper istoric al sursei din 5 decembrie 2026, nu oferte reverificate.

Migrarea verifică hash-urile surselor RO, păstrează traducerile existente și adaugă numai traduceri Global. Proba SQL cu rollback a confirmat accesul public la cinci corpuri, două câmpuri pentru fragment și 12 pentru media. Am verificat transportul temporal al unghiului, invarianta EMA la durata totală pentru intrare constantă, câștigurile Kalman, echivalența Joseph și scalarea Q, totalurile coșului istoric, conversiile inch–mm, nonierul, centrele găurilor, jocurile și variația indicată. Au trecut 156 de teste locale, verificarea release-ului și buildul web mobil. Codul canonic EMA rămâne identic; validarea pe robot și probele fizice de atelier rămân deschise.

**Verificare după publicare.** Browserul a confirmat toate cele cinci lecții EN, cinci tabele, fragmentul, videoclipul și încărcarea efectivă a celor cinci imagini cu legende EN. Cele 39 de formule se randează fără erori KaTeX și trec verificarea strictă locală. Supabase confirmă 150 de corpuri EN, aceleași hash-uri pentru cele cinci surse RO și corespondența exactă dintre migrare și traducerile publicate.

[GitHub Actions pentru Lotul 42](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49314776325) a trecut.

**Continuare preluată în Lotul 43:** 999709–999713 — Șuruburi/piulițe/șaibe/strângere, Tablă/profile/imprimare 3D/fabricație, goBILDA/REV DUO, CAD parametric și Axe/rulmenți/transmisii.


## POST-MASTER AUDIT I — LOT 43 · Prinderi, fabricație, kituri, CAD și transmisii în Global EN

Punct de plecare: 04874215eb0b48474b5d75302c5ad96f3c497d2f. Lotul traduce lecțiile 999709–999713, inclusiv completările despre filamente, servouri Axon/REV/goBILDA, reductoare, roți și conversii CAD. Am păstrat exemplele, exercițiile, cele 10 tabele, 133 de apariții ale linkurilor și toate cele 24 de resurse: 19 imagini și cinci videoclipuri. Titlurile și legendele resurselor sunt disponibile în EN, cu atribuirea și licențele păstrate. Lecțiile au, în ordine, 2335, 2584, 2587, 2422 și 2284 de cuvinte după eliminarea marcajelor HTML; fiecare depășește 2000 de cuvinte. Explicațiile au fost condensate fără eliminarea laboratoarelor sau exemplelor de calcul.

Migrarea verifică hash-urile surselor RO, păstrează traducerile existente și adaugă numai traduceri Global. Proba SQL cu rollback a confirmat accesul public la cinci corpuri și 48 de câmpuri pentru media. Cele 42 de verificări numerice au acoperit lungimile de șurub, protruzia și filetul orb, conversia TPI, cuplul de forțe, cantitățile BOM, forța la horn, TPS–RPM și encoderul, lanțurile de cote CAD, simetria și fanta, eroarea locală de gaură, rapoartele și randamentele compuse, viteza roții, înfășurarea, diametrele de pas și lungimea aproximativă a curelei. Au trecut 156 de teste locale, verificarea release-ului v158 și buildul web mobil. Nu există formule delimitate pentru KaTeX în acest lot; calculele sunt text simplu. Validarea fizică a îmbinărilor, printurilor și transmisiilor rămâne deschisă.

Am reverificat paginile oficiale Bambu Lab pentru arhitectura X2D și încetarea fabricației X1, desenul REV Color Sensor V3 pentru M3 clearance/32 mm și documentația Axon MAX MK2/goBILDA 2000-0025-0502 pentru distincțiile de model și mod de funcționare. Pagina de ajutor SOLIDWORKS a returnat numai structura de navigare, iar manualul Blender nu a fost accesibil prin căutare; pașii de export păstrează fluxul sursei și necesită verificarea versiunii instalate. Nu sunt oferte de cumpărare, recomandări de clasament sau o reverificare a regulamentului actual de sezon.

**Verificare după publicare.** Browserul a confirmat toate cele cinci corpuri EN, cele 10 tabele, 19 elemente imagine cu texte alternative EN și cinci iframe-uri video. Încărcarea binară a tuturor imaginilor lazy nu a fost verificată în acest lot. Supabase confirmă 155 de corpuri EN, aceleași hash-uri pentru cele cinci surse RO și corespondența exactă dintre migrare și traducerile publicate. Conținutul canonic RO și conținutul echipei InfotronX nu au fost modificate.

[GitHub Actions pentru Lotul 43](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49358560008) a trecut.

**Continuare preluată în Lotul 44:** 999714, 999715, 999716, 999726, 999727 — Ansambluri CAD/mates/cursă/interferențe, Șasiu/braț/lift/intake, Din CAD în atelier/desen/BOM/prima piesă, Bride/adezivi/cărucior și Atelier de cabluri/sertizare/lipire/verificare.


## POST-MASTER AUDIT I — LOT 44 · Ansambluri, mecanisme și predarea în atelier în Global EN

Punct de plecare: 3b1bb72905d7e7bd5cd2dce4cebff68f9044e58e. Lotul traduce lecțiile 999714, 999715, 999716, 999726 și 999727. Am păstrat exemplele, exercițiile, cele cinci tabele, 66 de apariții ale linkurilor și toate cele nouă resurse: opt imagini și un videoclip. Titlurile și legendele resurselor sunt disponibile în EN, cu atribuirea și licențele păstrate. Primele trei lecții au 2037, 2454 și 2049 de cuvinte; atelierele concentrate au 817 și 855. Lecția de fabricație include o explicație suplimentară de citire și predare a fișei de inspecție. Linkurile și fișierele descărcabile canonice au fost păstrate.

Migrarea verifică hash-urile surselor RO, păstrează traducerile existente și adaugă numai traduceri Global. Proba SQL cu rollback a confirmat accesul public la cinci corpuri și 18 câmpuri pentru media. Cele 56 de verificări numerice acoperă toleranțele de clearance și stiva axială, momentele gravitaționale, circumferința tamburului, cinematica mecanum directă/inversă și normalizarea, centrul de masă și estimarea răsturnării, cântărirea pe punți, ajustajele, schimbarea originii CAD, cantitățile BOM și sarcina idealizată pe roțile căruciorului. Au trecut 156 de teste locale, verificarea release-ului v158 și buildul web mobil. Calculele sunt text simplu, fără formule delimitate KaTeX. Validarea fizică a mecanismelor, cablurilor, prinderilor și căruciorului rămâne deschisă.

Am consultat documentația oficială Onshape pentru mates, ghidul HSE INDG249 pentru fum de flux și manualele REV ale Hub-urilor. Referințele R609/R610/R612/R613 și E507 păstrează explicit contextul BIOBUZZ TU12 al sursei; traducerea cere verificarea ediției aplicabile evenimentului și nu revendică o reverificare a regulamentului actual. Limitele rigide de răsturnare sunt estimări ale modelului și nu comenzi de test.

**Verificare după publicare.** Browserul a confirmat toate cele cinci corpuri EN, cinci tabele, opt elemente imagine cu texte alternative EN și un iframe video. Încărcarea binară a tuturor imaginilor lazy nu a fost verificată în acest lot. Supabase confirmă 160 de corpuri EN, aceleași hash-uri pentru cele cinci surse RO, corespondența exactă dintre migrare și corpurile publicate și toate cele 18 etichete media identice. Conținutul canonic RO și conținutul echipei InfotronX nu au fost modificate.

[GitHub Actions pentru Lotul 44](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49364564985) a trecut.

**Continuare preluată în Lotul 45:** 999728–999732 — Materiale industriale/fabricația structurii, Angrenaje/profile de curea/PTO, Glisiere MiSUMI/Viper/șnur/curea, Clești/intake/sortare și Șasiu custom/cadru în H/rigiditate/vibrații.


## POST-MASTER AUDIT I — LOT 45 · Materiale, transmisii, glisiere, intake și șasiu în Global EN

Punct de plecare: 9ceb042c1b3a79844dec23b8424c10a3ebb62b1a. Lotul traduce lecțiile 999728–999732, păstrând exemplele, exercițiile, cele patru tabele, 46 de apariții ale linkurilor și toate cele șapte imagini. Titlurile și legendele imaginilor sunt disponibile în EN, cu atribuirea și licențele păstrate. Atelierele concentrate au, în ordine, 803, 842, 1207, 910 și 768 de cuvinte după eliminarea marcajelor HTML. Termenul ambiguu „roată liberă” din exemplul de transmisie este redat „simple idler”, potrivit explicației despre roata intermediară, fără a-l confunda cu un cuplaj unisens.

Am verificat documentația oficială goBILDA și am semnalat explicit în EN că pagina Viper cu glisiere de 336 mm și PDF-ul 3210-0004-0004 pentru glisiere de 240 mm reprezintă variante diferite. Linkurile existente rămân păstrate; instrucțiunea cere folosirea manualului exact pentru SKU-ul montat. Pagina FIRST listează manualul complet TU13, iar secțiunea de construcție consultată este TU08; R801 a fost verificată în acea secțiune pentru distincția dintre transportul mecanic cu role și sistemele de aer/vacuum restricționate. Linkul Gates nu a fost accesibil prin căutare; compatibilitatea profilelor rămâne de confirmat pentru SKU-ul și catalogul ales.

Migrarea verifică hash-urile surselor RO, păstrează traducerile existente și adaugă numai traduceri Global. Proba SQL cu rollback a confirmat accesul public la cinci corpuri și 14 câmpuri pentru media. Cele 44 de verificări numerice acoperă scalarea momentului geometric de inerție și a masei secțiunii, rapoartele și randamentele compuse, bilanțul de putere, diametrele de pas și roata intermediară, comparația tambur/curea la razele specificate, conservarea lungimii în cascada descrisă, diametrul de înfășurare, geometria cleștelui, brațul perpendicular, matricea încercărilor, deplasarea centrului de masă, frecvențele de rotație și transferul de sarcină între punți. Au trecut 156 de teste locale, verificarea release-ului v158 și buildul web mobil. Calculele sunt text simplu, fără delimitări KaTeX. Validarea fizică a PTO, lifturilor, intake-ului și structurii rămâne deschisă.

**Verificare după publicare.** Browserul a confirmat toate cele cinci corpuri EN, patru tabele, șapte elemente imagine cu texte alternative EN și nota privind variantele Viper. Încărcarea binară a tuturor imaginilor lazy nu a fost verificată în acest lot. Supabase confirmă 165 de corpuri EN, aceleași hash-uri pentru cele cinci surse RO, corespondența exactă dintre migrare și corpurile publicate și toate cele 14 etichete media identice. Conținutul canonic RO și conținutul echipei InfotronX nu au fost modificate.

[GitHub Actions pentru Lotul 45](https://github.com/KiyamaPaD/FTC-Programming-Atlas/actions/runs/49366494397) a trecut.

**Continuare preluată în Lotul 46:** 999030, 999733 și 999734 — Introducere în FIRST, Teren BIOBUZZ/montaj/toleranțe/autonomie și Flywheel/hood/turelă. Interogarea tuturor nodurilor Global cu corp canonic nevid a identificat numai aceste trei corpuri fără traducere EN. După traducere urmează verificarea finală a acoperirii, inclusiv câmpurile și resursele asociate.


## POST-MASTER AUDIT I — LOT 46 · Ultimele corpuri EN și audit de acoperire

Punct de plecare: 09bdfc61deec2c13bb7d07cbfd0d3de05c1471a7. Traduse 999030, 999733 și 999734: FIRST/organizare, teren BIOBUZZ și flywheel/hood/turelă. Explicațiile au fost condensate, iar referințele au fost consolidate într-un index cu toate cele 50 de apariții ale linkurilor originale. Păstrate șapte tabele și două imagini, cu titluri și legende EN. Datele de înscriere sunt repere ale ghidului sursă, nu termene actuale garantate; toleranțele păstrează explicit TU12/checklist 26–27.3. Nu s-a revendicat reverificarea acestor ediții.

Proba SQL cu rollback confirmă trei corpuri publice. Calculele limitelor de toleranță, clearance-ului, unghiului hood-ului, raportului turelei și deplasării tangențiale au fost verificate. Au trecut 156 de teste și release/build mobil. Validarea fizică rămâne deschisă. Nu s-a efectuat verificare în browser pentru acest lot.

Auditul SQL a confirmat 168/168 corpuri, 168/168 titluri, 137/137 titluri și legende media. A identificat două fragmente Slothboard la 999532 fără etichete EN; au fost completate patru câmpuri pentru 2216/2217, fără schimbarea codului. Conținutul RO și InfotronX nu au fost modificate.

Continuare: verificare editorială și vizuală finală, denumiri descriptive în indexurile consolidate ale lotului 46, acoperirea overview/roadmap și verificarea că nu există traduceri învechite față de reviziile canonice. Acoperirea existenței traducerilor nu dovedește echivalență editorială completă.


## CSE — integrarea RO a arhitecturii (15 decembrie 2026)

Publicată extensia CSE-01 în nodul Global existent 999586, păstrând textul și resursele anterioare. Aproximativ 3693 de cuvinte în corpul integrat, după eliminarea tagurilor. Adăugate traseul conceptual setPower, separarea Android/firmware, proprietarul comenzii, unități și encoder, laborator nealimentat cu rezultat așteptat/observat/revenire, evaluare și glosar. Exemple neutre, fără identificarea echipelor sau incidentelor private.

Migrarea are gardă pe hash-ul RO anterior. EN existent rămâne disponibil cu notă explicită că extensia RO nu este încă tradusă. InfotronX nu este modificat. Proba SQL cu rollback confirmă accesul public, iar verificarea după publicare confirmă secțiunea CSE și nota EN. Au trecut 156 de teste locale și release/build mobil. Calculele exemplului: 1120/560=2 rotații/s, 120 rpm; reducerea externă 3:1 dă 40 rpm. Hardware nevalidat; fotografii suplimentare rămân MEDIA REQUIRED.

Stadiu: CSE-01 integrat. CSE-02–05 rămân de dezvoltat; nu sunt declarate publicate. Noua ramură nu este completă. Următorul pas este Control Hub în profunzime și integrarea progresivă a celorlalte teme ale primului lot.


## CSE-02 — Control Hub în profunzime, RO

Integrat ca un capitol dedicat în nodul Global existent 999483, fără nod duplicat sau schimbare de graph. Corpul integrat are aproximativ 3776 de cuvinte; nu este revendicat un nod nou de 2000 de cuvinte. Păstrate conținutul și resursele anterioare. Secțiunea adaugă separarea plăcilor Android/I/O, RAM versus eMMC/card, identificarea porturilor, alimentare versus semnal, diagnostic, laborator pasiv, evaluare și glosar. Surse consultate: REV Control Hub Specifications, REV Updating Firmware și FIRST Control Hub Ports. Citirea ulterioară a paginii FIRST a eșuat, însă conținutul inițial a fost accesibil; specificațiile folosite au fost confirmate în REV.

Proba SQL cu rollback și rol anon a trecut. Au trecut 156 de teste și release/build mobil. Modificat numai Global 999483 și nota de decalaj editorial EN. Nu sunt fotografii suplimentare cu drepturi verificate sau teste hardware executate; acestea rămân cerințe deschise. EN al extensiei se face ulterior. Urmează CSE-03, extinderea 999529 pentru Expansion Hub/RS485.


## CSE-03 — Expansion Hub și RS485, RO

Integrat în Global 999529, în articolul existent, păstrând secțiunile avansate și toate resursele. Corpul integrat are aproximativ 2294 de cuvinte după eliminarea tagurilor. Adăugate protocolul de izolare, modul/port/nume logic, configurație versus detectare, adrese în topologii diferite, revenire și laborator cu trei dosare conceptuale.

Surse primare consultate: REV Adding an Expansion Hub și Expansion Hub Troubleshooting; FIRST wiki Using Two Expansion Hubs. Explicită distincția dintre Control Hub + un Expansion Hub și configurația istorică telefon + două Expansion Hub-uri. Nu se recomandă schimbarea adresei ca ritual. Referințele istorice la regulament nu sunt prezentate ca reguli actuale.

Proba SQL cu rollback și rol anon a trecut; 156 de teste și release/build mobil trecute. EN anterior păstrat cu notă CSE-03-pending; extensia este numai RO. Fără date private sau incidente de echipă, fără validare hardware pretinsă. Capturile suplimentare rămân MEDIA REQUIRED. Urmează CSE-04, Driver Hub.


## CSE-04 — Driver Hub ca stație de operare, RO

Integrat în Global 999573, păstrând articolul și resursele anterioare. Corpul integrat are aproximativ 2377 de cuvinte după eliminarea tagurilor. Adăugate separarea Android/DS/pairing/intrări, configurarea inițială versus operarea robotului, evidența versiunilor și a stării consolei, rolul sunetului, atribuirea gamepadurilor și verificarea revenirii într-o stare cunoscută. Laboratorul pasiv include rezultat așteptat, observații și revenire; evaluarea separă corelația de cauza unei remedieri.

Surse primare consultate: REV Driver Hub Getting Started, REV Driver Hub Troubleshooting și FIRST Troubleshooting Common Issues. Nu sunt inventate meniuri sau versiuni curente. Recomandarea pentru volum este o practică de operare pentru avertismente, fără afirmații despre performanța robotului.

Proba SQL cu rollback și rol anon a trecut; după publicare au fost confirmate secțiunea RO și nota CSE-04-pending din EN. Au trecut 156 de teste și release/build mobil. Extensia EN rămâne pentru etapa de traducere. Fără incidente private, validare hardware sau verificare în browser pretinse. Capturile suplimentare rămân MEDIA REQUIRED. Urmează CSE-05 — alimentare și defecte.


## CSE-05 — Alimentare și defecte, RO

Integrat în Global 999490 (Power Diagnostics), păstrând textul și resursele anterioare. Aproximativ 2587 de cuvinte în corpul integrat, dintre care 1441 în extensie, după eliminarea tagurilor. Acesta este un capitol într-un nod existent, nu un nod nou de 2000 de cuvinte. Legături către 999681 și 999517, fără duplicarea lecțiilor. Extensia acoperă traseul comun și ramurile alimentării, separarea puterii de comunicație, clasificarea evenimentelor, limitele eșantionării, comparația controlată între baterii, inspecția fără alimentare și recuperarea verificată. Laboratorul pasiv are trei dosare fictive cu observație/ipoteze/verificare/revenire și repere de corectare.

Surse primare consultate: FIRST Robot Wiring Guide, FIRST Power Management Best Practices, REV 12V Battery Best Practices and Troubleshooting, REV Control Hub Troubleshooting. Exemplul ipotetic de 0,03 ohmi produce 0,30 V/3 W la 10 A și 0,60 V/12 W la 20 A; nu este prag hardware. Nu sunt recomandate defecte provocate, blocaje intenționate sau mișcarea cablurilor pe robot activ.

Proba SQL cu rollback și rol anon a trecut, iar după publicare au fost confirmate secțiunea RO și nota CSE-05-pending în EN. Au trecut 156 de teste și release/build mobil. Global generic, fără incidente private; extensia este numai RO. Validarea hardware, media suplimentară și verificarea în browser nu sunt revendicate. README CSE actualizat pentru integrarea CSE-01–05; ramura de 36 de teme nu este declarată completă.


## CSE-06 — Stație de diagnostic HDMI, RO

Integrat în Global 999493 (service și diagnostic), fără nod duplicat. Textul și resursele anterioare sunt păstrate, iar legăturile trimit la 999483, 999490 și 999530. Aproximativ 2649 de cuvinte în corpul integrat, 1794 în extensie, după eliminarea tagurilor. Adăugate conexiunile HDMI/USB/alimentare, rolurile distincte ale porturilor, trusa și alternativele, procedura locală fără activarea unui OpMode, No Signal versus ecran negru, intrări USB versus afișaj, Android funcțional fără RC, conservarea dovezilor, fișa de predare și trei dosare fictive pentru laborator pasiv. Extensia nu este prezentată ca nod nou de 2000 de cuvinte.

Surse primare consultate: REV Control Hub Specifications, REV Hardware Client Control Hub și Troubleshooting, FIRST Control Hub Ports și FIRST Self-Inspect. Accesarea inițială a paginii FIRST Ports și a sursei raw a eșuat; căutarea în al doilea motor a returnat documentația oficială și a confirmat diferența USB-C/Mini-USB. Nu sunt inventate capturi, versiuni OS, meniuri sau rezultate hardware. Inventarul meniurilor aparține CSE-07; debugging-ul CSE-08.

Proba SQL cu rollback și rol anon a trecut; publicarea a confirmat secțiunea RO și nota CSE-06-pending în EN. Au trecut 156 de teste și release/build mobil. Laboratorul este pasiv, validarea fizică și media suplimentară rămân deschise; nu s-a executat verificare în browser. Global conține numai documentație și exemple neutre. Urmează CSE-07 — Android Settings Complete Tour, cu cerința de capturi autentice pentru OS-ul identificat.


## CSE-07 — Android Settings, nucleu documentat RO; audit pe dispozitiv deschis

Publicat în Global 999493, după CSE-06, cu păstrarea textului și resurselor anterioare. Aproximativ 4756 de cuvinte în corpul integrat; extensia are aproximativ 2109 cuvinte după eliminarea tagurilor. Acoperă separarea Android Settings/RC/Console/DS, inventarul versiunilor, clasificările RECOMMENDED/OPTIONAL/LEAVE DEFAULT/ADVANCED/DO NOT MODIFY WITHOUT DOCUMENTED REASON, calea documentată pentru AP, matrice pentru zece familii de setări, sunet CH versus DS, timp, permisiuni, opțiuni avansate, protocol de audit, trei dosare fictive, evaluare și glosar.

Stadiul nu este „Complete Tour validat”. Nu avem capturi sau inventar direct de pe un Control Hub cu OS identificat; locațiile și defaulturile neconfirmate sunt explicit DEVICE AUDIT PENDING / MEDIA REQUIRED. Nicio cale de meniu de pe Driver Hub sau Android generic nu este certificată pentru Control Hub. Valoarea observată, defaultul documentat și recomandarea sunt separate. Întrebarea opțională despre versiunea instalată nu blochează publicarea nucleului documentat și nu justifică presupunerea unei versiuni.

Surse consultate: REV Managing Wi-Fi, Updating Wi-Fi Settings, Control Hub OS Changelog, Managing Settings; FIRST Driver Hub Tips; Android Developers Developer Options și Android Help permissions. Calea RHC2/Console este atribuită documentației REV; migrarea 5 GHz/auto este legată explicit de OS 1.1.2. Nu se pretinde că este versiunea instalată sau cea mai nouă. Nu se revendică starea implicită USB debugging pe CH. Nu sunt recomandate modificări arbitrare ale proceselor, GPU sau securității.

Proba SQL cu rollback și rol anon confirmă secțiunea nouă și păstrarea CSE-06. Verificarea după publicare confirmă secțiunea, statutul parțial și nota EN CSE-07-pending. Au trecut 156 de teste și release/build mobil. Fără verificare în browser sau validare hardware pretinse; laborator pasiv. Extensia EN rămâne pentru etapa de traducere. Urmează CSE-08 — Developer Options & USB Debugging; auditul vizual CSE-07 rămâne deschis.


## CSE-08 — Developer Options & USB Debugging, RO

Integrat în Global 999469 (Android Studio), păstrând textul și resursele anterioare. Aproximativ 4664 de cuvinte în corpul integrat, 1850 în extensie după eliminarea tagurilor. Adăugate client/server/adbd, Platform-Tools cu CMD/PowerShell/macOS/Linux, USB-C și cablu de date, Build Number ca procedură Android condiționată, autorizarea calculatorului, stările ADB, selecția explicită a țintei, separarea Wireless ADB FTC de pairingul Android modern, Logcat și bugreport, clasificarea operațiilor și laborator pasiv cu patru dosare fictive. Legături către 999493 și 999530.

Surse primare consultate: Android ADB, Developer Options, Platform-Tools, Run apps on a hardware device, Logcat, Capture and read bug reports; REV Hardware Client Troubleshooting și Deploying Code Wirelessly; FIRST Managing a Control Hub. Sintaxa de shell și marcajul SERIAL sunt explicite. Redirecționarea poate suprascrie un fișier local; se cere nume nou. Nu sunt incluse comenzi de instalare, ștergere, root sau flashing ca remedieri implicite.

Utilizatorul a confirmat că versiunea OS nu este cunoscută; nu s-a solicitat din nou și nu s-a presupus una. Defaulturile și capturile specifice rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. Procedurile nu sunt declarate testate pe hardware. Proba SQL cu rollback și rol anon a trecut; verificarea după publicare confirmă secțiunea RO și nota EN CSE-08-pending. Au trecut 156 de teste și release/build mobil. Fără verificare în browser pretinsă. Global generic, fără incidente private; EN ulterior. CSE-07 rămâne parțial până la auditul vizual real. Urmează CSE-09 — Apps, Storage & Permissions.


## CSE-09 — Apps, Storage & Permissions, RO publicat

Integrat în Global 999493 prin 20261215173000_cse_apps_storage_permissions_ro.sql, păstrând secțiunile și resursele anterioare. Aproximativ 1735 de cuvinte în extensie, aproximativ 6489 în corpul integrat după eliminarea tagurilor. Acoperă APK/identitate/proces, RAM/stocare, Force Stop/cache/data/uninstall/reboot, permisiuni, retenția jurnalelor și backup verificabil. Laborator pasiv cu trei dosare fictive, evaluare, glosar și legătură către 999469. Exemplul idealizat: 96/0,25=384 s, 48/0,25=192 s.

Surse primare consultate: Android Application fundamentals, Processes and app lifecycle, Configure the app module, App signing, Data and file storage, Permissions overview și Android Help Free up storage; REV Managing Settings pentru backup. Nu sunt recomandate ștergeri ca ritual pre-match sau promisiuni că backupul RHC acoperă tot Androidul.

După revenirea conectorului Supabase, hash-ul sursei a confirmat că prima încercare nu modificase corpul. Proba SQL cu rollback și rol anon a trecut, inclusiv păstrarea CSE-07. Migrarea aplicată cu succes; citirea ulterioară confirmă secțiunea RO și nota EN CSE-09-pending. Au trecut 156 de teste locale și release/build mobil. CI pentru pregătirea migrării a trecut; actualizarea trackerului înregistrează publicarea confirmată.

Nu s-au executat comenzi pe hardware, ștergeri, teste de permisiuni sau audit vizual OS; MEDIA REQUIRED / DEVICE VALIDATION PENDING rămân deschise. CSE-07 rămâne parțial. Global generic, EN ulterior. Urmează CSE-10 — Android Boot, Services & Crash Loops.


## CSE-10 — Android Boot, Services & Crash Loops, RO

Publicat în Global 999530 (RobotLog & Match Diagnostics), păstrând textul și resursele anterioare. Aproximativ 1675 de cuvinte în extensie și 2830 în corpul integrat după eliminarea tagurilor. Acoperă straturile alimentare/bootloader/kernel/Android/RC/operare, proces/activitate/Service/thread, crash versus ANR, supraveghere și relansare, cronologie/PID, diferența dintre restart de proces și reboot, triage și recovery. Trei dosare fictive pentru laborator pasiv, evaluare și glosar; legături la 999493, 999469 și 999490.

Surse primare consultate: AOSP Bootloader overview și Kernel overview; Android Crashes, ANRs și Services overview; REV Control Hub OS Changelog și Control Hub Troubleshooting. Monitorizarea RC este atribuită explicit notei OS 1.1.2 și cerinței RC 6.1+, fără presupunerea versiunii instalate. Modelul AOSP nu este prezentat ca inventar exact al partițiilor produsului. Timpii și procesele sunt fictive; nu se publică un incident de echipă.

Proba SQL cu rollback și rol anon a trecut; după aplicare au fost confirmate secțiunea RO și nota EN CSE-10-pending. Au trecut 156 de teste și release/build mobil. Nu s-au executat defecte, recovery sau validări hardware; capturile și verificările OS rămân MEDIA REQUIRED / DEVICE VALIDATION PENDING. Fără verificare în browser pretinsă pentru acest lot. CSE-07 rămâne parțial până la inventarul vizual. Urmează CSE-11 — Firmware vs OS vs Software vs SDK.

## Plan ulterior — Field View, după întreaga ramură CSE

La instrucțiunea explicită a utilizatorului, setul de noduri din FTC_Atlas_Field_View_Master_Prompt.md este programat DUPĂ CSE-01–36 și etapele de închidere ale ramurii CSE, nu după CSE-10. Copia de plan este în docs/plans/field-view-after-cse.md. Sursa completă a fost citită din copia de lucru atașată; fișierul Library original nu este modificat.

Ținta propusă este 12 noduri în trei loturi de patru, RO apoi EN: fundamente și imagine custom, coordonate și randare, localizare/traiectorii/erori, diagnostic și motor reutilizabil de vizualizare. Widgeturile și codul sunt numai cerințe viitoare, nu funcționalități implementate. Înainte de dezvoltare se reverifică suprapunerile, API-urile/versiunile, sursele sezoniere și drepturile media. Nicio afirmație, imagine sau semnătură API din prompt nu este certificată prin simpla păstrare a planului.


## CSE-11 — Firmware vs OS vs Software vs SDK, RO

Publicat în Global 999586 (FTC Control System), păstrând conținutul și resursele anterioare, inclusiv CSE-01. Aproximativ 1706 cuvinte în extensie și 5397 în corpul integrat, după eliminarea tagurilor. Acoperă firmware și bootloader conceptual la nivel de microcontroler, OS, drivere, APK/SDK/TeamCode, configurația XML, vocabularul intervențiilor și matricea de versiuni. Patru dosare fictive pentru laborator pasiv, evaluare și glosar; legături la 999493 și 999530.

Surse primare consultate: REV Updating Firmware, Updating Operating System și Updating a Control Hub; FIRST Updating Components, SDK overview, Updating RC App, Creating a Configuration și Updating and Exploring Your Robot Controller Software; repository-ul oficial FTC SDK; TI MSP432E4 Bootloader Guide ca exemplu generic de arhitectură, explicit fără identificarea MCU-ului din REV sau transferarea procedurii TI la hub.

Separată explicit actualizarea RC pentru Android Studio de OS/firmware: TeamCode este inclus în RC construit, iar înlocuirea cu APK standard poate elimina codul echipei din aplicația instalată. Nu este declarată o interdicție generală de utilizare RHC pentru OS/firmware. Configurația hardware, commitul și versiunile instalate sunt dovezi distincte; rollbackul nu este redus la git checkout.

Proba SQL cu rollback și rol anon a trecut; aplicarea și citirea ulterioară confirmă secțiunea RO și nota EN CSE-11-pending. Au trecut 156 de teste și release/build mobil. Fără updateuri executate pe hardware sau verificare în browser pretinse; MEDIA REQUIRED / DEVICE VALIDATION PENDING rămân deschise. CSE-07 rămâne parțial. Urmează CSE-12 — REV Hardware Client 1 Masterclass. Field View rămâne după întreaga ramură CSE și etapele de închidere.


## CSE-12 — REV Hardware Client 1, workflow legacy RO

Publicat în Global 999493, păstrând conținutul și resursele anterioare. Aproximativ 1736 de cuvinte în extensie și 8223 în corpul integrat după eliminarea tagurilor. Acoperă identificarea RHC1 versus RHC2, instalare Windows, suport pe produs/funcție, conectare, Hardware/Downloads/About, fișiere offline, actualizări individuale/Update All, consola, backup/restore, Log Viewer și diagnostic. Trei dosare fictive pentru laborator pasiv, evaluare și glosar; legături la 999586 și 999469.

Pagina REV RHC1 și pagina Installation accesate direct marchează end of life și trimit la RHC2. Sunt prezentate ca statut al documentației consultate la 15 decembrie 2026; RHC1 nu este recomandat implicit pentru stații noi. Indexul de căutare returnează și o versiune mai veche a overview-ului; s-a prioritizat pagina deschisă direct. Calea alternativă home/rev-hardware-client-overview a eșuat, însă rădăcina și Installation au fost accesibile. Nu se extind cerințe ION la DUO. Nu se pretinde paritate de meniuri între generații.

Surse: REV Overview, Installation, Navigating the Client, Control Hub Connection, Updating a Control Hub, Restoring Control Hub Data, Troubleshooting, Managing Settings, Accessing Log Files; FIRST Installing and Updating RHC. Harta de navigare mai veche cu trei taburi este delimitată de sursa Log Viewer care arată Utilities; inventarul complet pe build nu este revendicat. Capturile oficiale sunt legate, nu republicate ca materiale proprii. Nu au fost trimise diagnostice către suport.

Proba SQL cu rollback și rol anon a trecut, inclusiv păstrarea CSE-09. Publicarea confirmă secțiunea RO și nota EN CSE-12-pending. Au trecut 156 de teste și release/build mobil. Turul vizual complet rămâne VISUAL AUDIT PENDING / MEDIA REQUIRED; instalarea, updateul, restore și validarea dispozitivelor rămân DEVICE VALIDATION PENDING. Fără verificare în browser pretinsă. EN ulterior. CSE-07 rămâne parțial. Urmează CSE-13 — REV Hardware Client 2; Field View după întreaga ramură CSE.


## CSE-13 — REV Hardware Client 2, workflow RO pe versiuni

Publicat în Global 999493, păstrând secțiunile și resursele anterioare. Aproximativ 1639 de cuvinte în extensie după eliminarea tagurilor. Acoperă generație/build/canal, platforme, coexistență RHC1/RHC2, compatibilitate produs/funcție/versiune, conexiune, Update, Program & Manage, backup, fișiere offline, loguri și diagnostic. Trei dosare fictive pentru laborator pasiv, evaluare și glosar; legătură către 999586.

Surse primare: REV RHC2 Overview & Installation, distribuția stabilă RHC2 și release notes, RHC2 Troubleshooting, Professional Development Updating și Managing Settings, DUO Updating Firmware. Reper documentar din pagina stabilă: RHC2 1.5.0, publicat 25 noiembrie 2026; nu este o versiune instalată testată. Separat numărul generației de numărul buildului.

Sursa FIRST găsită prin căutare încă exclude RC pe telefoane, iar pagina deschisă direct nu a fost accesibilă în două încercări. Release notes REV 1.4.4 adaugă explicit instalarea RC pe telefoane; concluzia este condiționată de build și funcție, fără certificare hardware. Cerința generală 26.x din overview nu este transformată în cerință Lynx/DUO: ghidul specific Hub documentează familia 1.8.2. Aceste distincții sunt explicite în lecție. Capturile oficiale sunt legate prin surse, fără republicare ca materiale proprii.

Proba SQL cu rollback și rol anon confirmă secțiunea nouă și păstrarea CSE-12. Aplicarea și citirea ulterioară confirmă secțiunea RO și nota EN CSE-13-pending. Au trecut 156 de teste și release/build mobil. Turul propriu pe build identificat rămâne VISUAL AUDIT PENDING / MEDIA REQUIRED; instalările și validările dispozitivelor rămân DEVICE VALIDATION PENDING. Fără verificare în browser pretinsă. EN ulterior. CSE-07 rămâne parțial. Urmează CSE-14 — Firmware Updates & Recovery. Field View rămâne după întreaga ramură CSE.


## CSE-14 — Firmware Updates & Recovery, RO

Publicat în Global 999493, păstrând secțiunile și resursele anterioare. Aproximativ 1699 de cuvinte în extensie după eliminarea tagurilor. Acoperă identificarea produsului și imaginii, pregătirea intervenției, Control Hub/Expansion Hub, diferența firmware/OS, etapele transfer/instalare/verificare, întreruperi, recovery pe produs, USB Serial Converter, reseturi și acceptarea după intervenție. Trei dosare fictive pentru laborator pasiv, evaluare și glosar; legătură către 999586.

Surse primare: REV DUO Updating Firmware și Updating Operating System; Control Hub Troubleshooting și Expansion Hub Troubleshooting; RHC2 Recovery Mode; FIRST Updating Hub Firmware. Recovery Mode din RHC2 este explicit pentru ION, nu instrucțiune universală DUO. Nu sunt transferate selecții DFU, condiții 26.x sau pași ION către Control/Expansion Hub. Porturile USB-C/ Mini-USB și condițiile alimentării sunt atribuite metodei de service. Power cycle este după finalizarea cerută, nu întrerupere experimentală. Nu este inventată o secvență recovery Android pentru hub.

Proba SQL cu rollback și rol anon confirmă secțiunea nouă și păstrarea CSE-13. Aplicarea și citirea ulterioară confirmă secțiunea RO și nota EN CSE-14-pending. Au trecut 156 de teste și release/build mobil. Nu s-au executat scrieri, întreruperi, recovery, downgrade sau validare hardware; MEDIA REQUIRED / DEVICE VALIDATION PENDING rămân deschise. Fără verificare în browser pretinsă. EN ulterior. CSE-07 rămâne parțial. Urmează CSE-15 — Backup, Restore & Version Management. Field View rămâne după întreaga ramură CSE.


## CSE-15 — Backup, Restore & Version Management, RO

Publicat în Global 999493, păstrând secțiunile și resursele anterioare. Aproximativ 1634 de cuvinte în extensie după eliminarea tagurilor. Acoperă backup/istoric/baseline, surse și APK, configurație, matrice de versiuni, RHC1/RHC2, Blocks/OnBot Java, Git commit/tag, integritate/acoperire, copie independentă, acces offline, restore și rollback. Șablonul docs/cse/robot-baseline-template.md este adăugat și legat din lecție; nu reprezintă un manifest completat cu date reale.

Surse primare consultate: REV Restoring Control Hub Data și Managing Settings; FIRST Protecting and Backing Up Your Robot Code și Updating RC App; documentația Git Tagging, git-status și git-rev-parse. Diferențiate sursa, APK-ul și aplicația instalată; status curat nu certifică resursele ignorate, iar tagul nu certifică deployul. Copia RHC nu este prezentată ca imagine completă Android. Copiile OnBot de pe dispozitiv nu sunt declarate independente.

Demonstrație locală executată pe fișiere sintetice într-un director temporar: ZIP integru, amprente SHA-256 egale după extragere, modificarea copiei detectată, absența unui fișier așteptat detectată separat de integritatea ZIP. Patru verificări trecute; aceasta nu este validare de restore pe robot. Comenzile Git din lecție sunt exemple, nu taguri create pe un proiect de robot.

Proba SQL cu rollback și rol anon confirmă secțiunea nouă și păstrarea CSE-14. Aplicarea și citirea ulterioară confirmă secțiunea RO și nota EN CSE-15-pending. Au trecut 156 de teste și release/build mobil. Restaurarea, probele funcționale și capturile hardware rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. Fără verificare în browser pretinsă. EN ulterior. CSE-07 rămâne parțial; lotul CSE-11–15 nu este declarat complet validat hardware sau vizual. Urmează CSE-16 — TCP/IP & Networking Fundamentals. Field View rămâne după întreaga ramură CSE și închiderea ei.


## CSE-16 — TCP/IP & Networking Fundamentals, RO

Publicat în Global 999574, păstrând conținutul și resursele anterioare. Aproximativ 1631 de cuvinte în extensie după eliminarea tagurilor. Acoperă nivelurile de diagnostic, IP/prefix/gateway, adrese private, MAC/ARP, DHCP, roluri client/server și access point, componente URL, port/socket, TCP/UDP, HTTP/WebSocket. Nu sunt create noduri duplicate și nu sunt atribuite protocoale tuturor canalelor FTC fără verificarea SDK-ului concret.

Surse primare consultate: RFC 9293 (TCP), RFC 768 (baza UDP, fără pretenția de inventar complet al extensiilor), RFC 2131 (DHCP), RFC 1918 (adrese private), RFC 826 (ARP), RFC 9110 (HTTP), RFC 6455 (WebSocket), REV Connect to the Robot Control Console, documentația Python ipaddress și urllib.parse. HTTP/3 este delimitat de afirmația prea largă că orice HTTP ar folosi TCP; pagina încărcată nu certifică fluxul de date live. Reperul REV 192.168.43.1:8080 este legat de metoda Wi-Fi documentată, nu de toate interfețele de service.

Laboratorul Python a fost executat local, fără socket-uri sau pachete: componentele URL sunt corecte, rețeaua calculată este 192.168.43.0/24, adresa hub demonstrativă aparține acesteia, iar 192.168.44.23 nu aparține. Toate cele patru aserțiuni au trecut. Calculul nu este test de conectivitate; aceeași subrețea nu garantează accesul, iar alta poate fi accesibilă prin rutare. Nu s-au modificat configurații de rețea sau dispozitive.

Proba SQL cu rollback și rol anon confirmă secțiunea și păstrarea mini-laboratorului anterior. Aplicarea și citirea ulterioară confirmă secțiunea RO și nota EN CSE-16-pending. Au trecut 156 de teste și release/build mobil. Probele pe dispozitive și capturile suplimentare rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. Fără verificare în browser pretinsă. EN ulterior. CSE-07 rămâne parțial. Urmează CSE-17 — Control Hub Access Point. Field View rămâne după întreaga ramură CSE și închiderea ei.


## CSE-17 — Control Hub Access Point, RO

Publicat în Global 999574, păstrând secțiunile și resursele anterioare, inclusiv CSE-16. Aproximativ 1638 de cuvinte în extensie după eliminarea tagurilor. Acoperă AP versus Wi-Fi Direct, identificarea țintei, SSID/parolă, acces local wireless și cablat, RHC pe generații, pregătirea schimbării, Manage/Apply, reconectare, diagnostic și resetarea Wi-Fi. Laboratorul pasiv este un dosar fictiv; nu s-au modificat rețele sau dispozitive.

Surse primare: REV Connect to the Robot Controller Console, Updating Wi-Fi Settings, Managing Wi-Fi, Control Hub Troubleshooting; FIRST Wi-Fi Technology and Direct Connections și Program & Manage Network; manualul REV Control Hub 2020, secțiunea 2.8, delimitat ca referință istorică pentru păstrarea aplicației RC la reset Wi-Fi. Pagina FIRST Managing a Control Hub a fost inaccesibilă în două deschideri; procedurile nu se bazează exclusiv pe fragmentul ei de căutare. Resursele video sunt legături publicate în ghidurile REV, nu video-uri auditate pe un dispozitiv propriu.

Ghidul REV actual de conectare arată ruta RHC2 Hardware → Navigation → Open Console sub Program & Manage. Capturile mai vechi din Managing Wi-Fi sunt delimitate. Resetarea prin User Button urmează sursa web REV cu secvența multicoloră și finalizare albastru/verde; nu este inventat un timp universal de apăsare. Documentat efectul asupra numelui/parolei și revenirii la 2,4 GHz. Schimbarea benzii prin buton nu este confundată cu resetarea și nu este prescrisă pe o versiune OS necunoscută. Configurația competițională și compatibilitatea nu sunt certificate printr-un tabel istoric.

Proba SQL cu rollback și rol anon confirmă secțiunea nouă și păstrarea CSE-16. Aplicarea și citirea ulterioară confirmă secțiunea RO și nota EN CSE-17-pending. Au trecut 156 de teste și release/build mobil. Schimbarea SSID/parolă/bandă, reconectarea DS, resetarea și capturile proprii rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. Fără verificare în browser pretinsă. EN ulterior. CSE-07 rămâne parțial. Urmează CSE-18 — 2,4 GHz versus 5 GHz, interferență, latență și pierderi. Field View rămâne după întreaga ramură CSE și închiderea ei.


## CSE-18 — 2,4 GHz versus 5 GHz, interferență și metrici, RO

Publicat în Global 999574, păstrând secțiunile și resursele anterioare, inclusiv CSE-16–17. Aproximativ 1668 de cuvinte în extensie după eliminarea tagurilor. Acoperă bandă/canal/lățime, compatibilitate, congestie și semnal, rata legăturii versus debit util, latență/RTT/prospețime, variația întârzierii, răspunsuri absente și un plan comparativ A–B–A. Nu sunt prescrise canale universale sau praguri oficiale de ping.

Surse primare consultate: FIRST Monitoring the Wireless Environment și Monitoring Your Robot’s Wi-Fi Connection; REV Updating Wi-Fi Settings; Cisco Catalyst 9800 Best Practices pentru conceptul de agregare și suprapunere, nu comenzi Control Hub; RFC 2681 pentru RTT, RFC 3393 pentru variația întârzierii și RFC 7680 pentru pierderi. RFC 2680 a fost identificat ca înlocuit și nu este reperul actual al explicației. Tech Tip Choosing a Wi-Fi Band a fost găsit prin link, dar redeschiderea nu a furnizat conținut utilizabil; lecția se bazează pe celelalte surse deschise. Avertismentul FIRST privind Link Speed/bare pe Driver Hub este atribuit sursei, fără declararea unui build testat sau remediat.

Laboratorul Python a fost executat local, fără trafic: A are media/mediana/p95/maximul de 30 ms și 0% probe fără răspuns; B are media 30,53 ms, mediana 20 ms, p95 nearest-rank/maximul 220 ms și 5% probe fără răspuns. Media diferențelor absolute dintre RTT-uri consecutive alăturate disponibile este 11,11 ms pentru B. Cele cinci aserțiuni au trecut. Datele sunt sintetice; None nu este înlocuit cu zero și nu intră în media răspunsurilor. Pragul ilustrativ de așteptare 500 ms nu este regulă FTC. Indicatorul variației RTT nu este prezentat drept metrica one-way RFC 3393; absența unui răspuns nu este localizată automat drept pierdere radio. Nu sunt atribuite seriile benzilor Wi-Fi.

Proba SQL cu rollback și rol anon confirmă secțiunea nouă și păstrarea CSE-17. Aplicarea și citirea ulterioară confirmă secțiunea RO și nota EN CSE-18-pending. Au trecut 156 de teste și release/build mobil. Măsurătorile radio, confirmarea indicatorilor pe versiuni, compatibilitatea reală și capturile proprii rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. Fără verificare în browser pretinsă. EN ulterior. CSE-07 rămâne parțial. Urmează CSE-19 — servere HTTP, porturi și conflicte de bind. Field View rămâne după întreaga ramură CSE și închiderea ei.


## CSE-19 — Servere HTTP, porturi și conflicte de bind, RO

Publicat în Global 999530 (RobotLog & Match Diagnostics), lângă CSE-10, cu păstrarea secțiunilor anterioare și trimitere către 999574/CSE-16–18. Aproximativ 1529 de cuvinte în extensie după eliminarea tagurilor. Acoperă listener versus rută HTTP, endpoint și proprietar, BindException, NanoHTTPD, Dashboard/Panels, ciclul de viață, SO_REUSEADDR/TIME_WAIT, dependențe Gradle și dosarul de diagnostic. Text generic; niciun incident privat adăugat.

Surse primare consultate: Java SE 8 BindException și ServerSocket, NanoHTTPD din Android la revizia d06acf2b280ff10d396647e3f0f0efe4a65c74af, Dashboard Getting Started și FtcDashboard Javadoc, documentația Panels și pagina veche FTControl delimitată, Gradle Viewing Dependencies, Python socket. Sursa NanoHTTPD arată bind înainte de accept în ServerRunnable, fără a declara aceeași revizie în orice APK FTC. Dashboard /dash pe 8080 este separat conceptual de un listener nou. Panels 8001 este reper din conținutul primar indexat și din pagina FTControl anterioară; deschiderea paginii noi a expus doar navigarea, nu un audit complet al pluginurilor. Nu se declară compatibilitate universală între biblioteci sau aceeași arhitectură pe toate versiunile.

Laboratorul Python a fost executat local pe loopback cu port temporar: al doilea bind a fost respins cu EADDRINUSE cât timp primul listener era activ (CONFLICT_CONFIRMED), apoi bind/listen după închiderea primului a reușit (REBIND_AFTER_CLOSE_CONFIRMED). Nu a acceptat conexiuni, nu a contactat robotul și nu a folosit porturile FTC documentate. Nu este server HTTP, test Android sau reproducere TIME_WAIT. Exemplele Gradle nu au fost executate într-un proiect de robot; configurația debugRuntimeClasspath și numele modulului sunt condiționate de proiect.

Proba SQL cu rollback și rol anon confirmă secțiunea nouă și păstrarea CSE-10. Aplicarea și citirea ulterioară confirmă secțiunea RO și nota EN CSE-19-pending. Au trecut 156 de teste și release/build mobil. Identificarea listener-elor Android, integrarea Dashboard/Panels, probele de pornire/oprire pe robot și capturile proprii rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. Fără verificare în browser pretinsă. EN ulterior. CSE-07 rămâne parțial. Urmează CSE-20 — Wireless Diagnostics. Field View rămâne după întreaga ramură CSE și închiderea ei.


## CSE-20 — Wireless Diagnostics, RO

Publicat în Global 999574, cu păstrarea secțiunilor anterioare CSE-16–18 și trimitere la 999530/CSE-10 și CSE-19, respectiv 999490/CSE-05. Aproximativ 1461 de cuvinte în extensie după eliminarea tagurilor. Acoperă definirea simptomului pe legături, păstrarea dovezilor, ramurile radio/electrică/ESD/software, rețeaua efectivă și roaming, ceasuri/incertitudine, verificări A–B–A și predarea dosarului. Adăugat docs/cse/wireless-diagnostic-report-template.md, legat din lecție, cu rubrici pentru date, versiuni, cronologie, ipoteze, rezultate și limite.

Surse primare consultate: FIRST Troubleshooting Wireless Issues at an Event, Monitoring the Wireless Environment, Managing ESD și Control Hub Ports; REV Control Hub Troubleshooting, Accessing Log Files și Control Hub OS Changelog; Cisco Primer on Enterprise WLAN Roaming pentru terminologie, fără configurare enterprise transplantată în FTC. Explicată limita Wi-Fi Analyzer față de spectru/activitate și diferența dintre observarea altui SSID și demonstrarea unui roam. Avertismentul ESD este atribuit portului USB 2.0 Type-A, cu recomandarea oficială USB 3.0 pentru cameră; forma USB-C nu este confundată cu generația protocolului. Menționarea WifiLog și restarturilor este legată de changelog, nu de un OS instalat presupus.

Laboratorul este pasiv, cu trei dosare explicit fictive: deconectare asociată pornirii mecanismului, alt SSID observat după eșec și consolă accesibilă în prezența unei erori de bind. Sunt delimitate concluzia permisă și verificarea rămasă. Nu există capturi, măsurători, ESD provocat, întreruperi electrice, configurații modificate sau loguri trimise către suport. Șablonul nu este un raport completat ori un diagnostic executat pe robot.

Proba SQL cu rollback și rol anon confirmă secțiunea nouă și păstrarea CSE-18. Aplicarea și citirea ulterioară confirmă secțiunea RO și nota EN CSE-20-pending. Au trecut 156 de teste și release/build mobil. Măsurătorile radio/electrice, probele de reconectare și capturile proprii rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. Fără verificare în browser pretinsă. Modulul IV are nucleul editorial RO integrat, fără declararea validării hardware/vizuale complete. EN ulterior. CSE-07 rămâne parțial. Urmează CSE-21 — Android Debug Bridge Masterclass (Modulul V). Field View rămâne după întreaga ramură CSE și închiderea ei.


## CSE-21 — Android Debug Bridge, stația de service și USB, RO

Publicat în Global 999469 (Android Studio), păstrând conținutul anterior și CSE-08. Aproximativ 1486 de cuvinte în extensie după eliminarea tagurilor. CSE-08 rămâne reper pentru setările pe dispozitiv; CSE-21 dezvoltă Platform-Tools, proveniența și instalarea componentei, arhitectura client/server/adbd, 5037 local, calea explicită, spații, CMD/PowerShell/macOS/Linux, PATH, copii multiple, IDE și catalogul de verificări USB. Nodul nu are wrapper article; migrarea adaugă secțiunea la conținut, fără înlocuirea sau multiplicarea secțiunilor anterioare.

Surse primare: Android ADB, Platform-Tools release notes, Command-line tools, Run apps on a hardware device și Developer Options; manual ADB AOSP; Microsoft Command Precedence, about_Operators, where, path și cd; REV Connect to the Robot Controller Console. Canary este delimitat de o versiune stabilă/instalată; nu sunt prescrise defaulturi de debugging pentru OS-ul necunoscut. PowerShell folosește operatorul de apel pentru calea între ghilimele, iar where.exe este delimitat de aliasul where. Exemplul PATH temporar CMD păstrează și restaurează valoarea inițială în aceeași sesiune; nu modifică registrul. Căile și SERIAL sunt marcaje demonstrative.

Catalogul separă versiunea clientului, ajutorul local, transporturile și get-state de bootul complet ori funcționarea RC. Oprirea serverului ADB local nu este reboot Android și poate afecta alți clienți ai stației. Nu sunt recomandate reseturi, ștergeri de chei, instalări APK sau modificări SDK ca prim pas. Cele patru dosare de laborator sunt pasive și condiționate de dovezi.

O verificare locală a disponibilității uneltelor nu a găsit adb sau pwsh în mediul de execuție. Nu s-au rulat comenzi ADB, CMD sau PowerShell, nu s-au instalat Platform-Tools și nu s-a modificat PATH ori un dispozitiv. Exemplele sunt documentate, nu execuții Windows/hardware pretinse.

Proba SQL cu rollback și rol anon confirmă secțiunea nouă și păstrarea CSE-08. Aplicarea și citirea ulterioară confirmă secțiunea RO și nota EN CSE-21-pending. Au trecut 156 de teste și release/build mobil. Execuția pe CMD/PowerShell, autorizarea, detectarea USB, capturile și verificările pe dispozitive rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. Fără verificare în browser pretinsă. Tema Masterclass din roadmap are nucleul documentat; nu este declarată complet validată. EN ulterior. CSE-07 rămâne parțial. Urmează CSE-22 — Logcat & Stack Trace Analysis. Field View rămâne după întreaga ramură CSE și închiderea ei.


## CSE-22 — Logcat & Stack Trace Analysis, RO

Publicat în Global 999530, păstrând secțiunile anterioare CSE-10 și CSE-19 și legând CSE-21 din 999469. Aproximativ 1393 de cuvinte în extensie după eliminarea tagurilor. Acoperă buffere circulare, capturi finite/live, export local versus -f pe dispozitiv, timestamp/PID/TID, priorități, filtre CLI versus query IDE, crash, excepție/cauză/suppressed/cadre comune, identitatea buildului și analiză cauzală. Fragmentul de stack trace este explicit fictiv; nu folosește un incident privat.

Surse primare consultate: Android Logcat command-line tool, Android View logs with Logcat, sursa AOSP logcat.cpp pentru ajutor/opțiuni, Java SE 8 Throwable. Pagina Android despre analiza separată de stack trace nu a fost accesibilă; structura lanțului se bazează pe Throwable deschis. Opțiunile AOSP main nu sunt presupuse disponibile pe orice Control Hub; se cere --help pe ținta reală. package:mine/is:crash/is:stacktrace sunt delimitate de CLI; age depinde de ceasul hostului conform ghidului IDE. Filtrul PID poate pierde instanța relansată. Stack trace tipărit nu dovedește singur terminarea procesului.

Laboratorul este pasiv, pe text sintetic: cauză versus suppressed, captură incompletă și filtru PID rămas pe instanța anterioară. Nu s-au rulat comenzi ADB ori filtre IDE și nu s-au colectat loguri hardware. Mediul are java, dar nu javac/adb în PATH; nu este pretinsă compilarea sau execuția unui laborator Java. Exemplele nu validează integrarea Android.

Proba SQL cu rollback și rol anon confirmă secțiunea nouă și păstrarea CSE-19. Aplicarea și citirea ulterioară confirmă secțiunea RO și nota EN CSE-22-pending. Au trecut 156 de teste și release/build mobil. Exporturile reale, interfața IDE pe build identificat și capturile proprii rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. Fără verificare în browser pretinsă. EN ulterior. CSE-07 rămâne parțial.

### Punct de oprire și volum rămas

Roadmap-ul sursă are 36 de teme. După nucleul editorial CSE-22, rămân 14 teme RO noi: CSE-23–24 (2, procese/resurse și APK/dependențe), CSE-25–28 (4, Axon/servo), CSE-29–33 (5, statusuri și izolare/recuperare/cazuri), CSE-34–36 (3, fiabilitate, protocoale și evaluare). Numărul nu declară primele 22 complet validate; verificările și media restante, inclusiv CSE-07, rămân în tracker. Separat urmează auditul de închidere și traducerea EN. Pentru reducerea numărului de iterații, continuarea poate fi grupată în loturi de aproximativ cinci teme, cu aceeași verificare per conținut. Nu se extinde roadmap-ul cu teme noi în această etapă. Field View rămâne după întreaga ramură CSE și închiderea ei.


## Lot CSE-23–27 — Android, APK și Axon/servo, RO

Publicate cinci extensii RO în nodurile existente, printr-o migrare atomică cu hash-uri de gardă pentru cele patru noduri, fără duplicate:

| Temă | Nod Global | Cuvinte noi aproximative |
| --- | --- | --- |
| CSE-23 — Processes, Threads, CPU & Memory | 999547 | 1144 |
| CSE-24 — APK, Gradle & Dependency Conflicts | 999531 | 985 |
| CSE-25 — Axon Programmer generations | 999511 | 922 |
| CSE-26 — Axon Software MK2 workflow | 999511 | 1003 |
| CSE-27 — Servo Firmware & Internal Control | 999474 | 1224 |

Total aproximativ 5278 de cuvinte după eliminarea tagurilor. CSE-23 separă CPU/așteptare/coadă/RAM/stocare/GC/ANR și colectarea condiționată. CSE-24 leagă dependențele de manifest, APK, certificat, instalare și rollback. CSE-25 păstrează matricea generației legacy versus MK2 și separă limitele programatorului de ale servo-ului. CSE-26 explică Read/Write/Save/Open/Default/UPF, proveniența valorilor și limitele auditului vizual. CSE-27 separă pulse width/perioadă/duty cycle, poziție/CR, feedback, parametri și protecții.

Surse primare consultate: Android Processes and threads, Memory overview, ANRs, dumpsys, app signing, manage manifests, apkanalyzer/apksigner; Gradle Viewing Dependencies; Axon Programmer MK2, Servo Programmer arhivat, Quickstart, MAX MK2, MINI MK2 și Analog Output; REV Programming Servos și Switching Operating Modes pentru SRS. Javadoc RobotCore 12 Servo/CRServo și o cale REV generică nu au fost accesibile; nu sunt utilizate ca bază a unor API-uri noi neverificate. Procedurile REV SRS nu sunt transplantate la Axon.

Matrice Axon: programatorul legacy pentru MAX+/MINI+/MICRO+, nu MAX/MINI MK2; Programmer MK2 pentru MAX/MINI MK2, nu familia +. Eticheta colocvială MK1 este delimitată de sursa arhivată. Axon Software MK2 v1.1.2/beta este reper de pagină, nu build instalat. Fișierele model–mod sunt separate; Swerve rămâne coming soon conform sursei, fără implementare pretinsă. Pagina Analog Output confirmă scopul, dar are Docs coming soon; nu se inventează calibrare sau interval universal. Nicio setare legacy nu devine implicit aceeași unitate/algoritm MK2.

Verificări locale sintetice executate: model de coadă cu sosiri la 10 ms și serviciu de 25 ms — începeri [0,25,50,75,100], așteptări [0,15,30,45,60], vârste la final [25,40,55,70,85] ms. Calcul duty cycle pentru 1500 μs: 7,5% la 20000 μs și 15% la 10000 μs. Cinci aserțiuni trecute; acestea nu validează performanță Control Hub sau frecvențe acceptate de servo. Celelalte dosare sunt pasive. Nu s-au rulat comenzi ADB/Gradle pe robot, instalat APK/software Axon, scris configurații/firmware, alimentat programatoare ori acționat mecanisme.

Proba SQL cu rollback și rol anon confirmă toate cele cinci secțiuni pe cele patru noduri. Aplicarea și citirea ulterioară confirmă secțiunile și marcajele EN; eliminarea exactă a extensiilor reproduce hash-ul conținutului anterior pentru fiecare nod. Au trecut 156 de teste și release/build mobil. Migrarea: 20261217210000_cse_23_27_android_axon_servo_ro.sql.

DEVICE VALIDATION PENDING / MEDIA REQUIRED rămân pentru profilare, variante APK/SDK, porturi/alimentare, compatibilitate fizică, read/write/UPF și probe mecanice. Turul complet CSE-26 rămâne VISUAL AUDIT PENDING; este publicat workflow-ul documentat, nu certificarea tuturor meniurilor. CSE-07 rămâne parțial. EN ulterior. Fără verificare în browser pretinsă și fără incidente private adăugate.

Rămân 9 teme RO noi: lotul următor CSE-28–32 (5), apoi CSE-33–36 (4). Auditul final, EN și verificările pe dispozitive sunt etape separate. Field View rămâne după ramura CSE și închiderea ei.


## Lot CSE-28–32 — Servo Hub, LED și recuperare, RO

Publicat prin 20261218001000_cse_28_32_servo_hub_recovery_ro.sql, în cinci noduri existente: CSE-28 → 999474; CSE-29 → 999586; CSE-30 → 999490; CSE-31 → 999530; CSE-32 → 999574. Aproximativ 4600 de cuvinte noi. Fără noduri duplicate sau incidente private.

CSE-28 separă alimentarea/comunicația, RS485 FTC de CAN FRC, ID-urile, ratingul conectorilor de protecții și funcțiile FTC SDK de RHC2/REVLib. Tensiunea configurabilă rămâne funcție viitoare conform overview-ului consultat. CSE-29 publică un catalog documentar condiționat de versiune pentru CH/EH/DH/Servo Hub; nu revendică întreaga enciclopedie vizuală. Tabelul Servo Hub deschis indică cyan pentru RHC, diferit de fragmente indexate vechi. CSE-30 tratează izolarea și înlocuirea controlată. CSE-31 diferențiază restart/reinstall/restore/OS/firmware, cu avertisment FIRST pentru înlocuirea aplicației Android Studio cu APK standard (TeamCode este inclus). CSE-32 separă Wi-Fi/IP/DS/RS485/I2C și prospețimea datelor.

Surse primare: paginile REV Servo Hub, Wiring, Configuring with a Control Hub, Channel Power, Channel Pulse, LED Patterns și Troubleshooting; REV DUO LED Blink Codes, General/CH/EH Troubleshooting, Updating RC/OS/Firmware, Managing Wi-Fi, Console și Restore; FIRST Updating RC App; Android ADB; REV I2C. Căile și versiunile de referință nu certifică unități fizice. Nu sunt transplantate API-uri REVLib în FTC sau recovery ION la DUO.

Verificări sintetice locale: bugete 12 A și 16 A față de reperul total 15 A; unicitatea cheii I2C (modul,bus,adresă), cu adrese egale pe bus-uri ori module diferite permise în model. Șase aserțiuni trecute, fără test hardware. Celelalte dosare sunt pasive. Nu s-au alimentat module, schimbat ID-uri, scanat rețele, instalat APK-uri sau aplicat recovery.

Rollback SQL cu rol anon a confirmat cinci secțiuni. Citirea post-publicare confirmă secțiunile, marcajele EN și păstrarea exactă a conținutului anterior (hash reconstituit după eliminarea extensiei, inclusiv delimitarea liniilor). 156 de teste și release/build mobil trecute; logurile sunt păstrate local pentru lot. Migrarea a fost aplicată înaintea finalizării commitului, apoi verificată fără reaplicare.

DEVICE VALIDATION PENDING / MEDIA REQUIRED pentru toate probele fizice; catalogul CSE-29 rămâne incomplet vizual și ca acoperire universală. CSE-07 rămâne parțial. EN ulterior. Rămâne lotul final CSE-33–36; auditul complet și validările sunt distincte de publicarea nucleelor RO.


## Lot CSE-33–36 și inventarul RO — 18 decembrie 2026

Patru extensii publicate: CSE-33 în 999530, CSE-34–35 în 999514, CSE-36 în 999586. Aproximativ 3333 de cuvinte noi, migrare 20261218110000_cse_33_36_reliability_capstone_ro.sql. Fișa docs/cse/robot-recovery-challenge-ro.md și inventarul docs/cse/closure-ro.md sunt adăugate și legate.

CSE-33 separă experimentul public FIRST privind suportul metalic de problemele documentate ESD și scenariile didactice Servo Hub/APK. Nu sunt adăugate incidente private, măsurători proprii sau echipe nominalizate. CSE-34 include inventar, verificări legate de evenimente și FMEA simplificat, fără conformitate NASA pretinsă. CSE-35 separă pregătirea din pit, controlul orientativ de 90 s și post-match, fără a înlocui inspecția/regulile oficiale. CSE-36 oferă rubrică educațională, cazuri sintetice și două niveluri de probă; EXAM NOT ADMINISTERED, fără certificat emis.

Surse primare consultate: FIRST Troubleshooting Wireless at an Event, Robot Best Practices, Managing ESD și Updating RC App; REV General Troubleshooting și documentația Servo Hub; NASA Software Engineering Handbook Ver D, secțiunea FMEA. Valorile experimentului FIRST sunt atribuite sursei, fără generalizare universală. Rubrica și protocolul de 90 s sunt propuneri Atlas, nu standarde FIRST/NASA.

Verificări locale sintetice: vârsta 2500−100=2400 ms depășește pragul didactic 1000 ms, iar cinci categorii a câte 20 însumează 100. Aceste calcule nu sunt examen administrat. Nu s-au rulat comenzi ADB ori probe hardware, inițializat mecanisme sau făcut intervenții de mentenanță.

Rollback SQL cu rol anon confirmă toate cele patru secțiuni. Aplicarea și citirea ulterioară confirmă secțiunile, marcajele EN și păstrarea exactă a conținutului anterior pe cele trei noduri. 156 de teste și release/build mobil trecute. Inventarul întregii ramuri confirmă CSE-01–36 în 14 noduri, fiecare o singură dată, zero lipsuri/duplicate. Această verificare nu este audit complet de conținut sau randare browser.

**Nu mai sunt teme RO noi din cele 36.** Rămân auditul aprofundat final, EN și validările hardware/media, cu limitele CSE-07/CSE-26/CSE-29 explicite. CSE-33 rămâne colecție publică/scenarii, nu reproducere locală; CSE-36 rămâne neadministrat. Field View nu este implementat și rămâne după ramura CSE/închiderea ei.


## Livrare 18 decembrie 2026 — Field View, desenare și catalog de sezoane
- Prioritate explicită a utilizatorului după nucleele CSE: extensie FV-DRAW-01 publicată în nodul Global existent **999484 FTC Dashboard**, fără duplicare de noduri.
- RO: aproximativ 2.600 de cuvinte/elemente separate prin spații, incluzând codul și catalogul; ghid pentru Canvas, coordonate, robot dreptunghiular, polilinie și țintă, background custom și selecție numerică @Config.
- [Inventar livrare](field-view/README.md), două fișiere Java didactice și catalog cu 22 sezoane / 7 surse raster identificate. BIOBUZZ are sursă CAD FIRST, nu raster gata de utilizare confirmat. Imaginile nu sunt redistribuite.
- API verificat în sursa Dashboard v0.6.0. Migrare hash-guarded; dry-run cu rollback și citire anon; verificare post-publicare a păstrării conținutului anterior și a markerului unic.
- 156/156 teste site; release checks v158 și mobile build trecute; HTML și geometrie numerică verificate. Compilarea FTC/Java și testul Control Hub/browser nu sunt executate.
- EN anterior păstrat cu notice pentru extensia RO. Planul amplu de 12 teme Field View nu este declarat complet; integrarea localizatoarelor, vision, widgeturile și testele hardware sunt în continuare separate.


## Corecție resurse Field View — 18 decembrie 2026
- Clarificarea utilizatorului: resursele cerute sunt imagini top-down PNG/JPG de descărcat și pus în assets/images, nu CAD sau instrucțiuni de export.
- Lecția FV-DRAW-01 și catalogul principal oferă acum 8 sezoane cu linkuri directe la imagini. BIOBUZZ: JPG DCS Robotics și variantă cu axe; originalul 1564×862 include zone exterioare, deci necesită decuparea pătratului terenului. Celelalte 7 imagini principale sunt pătrate; DECODE și CENTERSTAGE au variante PNG comunitare juice-dark.
- Verificare efectivă prin descărcare HTTP 200, MIME, decodare raster și rezoluții; BIOBUZZ inspectat vizual. Metadate în docs/field-view/resource-verification.json. Nicio imagine de sezon redistribuită.
- Sezoanele istorice fără raster confirmat sunt marcate separat și nu sunt numărate ca imagini disponibile. Arhiva FIRST nu este substitutul unui link de descărcare.
- Numele din exemplul Java sunt sincronizate: biobuzz.jpg, decode.png, centerstage.png. HTML echilibrat și fragmentul Java identic cu fișierul după decodarea entităților HTML.
- Migrare cu gardă MD5, probă rollback/anon, apoi publicare; marker unic și restul lecției păstrat verificat prin hash. Nu sunt pretinse compilare FTC, calibrare geometrică sau test Control Hub.


## Audit transversal — formule și încărcare editorială (18 decembrie 2026)
- [Raport, inventar și revenire](audits/2026-12-18-content/README.md): 168 documente Global RO, 168 EN, 24 atașamente text scanate; 443 atașamente de cod inventariate.
- 127 RO și 104 EN curățate; 238 paragrafe Practice/Exersează, 36 mini-recapitulări și întrebări/provocări repetitive eliminate. Sursele, exemplele rezolvate, laboratoarele cu metodă și listele operaționale rămân.
- 33 note editoriale condensate și notificări EN reunite; limita de validare este păstrată. Nicio nouă afirmație de testare hardware.
- Cauze KaTeX corectate: text românesc în modul matematic și comparații interpretate ca HTML. Protecție pre-parser pentru formule viitoare, fără dezactivarea sanitizării sau trust:false.
- Corpus după curățare: 3.941 formule, zero erori de parsare/delimitatori/caractere de control. Separat: 161/161 teste, release v159 și mobile build trecute.
- SQL în patru loturi, cu garde MD5; 231 hash-uri finale confirmate. Revenirea integrală a fost testată cu rollback. Inventarul de cod nu certifică toate compilările FTC.


## Eliminare completă îndemnuri Exersează / Consolidează — 18 decembrie 2026
- [Raport](audits/2026-12-18-practice-prompts.md): 52 Global RO, 44 EN și 135 Team Atlas actualizate; 231 hash-uri finale verificate.
- Copia echipei păstra îndemnurile originale; au fost eliminate și acolo, fără înlocuirea lecțiilor sau a source_snapshot.
- Eliminate secțiuni/paragrafe de exersare, inclusiv etichete inline în EN. Exemplele rezolvate și termenii tehnici/competiționali rămân.
- 3.939 formule Global RO/EN: zero erori; migrări și revenire probate cu rollback. Copie privată de revenire păstrată în fișierele utilizatorului, nu în repository-ul public.


## Închidere EN tehnic și trecere obligatorie la CAD/mecanică — 19 decembrie 2026
- [Raport EN](audits/2026-12-19-english/README.md): 15 traduceri existente extinse cu 36 secțiuni tehnice (CSE-01–35 și FV-DRAW-01), fără noduri duplicate. Zero notificări de traducere restantă pentru aceste extensii.
- Întrebările de evaluare sunt omise în ambele limbi; CSE-36 este arhivat din fluxul de lectură, conform eliminării exercițiilor. Nu este creat un nou examen EN.
- Codul, formulele, structura HTML și sursele sunt comparate cu RO; două șabloane au ediții EN. Draft local asistat de model, apoi corecții de termeni, identificatori, numere și negații; detaliile și limitele reviziei sunt în raport.
- 161/161 teste, release v159 și mobile build trecute; 3.939 formule, zero erori. Migrare, corecția terminologiei shaft și revenire probate cu rollback; hash-urile de conținut verificate. Probe hardware/media pe versiuni rămân separate.
- [Ordine obligatorie](plans/department-sequence.md): EN închis → CAD/mecanică activ → PR/FR după închidere.
- [Inventar CAD/mecanică](audits/2026-12-19-cad-mechanical-inventory.md): 19 lecții și 48 media; cinci lecții fără ilustrații integrate și lipsa unui pachet CAD propriu de referință. Prioritatea este completarea resurselor, nu extinderea cu o nouă serie de teme de programare.


## 19 December 2026 — CAD/mechanics deliverable closure

- Completed five original illustrations in separate RO/EN editions for 999726/999727/999728/999732/999733.
- Published original 60×28×4 mm parametric FreeCAD reference, STEP/STL/DXF, static layout, bilingual nominal drawing, BOM and reproducible validation in 999712/999714/999716.
- Geometry checks and rollback dry run passed; manufacturing/fit/load validation is not claimed. Public file links are repository-hosted, without fictitious Storage records.
- Details: [CAD reference closure](audits/2026-12-19-cad-reference/README.md). CAD scoped gaps closed; PR/FR follows according to the approved queue.


## 19 December 2026 — PR/FR Romanian foundation

- Added six PR lessons, four FR lessons and four separate department journal lessons from the user's expanded brief. Approximately 7,000 words in Romanian, with linked department branches.
- Added blank sponsor Excel CRM with status/follow-up tracking, four journal templates, original editable page layout, design brief and collaboration discussion sheet. No real sponsor contacts or outreach.
- Rules/source checks distinguish current FTC portfolio limits, DOOM3 pronunciation, internal call etiquette, platform trend discovery and Romanian legal/fiscal review. No guaranteed hashtag reach or tax percentage.
- Additive SQL passed rollback dry run; workbook live input/status tests, formula/style and OOXML checks passed. Details: [PR/FR foundation](../docs/pr-fr/README.md).
- Remaining stage: English lesson bodies and working templates. English navigation titles alone do not mark the English edition complete.


## 19 December 2026 — Physical PR displays and print preparation

- Added dedicated PR07 after design lesson 999767: banners, roll-up, X-banner, spider/pop-up, posters, physical versus visible/assembled dimensions, layout density, vectorization, effective ppi/scaling, QR quiet zone/destination/print verification and printer handoff.
- Added original editable A3 and 850×2000 mm layout grids, normalized preview and production brief in a separate print mini-kit. QR regions are explicit placeholders; supplier finishing is not invented.
- Checked primary catalogue/manual sources, SVG nominal dimensions, worked arithmetic, ZIP manifest and visual previews. Incremental SQL passed a rollback dry run with a before-hash guard on the existing design lesson.
- PR/FR English body queue now includes 15 lessons. Details: [PR print extension](audits/2026-12-19-pr-print/README.md).


## 20 December 2026 — Documentation-only cleanup and English completion

Scanned 183 public lessons, 176 EN body/overview rows and 168 team lessons. Removed learner-assigned labs/questions/checklists and editorial pending-work paragraphs; retained explanatory procedures and worked examples. Guarded live cleanup changed 125 public, 110 EN and 120 team rows; all 355 post-write hashes matched. Private restoration backup is retained outside the public repository. Two old team math rendering issues were separately corrected. Final 527-document / 6124-formula scan has no errors or warnings; 161/161 repository tests and release checks pass.

Added full English bodies for the remaining 15 PR/FR lessons: resulting Global coverage is 183/183. English CRM, four journal templates, briefs, call/email script, original page layout and print grids accompany the lessons. English body migration resolves new media IDs at runtime; source references and tables are preserved. Romanian legal/pronunciation context remains explicit. See `docs/audits/2026-12-20-docs-only/` for evidence. No physical hardware, print or QR scan validation is claimed.


## 20 December 2026 — InfotronX aligned with Global documentation

Team Atlas now includes all 183 current Global lessons, adding the 15 PR/FR/journal/print lessons and refreshing existing documents. All 443 exact code records were reused; 17 media records, one reference and 16 edges were added. Final totals: 183 lessons, 154 media, 600 references, 194 edges. The 168 existing node IDs/positions and all six read markers were preserved. All 183 mapped document hashes and source baselines verified; Global content was unchanged. Team math audit: 2213 formulas, no errors/warnings. Private backup remains outside Git.

No new curriculum batch is required to close this synchronization. Remaining reader/navigation opportunities: PR and FR have no dedicated roadmaps yet; Team keeps its current Romanian presentation while Global offers all 183 English bodies; mobile presentation has not received a real-device validation in this synchronization. Evidence: `docs/audits/2026-12-20-infotronx-sync/`.


## 20 December 2026 — PR/FR routes and private Team English

Published documentation routes for PR (8 lessons) and fundraising (5 lessons) in Global and InfotronX, with public English route metadata. New Team Atlases default to private, independently editable RO/EN documentation; Global copy seeds English and remaps resources. Department permissions, existing RLS and optimistic concurrency are preserved. Romanian source changes invalidate stale English. InfotronX is explicitly Romanian-only, with zero English document rows. Editor context changes clear pending UI. Validation: 164/164 tests, v161 release checks/mobile build and rollback database authorization/copy/concurrency tests passed. Responsive fixture and scope: `docs/audits/2026-12-20-team-finish/`.


## 20 December 2026 — stable English defaults and FIRST update archive

v162 uses one scoped language resolver across the main UI, both translation layers and interactive pages: English by default; Romanian by default in InfotronX. Legacy browser/one-global-preference logic no longer causes conflicting languages. New choices persist per workspace, EN precedes RO, and context reconciliation avoids unavailable-team reload loops. Translation metadata pagination fixes newer announcements missing beyond the first 1000 rows; full lesson bodies remain lazy.

Added manually reviewed bilingual Announcements entries for the 15 season-specific FIRST documents TU00–TU14, with historical dates and TU14 pinned. Direct season-neutral URLs were rejected where they returned old-season files. All 172 tests and v162 release/mobile checks passed. The 183 Global English bodies remain unchanged: 74 have fewer headings than RO, 103 have less than 80% of source length; these are screening indicators, not a semantic audit. Automated translation candidates failed technical/number QA and were not applied. Full semantic EN/RO parity and study text localization remain unfinished. Evidence and sources: `docs/audits/2026-12-20-language-parity/`.


v163 follow-up: live v162 review confirmed English default, all 15 English announcements, EN/RO selector order and a Romanian manual choice retained without a URL parameter. Removed duplicated announcement summaries from body fields; completed observed navigation and accessibility labels. 172/172 tests and v163 release/mobile build pass. Full semantic lesson parity remains pending; rejected machine drafts were never applied.


## 27 December 2026 — EN/RO editorial parity, through Lot 51

82/183 lesson bodies revised and published (44.8%; 101 remaining). Lots 40–51: independent live readback confirmed 50 expected Global English hashes and 50 unchanged Romanian source hashes. Lot 51 published three Pedro Pathing lessons in Global and their matching InfotronX English bodies; all six Romanian bodies unchanged. Full-site semantic parity and auxiliary content remain pending. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations.


## 27 December 2026 — EN/RO editorial parity, through Lot 53

88/183 lesson bodies revised and published (48.1%; 95 remaining). Lot 52 was initially pending, but combined guarded publication with Lot 53 succeeded. All six expected Global EN hashes matched independent readback; six mapped InfotronX EN bodies updated, with all twelve Romanian body hashes unchanged. No pending publication from Lots 52–53. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 27 December 2026 — EN/RO editorial parity, through Lot 54

91/183 lesson bodies revised and published (49.7%; 92 remaining). Lot 54 published Robust PID, velocity PI pole placement and DC motor state-space/transfer function lessons in Global and their matched InfotronX EN bodies; independent readback confirmed all three expected Global English hashes and all six unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 55

94/183 lesson bodies revised and published (51.4%; 89 remaining). Lot 55 published Localization vs Mapping vs SLAM, Landmarks & Data Association and Pose Graph & Loop Closure in Global and their matching InfotronX EN bodies. Independent readback matched all three intended Global EN hashes and all six unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 56

98/183 lesson bodies revised and published (53.6%; 85 remaining). Lot 56 published Vision Fusion, SLAM in FTC, Kinematics & Coordinate Transforms and Simulation & Offline Testing in Global and their matching InfotronX EN bodies. Independent readback matched all four intended Global EN hashes and all eight unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 57

101/183 lesson bodies revised and published (55.2%; 82 remaining). Lot 57 published Cubic Hermite Splines, Autonomous Markers and Bézier Tangents in Global and their matching InfotronX EN bodies. Independent readback matched all three intended Global English hashes and all six unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 58

105/183 lesson bodies revised and published (57.4%; 78 remaining). Lot 58 published Mechanism State Machines, Beam-break Projectile Detection, Color Sensor Mathematics and Time-based EMA in Global and their matching InfotronX EN bodies. Independent readback matched all four intended Global English hashes and all eight unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 59

108/183 lesson bodies revised and published (59.0%; 75 remaining). Lot 59 published State-Space Control, LQR and MPC in Global and their matching InfotronX EN bodies. Independent readback matched all three intended Global English hashes and all six unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 60

111/183 lesson bodies revised and published (60.7%; 72 remaining). Lot 60 published System Identification, PID vs LQR vs MPC and First Complete Autonomous Routine in Global and their matching InfotronX EN bodies. Independent readback matched all three intended Global English hashes and all six unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 61

114/183 lesson bodies revised and published (62.3%; 69 remaining). Lot 61 published Driver Station, ESD and OpMode Lifecycle in Global and their matching InfotronX EN bodies. Independent readback matched all three intended Global English hashes and all six unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 62

116/183 lesson bodies revised and published (63.4%; 67 remaining). Lot 62 published Encoders and Homing & Limits in Global and their matching InfotronX EN bodies. Independent readback matched both intended Global English hashes and all four unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 63

118/183 lesson bodies revised and published (64.5%; 65 remaining). Lot 63 published Gamepad and Mecanum Drive in Global and their matching InfotronX EN bodies. Independent readback matched both intended Global English hashes and all four unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 64

120/183 lesson bodies revised and published (65.6%; 63 remaining). Lot 64 published HardwareMap and Telemetry & Debugging in Global and their matching InfotronX EN bodies. Independent readback matched both intended Global English hashes and all four unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 65

122/183 lesson bodies revised and published (66.7%; 61 remaining). Lot 65 published FTC Code Architecture and State Machines in Global and their matching InfotronX EN bodies. Independent readback matched both intended Global English hashes and all four unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 66

124/183 lesson bodies revised and published (67.8%; 59 remaining). Lot 66 published OpModes and DC Motors in Global and their matching InfotronX EN bodies. Independent readback matched both intended Global English hashes and all four unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 67

126/183 lesson bodies revised and published (68.9%; 57 remaining). Lot 67 published Servos and Sensors in Global and their matching InfotronX EN bodies. Independent readback matched both intended Global English hashes and all four unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 68

128/183 lesson bodies revised and published (69.9%; 55 remaining). Lot 68 published PID and GitHub PR Workflow in Global and their matching InfotronX EN bodies. Independent readback matched both intended Global English hashes and all four unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 69

130/183 lesson bodies revised and published (71.0%; 53 remaining). Lot 69 published Gradle & Maven and Threads & Concurrency in Global and their matching InfotronX EN bodies. Independent readback matched both intended Global English hashes and all four unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 70

132/183 lesson bodies revised and published (72.1%; 51 remaining). Lot 70 published Power Diagnostics and LynxModule Deep Dive in Global and their matching InfotronX EN bodies. Independent readback matched both intended Global English hashes and all four unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 28 December 2026 — EN/RO editorial parity, through Lot 71

134/183 lesson bodies revised and published (73.2%; 49 remaining). Lot 71 published Axon MAX MK2 and Runtime Safety & Watchdogs in Global and their matching InfotronX EN bodies. Independent readback matched both intended Global English hashes and all four unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 29 December 2026 — EN/RO editorial parity, Lot 72 prepared

134/183 lesson bodies revised and published (73.2%; 49 remaining). Three additional bodies (FTC Slides, Claws & Active Intake, Flywheel/Hood/Turret) are translated, structurally checked and backed up; publication confirmation expired. Independent readback verified unchanged Global and InfotronX bodies. Three pending publication. After verified publication, progress will be 137/183 (74.9%). See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md).


## 29 December 2026 — EN/RO editorial parity, through Lot 73

140/183 lesson bodies revised and published (76.5%; 43 remaining). One guarded transaction published all six prepared bodies from Lots 72–73, including their matching InfotronX EN bodies. Independent readback matched all six intended Global English hashes and all twelve unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 29 December 2026 — EN/RO editorial parity, through Lot 74

143/183 lesson bodies revised and published (78.1%; 40 remaining). Lot 74 published Cable Ties & Adhesives, Cable Workshop and Industrial Materials in Global and their matching InfotronX EN bodies. Independent readback matched all three intended Global English hashes and all six unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 30 December 2026 — EN/RO editorial parity, through Lot 75

145/183 lesson bodies revised and published (79.2%; 38 remaining). Lot 75 published Calipers & Measurement and Screws & Fastening in Global and their matching InfotronX EN bodies. Independent readback matched both intended Global English hashes and all four unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 30 December 2026 — EN/RO editorial parity, through Lot 76

147/183 lesson bodies revised and published (80.3%; 36 remaining). Lot 76 published FTC Workshop and goBILDA & REV DUO Mechanical Components in Global and their matching InfotronX EN bodies. Independent readback matched both intended Global English hashes and all four unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 30 December 2026 — EN/RO editorial parity, through Lot 77

149/183 lesson bodies revised and published (81.4%; 34 remaining). Lot 77 published Shafts & Transmissions and Drivetrain & Mechanism Design in Global and their matching InfotronX EN bodies. Independent readback matched both intended Global English hashes and all four unchanged Romanian hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 30 December 2026 — EN/RO editorial parity, Lot 78 prepared

149/183 lesson bodies revised and published (81.4%; 34 remaining). Lot 78 prepared Parametric CAD and CAD Assemblies (2 additional bodies; 151/183 prepared or published), with an integrity-checked private backup. Publication confirmation expired; independent live readback confirmed neither Global nor InfotronX EN or RO bodies changed. Two pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations.


## 30 December 2026 — EN/RO editorial parity, through Lot 79

153/183 lesson bodies revised and published (83.6%; 30 remaining). Lots 78 and 79 published together: Parametric CAD, CAD Assemblies, Sheet Metal/3D Printing/Manufacturing, and From CAD to the Workshop. Independent readback matched all four intended Global English hashes, all eight unchanged Romanian hashes, four updated InfotronX English bodies, and unchanged team source hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 30 December 2026 — EN/RO editorial parity, Lot 80 prepared

153/183 lesson bodies revised and published (83.6%; 30 remaining). Lot 80 additionally prepared six PR lesson bodies (159/183 prepared or published). Publication call was interrupted; independent live readback confirmed neither Global nor InfotronX EN or RO bodies changed. Six pending publication; private backup retained. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations.


## 30 December 2026 — EN/RO editorial parity, through Lot 81

163/183 lesson bodies revised and published (89.1%; 20 remaining). Lots 80 and 81 published together: six PR and four FR lesson bodies. Independent readback matched all ten intended Global English hashes, all twenty unchanged Romanian hashes, ten updated InfotronX English bodies, and unchanged team source hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 30 December 2026 — EN/RO editorial parity, through Lot 82

167/183 lesson bodies revised and published (91.3%; 16 remaining). Lot 82 published four department journals (Programming, CAD/Mechanical, PR, FR) in Global and matching InfotronX EN bodies. Independent readback matched all four intended Global English hashes, all eight unchanged Romanian hashes, four updated InfotronX English bodies, and unchanged team source hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 30 December 2026 — EN/RO editorial parity, Lot 83 prepared

167/183 lesson bodies revised and published (91.3%; 16 remaining). Lot 83 prepared Driver Hub and Print Display Systems (2 additional bodies; 169/183 prepared or published), with an integrity-checked private backup. Publication confirmation expired; independent live readback confirmed neither Global nor InfotronX EN or RO bodies changed. Two pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations.


## 30 December 2026 — EN/RO editorial parity, through Lot 84

171/183 lesson bodies revised and published (93.4%; 12 remaining). Lots 83 and 84 published together: Driver Hub, Print Display Systems, Introduction to FTC Programming, and Java Fundamentals. Independent readback matched all four intended Global English hashes, all eight unchanged Romanian hashes, four updated InfotronX English bodies, and unchanged team source hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 30 December 2026 — EN/RO editorial parity, Lot 85 prepared

171/183 lesson bodies revised and published (93.4%). Lot 85 prepared two Universal lessons, Competition Manual and FTC Match, bringing prepared coverage to 173/183 (94.5%; ten still to prepare). Publication confirmation expired, and readback confirmed unchanged Global and InfotronX EN/RO bodies and source hashes for both nodes. Two pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence, backup and limitations. Full-site semantic parity and auxiliary content remain pending.


## 30 December 2026 — EN/RO editorial parity, through Lot 86

175/183 lesson bodies revised and published (95.6%; 8 remaining). Lots 85 and 86 published together: Competition Manual, FTC Match, FTC Robot and BIOBUZZ 2026–2027. Independent readback matched all four intended Global English hashes, all eight unchanged Romanian hashes, four updated InfotronX English bodies, and unchanged team source hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 31 December 2026 — EN/RO editorial parity, through Lot 87

177/183 lesson bodies revised and published (96.7%; 6 remaining). Lot 87 published Introduction to FIRST and FTC Events & Competitions in Global and their matching InfotronX EN bodies. Independent readback matched both intended Global English hashes, all four unchanged Romanian hashes, two updated InfotronX English bodies, and unchanged team source hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 31 December 2026 — EN/RO editorial parity, through Lot 88

179/183 lesson bodies revised and published (97.8%; 4 remaining). Lot 88 published FTC hardware wiring and FTC Dashboard in Global and their matching InfotronX EN bodies. Independent readback matched both intended Global English hashes, all four unchanged Romanian hashes, two updated InfotronX English bodies, and unchanged team source hashes. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 31 December 2026 — EN/RO editorial parity, through Lot 89

Lot 89 published FTC Control System (999586) in Global and its matching InfotronX EN body. Independent readback matched the intended Global English hash, both unchanged Romanian hashes, updated InfotronX English body and unchanged team source hash.

Reconciled the cumulative count by unique node ID: 999695 was counted in an early controls patch and Lot 58. Corrected Lot 88 progress was 178/183; Lot 89 brings this to **179/183 (97.8%; four remaining)**. No content was lost; remaining IDs are 999469 Android Studio, 999493 REV Hardware Client, 999530 RobotLog and 999574 FTC communications. Zero pending publication. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 31 December 2026 — EN/RO editorial parity, through Lot 90

180/183 distinct lesson bodies revised and published (98.4%; three remaining). Lot 90 published Android Studio for FTC (999469) in Global and its matching InfotronX EN body. Independent readback matched the intended Global English hash, both unchanged Romanian hashes, updated InfotronX English body and unchanged team source hash. Zero pending publication. Remaining IDs: 999493 REV Hardware Client, 999530 RobotLog and 999574 FTC communications. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 31 December 2026 — EN/RO editorial parity, through Lot 91

181/183 distinct lesson bodies revised and published (98.9%; two remaining). Lot 91 published RobotLog & Match Diagnostics (999530) in Global and its matching InfotronX EN body. Independent readback matched the intended Global English hash, both unchanged Romanian hashes, updated InfotronX English body and unchanged team source hash. Zero pending publication. Remaining IDs: 999493 REV Hardware Client and 999574 FTC communications. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 31 December 2026 — EN/RO editorial parity, through Lot 92

182/183 distinct lesson bodies revised and published (99.5%; one remaining). Lot 92 published FTC Communications (999574) in Global and its matching InfotronX EN body. Independent readback matched the intended Global English hash, both unchanged Romanian hashes, updated InfotronX English body and unchanged team source hash. Zero pending publication. Remaining ID: 999493 REV Hardware Client. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for node IDs, evidence and limitations. Full-site semantic parity and auxiliary content remain pending.


## 31 December 2026 — EN/RO editorial parity, through Lot 93 — lesson-body revision phase closed

**183/183 distinct Global lesson bodies revised and published (100%; zero remaining, zero pending publication).** Lot 93 published REV Hardware Client (999493) in Global and its matching InfotronX EN body. Independent database readback matched the intended Global English hash, both unchanged Romanian hashes, updated InfotronX English body and unchanged team source hash. Final database roster matched all 183 reviewed IDs without missing or duplicate nodes; all have nonempty Global EN and InfotronX EN bodies and populated team English source hashes. All 152 locally retained Lot 40–93 RO/EN hash pairs matched live data; the remaining 31 earlier reviewed IDs were verified for presence and earlier recorded coverage rather than historical hash equivalence. See [cumulative audit tracker](audits/2026-12-27-editorial-parity-lots40-51.md) for precise evidence and limitations. Full-site technical/semantic/auxiliary auditing and Future Ideas remain separate.


## 31 December 2026 — Master Audit II · A0: live inventory and audit design

**A0 complete; 183/183 Global nodes inventoried, 0/183 closed in Master Audit II.** The previous 183/183 EN/RO body editorial revision remains closed, not reset. See [A0 findings, candidate canonical concepts and acceptance gates](audits/2026-12-31-master-audit-ii-a0.md) and [live 183-row baseline](audits/2026-12-31-master-audit-ii-nodes.csv). Read-only checks recorded 194 edges, 443 snippets, 600 public references, 154 media, 33 roadmaps and 472 steps. Both languages have 3,093 heading occurrences, 465 Global-node link occurrences and matching textual math-marker counts; these are structural indicators, not semantic or rendering proof. No heading IDs or exact-section link occurrences were found. Current sanitizer strips heading IDs and route reconstruction loses section fragments; the next lot A1 will implement and test the section-link contract before publishing contextual reminders. A2 will rework first Programming node 999032 with the engineering principle and cycle, preserving IDs and progress. Existing Future Ideas remain the requirements source; all later topic, technical, Android Studio, library and privacy/SEO audits remain open. No lesson data, permissions, production frontend or schema changed in A0.

## 31 December 2026 — Master Audit II · A1: stable exact-section navigation (v166)

Implementation and local Node/release checks complete; **browser acceptance pending**. See [A1 implementation, authoring contract, test evidence and limits](audits/2026-12-31-master-audit-ii-a1.md). Namespaced RO/EN-stable section IDs/aliases, Global and Team URL formats, existing auth/readability guards, scoped source-copy mapping, explicit Global fallback, async section focus/scroll and preserved whole-node navigation implemented. 22 targeted Node tests and v166 release check passed. The offline Chromium fixture could not launch because the executor Chromium binary was missing; real browser, mobile and Team-account checks remain required. No lesson or DB changed; 183/183 inventoried, 0/183 closed in Master Audit II. A2 is the Engineering Cycle introduction after section-navigation acceptance.

## 31 December 2026 — Master Audit II · A2: engineering-cycle introduction and anchor pilot

**A2 published; 1/183 nodes received a scoped Master Audit II editorial pass (0/183 fully closed under the complete acceptance definition).** Existing first Programming node 999032 and exact InfotronX source-linked node 11 updated in both languages (four body hashes verified; team English current and source snapshot refreshed). Preserved all original instructional content, embeds and links, added the supplied philosophy, interdisciplinary cycle, introductory hypothetical shooter mathematics and research orientation, 39 language-stable keys and two precise local reminders. Public desktop smoke: direct EN/RO routes focused correct headings, 19 KaTeX expressions per language rendered without detected errors, both contextual link clicks and RO Back/Forward passed; guest EN restored. Mobile, reader-open language switching, authenticated Team and full technical revalidation remain open. No schema/RLS/graph changes. Private backup saved. See [A2 report](audits/2026-12-31-master-audit-ii-a2.md) and [canonical concept registry](audits/master-audit-ii-concept-registry.md). Next B1: 999592 mathematical foundations and notation.

## 31 December 2026 — Master Audit II · B1: scalar mathematical foundations and notation

**B1 published; 2/183 distinct nodes received scoped Master Audit II editorial passes (0/183 fully closed under the complete acceptance definition).** Reworked existing mathematics node 999592 (same category/difficulty) and upgraded 999032's mathematical link only; both exact InfotronX copies updated in RO/EN. Eight body hashes independently matched staged hashes; both Team English/current snapshot checks passed, 183 Global nodes unchanged. 999592 now covers functions/domains, quantities/units, sample indexing, average rate, limits and epsilon–delta, continuity, derivative, Riemann integral, signed area, primitive/fundamental theorem, numerical quadrature and PID bridge. Exercises converted into fully worked examples, previous resource links and media preserved. 21 new stable keys (60 total across 999032 + 999592), 230 expressions each language; matching notation after decimal normalisation, numerical assertions passed, **460/460 strict KaTeX 0.19.1 parse/render passed** and both live desktop RO/EN renders 230/230 with zero fallback. Actual cross-node reminder click from A2 to B1 exact heading passed in both languages; EN reverse and RO outline navigation passed. Private backup and rollback saved. See [B1 report](audits/2026-12-31-master-audit-ii-b1.md) and [concept registry](audits/master-audit-ii-concept-registry.md). Mobile, authenticated Team cross-scope and other acceptance gates remain pending. Next B2: 999685 linear algebra and transforms.


## 31 December 2026 — Master Audit II · B2: linear algebra and coordinate transformations

**B2 published; 3/183 distinct nodes received scoped Master Audit II editorial passes (0/183 fully closed under the complete acceptance definition).** Existing node 999685 reworked in RO/EN (same metadata and graph), and 999592's linear-transformations reminder upgraded to the exact vectors-and-coordinates section, with only that href changed. Both exact InfotronX source-linked copies updated; independent database readback matched all eight planned body hashes and both English/current source checks. 13 new stable keys (73 total), 202 mathematical expressions in each language, **404/404 strict KaTeX 0.19.1 passed** and nine numerical checks passed. Original links, prior concepts and examples preserved; questions converted to theory/worked explanations. Public desktop EN/RO actual forward and reverse reminder clicks passed with correct headings focused and 202/202 formulas rendered in each language, zero fallback/errors. Guest EN restored. Private backup and guarded rollback saved. See [B2 report](audits/2026-12-31-master-audit-ii-b2.md) and [concept registry](audits/master-audit-ii-concept-registry.md). Mobile, authenticated Team interaction and remaining full acceptance gates stay open. Next B3: existing 999684 multivariable calculus.


## 31 December 2026 — Master Audit II · B3: multivariable calculus

**B3 published; 4/183 distinct nodes received scoped Master Audit II editorial passes (0/183 fully closed under the complete acceptance definition).** Existing node 999684 reworked in RO/EN (same metadata and graph), and 999592 and 999685 upgraded with exact reminders to the multivariable-functions section; only those hrefs changed in predecessor Global bodies. All three exact InfotronX source-linked copies updated; independent database readback matched all twelve planned body hashes and three English/current snapshot checks. 18 new keys (91 total), 183 mathematical expressions per language, **366/366 strict KaTeX 0.19.1 passed** and ten numerical assertion groups passed. Prior examples, resource links and media preserved; theory replaces question prompts. Public guest desktop EN/RO: actual B1 → B3 and B2 → B3 reminder clicks and both reverse prerequisites passed, correct heading focused; 183/183 formulas rendered per language, zero fallback/errors, guest EN restored. Private backup and guarded rollback saved. See [B3 report](audits/2026-12-31-master-audit-ii-b3.md) and [concept registry](audits/master-audit-ii-concept-registry.md). Mobile, authenticated Team interaction and remaining full acceptance gates stay open. Next B4: existing 999687 differential equations and numerical integration, then physical and curve foundations.

## 31 December 2026 — Master Audit II · B4: differential equations and numerical integration

**B4 published; 5/183 distinct nodes received scoped Master Audit II editorial passes (0/183 fully closed under the complete acceptance definition).** Existing node 999687 reworked in RO/EN (same metadata and graph); 999592 and 999685 received href-only reminders to initial-value-problem and exact-discretization sections respectively. All three exact InfotronX source-linked copies updated; independent database readback matched all twelve planned body hashes and three English-current/source-snapshot/source-hash checks. 21 new stable keys (112 total), 201 math expressions per language; **402/402 strict KaTeX 0.19.1 passed** and numerical assertions passed. Preserved original examples/resources; new theory includes initial-value problems, local existence/uniqueness, exact discretisation, Euler/Heun/RK4, convergence and numerical stability, characteristic roots and damping. Public guest desktop EN/RO 201/201 rendered per language, zero fallback/errors; EN forward/back reminders and RO keyboard activation passed with exact section focus. RO B2 pointer click initially did not navigate, so mouse-click consistency remains open. Guest EN restored. Private backup and guarded rollback saved. See [B4 report](audits/2026-12-31-master-audit-ii-b4.md) and [concept registry](audits/master-audit-ii-concept-registry.md). Mobile, authenticated Team, hardware and remaining full acceptance gates stay open. Next B5: existing 999681 electricity/physical quantities, then curve foundations.

## 31 December 2026 — Master Audit II · B5: electricity and physical quantities

**B5 published; 6/183 distinct nodes received scoped Master Audit II editorial passes (0/183 fully closed under the complete acceptance definition).** Existing node 999681 reworked in RO/EN (same metadata and graph); 999473 and 999490 received href-only reminders to charge-current and source-sag respectively. All three exact InfotronX source-linked copies updated; independent database readback matched all twelve planned body hashes and three English-current/source-snapshot/source-hash checks. 20 new stable keys (132 total), 92 math expressions per language; **184/184 strict KaTeX 0.19.1 passed** and numerical assertions passed. Prior examples/resources preserved; new theory includes SI units, signed current/voltage/power, integrated energy, Kirchhoff, Ohm, Joule heating, source sag, motor energy, H-bridge and PWM, averaged power/current, RMS and measurement/identification boundaries. Public guest desktop EN/RO 92/92 displayed per language, zero KaTeX errors; all four actual keyboard Enter link activations passed with exact focused headings; pointer-click consistency remains open. Guest EN restored. Private backup and guarded rollback saved. See [B5 report](audits/2026-12-31-master-audit-ii-b5.md) and [concept registry](audits/master-audit-ii-concept-registry.md). Mobile, authenticated Team, hardware and remaining full acceptance gates stay open. Next B6: existing 999619 curve and arc-length foundations.

## 31 December 2026 — Master Audit II · B6: curves, arc length and line integrals

**B6 published; 7/183 distinct nodes received scoped Master Audit II editorial passes (0/183 fully closed under the complete acceptance definition).** Existing node 999619 reworked in RO/EN (same metadata and graph); five precursor nodes 999541, 999542, 999592, 999630 and 999686 received href-only reminders. All six exact InfotronX source-linked copies updated; independent database readback matched all 24 planned body hashes and six English-current/source-snapshot/source-hash checks. 21 new stable keys (153 total), 85 math expressions per language; **170/170 strict KaTeX 0.19.1 passed** and numerical assertions passed. Preserved original examples/resources; new theory includes parametric curves, rectifiable length, rigorous arc-length derivation, scalar/vector line integrals, reparametrisation, time chain rule, analytic and numerical length, proven Bézier bounds and inverse lookup sensitivity. Versioned Pedro and Road Runner source checked. Public guest desktop EN/RO 85/85 rendered per language, zero KaTeX errors; two actual keyboard reminder activations passed with exact focused headings (999592 EN and 999686 RO); remaining links are structurally verified, not browser-activated. EN restored. Private backup and guarded rollback saved. See [B6 report](audits/2026-12-31-master-audit-ii-b6.md) and [concept registry](audits/master-audit-ii-concept-registry.md). Mobile, authenticated Team, pointer activation, hardware and remaining full acceptance gates stay open. Next B7: 999686, optional complex contour integration and precise distinctions from scalar/vector line integrals.

## 31 December 2026 — Master Audit II · B7: complex contour integration

**B7 published; 8/183 distinct nodes received scoped Master Audit II editorial passes (0/183 fully closed under the complete acceptance definition).** Existing node 999686 reworked in RO/EN (same metadata and graph); 999478 and 999619 received href-only reminders to angle-unwrapping and ds-dz-dr. All three exact InfotronX source-linked copies updated; independent database readback matched all twelve planned body hashes and three English-current/source-snapshot/source-hash checks. 22 new stable keys (175 total), 56 math expressions per language; **112/112 strict KaTeX 0.19.1 passed** and numerical assertions passed. Prior examples/resource destinations retained; introduced complex multiplication, contour definition, real line-integral equivalence, ML bound, holomorphic derivative and Cauchy–Riemann, primitives, Cauchy theorem/formula, winding, residues, argument principle, optional Nyquist bridge and numerical angle unwrapping. Public guest desktop EN/RO 56/56 displayed per language, zero KaTeX errors; all four actual keyboard Enter link activations passed with exact focused headings; pointer consistency remains open. Guest EN restored. Private backup and guarded rollback saved. See [B7 report](audits/2026-12-31-master-audit-ii-b7.md) and [concept registry](audits/master-audit-ii-concept-registry.md). Mobile, authenticated Team, hardware and remaining full acceptance gates stay open. Next B8: 999688 Lyapunov stability foundations.

## 31 December 2026 — Master Audit II · B8: Lyapunov stability foundations

**B8 published; 9/183 distinct nodes received scoped Master Audit II editorial passes (0/183 fully closed under the complete acceptance definition).** Existing node 999688 reworked in RO/EN (same metadata and graph); 999558, 999559 and 999687 received href-only reminders to LQR certificate, MPC shifted proof and nonlinear linearization. All four exact InfotronX source-linked copies updated; independent database readback matched all sixteen planned body hashes and four English-current/source-snapshot/source-hash checks. 24 new stable keys (199 total), 60 math expressions per language; **120/120 strict KaTeX 0.19.1 passed** and mathematical example assertions passed. Introduced equilibrium and epsilon–delta stability, compact sublevel and strict-decrease proofs, exponential bounds, LaSalle, oscillator/full-state examples, quadratic matrix certificates, nonlinear linearization, discrete stability, PID/actuator and disturbance bounds, LQR and nominal MPC terminal shift with limitations. Public guest desktop EN/RO 60/60 displayed per language, zero KaTeX errors; all six actual keyboard Enter link activations passed at exact focused headings; guest EN restored with direct sublevel anchor verified. Private backup and guarded rollback saved. See [B8 report](audits/2026-12-31-master-audit-ii-b8.md) and [concept registry](audits/master-audit-ii-concept-registry.md). Pointer, authenticated Team, mobile, hardware and remaining full acceptance gates stay open. Next B9: 999552 uncertainty foundations.

## 31 December 2026 — Master Audit II · B9: probability, uncertainty and covariance

**B9 published; 10/183 distinct nodes received scoped Master Audit II editorial passes (0/183 fully closed under the complete acceptance definition).** Existing node 999552 reworked in RO/EN (same metadata and graph); 999554 and 999696 received concise hyperlinked reminders to P/Q/R and linear covariance propagation; existing 999561 link upgraded to state-measurement. Four exact InfotronX source-linked copies updated; independent database readback matched all sixteen planned body hashes and four English-current/source-snapshot/source-hash checks. 23 new stable keys (222 total), 59 math expressions per language; **118/118 strict KaTeX 0.19.1 passed** and numerical assertions passed. Introduced probability models, Bayes, distributions, expectation/variance, bias/MSE, Bessel correction, tails, covariance and PSD matrices, affine/Jacobian uncertainty propagation, Gaussian ellipse, temporal covariance, differencing, P/Q/R, innovation and conditional-mean MSE. All six actual desktop guest EN/RO keyboard Enter link activations passed at exact focused headings; 59/59 KaTeX rendered each language, zero errors; EN restored and direct covariance-sample anchor/table verified. Private backup and guarded rollback saved. See [B9 report](audits/2026-12-31-master-audit-ii-b9.md) and [concept registry](audits/master-audit-ii-concept-registry.md). Pointer, authenticated Team, mobile, hardware and remaining full acceptance gates stay open. Next B10: 999560 identification and least squares foundations under A0.

## 31 December 2026 — Master Audit II · B10: estimation, identification and state-space macro-lot

**B10 published; 19/183 distinct nodes received scoped editorial passes; 0/183 fully closed.** Three parallel agents plus coordinator: 999553, 999554, 999555, 999557, 999560, 999561, 999626, 999629, 999696; 9 Global RO/EN and nine exact source-linked InfotronX copies. 119 newly authored stable headings (341 cumulative), 748/748 strict KaTeX, 173 agent numerical assertions plus coordinator spot checks, 46 exact destination pairs verified; 36 body hashes and 27 integrity flags independently matched after guarded live publication. All nine public guest desktop readers rendered in both RO/EN; zero KaTeX errors, five actual keyboard cross-node exact-heading activations verified. No ZIP backup as explicitly requested; no new nodes, graph/assets/permissions changes. Full private/mobile/pointer/physical/resource gates not closed; pinned library implementation sources not independently reverified in this lot. See [B10 report](audits/2026-12-31-master-audit-ii-b10.md), [canonical registry](audits/master-audit-ii-concept-registry.md), [autonomous macro-plan](audits/master-audit-ii-macro-plan.md) and [183-node provisional routing](audits/master-audit-ii-macro-plan.csv). Codex Goal remains active, B11 parallel drafts underway.

## 1 January 2027 — Master Audit II · B11: feedback, feedforward and control macro-lot

**B11 published; 32/183 distinct nodes received scoped editorial passes; 0/183 fully closed.** 13 new scoped nodes plus prior complementary-filter reminder upgrade; 14 Global RO/EN and 14 exact source-linked InfotronX copies. 203 new stable headings (544 cumulative), 1210/1210 strict KaTeX, 193 agent numerical assertions plus coordinator checks, 73 exact target pairs validated; all 56 body hashes and 42 source integrity flags independently matched after guarded publication. All 14 public guest desktop readers tested in both RO/EN, zero KaTeX errors; actual RO/EN link activation reached focused exact heading. No ZIP backup, no new nodes, graph/assets/permissions changes. Full private/mobile/pointer/physical/resource gates not closed; Java not freshly compiled. See [B11 report](audits/2027-01-01-master-audit-ii-b11.md), [canonical registry](audits/master-audit-ii-concept-registry.md), [macro-plan](audits/master-audit-ii-macro-plan.md). Codex Goal remains active, B12 parallel work resumed.

## 1 January 2027 — Master Audit II · B12: motors, encoders and shooter engineering

**B12 published; 46/183 distinct nodes received scoped editorial passes; 0/183 fully closed.** 14 new scoped Global RO/EN and 14 exact source-linked InfotronX copies. 241 new stable headings (785 cumulative), 736/736 strict KaTeX, 250 numeric/logic assertions, 81 exact target pairs validated. All 56 body hashes and 42 source integrity flags independently matched after guarded publication. All 14 public guest desktop readers tested in both RO/EN, zero KaTeX errors; four keyboard exact-heading cross-node activations confirmed. No ZIP backup or changes to graph/assets/permissions. Pinned FTCLib/OpenRC source reviewed, Java not compiled and private/mobile/pointer/physical/resource acceptance still open. See [B12 report](audits/2027-01-01-master-audit-ii-b12.md), [canonical registry](audits/master-audit-ii-concept-registry.md), [macro-plan](audits/master-audit-ii-macro-plan.md). Codex Goal remains active, B13 parallel work underway.

## 1 January 2027 — Master Audit II · B13: power, runtime and mechanism dependability

**B13 published; 61/183 distinct nodes received scoped editorial passes; 0/183 fully closed.** 15 new Global RO/EN and 15 exact source-linked InfotronX copies. 329 new stable headings (1114 cumulative), 280/280 strict KaTeX, 229 numerical/logic assertions and 83 separate Java pure-logic harness assertions, 77 exact target pairs validated. All 60 body hashes and 45 source integrity flags independently matched after guarded publication. All 15 public guest desktop readers tested in both RO/EN, zero KaTeX errors; four keyboard exact-heading cross-node activations confirmed. No ZIP backup or changes to graph/assets/permissions. SDK adapter/hardware, private/mobile/pointer/resource acceptance still open. See [B13 report](audits/2027-01-01-master-audit-ii-b13.md), [canonical registry](audits/master-audit-ii-concept-registry.md), [macro-plan](audits/master-audit-ii-macro-plan.md). Codex Goal remains active, B14 parallel work underway.

## 1 January 2027 — Master Audit II · B14: geometry, localization and trajectories

**B14 published; 76/183 distinct nodes received scoped editorial passes; 0/183 fully closed.** 15 new Global RO/EN and 15 exact source-linked InfotronX copies. 203 new stable headings (1317 cumulative), 1118/1118 strict KaTeX, 1203 numerical/logic assertions across coordinator/kinematics/trajectory, plus 144 rational Bézier sets and 100 Hermite/Bézier exact cases + worked examples; 66 exact target pairs validated. All 60 body hashes and 45 source integrity flags independently matched after guarded publication. All 15 public guest desktop readers tested in both RO/EN, zero KaTeX errors; four keyboard exact-heading cross-node activations confirmed. No ZIP or changes to graph/assets/permissions. SDK/hardware, private/mobile/pointer/resource acceptance still open. See [B14 report](audits/2027-01-01-master-audit-ii-b14.md), [canonical registry](audits/master-audit-ii-concept-registry.md), [macro-plan](audits/master-audit-ii-macro-plan.md). Codex Goal remains active, B15 vision parallel work underway.

## 2 January 2027 — Master Audit II · B15: computer vision, camera systems and localization fusion

**B15 published; 90/183 distinct nodes received scoped editorial passes; 0/183 fully closed.** 14 new Global RO/EN and 14 exact source-linked InfotronX copies. 197 new stable headings (1514 cumulative), 434/434 strict KaTeX, 376 coordinator + 62 geometry + 63 Limelight assertions plus color suite (1000 exact scale invariances, 180 hue codes and additional cases), 316 actual Java helper source-launcher assertions; 69 exact target pairs validated. All 56 body hashes and 42 flags matched upon readback. 28 public guest desktop readers (both languages) passed, zero KaTeX errors; four link activations reached exact URL targets, three confirmed exact focus. 999568 title mixed language remains for cross-site metadata audit. No ZIP/graph/assets/permissions changes. See [B15 report](audits/2027-01-02-master-audit-ii-b15.md), [canonical registry](audits/master-audit-ii-concept-registry.md), [macro-plan](audits/master-audit-ii-macro-plan.md). Codex Goal remains active, B16 underway.

## 2 January 2027 — Master Audit II · B16: library contracts, command architecture and autonomous

**B16 published; 105/183 distinct nodes received scoped editorial passes; 0/183 fully closed.** 15 new Global RO/EN and 15 exact source-linked InfotronX copies. 287 new stable headings (1801 cumulative), 386/386 explicit strict KaTeX expressions, 390 rendered across 30 public guest desktop readers (two additional inline expressions per language in 999544 separately strict-checked), no errors. 91 exact target pairs checked, 4 actual keyboard activations reached exact section and focus. 60 body hashes and 45 flags matched independent readback. Pinned library source review and scoped software/abstract tests (not full SDK or physical validation). No ZIP/graph/assets/permissions changes. See [B16 report](audits/2027-01-02-master-audit-ii-b16.md), [canonical registry](audits/master-audit-ii-concept-registry.md), [macro-plan](audits/master-audit-ii-macro-plan.md). Codex Goal remains active, B17 underway.

## 2 January 2027 — Master Audit II · B17: research methodology, localization, hardware and journals

**B17 published; 122/183 distinct nodes received scoped editorial passes; 0/183 fully closed.** 17 new Global RO/EN and 17 exact source-linked InfotronX copies. 336 new stable headings (2137 cumulative), 378/378 strict KaTeX and 378 rendered across 34 public guest desktop readers, zero errors. 89 exact target pairs checked, 4 actual keyboard activations reached exact section and focus (one after initial wait timeout). 68 body hashes and 51 flags matched independent readback. Pinned source review, numerical/abstract and isolated Java helper tests (not full SDK or physical validation). No ZIP/graph/assets/permissions changes. See [B17 report](audits/2027-01-02-master-audit-ii-b17.md), [canonical registry](audits/master-audit-ii-concept-registry.md), [macro-plan](audits/master-audit-ii-macro-plan.md). Codex Goal remains active, B18 underway.

## 2 January 2027 — Master Audit II · B18: programming foundations, tooling, concurrency and diagnostics

**B18 published; 140/183 distinct nodes received scoped editorial passes; 0/183 fully closed.** 18 new Global RO/EN and 18 exact source-linked InfotronX copies. 513 new stable headings (2650 cumulative), 132/132 strict KaTeX and 132 rendered across 36 public guest desktop readers (RO FSM math confirmed after render wait), zero errors. 68 exact target pairs checked, 3 actual keyboard activations reached exact section and focus. 72 body hashes and 54 flags matched independent readback. Pinned source review, numerical/abstract and isolated Java helper tests (not full SDK or physical validation). No ZIP/graph/assets/permissions changes. See [B18 report](audits/2027-01-02-master-audit-ii-b18.md), [canonical registry](audits/master-audit-ii-concept-registry.md), [macro-plan](audits/master-audit-ii-macro-plan.md). Codex Goal remains active, B19 next.

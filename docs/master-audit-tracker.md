Warning: truncated output (original token count: 42858)
Total output lines: 1337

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
- 999485…12858 tokens truncated…emplu DIO |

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

**Verificare după publicare.** În browser am confirmat conținutul EN în toate cele cinci lecții, toate cele 4 tabele, 10 fragmente și videoclipul MathWorks, plus 129 de formule randate fără erori KaTeX. Verificarea locală strictă KaTeX confirmă aceleași 129 de formule. Migrarea recuperată corespunde exact celor cinci corpuri publicate. Supabase confirmă 90 de corpuri EN și aceleași hash-uri pentru cele cinci surse RO.

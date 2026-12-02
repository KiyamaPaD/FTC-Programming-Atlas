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

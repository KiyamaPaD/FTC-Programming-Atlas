# FTC Programming Atlas — Master Prompt
## FTC Dashboard: Custom Field View, Seasonal Field Images, Live Localization & Advanced Robot Visualization

**Destinație:** agentul de dezvoltare FTC Programming Atlas  
**Track:** Programming → FTC Tools / Telemetry & Debugging → Field Visualization (adaptează la taxonomia existentă)  
**Nivel:** Beginner → Advanced → Engineering / Research  
**Limbi:** română integral, apoi engleză integral, cu paritate tehnică  
**Stil:** documentație publică, neutră, reutilizabilă de orice echipă FTC.

---

## 1. Misiune și rezultat așteptat

Extinde FTC Programming Atlas cu un modul complet despre vizualizarea terenului în FTC Dashboard. Nu crea doar o lecție despre schimbarea unei imagini: construiește un parcurs care pornește de la problema unui teren implicit rămas din sezonul DECODE și ajunge la o infrastructură de diagnosticare a localizării, a traiectoriilor, a erorilor și a comportamentului robotului în timp real.

Exemplul sezonier principal este migrarea DECODE (2025–2026) → BIOBUZZ (2026–2027), însă arhitectura și explicațiile trebuie să rămână utile și în sezoanele următoare. Nu prezenta schimbarea imaginii ca pe o actualizare a regulilor, a geometriei localizatorului, a hărții AprilTag sau a traseelor robotului. Acestea sunt componente separate.

Înainte să editezi platforma, inspectează structura proiectului, schema nodurilor, sistemul de traduceri, componentele reutilizabile, navigația, progresul, căutarea, convențiile de slug și sursele deja existente. Extinde lecțiile care acoperă deja o parte din material și creează noduri noi doar pentru golurile reale. Nu modifica lecții fără legătură, nu rescrie arhitectura globală și nu publica informații despre incidente sau echipe individuale. Materialele globale trebuie să fie independente de identitatea unei echipe.

Ținta editorială propusă: 12 noduri în 3 loturi de câte 4. Fiecare nod principal să aibă aproximativ 1.500–2.500 de cuvinte în română, apoi traducere integrală în engleză; nodurile matematice sau de depanare pot depăși 2.500 de cuvinte dacă este util. Evită umplutura și repetarea artificială. Adaugă minimum un laborator, un exemplu complet sau reproductibil, verificări de înțelegere, surse și legături interne pentru fiecare nod.

## 2. Surse de pornire și reguli de verificare

Consultă sursele primare înainte de implementare. Pentru fiecare API, indică versiunea efectiv folosită de exemplu și verifică semnătura în acea versiune; documentația online poate descrie o versiune diferită de cea instalată pe robot.

- FTC Dashboard — documentație: https://acmerobotics.github.io/ftc-dashboard/
- Field View: https://acmerobotics.github.io/ftc-dashboard/fieldview.html
- Telemetry & Features: https://acmerobotics.github.io/ftc-dashboard/features.html
- Canvas Javadoc: https://acmerobotics.github.io/ftc-dashboard/javadoc/com/acmerobotics/dashboard/canvas/Canvas.html
- TelemetryPacket Javadoc: https://acmerobotics.github.io/ftc-dashboard/javadoc/com/acmerobotics/dashboard/telemetry/TelemetryPacket.html
- FtcDashboard Javadoc: https://acmerobotics.github.io/ftc-dashboard/javadoc/com/acmerobotics/dashboard/FtcDashboard.html
- Sursă și exemple (caută ImageOpMode, assets/images, client/public): https://github.com/acmerobotics/ftc-dashboard
- Releases: https://github.com/acmerobotics/ftc-dashboard/releases
- PedroPathing — documentație: https://pedropathing.com/docs
- PedroPathing — coordonate: https://pedropathing.com/docs/pathing/reference/coordinates
- PedroPathing — Pose: https://pedropathing.com/docs/pathing/guide/pose-creation
- PedroPathing — TeleOp: https://pedropathing.com/docs/pathing/guide/teleop-usage
- PedroPathing — debugging: https://pedropathing.com/docs/pathing/guide/debugging
- PedroPathing — PoseFactory: https://pedropathing.com/docs/pathing/reference/posefactory
- PedroPathing — cod și versiuni: https://github.com/Pedro-Pathing/PedroPathing/releases
- Road Runner: https://rr.brott.dev/
- Road Runner 1.0 Pose Mapping: https://rr.brott.dev/docs/v1-0/guides/pose-mapping/
- Road Runner 0.5 Coordinate Frames (referință conceptuală, nu API actual): https://rr.brott.dev/docs/v0-5/tour/coordinate-frame/
- FIRST — sezon curent: https://www.firstinspires.org/programs/ftc/game-and-season
- FIRST — arhiva BIOBUZZ: https://ftc-resources.firstinspires.org/ftc/archive/2027
- FIRST — resurse de joc: https://ftc-resources.firstinspires.org/ftc/game
- FTC SDK oficial: https://github.com/FIRST-Tech-Challenge/FtcRobotController
- FTC SDK docs: https://ftc-docs.firstinspires.org/
- Sursă comunitară suplimentară de imagini (nu autoritate geometrică): https://dcsrobotics.club/2026-2027/

Pentru Pinpoint, Limelight și AprilTag, identifică manualele oficiale ale producătorilor și FTC Docs corespunzătoare hardware-ului și versiunilor folosite. Nu inventa endpoint-uri, nume de clase, ID-uri AprilTag, frecvențe, metode sau compatibilități. Nu presupune că PedroPathing, Road Runner și Panels au aceleași API-uri. Dacă un exemplu necesită o metodă dependentă de versiune, precizează versiunea și oferă un adaptor sau pseudocod etichetat separat.

Înregistrează sursa, data verificării, versiunea/tag-ul bibliotecii și drepturile de utilizare ale imaginilor. Nu copia extensiv documentația; explică original, în stil didactic. Nu afirma că o imagine externă există la un URL direct neverificat. Dacă dreptul de redistribuire nu este clar, oferă link la sursă și instrucțiuni pentru pregătirea locală a imaginii, fără a o republica în Atlas.

---

# LOTUL A — Fundamente și schimbarea terenului

## Nod 1 — FTC Dashboard Field View: ce este și cum funcționează

**Titlu EN:** FTC Dashboard Field View: Architecture and Fundamentals

Explică de la zero relația între Robot Controller (Control Hub sau configurație compatibilă), serverul Dashboard, browser, telemetrie și Field View. Include diferența între FTC SDK telemetry, Driver Station, FTC Dashboard, camera stream și grafice 2D. Un packet poate include date numerice și operații grafice; Canvas înregistrează comenzi, nu reprezintă un senzor și nu calculează automat poziția.

Arată fluxul: senzori → localizator → pose → renderer → TelemetryPacket → server → browser. Separă calea de control (localizator → controller → motoare) de calea de observabilitate. Deconectarea browserului nu trebuie să împiedice bucla de control. Explică ce se întâmplă la INIT, START, LOOP și STOP, folosind exemple de OpMode iterativ și LinearOpMode. Explică portul și URL-ul Dashboard conform documentației versiunii instalate; exemplul obișnuit pentru Control Hub este http://192.168.43.1:8080/dash, dar adresa/portul pot varia. Nu confunda interfața Robot Controller cu Dashboard.

Include exemplu de packet cu x, y, heading, stare și un cerc la origine. Explică unitățile, culorile CSS, ordinea de desenare și faptul că un packet este un snapshot vizual, nu o bază de date istorică. Laborator: desenează un punct la centru, apoi la 24 inches pe fiecare axă, fără a comanda motoarele.

## Nod 2 — Custom Field Image: migrare DECODE → BIOBUZZ și orice sezon

**Titlu EN:** Custom Field Backgrounds and Seasonal Migration

Explică soluția recomandată la nivel de aplicație: păstrezi biblioteca instalată, oprești desenarea implicită în packet și adaugi imaginea dorită. Nu este necesară modificarea sursei Dashboard pentru această metodă, în versiunile care suportă API-ul.

Descrie selecția unui top-down ortografic (nu perspectivă 3D), sursa oficială FIRST/CAD, orientarea, eliminarea marginilor exterioare, alegerea unui fișier pătrat PNG/JPG/WebP, rezoluții orientative (1024×1024 sau 2048×2048, nu cerințe oficiale), compresia și costul încărcării. Identifică exact suprafața care trebuie mapată: marginea saltelei sau altă limită documentată. Nu amesteca dimensiunile perimetrului cu suprafața utilă.

Arată structura Android Studio:

```text
TeamCode/
└── src/main/
    ├── java/org/firstinspires/ftc/teamcode/
    └── assets/
        └── images/
            ├── biobuzz.png
            ├── decode.png
            └── practice-grid.png
```

Fișierele suplimentare sunt opționale. Nu genera imagini fictive de teren ca referințe oficiale. Pentru test inițial, o grilă proprie fără elemente de joc este suficientă și poate fi distribuită fără a copia grafică FIRST.

Distinge calea locală `TeamCode/src/main/assets/images/biobuzz.png` de ruta HTTP `/images/biobuzz.png`; imaginile interne Dashboard pot avea rute `/dash/...`. În versiunile documentate, asset-urile din `images/` sunt servite de Dashboard. Explică exact cum verifici ruta în browser la hostul Dashboard și de ce un path de Windows, `file://` sau un path Android nu este în mod normal o sursă validă pentru `drawImage`.

Exemplu minimal de inclus în lecție și verificat la compilare (fișierul biobuzz.png trebuie adăugat separat):

```java
package org.firstinspires.ftc.teamcode;

import com.acmerobotics.dashboard.FtcDashboard;
import com.acmerobotics.dashboard.telemetry.TelemetryPacket;
import com.qualcomm.robotcore.eventloop.opmode.LinearOpMode;
import com.qualcomm.robotcore.eventloop.opmode.TeleOp;

@TeleOp(name = "Atlas Custom Field Test", group = "Atlas")
public class AtlasCustomFieldTest extends LinearOpMode {
    @Override
    public void runOpMode() {
        FtcDashboard dashboard = FtcDashboard.getInstance();
        waitForStart();
        while (opModeIsActive()) {
            TelemetryPacket packet = new TelemetryPacket(false);
            packet.fieldOverlay()
                .drawImage("/images/biobuzz.png", 0, 0, 144, 144)
                .drawGrid(0, 0, 144, 144, 7, 7);
            packet.put("field", "BIOBUZZ");
            dashboard.sendTelemetryPacket(packet);
            sleep(100); // 10 Hz aproximativ, numai pentru testul fără control
        }
    }
}
```

Explică fiecare parametru și import. Valoarea `false` oprește fundalul și grila implicite; nu schimbă permanent biblioteca sau terenul tuturor OpMode-urilor. `drawImage` în varianta simplă folosește cadrul paginii; `drawGrid` la fel. 7 linii în fiecare direcție înseamnă 6 intervale, nu 7 tiles. 144 este dimensiunea nominală a suprafeței grafice din exemplul oficial Dashboard, nu o măsurătoare universală a terenului real. Nu introduce `sleep(100)` într-un control loop real: folosește limitarea non-blocantă din nodul 10.

Laborator: deploy, deschide ruta imaginii, pornește OpMode, confirmă terenul și grila, apoi comută temporar între packet implicit și custom. Demonstrează că nu există o schimbare permanentă a asset-ului implicit.

## Nod 3 — Coordinate Systems: Field, Page, Robot și localizator

**Titlu EN:** Field Coordinate Frames, Heading Conventions and Frame Alignment

Acesta este un nod matematic esențial. Distinge cel puțin patru cadre: (1) imagine raster/pixeli; (2) page frame Dashboard, origine sus-stânga și y în jos; (3) field frame Dashboard centrat, în inches; (4) cadrul localizatorului, care depinde de bibliotecă, versiune și configurare. Adaugă robot frame și camera frame pentru integrarea cu viziunea.

Pentru exemplele de mai jos, presupune o suprafață nominală S=144, imagine aliniată cu field frame, axa x spre dreapta și y în sus în reprezentarea carteziană. Verifică orientarea efectivă față de alianțe și manual înainte de a folosi aceste formule pe robot.

Transformarea field → page: u = x + S/2; v = S/2 − y. Inversa: x = u − S/2; y = S/2 − v. Pentru o imagine de W×H pixeli care acoperă exact suprafața: px = W·u/S; py = H·v/S (coordonate continue ale marginilor; pentru index de pixel discută convenția W−1/H−1). Pentru Pedro într-un cadru de colț stânga-jos cu axe aliniate și aceeași scară nominală: xD = xP − 72, yD = yP − 72. Heading-ul rămâne același numai când axele au aceeași orientare. Dacă terenul fizic măsurat sau configurația utilizează altă latură (de exemplu 141.5 inches în anumite convenții/exemple Pedro), nu înlocui mecanic 72 cu 70.75: decide dacă adaptezi poziția, scara de randare sau imaginea. Documentează diferența și testează.

Tabel de test pentru ipoteza S=144, cadre aliniate:

| Pedro (x,y) | Dashboard field | Page |
|---|---|---|
| (0,0) | (-72,-72) | (0,144) |
| (144,0) | (72,-72) | (144,144) |
| (0,144) | (-72,72) | (0,0) |
| (144,144) | (72,72) | (144,0) |
| (72,72) | (0,0) | (72,72) |
| (96,48) | (24,-24) | (96,96) |

Nu prezenta tabelul ca transformare universală. Include diagrame proprii pentru fiecare cadru, săgeți pentru 0°, 90°, 180°, 270° și cel puțin trei repere fizice necoliniare. Discută orientarea explicită a imaginii față de alianțe, maparea prin rotație și translație, reflexia, transformarea inversă, unități mm/cm/m/inches (1 inch = 25.4 mm exact), radiani/grade, wrap al heading-ului și eroarea unghiulară minimă `atan2(sin(delta), cos(delta))`.

Introdu forma generală `pD = s R pL + t` unde s este o scară uniformă, R o rotație 2D și t o translație. Pentru mapări cu reflexie folosește o matrice ortogonală corespunzătoare și transformă și vectorul de heading `h=(cos θ,sin θ)`, apoi recuperează unghiul cu `atan2(hy,hx)`. Explică diferența dintre schimbarea de bază, transformarea geometrică activă și rotirea unei imagini. Pentru calibrare avansată, explică reziduuri, transformare rigidă vs similarity vs affine, de ce o fotografie în perspectivă poate necesita rectificare; nu ascunde erori ale localizatorului printr-o scalare nejustificată a rendererului.

Laborator: verifică centru, colțuri, deplasare +x, +y și rotație de 90°, apoi inversează transformarea și verifică round-trip numeric. O imagine simetrică nu este suficientă pentru a identifica o rotație sau oglindire greșită: folosește repere asimetrice.

## Nod 4 — Canvas API: primitive, straturi, transformări și stiluri

**Titlu EN:** Canvas Drawing Operations and Layered Rendering

Prezintă metodele verificate din Canvas Javadoc: drawImage, drawGrid, strokeLine, strokeCircle, fillCircle, strokeRect, fillRect, strokePolygon, fillPolygon, strokePolyline, fillText, strokeText, setStroke, setFill, setStrokeWidth, setAlpha, setTranslation, setRotation, setScale. Explică parametrii, unitățile și efectele asupra operațiilor următoare. `setStrokeWidth` primește int în Javadoc consultat; nu inventa variante float/double. Pentru text, documentează fontul și unghiul conform API. Pentru drawImage/drawGrid/text descrie `usePageFrame`, rotația și pivotul, fără să extrapolezi semnul unghiului între cadre fără test.

Ordinea recomandată: fundal → grilă → zone → traiectorie planificată → istoric → robot → țintă/eroare → etichete. Explică resetarea explicită a stilurilor și transformărilor când sunt schimbate. Verifică implementarea versiunii pentru ordinea exactă a compunerii rotației/scalării/translației; nu presupune că Canvas Java este HTML Canvas cu save/restore. Include o demonstrație a efectului de suprapunere și o imagine asimetrică rotită în jurul unui pivot. Laborator: desenează un teren sintetic cu zone, un robot, un traseu și o țintă.

---

# LOTUL B — Localizare și path following

## Nod 5 — Robot Renderer: pose, heading, geometrie reală

**Titlu EN:** Drawing Robot Pose, Heading and Footprint

Construiește o clasă reutilizabilă FieldDrawing sau RobotRenderer, independentă de hardware. Pornește de la cerc și săgeată, apoi treci la contur dreptunghiular de dimensiuni reale (inclusiv extensii, dacă sunt cunoscute). Explică centrul geometric versus originea localizatorului, offset-ul centrului și efectul acestuia la rotație.

Exemplu de bază, cu toate coordonatele deja în cadrul Dashboard și heading în radiani:

```java
package org.firstinspires.ftc.teamcode;

import com.acmerobotics.dashboard.canvas.Canvas;

public final class FieldDrawing {
    private FieldDrawing() { }

    public static void background(Canvas c) {
        c.drawImage("/images/biobuzz.png", 0, 0, 144, 144);
        c.drawGrid(0, 0, 144, 144, 7, 7);
    }

    public static void drawRobot(Canvas c, double x, double y,
                                 double heading, double length,
                                 double width) {
        double[] lx = {length/2, length/2, -length/2, -length/2};
        double[] ly = {width/2, -width/2, -width/2, width/2};
        double[] gx = new double[4];
        double[] gy = new double[4];
        double cos = Math.cos(heading);
        double sin = Math.sin(heading);
        for (int i = 0; i < 4; i++) {
            gx[i] = x + lx[i] * cos - ly[i] * sin;
            gy[i] = y + lx[i] * sin + ly[i] * cos;
        }
        c.setAlpha(1.0).setStroke("#00C853").setStrokeWidth(1);
        c.strokePolygon(gx, gy);
        c.strokeLine(x, y, x + length/2*cos, y + length/2*sin);
    }
}
```

Explică matricea de rotație, de ce lungimea este pe axa longitudinală locală +x în acest exemplu, și cum adaptezi dacă robotul folosește altă convenție. Testează heading 0, π/2, π, 3π/2. Laborator: robot simulat care se deplasează și se rotește fără hardware; verificare vizuală și numerică a colțurilor.

## Nod 6 — Live Localization în TeleOp și Autonomous

**Titlu EN:** Real-Time Localization with Encoders, IMU and External Localizers

Prezintă diferențele dintre odometrie, localizare, estimare de stare și path following. Explică encodere de drive/dead wheels, IMU, goBILDA Pinpoint, OTOS și alte surse doar în măsura în care sunt relevante și documentate. Un dashboard nu determină poziția; vizualizează estimarea calculată de robot. Diferențiază pose inițial, pose estimat, pose fizic real și pose țintă. Discută drift, latență, frecvență, calibrare și timestamp-uri.

Construiește un contract de integrare independent de bibliotecă: un PoseSnapshot imuabil cu x/y/heading/timestamp și validitate; un adaptor per localizator; un singur proprietar al actualizării hardware/localizatorului pe ciclu, dacă biblioteca o cere. Verifică dacă follower.update() actualizează deja localizatorul înainte de a apela din nou. Evită resetarea pose-ului în loop. Arată TeleOp cu localizarea activă fără path following și Autonomous cu controller activ, folosind exemple separate.

Pentru Pinpoint verifică API-ul și unitățile driverului efectiv, orientarea axelor, offset-ul podurilor, direcțiile, inițializarea și eventualele statusuri de calibrare. Explică de ce un offset incorect produce translație aparentă în rotație pe loc. Laborator: măsoară deplasarea dreaptă, strafing și rotația pe loc, compară cu repere fizice; nu atribui automat erorile imaginii.

## Nod 7 — PedroPathing: trasee Bézier, pose și error overlay

**Titlu EN:** PedroPathing Visualization and Path Tracking Diagnostics

Folosește o versiune PedroPathing identificată explicit; dacă platforma acoperă și versiuni mai vechi, oferă secțiuni separate. Verifică metodele follower/pose/path și importurile, inclusiv diferența între factory în grade și valorile interne/externe în radiani. Nu prezenta API inventat drept compilabil. Un exemplu generic poate accepta x/y/heading ca primitive, iar adaptorul separat citește biblioteca verificată.

Arată cum se desenează BezierLine/BezierCurve prin eșantionare a poziției în funcție de t, transformând toate punctele în același cadru. Include formula Bézier cubică `B(t)=(1−t)^3 P0+3(1−t)^2 t P1+3(1−t)t^2 P2+t^3 P3` și derivata/tangenta. Distinge parametrul t de timpul real și de fracția lungimii de arc; t uniform nu înseamnă puncte uniform distanțate. Explică eșantionarea fixă și adaptivă, control polygon, heading interpolation, tangent heading vs heading comandat al șasiului mecanum, punctul țintă/proiecția și tracking error.

Vizualizează în culori distincte: calea planificată, traseul parcurs, pose actual, pose/heading dorite, punct de referință, vector de eroare, control points și stare follower. Nu confunda closest point cu lookahead sau setpoint dacă algoritmul folosește referințe diferite. Include calculul erorii euclidiene, proiecția erorii pe tangentă/normală, eroare de heading, progres și viteze; tratează tangenta nulă.

Laborator: generează o curbă sintetică, deseneaz-o, deplasează un pose simulat pe lângă ea și observă erorile; apoi integrează cu PedroPathing pe robot în spațiu sigur. Include test de transformare aplicată o singură dată (evită dublul `−72`).

## Nod 8 — Road Runner și interoperabilitatea cu alte sisteme

**Titlu EN:** Road Runner, Coordinate Adapters and Visualization Interoperability

Explică Road Runner și Dashboard integration pentru versiunea verificată, Pose2d și reprezentarea heading-ului, trajectory/Action, preview și mecanismul de transmitere a packet-urilor. Unele quickstart-uri folosesc convenții centrate sau rotații proprii; nu presupune că orice Road Runner pose este deja identic cu Dashboard. Analizează codul și convenția efectivă, inclusiv Pose Mapping pentru alianțe. Diferențiază schimbarea de alianță (transformarea traseului) de schimbarea frame-ului de desenare (transformarea reprezentării).

Propune aceeași interfață PoseAdapter pentru Pedro, Road Runner, Pinpoint sau localizator propriu. Prezintă comparativ FTC Dashboard și Panels ca sisteme diferite; nu folosi API-uri Panels într-un exemplu Dashboard. Dacă proiectul existent include Panels, adaugă link intern către lecțiile respective, nu duplica ghidul complet. Laborator: un pose sintetic exprimat în două cadre este desenat în aceeași poziție fizică după transformări corecte.

---

# LOTUL C — Diagnosticare avansată și arhitectură reutilizabilă

## Nod 9 — Vision overlay: Limelight, AprilTag, sensor fusion și incertitudine

**Titlu EN:** Vision Localization Overlays and Pose Uncertainty

Explică camera frame, robot frame, field frame, transformările extrinseci, offset-ul camerei, calibrarea intrinsecă și harta de tag-uri a sezonului. Un fundal BIOBUZZ nu actualizează automat tag library și nici pipeline-ul Limelight. Verifică versiunile FTC SDK / VisionPortal / Limelight, unități, orientări, timestamp și validitate. Nu inventa ID-uri sau poziții de tag-uri. Separă pose din odometrie de pose vision și pose fuzionat. Arată age, confidence/quality dacă sunt disponibile și reziduul între estimări. Pentru o măsurătoare invalidă sau veche, afișează starea fără să o folosești orbește în control.

Introdu intuitiv fuziunea senzorilor (medie ponderată ca model didactic, apoi limitele ei), filtrul Kalman/EKF ca subiect avansat, fără a pretinde că o implementare simplă este un EKF. Dacă există covarianță 2D, explică elipsa de incertitudine prin valorile/vectorii proprii ai matricei de covarianță; etichetează nivelul de încredere și ipotezele. Nu desena o elipsă de precizie inventată. Laborator: introdu offset-uri și latență simulate, observă reziduurile și documentează ce este măsurat vs estimat.

## Nod 10 — Telemetry performance, loop timing și robusteză

**Titlu EN:** Efficient Telemetry, Loop Timing and Rendering Performance

Explică diferența dintre rata de control, rata localizării, rata construirii packet-urilor, intervalul de transmisie Dashboard și rata browserului. Nu impune 10 Hz sau 20 Hz drept valori oficiale; folosește-le ca puncte de pornire experimentale. Nu introduce blocaje pentru a limita vizualizarea. Nu reconstrui inutil asset-uri sau trasee statice, nu păstra istoric nelimitat, nu crea un thread separat care accesează hardware fără un model de concurență verificat.

Exemplu de throttling non-blocant în OpMode (fragment; updateControl și readPose sunt funcții ale proiectului, nu metode SDK):

```java
long lastSendNs = 0;
final long periodNs = 100_000_000L; // exemplu: 10 Hz
while (opModeIsActive()) {
    // 1. Actualizează localizarea și controlul o singură dată,
    //    conform contractului bibliotecii.
    // 2. Citește snapshot-ul actual.
    long now = System.nanoTime();
    if (now - lastSendNs >= periodNs) {
        lastSendNs = now;
        TelemetryPacket packet = new TelemetryPacket(false);
        FieldDrawing.background(packet.fieldOverlay());
        // 3. Adaugă pose, path, history și date numerice aici.
        FtcDashboard.getInstance().sendTelemetryPacket(packet);
    }
}
```

La prima iterație, inițializează timestamp-ul astfel încât primul packet să poată fi trimis imediat; exemplul poate fi îmbunătățit folosind un boolean sau o diferență explicită față de timpul inițial. Explică monotonitatea System.nanoTime() și diferențele, nu valoarea absolută. Documentează `setTelemetryTransmissionInterval` numai dacă semnătura și efectul sunt confirmate în versiunea aleasă. Analizează `MultipleTelemetry` și riscul de packet-uri suplimentare; centralizează field rendering într-un singur packet vizual per frame, fără a afirma că toate implementările suprascriu la fel. Verifică prin experiment.

Include ring buffer cu număr maxim de puncte și/sau eșantionare pe distanță, simplificare a poliliniilor, path cache, culori și opțiuni pentru activare/dezactivare straturi. Măsoară mediană, p95/p99 loop time, dimensiunea packet-urilor dacă disponibilă, memorie și comportament cu browserul conectat/deconectat. Laborator: compară 5, 10, 20 Hz și istorice de 50/200/1000 puncte; prezintă tabele goale pentru măsurători, nu rezultate fabricate. Camera streaming se testează separat și apoi combinat.

## Nod 11 — Troubleshooting: teren lipsă, imagine greșită, robot deplasat

**Titlu EN:** Field View Troubleshooting and Systematic Debugging

Creează un decision tree și un tabel simptom → ipoteză → test → rezolvare → dovadă. Acoperă: terenul vechi rămâne; fundal alb; imagine întinsă sau cu margini; HTTP 404; path greșit sau diferență de majuscule; asset neîmpachetat; build vechi; browser cache; `TelemetryPacket()` folosit în alt modul; incompatibilitate de versiune; packet-uri concurente; grilă dublă; overlay ascuns; robot cu offset de 72; oglindire; heading în grade trimis ca radiani; inch/mm; transformare dublă; pose înghețat; odometrie resetată; jitter, latență, scădere FPS; tag map veche; inconsistență între heading IMU și pose localizator.

Ordine de diagnosticare: (1) OpMode de test fără motoare; (2) verificare directă HTTP pentru imagine și build; (3) packet simplu fără alți producători; (4) grilă și coordonate sintetice; (5) transformare cu repere fizice; (6) localizator și timestamp; (7) follower/vision; (8) performanță și integrare completă. Explică ce verifică fiecare etapă, de ce și când este exclusă o ipoteză. Nu recomanda resetarea Control Hub, ștergerea datelor sau schimbarea firmware-ului ca prim pas. Nu confunda probleme de server/port, de assets și de localizare. Include DevTools Network, status HTTP, inspectarea consolei și logcat doar când sunt relevante. Nu prezenta cache clear ca soluție garantată.

Laborator: injectează câte o eroare izolată (path absent, ±72, grade/radiani, imagine rotită, packet default) și cere elevului să o identifice după testele observabile, nu prin ghicit.

## Nod 12 — Capstone: Field Visualization Engine și Seasonal Field Registry

**Titlu EN:** A Reusable Field Visualization Engine for Every FTC Season

Construiește un mini-proiect complet, cu fișiere Java descărcabile și documentație. Integrează componentele fără a lega lecția de un robot sau o echipă. Structură orientativă (adaptează la proiect):

```text
visualization/
  FieldDefinition.java
  FieldRegistry.java
  FrameTransform.java
  PoseSnapshot.java
  PoseAdapter.java
  FieldRenderer.java
  RobotRenderer.java
  PathRenderer.java
  PoseHistory.java
  VisualizationConfig.java
  DashboardPublisher.java
opmodes/
  CustomFieldTest.java
  FieldVisualizationTeleOp.java
  FieldVisualizationAuto.java
assets/images/
  practice-grid.png
  [imagini de sezon furnizate legal de utilizator]
```

FieldDefinition include id, sezon, imagePath, dimensiune nominală de randare, dimensiune fizică documentată dacă este disponibilă, orientare, versiune sursă și metadate de proveniență. Registry poate selecta terenuri DECODE/BIOBUZZ/Practice sau teren custom. Un teren fără imagine disponibilă trebuie să poată folosi o grilă simplă; nu presupune că browserul raportează erorile imaginii în Java fără un mecanism implementat și verificat. Explică diferența între fallback explicit configurat și detecție automată a erorii HTTP.

FrameTransform are transformări forward/inverse și teste. PoseAdapter izolează biblioteca. Renderer nu comandă motoare. Publisher gestionează o singură politică de publicare. Config poate utiliza `@Config` și câmpuri `public static` pentru valori suportate, cu explicații despre validare, schimbare atomică a configurației, persistență și faptul că schimbarea terenului în runtime nu trebuie să mute pose-ul de control. Pentru selector enum/string, verifică ce tipuri sunt suportate de Dashboard în versiunea exemplului; dacă nu sunt, folosește un index numeric validat sau o selecție la INIT. Nu permite resetarea pose-ului sau modificarea periculoasă a parametrilor de control dintr-o simplă opțiune de vizualizare.

Definiție de final: un OpMode de test poate alege terenul și arăta un robot simulat; un TeleOp integrează pose real fără a depinde de UI; Autonomous afișează calea și eroarea; imaginea și frame-ul pot fi schimbate independent; toate exemplele au surse, unități, teste și limitări. Verifică regulile de competiție aplicabile înainte de a recomanda folosirea Dashboard la meciuri oficiale; nu garanta permisiunea de conectare în timpul unui meci.

---

# 3. Componente interactive pentru Atlas

Implementează folosind sistemul de componente existent, nu un framework separat introdus doar pentru acest modul. Fiecare widget are o alternativă textuală, formule, instrucțiuni și funcționează pe desktop și mobil.

1. **Coordinate Frame Explorer:** drag al unui punct; arată pixel/page/field/Pedro simultan, selectare S, orientare și convenție. Include teste la centru și colțuri, heading slider 0–360°, avertisment pentru frame nealiniat.
2. **Robot Footprint Simulator:** x/y/heading, length/width, origin offset, contur și vector heading. Afișează matricea R și coordonatele colțurilor actualizate.
3. **Field Background Lab:** selectează o imagine locală sau o grilă proprie; crop/rotație/flip în preview dacă este fezabil; afișează configurarea necesară, fără să pretindă că widgetul schimbă direct terenul de pe Control Hub.
4. **Bézier Path Visualizer:** control points editabile, slider t, tangentă, heading comandat, robot simulat, punct de referință și erori. Explică diferența între eșantionare uniformă în t și în arc length.
5. **Telemetry Rate Lab:** rate de control și randare, istoric, estimare de număr de puncte, grafice bazate pe model explicit; nu eticheta simularea ca benchmark hardware.
6. **Vision Residual Explorer:** pose odometry vs vision, eroare, latență și incertitudine simulată; nu prezenta date generate ca măsurători reale.
7. **Debug Challenge:** scenarii interactive de imagine lipsă, axă inversată, offset greșit, unități incompatibile și packet-uri multiple; elevul alege teste și primește feedback.

Pentru toate: accesibilitate, contraste suficiente, legendă, navigare cu tastatura unde are sens, suport touch, dark/light conform Atlas, fără dependențe inutile. Nu genera imagini oficiale false; folosește diagrame geometrice originale pentru explicații și media autorizată pentru terenuri.

# 4. Format pedagogic obligatoriu

Fiecare nod trebuie să conțină: titlu RO/EN, prerechizite, obiective măsurabile, problema din viața reală, explicație intuitivă, model tehnic/matematic, implementare progresivă, cod comentat, rezultate așteptate, laborator pas cu pas, tabel de erori, quiz cu explicații ale răspunsurilor, recapitulare, surse și cross-links. Include termeni românești cu echivalentul englezesc la prima apariție, unități explicite și descrierea fiecărei variabile. Nu reduce traducerea EN la rezumat. Codul să rămână sincronizat între versiuni; nu crea două implementări divergente fără motiv.

Folosește cel puțin trei niveluri de dificultate: novice (desenează teren și robot fără hardware), intermediate (integrează un localizator), advanced (frame transforms, path/error overlay, performanță și vision). Fiecare laborator precizează hardware necesar sau alternativă simulată, precondiții, pași, verificări și situații de oprire. Pentru teste cu robot real, zonă liberă, viteză redusă, posibilitate de STOP, fără persoane în traiectorie.

# 5. Teste și criterii de acceptare

- Inspectarea proiectului și raportul de overlap cu noduri existente sunt făcute înainte de implementare.
- Toate slug-urile sunt unice, nodurile sunt accesibile din navigație/căutare și au prerechizite/linkuri valide.
- Sursele și fișierele media sunt verificate; licențele și proveniența sunt documentate; nicio imagine de sezon neverificată nu este publicată ca oficială.
- Exemplele declarate compilabile se compilează într-un proiect FTC cu versiunile declarate; exemplele conceptuale sunt marcate pseudocod/fragment. Dacă agentul nu are SDK/build toolchain, raportează exact limitarea, nu marca testul ca trecut.
- Imaginea custom este cerută prin ruta corectă și testul confirmă că terenul implicit nu apare în packet-ul custom; dacă nu există acces la Control Hub, lasă validarea hardware explicit neexecutată.
- Transformările sunt verificate numeric pentru centru, patru colțuri, punct asimetric, +x/+y, heading cardinal, round-trip și unități. Testează și cadre cu rotație/reflexie și evită aplicarea conversiei de două ori.
- Robot renderer și path renderer folosesc aceeași transformare. Conturul se rotește în jurul originii definite și păstrează dimensiunile.
- Localizarea și controlul nu depind de existența browserului; trimiterea telemetriei este non-blocantă la nivel de scheduling (nu presupune cost zero al API-ului), istoricul este limitat.
- Nicio afirmație despre FPS, precizie, latență sau rate de control nu este prezentată ca rezultat măsurat fără date reale și metodologie.
- Verifică lipsa erorilor JS, responsive layout, dark/light, diacritice, LaTeX, linkuri, widgeturi, quiz/progres, și paritatea RO/EN.
- Rulează build/lint/test ale proiectului și inspectează diff-ul. Nu declara succes pentru teste nerulate. Păstrează modificările izolate și nu altera configurații sau secrete fără necesitate.

# 6. Workflow de implementare și raport final al agentului

Lucrează pe loturi A, B, C. Pentru fiecare: inventar al conținutului relevant, plan și surse, redactare RO, revizie tehnică, traducere EN, integrare în Atlas, verificări. Dacă Atlas are deja lecții de bază despre Dashboard, actualizează-le și leagă modulele noi în loc să dublezi conținutul. În cazul în care componenta interactivă nu este fezabilă cu arhitectura existentă, livrează o alternativă statică documentată și precizează blocajul.

La finalul fiecărui lot, raportează noduri create/modificate, slug-uri, fișiere, număr de cuvinte pe limbă, surse, exemple/laboratoare/widgeturi, teste efectuate și rezultate, teste neefectuate, limitări, riscuri și pașii următori. Nu inventa commit-uri, rezultate de compilare, teste hardware sau statistici. Raportează diferențele dintre propunere și implementarea efectivă.

Obiectivul final: utilizatorul Atlas să poată porni de la un FTC Dashboard cu teren vechi, să adauge legal și corect un teren nou, să înțeleagă matematic unde și cum se desenează robotul, să integreze localizarea și path following și să diagnosticheze sistematic problemele folosind telemetrie și dovezi, nu încercări aleatorii.


## Checkpoint de implementare — 18 decembrie 2026
Cererea explicită de desenare în Field View, schimbare de fundal și surse pentru sezoane este livrată RO ca extensie **FV-DRAW-01** în nodul existent **999484 FTC Dashboard**. Vezi [inventarul livrării](../field-view/README.md). Sunt incluse drawer pentru robot, exemplu sintetic cu selector numeric, transformări introductive, laborator/depanare și catalogul de surse pentru 22 sezoane (7 rastere identificate). BIOBUZZ trimite la CAD oficial, cu pregătirea imaginii declarată în așteptare.

Acest checkpoint suprascrie doar ordinea de priorități: cererea utilizatorului a devansat separarea inițială în 12 noduri. Nu reprezintă realizarea tuturor cerințelor de mai sus, a celor 12 teme sau a widgeturilor. Rămân EN, compilarea FTC și proba pe dispozitiv, verificarea geometriei imaginilor și modulele complete de integrare/localizare/path/vision/performance.


## Clarificare resurse — 18 decembrie 2026
Pentru livrarea curentă, prioritatea este catalogul de imagini efective PNG/JPG cu link direct. Referința anterioară la pregătirea BIOBUZZ din CAD este înlocuită de [imaginea top-down DCS Robotics](https://dcsrobotics.club/images/biobuzz_field_topdown.jpg) și varianta cu axe. Sunt 8 sezoane cu imagini legate direct; originalul BIOBUZZ are margini exterioare și trebuie decupat la pătratul terenului. Cele 22 pagini de sezon nu sunt 22 imagini disponibile. Cerințele avansate rămân planificate separat.

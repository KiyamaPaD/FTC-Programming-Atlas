# CSE-01 — De la gamepad la motor

**Mostră editorială RO.** Propunere pentru extinderea lecției globale 999586. Nu este încă integrată în site și nu reprezintă un laborator validat pe hardware.

## Ce vrem să înțelegem

Când robotul nu răspunde, întrebarea utilă este: până unde a ajuns intenția operatorului? O apăsare de buton, o comandă calculată, un mesaj transmis și un motor alimentat sunt etape diferite. Verificarea uneia nu le demonstrează pe toate.

La finalul lecției complete, elevul trebuie să urmărească informația până la actuator și măsurătorile înapoi spre program. Trebuie să distingă aplicația de dispozitiv și energia de comandă.

## 1. Cutia și aplicația nu sunt același lucru

Robot Controller, prescurtat RC, numește rolul de calcul de pe robot și aplicația care execută programele FTC. Control Hub este dispozitivul care integrează acest rol. Driver Station, prescurtat DS, este aplicația operatorilor, rulată uzual pe Driver Hub. Gamepadurile furnizează intrări pe partea operatorilor.

[Sursa: FIRST — Control System Introduction](https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/control_system_intro/The-FTC-Control-System.html).

Într-o fișă de diagnostic, „Hub-ul nu merge” este insuficient. Scrie dispozitivul, aplicația, versiunea și observația: Android nu pornește, aplicația nu rămâne deschisă, legătura DS lipsește sau un singur actuator nu răspunde. Aceste observații conduc spre teste diferite.

## 2. Informație și energie

Modelul conceptual are două trasee. Intenția merge de la gamepad la DS, apoi la RC și logica robotului, către interfața hardware și actuator. Energia vine din baterie prin distribuția electrică.

Acesta este un model didactic, nu o schemă completă de cablare. O comandă numerică poate fi corectă chiar dacă energia disponibilă sau conexiunea motorului nu permit mișcarea. Invers, alimentarea prezentă nu demonstrează că programul a cerut mișcare.

Exercițiu: desenează două culori pe schema unui robot de antrenament. Una urmărește informația, cealaltă energia. Arată unde cele două sunt necesare simultan.

## 3. Android și firmware

REV descrie în Control Hub o placă Android și o componentă de tip Expansion Hub care face legătura cu motoarele, servourile și senzorii. Firmware-ul acestei componente este distinct de Android OS.

[Sursa: REV — Updating Firmware](https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-firmware).

Consecința pentru diagnostic este importantă: un Android funcțional nu demonstrează singur că toate dispozitivele robotului funcționează. O telemetrie vizibilă nu demonstrează că motorul dorit este configurat corect. Acestea sunt deducții din separarea responsabilităților, nu interpretări universale ale LED-urilor.

Codurile LED vor avea propria lecție, cu dispozitiv, pattern și sursă. Nu atribuim unei culori o cauză sigură fără context.

## 4. Traseul conceptual al motor.setPower(0.5)

1. Execuția trebuie să ajungă la instrucțiune într-un OpMode.
2. Variabila motor trebuie să reprezinte dispozitivul intenționat: nume, tip și port.
3. API-ul primește cererea numerică în contextul modului și direcției configurate.
4. Stratul de control o transmite interfeței hardware corespunzătoare.
5. Electronica aplică ieșirea în regimul cerut, folosind energia alimentării.
6. Motorul și mecanismul răspund potrivit sarcinii, frecării și inerției.
7. Encoderul poate furniza o observație asupra arborelui măsurat.

Acesta nu este un traseu exact al tuturor claselor și pachetelor unei versiuni SDK. Analiza implementării necesită sursa versiunii folosite.

Valoarea 0,5 nu garantează jumătate din viteza maximă măsurată pe teren și nici jumătate din cuplul maxim. Dacă o prindere patinează, rotația motorului nu identifică singură poziția ieșirii mecanice.

## 5. Două comenzi din același program

Exemplu ipotetic: o ramură setează motorul la 0,5, iar alta îl setează ulterior la zero. Citirea primei linii poate sugera greșit un defect de comunicație.

Identifică toate locurile care scriu aceeași ieșire. Un singur proprietar al comenzii pentru fiecare subsistem simplifică verificarea. Celelalte componente îi cer o stare sau o țintă, iar acesta decide ieșirea finală.

În jurnal, „buton apăsat” verifică intrarea. „Comanda finală calculată este 0,5” verifică altă etapă. Nu le confunda când alegi următorul test.

## 6. Unități și ipoteze

| Observație | Ce descrie | Ce nu dovedește singură |
|---|---|---|
| Putere comandată | Cererea către API | Viteza fizică |
| Ticuri de encoder | Numărătoarea arborelui citit | Poziția după o prindere care patinează |
| Tensiunea bateriei | Alimentarea observată într-un moment | Starea fiecărui contact |
| Telemetrie | Informația selectată de program | Etapele pe care programul nu le raportează |

Exemplu ipotetic: 560 ticuri pe rotație și 1.120 ticuri într-o secundă înseamnă două rotații pe secundă, adică 120 rpm. Cu o reducere externă ideală 3:1, ieșirea ar avea 40 rpm. Ipotezele includ convenția corectă a encoderului, raportul corect și absența pierderii de mișcare.

## 7. Porturile au funcții documentate

REV distinge USB-A 2.0 de USB-A 3.0 și descrie USB-C pentru conectarea la calculator. Nu numim ambele porturi USB-A „USB 2.0” fiindcă am conectat două periferice.

[Sursa: REV — Control Hub Specifications](https://docs.revrobotics.com/duo-control/control-system-overview/control-hub-basics).

Lecția dedicată va inventaria funcțiile și restricțiile pe model. Potrivirea mecanică a unei mufe nu demonstrează compatibilitatea electrică, suportul software sau eligibilitatea în competiție.

## 8. Laborator propus: traseul fără mișcare

Inputuri: schema robotului, configurația hardware și codul unui subsistem. Se începe pe documente, fără activarea robotului.

Alege un motor și marchează intrarea operatorului, condiția logică, comanda finală, numele din configurație, portul și ieșirea mecanică. Identifică toate scrierile comenzii. Compară apoi documentele cu etichetele fizice numai în starea de intervenție aprobată de atelier.

Nu schimba cabluri sub alimentare și nu deconecta dispozitive la întâmplare. Orice intervenție fizică necesită procedura atelierului și verificarea ansamblului înaintea realimentării.

Rezultatul așteptat este o hartă cu informația și energia separate. Rezultatul observat rămâne necompletat până la executarea probei. Verificarea de predare cere ca un coleg să găsească aceleași componente din hartă, fără explicația autorului.

## Evaluare

Explică de ce un ecran Android funcțional nu dovedește funcționarea motorului. Arată cum două scrieri ale aceleiași ieșiri pot ascunde intenția programatorului. Transformă 1.120 ticuri pe secundă în rpm și numește arborele. Propune o observație care separă o mapare greșită de o transmisie care pierde mișcare.

## Completări necesare înaintea publicării

Integrare cu textul existent 999586, dezvoltare la standardul editorial final, glosar, protocol complet de revenire și evaluare, diagramă de arhitectură și media autentică. Fotografiile și rezultatele fizice sunt MEDIA REQUIRED și HARDWARE TEST REQUIRED. EN urmează după validarea RO.

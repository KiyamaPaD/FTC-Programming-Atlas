# Configurație de referință FTC — fișă de lucru

Șablon generic CSE-15. Completează numai valori verificate; folosește „necunoscut”, „neacoperit” sau „neexecutat” unde este cazul. Nu include parole, tokenuri, chei de semnare ori loguri private în copia publică.

## Identitate și scop

- ID baseline:
- Data, ora și fusul:
- Produs/model și identificator intern:
- Operator/revizor:
- Scopul probei:
- Funcții verificate:
- Funcții neverificate:
- Modificări față de baseline anterior:

## Sursă și build

- Mediu: Android Studio / Blocks / OnBot Java:
- Repository și commit complet:
- Tag și commitul rezolvat:
- Stare de lucru (modificat/neurmărit/curat; fișiere ignorate relevante):
- Release FTC SDK:
- Build tools/JDK/Gradle wrapper și fișierele care le definesc:
- Biblioteci cu versiuni rezolvate:
- Identificator build raportat de aplicație:
- APK păstrat, proveniență și SHA-256:
- Metoda de construire:
- Metoda și ținta instalării confirmate:

## Matrice de versiuni

| Componentă | Produs/modul | Versiune | Sursa valorii | Data verificării |
| --- | --- | --- | --- | --- |
| Control Hub OS | | necunoscut | | |
| Driver Hub OS | | necunoscut | | |
| Firmware Hub | fiecare modul separat | necunoscut | | |
| Robot Controller | | necunoscut | | |
| Driver Station | | necunoscut | | |
| FTC SDK | | necunoscut | | |
| RHC1/RHC2 | generație + build + canal | necunoscut | | |
| Dashboard | | necunoscut | | |
| Panels | dacă există; varianta exactă | necunoscut | | |
| Alte biblioteci | | necunoscut | | |

## Fișiere și acoperirea copiei

| Categorie | Fișier/arhivă | Metodă export | Integritate verificată | Restaurare suportată | Limitări |
| --- | --- | --- | --- | --- | --- |
| Configurație hardware activă | | | neexecutat | | |
| Proiect Android Studio | | Git + alte resurse necesare | neexecutat | | |
| Blocks / OnBot Java | dacă există | | neexecutat | | |
| APK propriu | | | neexecutat | | |
| Loguri RC/DS | | | neexecutat | nu se restaurează ca stare de control | |
| Calibrări / modele / assets | | | neexecutat | | |
| Profiluri periferice | model + versiune | | neexecutat | | |

- Arhiva se deschide și verificarea CRC:
- Lista fișierelor așteptate/prezente/lipsă:
- SHA-256 al arhivei și locul manifestului:
- Copia independentă și verificarea citirii:
- Categorii neacoperite:
- Date sensibile păstrate separat:
- Disponibilitate offline verificată pe stația de service:

## Configurația robotului

- Fișier hardware activ:
- Mapare modul / port / nume:
- Topologie și revizie hardware:
- Calibrări și unități:
- Setări de rețea necesare revenirii (fără parolă):
- Locația privată a instrucțiunilor de acces:
- Setări runtime care trebuie exportate explicit:

## Plan de revenire

- Evenimentul care justifică revenirea:
- Starea curentă salvată înainte de restore:
- Componente de restaurat:
- Procedura oficială pentru produs și versiune:
- Ce date se pot suprascrie:
- Condiții de compatibilitate:
- Ordinea pașilor:
- Alimentare și pregătire mecanică:
- Condiție de oprire / escaladare:
- Funcții verificate după revenire:

## Dovezi și acceptare

| Probă | Condiții | Așteptat | Observat | Dovadă | Statut |
| --- | --- | --- | --- | --- | --- |
| Citire versiuni | | | | | neexecutat |
| Configurație activă | | | | | neexecutat |
| Comunicație RC/DS | | | | | neexecutat |
| Funcție planificată | | | | | neexecutat |
| Restaurare pe țintă adecvată | | | | | neexecutat |

- Integritate a copiei: neverificată / verificată:
- Restaurare: neexecutată / executată, condiții:
- Validare funcțională: neexecutată / parțială / acoperirea exactă:
- Probleme rămase:
- Decizia privind utilizarea, cu limite:

Un tag sau un hash nu certifică funcționarea. O arhivă validă nu dovedește compatibilitatea restaurării. Păstrează fiecare nivel de dovadă separat.

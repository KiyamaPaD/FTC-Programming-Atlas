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

## Etape 0–8

| Etapă | Status |
| --- | --- |
| E0 · Baseline și tracker | DONE |
| E1 · Corecții urgente și contracte | IN_PROGRESS |
| E2 · Matematică și fizică | TODO |
| E3 · Control, filtre, shooter | TODO |
| E4 · Autonomie și geometrie | TODO |
| E5 · Estimare, vision și control avansat | TODO |
| E6 · Restul inventarului și deduplicare | TODO |
| E7 · Hartă, categorii și Roadmap | TODO |
| E8 · Gate final | TODO |

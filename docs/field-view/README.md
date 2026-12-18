# FTC Dashboard — desenare și fundaluri de sezon

Extensia RO **FV-DRAW-01** este publicată în [lecția existentă FTC Dashboard](https://ftcprogrammingatlas.com/node/999484), fără nod duplicat. Verificare surse: 18 decembrie 2026.

- [Ghidul RO publicat](drawing-backgrounds-ro.html): cadre, primitive, robot, polilinie, țintă, assets, înlocuirea DECODE, laborator și depanare.
- [FieldDrawing.java](FieldDrawing.java): renderer fără hardware, inches/radiani, origine în centrul conturului.
- [AtlasFieldDrawing.java](AtlasFieldDrawing.java): OpMode sintetic cu selecție numerică de fundal în @Config; grilă implicită și index custom pentru orice sezon.
- [Catalog RO](season-sources-ro.md) / [metadate JSON](season-sources.json): 22 sezoane din 2005–2006 până în 2026–2027; 8 imagini top-down cu link direct în sursele DCS Robotics/Dashboard/MeepMeep, fără redistribuirea imaginilor.
- BIOBUZZ: JPG top-down efectiv la DCS Robotics, plus varianta cu axe. Originalul 1564×862 include zone exterioare și trebuie decupat la pătratul terenului; nu este prezentat drept asset calibrat.

## Validare

API-urile folosite au fost inspectate în Canvas.java și TelemetryPacket.java din Dashboard **v0.6.0**. Imaginile principale au fost descărcate pentru verificare HTTP, tip, decodare și rezoluție; BIOBUZZ a fost inspectat vizual. Nu sunt redistribuite, reorientate sau certificate geometric.

Au trecut: 156 teste ale site-ului, release checks v158, mobile web build; structură HTML echilibrată; catalog cu sezoane unice; verificări numerice ale transformărilor și ale conturului la heading-uri cardinale. Migrarea a fost probată într-o tranzacție cu rollback și citire anon, apoi aplicată; conținutul anterior este verificat prin hash după eliminarea extensiei.

**Neexecutate:** compilare Java/Android FTC (javac indisponibil), probă Control Hub/browser, validare fizică a imaginilor, integrare cu localizator. EN anterior este păstrat cu notificare de extensie RO netradusă.

Această livrare acoperă cererea de desenare, fundal și catalog. Nu marchează drept finalizat întregul [plan Field View](../plans/field-view-after-cse.md) cu 12 teme, integrare Pedro/Road Runner/vision și widgeturi.


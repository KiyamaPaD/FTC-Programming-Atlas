# CAD și mecanică — inventar de intrare, 19 decembrie 2026

Etapa începe după publicarea extensiilor tehnice EN, conform ordinii cerute de utilizator. Au fost inspectate titlurile, structura și resursele celor **19 lecții existente**, apoi în detaliu traseele CAD/ansambluri/fabricație din 999712, 999714 și 999710. Acesta este un inventar de acoperire și resurse, nu validare fizică sau testarea tuturor interfețelor CAD.

## Ce acoperim deja

| Grup | Noduri existente | Acoperire observată |
| --- | --- | --- |
| Atelier și măsurare | 999707–999709 | scule, măsurare, toleranțe, șuruburi și îmbinări |
| Fabricație și materiale | 999710, 999716, 999728 | FDM/slicer, procese, desen, BOM și revizii |
| Ecosisteme și CAD | 999711, 999712, 999714 | goBILDA/REV și alte sisteme; Fusion, SOLIDWORKS, Onshape, Blender și FreeCAD; piese și ansambluri |
| Transmisii | 999713, 999729, 999730 | axe/rulmenți, roți dințate, curele/lanț, PTO și glisiere |
| Mecanisme | 999715, 999731, 999732, 999734 | șasiu, braț, lift, intake, clești/sortare, flywheel/hood/turelă |
| Integrare | 999726, 999727, 999733 | bride/adezivi/cărucior, cabluri, teren și toleranțe de autonomie |

Lecția CAD include deja trasee distincte pentru Fusion, SOLIDWORKS, Onshape, Blender și FreeCAD. Lecția de fabricație include deja slicer, orientare, imprimante deschise/închise, materiale și comparații de proces. Aceste teme nu sunt goluri care cer noi noduri introductive.

## Goluri de livrabile confirmate

1. **Ilustrații integrate în cinci lecții.** Inventarul `atlas_node_media` are 48 de resurse pentru cele 19 noduri, dar zero resurse atașate la 999726, 999727, 999728, 999732 și 999733. Sunt prioritare imagini pentru rutare/consumabile, sertizare, materiale, cadru în H și reperele terenului. Referințele externe ale lecțiilor rămân utile; zero atașamente media nu înseamnă zero documentație.
2. **Pachet CAD propriu de referință.** Cele 19 noduri au zero atașamente în `atlas_node_files`. Repository-ul oferă un SVG de suport și trei CSV-uri de măsurători/BOM/probe, dar nu conține fișiere native `.f3d/.sldprt/.sldasm`, STEP/STL/3MF sau DXF. Există trimiteri la tutoriale ale furnizorilor, inclusiv fișiere SOLIDWORKS; constatarea privește pachetul propriu Atlas, nu disponibilitatea tuturor resurselor externe.

## Ordinea următoare

- Mai întâi completează cele cinci lecții cu media relevantă, din surse primare sau diagrame originale exacte, păstrând proveniența și drepturile.
- Apoi pregătește un exemplu CAD de referință cu cote, sursă editabilă și exporturi verificate. Publică numai formatele pe care le poți genera și valida; nu prezenta un STEP drept proiect Fusion nativ și nu pretinde o imprimare/testare care nu s-a executat.
- Verifică randarea și accesul la resurse pe desktop/mobil. Extinde textul numai dacă un gol real persistă după completarea resurselor.

**Decizie:** rămânem la CAD/mecanică pentru aceste completări țintite. PR/FR urmează după închiderea lor. Inventarul nu justifică încă o serie amplă de noduri teoretice.

## Închidere după completări

Cele două goluri sunt rezolvate în [raportul de livrare](2026-12-19-cad-reference/README.md): cinci diagrame originale în RO/EN și pachetul CAD de referință cu surse FreeCAD și exporturi verificate. Descărcările sunt legături publice din documentație; tabelul de atașamente Storage nu a fost populat cu căi fictive. Inventarul de mai sus descrie starea de intrare. PR/FR este etapa următoare.

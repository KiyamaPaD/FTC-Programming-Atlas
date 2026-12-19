# FTC Atlas CAD Reference v1 - Revizia A

Geometrie educațională originală, CC0-1.0. Toate dimensiunile sunt în milimetri.

## Fișiere și cote

- `plate-60x28.FCStd`: sursă editabilă FreeCAD 1.0. Spreadsheet Parameters, contur dreptunghiular complet constrâns, Pad, schiță de găuri complet constrânsă și Pocket traversant. Length=60, Width=28, Thickness=4, Pitch=32, Hole=4,5 mm.
- `spacer-8x8.FCStd`: sursă FreeCAD cu cercuri concentrice constrânse și Pad. Diametru exterior 8, alezaj 4,5, înălțime 8 mm.
- Exporturi STEP solid și STL mesh pentru fiecare piesă.
- `static-layout.FCStd` și `.step`: patru solide poziționate: două plăci și două distanțiere. Placa inferioară ocupă z=0..4, distanțierele z=4..12, placa superioară z=12..16. Fără mate-uri de mișcare sau șuruburi; este o referință statică.
- `plate-profile-mm.dxf`: contur R12 cu patru entități LINE și două CIRCLE. Coordonate în mm. Unele importatoare R12 cer unitatea: alege mm și măsoară muchia de 60 mm.
- `nominal-drawing.pdf`, `.svg`, `.png`: desen nominal bilingv; nu măsura scara hârtiei sau ecranului. Materialul, procesul și toleranțele sunt nespecificate. Nu este desen eliberat pentru producție.
- `bom.csv`: două repere originale, câte două bucăți. Fără SKU de furnizor sau alegere implicită de șuruburi.
- `validation.json`: generare FreeCAD, redeschidere STEP și regenerare parametrică.
- `interop-validation.json`: import separat CadQuery/OCP, volume analitice, muchii/orientare/volum STL și geometrie DXF verificată cu ezdxf.
- `build_reference.py` și `verify_exports.py`: surse pentru regenerare și verificarea exporturilor. Sunt scripturi opționale; modelele se deschid fără executarea lor.

## Deschidere și modificare

Deschide placa FCStd în FreeCAD, apoi Parameters. Modifică B4 (Pitch) din 32 mm în 48 mm și recalculează documentul. Centrele găurilor trec din (14,14)/(46,14) în (6,14)/(54,14), fără schimbarea plăcii. Revino la 32 mm pentru Revizia A. Celelalte cote sunt în B1/B2/B3/B5; combinațiile invalide pot produce erori sau ieșirea găurilor prin muchie. Exporturile și ansamblul static sunt instantanee și nu se actualizează doar fiindcă ai modificat sursa. Regenerează și revizuiește împreună desenul și BOM-ul.

Lecția conține separat și introducerea cu placa 80 x 40 x 3 mm. Pachetul implementează referința ulterioară de 60 x 28 x 4 mm, cu originea în colțul stânga-jos. Coordonatele găurilor sunt echivalente cu x=-16/+16, y=0 într-o schiță centrată. Nu declară compatibilitate cu tiparul unui furnizor.

Importă STEP în Fusion, SOLIDWORKS sau Onshape pentru geometria solidă. Arborele FreeCAD, spreadsheet-ul și mate-urile nu se transferă prin STEP. Pachetul nu include F3D, SLDPRT sau SLDASM native. La STL în slicer alege milimetrii și confirmă 60 x 28 x 4 mm pentru placă. Mesh-ul închis nu validează profilul de imprimare.

## Regenerare

Din repository: `freecadcmd scripts/cad/build_reference.py`. Din pachetul dezarhivat: `freecadcmd build_reference.py`. A fost folosit FreeCAD 1.0 în linie de comandă; căile modulelor din script sunt cele Debian și se adaptează pe alte sisteme. Scriptul scrie în directorul pachetului: păstrează o copie a sursei modificate înainte de regenerare. Pentru verificatorul separat folosește Python 3 cu CadQuery și ezdxf, apoi `python verify_exports.py`. Versiunile exacte folosite sunt în raport.

## Limitele verificării

Schițele ambelor piese sunt complet constrânse. Revizia distanței 32 -> 48 mm a regenerat corect și a fost restaurată. Fiecare STEP de piesă este un solid valid; ansamblul are patru solide valide, fără intersecții cu volum pozitiv între perechi. Muchiile STL se închid, iar orientarea produce volum pozitiv. Cotele nominale CAD/mesh/desen corespund. Nu au fost executate calcul de sarcină, aprobare de material, imprimare, prelucrare, probă fizică de montaj sau simulare de mișcare. Materialul, toleranțele, prinderea și procesul se aleg pentru aplicația reală.

Resurse originale reutilizabile/modificabile sub https://creativecommons.org/publicdomain/zero/1.0/ . Documentație FreeCAD: https://www.freecad.org/features/ .

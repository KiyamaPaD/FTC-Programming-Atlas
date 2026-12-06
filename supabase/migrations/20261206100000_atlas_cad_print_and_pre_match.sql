-- Add CAD file workflows, first-print instructions, and competition checklists.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table cad_pre_match_edits (
  key text primary key, title text unique, public_md5 text, team_md5 text, public_body text, team_body text
) on commit drop;

insert into cad_pre_match_edits values
  ('cad', 'CAD parametric — schiță, cote și prima piesă', '0acd884799eeaddafab28477554fc27b', '75e9b5b1a33b6b6bf34f037ad7e70aa1', '<h3>Fișiere Fusion, Blender și SOLIDWORKS. Ce trimiți mai departe</h3>
<table><thead><tr><th>Fișier</th><th>Ce păstrează</th><th>Când îl trimiți</th></tr></thead><tbody>
<tr><td>Fusion <code>.f3d</code>, <code>.f3z</code></td><td>Format nativ. F3D este pentru un design fără dependențe externe arhivate. F3Z este arhiva distribuită pentru un design cu referințe externe. Istoricul de modelare rămâne disponibil conform designului salvat.</td><td>Colegului care va modifica modelul în Fusion. Pentru ansambluri deschide copia exportată și verifică componentele legate.</td></tr>
<tr><td>SOLIDWORKS <code>.sldprt</code>, <code>.sldasm</code>, <code>.slddrw</code></td><td>Piesă, ansamblu, respectiv desen. Ansamblul și desenul se pot referi la alte fișiere. <strong>Pack and Go</strong> colectează documentele și referințele relevante.</td><td>Colegului care lucrează nativ. Trimite pachetul complet și confirmă că îl poate deschide cu versiunea lui.</td></tr>
<tr><td>Blender <code>.blend</code></td><td>Scenă nativă cu obiecte, mesh, modificatori, materiale și alte date. Resursele externe și bibliotecile trebuie partajate după caz.</td><td>Colegului care modifică mesh-ul, randarea sau scena. Pentru slicer exportă piesa selectată.</td></tr>
<tr><td><code>.step</code> / <code>.stp</code></td><td>Format de schimb CAD pentru suprafețe și solide. Păstrează geometria inginerească, atât cât o transferă exportatorul și importatorul.</td><td>Fusion ↔ SOLIDWORKS, furnizor, integrare de ansamblu. Arborele nativ de operații, parametrii și mate-urile nu se transferă ca atare.</td></tr>
<tr><td><code>.stl</code></td><td>Mesh triunghiular fără o unitate de lungime declarată în format.</td><td>Slicer și schimb de mesh cu Blender. Confirmă scala în mm măsurând o cotă cunoscută.</td></tr>
<tr><td><code>.3mf</code></td><td>Format pentru fabricație aditivă, cu unități. Exportul CAD poate conține modelul; proiectul 3MF salvat de slicer poate include și orientarea, plăcile și setările aplicației.</td><td>Transfer către slicer unde există suport sau predarea unui proiect de print. Verifică profilurile după import în alt slicer.</td></tr>
<tr><td><code>.obj</code>, <code>.fbx</code>, <code>.glb</code></td><td>Mesh și alte date de scenă, în funcție de format.</td><td>Mai ales vizualizare, portofoliu și randare. Dacă piesa merge la print, verifică ce formate acceptă slicerul și măsoară geometria exportată.</td></tr>
<tr><td><code>.dxf</code>, <code>.pdf</code></td><td>Contur 2D pentru procese care cer DXF, respectiv desen cotat pentru oameni.</td><td>Debitare și verificarea piesei. Confirmă unitățile, scara 1:1, contururile închise și convențiile atelierului înainte de debitare.</td></tr>
<tr><td><code>.gcode</code> și fișiere de execuție ale imprimantei</td><td>Instrucțiuni sau pachet de lucru produs după slicing pentru o configurație de imprimantă.</td><td>Imprimantei selectate după verificarea compatibilității. Pentru o imprimantă diferită refaci slicing-ul cu profilul ei.</td></tr>
</tbody></table>
<h3>Conversii pas cu pas</h3>
<ol>
<li><strong>Fusion → SOLIDWORKS sau furnizor.</strong> Salvează revizia nativă. Din <strong>File → Export</strong>, alege <strong>STEP</strong> dacă este disponibil pentru design. În SOLIDWORKS deschide fișierul STEP și verifică importul ca solid/ansamblu, după caz. Pentru drumul invers, în SOLIDWORKS folosești <strong>Save As → STEP</strong>, apoi imporți în Fusion. Compară aceeași cotă, numărul de componente și poziția reperului.</li>
<li><strong>Fusion → imprimantă.</strong> Click dreapta pe corpul sau componenta dorită în Browser, apoi <strong>Save as Mesh</strong>. Alege <strong>3MF</strong> sau <strong>STL</strong>, unități mm unde dialogul permite și o finețe care păstrează găurile și razele. Inspectează exportul în slicer.</li>
<li><strong>SOLIDWORKS → imprimantă.</strong> Deschide piesa sau ansamblul, apoi <strong>File → Save As</strong> și alege <strong>3MF</strong> sau <strong>STL</strong>. În <strong>Options</strong> verifică unitățile, calitatea mesh-ului și ce componente intră. Pentru piese care se printează separat, exportă fiecare piesă și verifică pe platou.</li>
<li><strong>Blender → imprimantă.</strong> Păstrează fișierul <code>.blend</code>. Verifică dimensiunile, scara, suprafețele deschise și normalele. Selectează doar obiectul, apoi <strong>File → Export → STL</strong> și activează exportul selecției în interfața instalată. Dacă geometria depinde de modificatori, verifică rezultatul evaluat în fișierul exportat. Măsoară în slicer o latură cunoscută; apoi corectează unitățile la sursă dacă a ieșit greșit.</li>
<li><strong>CAD → Blender → CAD.</strong> Pentru randare, exportă din CAD un mesh suportat de Blender și păstrează STEP-ul sau fișierul nativ separat. Blender standard lucrează cu mesh și nu oferă în nucleu o conversie nativă STEP ca într-un CAD parametric. Dacă ai doar un STL sau <code>.blend</code> și îți trebuie un solid editabil, folosește mesh-ul ca referință, remodelează caracteristicile și verifică dimensiunile. Conversia unui mesh în corp fațetat nu recuperează schițele sau istoricul.</li>
</ol>
<p><strong>Probă rapidă din Atlas.</strong> Exportă suportul de 60 × 28 × 4 mm și deschide-l în aplicația de destinație. Confirmă 60 mm pe latura lungă, 32 mm între centrele găurilor și 4 mm grosime. Dacă vezi 0,06 sau 60.000 mm, verifică unitățile înainte să scalezi. Pentru predare păstrează fișierul nativ, exportul de lucru și revizia comună în nume.</p>
<h4>Documentație</h4>
<ul>
<li><a href="https://help.autodesk.com/view/fusion360/ENU/?caas=caas%2Fsfdcarticles%2Fsfdcarticles%2FExport-format-options-for-Fusion-360.html">Autodesk · formate de export Fusion</a></li>
<li><a href="https://www.autodesk.com/support/technical/article/caas/sfdcarticles/sfdcarticles/How-to-export-an-STL-file-from-Fusion-360.html">Autodesk · export STL/3MF</a></li>
<li><a href="https://help.solidworks.com/2025/english/solidworks/sldworks/t_exporting_3D_print_files.htm">SOLIDWORKS · export pentru print 3D</a></li>
<li><a href="https://docs.blender.org/manual/en/latest/files/import_export/index.html">Blender · formate import/export</a></li>
</ul>
<p><a href="{{print}}">Continuă cu pașii de print și verificarea primei piese.</a></p>', '<h3>Fișiere Fusion, Blender și SOLIDWORKS. Ce trimiți mai departe</h3>
<table><thead><tr><th>Fișier</th><th>Ce păstrează</th><th>Când îl trimiți</th></tr></thead><tbody>
<tr><td>Fusion <code>.f3d</code>, <code>.f3z</code></td><td>Format nativ. F3D este pentru un design fără dependențe externe arhivate. F3Z este arhiva distribuită pentru un design cu referințe externe. Istoricul de modelare rămâne disponibil conform designului salvat.</td><td>Colegului care va modifica modelul în Fusion. Pentru ansambluri deschide copia exportată și verifică componentele legate.</td></tr>
<tr><td>SOLIDWORKS <code>.sldprt</code>, <code>.sldasm</code>, <code>.slddrw</code></td><td>Piesă, ansamblu, respectiv desen. Ansamblul și desenul se pot referi la alte fișiere. <strong>Pack and Go</strong> colectează documentele și referințele relevante.</td><td>Colegului care lucrează nativ. Trimite pachetul complet și confirmă că îl poate deschide cu versiunea lui.</td></tr>
<tr><td>Blender <code>.blend</code></td><td>Scenă nativă cu obiecte, mesh, modificatori, materiale și alte date. Resursele externe și bibliotecile trebuie partajate după caz.</td><td>Colegului care modifică mesh-ul, randarea sau scena. Pentru slicer exportă piesa selectată.</td></tr>
<tr><td><code>.step</code> / <code>.stp</code></td><td>Format de schimb CAD pentru suprafețe și solide. Păstrează geometria inginerească, atât cât o transferă exportatorul și importatorul.</td><td>Fusion ↔ SOLIDWORKS, furnizor, integrare de ansamblu. Arborele nativ de operații, parametrii și mate-urile nu se transferă ca atare.</td></tr>
<tr><td><code>.stl</code></td><td>Mesh triunghiular fără o unitate de lungime declarată în format.</td><td>Slicer și schimb de mesh cu Blender. Confirmă scala în mm măsurând o cotă cunoscută.</td></tr>
<tr><td><code>.3mf</code></td><td>Format pentru fabricație aditivă, cu unități. Exportul CAD poate conține modelul; proiectul 3MF salvat de slicer poate include și orientarea, plăcile și setările aplicației.</td><td>Transfer către slicer unde există suport sau predarea unui proiect de print. Verifică profilurile după import în alt slicer.</td></tr>
<tr><td><code>.obj</code>, <code>.fbx</code>, <code>.glb</code></td><td>Mesh și alte date de scenă, în funcție de format.</td><td>Mai ales vizualizare, portofoliu și randare. Dacă piesa merge la print, verifică ce formate acceptă slicerul și măsoară geometria exportată.</td></tr>
<tr><td><code>.dxf</code>, <code>.pdf</code></td><td>Contur 2D pentru procese care cer DXF, respectiv desen cotat pentru oameni.</td><td>Debitare și verificarea piesei. Confirmă unitățile, scara 1:1, contururile închise și convențiile atelierului înainte de debitare.</td></tr>
<tr><td><code>.gcode</code> și fișiere de execuție ale imprimantei</td><td>Instrucțiuni sau pachet de lucru produs după slicing pentru o configurație de imprimantă.</td><td>Imprimantei selectate după verificarea compatibilității. Pentru o imprimantă diferită refaci slicing-ul cu profilul ei.</td></tr>
</tbody></table>
<h3>Conversii pas cu pas</h3>
<ol>
<li><strong>Fusion → SOLIDWORKS sau furnizor.</strong> Salvează revizia nativă. Din <strong>File → Export</strong>, alege <strong>STEP</strong> dacă este disponibil pentru design. În SOLIDWORKS deschide fișierul STEP și verifică importul ca solid/ansamblu, după caz. Pentru drumul invers, în SOLIDWORKS folosești <strong>Save As → STEP</strong>, apoi imporți în Fusion. Compară aceeași cotă, numărul de componente și poziția reperului.</li>
<li><strong>Fusion → imprimantă.</strong> Click dreapta pe corpul sau componenta dorită în Browser, apoi <strong>Save as Mesh</strong>. Alege <strong>3MF</strong> sau <strong>STL</strong>, unități mm unde dialogul permite și o finețe care păstrează găurile și razele. Inspectează exportul în slicer.</li>
<li><strong>SOLIDWORKS → imprimantă.</strong> Deschide piesa sau ansamblul, apoi <strong>File → Save As</strong> și alege <strong>3MF</strong> sau <strong>STL</strong>. În <strong>Options</strong> verifică unitățile, calitatea mesh-ului și ce componente intră. Pentru piese care se printează separat, exportă fiecare piesă și verifică pe platou.</li>
<li><strong>Blender → imprimantă.</strong> Păstrează fișierul <code>.blend</code>. Verifică dimensiunile, scara, suprafețele deschise și normalele. Selectează doar obiectul, apoi <strong>File → Export → STL</strong> și activează exportul selecției în interfața instalată. Dacă geometria depinde de modificatori, verifică rezultatul evaluat în fișierul exportat. Măsoară în slicer o latură cunoscută; apoi corectează unitățile la sursă dacă a ieșit greșit.</li>
<li><strong>CAD → Blender → CAD.</strong> Pentru randare, exportă din CAD un mesh suportat de Blender și păstrează STEP-ul sau fișierul nativ separat. Blender standard lucrează cu mesh și nu oferă în nucleu o conversie nativă STEP ca într-un CAD parametric. Dacă ai doar un STL sau <code>.blend</code> și îți trebuie un solid editabil, folosește mesh-ul ca referință, remodelează caracteristicile și verifică dimensiunile. Conversia unui mesh în corp fațetat nu recuperează schițele sau istoricul.</li>
</ol>
<p><strong>Probă rapidă din Atlas.</strong> Exportă suportul de 60 × 28 × 4 mm și deschide-l în aplicația de destinație. Confirmă 60 mm pe latura lungă, 32 mm între centrele găurilor și 4 mm grosime. Dacă vezi 0,06 sau 60.000 mm, verifică unitățile înainte să scalezi. Pentru predare păstrează fișierul nativ, exportul de lucru și revizia comună în nume.</p>
<h4>Documentație</h4>
<ul>
<li><a href="https://help.autodesk.com/view/fusion360/ENU/?caas=caas%2Fsfdcarticles%2Fsfdcarticles%2FExport-format-options-for-Fusion-360.html">Autodesk · formate de export Fusion</a></li>
<li><a href="https://www.autodesk.com/support/technical/article/caas/sfdcarticles/sfdcarticles/How-to-export-an-STL-file-from-Fusion-360.html">Autodesk · export STL/3MF</a></li>
<li><a href="https://help.solidworks.com/2025/english/solidworks/sldworks/t_exporting_3D_print_files.htm">SOLIDWORKS · export pentru print 3D</a></li>
<li><a href="https://docs.blender.org/manual/en/latest/files/import_export/index.html">Blender · formate import/export</a></li>
</ul>
<p><a href="{{print}}">Continuă cu pașii de print și verificarea primei piese.</a></p>'),
  ('print', 'Tablă, profile, imprimare 3D și fabricație', '86301410e7cdf7e8f18e51987c3ae231', '67ab5d9d03377ff325f1fb2a50f089ff', '<h3>De la fișier CAD la piesa montată. Instrucțiuni de print FDM</h3>
<ol>
<li><strong>Pregătește modelul.</strong> Salvează revizia, exportă piesa în 3MF sau STL și identifică o cotă de control din desen. Pentru o piesă din mai multe corpuri, decide ce se printează separat și ce se asamblează ulterior.</li>
<li><strong>Deschide slicerul.</strong> Alege modelul exact de imprimantă, diametrul duzei, tipul plăcii și filamentul instalat. În Bambu Studio selectezi configurarea aparatului, a plăcii și a rolei; în PrusaSlicer alegi profilurile <strong>Printer</strong>, <strong>Filament</strong> și <strong>Print settings</strong>. Dacă deschizi un proiect 3MF de la altcineva, reconfirmă toate profilurile înainte de slicing.</li>
<li><strong>Verifică scala.</strong> Importă modelul și compară latura de referință cu desenul în mm. Pentru STL verifică mereu convenția de unități. După schimbarea orientării, o casetă de dimensiuni XYZ poate măsura gabaritul orientat, așa că verifică dimensiunea pe direcția relevantă.</li>
<li><strong>Orientează piesa.</strong> Alege fața de bază după stabilitate, suprafețe de montaj și direcția forței în piesă. Simulează găurile orizontale, podurile, stratul de jos și accesul la zonele de suport. Adaugă suport și brim doar când geometria și profilul o cer. La un suport de senzor, compară dacă baza rămâne plană și dacă zonele din jurul șuruburilor sunt susținute mecanic.</li>
<li><strong>Alege profilul de lucru.</strong> Pornește de la un profil validat pentru materialul și aparatul respectiv. Verifică perimetrele, grosimea stratului, materialul din jurul găurilor și zonele care vor fi încărcate. Respectă fișa rolei, cerințele de ventilație și măsurile de atelier. Salvează proiectul slicerului cu revizia piesei.</li>
<li><strong>Fă slicing și citește Preview.</strong> În Bambu Studio folosești <strong>Slice Plate</strong>, în PrusaSlicer <strong>Slice now</strong>. Uită-te la primul strat, la trecerea printre găuri înguste, la pereții subțiri, suporturi și straturile superioare. Dacă o nervură a dispărut din traseu sau gaura s-a închis, corectează proiectul sau profilul și refă slicing-ul.</li>
<li><strong>Trimite către aparatul potrivit.</strong> Pregătește placa rece conform instrucțiunilor producătorului și asigură-te că duza, materialul și placa reală coincid cu setările din slicer. Folosește <strong>Print Plate</strong> pentru fluxul conectat Bambu sau exportul de fișier compatibil pentru fluxul local aprobat. Pe PrusaSlicer folosește <strong>Export G-code</strong> ori trimiterea compatibilă configurată. Verifică din nou aparatul și piesa selectată înainte de pornire.</li>
<li><strong>Urmărește primul strat.</strong> Verifică aderența și forma liniilor fără să atingi capul, patul în mișcare sau suprafețele fierbinți. Oprește din controlul aparatului dacă vezi desprindere, material acumulat în jurul duzei ori o piesă deplasată. Urmează procedura atelierului pentru curățare și repornire.</li>
<li><strong>Răcește, măsoară și probează prima piesă.</strong> Scoate piesa prin metoda recomandată pentru placa instalată. Verifică planeitatea, lățimea, grosimea, gaura și distanța dintre găuri. Montează pe un ansamblu pregătit pentru intervenție și verifică accesul la șurub, cablu și piesele mobile. Notează materialul, profilul, orientarea și revizia. Dacă schimbi ceva, printează încă un exemplar înainte de lot.</li>
</ol>
<p><strong>Exemplu de depanare.</strong> Gaura de probă trebuia să aibă 4,5 mm și se măsoară 4,2 mm, iar latura de 60 mm este corectă. Eroarea e locală. Verifică bavurile de prim strat, orientarea găurii și conturul din Preview. Măsoară în mai multe poziții și folosește o probă cu găuri de mai multe diametre pentru a calibra ajustajul. Scalarea întregii piese ar schimba și distanța de 32 mm dintre centre.</p>
<ul>
<li><a href="https://help.prusa3d.com/article/first-print-with-prusaslicer-2-9_1753">Prusa · primul print în PrusaSlicer</a></li>
<li><a href="https://csm.bblcdn.com/hub/4668d0ca43994ff3bff4b37f1a65c2e7.pdf#page=46">Bambu Lab · exemplu de inițiere a printului din Bambu Studio</a></li>
</ul>
<p><a href="{{cad}}">Vezi formatele CAD și pașii de conversie.</a></p>', '<h3>De la fișier CAD la piesa montată. Instrucțiuni de print FDM</h3>
<ol>
<li><strong>Pregătește modelul.</strong> Salvează revizia, exportă piesa în 3MF sau STL și identifică o cotă de control din desen. Pentru o piesă din mai multe corpuri, decide ce se printează separat și ce se asamblează ulterior.</li>
<li><strong>Deschide slicerul.</strong> Alege modelul exact de imprimantă, diametrul duzei, tipul plăcii și filamentul instalat. În Bambu Studio selectezi configurarea aparatului, a plăcii și a rolei; în PrusaSlicer alegi profilurile <strong>Printer</strong>, <strong>Filament</strong> și <strong>Print settings</strong>. Dacă deschizi un proiect 3MF de la altcineva, reconfirmă toate profilurile înainte de slicing.</li>
<li><strong>Verifică scala.</strong> Importă modelul și compară latura de referință cu desenul în mm. Pentru STL verifică mereu convenția de unități. După schimbarea orientării, o casetă de dimensiuni XYZ poate măsura gabaritul orientat, așa că verifică dimensiunea pe direcția relevantă.</li>
<li><strong>Orientează piesa.</strong> Alege fața de bază după stabilitate, suprafețe de montaj și direcția forței în piesă. Simulează găurile orizontale, podurile, stratul de jos și accesul la zonele de suport. Adaugă suport și brim doar când geometria și profilul o cer. La un suport de senzor, compară dacă baza rămâne plană și dacă zonele din jurul șuruburilor sunt susținute mecanic.</li>
<li><strong>Alege profilul de lucru.</strong> Pornește de la un profil validat pentru materialul și aparatul respectiv. Verifică perimetrele, grosimea stratului, materialul din jurul găurilor și zonele care vor fi încărcate. Respectă fișa rolei, cerințele de ventilație și măsurile de atelier. Salvează proiectul slicerului cu revizia piesei.</li>
<li><strong>Fă slicing și citește Preview.</strong> În Bambu Studio folosești <strong>Slice Plate</strong>, în PrusaSlicer <strong>Slice now</strong>. Uită-te la primul strat, la trecerea printre găuri înguste, la pereții subțiri, suporturi și straturile superioare. Dacă o nervură a dispărut din traseu sau gaura s-a închis, corectează proiectul sau profilul și refă slicing-ul.</li>
<li><strong>Trimite către aparatul potrivit.</strong> Pregătește placa rece conform instrucțiunilor producătorului și asigură-te că duza, materialul și placa reală coincid cu setările din slicer. Folosește <strong>Print Plate</strong> pentru fluxul conectat Bambu sau exportul de fișier compatibil pentru fluxul local aprobat. Pe PrusaSlicer folosește <strong>Export G-code</strong> ori trimiterea compatibilă configurată. Verifică din nou aparatul și piesa selectată înainte de pornire.</li>
<li><strong>Urmărește primul strat.</strong> Verifică aderența și forma liniilor fără să atingi capul, patul în mișcare sau suprafețele fierbinți. Oprește din controlul aparatului dacă vezi desprindere, material acumulat în jurul duzei ori o piesă deplasată. Urmează procedura atelierului pentru curățare și repornire.</li>
<li><strong>Răcește, măsoară și probează prima piesă.</strong> Scoate piesa prin metoda recomandată pentru placa instalată. Verifică planeitatea, lățimea, grosimea, gaura și distanța dintre găuri. Montează pe un ansamblu pregătit pentru intervenție și verifică accesul la șurub, cablu și piesele mobile. Notează materialul, profilul, orientarea și revizia. Dacă schimbi ceva, printează încă un exemplar înainte de lot.</li>
</ol>
<p><strong>Exemplu de depanare.</strong> Gaura de probă trebuia să aibă 4,5 mm și se măsoară 4,2 mm, iar latura de 60 mm este corectă. Eroarea e locală. Verifică bavurile de prim strat, orientarea găurii și conturul din Preview. Măsoară în mai multe poziții și folosește o probă cu găuri de mai multe diametre pentru a calibra ajustajul. Scalarea întregii piese ar schimba și distanța de 32 mm dintre centre.</p>
<ul>
<li><a href="https://help.prusa3d.com/article/first-print-with-prusaslicer-2-9_1753">Prusa · primul print în PrusaSlicer</a></li>
<li><a href="https://csm.bblcdn.com/hub/4668d0ca43994ff3bff4b37f1a65c2e7.pdf#page=46">Bambu Lab · exemplu de inițiere a printului din Bambu Studio</a></li>
</ul>
<p><a href="{{cad}}">Vezi formatele CAD și pașii de conversie.</a></p>'),
  ('event', 'Events & competiții FTC', 'ca3c3ba81fa3b700af1a1ffcb3670f4e', '61a65e17d598739ad2644e95ae4d7757', '<h3>FTC — checklist pre-match</h3><p>În pit, mecanica și programarea verifică în paralel. Pentru trecerea rapidă înainte de meci folosiți aceleași puncte pe varianta fizică deja testată. Bifa se pune după confirmare. După o intervenție, repetă controalele afectate.</p>
<h3>Checklist de asamblare și PIT</h3>
<h4>Baterie și alimentare</h4>
<ul>
<li>☐ Măsoară bateria înainte de meci. Schimb-o dacă nu trece pragul stabilit de echipă sau dacă are deteriorări, semne de supraîncălzire ori conector slăbit.</li>
<li>☐ Verifică vizual că siguranța prevăzută pentru bateria aprobată este la locul ei, intactă, cu valoarea corectă și accesibilă pentru inspecție. Confirmă că bateria se conectează ferm prin switch-ul principal și că acesta funcționează și rămâne accesibil.</li>
<li>☐ Verifică retenția bateriei în toate direcțiile și pregătește o rezervă încărcată, în stare bună.</li>
</ul>
<h4>Structură și mecanisme</h4>
<ul>
<li>☐ Verifică prinderile de la roți, butuci, suportul bateriei și mecanismele care iau impact. Roțile și mecanismele fără alimentare pot fi controlate conform procedurii echipei.</li>
<li>☐ Inspectează curelele, lanțurile, glisierele și opritoarele. Pune robotul în configurația de start corectă pentru verificarea gabaritului aplicabil.</li>
<li>☐ Verifică marginile, piesele slăbite, capetele bridelor și orice element care poate atinge terenul sau alt mecanism.</li>
</ul>
<h4>Cabluri și Hub-uri</h4>
<ul>
<li>☐ Confirmă prinderile Control Hub și Expansion Hub dacă există, mufe complet introduse, encoderele conectate și buclele de service în limitele cursei.</li>
<li>☐ Niciun cablu nu atinge roțile, curelele, lanțurile sau punctele de prindere. Dacă robotul folosește un grounding strap aprobat, confirmă montarea conform manualului sezonului.</li>
</ul>
<h3>Checklist de programare și pre-match</h3>
<h4>Software și configurare</h4>
<ul>
<li>☐ Pornește robotul și confirmă revizia testată, configurația activă și că numele din Robot Configuration corespund codului. Deschide telemetria și verifică dacă apar erori.</li>
<li>☐ Pregătește poziția de start și alege Autonomous pentru alianța și latura corecte. Confirmă TeleOp-ul pe care îl va selecta driverul.</li>
<li>☐ Verifică INIT și starea de start a mecanismelor într-o zonă permisă. După Emergency Stop sau Restart Robot, verifică ce a declanșat problema și confirmă din nou conexiunea, configurația, telemetria și starea sigură de INIT.</li>
</ul>
<h4>Senzori și localizare</h4>
<ul>
<li>☐ Confirmă că senzorii montați au stare validă. Verifică poziția și orientarea, apoi sensul corect la o mișcare de probă permisă. Confirmă date actuale pentru camera și localizarea folosite de autonom.</li>
<li>☐ Arată senzorului obiectul de probă și confirmă în telemetrie culoarea sau starea. Verifică LED-ul de iluminare numai dacă modul ales îl folosește.</li>
</ul>
<h4>Driver Station și gamepad</h4>
<ul>
<li>☐ Driver Hub sau dispozitivul Driver Station aprobat e conectat la robotul corect. Gamepad-urile sunt recunoscute și atribuite driverilor potriviți.</li>
<li>☐ Probează o comandă scurtă și oprirea într-o zonă autorizată. Confirmă feedback-ul rumble dacă este folosit la pilotaj. Driverii confirmă ordinea Autonomous → TeleOp.</li>
</ul>
<p><a href="https://ftc-resources.firstinspires.org/ftc/team">FIRST · checklistul oficial de inspecție</a> · <a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · manualul sezonului</a> · <a href="https://ftcprogrammingatlas.com/downloads/competition/ftc-pre-match-checklists.html">Fișă de concurs cu bifare și imprimare</a></p>', '<h3>FTC INFOTRONX #19119 — checklist pre-match</h3><p>În pit, mecanica și programarea verifică în paralel. Pentru trecerea rapidă înainte de meci folosiți aceleași puncte pe varianta fizică deja testată. Bifa se pune după confirmare. După o intervenție, repetă controalele afectate.</p><p>Valoarea de 12,8 V este un criteriu intern în repaus. La meci se urmează cerințele oficiale ale sezonului și procedurile evenimentului.</p>
<h3>Checklist de asamblare și PIT</h3>
<h4>Baterie și alimentare</h4>
<ul>
<li>☐ Bateria măsoară peste 12,8 V în repaus înainte de meci, conform pragului intern al echipei. Inspectează temperatura, carcasa și cablul. Pune deoparte orice baterie deteriorată sau suspectă.</li>
<li>☐ Siguranța prevăzută este montată, intactă și accesibilă. Conectorii de pe traseul baterie → switch → Control Hub sunt fermi. Switch-ul principal funcționează și este accesibil.</li>
<li>☐ Bateria e prinsă împotriva deplasării. Rezervele sunt încărcate, în stare bună și disponibile la pit.</li>
</ul>
<h4>Structură și mecanisme</h4>
<ul>
<li>☐ Verifică prinderile de la roți, butuci, suportul bateriei și mecanismele care iau impact. Roțile și mecanismele fără alimentare pot fi controlate conform procedurii echipei.</li>
<li>☐ Inspectează curelele, lanțurile, glisierele și opritoarele. Pune robotul în configurația de start corectă pentru verificarea gabaritului aplicabil.</li>
<li>☐ Verifică marginile, piesele slăbite, capetele bridelor și orice element care poate atinge terenul sau alt mecanism.</li>
</ul>
<h4>Cabluri și Hub-uri</h4>
<ul>
<li>☐ Confirmă prinderile Control Hub și Expansion Hub dacă există, mufe complet introduse, encoderele conectate și buclele de service în limitele cursei.</li>
<li>☐ Niciun cablu nu atinge roțile, curelele, lanțurile sau punctele de prindere. Dacă robotul folosește un grounding strap aprobat, confirmă montarea conform manualului sezonului.</li>
</ul>
<h3>Checklist de programare și pre-match</h3>
<h4>Software și configurare</h4>
<ul>
<li>☐ Pornește robotul și confirmă revizia testată, configurația activă și că numele din Robot Configuration corespund codului. Deschide telemetria și verifică dacă apar erori.</li>
<li>☐ Pregătește poziția de start și alege Autonomous pentru alianța și latura corecte. Confirmă TeleOp-ul pe care îl va selecta driverul.</li>
<li>☐ Verifică INIT și starea de start a mecanismelor într-o zonă permisă. După Emergency Stop sau Restart Robot, verifică ce a declanșat problema și confirmă din nou conexiunea, configurația, telemetria și starea sigură de INIT.</li>
</ul>
<h4>Senzori și localizare</h4>
<ul>
<li>☐ Pinpoint V2 răspunde în telemetrie. Poziția și orientarea sunt plauzibile, iar sensurile se confirmă prin mișcarea de probă permisă.</li>
<li>☐ HuskyLens pornește și este pe Color Recognition când OpMode-ul folosește acel mod. Obiectul martor produce ID-ul așteptat în telemetrie.</li>
<li>☐ Senzorul de culoare REV este conectat și raportează culorile de probă. Iluminarea este pornită dacă face parte din testul configurat.</li>
<li>☐ Limelight 3A pornește și pipeline-ul selectat vede un AprilTag de probă atunci când configurația și locul permit testul. Verifică un rezultat valid și actual înainte de a conta pe viziune.</li>
</ul>
<h4>Driver Hub și gamepad</h4>
<ul>
<li>☐ Driver Hub e conectat la Control Hub. Gamepad-urile sunt atribuite corect, comenzile esențiale sunt verificate într-o zonă autorizată, iar rumble-ul e confirmat dacă îl folosim.</li>
<li>☐ Driverii confirmă OpMode-urile Autonomous și TeleOp, alianța și latura. Dacă apare o problemă, anunță persoana responsabilă și repetă punctele afectate după remediere.</li>
</ul>
<p><a href="https://ftc-resources.firstinspires.org/ftc/team">FIRST · checklistul oficial de inspecție</a> · <a href="https://ftc-resources.firstinspires.org/ftc/game">FIRST · manualul sezonului</a></p>'),
  ('assembly', 'Ansambluri CAD — mates, cursă și interferențe', '23655a8520e9436a8a87a8a51e1a7e6c', 'e3ad897046803dfcef8219c9ffab8a5e', '<h3>Verificarea de concurs</h3><p>Înainte de plecarea din pit, validați prinderile, mecanismele și cablurile pe robotul montat.</p><p><a href="{{event}}">Deschide checklistul de asamblare și PIT.</a></p>', '<h3>Verificarea de concurs</h3><p>Înainte de plecarea din pit, validați prinderile, mecanismele și cablurile pe robotul montat.</p><p><a href="{{event}}">Deschide checklistul de asamblare și PIT.</a></p>'),
  ('wiring', 'Cablarea și conectarea hardware-ului FTC', '0878285a4210e1c1da09377e38cfb97f', '411dff8fc52d6329069426121cf103b7', '<h3>Verificarea înainte de meci</h3><p>După montare sau după o intervenție, verifică mufa și funcția observată în telemetrie.</p><p><a href="{{event}}">Deschide checklistul de programare și pre-match.</a></p>', '<h3>Verificarea înainte de meci</h3><p>După montare sau după o intervenție, verifică mufa și funcția observată în telemetrie.</p><p><a href="{{event}}">Deschide checklistul de programare și pre-match.</a></p>'),
  ('manual', 'Competition Manual / Game Manual', '2c91572bbe490aa9ac98ad372934c1a4', '2943305290559d3e79e7394a902dfb51', '<h3>Checklisturi în ziua concursului</h3><p><a href="{{event}}">Vezi checklisturile practice de asamblare și programare în Events &amp; competiții FTC.</a></p>', '<h3>Checklisturi în ziua concursului</h3><p><a href="{{event}}">Vezi checklisturile practice de asamblare și programare în Events &amp; competiții FTC.</a></p>');

create temporary table cad_pre_match_sources (
  key text, scope text, title text, url text, source_type text,
  primary key(key,scope,url)
) on commit drop;

insert into cad_pre_match_sources values
  ('cad', 'public', 'Autodesk · formate de export Fusion', 'https://help.autodesk.com/view/fusion360/ENU/?caas=caas%2Fsfdcarticles%2Fsfdcarticles%2FExport-format-options-for-Fusion-360.html', 'docs'),
  ('cad', 'public', 'Autodesk · export STL/3MF', 'https://www.autodesk.com/support/technical/article/caas/sfdcarticles/sfdcarticles/How-to-export-an-STL-file-from-Fusion-360.html', 'docs'),
  ('cad', 'public', 'SOLIDWORKS · export pentru print 3D', 'https://help.solidworks.com/2025/english/solidworks/sldworks/t_exporting_3D_print_files.htm', 'docs'),
  ('cad', 'public', 'Blender · formate import/export', 'https://docs.blender.org/manual/en/latest/files/import_export/index.html', 'docs'),
  ('cad', 'team', 'Autodesk · formate de export Fusion', 'https://help.autodesk.com/view/fusion360/ENU/?caas=caas%2Fsfdcarticles%2Fsfdcarticles%2FExport-format-options-for-Fusion-360.html', 'docs'),
  ('cad', 'team', 'Autodesk · export STL/3MF', 'https://www.autodesk.com/support/technical/article/caas/sfdcarticles/sfdcarticles/How-to-export-an-STL-file-from-Fusion-360.html', 'docs'),
  ('cad', 'team', 'SOLIDWORKS · export pentru print 3D', 'https://help.solidworks.com/2025/english/solidworks/sldworks/t_exporting_3D_print_files.htm', 'docs'),
  ('cad', 'team', 'Blender · formate import/export', 'https://docs.blender.org/manual/en/latest/files/import_export/index.html', 'docs'),
  ('print', 'public', 'Prusa · primul print în PrusaSlicer', 'https://help.prusa3d.com/article/first-print-with-prusaslicer-2-9_1753', 'docs'),
  ('print', 'public', 'Bambu Lab · exemplu de inițiere a printului din Bambu Studio', 'https://csm.bblcdn.com/hub/4668d0ca43994ff3bff4b37f1a65c2e7.pdf#page=46', 'docs'),
  ('print', 'team', 'Prusa · primul print în PrusaSlicer', 'https://help.prusa3d.com/article/first-print-with-prusaslicer-2-9_1753', 'docs'),
  ('print', 'team', 'Bambu Lab · exemplu de inițiere a printului din Bambu Studio', 'https://csm.bblcdn.com/hub/4668d0ca43994ff3bff4b37f1a65c2e7.pdf#page=46', 'docs'),
  ('event', 'public', 'FIRST · checklistul oficial de inspecție', 'https://ftc-resources.firstinspires.org/ftc/team', 'official'),
  ('event', 'public', 'FIRST · manualul sezonului', 'https://ftc-resources.firstinspires.org/ftc/game', 'official'),
  ('event', 'public', 'Fișă de concurs cu bifare și imprimare', 'https://ftcprogrammingatlas.com/downloads/competition/ftc-pre-match-checklists.html', 'other'),
  ('event', 'team', 'FIRST · checklistul oficial de inspecție', 'https://ftc-resources.firstinspires.org/ftc/team', 'official'),
  ('event', 'team', 'FIRST · manualul sezonului', 'https://ftc-resources.firstinspires.org/ftc/game', 'official');

create temporary table cad_pre_match_routes on commit drop as
select e.key,n.id as public_id,t.id as team_node_id
from cad_pre_match_edits e
join public.atlas_nodes n on n.project_id='ftc-main' and n.title=e.title and n.content_format='html'
join public.atlas_team_nodes t on t.project_id=n.project_id and t.team_id=1
  and t.source_public_node_id=n.id and t.content_format='html';

do $apply$
declare
  item record;
  dest record;
  original_public text;
  original_team text;
  public_body text;
  team_body text;
  marker constant text := '<!-- atlas-cad-print-pre-match -->';
begin
  if (select count(*) from cad_pre_match_routes) <> (select count(*) from cad_pre_match_edits)
     or (select count(distinct key) from cad_pre_match_routes) <> (select count(*) from cad_pre_match_edits)
  then raise exception 'Missing or conflicting CAD and competition lessons'; end if;

  for item in select e.*,r.public_id,r.team_node_id
    from cad_pre_match_edits e join cad_pre_match_routes r using(key) order by r.public_id
  loop
    select content into strict original_public from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id for update;
    select content into strict original_team from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_node_id for update;
    if position(marker in original_public)>0 and position(marker in original_team)>0 then
      continue;
    end if;
    if md5(original_public) is distinct from item.public_md5
       or md5(original_team) is distinct from item.team_md5 then
      raise exception 'CAD or competition lesson changed: %',item.title;
    end if;

    public_body := item.public_body;
    team_body := item.team_body;
    for dest in select * from cad_pre_match_routes loop
      public_body := replace(public_body,'{{'||dest.key||'}}','https://ftcprogrammingatlas.com/node/'||dest.public_id);
      team_body := replace(team_body,'{{'||dest.key||'}}','https://ftcprogrammingatlas.com/#team-1-node-'||dest.team_node_id);
    end loop;
    if public_body like '%{{%' or team_body like '%{{%' then
      raise exception 'Unresolved CAD or competition links for %',item.title;
    end if;

    insert into public.atlas_document_references(project_id,node_scope,public_node_id,title,url,source_type,sort_order)
    select 'ftc-main','public',item.public_id,r.title,r.url,r.source_type,150
    from cad_pre_match_sources r where r.key=item.key and r.scope='public'
      and not exists(select 1 from public.atlas_document_references ref where ref.project_id='ftc-main'
        and ref.node_scope='public' and ref.public_node_id=item.public_id and ref.url=r.url);
    insert into public.atlas_document_references(project_id,node_scope,team_id,team_node_id,title,url,source_type,sort_order)
    select 'ftc-main','team',1,item.team_node_id,r.title,r.url,r.source_type,150
    from cad_pre_match_sources r where r.key=item.key and r.scope='team'
      and not exists(select 1 from public.atlas_document_references ref where ref.project_id='ftc-main'
        and ref.node_scope='team' and ref.team_id=1 and ref.team_node_id=item.team_node_id and ref.url=r.url);

    update public.atlas_nodes set content=original_public||E'\n'||marker||E'\n'||public_body
      where project_id='ftc-main' and id=item.public_id;
    update public.atlas_team_nodes set content=original_team||E'\n'||marker||E'\n'||team_body,
      source_snapshot=public.atlas_public_source_snapshot('ftc-main',item.public_id)
      where project_id='ftc-main' and team_id=1 and id=item.team_node_id;
  end loop;
end
$apply$;

commit;

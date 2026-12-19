begin;
set local lock_timeout='10s';
select pg_advisory_xact_lock(hashtext('ftc-main:pr-print-v1'));
DO $print$
DECLARE nid bigint;mid bigint;cid bigint;did bigint;c text;BEGIN
if not exists(select 1 from public.atlas_nodes where project_id='ftc-main' and id=999767 and md5(content)='5aeb01e6c24147cfda8d9baf414f68cb') then raise exception 'Design lesson changed; refresh snapshot';end if;
if exists(select 1 from public.atlas_nodes where project_id='ftc-main' and title='Bannere, afișe și sisteme de expunere — dimensiuni, vectorizare și QR pentru print') then raise exception 'Print lesson already exists';end if;
select category_id into cid from public.atlas_nodes where project_id='ftc-main' and id=999767;
select id into did from public.atlas_difficulties where project_id='ftc-main' and slug='beginner';
insert into public.atlas_nodes(project_id,title,tag,x,y,width,height,category_id,difficulty_id,content_format,content) values ('ftc-main','Bannere, afișe și sisteme de expunere — dimensiuni, vectorizare și QR pentru print','Beginner',10390,990,350,146,cid,did,'html','<h2>Bannere, afișe și sisteme de expunere — dimensiuni, vectorizare și QR pentru print</h2>
<p>Materialul fizic se proiectează pentru un loc, o distanță de citire și un scop. Un afiș invită la o activitate, un roll-up identifică rapid echipa, iar un perete spider poate organiza fundalul unui stand. Începe cu spațiul disponibil și mesajul; abia apoi alege formatul. Acest ghid completează lecția <a href="https://ftcprogrammingatlas.com/node/999767">Design PR — identitate, caiet, stand, tricouri și stickere</a>.</p>
<h3>Tipuri de materiale: ce este fiecare</h3>
<table><thead><tr><th>Tip</th><th>Cum se montează</th><th>Utilizare și limită</th></tr></thead><tbody>
<tr><td>Banner flexibil</td><td>Print pe material compatibil, prins după sistem: capse/inele, tiv, buzunar sau ramă</td><td>Fațadă de stand, balustradă sau fundal. Finisajele și prinderea se stabilesc înainte de machetă.</td></tr>
<tr><td>Mesh</td><td>Material perforat, cu finisaje și prinderi specifice</td><td>Poate fi potrivit unor aplicații exterioare; perforațiile nu garantează stabilitatea și nici lizibilitatea unui QR.</td></tr>
<tr><td>Roll-up</td><td>Grafica se retrage într-o casetă; este susținută de tijă și profil superior</td><td>Transport și instalare rapide. Contează partea vizibilă, zona prinsă în casetă și stabilitatea modelului.</td></tr>
<tr><td>X-banner</td><td>Un cadru tip X tensionează grafica în punctele prescrise</td><td>Print înlocuibil și structură ușoară. Picioarele și punctele de prindere ocupă spațiu în afara imaginii.</td></tr>
<tr><td>Spider / perete pop-up</td><td>Structură expandabilă, frecvent de tip foarfecă, cu panouri ori material textil</td><td>Fundal amplu, drept sau curbat. Șablonul depinde de structură, îmbinări și fețe întoarse.</td></tr>
<tr><td>Panou textil pe ramă</td><td>Materialul se montează pe o ramă dedicată, conform sistemului</td><td>Fundal sau semnalistică. Dimensiunea graficii nu se deduce doar din dimensiunea exterioară a ramei.</td></tr>
<tr><td>Afiș / poster</td><td>Hârtie ori suport rigid, montat în ramă sau pe suprafața permisă</td><td>Mesaj punctual, program sau invitație. Distanța de citire cere o altă ierarhie decât o pagină de caiet.</td></tr>
</tbody></table>
<p>„Spider” este folosit aici pentru peretele pop-up expandabil. Denumirile comerciale nu sunt uniforme: verifică desenul și codul produsului. Un „3 × 3” poate desemna numărul de module ale structurii, nu un panou de 3 × 3 metri. Nu comanda printul pentru un sistem diferit doar fiindcă are același nume.</p>
<h3>Dimensiuni fizice: exemple și unități</h3>
<p>Notează întotdeauna ordinea: <strong>lățime × înălțime</strong>, iar pentru structură adaugă adâncimea. 85 × 200 cm înseamnă 850 × 2000 mm, adică 0,85 × 2 m. Specifică dacă vorbești despre print, zona vizibilă, ansamblul montat sau ambalajul de transport. În tabel, dimensiunile comerciale sunt exemple de catalog verificate la 19 decembrie 2026, nu standarde obligatorii și nici recomandări de cumpărare.</p>
<table><thead><tr><th>Format / exemplu</th><th>Lățime × înălțime</th><th>Ce verifici separat</th></tr></thead><tbody>
<tr><td>A4, portret</td><td>210 × 297 mm</td><td>Orientarea și eventuala zonă netipăribilă</td></tr>
<tr><td>A3, portret</td><td>297 × 420 mm</td><td>Bleed-ul și rama, dacă există</td></tr>
<tr><td>A2, portret</td><td>420 × 594 mm</td><td>Montajul și distanța de citire</td></tr>
<tr><td>A1, portret</td><td>594 × 841 mm</td><td>Locul disponibil și transportul</td></tr>
<tr><td>Roll-up: exemple de print</td><td>85 × 200 cm sau 100 × 200 cm</td><td>Zona ascunsă în casetă, profilul de sus, baza și înălțimea totală</td></tr>
<tr><td>X-banner: exemplu</td><td>60 × 160 cm</td><td>Poziția găurilor/prinderilor și adâncimea cadrului</td></tr>
<tr><td>Perete pop-up drept: exemple montate</td><td>224 × 225 cm sau 297 × 225 cm</td><td>Un catalog consultat indică 35 cm adâncime; șablonul printului este distinct</td></tr>
<tr><td>Banner flexibil personalizat</td><td>Se stabilește după amplasament</td><td>Limite de producție, finisaje, fixare, vânt și regulile locației</td></tr>
</tbody></table>
<p>Pentru un banner de 200 × 100 cm ales ca exemplu de proiectare, conturul vizibil are 2 m². Această arie nu spune cât spațiu cere suportul și nici ce forțe apar la vânt. Pe un teren de concurs se respectă organizatorul: nu presupune o dimensiune universală de pit și nu acoperi semnalistica, accesul sau echipamentele cerute.</p>
<h3>Planul standului se face și de sus</h3>
<p>Desenează la scară limita spațiului, masa, robotul, materialele, picioarele și traseul vizitatorilor. Un perete lat de 224 cm poate încăpea ca lățime, dar poate împiedica accesul la robot după adăugarea adâncimii, a mesei și a oamenilor. Măsoară și transportul: lungimea tijei demontate, geanta, accesul în mașină și locul de depozitare. Confirmă cine îl montează și unde se păstrează elementele mici.</p>
<p>Verifică vizibilitatea cu materialul în poziția reală. Partea de jos a unui roll-up poate fi ascunsă de masă sau de robot. Pune identitatea și mesajul principal sus, iar QR-ul într-o zonă accesibilă vizitatorului. Pentru exterior folosește un sistem evaluat de furnizor pentru condițiile respective; faptul că materialul este lavabil ori rezistent la umezeală nu transformă structura într-una sigură la vânt.</p>
<h3>Cum compui un afiș fără aglomerație</h3>
<ol>
<li><strong>Definește acțiunea.</strong> Vizitatorul trebuie să afle despre un atelier, să identifice echipa sau să acceseze o resursă? Alege un singur mesaj principal.</li>
<li><strong>Scrie informația înainte de decor.</strong> Pentru un eveniment: ce, când, unde, pentru cine și cum participă. Dacă un detaliu este neconfirmat, rămâne marcaj de lucru, nu informație inventată.</li>
<li><strong>Construiește ierarhia.</strong> Titlu dominant, o imagine relevantă, grupul de informații practice și acțiunea finală. Sponsorii au un spațiu agreat; nu concurează automat cu titlul.</li>
<li><strong>Folosește o grilă.</strong> Aliniază margini și repetă distanțele dintre grupuri. Textul care aparține aceleiași idei stă împreună. Un fond foarte texturat poate cere o zonă simplă sub text.</li>
<li><strong>Verifică la distanța reală.</strong> Privește macheta la dimensiunea fizică ori testează un fragment 1:1. Dacă titlul se pierde sau detaliile nu pot fi citite, ajustează mărimea și contrastul.</li>
<li><strong>Închide informația.</strong> Confirmă adresa, data, diacriticele, logo-urile și linkul. Exportă, apoi verifică fișierul efectiv trimis, nu doar proiectul din editor.</li>
</ol>
<p><strong>Prea încărcat:</strong> multe titluri de aceeași importanță, fonturi concurente, text mic, toate marginile ocupate și niciun punct de intrare. Mută explicațiile lungi într-o resursă separată, redu elementele care nu susțin scopul și păstrează datele esențiale pe afiș. <strong>Prea gol:</strong> lipsește informația necesară, textul pare accidental sau imaginea nu susține mesajul. Rezolvă printr-o imagine relevantă, un titlu mai clar ori regrupare; nu umple spațiul doar cu ornamente. Spațiul liber poate fi intenționat și util.</p>
<p>Nu există un procent obligatoriu de „gol” și nici o mărime de font valabilă pentru orice distanță. Un banner văzut de peste sală și o fișă citită din mână sunt produse diferite. <a href="https://ftcprogrammingatlas.com/downloads/pr-fr/print/Afis-A3-Grila-RO.svg">Macheta A3 editabilă</a> și <a href="https://ftcprogrammingatlas.com/downloads/pr-fr/print/Rollup-850x2000-Grila-RO.svg">grila de roll-up 850 × 2000 mm</a> ilustrează gruparea, nu înlocuiesc șablonul tipografiei.</p>
<div data-atlas-embed="media" data-atlas-id="{{media:print-layout}}"></div>
<h3>Vector și raster: ce rezolvă vectorizarea</h3>
<p>O imagine raster are pixeli. Vectorul descrie contururi și forme, potrivite pentru logo-uri, pictograme și litere. Un SVG sau PDF poate conține și fotografii raster; extensia singură nu dovedește că tot fișierul este vectorial. Redenumirea unui PNG în SVG nu schimbă geometria. Vectorizarea automată aproximează imaginea și nu recuperează detalii care nu există.</p>
<p>Cere mai întâi logo-ul original în format editabil sau vectorial autorizat. Dacă ai drept de folosire și rămâne doar o imagine, pornește de la cea mai clară variantă disponibilă. În Illustrator, selectează imaginea și folosește Image Trace; alege un preset potrivit, previzualizează și ajustează pragul/numărul de culori și detaliile. După acceptare, convertește rezultatul în trasee editabile prin Expand. Curăță punctele inutile și verifică golurile literelor. În Inkscape există fluxul Path → Trace Bitmap; numele și opțiunile pot diferi între versiuni. Păstrează sursa înainte de simplificare.</p>
<p>Nu trasa automat textul mic ca să obții un logo „aproape identic”: identificarea fontului și reconstruirea autorizată pot produce un rezultat mai curat. Pentru marca unui sponsor, cere fișierul corect și acordul, în loc să modifici proporțiile sau literele. Verifică vectorul pe un fundal contrastant, mărit și la dimensiunea finală. Fotografiile se păstrează de regulă ca fotografii; o trasare cu mii de forme poate crește fișierul fără să îi îmbunătățească utilitatea la print.</p>
<h3>Rezoluția efectivă și scara machetei</h3>
<p>Rezoluția efectivă a unei imagini plasate se calculează în pixeli pe inch: numărul de pixeli împărțit la lățimea imprimată în inch. O fotografie lată de 3000 px, imprimată pe 100 cm, are aproximativ 76 ppi: 3000 împărțit la (100 / 2,54). Pe 25,4 cm, aceeași imagine are 300 ppi. Schimbarea câmpului „DPI” fără pixeli noi nu adaugă detaliu; rezoluția imprimantei în dpi descrie altceva.</p>
<p>Lucrează la 1:1 dacă fluxul și fișierul permit. Dacă tipografia cere scara 1:10, noteaz-o explicit: un roll-up final de 850 × 2000 mm apare în document ca 85 × 200 mm. Un raster de 1000 ppi la acea machetă ajunge la 100 ppi după mărirea de zece ori. Bleed-ul, liniile și fonturile trebuie interpretate la scara convenită. Confirmă rezoluția acceptată pentru material și distanța de privire; 300 ppi nu este o cerință universală pentru toate bannerele mari.</p>
<h3>QR pentru print: margine, mărime și destinație</h3>
<p>Un QR trebuie să ofere o acțiune clară: înscriere, prezentare, site ori resurse. Folosește o adresă HTTPS stabilă, ideal administrată de echipă. Un cod static care conține direct un URL nu depinde de abonamentul unui serviciu de redirecționare; pagina de destinație trebuie însă menținută. La un serviciu de „QR dinamic”, verifică ce se întâmplă dacă expiră planul și cine controlează contul. Testează fără autentificare și nu trimite publicul la un fișier privat.</p>
<p>Pentru QR-ul obișnuit, DENSO WAVE indică o zonă liberă de cel puțin patru module pe fiecare latură. Modulul este pătrățelul elementar, nu un milimetru. Dacă simbolul are N module pe latură și modulul măsoară m, latura totală cu marginea minimă este (N + 8) × m. Exemplu geometric: N = 33 și m = 1 mm dau 41 × 41 mm. Exemplul explică dimensiunea; nu garantează scanarea unui cod real.</p>
<p>Nu există o latură minimă universală în centimetri, independentă de conținut și distanță. Alege mărimea după densitate, imprimare, distanță, lumină, reflexii și camerele probabile. Un cod de pe un pliant ținut în mână se verifică altfel decât unul de pe un roll-up. Păstrează contrast puternic, fundal uniform și marginea liberă. Evită întinderea neuniformă, cusăturile, marginile curbate, perforațiile și suprapunerea unui logo peste simbol. QR-ul se generează din textul destinației, nu prin desen artistic sau generare de imagini.</p>
<p>La export preferă o reprezentare vectorială care păstrează modulele ori un raster suficient de mare, fără estompare. Scanează <strong>printul la dimensiunea finală</strong>, pe mai multe telefoane, la distanța și în unghiul de utilizare. Repetă după laminare sau montare. O probă pe monitor nu demonstrează comportamentul materialului tipărit. Pune și un URL lizibil sau alt contact util, pentru persoanele care nu pot scana.</p>
<h3>De la fișier la tipografie</h3>
<p>Separă dimensiunea finită, bleed-ul și zona de siguranță. Bleed-ul prelungește fundalul dincolo de tăiere; zona de siguranță păstrează textul în interior. Pentru roll-up poate exista suplimentar material ascuns în casetă, iar la spider apar îmbinări și fețe laterale. Aceste cote vin din șablonul exact al sistemului. Nu adăuga arbitrar aceiași 3 mm tuturor produselor.</p>
<p>Confirmă cu furnizorul dimensiunea, scara, suportul, finisajele, profilul de culoare și standardul PDF acceptat. Nu converti orbește toate fișierele în CMYK; urmează fluxul lui de management al culorii. Păstrează proiectul cu text editabil și livrează separat varianta cerută cu fonturi încorporate sau transformate în contururi. Verifică imaginile legate, transparențele, marginile și marcajele tehnice. O machetă aprobată trebuie identificată prin revizie, dimensiune și dată, nu printr-o captură trimisă în chat.</p>
<p><a href="https://ftcprogrammingatlas.com/downloads/pr-fr/print/Fisa-Productie-Print-RO.md">Fișa editabilă de predare la print</a> păstrează cerințele și aprobarea. <a href="https://ftcprogrammingatlas.com/downloads/pr-fr/print/FTC-Atlas-Print-PR-RO.zip">Descarcă mini-kit-ul de print</a>. Exemplele SVG sunt grile de compoziție cu dimensiuni nominale; nu au bleed, prinderi sau certificarea unui producător.</p>
<h3>Surse și șabloane ale furnizorilor</h3>
<ul>
<li><a href="https://support.pixartprinting.com/hc/en-150/articles/21138985068434-Roller-Banners">Pixartprinting · tipuri de roll-up și formate de print</a></li>
<li><a href="https://www.helloprint.com/en-gb/xbanners-7">HelloPrint · X-banner și șablonul produsului</a></li>
<li><a href="https://www.helloprint.com/en-gb/popupbanners">HelloPrint · pop-up drept, dimensiuni montate și șabloane</a></li>
<li><a href="https://www.adobe.com/uk/creativecloud/design/discover/guide-paper-sizes.html">Adobe · dimensiuni ale hârtiei</a></li>
<li><a href="https://helpx.adobe.com/illustrator/desktop/manage-objects/traces-mockups-symbols/trace-images-to-convert-raster-into-vector-artwork.html">Adobe Illustrator · Image Trace</a></li>
<li><a href="https://inkscape-manuals.readthedocs.io/en/latest/tracing-an-image.html">Manual Inkscape · Trace Bitmap</a></li>
<li><a href="https://www.qrcode.com/en/howto/code.html/index.html">DENSO WAVE · aria QR și zona liberă</a></li>
<li><a href="https://www.qrcode.com/en/howto/cell.html">DENSO WAVE · dimensiunea modulului</a></li>
</ul>') returning id into nid;
insert into public.atlas_node_departments(project_id,node_id,department_id) values ('ftc-main',nid,5);
insert into public.atlas_translations(project_id,entity_type,entity_id,field_name,language,value) values ('ftc-main','node',nid,'title','en','Banners, Posters and Display Systems — Dimensions, Vectorization and Print QR Codes');
insert into public.atlas_node_media(project_id,node_id,media_type,external_url,mime_type,file_size,title,caption,sort_order) values ('ftc-main',nid,'image','https://ftcprogrammingatlas.com/downloads/pr-fr/print/Previzualizare-Afis-Rollup-RO.png','image/png',103167,'Afiș și roll-up — grile de compoziție','Exemple originale prezentate la înălțimi egale, nu la aceeași scară fizică. Fișierele SVG păstrează dimensiunile nominale. Zonele QR sunt marcaje de poziționare, nu coduri scanabile. CC0-1.0.',10) returning id into mid;
update public.atlas_nodes set content=replace(content,'{{media:print-layout}}',mid::text) where project_id='ftc-main' and id=nid;
update public.atlas_nodes set content=content||replace('
<!-- atlas-pr-print-v1 --><p>Continuă cu <a href="{{new_url}}">bannere, afișe, roll-up-uri, spider și QR pentru print</a>, cu dimensiuni fizice și grile editabile.</p>','{{new_url}}','https://ftcprogrammingatlas.com/node/'||nid),updated_at=now() where project_id='ftc-main' and id=999767;
insert into public.atlas_edges(project_id,source_id,target_id,label) values ('ftc-main',999767,nid,'materiale fizice și print');
END $print$;
commit;

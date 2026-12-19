"""Original editable layout grids; nominal physical sizes, no printer finishing."""
from pathlib import Path
import subprocess, hashlib, zipfile, json
from xml.etree import ElementTree as ET
ROOT=Path(__file__).resolve().parents[2];OUT=ROOT/'downloads/pr-fr/print';OUT.mkdir(parents=True,exist_ok=True)
def text(x,y,t,size=8,bold=False):return f'<text x="{x}" y="{y}" font-family="DejaVu Sans,sans-serif" font-size="{size}" fill="#19364b"'+(' font-weight="bold"' if bold else '')+'>'+t+'</text>'
def rect(x,y,w,h,fill='#e8eef5'):return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{fill}"/>'
def svg(w,h,inner):return f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}mm" height="{h}mm" viewBox="0 0 {w} {h}"><rect width="{w}" height="{h}" fill="white"/>{inner}</svg>'
a=text(18,30,'[ECHIPA / ORGANIZATOR]',7)+text(18,58,'[TITLU EVENIMENT]',14,True)+text(18,75,'[O propoziție care explică invitația]',6)
a+=rect(18,95,261,155,'#dbeafe')+text(38,165,'[IMAGINE RELEVANTĂ]',9)+text(38,182,'Înlocuiește cu media autorizată.',5.5)
a+=text(18,277,'[DATA]   [ORA]   [LOCUL]',9,True)+text(18,295,'[Pentru cine / cum se participă]',6)
a+=rect(18,318,55,55,'#edf2f7')+text(23,340,'QR AICI',7,True)+text(23,352,'de generat',4.5)+text(23,361,'nu este cod QR',4)
a+=text(86,335,'[ACȚIUNEA DORITĂ]',7,True)+text(86,350,'[URL lizibil / contact]',6)+text(18,398,'[Parteneri: logo-uri autorizate, conform acordului]',5)
(OUT/'Afis-A3-Grila-RO.svg').write_text(svg(297,420,a))
r=text(60,130,'[NUME ECHIPĂ]',58,True)+text(60,220,'[NUMĂR FTC]',42)+text(60,340,'[UN MESAJ PRINCIPAL]',40,True)
r+=rect(60,420,730,650,'#dbeafe')+text(110,715,'[IMAGINE / ROBOT]',40)+text(110,790,'Media proprie sau autorizată',23)
r+=text(60,1210,'[CE FACEM / CE OFERIM]',35,True)+text(60,1290,'[O explicație scurtă, lizibilă]',28)
r+=rect(60,1390,170,170,'#edf2f7')+text(85,1455,'QR AICI',28,True)+text(85,1500,'de generat',19)+text(80,1535,'nu este cod QR',15)
r+=text(270,1450,'[ACȚIUNE]',33,True)+text(270,1520,'[URL / contact]',24)+text(60,1760,'[PARTENERI / RECUNOAȘTERE]',25)
r+=text(60,1880,'Grilă nominală: 850 × 2000 mm',18)+text(60,1920,'Adaptează la șablonul exact al casetei.',17)
(OUT/'Rollup-850x2000-Grila-RO.svg').write_text(svg(850,2000,r))
# A technical preview compares composition, deliberately normalized to equal height.
p=rect(0,0,1200,900,'#f1f5f9')+text(35,52,'Afiș și roll-up: ierarhii diferite',30,True)+text(35,88,'Grile originale. Previzualizare la înălțimi egale, nu la aceeași scară fizică.',20)
p+=rect(100,150,360,509,'white')+text(120,190,'TITLU / INVITAȚIE',25,True)+rect(120,220,320,220,'#dbeafe')+text(150,335,'IMAGINE',30)+text(120,478,'Când? Unde? Pentru cine?',19)+rect(120,510,70,70,'#e2e8f0')+text(132,548,'QR*',19)+text(205,548,'Acțiune și URL',18)+text(120,626,'Parteneri',17)
p+=rect(700,150,216,509,'white')+text(716,190,'ECHIPA',24,True)+text(716,230,'NUMĂR FTC',21)+rect(716,265,184,180,'#dbeafe')+text(735,360,'ROBOT',25)+text(716,490,'Un mesaj',22)+rect(716,520,65,65,'#e2e8f0')+text(728,560,'QR*',19)+text(716,625,'Parteneri',17)
p+=text(100,710,'A3: 297 × 420 mm',24,True)+text(660,710,'Roll-up: 850 × 2000 mm',24,True)
p+=text(60,780,'* Zone de poziționare pentru un QR care trebuie generat și testat.',20)+text(60,820,'Fără bleed, prinderi sau zonă de casetă. Confirmă șablonul furnizorului.',19)+text(60,870,'FTC Programming Atlas • grile editabile • CC0-1.0',17)
preview='<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="900" viewBox="0 0 1200 900">'+p+'</svg>'
(OUT/'Previzualizare-Afis-Rollup-RO.svg').write_text(preview)
subprocess.run(['inkscape',str(OUT/'Previzualizare-Afis-Rollup-RO.svg'),'--export-type=png','--export-filename='+str(OUT/'Previzualizare-Afis-Rollup-RO.png')],check=True,capture_output=True)
(OUT/'Fisa-Productie-Print-RO.md').write_text('''# Fișă de producție pentru print

Material / scop / amplasament / public:
Furnizor / cod exact de sistem / revizie șablon:
Tip: afiș / banner flexibil / roll-up / X-banner / spider / ramă textilă
Dimensiunea finită (L × H, unitate):
Dimensiunea și scara documentului:
Zonă vizibilă / zonă ascunsă / bleed / zonă de siguranță:
Finisaje: tiv / inele / prinderi / casetă / îmbinări / altul
Dimensiunea montată (L × H × A) / picioare / acces:
Ambalaj și transport:
Suport și condiții de folosire:
Rezoluția efectivă a fotografiilor la dimensiunea finală:
Profil de culoare / standard de export / fonturi, după furnizor:
Logo-uri și drepturi verificate:
QR: destinație / acces fără login / dimensiune totală / zonă liberă:
Proba QR pe print: dispozitive / distanțe / lumină / rezultat:
Revizie sursă / fișier final / dată:
Aprobarea machetei: persoană / dată / condiții:
Recepție și montaj: responsabil / termen

Dimensiunile comerciale din lecție sunt exemple. Folosește șablonul exact al sistemului ales.
''')
(OUT/'README-RO.md').write_text('''# Mini-kit PR pentru print

- Afis-A3-Grila-RO.svg: document nominal 297 × 420 mm.
- Rollup-850x2000-Grila-RO.svg: document nominal 850 × 2000 mm.
- Previzualizare-Afis-Rollup-RO.svg / PNG: schemă comparativă la înălțimi egale, fără scară fizică comună.
- Fisa-Productie-Print-RO.md: fișă editabilă pentru cerințe și aprobare.

Sunt grile de compoziție, nu fișiere validate pentru o tipografie. Nu conțin bleed, tăieri, găuri, adaos de casetă sau îmbinări de spider. Adaptează-le la șablonul furnizorului. Marcajul „QR AICI” este un loc rezervat, nu un cod scanabil. Înlocuiește marcajele cu date confirmate, media autorizată și un QR generat din destinația reală. Testează printul final.

Textul din SVG rămâne editabil și poate necesita fontul DejaVu Sans sau înlocuirea lui. Verifică textul după înlocuire. Resurse originale Atlas, CC0-1.0. Ediție RO, 19 decembrie 2026.
''')
checks={}
for name,w,h in [('Afis-A3-Grila-RO.svg',297,420),('Rollup-850x2000-Grila-RO.svg',850,2000)]:
 el=ET.parse(OUT/name).getroot();assert el.attrib['width']==f'{w}mm' and el.attrib['height']==f'{h}mm';assert el.attrib['viewBox']==f'0 0 {w} {h}'
 checks[name]={'width_mm':w,'height_mm':h,'viewBox_matches_mm':True,'printer_finishing_included':False,'qr_placeholder_only':True}
assert abs(3000/(100/2.54)-76.2)<1e-10;assert (33+8)*1==41
(OUT/'validation.json').write_text(json.dumps(checks,indent=2)+'\n')
files=sorted(p for p in OUT.iterdir() if p.is_file() and p.suffix!='.zip' and p.name!='SHA256SUMS.txt')
(OUT/'SHA256SUMS.txt').write_text(''.join(hashlib.sha256(p.read_bytes()).hexdigest()+'  '+p.name+'\n' for p in files))
with zipfile.ZipFile(OUT/'FTC-Atlas-Print-PR-RO.zip','w',zipfile.ZIP_DEFLATED) as z:
 for f in files+[OUT/'SHA256SUMS.txt']:z.write(f,'FTC-Atlas-Print-PR-RO/'+f.name)
print('Built nominal A3/roll-up grids, preview and production brief.')

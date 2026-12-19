"""Original Atlas educational diagrams and nominal drawing. CC0-1.0."""
from pathlib import Path
from html import escape
import subprocess, json, shutil, zipfile, hashlib
ROOT=Path(__file__).resolve().parents[2]
IMG=ROOT/'img/tutorials/cad-mechanical';OUT=ROOT/'downloads/cad-mechanical/reference-v1'
INK='#142840';BLUE='#2563eb';GREEN='#13775f';ORANGE='#b45309';GREY='#64748b'
class SVG:
 def __init__(self,title,subtitle):
  self.parts=['<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="720" viewBox="0 0 1200 720"><rect width="1200" height="720" fill="#f5f8fc"/>']
  self.text(42,52,title,30,INK,True);self.text(42,88,subtitle,19,GREY)
 def text(self,x,y,t,size=21,fill=INK,bold=False):self.parts.append(f'<text x="{x}" y="{y}" font-family="DejaVu Sans,sans-serif" font-size="{size}" fill="{fill}"'+(' font-weight="bold"' if bold else '')+'>'+escape(t)+'</text>')
 def rect(self,x,y,w,h,fill='#fff',stroke='#cbd5e1',rx=9):self.parts.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}" stroke="{stroke}" stroke-width="2"/>')
 def line(self,x,y,a,b,color=GREY,width=3,dash=False):self.parts.append(f'<line x1="{x}" y1="{y}" x2="{a}" y2="{b}" stroke="{color}" stroke-width="{width}"'+(' stroke-dasharray="8 7"' if dash else '')+'/>')
 def path(self,d,color=BLUE,width=7,fill='none'):self.parts.append(f'<path d="{d}" stroke="{color}" stroke-width="{width}" fill="{fill}" stroke-linejoin="round" stroke-linecap="round"/>')
 def circle(self,x,y,r,fill='#fff',stroke=BLUE):self.parts.append(f'<circle cx="{x}" cy="{y}" r="{r}" fill="{fill}" stroke="{stroke}" stroke-width="3"/>')
 def finish(self,path,footer):
  self.text(42,690,footer,16,GREY);self.parts.append('</svg>');path.write_text('\n'.join(self.parts))
  subprocess.run(['inkscape',str(path),'--export-type=png','--export-filename='+str(path.with_suffix('.png'))],check=True,capture_output=True)

def make(lang):
 ro=lang=='ro'
 def T(a,b):return a if ro else b
 foot=T('FTC Programming Atlas • diagramă originală • schematic, fără scară','FTC Programming Atlas • original diagram • schematic, not to scale')
 # Routing
 s=SVG(T('Rutarea cablului: sarcina se oprește în cadru','Cable routing: transfer the load to the frame'),T('Conectorul, bucla de service și retenția au roluri diferite.','Connector, service loop and restraint have different roles.'))
 s.rect(42,120,1116,510);s.rect(90,180,200,200,'#dbeafe',BLUE);s.text(120,225,T('Controler','Controller'));s.rect(270,250,45,58,'#334155');s.text(100,420,T('Conector accesibil','Accessible connector'),19)
 s.path('M 315,280 C 415,280 355,395 440,395 C 520,395 465,280 565,280 L 1030,280')
 s.rect(565,235,30,90,'#a7f3d0',GREEN);s.rect(850,235,30,90,'#a7f3d0',GREEN)
 s.line(575,330,575,470,GREEN);s.text(470,510,T('Retenție pe cadru','Frame restraint'),22,GREEN,True)
 s.text(335,455,T('Buclă de service','Service loop'),20,BLUE)
 s.rect(715,370,350,90,'#e2e8f0');s.text(745,408,T('Muchie protejată','Protected edge'),20);s.text(745,438,T('Traseu fix, fără frecare','Fixed route, no abrasion'),18)
 s.text(95,575,T('Rezervă de cablu pentru deconectare; fără tensiune în pini.','Leave slack for unplugging; keep tension off the pins.'),22)
 s.finish(IMG/f'cable-routing-{lang}.svg',foot)
 # Crimp
 s=SVG(T('Terminal deschis: două zone de prindere','Open-barrel terminal: two grip zones'),T('Principiu de identificare; profilul real depinde de contact și matriță.','Identification principle; actual profile depends on the contact and die.'))
 s.rect(42,120,1116,510)
 s.rect(110,280,295,75,'#1e3a8a',BLUE,2)
 for y in range(293,349,9):s.line(405,y,650,y,'#b7791f',5)
 s.path('M 335,255 L 335,380 L 485,380 L 485,255',GREY,10)
 s.path('M 535,270 L 535,365 L 685,365 L 685,270',ORANGE,10)
 s.rect(685,296,300,45,'#fef3c7',ORANGE,3)
 s.line(410,245,410,190);s.text(105,170,T('Aripi pe izolație: suport mecanic','Insulation wings: mechanical support'),21)
 s.line(610,385,610,440,ORANGE);s.text(400,480,T('Aripi pe conductor: contact electric','Conductor wings: electrical contact'),21,ORANGE)
 s.text(770,270,T('Contact de împerechere','Mating contact'),19)
 s.text(90,550,T('Lungimea dezizolată și înălțimea sertizării vin din fișa terminalului.','Strip length and crimp height come from the terminal specification.'),21)
 s.text(90,590,T('Nu aplica această geometrie unui XT30: acesta are cupe pentru lipire.','Do not apply this geometry to XT30: it uses solder cups.'),20)
 s.finish(IMG/f'crimp-zones-{lang}.svg',foot)
 # Materials
 s=SVG(T('Materialul și forma se aleg împreună','Choose material and section together'),T('Secțiuni conceptuale, fără comparație numerică de rezistență.','Conceptual sections, with no numerical strength comparison.'))
 for x,title in [(42,T('Placă / tablă','Plate / sheet')),(422,T('Profil cu pereți','Walled section')),(802,T('Panou + fixări','Panel + fasteners'))]:
  s.rect(x,130,356,470);s.text(x+22,175,title,23,INK,True)
 s.rect(80,320,280,20,'#bfdbfe',BLUE,0);s.line(220,225,220,300,ORANGE,4);s.path('M 207,284 L 220,304 L 233,284',ORANGE,3)
 s.text(65,470,T('Grosime, deschidere liberă','Thickness, unsupported span'),19)
 s.text(65,510,T('și direcția încărcării','and loading direction'),19)
 s.path('M 465,270 L 465,380 L 735,380 L 735,270',BLUE,18)
 s.text(445,470,T('Înălțimea secțiunii și','Section depth and'),19);s.text(445,510,T('prinderile schimbă rigiditatea','supports change stiffness'),18)
 s.rect(850,270,260,120,'#bbf7d0',GREEN,2)
 for x in (875,1085):
  for y in (295,365):s.circle(x,y,9,'#fff',GREEN)
 s.text(825,470,T('Material, muchii și găuri','Material, edges and holes'),19);s.text(825,510,T('compatibile cu procesul','compatible with the process'),19)
 s.finish(IMG/f'material-sections-{lang}.svg',foot)
 # Frame
 s=SVG(T('Cadru în H: volum liber și reazeme','H-frame: open volume and supports'),T('Vedere de sus. Forma cadrului nu definește tipul de transmisie.','Top view. Frame shape does not define the drive configuration.'))
 s.rect(42,120,1116,510)
 for x in (140,640):
  s.rect(x,215,30,310,'#bfdbfe',BLUE,1);s.rect(x+270,215,30,310,'#bfdbfe',BLUE,1)
  for xx in (x-25,x+300):
   for yy in (245,440):s.rect(xx,yy,25,60,'#334155',INK,2)
 s.rect(170,215,240,30,'#bfdbfe',BLUE,1);s.rect(170,495,240,30,'#bfdbfe',BLUE,1)
 s.line(170,245,410,495,ORANGE,2,True);s.line(410,245,170,495,ORANGE,2,True)
 s.text(125,170,T('Cadru perimetral','Perimeter frame'),23,INK,True)
 s.rect(670,375,240,30,'#bfdbfe',BLUE,1)
 s.rect(720,455,140,50,'#cbd5e1',GREY);s.text(738,487,T('Baterie','Battery'),19)
 s.text(630,170,T('Lonjeroane + traversă','Rails + crossmember'),23,INK,True)
 s.path('M 790,260 L 790,325',GREEN,4);s.path('M 777,306 L 790,330 L 803,306',GREEN,3)
 s.text(720,245,T('Intake liber','Open intake'),20,GREEN)
 s.text(100,580,T('Diagonale pentru echer; probă separată de răsucire sub aceeași sarcină.','Use diagonals for squareness; test torsion separately at the same load.'),21)
 s.finish(IMG/f'h-frame-{lang}.svg',foot)
 # Field clearance - no game invented
 s=SVG(T('Marja pe teren: de la nominal la cazul limită','Field clearance: nominal to limiting case'),T('Exemplu didactic pe o axă; nu reprezintă geometria oficială BIOBUZZ.','One-axis teaching example; not official BIOBUZZ field geometry.'))
 s.rect(42,120,1116,510)
 s.rect(100,240,300,230,'#dbeafe',BLUE);s.text(160,355,T('Contur robot','Robot outline'),23)
 s.rect(820,210,160,290,'#e2e8f0',GREY);s.text(825,180,T('Obstacol nominal','Nominal obstacle'),20)
 s.line(400,270,820,270,BLUE,3);s.text(490,245,T('42 mm nominal','42 mm nominal'),23,BLUE,True)
 s.line(570,305,570,500,ORANGE,4,True);s.text(515,545,T('−25 mm spre robot','−25 mm toward robot'),21,ORANGE)
 s.line(520,305,520,470,GREEN,4,True);s.line(400,370,520,370,GREEN,3);s.text(527,330,'5 mm',16,GREEN,True)
 s.text(120,585,T('42 − 25 − 12 = 5 mm marjă rămasă în ipoteza ilustrată','42 − 25 − 12 = 5 mm remaining clearance in this example'),23,INK,True)
 s.text(610,420,T('Contur deplasat cu 12 mm','Outline shifted by 12 mm'),20,GREEN);s.text(610,452,T('pe aceeași direcție','in the same direction'),20,GREEN)
 s.finish(IMG/f'field-clearance-{lang}.svg',foot)
for lang in ('ro','en'):make(lang)
# Nominal drawing in one bilingual sheet; dimensions generated from fixed model revision.
s=SVG('ATLAS-P01 • REV A • 60 × 28 × 4 mm','Desen nominal / Nominal drawing • mm • Fără scară / Not to scale')
# top view at scale 7 px/mm, lower-left datum (120,440)
x,y,k=120,245,7;s.rect(x,y,60*k,28*k,'#e8f0ff',INK,0)
for hx in (14,46):
 s.circle(x+hx*k,y+14*k,2.25*k,'#fff',INK)
 s.line(x+hx*k-28,y+14*k,x+hx*k+28,y+14*k,GREY,1,True)
 s.line(x+hx*k,y+14*k-28,x+hx*k,y+14*k+28,GREY,1,True)
# dimension arrows: short diagonal ticks, witness lines
def dim(x1,y1,x2,y2,label,tx,ty):
 s.line(x1,y1,x2,y2,INK,1)
 for a,b in [(x1,y1),(x2,y2)]:s.line(a-5,b+5,a+5,b-5,INK,2)
 s.text(tx,ty,label,20,INK,True)
for xx in (x,x+420):s.line(xx,y-8,xx,190,GREY,1)
dim(x,200,x+420,200,'60',x+195,188)
for yy in (y,y+196):s.line(x-8,yy,70,yy,GREY,1)
dim(80,y,80,y+196,'28',43,y+107)
for xx in (x+98,x+322):s.line(xx,y+98,xx,490,GREY,1)
dim(x+98,480,x+322,480,'32',x+198,470)
s.text(150,545,'2 × Ø4.5 THRU • (14,14), (46,14)',21,INK,True)
s.text(150,582,'Origine / Datum: colț stânga-jos / lower-left corner',18)
s.rect(690,245,420,28,'#e8f0ff',INK,0);dim(1130,245,1130,273,'4',1140,268)
s.text(700,315,'Vedere laterală / Side view',20)
s.text(700,385,'Distanțier / Spacer: Ø8 × 8',21,INK,True);s.text(700,420,'Alezaj / Bore: Ø4.5 THRU',20)
s.text(700,485,'Ansamblu / Layout: 2 plăci + 2 distanțiere',18);s.text(700,517,'2 plates + 2 spacers • height 16 mm',18)
s.text(700,575,'Material și toleranțe: nespecificate',17);s.text(700,603,'Material and tolerances: not specified',17)
s.finish(OUT/'nominal-drawing.svg','Exemplu educațional, fără validare de fabricație / Teaching example, no manufacturing validation • CC0-1.0')
subprocess.run(['inkscape',str(OUT/'nominal-drawing.svg'),'--export-type=pdf','--export-filename='+str(OUT/'nominal-drawing.pdf')],check=True,capture_output=True)
shutil.copy(OUT/'nominal-drawing.png',IMG/'reference-drawing.png')
print('Built 10 localized figures and one bilingual drawing.')

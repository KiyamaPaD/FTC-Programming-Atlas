from pathlib import Path
import json,shutil,hashlib,zipfile,re,subprocess
root=Path(__file__).resolve().parents[2];out=root/'downloads/pr-fr'
import runpy
runpy.run_path(str(root/'scripts/pr-fr/build_curriculum.py'))
rows=json.loads((root/'docs/pr-fr/curriculum-ro.json').read_text())
import os
source=Path(os.environ.get('ATLAS_PR_FR_OUTPUT',str(root/'outputs/pr-fr')))/'FTC-Atlas-CRM-Sponsori-RO.xlsx'
shutil.copy(source,out/'FTC-Atlas-CRM-Sponsori-RO.xlsx')
# Original editable vector page-grid demonstration, not a prescribed portfolio layout.
svg='''<svg xmlns="http://www.w3.org/2000/svg" width="1000" height="720" viewBox="0 0 1000 720"><rect width="1000" height="720" fill="#eef2f6"/><g font-family="DejaVu Sans,sans-serif" fill="#17324a"><text x="38" y="46" font-size="28" font-weight="bold">O pagină, o decizie explicată</text><text x="38" y="82" font-size="19">Exemplu de grilă editorială. Nu este un formular FIRST.</text><rect x="220" y="112" width="560" height="560" rx="8" fill="white" stroke="#9db2c5"/><text x="250" y="154" font-size="22" font-weight="bold">De ce am schimbat mecanismul?</text><rect x="250" y="180" width="235" height="190" fill="#dbeafe"/><text x="270" y="265" font-size="19">Imagine adnotată</text><text x="270" y="294" font-size="17">Revizie și repere</text><rect x="510" y="180" width="240" height="190" fill="#e2e8f0"/><text x="530" y="226" font-size="18" font-weight="bold">Problema</text><text x="530" y="259" font-size="16">Ce s-a observat</text><text x="530" y="298" font-size="18" font-weight="bold">Decizia</text><text x="530" y="331" font-size="16">De ce această variantă</text><rect x="250" y="398" width="500" height="150" fill="#dcfce7"/><text x="270" y="433" font-size="18" font-weight="bold">Dovada și condițiile</text><text x="270" y="468" font-size="16">Date reale, unități și comparație relevantă</text><text x="270" y="505" font-size="16">Rezultat limitat la proba executată</text><text x="250" y="585" font-size="17">Legendă, sursă și ID înregistrare în jurnal</text><path d="M250 612H750" stroke="#9db2c5"/><text x="250" y="642" font-size="15">ECHIPA / SEZONUL</text><text x="720" y="642" font-size="15">01</text><text x="38" y="701" font-size="15">FTC Programming Atlas • machetă originală editabilă • CC0-1.0</text></g></svg>'''
(out/'Macheta-Pagina-RO.svg').write_text(svg)
subprocess.run(['inkscape',str(out/'Macheta-Pagina-RO.svg'),'--export-type=png','--export-filename='+str(out/'Macheta-Pagina-RO.png')],check=True,capture_output=True)
for r in rows:
 if r['key']=='pr04':r['content']+='<h3>Machetă editabilă de pagină</h3><div data-atlas-embed="media" data-atlas-id="{{media:page-layout}}"></div><p><a href="https://ftcprogrammingatlas.com/downloads/pr-fr/Macheta-Pagina-RO.svg">Descarcă exemplul SVG editabil</a>. Pozițiile sunt o sugestie editorială, nu o cerință oficială.</p>'
 if r['key']=='pr01':r['content']+='<p><a href="https://ftcprogrammingatlas.com/downloads/pr-fr/FTC-Atlas-Kit-PR-FR-RO.zip">Kitul de lucru PR/FR în română</a>: registru Excel, jurnale și fișe editabile.</p>'
 if r['key']=='fr02':r['content']+='<p><a href="https://ftcprogrammingatlas.com/downloads/pr-fr/Script-Apel-Email-RO.html">Scriptul de apel și email în format HTML</a>.</p>'
 if r['key']=='fr04':r['content']+='<p><a href="https://ftcprogrammingatlas.com/downloads/pr-fr/Colaborare-Fisa-Discutie-RO.md">Fișă de discuție pentru colaborare</a>.</p>'
 if r['key']=='pr04':r['content']+='<p><a href="https://ftcprogrammingatlas.com/downloads/pr-fr/Brief-Design-RO.md">Brief editabil pentru design</a>.</p>'
 (root/'docs/pr-fr/ro'/f"{r['key']}.html").write_text(r['content']+'\n')
# Self-contained script resource without unresolved Atlas links.
r=next(x for x in rows if x['key']=='fr02')
(out/'Script-Apel-Email-RO.html').write_text('<!doctype html><html lang="ro"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Script apel și email PR/FR</title><style>body{max-width:900px;margin:2rem auto;padding:1rem;font:18px/1.6 system-ui}table{border-collapse:collapse}td,th{border:1px solid #ccc;padding:.6rem}blockquote{border-left:4px solid #abc;padding-left:1rem}</style><main>'+r['content']+'</main></html>')
(out/'README-RO.md').write_text('# Kit PR/FR Atlas\n\nModel Excel gol pentru 200 de firme, contacte și obligații. Folosește ID-uri stabile, un responsabil și un pas următor. Foile au filtre și liste de status. Celulele de intrare sunt marcate discret; coloana Atenție și numărătorile sunt calculate. Fișierele Markdown sunt șabloane editabile, iar SVG este o machetă originală de pagină. Scriptul HTML se deschide în browser.\n\nDatele reale ale echipei se păstrează într-un spațiu privat, nu în repository sau în Atlas. Nu sunt incluse firme reale, oferte ori contracte gata de semnat. Ghidul juridic se referă la România și cere verificarea situației concrete de către reprezentantul autorizat și contabil/jurist.\n\nEdiție RO, 19 decembrie 2026. Traducerea EN a noilor lecții este etapa următoare. Surse și context: https://ftcprogrammingatlas.com\n')
files=sorted(p for p in out.iterdir() if p.is_file() and p.suffix!='.zip' and p.name!='SHA256SUMS.txt')
(out/'SHA256SUMS.txt').write_text(''.join(hashlib.sha256(p.read_bytes()).hexdigest()+'  '+p.name+'\n' for p in files))
with zipfile.ZipFile(out/'FTC-Atlas-Kit-PR-FR-RO.zip','w',zipfile.ZIP_DEFLATED) as z:
 for p in files+[out/'SHA256SUMS.txt']:z.write(p,'FTC-Atlas-Kit-PR-FR-RO/'+p.name)
# Additive, locked migration. Generated identifiers are only used through runtime mapping.
def q(s):return "'"+s.replace("'","''")+"'"
sql="begin;\nset local lock_timeout='10s';\nselect pg_advisory_xact_lock(hashtext('ftc-main:pr-fr-foundation-ro'));\ncreate temporary table prfr_map(key text primary key,id bigint) on commit drop;\nDO $prfr$\nDECLARE cat_pr bigint;cat_fr bigint;cat_j bigint;nid bigint;mid bigint;r record;c text;d integer;BEGIN\n"
for var,name,slug,order in [('cat_pr','PR — comunicare, documentare și design','pr-communication-design',33),('cat_fr','FR — sponsori și colaborări','fr-sponsors-partnerships',34),('cat_j','Jurnale de departament','department-journals',35)]:
 sql+=f"select id into {var} from public.atlas_categories where project_id='ftc-main' and slug={q(slug)};\nif {var} is null then insert into public.atlas_categories(project_id,name,slug,sort_order) values ('ftc-main',{q(name)},{q(slug)},{order}) returning id into {var};end if;\n"
coords={'pr01':(9500,500),'pr02':(9945,255),'pr03':(9945,500),'pr04':(9945,745),'pr05':(10390,745),'pr06':(10835,745),'fr01':(9500,1800),'fr02':(9945,1555),'fr03':(9945,1800),'fr04':(9945,2045),'jprog':(11280,255),'jcad':(11280,500),'jpr':(10835,255),'jfr':(10835,1800)}
for r in rows:
 cat='cat_pr' if r['key'].startswith('pr') else 'cat_fr' if r['key'].startswith('fr') else 'cat_j';x,y=coords[r['key']]
 sql+=f"if exists(select 1 from public.atlas_nodes where project_id='ftc-main' and title={q(r['title'])}) then raise exception 'PR/FR node already exists: {r['key']}';end if;\ninsert into public.atlas_nodes(project_id,title,tag,x,y,width,height,category_id,difficulty_id,content_format,content) values ('ftc-main',{q(r['title'])},'Beginner',{x},{y},350,146,{cat},1,'html',{q(r['content'])}) returning id into nid;\ninsert into prfr_map values({q(r['key'])},nid);\n"
 for d in r['departments']:sql+=f"insert into public.atlas_node_departments(project_id,node_id,department_id) values ('ftc-main',nid,{d});\n"
 # English title only: content remains explicitly Romanian until translated.
 sql+=f"insert into public.atlas_translations(project_id,entity_type,entity_id,field_name,language,value) values ('ftc-main','node',nid,'title','en',{q(r['en_title'])});\n"
sql+="insert into public.atlas_node_media(project_id,node_id,media_type,external_url,mime_type,title,caption,sort_order) select 'ftc-main',id,'image','https://ftcprogrammingatlas.com/downloads/pr-fr/Macheta-Pagina-RO.png','image/png','Machetă de pagină cu două coloane','Exemplu original de ierarhie, legendă și dovadă. Nu este un formular FIRST. CC0-1.0.',10 from prfr_map where key='pr04' returning id into mid;\n"
sql+="for r in select * from prfr_map loop select content into c from public.atlas_nodes where id=r.id; for nid,d in select null::bigint,null::integer where false loop null;end loop; for d in select 1 loop null; end loop; for nid in select id from prfr_map loop c:=replace(c,'{{node:'||(select key from prfr_map where id=nid)||'}}','https://ftcprogrammingatlas.com/node/'||nid);end loop;c:=replace(c,'{{media:page-layout}}',mid::text);if c like '%{{%' then raise exception 'Unresolved PR/FR placeholder';end if;update public.atlas_nodes set content=c where id=r.id;end loop;\n"
# Connected forks and journal links.
edges=[('pr01','pr02'),('pr01','pr03'),('pr01','pr04'),('pr04','pr05'),('pr05','pr06'),('pr01','fr01'),('fr01','fr02'),('fr01','fr03'),('fr01','fr04'),('fr03','jfr'),('pr02','jprog'),('pr02','jcad'),('pr02','jpr'),('pr02','jfr'),('pr03','fr02')]
for a,b in edges:sql+=f"insert into public.atlas_edges(project_id,source_id,target_id,label) select 'ftc-main',a.id,b.id,'continuă cu' from prfr_map a,prfr_map b where a.key={q(a)} and b.key={q(b)};\n"
sql+='END $prfr$;\ncommit;\n'
# Remove unnecessary loops from a generated first draft.
sql=sql.replace(' for nid,d in select null::bigint,null::integer where false loop null;end loop; for d in select 1 loop null; end loop;','')
(root/'supabase/migrations/20261219140000_pr_fr_foundation_ro.sql').write_text(sql)
(root/'docs/pr-fr/curriculum-ro.json').write_text(json.dumps(rows,ensure_ascii=False,indent=2)+'\n')
print('Prepared',len(rows),'nodes;',len(files)+1,'files in ZIP; migration bytes',len(sql.encode()))

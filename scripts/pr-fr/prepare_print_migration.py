"""Prepare additive PR07 migration from a freshly read design lesson snapshot."""
from pathlib import Path
import json,os
ROOT=Path(__file__).resolve().parents[2]
# Snapshot is supplied explicitly to avoid reading stale lesson content.
BEFORE=Path(os.environ['ATLAS_PRINT_BEFORE'])
old=json.loads(BEFORE.read_text());rows=json.loads((ROOT/'docs/pr-fr/curriculum-ro.json').read_text());r=next(x for x in rows if x['key']=='pr07')
def q(s):return "'"+s.replace("'","''")+"'"
suffix='\n<!-- atlas-pr-print-v1 --><p>Continuă cu <a href="{{new_url}}">bannere, afișe, roll-up-uri, spider și QR pentru print</a>, cu dimensiuni fizice și grile editabile.</p>'
preview='https://ftcprogrammingatlas.com/downloads/pr-fr/print/Previzualizare-Afis-Rollup-RO.png'
sql="begin;\nset local lock_timeout='10s';\nselect pg_advisory_xact_lock(hashtext('ftc-main:pr-print-v1'));\nDO $print$\nDECLARE nid bigint;mid bigint;cid bigint;did bigint;c text;BEGIN\n"
sql+=f"if not exists(select 1 from public.atlas_nodes where project_id='ftc-main' and id={old['id']} and md5(content)={q(old['hash'])}) then raise exception 'Design lesson changed; refresh snapshot';end if;\n"
sql+=f"if exists(select 1 from public.atlas_nodes where project_id='ftc-main' and title={q(r['title'])}) then raise exception 'Print lesson already exists';end if;\nselect category_id into cid from public.atlas_nodes where project_id='ftc-main' and id={old['id']};\nselect id into did from public.atlas_difficulties where project_id='ftc-main' and slug='beginner';\n"
sql+=f"insert into public.atlas_nodes(project_id,title,tag,x,y,width,height,category_id,difficulty_id,content_format,content) values ('ftc-main',{q(r['title'])},'Beginner',10390,990,350,146,cid,did,'html',{q(r['content'])}) returning id into nid;\n"
sql+="insert into public.atlas_node_departments(project_id,node_id,department_id) values ('ftc-main',nid,5);\n"
sql+=f"insert into public.atlas_translations(project_id,entity_type,entity_id,field_name,language,value) values ('ftc-main','node',nid,'title','en',{q(r['en_title'])});\n"
sql+=f"insert into public.atlas_node_media(project_id,node_id,media_type,external_url,mime_type,file_size,title,caption,sort_order) values ('ftc-main',nid,'image',{q(preview)},'image/png',{(ROOT/'downloads/pr-fr/print/Previzualizare-Afis-Rollup-RO.png').stat().st_size},'Afiș și roll-up — grile de compoziție','Exemple originale prezentate la înălțimi egale, nu la aceeași scară fizică. Fișierele SVG păstrează dimensiunile nominale. Zonele QR sunt marcaje de poziționare, nu coduri scanabile. CC0-1.0.',10) returning id into mid;\n"
sql+="update public.atlas_nodes set content=replace(content,'{{media:print-layout}}',mid::text) where project_id='ftc-main' and id=nid;\n"
sql+=f"update public.atlas_nodes set content=content||replace({q(suffix)},'{{{{new_url}}}}','https://ftcprogrammingatlas.com/node/'||nid),updated_at=now() where project_id='ftc-main' and id={old['id']};\n"
sql+=f"insert into public.atlas_edges(project_id,source_id,target_id,label) values ('ftc-main',{old['id']},nid,'materiale fizice și print');\nEND $print$;\ncommit;\n"
(ROOT/'supabase/migrations/20261219150000_pr_print_banners_posters_qr_ro.sql').write_text(sql)
print('Prepared new print lesson plus guarded continuation link.')

begin;
-- Cards already render their summary separately; the body carries only historical/current context.
update public.atlas_announcements
set content=btrim(substr(content,length(summary)+1))
where project_id='ftc-main' and source_url like 'https://ftc-resources.firstinspires.org/ftc/archive/2027/game/tu-%'
 and summary<>'' and left(content,length(summary))=summary;
update public.atlas_translations body
set value=btrim(substr(body.value,length(summary.value)+1))
from public.atlas_translations summary,public.atlas_announcements a
where body.project_id='ftc-main' and body.entity_type='announcement' and body.field_name='content' and body.language='en'
 and summary.project_id=body.project_id and summary.entity_type=body.entity_type and summary.entity_id=body.entity_id and summary.field_name='summary' and summary.language=body.language
 and a.project_id=body.project_id and a.id=body.entity_id and a.source_url like 'https://ftc-resources.firstinspires.org/ftc/archive/2027/game/tu-%'
 and summary.value<>'' and left(body.value,length(summary.value))=summary.value;
commit;

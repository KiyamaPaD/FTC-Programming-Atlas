begin;
create temporary table atlas_en_seed_pairs on commit drop as
select t.id node_id,g.id public_id,g.project_id,t.team_id
from public.atlas_team_nodes t
join public.atlas_nodes g on g.id=t.source_public_node_id and g.project_id=t.project_id
join public.atlas_teams b on b.id=t.team_id and b.project_id=t.project_id
where t.project_id='ftc-main' and b.slug='infotronx-19119'
  and t.title=g.title and t.content_format=g.content_format
  and t.source_snapshot->>'content'=g.content
  and t.source_snapshot->>'title'=g.title;
create temporary table atlas_en_seed_assets on commit drop as
with all_pairs as (
  select 'code' kind,g.id public_asset_id,t.id team_asset_id,p.node_id
  from atlas_en_seed_pairs p
  join public.atlas_node_code_snippets g on g.project_id=p.project_id and g.node_id=p.public_id
  join public.atlas_team_node_code_snippets t on t.project_id=p.project_id and t.team_id=p.team_id and t.node_id=p.node_id
    and (t.language,t.title,t.description,t.code,t.sort_order) is not distinct from
        (g.language,g.title,g.description,g.code,g.sort_order)
  union all
  select 'media',g.id,t.id,p.node_id
  from atlas_en_seed_pairs p
  join public.atlas_node_media g on g.project_id=p.project_id and g.node_id=p.public_id
  join public.atlas_team_node_media t on t.project_id=p.project_id and t.team_id=p.team_id and t.node_id=p.node_id
    and (t.media_type,t.external_url,t.storage_path,t.title,t.caption,t.sort_order) is not distinct from
        (g.media_type,g.external_url,g.storage_path,g.title,g.caption,g.sort_order)
  union all
  select 'file',g.id,t.id,p.node_id
  from atlas_en_seed_pairs p
  join public.atlas_node_files g on g.project_id=p.project_id and g.node_id=p.public_id
  join public.atlas_team_node_files t on t.project_id=p.project_id and t.team_id=p.team_id and t.node_id=p.node_id
    and (t.original_name,t.relative_path,t.mime_type,t.file_size,t.title,t.description,t.sort_order) is not distinct from
        (g.original_name,g.relative_path,g.mime_type,g.file_size,g.title,g.description,g.sort_order)
), checked as (
  select *, count(*) over(partition by kind,public_asset_id,node_id) as public_matches,
    count(*) over(partition by kind,team_asset_id,node_id) as team_matches from all_pairs
)
select kind,public_asset_id,team_asset_id,node_id from checked where public_matches=1 and team_matches=1;
create function pg_temp.atlas_en_seed_remap(p_body text,p_node bigint,p_team bigint)
returns text language plpgsql set search_path to pg_catalog,public,pg_temp as $fn$
declare body text:=p_body; item text[]; mapped bigint; link record;
begin
  if body is null then return null; end if;
  for item in select distinct m from regexp_matches(body,
    '(data-atlas-embed="(code|media|file)"[[:space:]]+data-atlas-id=")([0-9]+)(")', 'gi') m
  loop
    select team_asset_id into mapped from pg_temp.atlas_en_seed_assets
      where kind=item[2] and public_asset_id=item[3]::bigint and node_id=p_node;
    if mapped is null then return null; end if;
    body:=replace(body,item[1]||item[3]||item[4],item[1]||'ATLAS_TMP_EN_SEED_'||mapped||item[4]);
  end loop;
  body:=replace(body,'data-atlas-id="ATLAS_TMP_EN_SEED_','data-atlas-id="');
  for link in select source_public_node_id,id from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=p_team and source_public_node_id is not null
  loop
    body:=regexp_replace(body,'href="(?:https://ftcprogrammingatlas[.]com)?/node/'||link.source_public_node_id||'(/[^"#? ]*)?"',
      format('href="/#team-%s-node-%s"',p_team,link.id),'g');
  end loop;
  body:=regexp_replace(body,'href="([^" ]*study-library[.]html[?][^"]*)"',
    format('href="\1&amp;team=%s"',p_team),'g');
  return body;
end
$fn$;
create temporary table atlas_en_seed_plan on commit drop as
select p.*, t.title ro_title,t.content ro_content,t.content_format,t.english_title old_en_title,t.english_content old_en_content,
  et.value new_en_title,pg_temp.atlas_en_seed_remap(ec.value,p.node_id,p.team_id) new_en_content,
  pg_temp.atlas_en_seed_remap(g.content,p.node_id,p.team_id)=t.content exact_ro_remap
from atlas_en_seed_pairs p
join public.atlas_team_nodes t on t.id=p.node_id and t.project_id=p.project_id and t.team_id=p.team_id
join public.atlas_nodes g on g.id=p.public_id and g.project_id=p.project_id
join public.atlas_translations et on et.project_id=p.project_id and et.entity_type='node' and et.entity_id=p.public_id and et.field_name='title' and et.language='en'
join public.atlas_translations ec on ec.project_id=p.project_id and ec.entity_type='node' and ec.entity_id=p.public_id and ec.field_name='content' and ec.language='en'
where ec.content_format is not distinct from t.content_format and nullif(btrim(et.value),'') is not null and nullif(btrim(ec.value),'') is not null;
do $guard$ begin
if (select count(*) from pg_temp.atlas_en_seed_plan where exact_ro_remap and new_en_content is not null)<>183 then raise exception 'Expected 183 exact matches';end if;
end $guard$;
update public.atlas_teams set documentation_language='bilingual' where project_id='ftc-main' and slug='infotronx-19119';
update public.atlas_team_nodes t
set english_title=case when nullif(btrim(t.english_title),'') is null then p.new_en_title else t.english_title end,
english_content=case when nullif(btrim(t.english_content),'') is null then p.new_en_content else t.english_content end,
english_source_hash=case when nullif(btrim(t.english_title),'') is null and nullif(btrim(t.english_content),'') is null
then md5(t.title||chr(31)||t.content_format||chr(31)||t.content) else t.english_source_hash end
from atlas_en_seed_plan p
where t.id=p.node_id and t.team_id=p.team_id and t.project_id=p.project_id and p.exact_ro_remap and p.new_en_content is not null
and (nullif(btrim(t.english_title),'') is null or nullif(btrim(t.english_content),'') is null)
and (t.title,t.content,t.content_format) is not distinct from (p.ro_title,p.ro_content,p.content_format);
update public.atlas_team_node_code_snippets t set english_title=case when nullif(btrim(t.english_title),'') is null then coalesce(te.value,t.english_title,'') else t.english_title end, english_description=case when nullif(btrim(t.english_description),'') is null then coalesce(de.value,t.english_description,'') else t.english_description end
from atlas_en_seed_assets a left join public.atlas_translations te on te.project_id='ftc-main' and te.entity_type='snippet' and te.entity_id=a.public_asset_id and te.field_name='title' and te.language='en' left join public.atlas_translations de on de.project_id='ftc-main' and de.entity_type='snippet' and de.entity_id=a.public_asset_id and de.field_name='description' and de.language='en'
where a.kind='code' and t.id=a.team_asset_id and t.node_id=a.node_id and t.project_id='ftc-main' and ((nullif(btrim(t.english_title),'') is null and te.value is not null) or (nullif(btrim(t.english_description),'') is null and de.value is not null));
update public.atlas_team_node_media t set english_title=case when nullif(btrim(t.english_title),'') is null then coalesce(te.value,t.english_title,'') else t.english_title end, english_caption=case when nullif(btrim(t.english_caption),'') is null then coalesce(de.value,t.english_caption,'') else t.english_caption end
from atlas_en_seed_assets a left join public.atlas_translations te on te.project_id='ftc-main' and te.entity_type='media' and te.entity_id=a.public_asset_id and te.field_name='title' and te.language='en' left join public.atlas_translations de on de.project_id='ftc-main' and de.entity_type='media' and de.entity_id=a.public_asset_id and de.field_name='caption' and de.language='en'
where a.kind='media' and t.id=a.team_asset_id and t.node_id=a.node_id and t.project_id='ftc-main' and ((nullif(btrim(t.english_title),'') is null and te.value is not null) or (nullif(btrim(t.english_caption),'') is null and de.value is not null));
do $post$ begin if (select count(*) from atlas_en_seed_plan p join public.atlas_team_nodes t on t.id=p.node_id and t.team_id=p.team_id and t.project_id=p.project_id where p.exact_ro_remap and p.new_en_content is not null and nullif(btrim(t.english_title),'') is not null and nullif(btrim(t.english_content),'') is not null and (t.title,t.content,t.content_format) is not distinct from (p.ro_title,p.ro_content,p.content_format) and (nullif(btrim(p.old_en_title),'') is null or t.english_title=p.old_en_title) and (nullif(btrim(p.old_en_content),'') is null or t.english_content=p.old_en_content))<>183 then raise exception 'Postcondition failed'; end if; end $post$;
commit;

begin;
alter table public.atlas_teams add column documentation_language text not null default 'bilingual' check(documentation_language in ('ro','bilingual'));
update public.atlas_teams set documentation_language='ro' where project_id='ftc-main' and slug='infotronx-19119' and team_number='19119';
alter table public.atlas_team_nodes
 add column english_title text not null default '',
 add column english_content text not null default '',
 add column english_source_hash text,
 add column english_current boolean generated always as (
  nullif(btrim(english_content),'') is not null and
  english_source_hash=md5(title||chr(31)||content_format||chr(31)||content)
 ) stored;
alter table public.atlas_team_node_code_snippets add column english_title text not null default '',add column english_description text not null default '';
alter table public.atlas_team_node_media add column english_title text not null default '',add column english_caption text not null default '';
-- Existing private-table RLS continues to protect every translation column.
create function public.atlas_seed_team_node_english(p_project_id text,p_team_id bigint,p_node_id bigint)
returns void language plpgsql security definer set search_path=pg_catalog,public as $seed$
declare v_node public.atlas_team_nodes%rowtype; v_source bigint; v_title text; v_body text; v_asset record; v_match text[]; v_target bigint; v_maps jsonb:='{}';v_caption text;v_description text;
begin
 if not exists(select 1 from public.atlas_teams where project_id=p_project_id and id=p_team_id and documentation_language='bilingual') then return;end if;
 select * into v_node from public.atlas_team_nodes where project_id=p_project_id and team_id=p_team_id and id=p_node_id for update;
 if v_node.id is null or v_node.source_public_node_id is null then return;end if;
 v_source:=v_node.source_public_node_id;
 select value into v_body from public.atlas_translations where project_id=p_project_id and entity_type='node' and entity_id=v_source and field_name='content' and language='en';
 if nullif(btrim(v_body),'') is null then return;end if;
 select value into v_title from public.atlas_translations where project_id=p_project_id and entity_type='node' and entity_id=v_source and field_name='title' and language='en';
 for v_asset in select * from public.atlas_node_code_snippets where project_id=p_project_id and node_id=v_source loop
  select id into v_target from public.atlas_team_node_code_snippets t where t.project_id=p_project_id and t.team_id=p_team_id and t.node_id=p_node_id and (t.language,t.title,t.description,t.code,t.sort_order) is not distinct from (v_asset.language,v_asset.title,v_asset.description,v_asset.code,v_asset.sort_order) order by id limit 1;
  if v_target is not null then
   v_maps:=v_maps||jsonb_build_object('code:'||v_asset.id,v_target);
   update public.atlas_team_node_code_snippets set english_title=coalesce((select value from public.atlas_translations where project_id=p_project_id and entity_type='snippet' and entity_id=v_asset.id and field_name='title' and language='en'),''),english_description=coalesce((select value from public.atlas_translations where project_id=p_project_id and entity_type='snippet' and entity_id=v_asset.id and field_name='description' and language='en'),'') where project_id=p_project_id and team_id=p_team_id and id=v_target;
  end if;
 end loop;
 for v_asset in select * from public.atlas_node_media where project_id=p_project_id and node_id=v_source loop
  select id into v_target from public.atlas_team_node_media t where t.project_id=p_project_id and t.team_id=p_team_id and t.node_id=p_node_id and (t.media_type,t.external_url,t.storage_path,t.title,t.caption,t.sort_order) is not distinct from (v_asset.media_type,v_asset.external_url,v_asset.storage_path,v_asset.title,v_asset.caption,v_asset.sort_order) order by id limit 1;
  if v_target is not null then
   v_maps:=v_maps||jsonb_build_object('media:'||v_asset.id,v_target);
   update public.atlas_team_node_media set english_title=coalesce((select value from public.atlas_translations where project_id=p_project_id and entity_type='media' and entity_id=v_asset.id and field_name='title' and language='en'),''),english_caption=coalesce((select value from public.atlas_translations where project_id=p_project_id and entity_type='media' and entity_id=v_asset.id and field_name='caption' and language='en'),'') where project_id=p_project_id and team_id=p_team_id and id=v_target;
  end if;
 end loop;
 for v_match in select distinct m from regexp_matches(v_body,'(<div[[:space:]]+data-atlas-embed="(code|media|file)"[[:space:]]+data-atlas-id="([0-9]+)"[^>]*>[[:space:]]*</div>)','gi') m loop
  v_target:=(v_maps->>(v_match[2]||':'||v_match[3]))::bigint;
  if v_target is null then
   -- Omitted code/files follow the copy options; source resources stay available in Global.
   v_body:=replace(v_body,v_match[1],'');
  else v_body:=replace(v_body,v_match[1],format('<div data-atlas-embed="%s" data-atlas-id="EN_COPY_%s"></div>',v_match[2],v_target));end if;
 end loop;
 v_body:=replace(v_body,'data-atlas-id="EN_COPY_','data-atlas-id="');
 for v_asset in select source_public_node_id,id from public.atlas_team_nodes where project_id=p_project_id and team_id=p_team_id and source_public_node_id is not null loop
  v_body:=regexp_replace(v_body,'href="(?:https://ftcprogrammingatlas[.]com)?/node/'||v_asset.source_public_node_id||'(/[^"#? ]*)?"',format('href="/#team-%s-node-%s"',p_team_id,v_asset.id),'g');
 end loop;
 v_body:=regexp_replace(v_body,'href="([^" ]*study-library[.]html[?][^"]*)"',format('href="\1&amp;team=%s"',p_team_id),'g');
 update public.atlas_team_nodes set english_title=coalesce(nullif(v_title,''),title),english_content=v_body,english_source_hash=md5(title||chr(31)||content_format||chr(31)||content) where project_id=p_project_id and team_id=p_team_id and id=p_node_id;
end $seed$;
revoke all on function public.atlas_seed_team_node_english(text,bigint,bigint) from public,anon,authenticated;
-- Preserve the established authorization, ownership and asset-copy implementation.
alter function public.atlas_copy_global_lessons(text,bigint,bigint,bigint[],text,boolean) rename to atlas_copy_global_lessons_base_ro;
revoke all on function public.atlas_copy_global_lessons_base_ro(text,bigint,bigint,bigint[],text,boolean) from public,anon,authenticated;
create function public.atlas_copy_global_lessons(p_project_id text,p_team_id bigint,p_department_id bigint,p_source_node_ids bigint[],p_title text default null,p_copy_code boolean default true)
returns jsonb language plpgsql security definer set search_path=pg_catalog,public as $copy$
declare v_result jsonb;v_pair record;
begin
 v_result:=public.atlas_copy_global_lessons_base_ro(p_project_id,p_team_id,p_department_id,p_source_node_ids,p_title,p_copy_code);
 for v_pair in select value from jsonb_each_text(v_result->'copied') loop
  perform public.atlas_seed_team_node_english(p_project_id,p_team_id,v_pair.value::bigint);
 end loop;
 return v_result;
end $copy$;
revoke all on function public.atlas_copy_global_lessons(text,bigint,bigint,bigint[],text,boolean) from public,anon;
grant execute on function public.atlas_copy_global_lessons(text,bigint,bigint,bigint[],text,boolean) to authenticated;
create function public.atlas_team_save_node_english(p_project_id text,p_team_id bigint,p_node_id bigint,p_title text,p_content text,p_expected_updated_at timestamptz)
returns jsonb language plpgsql security definer set search_path=pg_catalog,public as $save$
declare v_node public.atlas_team_nodes%rowtype;
begin
 if auth.uid() is null or p_project_id is distinct from 'ftc-main' then raise exception 'Atlas authentication required' using errcode='42501';end if;
 select * into v_node from public.atlas_team_nodes where project_id=p_project_id and team_id=p_team_id and id=p_node_id for update;
 if v_node.id is null or not public.can_edit_atlas_team_documentation(p_team_id,v_node.department_id) then raise exception 'Not allowed to translate this document' using errcode='42501';end if;
 if not exists(select 1 from public.atlas_teams where project_id=p_project_id and id=p_team_id and documentation_language='bilingual') then raise exception 'This Team Atlas uses Romanian documentation';end if;
 if v_node.updated_at is distinct from p_expected_updated_at then raise exception 'Document changed. Reload before saving the English version.' using errcode='40001';end if;
 if length(coalesce(p_title,''))>220 or length(coalesce(p_content,''))>2000000 then raise exception 'English document is too large';end if;
 update public.atlas_team_nodes set english_title=btrim(coalesce(p_title,'')),english_content=coalesce(p_content,''),english_source_hash=case when nullif(btrim(coalesce(p_content,'')),'') is null then null else md5(title||chr(31)||content_format||chr(31)||content) end where project_id=p_project_id and team_id=p_team_id and id=p_node_id returning * into v_node;
 return jsonb_build_object('id',v_node.id,'english_title',v_node.english_title,'english_content',v_node.english_content,'english_current',v_node.english_current,'updated_at',v_node.updated_at);
end $save$;
revoke all on function public.atlas_team_save_node_english(text,bigint,bigint,text,text,timestamptz) from public,anon;
grant execute on function public.atlas_team_save_node_english(text,bigint,bigint,text,text,timestamptz) to authenticated;
commit;

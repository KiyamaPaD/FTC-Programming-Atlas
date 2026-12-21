begin;
alter table public.atlas_team_node_files add column if not exists english_title text not null default '', add column if not exists english_description text not null default '';
CREATE OR REPLACE FUNCTION public.atlas_team_code_update_english(p_project_id text, p_team_id bigint, p_code_id bigint, p_title text, p_description text, p_expected_updated_at timestamp with time zone)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'public'
AS $function$
declare
  v_existing public.atlas_team_node_code_snippets%rowtype;
  v_department_id bigint;
begin
  if auth.uid() is null or p_project_id is distinct from 'ftc-main' then
    raise exception 'Atlas authentication required' using errcode='42501';
  end if;
  select a.* into v_existing
  from public.atlas_team_node_code_snippets a
  where a.project_id=p_project_id and a.team_id=p_team_id and a.id=p_code_id
  for update;
  if not found then
    raise exception 'Not allowed to edit this asset' using errcode='42501';
  end if;
  -- Match existing department-scoped editing permissions and lock the parent
  -- against a concurrent department move during authorization.
  select department_id into v_department_id
  from public.atlas_team_nodes
  where project_id=p_project_id and team_id=p_team_id and id=v_existing.node_id
  for share;
  if not found or not coalesce(public.can_edit_atlas_team_documentation(p_team_id,v_department_id),false) then
    raise exception 'Not allowed to edit this asset' using errcode='42501';
  end if;
  if not exists(select 1 from public.atlas_teams where project_id=p_project_id and id=p_team_id and documentation_language='bilingual') then
    raise exception 'This Team Atlas does not support English documentation';
  end if;
  if p_expected_updated_at is null or v_existing.updated_at is distinct from p_expected_updated_at then
    raise exception 'Asset changed. Reload before saving the English metadata.' using errcode='40001';
  end if;
  if char_length(coalesce(p_title,''))>160 or char_length(coalesce(p_description,''))>1200 then
    raise exception 'English metadata exceeds the maximum length' using errcode='22001';
  end if;
  update public.atlas_team_node_code_snippets
  set english_title=trim(coalesce(p_title,'')),
      english_description=coalesce(p_description,''),
      updated_at=clock_timestamp()
  where project_id=p_project_id and team_id=p_team_id and id=p_code_id
  returning * into v_existing;
  return to_jsonb(v_existing);
end
$function$
;
revoke all on function public.atlas_team_code_update_english(text,bigint,bigint,text,text,timestamptz) from public,anon;
grant execute on function public.atlas_team_code_update_english(text,bigint,bigint,text,text,timestamptz) to authenticated;
CREATE OR REPLACE FUNCTION public.atlas_team_file_update_english(p_project_id text, p_team_id bigint, p_file_id bigint, p_title text, p_description text, p_expected_updated_at timestamp with time zone)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'public'
AS $function$
declare
  v_existing public.atlas_team_node_files%rowtype;
  v_department_id bigint;
begin
  if auth.uid() is null or p_project_id is distinct from 'ftc-main' then
    raise exception 'Atlas authentication required' using errcode='42501';
  end if;
  select a.* into v_existing
  from public.atlas_team_node_files a
  where a.project_id=p_project_id and a.team_id=p_team_id and a.id=p_file_id
  for update;
  if not found then
    raise exception 'Not allowed to edit this asset' using errcode='42501';
  end if;
  -- Match existing department-scoped editing permissions and lock the parent
  -- against a concurrent department move during authorization.
  select department_id into v_department_id
  from public.atlas_team_nodes
  where project_id=p_project_id and team_id=p_team_id and id=v_existing.node_id
  for share;
  if not found or not coalesce(public.can_edit_atlas_team_documentation(p_team_id,v_department_id),false) then
    raise exception 'Not allowed to edit this asset' using errcode='42501';
  end if;
  if not exists(select 1 from public.atlas_teams where project_id=p_project_id and id=p_team_id and documentation_language='bilingual') then
    raise exception 'This Team Atlas does not support English documentation';
  end if;
  if p_expected_updated_at is null or v_existing.updated_at is distinct from p_expected_updated_at then
    raise exception 'Asset changed. Reload before saving the English metadata.' using errcode='40001';
  end if;
  if char_length(coalesce(p_title,''))>160 or char_length(coalesce(p_description,''))>1200 then
    raise exception 'English metadata exceeds the maximum length' using errcode='22001';
  end if;
  update public.atlas_team_node_files
  set english_title=coalesce(p_title,''),
      english_description=coalesce(p_description,''),
      updated_at=clock_timestamp()
  where project_id=p_project_id and team_id=p_team_id and id=p_file_id
  returning * into v_existing;
  return to_jsonb(v_existing);
end
$function$
;
revoke all on function public.atlas_team_file_update_english(text,bigint,bigint,text,text,timestamptz) from public,anon;
grant execute on function public.atlas_team_file_update_english(text,bigint,bigint,text,text,timestamptz) to authenticated;
CREATE OR REPLACE FUNCTION public.atlas_team_media_update_english(p_project_id text, p_team_id bigint, p_media_id bigint, p_title text, p_caption text, p_expected_updated_at timestamp with time zone)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'public'
AS $function$
declare
  v_existing public.atlas_team_node_media%rowtype;
  v_department_id bigint;
begin
  if auth.uid() is null or p_project_id is distinct from 'ftc-main' then
    raise exception 'Atlas authentication required' using errcode='42501';
  end if;
  select a.* into v_existing
  from public.atlas_team_node_media a
  where a.project_id=p_project_id and a.team_id=p_team_id and a.id=p_media_id
  for update;
  if not found then
    raise exception 'Not allowed to edit this asset' using errcode='42501';
  end if;
  select department_id into v_department_id
  from public.atlas_team_nodes
  where project_id=p_project_id and team_id=p_team_id and id=v_existing.node_id
  for share;
  if not found or not coalesce(public.can_edit_atlas_team_documentation(p_team_id,v_department_id),false) then
    raise exception 'Not allowed to edit this asset' using errcode='42501';
  end if;
  if not exists(select 1 from public.atlas_teams where project_id=p_project_id and id=p_team_id and documentation_language='bilingual') then
    raise exception 'This Team Atlas does not support English documentation';
  end if;
  if p_expected_updated_at is null or v_existing.updated_at is distinct from p_expected_updated_at then
    raise exception 'Asset changed. Reload before saving the English metadata.' using errcode='40001';
  end if;
  if char_length(coalesce(p_title,''))>160 or char_length(coalesce(p_caption,''))>1200 then
    raise exception 'English metadata exceeds the maximum length' using errcode='22001';
  end if;
  update public.atlas_team_node_media
  set english_title=coalesce(p_title,''),
      english_caption=coalesce(p_caption,''),
      updated_at=clock_timestamp()
  where project_id=p_project_id and team_id=p_team_id and id=p_media_id
  returning * into v_existing;
  return to_jsonb(v_existing);
end
$function$
;
revoke all on function public.atlas_team_media_update_english(text,bigint,bigint,text,text,timestamptz) from public,anon;
grant execute on function public.atlas_team_media_update_english(text,bigint,bigint,text,text,timestamptz) to authenticated;
commit;

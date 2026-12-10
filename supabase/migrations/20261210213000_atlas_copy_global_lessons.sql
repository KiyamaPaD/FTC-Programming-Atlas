begin;

create or replace function public.atlas_copy_global_lessons(
  p_project_id text, p_team_id bigint, p_department_id bigint,
  p_source_node_ids bigint[], p_title text default null, p_copy_code boolean default true
) returns jsonb
language plpgsql
security definer
set search_path = pg_catalog, public
as $copy$
declare
  source_node record;
  asset record;
  pair record;
  copied jsonb := '{}'::jsonb;
  skipped integer := 0;
  assets jsonb;
  legacy jsonb;
  match text[];
  mapped_id bigint;
  anchor_x numeric;
  anchor_y numeric;
  body text;
  has_source_assets boolean;
begin
  if auth.uid() is null or p_project_id is distinct from 'ftc-main' then
    raise exception 'Atlas authentication required' using errcode='42501';
  end if;
  if p_team_id is null or p_department_id is null then raise exception 'Choose a team and department'; end if;
  perform public.atlas_validate_team_documentation_department(p_project_id,p_team_id,p_department_id);
  if not public.can_edit_atlas_team_documentation(p_team_id,p_department_id) then
    raise exception 'Not allowed for this department' using errcode='42501';
  end if;
  if coalesce(cardinality(p_source_node_ids),0) not between 1 and 24
    or array_position(p_source_node_ids,null) is not null then
    raise exception 'Select between 1 and 24 public lessons';
  end if;
  if (select count(*) from public.atlas_nodes where project_id=p_project_id and id=any(p_source_node_ids))
    <> (select count(distinct id) from unnest(p_source_node_ids) as chosen(id)) then
    raise exception 'A selected public lesson is missing';
  end if;

  perform pg_advisory_xact_lock(hashtextextended(p_project_id||':copy-global:'||p_team_id::text,0));

  select coalesce(min(x),180),coalesce(max(y+coalesce(height,140))+140,160)
  into anchor_x,anchor_y
  from public.atlas_team_nodes where project_id=p_project_id and team_id=p_team_id
    and department_id=p_department_id;

  for source_node in select id,x,y from public.atlas_nodes
      where project_id=p_project_id and id=any(p_source_node_ids) order by array_position(p_source_node_ids,id)
  loop
    if exists (select 1 from public.atlas_team_nodes
      where project_id=p_project_id and team_id=p_team_id and source_public_node_id=source_node.id) then
      skipped := skipped+1;
      continue;
    end if;
    legacy := public.atlas_team_import_public_node(p_project_id,p_team_id,source_node.id,p_department_id,
      case when cardinality(p_source_node_ids)=1 then p_title end,false);
    mapped_id := (legacy#>>'{node,id}')::bigint;
    copied := copied||jsonb_build_object(source_node.id::text,mapped_id);
  end loop;

  -- Keep the layout within each source department, with separate bands for mixed selections.
  with placements as (
    select n.x,n.y,n.width,(copied->>n.id::text)::bigint target_id,
      coalesce((select min(d.department_id) from public.atlas_node_departments d
        where d.project_id=p_project_id and d.node_id=n.id),0) source_department
    from public.atlas_nodes n where n.project_id=p_project_id and copied ? n.id::text
  ), bounds as (
    select source_department,min(x) left_x,min(y) top_y,max(x+coalesce(width,300))-min(x)+140 span
    from placements group by source_department
  ), bands as (
    select *,coalesce(sum(span) over (order by source_department rows between unbounded preceding and 1 preceding),0) offset_x
    from bounds
  )
  update public.atlas_team_nodes n set x=anchor_x+b.offset_x+p.x-b.left_x,y=anchor_y+p.y-b.top_y
  from placements p join bands b using(source_department)
  where n.project_id=p_project_id and n.team_id=p_team_id and n.id=p.target_id;

  for source_node in
    select n.id,n.content,n.content_format,(copied->>n.id::text)::bigint as target_id
    from public.atlas_nodes n where n.project_id=p_project_id and copied ? n.id::text
  loop
    assets := '{}'::jsonb;
    if coalesce(p_copy_code,true) then
      for asset in select * from public.atlas_node_code_snippets
          where project_id=p_project_id and node_id=source_node.id order by sort_order,id
      loop
        insert into public.atlas_team_node_code_snippets(project_id,team_id,node_id,language,title,description,code,sort_order)
        values(p_project_id,p_team_id,source_node.target_id,asset.language,asset.title,asset.description,asset.code,asset.sort_order)
        returning id into mapped_id;
        assets := assets||jsonb_build_object('code:'||asset.id,mapped_id);
      end loop;
    end if;
    for asset in select * from public.atlas_node_media where project_id=p_project_id and node_id=source_node.id
        and external_url ~* '^https?://' order by sort_order,id
    loop
      insert into public.atlas_team_node_media(project_id,team_id,node_id,media_type,external_url,mime_type,file_size,title,caption,sort_order)
      values(p_project_id,p_team_id,source_node.target_id,asset.media_type,asset.external_url,asset.mime_type,asset.file_size,asset.title,asset.caption,asset.sort_order)
      returning id into mapped_id;
      assets := assets||jsonb_build_object('media:'||asset.id,mapped_id);
    end loop;
    insert into public.atlas_document_references(project_id,node_scope,team_id,team_node_id,title,url,source_type,note,is_primary,sort_order)
    select p_project_id,'team',p_team_id,source_node.target_id,title,url,source_type,note,is_primary,sort_order
    from public.atlas_document_references where project_id=p_project_id and node_scope='public' and public_node_id=source_node.id;

    body := coalesce(source_node.content,'');
    if source_node.content_format='html' then
      has_source_assets := false;
      for match in select distinct m from regexp_matches(body,
        '(<div[[:space:]]+data-atlas-embed="(code|media|file)"[[:space:]]+data-atlas-id="([0-9]+)"[^>]*>[[:space:]]*</div>)','gi') as m
      loop
        mapped_id := (assets->>(match[2]||':'||match[3]))::bigint;
        if mapped_id is not null then
          body := replace(body,match[1],format('<div data-atlas-embed="%s" data-atlas-id="ATLAS_COPY_%s"></div>',match[2],mapped_id));
        else
          body := replace(body,match[1],'');
          has_source_assets := has_source_assets or match[2] <> 'code';
        end if;
      end loop;
      body := replace(body,'data-atlas-id="ATLAS_COPY_','data-atlas-id="');
      for pair in select key,value from jsonb_each_text(copied) loop
        body := regexp_replace(body,
          'href="(https://ftcprogrammingatlas[.]com)?/node/'||pair.key||'(/[^"#? ]*)?"',
          'href="/#team-'||p_team_id||'-node-'||pair.value||'"','g');
      end loop;
      if has_source_assets or exists (select 1 from public.atlas_node_files
        where project_id=p_project_id and node_id=source_node.id) then
        body := body||format('<p><a href="/node/%s">Media și fișiere din lecția Global</a></p>',source_node.id);
      end if;
    end if;
    update public.atlas_team_nodes set content=body,
      source_snapshot=public.atlas_public_source_snapshot(p_project_id,source_node.id)
    where project_id=p_project_id and team_id=p_team_id and id=source_node.target_id;
  end loop;

  insert into public.atlas_team_edges(project_id,team_id,source_id,target_id,label)
  select p_project_id,p_team_id,(copied->>e.source_id::text)::bigint,(copied->>e.target_id::text)::bigint,e.label
  from public.atlas_edges e where e.project_id=p_project_id
    and copied ? e.source_id::text and copied ? e.target_id::text
  on conflict (project_id,team_id,source_id,target_id) do nothing;

  return jsonb_build_object('copied',copied,'skipped',skipped);
end;
$copy$;

revoke all on function public.atlas_copy_global_lessons(text,bigint,bigint,bigint[],text,boolean) from public, anon;
grant execute on function public.atlas_copy_global_lessons(text,bigint,bigint,bigint[],text,boolean) to authenticated;

commit;

-- A07: give Universal a complete introductory route without changing existing progress.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

do $apply$
declare
  department bigint;
  public_path bigint;
  team_path bigint;
  public_step bigint;
  team_step bigint;
  item record;
  inserted_count integer := 0;
  route_name constant text := 'FTC Rookie — de la prima întâlnire la alegerea departamentului';
  route_description constant text := 'Înțelege programul FIRST, robotul, meciul și concursul, apoi explorează sezonul curent și alege departamentul. Lecțiile rămân accesibile independent.';
begin
  select d.id into strict department from public.atlas_departments d
    join public.atlas_team_departments td on td.project_id=d.project_id and td.department_id=d.id and td.team_id=1
    where d.project_id='ftc-main' and d.slug='universal' and d.is_active;

  if exists(select 1 from public.atlas_roadmaps where project_id='ftc-main' and slug='ftc-rookie') then
    if not exists(
      select 1 from public.atlas_roadmaps r
      join public.atlas_global_publication_map p on p.project_id=r.project_id and p.source_team_id=1
        and p.entity_kind='roadmap' and p.public_id=r.id
      join public.atlas_team_roadmaps t on t.project_id=p.project_id and t.team_id=1 and t.id=p.source_id
      where r.project_id='ftc-main' and r.slug='ftc-rookie' and r.department_id=department and t.department_id=department
    ) then raise exception 'Conflicting FTC Rookie roadmap'; end if;
    return;
  end if;
  if exists(select 1 from public.atlas_team_roadmaps where project_id='ftc-main' and team_id=1 and title=route_name)
  then raise exception 'Conflicting InfotronX FTC Rookie roadmap'; end if;

  insert into public.atlas_roadmaps(project_id,title,slug,description,department_id,is_active,sort_order)
    values('ftc-main',route_name,'ftc-rookie',route_description,department,true,10) returning id into public_path;
  insert into public.atlas_team_roadmaps(project_id,team_id,title,description,department_id,is_active,sort_order)
    values('ftc-main',1,route_name,route_description,department,true,10) returning id into team_path;

  insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
    values('ftc-main',1,'roadmap',team_path,public_path);

  for item in
    select n.id as public_node,t.id as team_node,m.position,m.note,m.optional
    from (values
      (999030,1,'Începe cu scopul FIRST și rolurile din echipă.',false),
      (999584,2,'Învață să găsești regula relevantă și revizia oficială.',false),
      (999585,3,'Identifică mecanismele și interfețele robotului.',false),
      (999586,4,'Urmărește semnalul de la Driver Station la actuatori.',false),
      (999587,5,'Recunoaște fazele meciului și rolurile Drive Team.',false),
      (999588,6,'Pregătește participarea la eveniment și verificările pre-match.',false),
      (999589,7,'Explorează sezonul BIOBUZZ. Apoi alege Programming, CAD & Mechanical, Public Relations sau Fundraising în funcție de rol. Verifică ce lecții sunt publicate în departament.',true)
    ) m(node_id,position,note,optional)
      join public.atlas_nodes n on n.project_id='ftc-main' and n.id=m.node_id
      join public.atlas_node_departments j on j.project_id=n.project_id and j.node_id=n.id and j.department_id=department
      join public.atlas_team_nodes t on t.project_id=n.project_id and t.team_id=1
        and t.source_public_node_id=n.id and t.department_id=department
    order by m.position
  loop
    insert into public.atlas_roadmap_steps(project_id,roadmap_id,node_id,position,note,is_optional)
      values('ftc-main',public_path,item.public_node,item.position,item.note,item.optional) returning id into public_step;
    insert into public.atlas_team_roadmap_steps(project_id,team_id,roadmap_id,node_id,position,note,is_optional)
      values('ftc-main',1,team_path,item.team_node,item.position,item.note,item.optional) returning id into team_step;
    insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
      values('ftc-main',1,'step',team_step,public_step);
    inserted_count := inserted_count + 1;
  end loop;

  if inserted_count <> 7 then raise exception 'Missing or duplicate Universal lessons'; end if;
end
$apply$;

commit;

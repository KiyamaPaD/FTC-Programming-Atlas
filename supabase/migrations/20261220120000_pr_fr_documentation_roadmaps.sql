begin;
select pg_advisory_xact_lock(hashtext('ftc-main:pr-fr-documentation-roadmaps'));
do $routes$
declare route record; global_route bigint; team_route bigint; lesson bigint; idx integer; team_node bigint;
begin
 for route in select * from (values
 ('pr-communication-documentation','PR în FTC — documentare, design și comunicare','FTC PR — Documentation, Design and Communication','Parcurs prin organizarea PR, portofoliu, comunicare, design, print, video și outreach.','Documentation covering PR coordination, portfolios, communication, design, print, video and outreach.',5,70,array[999764,999765,999766,999767,999779,999768,999769,999776]::bigint[]),
 ('fundraising-sponsor-relationships','FR în FTC — sponsori și relații de colaborare','FTC Fundraising — Sponsors and Partnerships','Parcurs prin definirea nevoii, contactarea partenerilor, CRM, acorduri și documentarea relației.','Documentation covering needs, partner conversations, sponsor CRM, agreements and relationship records.',4,71,array[999770,999771,999772,999773,999777]::bigint[])
 ) r(slug,title,en_title,description,en_description,department_id,sort_order,node_ids) loop
  if exists(select 1 from public.atlas_roadmaps where project_id='ftc-main' and slug=route.slug) then raise exception 'Roadmap already exists: %',route.slug;end if;
  if exists(select 1 from public.atlas_team_roadmaps where project_id='ftc-main' and team_id=1 and title=route.title) then raise exception 'Team roadmap already exists';end if;
  insert into public.atlas_roadmaps(project_id,title,slug,description,department_id,sort_order,is_active) values('ftc-main',route.title,route.slug,route.description,route.department_id,route.sort_order,true) returning id into global_route;
  insert into public.atlas_translations(project_id,entity_type,entity_id,field_name,language,value) values ('ftc-main','roadmap',global_route,'title','en',route.en_title),('ftc-main','roadmap',global_route,'description','en',route.en_description);
  insert into public.atlas_team_roadmaps(project_id,team_id,title,description,department_id,sort_order,is_active,created_by) values('ftc-main',1,route.title,route.description,route.department_id,route.sort_order,true,(select created_by from public.atlas_teams where project_id='ftc-main' and id=1)) returning id into team_route;
  idx:=0;
  foreach lesson in array route.node_ids loop
   idx:=idx+1;
   select id into team_node from public.atlas_team_nodes where project_id='ftc-main' and team_id=1 and source_public_node_id=lesson;
   if team_node is null then raise exception 'Missing team lesson %',lesson;end if;
   insert into public.atlas_roadmap_steps(project_id,roadmap_id,node_id,position,note,is_optional) values('ftc-main',global_route,lesson,idx,'',false);
   insert into public.atlas_team_roadmap_steps(project_id,team_id,roadmap_id,node_id,position,note,is_optional) values('ftc-main',1,team_route,team_node,idx,'',false);
  end loop;
 end loop;
end $routes$;
commit;

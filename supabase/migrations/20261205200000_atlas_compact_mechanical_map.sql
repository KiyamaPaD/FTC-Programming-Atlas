-- Keep the CAD & Mechanical map compact in Global and InfotronX.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table cad_map_positions (
  title text primary key, column_no integer, row_no integer
) on commit drop;

insert into cad_map_positions values
  ('Atelierul FTC — scule, siguranță și buget',0,2),
  ('Bride, adezivi și căruciorul robotului',0,3),
  ('Atelier de cabluri — sertizare, lipire și verificare',0,1),
  ('Șublerul, măsurarea și toleranțele',1,2),
  ('Șuruburi, piulițe, șaibe și strângere',2,1),
  ('Tablă, profile, imprimare 3D și fabricație',2,3),
  ('Materiale industriale și fabricația structurii',2,4),
  ('goBILDA, REV DUO și piesele mecanice FTC',3,1),
  ('CAD parametric — schiță, cote și prima piesă',3,3),
  ('Axe, rulmenți, roți dințate, curele și lanț',4,1),
  ('Angrenaje, profile de curea și PTO',4,0),
  ('Ansambluri CAD — mates, cursă și interferențe',4,3),
  ('Glisiere FTC — MiSUMI, Viper, șnur și curea',4,4),
  ('Șasiu, braț, lift și intake — proiectare mecanică',5,1),
  ('Din CAD în atelier — desen, BOM și prima piesă',5,3),
  ('Teren BIOBUZZ — montaj, toleranțe și probe de autonomie',5,4),
  ('Flywheel, hood și turelă — configurații mecanice',6,0),
  ('Șasiu custom — cadru în H, rigiditate și vibrații',6,1),
  ('Clești, intake activ și sortare',6,2);

create temporary table cad_map_nodes on commit drop as
select n.id as public_id, t.id as team_node_id, p.title,
  300 + 445*p.column_no as x, 500 + 245*p.row_no as y
from cad_map_positions p
join public.atlas_nodes n on n.project_id='ftc-main' and n.title=p.title
join public.atlas_node_departments j on j.project_id=n.project_id and j.node_id=n.id
join public.atlas_departments d on d.project_id=j.project_id and d.id=j.department_id
  and d.slug='cad-mechanical' and d.is_active
join public.atlas_team_nodes t on t.project_id=n.project_id and t.team_id=1
  and t.source_public_node_id=n.id and t.department_id=d.id;

do $check$
begin
  if (select count(*) from cad_map_nodes) <> (select count(*) from cad_map_positions)
     or (select count(distinct public_id) from cad_map_nodes) <> (select count(*) from cad_map_nodes)
     or (select count(distinct team_node_id) from cad_map_nodes) <> (select count(*) from cad_map_nodes)
  then raise exception 'Missing or conflicting CAD Mechanical map nodes'; end if;
end
$check$;

update public.atlas_nodes n set x=m.x,y=m.y
from cad_map_nodes m
where n.project_id='ftc-main' and n.id=m.public_id and (n.x,n.y) is distinct from (m.x,m.y);

update public.atlas_team_nodes n set x=m.x,y=m.y
from cad_map_nodes m
where n.project_id='ftc-main' and n.team_id=1 and n.id=m.team_node_id
  and (n.x,n.y) is distinct from (m.x,m.y);

create temporary table cad_map_edge_routes on commit drop as
select e.id as public_edge, t.id as team_edge,
  jsonb_build_array(jsonb_build_object(
    'x', (a.x+a.width/2+b.x+b.width/2)/2,
    'y', (a.y+a.height/2+b.y+b.height/2)/2
  )) as public_points,
  jsonb_build_array(jsonb_build_object(
    'x', (ta.x+ta.width/2+tb.x+tb.width/2)/2,
    'y', (ta.y+ta.height/2+tb.y+tb.height/2)/2
  )) as team_points,
  case when e.label <> 'atelier practic' then e.label else
    case dst.title
      when 'Bride, adezivi și căruciorul robotului' then 'bride și transport'
      when 'Atelier de cabluri — sertizare, lipire și verificare' then 'sertizează cabluri'
      when 'Materiale industriale și fabricația structurii' then 'fabrică structura'
      when 'Angrenaje, profile de curea și PTO' then 'alege transmisia'
      when 'Glisiere FTC — MiSUMI, Viper, șnur și curea' then 'montează liftul'
      when 'Flywheel, hood și turelă — configurații mecanice' then 'flywheel și turelă'
      when 'Șasiu custom — cadru în H, rigiditate și vibrații' then 'proiectează șasiul'
      when 'Clești, intake activ și sortare' then 'proiectează intake-ul'
      when 'Teren BIOBUZZ — montaj, toleranțe și probe de autonomie' then 'verifică terenul'
      else e.label
    end
  end as edge_label
from public.atlas_edges e
join cad_map_nodes src on src.public_id=e.source_id
join cad_map_nodes dst on dst.public_id=e.target_id
join public.atlas_nodes a on a.project_id=e.project_id and a.id=src.public_id
join public.atlas_nodes b on b.project_id=e.project_id and b.id=dst.public_id
join public.atlas_global_publication_map p on p.project_id=e.project_id and p.source_team_id=1
  and p.entity_kind='edge' and p.public_id=e.id
join public.atlas_team_edges t on t.project_id=p.project_id and t.team_id=1 and t.id=p.source_id
  and t.source_id=src.team_node_id and t.target_id=dst.team_node_id
join public.atlas_team_nodes ta on ta.project_id=t.project_id and ta.team_id=1 and ta.id=t.source_id
join public.atlas_team_nodes tb on tb.project_id=t.project_id and tb.team_id=1 and tb.id=t.target_id
where e.project_id='ftc-main';

do $check$
begin
  if (select count(*) from cad_map_edge_routes) <> 19
  then raise exception 'Missing or conflicting CAD Mechanical relations'; end if;
end
$check$;

update public.atlas_edges e
set control_x=null,control_y=null,control_points=r.public_points,label=r.edge_label
from cad_map_edge_routes r
where e.project_id='ftc-main' and e.id=r.public_edge
  and (e.control_x is not null or e.control_y is not null
     or (e.control_points,e.label) is distinct from (r.public_points,r.edge_label));

update public.atlas_team_edges e
set control_x=null,control_y=null,control_points=r.team_points,label=r.edge_label
from cad_map_edge_routes r
where e.project_id='ftc-main' and e.team_id=1 and e.id=r.team_edge
  and (e.control_x is not null or e.control_y is not null
     or (e.control_points,e.label) is distinct from (r.team_points,r.edge_label));

commit;

-- A04/A08: classify missing topics and make existing and interdisciplinary paths readable.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_taxonomy (
  node_id bigint primary key, previous_category bigint, slug text not null,
  apply_team_category boolean not null default false
) on commit drop;

create temporary table mechanical_taxa (
  slug text primary key, name text not null, sort_order integer not null
) on commit drop;

insert into mechanical_taxa values
  ('workshop-assembly', 'Atelier, măsurare și asamblare', 27),
  ('materials-fabrication', 'Materiale și fabricație', 28),
  ('cad-design', 'Proiectare CAD', 29),
  ('mechanical-transmission', 'Transmisii și mișcare liniară', 30),
  ('mechanism-design', 'Șasiuri și mecanisme', 31);

insert into audit_taxonomy(node_id,previous_category,slug,apply_team_category) values
  (999469, null, 'general-ftc-programming', 'false'),
  (999531, null, 'general-ftc-programming', 'false'),
  (999532, null, 'general-ftc-programming', 'false'),
  (999533, null, 'general-ftc-programming', 'false'),
  (999526, null, 'ftc-sdk', 'false'),
  (999527, null, 'ftc-sdk', 'false'),
  (999529, null, 'ftc-sdk', 'false'),
  (999535, null, 'ftc-sdk', 'false'),
  (999470, null, 'java-oop', 'false'),
  (999547, null, 'java-oop', 'false'),
  (999548, null, 'java-oop', 'false'),
  (999549, null, 'java-oop', 'false'),
  (999550, null, 'java-oop', 'false'),
  (999528, null, 'hardware-configuration', 'false'),
  (999485, null, 'motors-servos', 'false'),
  (999511, null, 'motors-servos', 'false'),
  (999507, null, 'motors-servos', 'false'),
  (999508, null, 'motors-servos', 'false'),
  (999499, null, 'sensors', 'false'),
  (999500, null, 'sensors', 'false'),
  (999571, null, 'sensors', 'false'),
  (999576, null, 'sensors', 'false'),
  (999479, null, 'teleop-gamepad', 'false'),
  (999506, null, 'control-loops', 'false'),
  (999509, null, 'control-loops', 'false'),
  (999510, null, 'control-loops', 'false'),
  (999520, null, 'control-loops', 'false'),
  (999521, null, 'control-loops', 'false'),
  (999522, null, 'control-loops', 'false'),
  (999557, null, 'control-loops', 'false'),
  (999558, null, 'control-loops', 'false'),
  (999559, null, 'control-loops', 'false'),
  (999561, null, 'control-loops', 'false'),
  (999695, null, 'control-loops', 'false'),
  (999489, null, 'localization-odometry', 'false'),
  (999496, null, 'localization-odometry', 'false'),
  (999498, null, 'localization-odometry', 'false'),
  (999505, null, 'localization-odometry', 'false'),
  (999552, null, 'localization-odometry', 'false'),
  (999553, null, 'localization-odometry', 'false'),
  (999554, null, 'localization-odometry', 'false'),
  (999555, null, 'localization-odometry', 'false'),
  (999556, null, 'localization-odometry', 'false'),
  (999562, null, 'localization-odometry', 'false'),
  (999563, null, 'localization-odometry', 'false'),
  (999564, null, 'localization-odometry', 'false'),
  (999565, null, 'localization-odometry', 'false'),
  (999566, null, 'localization-odometry', 'false'),
  (999696, null, 'localization-odometry', 'false'),
  (999539, null, 'ftclib', 'false'),
  (999501, null, 'vision-opencv', 'false'),
  (999502, null, 'vision-opencv', 'false'),
  (999504, null, 'vision-opencv', 'false'),
  (999568, null, 'vision-opencv', 'false'),
  (999693, null, 'vision-opencv', 'false'),
  (999694, null, 'vision-opencv', 'false'),
  (999503, null, 'apriltag', 'false'),
  (999567, null, 'apriltag', 'false'),
  (999484, null, 'dashboard-telemetry', 'false'),
  (999534, null, 'dashboard-telemetry', 'false'),
  (999481, null, 'state-machines', 'false'),
  (999570, null, 'state-machines', 'false'),
  (999480, null, 'command-architecture', 'false'),
  (999536, null, 'command-architecture', 'false'),
  (999537, null, 'command-architecture', 'false'),
  (999538, null, 'command-architecture', 'false'),
  (999540, null, 'command-architecture', 'false'),
  (999493, null, 'debugging-troubleshooting', 'false'),
  (999530, null, 'debugging-troubleshooting', 'false'),
  (999572, null, 'debugging-troubleshooting', 'false'),
  (999574, null, 'debugging-troubleshooting', 'false'),
  (999494, null, 'testing-simulation', 'false'),
  (999495, null, 'testing-simulation', 'false'),
  (999515, null, 'testing-simulation', 'false'),
  (999525, null, 'testing-simulation', 'false'),
  (999560, null, 'testing-simulation', 'false'),
  (999569, null, 'testing-simulation', 'false'),
  (999490, null, 'performance-reliability', 'false'),
  (999491, null, 'performance-reliability', 'false'),
  (999492, null, 'performance-reliability', 'false'),
  (999512, null, 'performance-reliability', 'false'),
  (999514, null, 'performance-reliability', 'false'),
  (999524, null, 'performance-reliability', 'false'),
  (999551, null, 'performance-reliability', 'false'),
  (999577, null, 'performance-reliability', 'false'),
  (999513, null, 'competition-workflow', 'false'),
  (999588, null, 'competition-workflow', 'false'),
  (999030, null, 'ftc-fundamentals', 'false'),
  (999584, null, 'ftc-fundamentals', 'false'),
  (999585, null, 'ftc-fundamentals', 'false'),
  (999586, null, 'ftc-fundamentals', 'false'),
  (999587, null, 'ftc-fundamentals', 'false'),
  (999589, null, 'ftc-fundamentals', 'false'),
  (999707, 26, 'workshop-assembly', 'true'),
  (999708, 26, 'workshop-assembly', 'true'),
  (999709, 26, 'workshop-assembly', 'true'),
  (999711, 26, 'workshop-assembly', 'true'),
  (999726, 26, 'workshop-assembly', 'true'),
  (999727, 26, 'workshop-assembly', 'true'),
  (999710, 26, 'materials-fabrication', 'true'),
  (999716, 26, 'materials-fabrication', 'true'),
  (999728, 26, 'materials-fabrication', 'true'),
  (999712, 26, 'cad-design', 'true'),
  (999714, 26, 'cad-design', 'true'),
  (999713, 26, 'mechanical-transmission', 'true'),
  (999729, 26, 'mechanical-transmission', 'true'),
  (999730, 26, 'mechanical-transmission', 'true'),
  (999715, 26, 'mechanism-design', 'true'),
  (999731, 26, 'mechanism-design', 'true'),
  (999732, 26, 'mechanism-design', 'true'),
  (999734, 26, 'mechanism-design', 'true'),
  (999733, 26, 'competition-workflow', 'true');

insert into public.atlas_categories(project_id, name, slug, sort_order, is_active)
select 'ftc-main', name, slug, sort_order, true from mechanical_taxa
on conflict (project_id,slug) do nothing;

insert into public.atlas_team_categories(project_id, team_id, name, slug, sort_order, is_active)
select 'ftc-main', 1, name, slug, sort_order, true from mechanical_taxa
on conflict (project_id,team_id,slug) do nothing;


create temporary table taxonomy_targets on commit drop as
select p.node_id,p.previous_category,p.slug,p.apply_team_category,
  n.category_id as live_category, t.id as team_node_id,
  t.category_id as legacy_team_category,t.team_category_id as live_team_category,
  c.id as global_category,tc.id as team_category
from audit_taxonomy p
join public.atlas_nodes n on n.project_id='ftc-main' and n.id=p.node_id
join public.atlas_team_nodes t on t.project_id=n.project_id and t.team_id=1
  and t.source_public_node_id=n.id
join public.atlas_categories c on c.project_id=n.project_id and c.slug=p.slug and c.is_active
left join public.atlas_team_categories tc on tc.project_id=n.project_id and tc.team_id=1
  and tc.slug=p.slug and tc.is_active;

do $guard$
begin
  if (select count(*) from taxonomy_targets) <> (select count(*) from audit_taxonomy)
     or exists(select 1 from taxonomy_targets where
       (live_category is distinct from previous_category and live_category is distinct from global_category)
       or (apply_team_category and (team_category is null
         or (live_team_category is not null and live_team_category <> team_category)
         or (legacy_team_category is distinct from previous_category
             and legacy_team_category is distinct from global_category))))
  then raise exception 'Taxonomy baseline changed. Review the current categories.'; end if;
end
$guard$;

update public.atlas_nodes n set category_id=t.global_category
from taxonomy_targets t
where n.project_id='ftc-main' and n.id=t.node_id
  and n.category_id is not distinct from t.previous_category;

-- Team-only taxonomy remains intact. Only the shared Mechanical catalog is reconciled.
update public.atlas_team_nodes n
set category_id=t.global_category, team_category_id=t.team_category,
    source_snapshot=case when n.source_snapshot->>'category_slug'='ftc-fundamentals'
      then jsonb_set(n.source_snapshot,'{category_slug}',to_jsonb(t.slug),false)
      else n.source_snapshot end
from taxonomy_targets t
where n.project_id='ftc-main' and n.team_id=1 and n.id=t.team_node_id
  and t.apply_team_category and (n.category_id,n.team_category_id)
    is distinct from (t.global_category,t.team_category);

create temporary table audit_edge_labels (
  edge_id bigint primary key, source_id bigint not null, target_id bigint not null,
  previous_label text, label text not null
) on commit drop;

insert into audit_edge_labels values
  (462, 999032, 999470, '', 'Java de bază'),
  (463, 999032, 999469, '', 'pregătește IDE'),
  (464, 999469, 999493, '', 'verifică hubul'),
  (465, 999469, 999513, '', 'trimite un PR'),
  (466, 999469, 999531, '', 'configurează buildul'),
  (467, 999470, 999480, '', 'separă subsistemele'),
  (468, 999470, 999471, '', 'scrie un OpMode'),
  (470, 999566, 999527, '', 'tipuri de poziție'),
  (474, 999521, 999507, '', 'măsoară inerția'),
  (475, 999476, 999492, '', 'validează datele'),
  (476, 999476, 999484, '', 'afișează datele'),
  (477, 999480, 999535, '', 'alege biblioteci'),
  (478, 999480, 999481, '', 'modelează stări'),
  (479, 999481, 999514, '', 'limitează defectele'),
  (480, 999481, 999570, '', 'organizează intake-ul'),
  (481, 999483, 999490, '', 'caută căderi de tensiune'),
  (482, 999479, 999566, '', 'deduce cinematica'),
  (483, 999494, 999569, '', 'testează offline'),
  (484, 999482, 999518, '', 'compară controlere'),
  (485, 999482, 999516, '', 'limitează variația'),
  (486, 999482, 999486, '', 'adaugă feedforward'),
  (487, 999523, 999522, '', 'filtrează derivata'),
  (488, 999486, 999487, '', 'tratează saturația'),
  (489, 999524, 999551, '', 'controlează jitterul'),
  (490, 999506, 999520, '', 'verifică geometria'),
  (491, 999487, 999495, '', 'măsoară răspunsul'),
  (492, 999487, 999523, '', 'reglează ponderile'),
  (493, 999528, 999571, '', 'citește beam-break'),
  (494, 999488, 999506, '', 'reglează turația'),
  (495, 999495, 999560, '', 'identifică modelul'),
  (496, 999495, 999519, '', 'profilează referința'),
  (497, 999485, 999488, '', 'convertește ticks/s'),
  (498, 999485, 999489, '', 'estimează poziția'),
  (499, 999520, 999521, '', 'explică inerția'),
  (500, 999526, 999529, '', 'aprofundează Lynx'),
  (501, 999513, 999515, '', 'documentează dovezile'),
  (502, 999532, 999533, '', 'testează hot reload'),
  (503, 999533, 999534, '', 'alege dashboardul'),
  (504, 999505, 999552, '', 'modelează estimarea'),
  (505, 999509, 999510, '', 'decide când lansezi'),
  (506, 999529, 999491, '', 'folosește cache-ul'),
  (507, 999491, 999524, '', 'măsoară bucla'),
  (508, 999490, 999526, '', 'citește tensiunea'),
  (509, 999484, 999494, '', 'înregistrează date'),
  (510, 999493, 999530, '', 'interpretează loguri'),
  (511, 999535, 999536, '', 'alege arhitectura'),
  (512, 999551, 999547, '', 'separă lucrul în fire'),
  (513, 999555, 999556, '', 'filtrează observațiile'),
  (514, 999471, 999472, '', 'mapează hardware-ul'),
  (515, 999471, 999476, '', 'raportează starea'),
  (516, 999471, 999475, '', 'citește gamepadul'),
  (517, 999472, 999477, '', 'configurează senzori'),
  (518, 999472, 999474, '', 'configurează servo'),
  (519, 999472, 999473, '', 'configurează motoare'),
  (520, 999472, 999483, '', 'verifică porturile'),
  (521, 999473, 999479, '', 'coordonează roțile'),
  (522, 999473, 999482, '', 'reglează motorul'),
  (523, 999473, 999485, '', 'măsoară rotația'),
  (524, 999474, 999511, '', 'configurează Axon'),
  (525, 999477, 999504, '', 'procesează imagini'),
  (526, 999477, 999501, '', 'configurează Limelight'),
  (527, 999477, 999499, '', 'configurează HuskyLens'),
  (528, 999477, 999528, '', 'accesează I/O'),
  (529, 999477, 999478, '', 'măsoară orientarea'),
  (530, 999499, 999500, '', 'confirmă detecția'),
  (531, 999507, 999508, '', 'măsoară recuperarea'),
  (532, 999489, 999496, '', 'adaugă Pinpoint'),
  (533, 999539, 999540, '', 'compară frameworkuri'),
  (535, 999537, 999538, '', 'compară NextFTC'),
  (537, 999501, 999502, '', 'validează rezultatele'),
  (540, 999508, 999509, '', 'aplică pragul READY'),
  (541, 999549, 999550, '', 'coordonează workerii'),
  (542, 999552, 999553, '', 'începe cu filtrul simplu'),
  (543, 999553, 999554, '', 'modelează incertitudinea'),
  (544, 999554, 999555, '', 'extinde la modele neliniare'),
  (545, 999516, 999517, '', 'limitează curentul'),
  (546, 999531, 999532, '', 'rezolvă dependențele'),
  (547, 999558, 999561, '', 'compară strategiile'),
  (548, 999556, 999562, '', 'extinde la cartografiere'),
  (549, 999557, 999559, '', 'prezice stările'),
  (550, 999557, 999558, '', 'penalizează abaterea'),
  (551, 999536, 999539, '', 'aplică FTCLib'),
  (552, 999536, 999537, '', 'aplică Ivy'),
  (553, 999560, 999557, '', 'construiește modelul'),
  (554, 999510, 999525, '', 'calibrează cadența'),
  (555, 999517, 999512, '', 'detectează blocajul'),
  (556, 999562, 999563, '', 'asociază repere'),
  (557, 999563, 999564, '', 'corectează deriva'),
  (558, 999547, 999548, '', 'protejează starea'),
  (559, 999548, 999549, '', 'coordonează accesul'),
  (560, 999503, 999567, '', 'grupează taguri'),
  (561, 999567, 999505, '', 'fuzionează măsurări'),
  (562, 999564, 999565, '', 'evaluează utilitatea'),
  (563, 999504, 999503, '', 'interpretează poziția'),
  (564, 999504, 999568, '', 'măsoară latența'),
  (565, 999577, 999572, '', 'interpretează stările'),
  (566, 999572, 999573, '', 'diagnostichează Hubul'),
  (567, 999572, 999574, '', 'verifică legătura'),
  (568, 999574, 999575, '', 'caută descărcări ESD'),
  (570, 999471, 999577, '', 'testează reluarea'),
  (706, 999709, 999711, 'montează piesele de kit', 'kit FTC'),
  (707, 999711, 999713, 'transmite mișcarea', 'transmisie'),
  (708, 999713, 999715, 'construiește mecanismul', 'mecanisme'),
  (710, 999710, 999712, 'proiectează piesa', 'model CAD'),
  (711, 999712, 999714, 'modelează mișcarea', 'ansamblu'),
  (712, 999714, 999716, 'predă fabricației', 'fabricație'),
  (729, 999715, 999732, 'proiectează șasiul', 'șasiu în H');

create temporary table edge_label_targets on commit drop as
select p.*,e.label as global_label,te.id as team_edge_id,te.label as team_label
from audit_edge_labels p
join public.atlas_edges e on e.project_id='ftc-main' and e.id=p.edge_id
  and e.source_id=p.source_id and e.target_id=p.target_id
join public.atlas_global_publication_map ep on ep.project_id=e.project_id and ep.source_team_id=1
  and ep.entity_kind='edge' and ep.public_id=e.id
join public.atlas_team_nodes a on a.project_id=e.project_id and a.team_id=1 and a.source_public_node_id=e.source_id
join public.atlas_team_nodes b on b.project_id=e.project_id and b.team_id=1 and b.source_public_node_id=e.target_id
join public.atlas_team_edges te on te.project_id=e.project_id and te.team_id=1 and te.id=ep.source_id
  and te.source_id=a.id and te.target_id=b.id;

do $guard$
begin
  if (select count(*) from edge_label_targets) <> (select count(*) from audit_edge_labels)
     or exists(select 1 from edge_label_targets where
       (global_label is distinct from previous_label and global_label is distinct from label)
       or (team_label is distinct from previous_label and team_label is distinct from label))
  then raise exception 'Edge labels changed. Review the current Global and Team labels.'; end if;
end
$guard$;

update public.atlas_edges e set label=t.label
from edge_label_targets t
where e.project_id='ftc-main' and e.id=t.edge_id and e.label is distinct from t.label;

update public.atlas_team_edges e set label=t.label
from edge_label_targets t
where e.project_id='ftc-main' and e.team_id=1 and e.id=t.team_edge_id and e.label is distinct from t.label;

create temporary table audit_new_edges (
  source_id bigint not null,target_id bigint not null,label text not null,
  control_points jsonb not null default '[]',primary key(source_id,target_id)
) on commit drop;

insert into audit_new_edges(source_id,target_id,label) values
  (999483, 999727, 'probează cablurile'),
  (999521, 999734, 'aplică inerția'),
  (999589, 999733, 'montează terenul'),
  (999713, 999730, 'antrenează'),
  (999730, 999576, 'configurează limitele'),
  (999731, 999512, 'detectează blocajul'),
  (999732, 999479, 'modelează roțile'),
  (999733, 999591, 'testează autonomia'),
  (999734, 999525, 'calibrează lansarea');

-- Keep the transmission-to-lift edge in the corridor beside the CAD assemblies.
update audit_new_edges set control_points='[{"x":2477.5,"y":950},{"x":2477.5,"y":1400}]'
where source_id=999713 and target_id=999730;

do $add_edges$
declare
  edge record;
  global_edge_id bigint;
  team_edge_id bigint;
begin
  for edge in select p.*, a.id as team_source,b.id as team_target
    from audit_new_edges p
    left join public.atlas_team_nodes a on a.project_id='ftc-main' and a.team_id=1 and a.source_public_node_id=p.source_id
    left join public.atlas_team_nodes b on b.project_id='ftc-main' and b.team_id=1 and b.source_public_node_id=p.target_id
  loop
    if edge.team_source is null or edge.team_target is null then raise exception 'Missing linked Team nodes'; end if;

    insert into public.atlas_edges(project_id,source_id,target_id,label,control_points)
    values ('ftc-main',edge.source_id,edge.target_id,edge.label,edge.control_points)
    on conflict (project_id,source_id,target_id) do nothing;
    select id into strict global_edge_id from public.atlas_edges
      where project_id='ftc-main' and source_id=edge.source_id and target_id=edge.target_id
        and (label,control_points) is not distinct from (edge.label,edge.control_points);

    insert into public.atlas_team_edges(project_id,team_id,source_id,target_id,label,control_points)
    values ('ftc-main',1,edge.team_source,edge.team_target,edge.label,edge.control_points)
    on conflict (project_id,team_id,source_id,target_id) do nothing;
    select id into strict team_edge_id from public.atlas_team_edges
      where project_id='ftc-main' and team_id=1 and source_id=edge.team_source and target_id=edge.team_target
        and (label,control_points) is not distinct from (edge.label,edge.control_points);

    insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
    values ('ftc-main',1,'edge',team_edge_id,global_edge_id)
    on conflict (project_id,source_team_id,entity_kind,source_id) do nothing;
    if not exists(select 1 from public.atlas_global_publication_map where project_id='ftc-main'
      and source_team_id=1 and entity_kind='edge' and source_id=team_edge_id and public_id=global_edge_id)
    then raise exception 'Conflicting publication mapping for new edge'; end if;
  end loop;
end
$add_edges$;


do $verify$
begin
  if exists(select 1 from taxonomy_targets t join public.atlas_nodes n on n.id=t.node_id
      where n.category_id is distinct from t.global_category)
     or exists(select 1 from taxonomy_targets t join public.atlas_team_nodes n on n.id=t.team_node_id
      where t.apply_team_category and n.team_category_id is distinct from t.team_category)
     or exists(select 1 from edge_label_targets t join public.atlas_edges e on e.id=t.edge_id
      join public.atlas_team_edges te on te.id=t.team_edge_id
      where e.label is distinct from t.label or te.label is distinct from t.label)
  then raise exception 'Taxonomy or edge labels failed migration verification'; end if;
end
$verify$;

commit;

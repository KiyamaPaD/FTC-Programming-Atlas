-- Organize the autonomous curriculum into compact tracks in Global and InfotronX.
begin;
set local lock_timeout='5s';
select pg_advisory_xact_lock(hashtext('ftc-main:autonomy-map-layout'));

create temporary table compact_positions (
  id bigint primary key, previous_x numeric, previous_y numeric, x numeric, y numeric
) on commit drop;
insert into compact_positions values
  (999497, 4280, 1772, 4360, 3040),
  (999498, 4800, 1887, 4650, 3270),
  (999591, 5320, 1887, 4380, 3500),
  (999625, 5840, 1887, 4820, 3500),
  (999541, 4800, 1657, 5280, 3270),
  (999542, 5320, 1657, 5740, 3270),
  (999543, 5840, 1657, 6200, 3270),
  (999626, 6360, 1887, 6660, 3270),
  (999620, 6360, 1657, 5280, 3500),
  (999630, 6880, 1657, 5740, 3500),
  (999619, 7400, 1657, 6200, 3500),
  (999623, 7920, 1657, 6660, 3500),
  (999544, 3760, 3957, 4820, 3730),
  (999622, 5320, 3727, 5280, 3730),
  (999628, 5840, 3727, 5740, 3730),
  (999621, 6360, 3727, 6200, 3730),
  (999545, 4280, 3957, 5280, 3960),
  (999546, 4800, 3957, 5740, 3960),
  (999629, 5320, 3957, 6200, 3960),
  (999624, 4800, 4187, 5740, 4190);

create temporary table compact_edges (
  old_source bigint, old_target bigint, source bigint, target bigint, label text, points jsonb,
  primary key(source,target)
) on commit drop;
insert into compact_edges values
  (999566, 999544, 999566, 999544, 'cinematică', '[{"x":3670,"y":3915},{"x":4180,"y":3915},{"x":4600,"y":3840}]'),
  (999496, 999497, 999496, 999497, 'localizare', '[{"x":4200,"y":1880},{"x":4200,"y":2950},{"x":4245,"y":3060}]'),
  (999497, 999498, 999497, 999498, 'pose', '[{"x":4655.5,"y":3228.0}]'),
  (999497, 999541, 999497, 999591, 'prima autonomie', '[{"x":4595,"y":3180},{"x":4595,"y":3430}]'),
  (999541, 999542, 999541, 999542, 'limite', '[{"x":5692.5,"y":3343.0}]'),
  (999544, 999545, 999544, 999545, 'Actions', '[{"x":5232.5,"y":3918.0}]'),
  (999542, 999543, 999542, 999543, 'AutoTune', '[{"x":6152.5,"y":3343.0}]'),
  (999545, 999546, 999545, 999546, 'reglaj', '[{"x":5696.0,"y":4033.0}]'),
  (999591, 999498, 999591, 999498, 'TeleOp', '[{"x":4671.0,"y":3458.0}]'),
  (999542, 999591, 999625, 999541, 'Pedro 3', '[{"x":5227.0,"y":3458.0}]'),
  (999591, 999625, 999591, 999625, 'traseu', '[{"x":4775.0,"y":3573.0}]'),
  (999625, 999620, 999625, 999620, 'geometrie', '[{"x":5225.0,"y":3573.0}]'),
  (999620, 999630, 999620, 999630, 'derivare', '[{"x":5685.0,"y":3573.0}]'),
  (999630, 999619, 999630, 999619, 'lungime', '[{"x":6145.0,"y":3573.0}]'),
  (999619, 999623, 999619, 999623, 'curbură', '[{"x":6605.0,"y":3573.0}]'),
  (999543, 999626, 999543, 999626, 'date', '[{"x":6607.0,"y":3343.0}]'),
  (999544, 999622, 999544, 999622, 'Hermite', '[{"x":5227.0,"y":3803.0}]'),
  (999622, 999628, 999622, 999628, 'ordinul 2', '[{"x":5685.0,"y":3803.0}]'),
  (999628, 999621, 999628, 999621, 'îmbinare', '[{"x":6145.0,"y":3803.0}]'),
  (999545, 999624, 999545, 999624, 'markeri', '[{"x":5690.5,"y":4148.0}]'),
  (999546, 999629, 999546, 999629, 'kS și kV', '[{"x":6150.5,"y":4033.0}]'),
  (null, null, 999625, 999544, 'Road Runner', '[{"x":4997.0,"y":3688.0}]');

do $layout$
declare
  r record;
  g_edge bigint;
  t_edge bigint;
  moved_count integer;
begin
  select count(*) into moved_count
  from compact_positions p
  join public.atlas_nodes g on g.id=p.id and g.project_id='ftc-main' and g.x=p.x and g.y=p.y
  join public.atlas_team_nodes t on t.source_public_node_id=g.id and t.project_id=g.project_id and t.team_id=1
    and t.x=p.x and t.y=p.y;

  if moved_count = (select count(*) from compact_positions) then return; end if;

  if (select count(*) from compact_positions p
    join public.atlas_nodes g on g.project_id='ftc-main' and g.id=p.id and g.x=p.previous_x and g.y=p.previous_y
    join public.atlas_team_nodes t on t.project_id=g.project_id and t.team_id=1 and t.source_public_node_id=g.id
      and t.x=p.previous_x and t.y=p.previous_y) <> (select count(*) from compact_positions)
  then raise exception 'Autonomy positions changed since layout review'; end if;

  update public.atlas_nodes g set x=p.x,y=p.y
  from compact_positions p where g.project_id='ftc-main' and g.id=p.id
    and g.x=p.previous_x and g.y=p.previous_y;
  get diagnostics moved_count=row_count;
  if moved_count<>(select count(*) from compact_positions) then raise exception 'Global layout was edited during update'; end if;

  update public.atlas_team_nodes t set x=p.x,y=p.y
  from compact_positions p where t.project_id='ftc-main' and t.team_id=1 and t.source_public_node_id=p.id
    and t.x=p.previous_x and t.y=p.previous_y;
  get diagnostics moved_count=row_count;
  if moved_count<>(select count(*) from compact_positions) then raise exception 'Team layout was edited during update'; end if;

  if exists (
    select 1 from compact_positions p
    join public.atlas_nodes a on a.id=p.id and a.project_id='ftc-main'
    join public.atlas_node_departments d on d.project_id=a.project_id and d.department_id=2 and d.node_id<>a.id
    join public.atlas_nodes b on b.id=d.node_id and b.project_id=d.project_id
    where a.x<b.x+coalesce(b.width,372)+16 and b.x<a.x+coalesce(a.width,372)+16
      and a.y<b.y+coalesce(b.height,146)+16 and b.y<a.y+coalesce(a.height,146)+16
  ) or exists (
    select 1 from compact_positions p
    join public.atlas_team_nodes a on a.source_public_node_id=p.id and a.project_id='ftc-main' and a.team_id=1
    join public.atlas_team_nodes b on b.project_id=a.project_id and b.team_id=a.team_id and b.department_id=2 and b.id<>a.id
    where a.x<b.x+coalesce(b.width,372)+16 and b.x<a.x+coalesce(a.width,372)+16
      and a.y<b.y+coalesce(b.height,146)+16 and b.y<a.y+coalesce(a.height,146)+16
  ) then raise exception 'Autonomy cards overlap an existing card'; end if;

  for r in
    select p.*,
      f.id as old_team_source, t.id as old_team_target, nf.id as team_source, nt.id as team_target
    from compact_edges p
    left join public.atlas_team_nodes f on f.project_id='ftc-main' and f.team_id=1 and f.source_public_node_id=p.old_source
    left join public.atlas_team_nodes t on t.project_id='ftc-main' and t.team_id=1 and t.source_public_node_id=p.old_target
    left join public.atlas_team_nodes nf on nf.project_id='ftc-main' and nf.team_id=1 and nf.source_public_node_id=p.source
    left join public.atlas_team_nodes nt on nt.project_id='ftc-main' and nt.team_id=1 and nt.source_public_node_id=p.target
  loop
    if r.team_source is null or r.team_target is null then
      raise exception 'Missing team endpoint for % → %',r.source,r.target;
    end if;
    if r.old_source is null then
      insert into public.atlas_edges(project_id,source_id,target_id,label,control_points)
      values('ftc-main',r.source,r.target,r.label,r.points)
      returning id into g_edge;
      insert into public.atlas_team_edges(project_id,team_id,source_id,target_id,label,control_points)
      values('ftc-main',1,r.team_source,r.team_target,r.label,r.points)
      returning id into t_edge;
      insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
      values('ftc-main',1,'edge',t_edge,g_edge);
    else
      update public.atlas_edges set source_id=r.source,target_id=r.target,label=r.label,
        control_x=null,control_y=null,control_points=r.points
      where project_id='ftc-main' and source_id=r.old_source and target_id=r.old_target;
      if not found then raise exception 'Missing public edge % → %',r.old_source,r.old_target; end if;

      update public.atlas_team_edges set source_id=r.team_source,target_id=r.team_target,label=r.label,
        control_x=null,control_y=null,control_points=r.points
      where project_id='ftc-main' and team_id=1 and source_id=r.old_team_source and target_id=r.old_team_target;
      if not found then raise exception 'Missing team edge % → %',r.old_team_source,r.old_team_target; end if;
    end if;
  end loop;
end
$layout$;

commit;

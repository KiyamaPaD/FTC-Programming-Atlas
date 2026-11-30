-- Keep the PID robust → Pole placement edge centered in the gap between the cards.
begin;

update public.atlas_edges e
set control_x = null, control_y = null,
    control_points = jsonb_build_array(jsonb_build_object(
      'x', (a.x + a.width / 2 + b.x + b.width / 2) / 2,
      'y', (a.y + a.height / 2 + b.y + b.height / 2) / 2
    ))
from public.atlas_nodes a, public.atlas_nodes b
where e.project_id = 'ftc-main' and a.project_id = e.project_id and b.project_id = e.project_id
  and e.source_id = a.id and e.target_id = b.id and a.id = 999487 and b.id = 999627;

update public.atlas_team_edges e
set control_x = null, control_y = null,
    control_points = jsonb_build_array(jsonb_build_object(
      'x', (a.x + a.width / 2 + b.x + b.width / 2) / 2,
      'y', (a.y + a.height / 2 + b.y + b.height / 2) / 2
    ))
from public.atlas_team_nodes a, public.atlas_team_nodes b
where e.project_id = 'ftc-main' and e.team_id = 1
  and a.project_id = e.project_id and b.project_id = e.project_id
  and a.team_id = e.team_id and b.team_id = e.team_id
  and e.source_id = a.id and e.target_id = b.id
  and a.source_public_node_id = 999487 and b.source_public_node_id = 999627;

commit;

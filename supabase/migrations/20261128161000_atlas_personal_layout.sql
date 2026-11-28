create table public.atlas_personal_layouts (
  user_id uuid not null references auth.users(id) on delete cascade,
  project_id text not null check (project_id = 'ftc-main'),
  team_id bigint not null default 0 check (team_id >= 0),
  enabled boolean not null default false,
  positions jsonb not null default '{}'::jsonb
    check (jsonb_typeof(positions) = 'object' and octet_length(positions::text) <= 262144),
  primary key (user_id, project_id, team_id)
);

alter table public.atlas_personal_layouts enable row level security;
revoke all on table public.atlas_personal_layouts from public, anon, authenticated;
grant select, insert, update on table public.atlas_personal_layouts to authenticated;

create policy atlas_personal_layout_owner on public.atlas_personal_layouts
for all to authenticated
using (
  user_id = (select auth.uid()) and (
    team_id = 0 or (
      exists (
        select 1 from public.atlas_teams team
        where team.id = team_id and team.project_id = atlas_personal_layouts.project_id and team.is_active
      )
      and (public.is_atlas_team_member(team_id) or (select public.is_atlas_editor()))
    )
  )
)
with check (
  user_id = (select auth.uid()) and (
    team_id = 0 or (
      exists (
        select 1 from public.atlas_teams team
        where team.id = team_id and team.project_id = atlas_personal_layouts.project_id and team.is_active
      )
      and (public.is_atlas_team_member(team_id) or (select public.is_atlas_editor()))
    )
  )
);

create function public.atlas_personal_layout(
  p_owner uuid, p_project text, p_team bigint, p_action text, p_payload jsonb
)
returns jsonb
language plpgsql security invoker
set search_path = ''
as $$
declare
  workspace bigint := coalesce(p_team, 0);
  layout public.atlas_personal_layouts%rowtype;
  node_id bigint;
  position jsonb;
  imported jsonb;
begin
  if auth.uid() is null or auth.uid() is distinct from p_owner or p_project is distinct from 'ftc-main' then
    raise exception using errcode = '42501', message = 'Atlas layout access denied';
  end if;
  if workspace < 0 or (workspace > 0 and not exists (
    select 1 from public.atlas_teams team where team.id = workspace
      and team.project_id = p_project and team.is_active
      and (public.is_atlas_team_member(workspace) or public.is_atlas_editor())
  )) then
    raise exception using errcode = '42501', message = 'Atlas layout access denied';
  end if;

  if p_action is null or p_action not in ('load', 'initialize', 'enabled', 'move', 'remove', 'reset') then
    raise exception using errcode = '22023', message = 'Invalid Atlas layout action';
  end if;

  if p_action in ('load', 'initialize') then
    select * into layout from public.atlas_personal_layouts l
    where l.user_id = p_owner and l.project_id = p_project and l.team_id = workspace;
    if found then
      return jsonb_build_object('enabled', layout.enabled, 'positions', layout.positions);
    end if;
    if p_action = 'load' then return null; end if;

    if jsonb_typeof(p_payload->'positions') is distinct from 'object'
       or jsonb_typeof(p_payload->'enabled') is distinct from 'boolean'
       or octet_length((p_payload->'positions')::text) > 262144 then
      raise exception using errcode = '22023', message = 'Invalid legacy layout';
    end if;

    select coalesce(jsonb_object_agg(entry.key,
      jsonb_build_object('x', entry.value->'x', 'y', entry.value->'y')), '{}'::jsonb)
    into imported
    from jsonb_each(p_payload->'positions') entry
    where case when jsonb_typeof(entry.value->'x') = 'number'
                     and jsonb_typeof(entry.value->'y') = 'number'
                then (entry.value->>'x')::numeric between 0 and 1000000
                 and (entry.value->>'y')::numeric between 0 and 1000000
                else false end
      and (
        (workspace = 0 and exists (select 1 from public.atlas_nodes n
          where n.id = case when entry.key ~ '^[1-9][0-9]{0,17}$' then entry.key::bigint end
            and n.project_id = p_project))
        or (workspace > 0 and exists (select 1 from public.atlas_team_nodes n
          where n.id = case when entry.key ~ '^[1-9][0-9]{0,17}$' then entry.key::bigint end
            and n.project_id = p_project and n.team_id = workspace))
      );

    insert into public.atlas_personal_layouts (user_id, project_id, team_id, enabled, positions)
    values (p_owner, p_project, workspace, (p_payload->>'enabled')::boolean, imported)
    on conflict (user_id, project_id, team_id) do nothing;
  else
    if p_action in ('move', 'remove') then
      if coalesce(p_payload->>'nodeId', '') !~ '^[1-9][0-9]{0,17}$' then
        raise exception using errcode = '22023', message = 'Invalid Atlas node';
      end if;
      node_id := (p_payload->>'nodeId')::bigint;
    end if;

    if p_action = 'enabled' and jsonb_typeof(p_payload->'enabled') is distinct from 'boolean' then
      raise exception using errcode = '22023', message = 'Invalid Atlas map preference';
    end if;
    if p_action = 'move' then
      position := p_payload->'position';
      if jsonb_typeof(position->'x') is distinct from 'number'
         or jsonb_typeof(position->'y') is distinct from 'number' then
        raise exception using errcode = '22023', message = 'Invalid Atlas position';
      end if;
      if (position->>'x')::numeric not between 0 and 1000000
        or (position->>'y')::numeric not between 0 and 1000000
        or (workspace = 0 and not exists (select 1 from public.atlas_nodes n
          where n.id = node_id and n.project_id = p_project))
        or (workspace > 0 and not exists (select 1 from public.atlas_team_nodes n
          where n.id = node_id and n.project_id = p_project and n.team_id = workspace)) then
        raise exception using errcode = '22023', message = 'Invalid Atlas position or node';
      end if;
    end if;

    insert into public.atlas_personal_layouts (user_id, project_id, team_id)
    values (p_owner, p_project, workspace)
    on conflict (user_id, project_id, team_id) do nothing;

    update public.atlas_personal_layouts l
    set enabled = case when p_action = 'enabled' then (p_payload->>'enabled')::boolean else l.enabled end,
        positions = case p_action
          when 'move' then jsonb_set(l.positions, array[node_id::text],
            jsonb_build_object('x', position->'x', 'y', position->'y'))
          when 'remove' then l.positions - node_id::text
          when 'reset' then '{}'::jsonb
          else l.positions
        end
    where l.user_id = p_owner and l.project_id = p_project and l.team_id = workspace;
  end if;

  select * into strict layout from public.atlas_personal_layouts l
  where l.user_id = p_owner and l.project_id = p_project and l.team_id = workspace;
  return jsonb_build_object('enabled', layout.enabled, 'positions', layout.positions);
end;
$$;

revoke all on function public.atlas_personal_layout(uuid,text,bigint,text,jsonb) from public, anon, authenticated;
grant execute on function public.atlas_personal_layout(uuid,text,bigint,text,jsonb) to authenticated;

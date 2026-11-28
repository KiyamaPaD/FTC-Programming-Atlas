create function public.atlas_code_library(
  p_project text, p_team bigint, p_departments bigint[],
  p_query text, p_groups jsonb, p_language text, p_offset integer,
  p_example bigint
)
returns table(
  example_id bigint, node_id bigint, node_title text, language text,
  title text, description text, code text, total_count bigint
)
language plpgsql stable security invoker
set search_path = ''
as $$
declare
  prefix text := case when p_team is null then 'atlas_' else 'atlas_team_' end;
  team_scope constant text := $team$
    and n.team_id = $2 and s.team_id = $2
    and exists (
      select 1 from public.atlas_team_departments td
      join public.atlas_departments d
        on d.project_id = td.project_id and d.id = td.department_id
      where td.project_id = n.project_id and td.team_id = n.team_id
        and (d.id = n.department_id or (n.department_id is null and d.slug = 'programming'))
        and d.id = any($3) and d.is_active
        and lower(trim(d.slug)) <> 'politics' and lower(trim(d.name)) <> 'politics'
        and (
          public.is_atlas_editor() or public.atlas_team_role($2) in ('team_leader', 'mentor')
          or exists (
            select 1 from public.atlas_team_memberships m
            join public.atlas_team_member_departments md
              on md.project_id = m.project_id and md.team_id = m.team_id and md.membership_id = m.id
            where m.user_id = (select auth.uid()) and m.status = 'active'
              and m.role in ('team_member', 'department_coordinator')
              and m.project_id = td.project_id and m.team_id = td.team_id
              and md.department_id = td.department_id
          )
        )
    )
  $team$;
begin
  if p_team is not null and (
    auth.uid() is null or coalesce(cardinality(p_departments), 0) not between 1 and 100
  ) then return; end if;

  -- Select from the requested scope using fixed table names and bound parameters.
  return query execute format($catalog$
    with search as materialized (
      select public.atlas_find_normalize(left($4,120)) as phrase
    ), groups as materialized (
      select g.ord, array_agg(distinct public.atlas_find_normalize(w.word)) as alternatives
      from jsonb_array_elements(
        case when jsonb_typeof($5) = 'array' and octet_length($5::text) <= 2048
             then $5 else '[]'::jsonb end
      ) with ordinality g(value, ord)
      cross join lateral jsonb_array_elements_text(
        case when jsonb_typeof(g.value) = 'array' then g.value else '[]'::jsonb end
      ) w(word)
      where g.ord <= 8 and length(w.word) <= 48 and public.atlas_find_normalize(w.word) <> ''
      group by g.ord
    ), source as (
      select s.id, s.node_id, n.title as node_title,
             lower(coalesce(nullif(s.language, ''), 'text')) as language,
             s.title, s.description, s.code as source_code, s.sort_order
      from public.%1$I s
      join public.%2$I n on n.project_id = s.project_id and n.id = s.node_id
      where s.project_id = $1 %3$s
        and ($6 is null or lower(coalesce(nullif(s.language, ''), 'text')) = $6)
        and ($7 is null or s.id = $7)
    ), prepared as materialized (
      select s.*, q.phrase,
        case when q.phrase <> '' then public.atlas_find_normalize(s.title) end as title_key,
        case when q.phrase <> '' then public.atlas_find_normalize(
          concat_ws(' ', s.title, s.node_title, s.description, s.language, s.source_code)) end as content_key
      from source s cross join search q
    ), matching as (
      select p.*,
        case when phrase = '' then 0
             when title_key = phrase then 3
             when position(' ' || phrase || ' ' in ' ' || title_key || ' ') > 0 then 2
             when position(' ' || phrase || ' ' in ' ' || content_key || ' ') > 0 then 1
             else 0 end as rank
      from prepared p
      where p.phrase = ''
        or case when exists (select 1 from groups) then not exists (
          select 1 from groups g where not exists (
            select 1 from unnest(g.alternatives) as a(term)
            where position(' ' || a.term || ' ' in ' ' || p.content_key || ' ') > 0
              or (g.ord = (select max(ord) from groups) and length(a.term) >= 3
                  and position(' ' || a.term in ' ' || p.content_key) > 0)
          )
        ) else position(' ' || p.phrase || ' ' in ' ' || p.content_key || ' ') > 0 end
    )
    select m.id, m.node_id, m.node_title, m.language, m.title, m.description,
           case when $7 is not null then m.source_code::text end, count(*) over ()
    from matching m
    order by m.rank desc, lower(m.node_title), m.node_id, m.sort_order, m.id
    limit 24 offset greatest(0, least(coalesce($8, 0), 100000))
  $catalog$, prefix || 'node_code_snippets', prefix || 'nodes',
    case when p_team is null then '' else team_scope end)
  using p_project, p_team, p_departments, p_query, p_groups, p_language, p_example, p_offset;
end;
$$;

revoke all on function public.atlas_code_library(text,bigint,bigint[],text,jsonb,text,integer,bigint) from public;
grant execute on function public.atlas_code_library(text,bigint,bigint[],text,jsonb,text,integer,bigint) to anon, authenticated;

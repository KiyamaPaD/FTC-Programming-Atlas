create function public.atlas_find_normalize(p_value text)
returns text
language sql
immutable parallel safe
set search_path = ''
as $$
  select trim(regexp_replace(translate(lower(regexp_replace(coalesce(p_value, ''), '([[:lower:]])([[:upper:]])', '\1 \2', 'g')),
    'ăâîșşțţéèêëàáäóöüúíïñ', 'aaisstteeeeaaaoouuiin'), '[^a-z0-9]+', ' ', 'g'));
$$;

create function public.atlas_quick_find(p_project text, p_team bigint, p_groups jsonb, p_nodes bigint[])
returns table(found_node_id bigint, score integer, sources text[], preview text)
language plpgsql stable security invoker
set search_path = ''
as $$
declare
  prefix text := case when p_team is null then 'atlas_' else 'atlas_team_' end;
begin
  if (p_team is not null and auth.uid() is null)
     or coalesce(cardinality(p_nodes), 0) not between 1 and 5000 then
    return;
  end if;

  -- These are fixed table names and predicates. Request data is bound below.
  return query execute format($search$
  with groups as materialized (
    select g.n, array_agg(distinct public.atlas_find_normalize(word)) as alternatives
    from jsonb_array_elements(
      case when jsonb_typeof($3) = 'array' and octet_length($3::text) <= 2048
           then $3 else '[]'::jsonb end
    ) with ordinality g(value,n)
    cross join lateral jsonb_array_elements_text(
      case when jsonb_typeof(g.value) = 'array' then g.value else '[]'::jsonb end
    ) w(word)
    where g.n <= 8 and length(word) <= 48 and public.atlas_find_normalize(word) <> ''
    group by g.n
  ),
  docs as materialized (
    select id, title, content from public.%1$I
    where project_id = $1 and id = any($4) %5$s and exists (select 1 from groups)
  ),
  fields as (
    select id as node_id, 'title' as source, 12 as weight, title as label, title as body from docs
    union all
    select id, 'documentation', 4, null, regexp_replace(content, '<[^>]*>', ' ', 'g') from docs
    union all
    select s.node_id, 'code', f.weight, s.title, f.body
    from public.%2$I s join docs d on d.id = s.node_id
    cross join lateral (values (8, concat_ws(' ', s.title, s.description, s.language)), (3, s.code)) f(weight,body)
    where s.project_id = $1 %6$s
    union all
    select s.node_id, 'media', 2, s.title, concat_ws(' ', s.title, s.caption)
    from public.%3$I s join docs d on d.id = s.node_id
    where s.project_id = $1 %6$s
    union all
    select s.node_id, 'file', 2, coalesce(nullif(s.title,''), s.original_name),
           concat_ws(' ', s.title, s.description, s.original_name, s.relative_path)
    from public.%4$I s join docs d on d.id = s.node_id
    where s.project_id = $1 %6$s
  ),
  normalized as materialized (
    select node_id, source, weight, left(label, 140) as label,
           ' ' || public.atlas_find_normalize(body) || ' ' as haystack from fields
  ),
  hits as materialized (
    select f.node_id, f.source, f.weight, f.label, g.n
    from normalized f cross join groups g
    where exists (select 1 from unnest(g.alternatives) a
                  where position(' ' || a || ' ' in f.haystack) > 0)
  ),
  term_scores as (
    select node_id,n,max(weight) as top_weight from hits group by node_id,n
  ),
  ranked as (
    select node_id, sum(top_weight)::integer as points
    from term_scores group by node_id
    having count(*) = (select count(*) from groups)
    order by points desc, node_id limit 80
  )
  select r.node_id, r.points,
    array(select distinct h.source from hits h where h.node_id = r.node_id order by h.source),
    (select h.label from hits h where h.node_id = r.node_id and h.source in ('code','media','file') and h.label <> ''
     group by h.label order by count(distinct h.n) desc, max(h.weight) desc, h.label limit 1)
  from ranked r order by r.points desc,r.node_id
  $search$, prefix || 'nodes', prefix || 'node_code_snippets', prefix || 'node_media', prefix || 'node_files',
    case when p_team is null then '' else 'and team_id = $2' end,
    case when p_team is null then '' else 'and s.team_id = $2' end)
  using p_project, p_team, p_groups, p_nodes;
end;
$$;

revoke all on function public.atlas_quick_find(text,bigint,jsonb,bigint[]) from public;
grant execute on function public.atlas_quick_find(text,bigint,jsonb,bigint[]) to anon, authenticated;

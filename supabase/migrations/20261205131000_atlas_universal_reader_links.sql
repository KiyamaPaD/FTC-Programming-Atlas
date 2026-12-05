-- Use absolute Atlas links so the lesson renderer preserves their hrefs.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

update public.atlas_nodes
set content = replace(content, 'href="/node/', 'href="https://ftcprogrammingatlas.com/node/')
where project_id = 'ftc-main' and id in (999030, 999584, 999585, 999586, 999587, 999588, 999589)
  and strpos(content, 'href="/node/') > 0;

update public.atlas_team_nodes
set content = replace(content, 'href="/#team-1-node-', 'href="https://ftcprogrammingatlas.com/#team-1-node-'),
    source_snapshot = public.atlas_public_source_snapshot('ftc-main', source_public_node_id)
where project_id = 'ftc-main' and team_id = 1
  and source_public_node_id in (999030, 999584, 999585, 999586, 999587, 999588, 999589)
  and strpos(content, 'href="/#team-1-node-') > 0;

commit;

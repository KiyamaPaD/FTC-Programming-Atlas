-- A05/A06/A12: source cards, inline Java examples and canonical current examples.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_lesson_sources (
  public_id bigint not null, team_node_id bigint not null,
  title text not null, url text not null, source_type text not null, note text not null,
  sort_order integer not null, primary key(public_id,url)
) on commit drop;

insert into audit_lesson_sources values
  (999523, 69, 'Åström și Murray · PID Control', 'https://fbswiki.org/wiki/index.php/PID_Control', 'docs', 'Secțiunea Setpoint Weighting explică ponderarea referinței în termenii P și D.', 10),
  (999533, 79, 'Dairy Foundation · Sloth', 'https://github.com/Dairy-Foundation/Sloth', 'repo', 'Consultă configurarea, clasele @Pinned și procedura de instalare completă.', 10),
  (999565, 111, 'Durrant-Whyte și Bailey · SLAM: The Essential Algorithms', 'https://www-personal.acfr.usyd.edu.au/tbailey/publications/slamtutorial1.htm', 'article', 'Tutorialul descrie formularea probabilistă a estimării simultane a poziției și a hărții.', 10),
  (999592, 138, 'OpenStax · Calculus Volume 1 — Derivative', 'https://openstax.org/books/calculus-volume-1/pages/3-1-defining-the-derivative', 'docs', 'Definiția derivatei leagă limita pantei unei secante de rata instantanee de schimbare.', 10),
  (999620, 165, 'Ching-Kuang Shene · Algoritmul De Casteljau', 'https://pages.mtu.edu/~shene/COURSES/cs3621/NOTES/spline/de-casteljau.html', 'docs', 'Construcția punctului de pe curbă prin interpolări liniare repetate.', 10),
  (999621, 166, 'Barsky și DeRose · Geometric Continuity of Parametric Curves', 'https://www2.eecs.berkeley.edu/Pubs/TechRpts/1984/5752.html', 'article', 'Raportul dezvoltă distincția dintre continuitatea geometrică și cea parametrică la îmbinări.', 10),
  (999622, 167, 'SciPy · CubicHermiteSpline', 'https://docs.scipy.org/doc/scipy/reference/generated/scipy.interpolate.CubicHermiteSpline.html', 'docs', 'Exemplu de interpolare cubică pe bucăți folosind valorile și derivatele întâi în noduri.', 10),
  (999623, 168, 'OpenStax · Motion in Space', 'https://openstax.org/books/calculus-volume-3/pages/3-4-motion-in-space', 'docs', 'Secțiunea despre componentele accelerației explică termenul normal proporțional cu curbura și pătratul vitezei.', 10),
  (999624, 169, 'Road Runner 1.0 · Migrarea de la 0.5.x', 'https://rr.brott.dev/docs/v1-0/migration/', 'docs', 'Secțiunea despre markeri arată utilizarea afterTime și afterDisp în builder.', 10),
  (999625, 170, 'Lynch și Park · Modern Robotics, Trajectory Generation', 'https://modernrobotics.northwestern.edu/chapters/chapter9/', 'docs', 'Secțiunea 9.1 introduce drumul geometric, parametrizarea în timp și traiectoria.', 10),
  (999626, 171, 'Pedro Pathing · Foresight tuning', 'https://pedropathing.com/docs/pathing/tuning/foresight', 'docs', 'Procedura oficială descrie sesiunile de tunare Foresight. Lecția explică regresia folosind un exemplu didactic separat.', 10),
  (999627, 172, 'Åström și Murray · State Feedback', 'https://fbswiki.org/wiki/index.php/State_Feedback', 'docs', 'Capitolul introduce plasarea polilor. Aplicația numerică pentru regulatorul PI al motorului este derivată în lecție.', 10),
  (999628, 173, 'Road Runner 1.0 · Tangents', 'https://rr.brott.dev/docs/v1-0/guides/tangents/', 'docs', 'Documentația explică modul în care tangentele traseului sunt specificate prin builder.', 10),
  (999629, 174, 'Road Runner 1.0 · Tuning', 'https://rr.brott.dev/docs/v1-0/tuning/', 'docs', 'Procedura ForwardRampLogger documentează colectarea datelor folosite pentru reglarea feedforward-ului.', 10),
  (999630, 175, 'Ching-Kuang Shene · Derivatives of a Bézier Curve', 'https://pages.mtu.edu/~shene/COURSES/cs3621/NOTES/spline/Bezier/bezier-der.html', 'docs', 'Deducerea poligonului de control al derivatei și a tangentelor în punctele de capăt.', 10),
  (999592, 138, 'OpenStax · The Fundamental Theorem of Calculus', 'https://openstax.org/books/calculus-volume-1/pages/5-3-the-fundamental-theorem-of-calculus', 'docs', 'Capitolul explică legătura dintre integrala definită, acumulare și derivată.', 20);

create temporary table audit_example_lessons (
  public_id bigint primary key, team_node_id bigint not null,
  public_md5 text not null, team_md5 text not null
) on commit drop;

insert into audit_example_lessons values
  (999532, 78, '35d3357c700e55708a575601f55e4a49', '856ca12c5b0a2521e5191a0d8a0543d3'),
  (999690, 235, '694223eabf49f618efc7087e7f0d0bf9', '98c269afdf7fcaa48c34edb1bacc0654'),
  (999691, 236, '28315fadd2bafedf531dbd8cedfce481', '8a1102da76a3a06accda3ef98d7a6fb4'),
  (999692, 237, 'afab2eec1c6ae9df05342713d056f77a', 'b6fad54fa50ba4abf06a07c0ef65393e'),
  (999695, 240, '3143573be8ffe3d0238d1d3ca5222214', '54129d09b96aaf496aadb4f9d946b2e4');

create temporary table audit_java_examples (
  public_id bigint primary key, public_snippet bigint not null, team_snippet bigint not null,
  before_heading text not null, example_heading text not null
) on commit drop;

insert into audit_java_examples values
  (999690, 2317, 760, 'Când creșterea câștigului devine o problemă?', 'Implementare Java a corecției din comanda executată'),
  (999691, 2318, 761, 'Ce parte rămâne nerezolvată?', 'Implementare Java a limitării termenului integral'),
  (999692, 2319, 762, 'Citește diferența în etapa corectă', 'Implementare Java a regulii de semne'),
  (999695, 2320, 763, 'Care frecvențe trec?', 'Implementare Java a coeficientului calculat din timp');

do $publish$
declare
  item record;
  edit record;
  public_body text;
  team_body text;
  prior_public text;
  marker text;
begin
  if exists (
    select 1 from audit_lesson_sources s
    left join public.atlas_nodes n on n.id=s.public_id and n.project_id='ftc-main'
    left join public.atlas_team_nodes t on t.id=s.team_node_id
      and t.project_id=n.project_id and t.team_id=1 and t.source_public_node_id=n.id
    where t.id is null
  ) then raise exception 'Source-card lesson mapping changed'; end if;

  insert into public.atlas_document_references
    (project_id,node_scope,public_node_id,title,url,source_type,note,is_primary,sort_order)
  select 'ftc-main','public',s.public_id,s.title,s.url,s.source_type,s.note,s.sort_order=10,s.sort_order
  from audit_lesson_sources s where not exists (
    select 1 from public.atlas_document_references r
    where r.project_id='ftc-main' and r.node_scope='public' and r.public_node_id=s.public_id and r.url=s.url
  );

  insert into public.atlas_document_references
    (project_id,node_scope,team_id,team_node_id,title,url,source_type,note,is_primary,sort_order)
  select 'ftc-main','team',1,s.team_node_id,s.title,s.url,s.source_type,s.note,s.sort_order=10,s.sort_order
  from audit_lesson_sources s where not exists (
    select 1 from public.atlas_document_references r
    where r.project_id='ftc-main' and r.node_scope='team' and r.team_id=1 and r.team_node_id=s.team_node_id and r.url=s.url
  );

  if (select count(*) from (values (2088,2216,517,645,999532,78,999532,78),
     (2090,2217,519,646,999534,80,999532,78)) p(g1,g2,t1,t2,gn1,tn1,gn2,tn2)
    join public.atlas_node_code_snippets a on a.project_id='ftc-main' and a.id=p.g1 and a.node_id=p.gn1
    join public.atlas_node_code_snippets b on b.project_id=a.project_id and b.id=p.g2 and b.node_id=p.gn2
    join public.atlas_team_node_code_snippets c on c.project_id=a.project_id and c.team_id=1 and c.id=p.t1 and c.node_id=p.tn1
    join public.atlas_team_node_code_snippets d on d.project_id=a.project_id and d.team_id=1 and d.id=p.t2 and d.node_id=p.tn2
    where a.language=b.language and a.language=c.language and a.language=d.language
      and regexp_replace(a.code,'[[:space:]]','','g')=regexp_replace(b.code,'[[:space:]]','','g')
      and regexp_replace(a.code,'[[:space:]]','','g')=regexp_replace(c.code,'[[:space:]]','','g')
      and regexp_replace(a.code,'[[:space:]]','','g')=regexp_replace(d.code,'[[:space:]]','','g')) <> 2
  then raise exception 'The code examples are no longer equivalent'; end if;

  for item in select * from audit_example_lessons order by public_id loop
    select n.content,t.content into strict public_body,team_body
    from public.atlas_nodes n
    join public.atlas_team_nodes t on t.project_id=n.project_id and t.id=item.team_node_id
      and t.team_id=1 and t.source_public_node_id=n.id
    where n.project_id='ftc-main' and n.id=item.public_id and n.content_format='html' and t.content_format='html'
    for update of n,t;

    if item.public_id=999532 then
      if public_body like '%data-atlas-id="2088"></div>%' and public_body not like '%data-atlas-id="2216"%'
         and public_body not like '%data-atlas-id="2217"%' and team_body like '%data-atlas-id="517"></div>%'
         and team_body not like '%data-atlas-id="645"%' and team_body not like '%data-atlas-id="646"%' then
        continue;
      end if;
    else
      select * into strict edit from audit_java_examples e where e.public_id=item.public_id;
      if not exists (
        select 1 from public.atlas_node_code_snippets p
        join public.atlas_global_publication_map m on m.project_id=p.project_id
          and m.entity_kind='code' and m.source_team_id=1 and m.public_id=p.id
        join public.atlas_team_node_code_snippets t on t.project_id=p.project_id and t.team_id=1 and t.id=m.source_id
        where p.project_id='ftc-main' and p.id=edit.public_snippet and p.node_id=item.public_id
          and t.id=edit.team_snippet and t.node_id=item.team_node_id
          and p.code=t.code and p.language='java' and t.language='java'
      ) then raise exception 'Java snippet mapping changed: %', item.public_id; end if;
      if strpos(public_body,'data-atlas-id="'||edit.public_snippet||'"')>0
         and strpos(team_body,'data-atlas-id="'||edit.team_snippet||'"')>0 then
        continue;
      end if;
    end if;

    if md5(public_body) is distinct from item.public_md5 or md5(team_body) is distinct from item.team_md5
    then raise exception 'Lesson baseline changed: %', item.public_id; end if;
    prior_public := public_body;

    if item.public_id=999532 then
      -- Keep the legacy snippet rows because historical documents reference their IDs.
      public_body := regexp_replace(public_body,'<section><h2>Slothboard cu SDK exclus condițional</h2><p>[^<]*</p><div data-atlas-embed="code" data-atlas-id="2088" contenteditable="false"></div></section>','');
      team_body := regexp_replace(team_body,'<section><h2>Slothboard cu SDK exclus condițional</h2><p>[^<]*</p><div data-atlas-embed="code" data-atlas-id="517" contenteditable="false"></div></section>','');
      public_body := replace(public_body,'data-atlas-id="2216"','data-atlas-id="2088"');
      team_body := replace(team_body,'data-atlas-id="645"','data-atlas-id="517"');
      public_body := replace(public_body,'<div data-atlas-embed="code" data-atlas-id="2217"></div>',
        '<p><a href="https://ftcprogrammingatlas.com/node/999534">Vezi exemplul Gradle „Road Runner fără vanilla Dashboard” în lecția Slothboard.</a></p>');
      team_body := replace(team_body,'<div data-atlas-embed="code" data-atlas-id="646"></div>',
        '<p><a href="https://ftcprogrammingatlas.com/#team-1-node-80">Vezi exemplul Gradle „Road Runner fără vanilla Dashboard” în lecția Slothboard.</a></p>');
      if (select count(*) from regexp_matches(public_body,'data-atlas-id="2088"','g')) <> 1
        or (select count(*) from regexp_matches(team_body,'data-atlas-id="517"','g')) <> 1
        or public_body ~ 'data-atlas-id="(2216|2217)"' or team_body ~ 'data-atlas-id="(645|646)"'
        or public_body not like '%https://ftcprogrammingatlas.com/node/999534%'
        or team_body not like '%https://ftcprogrammingatlas.com/#team-1-node-80%'
      then raise exception 'Canonical Gradle links or embeds did not resolve'; end if;
    else
      marker := '<h3>'||edit.before_heading||'</h3>';
      if strpos(public_body,marker)=0 or strpos(team_body,marker)=0 then
        raise exception 'Java insertion anchor missing: %', item.public_id;
      end if;
      public_body := replace(public_body,marker,'<h3>'||edit.example_heading||'</h3><div data-atlas-embed="code" data-atlas-id="'||edit.public_snippet||'"></div>'||marker);
      team_body := replace(team_body,marker,'<h3>'||edit.example_heading||'</h3><div data-atlas-embed="code" data-atlas-id="'||edit.team_snippet||'"></div>'||marker);
      if (select count(*) from regexp_matches(public_body,'data-atlas-id="'||edit.public_snippet||'"','g')) <> 1
        or (select count(*) from regexp_matches(team_body,'data-atlas-id="'||edit.team_snippet||'"','g')) <> 1
      then raise exception 'Java embed did not resolve uniquely: %', item.public_id; end if;
    end if;

    update public.atlas_nodes set content=public_body where project_id='ftc-main' and id=item.public_id;
    update public.atlas_team_nodes set content=team_body,
      source_snapshot=case when source_snapshot->>'content'=prior_public
        then jsonb_set(source_snapshot,'{content}',to_jsonb(public_body),false) else source_snapshot end
      where project_id='ftc-main' and team_id=1 and id=item.team_node_id;
  end loop;
end
$publish$;

commit;

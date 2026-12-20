-- Run after the feature migration inside the SAME transaction; always roll back.
do $test$
declare v_uid uuid;v_team bigint;v_result jsonb;v_design bigint;v_print bigint;v_motor bigint;v_node public.atlas_team_nodes%rowtype;v_ro text;v_hash text;v_count integer;v_unauthorized boolean;
begin
 select created_by into v_uid from public.atlas_teams where project_id='ftc-main' and slug='infotronx-19119';
 insert into public.atlas_teams(project_id,name,team_number,slug,is_active,created_by) values('ftc-main','English transaction fixture','TEST-ROLLBACK','english-transaction-'||gen_random_uuid(),true,v_uid) returning id into v_team;
 insert into public.atlas_team_departments(project_id,team_id,department_id) values('ftc-main',v_team,5);
 insert into public.atlas_team_memberships(project_id,team_id,user_id,display_name,role,status) values('ftc-main',v_team,v_uid,'Rollback fixture','team_leader','active');
 insert into public.atlas_team_categories(project_id,team_id,name,slug,description,sort_order,is_active) select project_id,v_team,name,slug,description,sort_order,is_active from public.atlas_categories where project_id='ftc-main' on conflict(project_id,team_id,slug) do nothing;
 insert into public.atlas_team_difficulties(project_id,team_id,name,slug,description,rank,is_active) select project_id,v_team,name,slug,description,rank,is_active from public.atlas_difficulties where project_id='ftc-main' on conflict(project_id,team_id,slug) do nothing;
 insert into public.atlas_team_tags(project_id,team_id,name,slug,description,sort_order,is_active) select project_id,v_team,name,slug,description,sort_order,is_active from public.atlas_tags where project_id='ftc-main' on conflict(project_id,team_id,slug) do nothing;
 perform set_config('request.jwt.claim.sub',v_uid::text,true);
 v_result:=public.atlas_copy_global_lessons('ftc-main',v_team,5,array[999767,999779,999473]::bigint[],null,true);
 if (select count(*) from jsonb_each(v_result->'copied'))<>3 then raise exception 'Fixture copy failed';end if;
 v_design:=(v_result#>>'{copied,999767}')::bigint;v_print:=(v_result#>>'{copied,999779}')::bigint;v_motor:=(v_result#>>'{copied,999473}')::bigint;
 if (select count(*) from public.atlas_team_nodes where team_id=v_team and english_current)<>3 then raise exception 'Copied EN bodies missing';end if;
 select * into v_node from public.atlas_team_nodes where team_id=v_team and id=v_design;
 v_ro:=v_node.content;
 if v_node.english_content not like '%Macheta-Pagina-EN.svg%' or v_node.english_content not like '%/#team-'||v_team||'-node-'||v_print||'%' then raise exception 'EN resources or team links not localized';end if;
 -- Every copied English embed points at an asset owned by this exact team/node.
 if exists(select 1 from public.atlas_team_nodes n cross join lateral regexp_matches(n.english_content,'data-atlas-embed="(code|media)"[[:space:]]+data-atlas-id="([0-9]+)"','g') m where n.team_id=v_team and not(case when m[1]='code' then exists(select 1 from public.atlas_team_node_code_snippets c where c.team_id=v_team and c.node_id=n.id and c.id=m[2]::bigint) else exists(select 1 from public.atlas_team_node_media a where a.team_id=v_team and a.node_id=n.id and a.id=m[2]::bigint) end)) then raise exception 'Private embed mapping failed';end if;
 perform public.atlas_team_save_node_english('ftc-main',v_team,v_design,'Own English title','<p>Team-owned translation.</p>',v_node.updated_at);
 if (select content from public.atlas_team_nodes where id=v_design)<>v_ro then raise exception 'RO source overwritten';end if;
 v_unauthorized:=false;
 begin perform public.atlas_team_save_node_english('ftc-main',v_team,v_design,'Wrong','<p>Wrong</p>','2000-01-01'::timestamptz);exception when serialization_failure then v_unauthorized:=true;end;
 if not v_unauthorized then raise exception 'Stale editor write was accepted';end if;
 update public.atlas_team_nodes set content=content||'<p>New RO source.</p>' where id=v_design;
 if (select english_current from public.atlas_team_nodes where id=v_design) then raise exception 'Changed RO source did not invalidate EN';end if;
 select * into v_node from public.atlas_team_nodes where id=v_design;
 perform public.atlas_team_save_node_english('ftc-main',v_team,v_design,'Reviewed','<p>Reviewed EN.</p>',v_node.updated_at);
 if not (select english_current from public.atlas_team_nodes where id=v_design) then raise exception 'Reviewed EN not current';end if;
 -- InfotronX is explicitly Romanian-only, even when the caller uses EN elsewhere.
 select id,english_content into v_design,v_ro from public.atlas_team_nodes where project_id='ftc-main' and team_id=1 and source_public_node_id=999767;
 perform public.atlas_seed_team_node_english('ftc-main',1,v_design);
 if (select english_content from public.atlas_team_nodes where id=v_design) is distinct from v_ro then raise exception 'InfotronX EN was populated';end if;
 v_unauthorized:=false;
 begin perform public.atlas_team_save_node_english('ftc-main',1,v_design,'Disabled','<p>Disabled</p>',(select updated_at from public.atlas_team_nodes where id=v_design));exception when others then if sqlerrm='This Team Atlas uses Romanian documentation' then v_unauthorized:=true;else raise;end if;end;
 if not v_unauthorized then raise exception 'InfotronX EN editor accepted a write';end if;
 perform set_config('atlas.test.english_team',v_team::text,true);
 perform set_config('atlas.test.english_node',v_motor::text,true);
 perform set_config('request.jwt.claim.sub',gen_random_uuid()::text,true);
end $test$;
set local role authenticated;
do $outsider$
declare blocked boolean:=false;team_id bigint:=current_setting('atlas.test.english_team')::bigint;node_id bigint:=current_setting('atlas.test.english_node')::bigint;
begin
 if exists(select 1 from public.atlas_team_nodes n where n.team_id=current_setting('atlas.test.english_team')::bigint) then raise exception 'Private EN document exposed across teams';end if;
 begin perform public.atlas_team_save_node_english('ftc-main',team_id,node_id,'Denied','<p>Denied</p>',now());exception when insufficient_privilege then blocked:=true;end;
 if not blocked then raise exception 'Outsider edit was accepted';end if;
 blocked:=false;
 begin perform public.atlas_seed_team_node_english('ftc-main',team_id,node_id);exception when insufficient_privilege then blocked:=true;end;
 if not blocked then raise exception 'Internal seeder exposed';end if;
end $outsider$;
reset role;
set local role anon;
do $anon$
declare blocked boolean:=false;
begin
 begin perform public.atlas_copy_global_lessons('ftc-main',current_setting('atlas.test.english_team')::bigint,5,array[999767]::bigint[],null,true);exception when insufficient_privilege then blocked:=true;end;
 if not blocked then raise exception 'Anonymous copy accepted';end if;
end $anon$;
reset role;
select 'Team EN copy, private asset/link mapping, independent edits, stale protection, InfotronX opt-out, outsider RLS and anonymous denial passed' as verification;
rollback;

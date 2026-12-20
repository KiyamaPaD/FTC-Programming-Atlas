begin;
do $guard$ begin if (select md5(content) from public.atlas_team_nodes where project_id='ftc-main' and team_id=1 and id=67) is distinct from '0a44b0768285070b0fbdbbfff50bae1f' then raise exception 'Unexpected team math 67';end if;end $guard$;
update public.atlas_team_nodes set content=replace(content,'\mathrm{ieșire}','\text{ieșire}') where project_id='ftc-main' and team_id=1 and id=67;
do $guard$ begin if (select md5(content) from public.atlas_team_nodes where project_id='ftc-main' and team_id=1 and id=67) is distinct from '44703d885a99759450fa3279e80860bf' then raise exception 'Unexpected team math 67';end if;end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_team_nodes where project_id='ftc-main' and team_id=1 and id=28) is distinct from '7dbf14bc7bc90710d17898d3d6002337' then raise exception 'Unexpected team math 28';end if;end $guard$;
update public.atlas_team_nodes set content=replace(content,'t_{j-1}<t_k','t_{j-1}&lt;t_k') where project_id='ftc-main' and team_id=1 and id=28;
do $guard$ begin if (select md5(content) from public.atlas_team_nodes where project_id='ftc-main' and team_id=1 and id=28) is distinct from 'ef08478127cca3c366bb957972a7e1e1' then raise exception 'Unexpected team math 28';end if;end $guard$;
commit;

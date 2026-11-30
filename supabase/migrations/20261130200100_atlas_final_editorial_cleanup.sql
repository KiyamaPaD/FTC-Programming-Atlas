begin;

update public.atlas_nodes
set content = replace(content, ' Titlu/autor verificate prin oEmbed; nu este un test pe robotul InfotronX.', ''),
    updated_at = now()
where project_id = 'ftc-main' and id = 999543
  and content like '%Titlu/autor verificate prin oEmbed; nu este un test pe robotul InfotronX.%';

update public.atlas_team_nodes
set content = replace(content, ' Titlu/autor verificate prin oEmbed; nu este un test pe robotul InfotronX.', ''),
    updated_at = now()
where project_id = 'ftc-main' and team_id = 1 and source_public_node_id = 999543
  and content like '%Titlu/autor verificate prin oEmbed; nu este un test pe robotul InfotronX.%';

update public.atlas_node_code_snippets
set code = split_part(code, chr(10), 1),
    title = 'Antet CSV pentru caracterizare',
    description = 'Tensiunea estimată este comanda aplicată înmulțită cu tensiunea bateriei. În fișa rulării păstrează și ticks pe rotație, raportul mecanic, configurația și sarcina.',
    updated_at = now()
where project_id = 'ftc-main' and node_id = 999560 and id = 2116
  and title = 'Identification dataset columns' and code like 'run_id,time_s,%';

update public.atlas_team_node_code_snippets
set code = split_part(code, chr(10), 1),
    title = 'Antet CSV pentru caracterizare',
    description = 'Tensiunea estimată este comanda aplicată înmulțită cu tensiunea bateriei. În fișa rulării păstrează și ticks pe rotație, raportul mecanic, configurația și sarcina.',
    updated_at = now()
where project_id = 'ftc-main' and team_id = 1 and node_id = 106 and id = 545
  and title = 'Identification dataset columns' and code like 'run_id,time_s,%';

commit;

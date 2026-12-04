-- Atlas audit: distinguish expansion power, RS-485 and the Driver Station link.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_control_hub_links_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_control_hub_links_patches values
(999585, 6, $atlas_text$ec08f6964418bb76f2e9f0985450e085$atlas_text$, $atlas_text$a64634fb6b2c23cd52e3384156a82004$atlas_text$, 1, $atlas_text$<h2>7. Bateria și alimentarea</h2>$atlas_text$, $atlas_text$<h3>Urmărește separat energia și datele până la Expansion Hub</h3>
<p>Într-un robot cu Control Hub și Expansion Hub, identifică mai întâi cele două trasee dintre module. Cablul XT30 din configurația descrisă de FIRST duce alimentarea de 12 V. Cablul RS-485 duce datele dintre hub-uri. Un modul alimentat poate să nu răspundă la comenzi dacă legătura de date lipsește.</p>
<table><thead><tr><th>Traseu</th><th>Ce leagă</th><th>Ce dovadă cauți</th></tr></thead><tbody>
<tr><td>XT30</td><td>Alimentarea robotului de intrarea de alimentare a modulului.</td><td>Identifică fizic traseul și observă indicatorul de stare conform ghidului REV.</td></tr>
<tr><td>RS-485</td><td>Portul de comunicație al Control Hub-ului de Expansion Hub.</td><td>Verifică dacă Robot Controller poate detecta modulul atunci când este alimentat.</td></tr>
<tr><td>Portul motorului</td><td>Un actuator de un anumit hub și port.</td><td>Notează, de exemplu, «Expansion Hub, motor 0». Motor 0 de pe Control Hub este alt canal.</td></tr>
</tbody></table>
<p>Dacă găsești modulul în configurație, compară și locul fizic al actuatorului cu acea configurație. Un rând salvat pentru Expansion Hub poate exista chiar când modulul nu răspunde în testul de acum. Oprește alimentarea înainte să modifici cablurile dintre hub-uri, conform procedurii FIRST.</p>
<p><strong>Exersează.</strong> Dacă un actuator este conectat la Expansion Hub, ce dovezi arată că modulul are alimentare și că legătura de date funcționează?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=control-hub-link-isolation">Compară traseele în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999586">Continuă cu trierea pe straturi</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/control_system.pdf#page=110">FIRST · Connecting the Expansion Hub</a></p>
<h2>7. Bateria și alimentarea</h2>$atlas_text$, $atlas_text$<h3>Urmărește separat energia și datele până la Expansion Hub</h3>
<p>Într-un robot cu Control Hub și Expansion Hub, identifică mai întâi cele două trasee dintre module. Cablul XT30 din configurația descrisă de FIRST duce alimentarea de 12 V. Cablul RS-485 duce datele dintre hub-uri. Un modul alimentat poate să nu răspundă la comenzi dacă legătura de date lipsește.</p>
<table><thead><tr><th>Traseu</th><th>Ce leagă</th><th>Ce dovadă cauți</th></tr></thead><tbody>
<tr><td>XT30</td><td>Alimentarea robotului de intrarea de alimentare a modulului.</td><td>Identifică fizic traseul și observă indicatorul de stare conform ghidului REV.</td></tr>
<tr><td>RS-485</td><td>Portul de comunicație al Control Hub-ului de Expansion Hub.</td><td>Verifică dacă Robot Controller poate detecta modulul atunci când este alimentat.</td></tr>
<tr><td>Portul motorului</td><td>Un actuator de un anumit hub și port.</td><td>Notează, de exemplu, «Expansion Hub, motor 0». Motor 0 de pe Control Hub este alt canal.</td></tr>
</tbody></table>
<p>Dacă găsești modulul în configurație, compară și locul fizic al actuatorului cu acea configurație. Un rând salvat pentru Expansion Hub poate exista chiar când modulul nu răspunde în testul de acum. Oprește alimentarea înainte să modifici cablurile dintre hub-uri, conform procedurii FIRST.</p>
<p><strong>Exersează.</strong> Dacă un actuator este conectat la Expansion Hub, ce dovezi arată că modulul are alimentare și că legătura de date funcționează?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=control-hub-link-isolation&amp;team=1">Compară traseele în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-7">Continuă cu trierea pe straturi</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/control_system.pdf#page=110">FIRST · Connecting the Expansion Hub</a></p>
<h2>7. Bateria și alimentarea</h2>$atlas_text$),
(999586, 7, $atlas_text$849f5478d050bf84329115bb8dd04c1a$atlas_text$, $atlas_text$849f5478d050bf84329115bb8dd04c1a$atlas_text$, 1, $atlas_text$<h2>20. Greșeli comune</h2>$atlas_text$, $atlas_text$<h3>Localizează lipsa răspunsului fără să schimbi codul</h3>
<p>Imaginează-ți că Driver Station arată o conexiune la Control Hub-ul corect, dar Expansion Hub lipsește din detectarea hardware. Verificarea conexiunii cu Driver Station a trecut. Mai ai de separat alimentarea Expansion Hub-ului, comunicația cu modulul și configurația hardware activă.</p>
<ol><li>Înregistrează numele Robot Controller-ului conectat și configurația activă. O configurație salvată exprimă cum ar trebui să fie conectat robotul.</li><li>Verifică indicatorul de stare al Expansion Hub-ului și interpretarea pentru modelul și versiunea lui. Dacă lipsește semnalul de alimentare, inspectează traseul de putere înainte să modifici numele din cod.</li><li>Dacă modulul pare alimentat, compară configurația cu rezultatul detectării din acel moment și inspectează traseul RS-485 cu robotul oprit. Un modul lipsă la detectare justifică investigația pe acea ramură. Simptomul poate avea și alte cauze, inclusiv conectori sau probleme ale modulului.</li><li>Dacă ambele hub-uri sunt detectate, urmărește exact actuatorul și configurația lui până la numele folosit în <code>hardwareMap</code>. Verifică portul și tipul de dispozitiv înainte să rescrii logica OpMode-ului.</li></ol>
<p>Dacă Driver Station pierde conexiunea, nu mai poți folosi ecranul DS drept probă curentă despre RS-485. Pentru concluzia despre module, folosește o urmă locală care acoperă același interval sau așteaptă restabilirea conexiunii și repetă verificarea. O probă luată după reconectare descrie starea de după reconectare.</p>
<p><strong>Exersează.</strong> Dacă atât o lipsă de alimentare, cât și o legătură RS-485 lipsă pot face modulul invizibil, ce observație suplimentară ajută să le deosebești?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=control-hub-link-isolation">Încearcă lipsa de alimentare și lipsa datelor</a> · <a href="https://ftcprogrammingatlas.com/node/999585">Revino la traseele fizice ale robotului</a> · <a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/expansion-hub-troubleshooting">REV · Expansion Hub Troubleshooting</a></p>
<h2>20. Greșeli comune</h2>$atlas_text$, $atlas_text$<h3>Localizează lipsa răspunsului fără să schimbi codul</h3>
<p>Imaginează-ți că Driver Station arată o conexiune la Control Hub-ul corect, dar Expansion Hub lipsește din detectarea hardware. Verificarea conexiunii cu Driver Station a trecut. Mai ai de separat alimentarea Expansion Hub-ului, comunicația cu modulul și configurația hardware activă.</p>
<ol><li>Înregistrează numele Robot Controller-ului conectat și configurația activă. O configurație salvată exprimă cum ar trebui să fie conectat robotul.</li><li>Verifică indicatorul de stare al Expansion Hub-ului și interpretarea pentru modelul și versiunea lui. Dacă lipsește semnalul de alimentare, inspectează traseul de putere înainte să modifici numele din cod.</li><li>Dacă modulul pare alimentat, compară configurația cu rezultatul detectării din acel moment și inspectează traseul RS-485 cu robotul oprit. Un modul lipsă la detectare justifică investigația pe acea ramură. Simptomul poate avea și alte cauze, inclusiv conectori sau probleme ale modulului.</li><li>Dacă ambele hub-uri sunt detectate, urmărește exact actuatorul și configurația lui până la numele folosit în <code>hardwareMap</code>. Verifică portul și tipul de dispozitiv înainte să rescrii logica OpMode-ului.</li></ol>
<p>Dacă Driver Station pierde conexiunea, nu mai poți folosi ecranul DS drept probă curentă despre RS-485. Pentru concluzia despre module, folosește o urmă locală care acoperă același interval sau așteaptă restabilirea conexiunii și repetă verificarea. O probă luată după reconectare descrie starea de după reconectare.</p>
<p><strong>Exersează.</strong> Dacă atât o lipsă de alimentare, cât și o legătură RS-485 lipsă pot face modulul invizibil, ce observație suplimentară ajută să le deosebești?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=control-hub-link-isolation&amp;team=1">Încearcă lipsa de alimentare și lipsa datelor</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-6">Revino la traseele fizice ale robotului</a> · <a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/expansion-hub-troubleshooting">REV · Expansion Hub Troubleshooting</a></p>
<h2>20. Greșeli comune</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_control_hub_links_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_control_hub_links_patches where public_id=item.public_id order by ordinal loop
      if cardinality(string_to_array(global_body,edit.anchor)) is distinct from 2
         or cardinality(string_to_array(team_body,edit.anchor)) is distinct from 2 then
        raise exception 'Lesson % missing unique anchor %',item.public_id,edit.ordinal;
      end if;
      global_body := replace(global_body,edit.anchor,edit.global_replacement);
      team_body := replace(team_body,edit.anchor,edit.team_replacement);
    end loop;

    update public.atlas_nodes set content=global_body where project_id='ftc-main' and id=item.public_id;
    update public.atlas_team_nodes set content=team_body,
      source_snapshot=public.atlas_public_source_snapshot('ftc-main',item.public_id)
      where project_id='ftc-main' and team_id=1 and id=item.team_id;
  end loop;
end
$apply$;

commit;

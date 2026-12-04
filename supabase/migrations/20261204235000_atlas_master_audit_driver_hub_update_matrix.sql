-- Atlas audit: compare isolated Driver Hub operating system and application changes.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_driver_hub_update_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_driver_hub_update_patches values
(999573, 125, $atlas_text$08811e7c8afcb4854ce7d4c33541cca1$atlas_text$, $atlas_text$f4b0c3c3f1c38b541bd2ad1831b8722a$atlas_text$, 1, $atlas_text$<h2>Surse oficiale</h2>$atlas_text$, $atlas_text$<h3>Un test de gamepad pe care îl poți repeta după o actualizare</h3>
<p>Înainte să schimbi o versiune, alege un simptom pe care îl poți reproduce. De exemplu, același gamepad se alocă pe Driver Station, dar un OpMode de test nu vede apăsarea. Folosește un OpMode care doar citește și afișează intrările, cu robotul imobil. Verifică aceeași apăsare de aproximativ o secundă și eliberarea ei, pe același slot.</p>
<ol><li>Conectează același gamepad în același port, așteaptă conexiunea cu același Robot Controller și atribuie controllerul aceluiași slot.</li><li>În OpMode-ul de test, afișează separat <code>gamepad1.a</code> și <code>gamepad2.a</code>. Verifică traseul <code>false → true → false</code> pe slotul așteptat.</li><li>Repetă de trei ori cu aceeași procedură. Notează separat dacă a reușit alocarea și dacă a ajuns schimbarea intrării în telemetrie. Dacă intrarea apare pe celălalt slot, notează asta înainte să suspectezi portul sau sistemul.</li></ol>
<p>REV tratează sistemul de operare al Driver Hub-ului și aplicația Driver Station ca două componente actualizabile separat. Dacă le schimbi în aceeași rundă și intrarea devine vizibilă, ai un rezultat pentru combinația nouă. Pentru a testa ce schimbare este suficientă, ai nevoie și de cel puțin o probă în care cealaltă versiune a rămas aceeași.</p>
<p><strong>Exersează.</strong> Dacă alocarea este vizibilă, iar <code>gamepad2.a</code> se schimbă în loc de <code>gamepad1.a</code>, ce verifici înaintea unui update? Cum notezi rezultatul pentru fiecare etapă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=driver-hub-update-matrix">Compară strategiile de test în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999493">Continuă cu evidența din REV Hardware Client</a> · <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-the-driver-hub">REV · Updating the Driver Hub</a></p>
<h2>Surse oficiale</h2>$atlas_text$, $atlas_text$<h3>Un test de gamepad pe care îl poți repeta după o actualizare</h3>
<p>Înainte să schimbi o versiune, alege un simptom pe care îl poți reproduce. De exemplu, același gamepad se alocă pe Driver Station, dar un OpMode de test nu vede apăsarea. Folosește un OpMode care doar citește și afișează intrările, cu robotul imobil. Verifică aceeași apăsare de aproximativ o secundă și eliberarea ei, pe același slot.</p>
<ol><li>Conectează același gamepad în același port, așteaptă conexiunea cu același Robot Controller și atribuie controllerul aceluiași slot.</li><li>În OpMode-ul de test, afișează separat <code>gamepad1.a</code> și <code>gamepad2.a</code>. Verifică traseul <code>false → true → false</code> pe slotul așteptat.</li><li>Repetă de trei ori cu aceeași procedură. Notează separat dacă a reușit alocarea și dacă a ajuns schimbarea intrării în telemetrie. Dacă intrarea apare pe celălalt slot, notează asta înainte să suspectezi portul sau sistemul.</li></ol>
<p>REV tratează sistemul de operare al Driver Hub-ului și aplicația Driver Station ca două componente actualizabile separat. Dacă le schimbi în aceeași rundă și intrarea devine vizibilă, ai un rezultat pentru combinația nouă. Pentru a testa ce schimbare este suficientă, ai nevoie și de cel puțin o probă în care cealaltă versiune a rămas aceeași.</p>
<p><strong>Exersează.</strong> Dacă alocarea este vizibilă, iar <code>gamepad2.a</code> se schimbă în loc de <code>gamepad1.a</code>, ce verifici înaintea unui update? Cum notezi rezultatul pentru fiecare etapă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=driver-hub-update-matrix&amp;team=1">Compară strategiile de test în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-37">Continuă cu evidența din REV Hardware Client</a> · <a href="https://docs.revrobotics.com/duo-control/managing-the-control-system/updating-the-driver-hub">REV · Updating the Driver Hub</a></p>
<h2>Surse oficiale</h2>$atlas_text$),
(999493, 37, $atlas_text$a4cc033b7cc2edf7d398e703f0544837$atlas_text$, $atlas_text$a45a61be373fa600d81a1ed8b4c7f20e$atlas_text$, 1, $atlas_text$<h2>Termeni și unități</h2>$atlas_text$, $atlas_text$<h3>Ce poți afla dacă actualizezi separat OS și Driver Station?</h3>
<p>În Hardware Client, înregistrează separat versiunile Driver Hub OS și Driver Station App înainte și după schimbare. Notează și versiunea Robot Controller, commitul TeamCode și dispozitivul folosit. Folosește același gamepad, același port și aceeași procedură de test. Dacă schimbi și cablul, rezultatele următoare includ efectul acestei a treia schimbări.</p>
<table><thead><tr><th>Probă</th><th>Driver Hub OS</th><th>Driver Station App</th><th>Rezultat ipotetic</th></tr></thead><tbody>
<tr><td>1 · Referință</td><td>Vechi</td><td>Veche</td><td>Eșec</td></tr>
<tr><td>2 · OS separat</td><td>Nou</td><td>Veche</td><td>Trece</td></tr>
<tr><td>3 · Aplicație separat</td><td>Vechi</td><td>Nouă</td><td>Netestată</td></tr>
<tr><td>4 · Ambele</td><td>Nou</td><td>Nouă</td><td>Trece</td></tr>
</tbody></table>
<p>Proba 2 arată că versiunea nouă de OS este suficientă pentru testul respectiv alături de aplicația veche, în condițiile înregistrate. Aplicația nouă singură poate încă să fie suficientă, fiindcă proba 3 lipsește. Dacă ai efectuat numai probele 1 și 4, rezultatul ar fi compatibil și cu un efect al aplicației singure sau cu o interacțiune între componente.</p>
<p>Verifică întâi dacă versiunea intermediară este acceptată în documentația producătorului. Matricea arată ce concluzie susține fiecare probă. Poți lăsa o celulă netestată și păstra concluzia limitată la combinațiile încercate. Dacă testul e intermitent, păstrează rezultatul fiecărei încercări și aceeași procedură în fiecare combinație.</p>
<p><strong>Exersează.</strong> Dacă probele 2 și 3 eșuează, iar 4 trece, ce poți afirma despre aceste combinații? Cum se schimbă concluzia dacă în proba 4 s-a folosit alt port USB?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=driver-hub-update-matrix">Compară matricea completă cu update-ul simultan</a> · <a href="https://ftcprogrammingatlas.com/node/999573">Revino la procedura de test pentru gamepad</a> · <a href="https://docs.revrobotics.com/rev-hardware-client/duo/driver-hub/update">REV · Actualizări individuale în Hardware Client</a></p>
<h2>Termeni și unități</h2>$atlas_text$, $atlas_text$<h3>Ce poți afla dacă actualizezi separat OS și Driver Station?</h3>
<p>În Hardware Client, înregistrează separat versiunile Driver Hub OS și Driver Station App înainte și după schimbare. Notează și versiunea Robot Controller, commitul TeamCode și dispozitivul folosit. Folosește același gamepad, același port și aceeași procedură de test. Dacă schimbi și cablul, rezultatele următoare includ efectul acestei a treia schimbări.</p>
<table><thead><tr><th>Probă</th><th>Driver Hub OS</th><th>Driver Station App</th><th>Rezultat ipotetic</th></tr></thead><tbody>
<tr><td>1 · Referință</td><td>Vechi</td><td>Veche</td><td>Eșec</td></tr>
<tr><td>2 · OS separat</td><td>Nou</td><td>Veche</td><td>Trece</td></tr>
<tr><td>3 · Aplicație separat</td><td>Vechi</td><td>Nouă</td><td>Netestată</td></tr>
<tr><td>4 · Ambele</td><td>Nou</td><td>Nouă</td><td>Trece</td></tr>
</tbody></table>
<p>Proba 2 arată că versiunea nouă de OS este suficientă pentru testul respectiv alături de aplicația veche, în condițiile înregistrate. Aplicația nouă singură poate încă să fie suficientă, fiindcă proba 3 lipsește. Dacă ai efectuat numai probele 1 și 4, rezultatul ar fi compatibil și cu un efect al aplicației singure sau cu o interacțiune între componente.</p>
<p>Verifică întâi dacă versiunea intermediară este acceptată în documentația producătorului. Matricea arată ce concluzie susține fiecare probă. Poți lăsa o celulă netestată și păstra concluzia limitată la combinațiile încercate. Dacă testul e intermitent, păstrează rezultatul fiecărei încercări și aceeași procedură în fiecare combinație.</p>
<p><strong>Exersează.</strong> Dacă probele 2 și 3 eșuează, iar 4 trece, ce poți afirma despre aceste combinații? Cum se schimbă concluzia dacă în proba 4 s-a folosit alt port USB?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=driver-hub-update-matrix&amp;team=1">Compară matricea completă cu update-ul simultan</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-125">Revino la procedura de test pentru gamepad</a> · <a href="https://docs.revrobotics.com/rev-hardware-client/duo/driver-hub/update">REV · Actualizări individuale în Hardware Client</a></p>
<h2>Termeni și unități</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_driver_hub_update_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_driver_hub_update_patches where public_id=item.public_id order by ordinal loop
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

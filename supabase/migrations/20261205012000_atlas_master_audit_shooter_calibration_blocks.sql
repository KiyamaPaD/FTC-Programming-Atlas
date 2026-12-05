-- Atlas audit: compare mechanical configurations within battery conditions.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_calibration_block_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_calibration_block_patches values
(999520, 66, $atlas_text$5e97054f0120ee3cd9a8fe9ff3a47133$atlas_text$, $atlas_text$526b921c9f07c998578b00e394e32cc7$atlas_text$, 1, $atlas_text$<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$, $atlas_text$<h3>Compară mecanica în condiții de baterie comparabile</h3>
<p>Imaginează-ți două configurații ale aceleiași intrări. A păstrează ghidajul inițial, B folosește un ghidaj diferit. Vrei să vezi dacă piesa intră repetabil și dacă rezultatul la țintă se schimbă. Dacă rulezi toate probele A la început și toate probele B spre final, ai schimbat simultan configurația și starea bateriei. Când vezi mai multe ratări la final, testul nu îți arată cât din diferență vine de la fiecare schimbare.</p>
<p>Notează ce definește configurațiile A și B și fixează restul condițiilor, inclusiv poziția robotului, tipul piesei, comanda și ritmul de alimentare. Adoptă același moment de citire a tensiunii pentru fiecare probă, de exemplu imediat înainte de secvență. Alege dinainte două intervale de tensiune întâlnite în regimul obișnuit. În fiecare interval, încearcă ambele configurații cu același număr de probe. Dacă schimbarea mecanică ia timp, folosește serii scurte și inversează ordinea A/B între repetări. Notează intervalul și ordinea efectivă.</p>
<p>În jurnal, notează separat ce ai observat la intrarea piesei și dacă piesa a ajuns la țintă. O piesă poate intra normal și totuși rata. Dacă ai probe pentru configurația B doar într-un interval, ai nevoie de A și B în același interval ca să faci comparația acolo.</p>
<p><strong>Exersează.</strong> Dacă ai făcut o serie A la început și o serie B la final, care este următoarea probă pe care ai face-o ca să separi cele două influențe?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=shooter-calibration-blocks">Compară alocările în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999525">Continuă cu tabelul de calibrare</a> · <a href="https://www.itl.nist.gov/div898/handbook/pri/section3/pri332.htm">NIST · Experiment pe blocuri</a></p>
<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$, $atlas_text$<h3>Compară mecanica în condiții de baterie comparabile</h3>
<p>Imaginează-ți două configurații ale aceleiași intrări. A păstrează ghidajul inițial, B folosește un ghidaj diferit. Vrei să vezi dacă piesa intră repetabil și dacă rezultatul la țintă se schimbă. Dacă rulezi toate probele A la început și toate probele B spre final, ai schimbat simultan configurația și starea bateriei. Când vezi mai multe ratări la final, testul nu îți arată cât din diferență vine de la fiecare schimbare.</p>
<p>Notează ce definește configurațiile A și B și fixează restul condițiilor, inclusiv poziția robotului, tipul piesei, comanda și ritmul de alimentare. Adoptă același moment de citire a tensiunii pentru fiecare probă, de exemplu imediat înainte de secvență. Alege dinainte două intervale de tensiune întâlnite în regimul obișnuit. În fiecare interval, încearcă ambele configurații cu același număr de probe. Dacă schimbarea mecanică ia timp, folosește serii scurte și inversează ordinea A/B între repetări. Notează intervalul și ordinea efectivă.</p>
<p>În jurnal, notează separat ce ai observat la intrarea piesei și dacă piesa a ajuns la țintă. O piesă poate intra normal și totuși rata. Dacă ai probe pentru configurația B doar într-un interval, ai nevoie de A și B în același interval ca să faci comparația acolo.</p>
<p><strong>Exersează.</strong> Dacă ai făcut o serie A la început și o serie B la final, care este următoarea probă pe care ai face-o ca să separi cele două influențe?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=shooter-calibration-blocks&amp;team=1">Compară alocările în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-71">Continuă cu tabelul de calibrare</a> · <a href="https://www.itl.nist.gov/div898/handbook/pri/section3/pri332.htm">NIST · Experiment pe blocuri</a></p>
<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$),
(999525, 71, $atlas_text$1cd2c84a8e32361c9302bdd4dc10205d$atlas_text$, $atlas_text$99b24b22c9ba00a62d92aeca73116ab1$atlas_text$, 1, $atlas_text$<h2>Ce trebuie să conțină rezultatul?</h2>$atlas_text$, $atlas_text$<h3>Cum poate câștiga B în total când A câștigă în fiecare grup?</h3>
<p>Mai jos sunt 100 de încercări fictive pentru fiecare configurație, toate la aceeași cadență. Fiecare celulă arată reușitele împărțite la numărul de încercări în condiția respectivă.</p>
<table><thead><tr><th>Condiția bateriei</th><th>Configurația A</th><th>Configurația B</th></tr></thead><tbody>
<tr><td>Mai încărcată</td><td>18/20 = 90%</td><td>64/80 = 80%</td></tr>
<tr><td>Mai puțin încărcată</td><td>48/80 = 60%</td><td>10/20 = 50%</td></tr>
<tr><td>Total</td><td>66/100 = 66%</td><td>74/100 = 74%</td></tr>
</tbody></table>
<p>A conduce cu 10 puncte procentuale în fiecare condiție. În total, B conduce cu 8 puncte procentuale fiindcă a avut 80 de probe în condiția cu rate mai mari, iar A a avut acolo doar 20. În procentul total, fiecare încercare contează la fel, așa că grupul de 80 are de patru ori ponderea grupului de 20. Inversarea rezultatului la combinarea grupurilor se numește paradoxul lui Simpson.</p>
<p>Setează 50 de probe în fiecare condiție pentru A și pentru B. Cu ratele păstrate de simulator, A ajunge la 45 + 30 = 75 de reușite, iar B la 40 + 25 = 65. Pe robot, ratele în sine se pot schimba între serii. Raportează numărul de reușite și încercări în fiecare interval al bateriei și separat pentru secvențele de 1, 2 și 4 piese. Păstrează definiția unei reușite și regulile pentru probele întrerupte pe tot parcursul testului.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=shooter-calibration-blocks">Compară alocările în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999520">Vezi cum compari două configurații mecanice</a></p>
<h2>Ce trebuie să conțină rezultatul?</h2>$atlas_text$, $atlas_text$<h3>Cum poate câștiga B în total când A câștigă în fiecare grup?</h3>
<p>Mai jos sunt 100 de încercări fictive pentru fiecare configurație, toate la aceeași cadență. Fiecare celulă arată reușitele împărțite la numărul de încercări în condiția respectivă.</p>
<table><thead><tr><th>Condiția bateriei</th><th>Configurația A</th><th>Configurația B</th></tr></thead><tbody>
<tr><td>Mai încărcată</td><td>18/20 = 90%</td><td>64/80 = 80%</td></tr>
<tr><td>Mai puțin încărcată</td><td>48/80 = 60%</td><td>10/20 = 50%</td></tr>
<tr><td>Total</td><td>66/100 = 66%</td><td>74/100 = 74%</td></tr>
</tbody></table>
<p>A conduce cu 10 puncte procentuale în fiecare condiție. În total, B conduce cu 8 puncte procentuale fiindcă a avut 80 de probe în condiția cu rate mai mari, iar A a avut acolo doar 20. În procentul total, fiecare încercare contează la fel, așa că grupul de 80 are de patru ori ponderea grupului de 20. Inversarea rezultatului la combinarea grupurilor se numește paradoxul lui Simpson.</p>
<p>Setează 50 de probe în fiecare condiție pentru A și pentru B. Cu ratele păstrate de simulator, A ajunge la 45 + 30 = 75 de reușite, iar B la 40 + 25 = 65. Pe robot, ratele în sine se pot schimba între serii. Raportează numărul de reușite și încercări în fiecare interval al bateriei și separat pentru secvențele de 1, 2 și 4 piese. Păstrează definiția unei reușite și regulile pentru probele întrerupte pe tot parcursul testului.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=shooter-calibration-blocks&amp;team=1">Compară alocările în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-66">Vezi cum compari două configurații mecanice</a></p>
<h2>Ce trebuie să conțină rezultatul?</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_calibration_block_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_calibration_block_patches where public_id=item.public_id order by ordinal loop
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

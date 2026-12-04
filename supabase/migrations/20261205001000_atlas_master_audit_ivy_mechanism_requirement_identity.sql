-- Atlas audit: compare Ivy requirements with the mechanism instance owning a device.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_mechanism_requirement_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_mechanism_requirement_patches values
(999537, 83, $atlas_text$7cb5a85b8de81be3de23394f44e12147$atlas_text$, $atlas_text$fb67c160fe0f962c9397c6871cc5e4a8$atlas_text$, 1, $atlas_text$<h2>Surse pentru verificările practice</h2>$atlas_text$, $atlas_text$<h3>Schedulerul vede cheile declarate, nu portul motorului</h3>
<p>În Ivy core 1.1.1, schedulerul caută fiecare requirement în harta cerințelor active. Cheile sunt obiecte comparate conform regulilor colecțiilor Java. Pentru două clase care păstrează implementarea standard a <code>equals</code>, două instanțe diferite rămân două chei, chiar dacă ambele controlează <code>intakeMotor</code>.</p>
<p>Modelează cazul cu două comenzi pasive. Comanda A rulează deja cu prioritatea 0 și folosește politica <code>END</code> când e întreruptă. Comanda B declară <code>CANCEL</code> dacă e blocată de o prioritate mai mare. Atunci poți prezice concret:</p>
<table><thead><tr><th>Requirement</th><th>Cererea pentru B</th><th>După cerere</th></tr></thead><tbody>
<tr><td>Aceeași cheie</td><td>Prioritate −1</td><td>A rămâne activă. B nu pornește.</td></tr>
<tr><td>Aceeași cheie</td><td>Prioritate 0 și <code>OVERRIDE</code></td><td>A primește <code>INTERRUPTED</code>. B pornește.</td></tr>
<tr><td>Aceeași cheie</td><td>Prioritate 0 și <code>CANCEL</code> la egalitate</td><td>A rămâne activă. B nu pornește.</td></tr>
<tr><td>Două chei distincte</td><td>Prioritate −1</td><td>Ambele pot rula. Schedulerul nu găsește un conflict declarat.</td></tr>
</tbody></table>
<p>Dacă B o întrerupe pe A cu politica <code>END</code>, terminarea lui B nu pornește A din nou. Pentru a verifica traseul fără actuatoare, pune în jurnal numele comenzii la <code>start</code>, la fiecare <code>execute</code> și în <code>end</code>, împreună cu motivul terminării. Practică pe aceleași două comenzi și schimbă doar cheia partajată, apoi doar prioritatea.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ivy-mechanism-requirement-identity">Schimbă cheia și prioritatea în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999538">Aplică regula la un Mechanism în NextFTC</a> · <a href="https://pedropathing.com/docs/ivy/requirements-and-priorities">Pedro Pathing · Requirements and Priorities</a></p>
<h2>Surse pentru verificările practice</h2>$atlas_text$, $atlas_text$<h3>Schedulerul vede cheile declarate, nu portul motorului</h3>
<p>În Ivy core 1.1.1, schedulerul caută fiecare requirement în harta cerințelor active. Cheile sunt obiecte comparate conform regulilor colecțiilor Java. Pentru două clase care păstrează implementarea standard a <code>equals</code>, două instanțe diferite rămân două chei, chiar dacă ambele controlează <code>intakeMotor</code>.</p>
<p>Modelează cazul cu două comenzi pasive. Comanda A rulează deja cu prioritatea 0 și folosește politica <code>END</code> când e întreruptă. Comanda B declară <code>CANCEL</code> dacă e blocată de o prioritate mai mare. Atunci poți prezice concret:</p>
<table><thead><tr><th>Requirement</th><th>Cererea pentru B</th><th>După cerere</th></tr></thead><tbody>
<tr><td>Aceeași cheie</td><td>Prioritate −1</td><td>A rămâne activă. B nu pornește.</td></tr>
<tr><td>Aceeași cheie</td><td>Prioritate 0 și <code>OVERRIDE</code></td><td>A primește <code>INTERRUPTED</code>. B pornește.</td></tr>
<tr><td>Aceeași cheie</td><td>Prioritate 0 și <code>CANCEL</code> la egalitate</td><td>A rămâne activă. B nu pornește.</td></tr>
<tr><td>Două chei distincte</td><td>Prioritate −1</td><td>Ambele pot rula. Schedulerul nu găsește un conflict declarat.</td></tr>
</tbody></table>
<p>Dacă B o întrerupe pe A cu politica <code>END</code>, terminarea lui B nu pornește A din nou. Pentru a verifica traseul fără actuatoare, pune în jurnal numele comenzii la <code>start</code>, la fiecare <code>execute</code> și în <code>end</code>, împreună cu motivul terminării. Practică pe aceleași două comenzi și schimbă doar cheia partajată, apoi doar prioritatea.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ivy-mechanism-requirement-identity&amp;team=1">Schimbă cheia și prioritatea în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-84">Aplică regula la un Mechanism în NextFTC</a> · <a href="https://pedropathing.com/docs/ivy/requirements-and-priorities">Pedro Pathing · Requirements and Priorities</a></p>
<h2>Surse pentru verificările practice</h2>$atlas_text$),
(999538, 84, $atlas_text$a928807e869f72874963a6c5f19234f8$atlas_text$, $atlas_text$eb7db30a85251f3e0f59e92c9705c69c$atlas_text$, 1, $atlas_text$<h2>Surse pentru verificările practice</h2>$atlas_text$, $atlas_text$<h3>Un singur Mechanism pentru același intake</h3>
<p>În NextFTC v2, helper-ele <code>Mechanism.instant</code> și <code>Mechanism.infinite</code> adaugă mecanismul curent drept requirement. Dacă programezi <code>forward()</code> pe o instanță și <code>reverse()</code> pe alta, schedulerul primește cele două obiecte. Când obiectele sunt chei distincte, simplul fapt că au același nume de motor în configurație nu le pune în conflict.</p>
<p>Construiește o singură instanță a mecanismului pentru acel canal, în locul unde configurezi robotul. Înregistrează instanța conform lifecycle-ului NextFTC. Dă apoi aceeași referință codului care leagă butoanele de comenzi. De exemplu, <code>intake.forward()</code> și <code>intake.reverse()</code> pot folosi helper-ele mecanismului pe aceeași instanță. O comandă Ivy construită manual pentru același mecanism trebuie să declare explicit același obiect dacă vrei să participe la arbitraj.</p>
<p>Pentru verificare, înlocuiește temporar acțiunile cu marcaje care nu comandă hardware. Pornește <code>forward</code> și cere <code>reverse</code> de prioritate egală cu <code>OVERRIDE</code>. Te aștepți la terminarea lui <code>forward</code> și pornirea lui <code>reverse</code>. Dacă ambele rămân active, verifică instanțele și cheile declarate, apoi caută eventualele scrieri directe din afara schedulerului. Schedulerul nu arbitrează un apel care ocolește comenzile programate.</p>
<p><strong>Exersează.</strong> Dacă schimbi prioritatea lui <code>reverse</code>, dar cele două comenzi continuă să ruleze, ce referință trebuie urmărită de la configurarea robotului până la legăturile cu gamepadul?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ivy-mechanism-requirement-identity">Compară o instanță partajată cu două chei distincte</a> · <a href="https://ftcprogrammingatlas.com/node/999537">Revino la politicile Ivy</a> · <a href="https://nextftc.dev/commands/#building-commands-from-a-mechanism">NextFTC · Building commands from a mechanism</a></p>
<h2>Surse pentru verificările practice</h2>$atlas_text$, $atlas_text$<h3>Un singur Mechanism pentru același intake</h3>
<p>În NextFTC v2, helper-ele <code>Mechanism.instant</code> și <code>Mechanism.infinite</code> adaugă mecanismul curent drept requirement. Dacă programezi <code>forward()</code> pe o instanță și <code>reverse()</code> pe alta, schedulerul primește cele două obiecte. Când obiectele sunt chei distincte, simplul fapt că au același nume de motor în configurație nu le pune în conflict.</p>
<p>Construiește o singură instanță a mecanismului pentru acel canal, în locul unde configurezi robotul. Înregistrează instanța conform lifecycle-ului NextFTC. Dă apoi aceeași referință codului care leagă butoanele de comenzi. De exemplu, <code>intake.forward()</code> și <code>intake.reverse()</code> pot folosi helper-ele mecanismului pe aceeași instanță. O comandă Ivy construită manual pentru același mecanism trebuie să declare explicit același obiect dacă vrei să participe la arbitraj.</p>
<p>Pentru verificare, înlocuiește temporar acțiunile cu marcaje care nu comandă hardware. Pornește <code>forward</code> și cere <code>reverse</code> de prioritate egală cu <code>OVERRIDE</code>. Te aștepți la terminarea lui <code>forward</code> și pornirea lui <code>reverse</code>. Dacă ambele rămân active, verifică instanțele și cheile declarate, apoi caută eventualele scrieri directe din afara schedulerului. Schedulerul nu arbitrează un apel care ocolește comenzile programate.</p>
<p><strong>Exersează.</strong> Dacă schimbi prioritatea lui <code>reverse</code>, dar cele două comenzi continuă să ruleze, ce referință trebuie urmărită de la configurarea robotului până la legăturile cu gamepadul?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=ivy-mechanism-requirement-identity&amp;team=1">Compară o instanță partajată cu două chei distincte</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-83">Revino la politicile Ivy</a> · <a href="https://nextftc.dev/commands/#building-commands-from-a-mechanism">NextFTC · Building commands from a mechanism</a></p>
<h2>Surse pentru verificările practice</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_mechanism_requirement_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_mechanism_requirement_patches where public_id=item.public_id order by ordinal loop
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

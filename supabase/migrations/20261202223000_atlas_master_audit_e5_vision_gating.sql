-- Vision audit: Mahalanobis acceptance ellipse and decision logging.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_vision_gating_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_vision_gating_patches values
  (999556, 102, $atlas_text$020c053c5ddebeae5fa85098fdf0f671$atlas_text$, $atlas_text$45d2b82bcc1f92a27b2d02fb3307955a$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Citește distanța Mahalanobis direct pe o elipsă</h3>
<p>Într-un grafic XY, o observație trece dacă vectorul inovației cade în regiunea în care modelul se așteaptă să apară erorile. Când incertitudinea are aceeași mărime pe ambele axe și corelația este zero, regiunea este un cerc. Cu o corelație pozitivă, elipsa se alungește în direcția în care X și Y cresc împreună. Mișcarea în direcția opusă devine mai greu de explicat prin model.</p>
<p>Alege pragul XY de 95%: \(d^2\le-2\ln(0{,}05)\approx5{,}991\). Ia aceeași abatere de 12 cm pe fiecare axă, cu abateri standard anticipate de 10 cm. Cu o corelație de +0,8, punctul (12, 12) cm are \(d^2=1{,}6\) și trece. Punctul (12, −12) cm are \(d^2=14{,}4\) și este respins. Cele două puncte sunt la aceeași distanță de origine. În simulator, schimbă semnul corelației ca să vezi elipsa întorcându-se și deciziile inversându-se.</p>
<p>Verifică pragul pe un set păstrat separat de reglarea filtrului. Pentru fiecare observație notează dimensiunea vectorului, inovația, scorul și o etichetă stabilită independent, de exemplu dintr-o poziție măsurată cu ruleta sau dintr-un replay cu salturi false injectate. Un prag de 95% descrie acoperirea anticipată a modelului gaussian calibrat. Procentul de respingeri pe robot depinde de cât de bine sunt modelate zgomotul, corelațiile și timpul camerei.</p>
<p><strong>Exersează.</strong> Dacă dublezi abaterea standard pe ambele axe și păstrezi inovația și corelația, cu cât se schimbă scorul? De ce un scor mai mic poate însoți o predicție mai puțin precisă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=vision-gating">Deschide laboratorul cu elipsa de acceptare</a> · <a href="https://ftcprogrammingatlas.com/node/999502">Vezi ordinea verificărilor pentru un cadru Limelight</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Citește distanța Mahalanobis direct pe o elipsă</h3>
<p>Într-un grafic XY, o observație trece dacă vectorul inovației cade în regiunea în care modelul se așteaptă să apară erorile. Când incertitudinea are aceeași mărime pe ambele axe și corelația este zero, regiunea este un cerc. Cu o corelație pozitivă, elipsa se alungește în direcția în care X și Y cresc împreună. Mișcarea în direcția opusă devine mai greu de explicat prin model.</p>
<p>Alege pragul XY de 95%: \(d^2\le-2\ln(0{,}05)\approx5{,}991\). Ia aceeași abatere de 12 cm pe fiecare axă, cu abateri standard anticipate de 10 cm. Cu o corelație de +0,8, punctul (12, 12) cm are \(d^2=1{,}6\) și trece. Punctul (12, −12) cm are \(d^2=14{,}4\) și este respins. Cele două puncte sunt la aceeași distanță de origine. În simulator, schimbă semnul corelației ca să vezi elipsa întorcându-se și deciziile inversându-se.</p>
<p>Verifică pragul pe un set păstrat separat de reglarea filtrului. Pentru fiecare observație notează dimensiunea vectorului, inovația, scorul și o etichetă stabilită independent, de exemplu dintr-o poziție măsurată cu ruleta sau dintr-un replay cu salturi false injectate. Un prag de 95% descrie acoperirea anticipată a modelului gaussian calibrat. Procentul de respingeri pe robot depinde de cât de bine sunt modelate zgomotul, corelațiile și timpul camerei.</p>
<p><strong>Exersează.</strong> Dacă dublezi abaterea standard pe ambele axe și păstrezi inovația și corelația, cu cât se schimbă scorul? De ce un scor mai mic poate însoți o predicție mai puțin precisă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=vision-gating&amp;team=1">Deschide laboratorul cu elipsa de acceptare</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-47">Vezi ordinea verificărilor pentru un cadru Limelight</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999502, 47, $atlas_text$f7323dcd27193fc04cebbb8042a0a976$atlas_text$, $atlas_text$18db17bec6c3dacd9630c4b9b5846f66$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Păstrează în log motivul care a oprit corecția</h3>
<p>Separă rezultatul primit de decizia estimatorului. Un rezultat poate veni de la camera corectă și poate avea toate câmpurile completate, iar estimatorul să-l respingă deoarece poziția nu poate fi comparată la timpul capturii. Alt cadru poate fi recent și plauzibil geometric, dar incompatibil cu inovația anticipată.</p>
<table><thead><tr><th>Probă</th><th>Ce observi</th><th>Decizie în replay</th></tr></thead><tbody>
<tr><td>A</td><td>Cadru deja aplicat, cu recepție recentă.</td><td>Duplicat. Oprești înaintea scorului de inovație.</td></tr>
<tr><td>B</td><td>Cadru unic, capturat în afara istoricului estimatorului.</td><td>Prea vechi pentru comparația la captură.</td></tr>
<tr><td>C</td><td>Cadru unic, în istoric, unități și reper corecte. Scor 8,0 la pragul XY 5,991.</td><td>Inovație respinsă la pragul ales.</td></tr>
<tr><td>D</td><td>Cadru unic și plauzibil, scor 1,6 în aceleași condiții.</td><td>Corecție la captură, o singură dată.</td></tr>
</tbody></table>
<p>În fiecare rând loghează identificatorul observației, vârsta estimată de la captură, sursa, pasul care a oprit fluxul și scorul doar dacă a fost calculat. Dacă majoritatea cadrelor se opresc din cauza timpului, analiza pragului statistic poate aștepta până când comparația temporală este corectă. Un motiv de respingere este un indiciu despre ce să verifici în log.</p>
<p><strong>Exersează.</strong> Dacă robotul folosește doar observația XY într-un pas și XY plus heading în altul, ce câmp din log trebuie să însoțească scorul ca să interpretezi pragul corect?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999556">Vezi cum se calculează scorul Mahalanobis</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=vision-gating">Testează pragul XY în simulator</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Păstrează în log motivul care a oprit corecția</h3>
<p>Separă rezultatul primit de decizia estimatorului. Un rezultat poate veni de la camera corectă și poate avea toate câmpurile completate, iar estimatorul să-l respingă deoarece poziția nu poate fi comparată la timpul capturii. Alt cadru poate fi recent și plauzibil geometric, dar incompatibil cu inovația anticipată.</p>
<table><thead><tr><th>Probă</th><th>Ce observi</th><th>Decizie în replay</th></tr></thead><tbody>
<tr><td>A</td><td>Cadru deja aplicat, cu recepție recentă.</td><td>Duplicat. Oprești înaintea scorului de inovație.</td></tr>
<tr><td>B</td><td>Cadru unic, capturat în afara istoricului estimatorului.</td><td>Prea vechi pentru comparația la captură.</td></tr>
<tr><td>C</td><td>Cadru unic, în istoric, unități și reper corecte. Scor 8,0 la pragul XY 5,991.</td><td>Inovație respinsă la pragul ales.</td></tr>
<tr><td>D</td><td>Cadru unic și plauzibil, scor 1,6 în aceleași condiții.</td><td>Corecție la captură, o singură dată.</td></tr>
</tbody></table>
<p>În fiecare rând loghează identificatorul observației, vârsta estimată de la captură, sursa, pasul care a oprit fluxul și scorul doar dacă a fost calculat. Dacă majoritatea cadrelor se opresc din cauza timpului, analiza pragului statistic poate aștepta până când comparația temporală este corectă. Un motiv de respingere este un indiciu despre ce să verifici în log.</p>
<p><strong>Exersează.</strong> Dacă robotul folosește doar observația XY într-un pas și XY plus heading în altul, ce câmp din log trebuie să însoțească scorul ca să interpretezi pragul corect?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-102">Vezi cum se calculează scorul Mahalanobis</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=vision-gating&amp;team=1">Testează pragul XY în simulator</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_vision_gating_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_vision_gating_patches where public_id=item.public_id order by ordinal loop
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

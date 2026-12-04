-- Atlas audit: servo arrival and fresh analog feedback.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_servo_arrival_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_servo_arrival_patches values
(999474, 18, $atlas_text$5718e9b00f19c30de20f1778db9003b6$atlas_text$, $atlas_text$a3e0f67454e4813f4e1daea5765e3849$atlas_text$, 1, $atlas_text$<h2>19. Evită hard stops</h2>$atlas_text$, $atlas_text$<h3>Când poate continua secvența după comanda servo-ului?</h3>
<p>Imaginează-ți o clapetă care trebuie să se deschidă complet înainte să pornească un transportor. La START, codul comandă poziția deschisă. <code>getPosition()</code> poate raporta imediat valoarea logică trimisă: API-ul servo raportează ultima comandă, iar axul încă se mișcă. Pentru decizie contează ce spațiu a eliberat clapeta și dacă poți verifica acest lucru.</p>
<p>Într-un exemplu sintetic, brațul pleacă de la 30° spre 90°. Dacă are o viteză constantă ipotetică \(\omega=180^\circ/\mathrm{s}\), durata de parcurs este:</p>
\[
t_{\mathrm{deplasare}}=\frac{|90^\circ-30^\circ|}{180^\circ/\mathrm{s}}=\frac13\,\mathrm{s}\approx333\,\mathrm{ms}.
\]
<p>Formula este o estimare de mișcare în condițiile modelului. Dacă sub sarcină viteza ajunge la \(120^\circ/\mathrm{s}\), cursa durează 500 ms. Un timer de 400 ms merge în primul caz și permite pasul înainte de sosire în al doilea. Dacă mecanismul se oprește la 75°, timerul expiră oricum. Poți măsura marja unui timer pe rulări repetate cu sarcini reprezentative. Dacă secvența trebuie să confirme poziția, folosește un feedback potrivit, cum ar fi un senzor de capăt sau o poziție analogică validată.</p>
<table><thead><tr><th>Stare</th><th>Ce o confirmă</th><th>Ce face secvența</th></tr></thead><tbody>
<tr><td>Comandă trimisă</td><td>Ținta a fost dată prin <code>setPosition()</code>.</td><td>Notează momentul și așteaptă prin iterații scurte.</td></tr>
<tr><td>Poziție confirmată</td><td>Feedbackul valid a îndeplinit condiția de sosire.</td><td>Permite pasul dependent de clapetă.</td></tr>
<tr><td>Termen depășit</td><td>Confirmarea lipsește la limita de timp.</td><td>Anulează pasul dependent și raportează observația. Cauza cere diagnostic separat.</td></tr>
</tbody></table>
<p>Într-un OpMode, poți emite comanda o singură dată la intrarea în stare, apoi actualizezi confirmarea și timeout-ul în <code>loop()</code>. Ține separați parametrii pentru toleranța de poziție, intervalul de confirmare și termenul maxim al acțiunii. Decide prioritatea la egalitate și verifică STOP înainte de a porni pasul următor.</p>
<p><strong>Exersează.</strong> Dacă brațul pornește de la 45° și se mișcă la \(150^\circ/\mathrm{s}\), cât durează să atingă 90° în model? Ce informație ai pierde dacă în log salvezi doar rezultatul lui <code>getPosition()</code>?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=servo-arrival-feedback">Compară timerul și confirmarea în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999511">Construiește condiția de confirmare din feedback analogic</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/Servo.html">FTC RobotCore 12.0.0 · Servo</a></p>
<h2>19. Evită hard stops</h2>$atlas_text$, $atlas_text$<h3>Când poate continua secvența după comanda servo-ului?</h3>
<p>Imaginează-ți o clapetă care trebuie să se deschidă complet înainte să pornească un transportor. La START, codul comandă poziția deschisă. <code>getPosition()</code> poate raporta imediat valoarea logică trimisă: API-ul servo raportează ultima comandă, iar axul încă se mișcă. Pentru decizie contează ce spațiu a eliberat clapeta și dacă poți verifica acest lucru.</p>
<p>Într-un exemplu sintetic, brațul pleacă de la 30° spre 90°. Dacă are o viteză constantă ipotetică \(\omega=180^\circ/\mathrm{s}\), durata de parcurs este:</p>
\[
t_{\mathrm{deplasare}}=\frac{|90^\circ-30^\circ|}{180^\circ/\mathrm{s}}=\frac13\,\mathrm{s}\approx333\,\mathrm{ms}.
\]
<p>Formula este o estimare de mișcare în condițiile modelului. Dacă sub sarcină viteza ajunge la \(120^\circ/\mathrm{s}\), cursa durează 500 ms. Un timer de 400 ms merge în primul caz și permite pasul înainte de sosire în al doilea. Dacă mecanismul se oprește la 75°, timerul expiră oricum. Poți măsura marja unui timer pe rulări repetate cu sarcini reprezentative. Dacă secvența trebuie să confirme poziția, folosește un feedback potrivit, cum ar fi un senzor de capăt sau o poziție analogică validată.</p>
<table><thead><tr><th>Stare</th><th>Ce o confirmă</th><th>Ce face secvența</th></tr></thead><tbody>
<tr><td>Comandă trimisă</td><td>Ținta a fost dată prin <code>setPosition()</code>.</td><td>Notează momentul și așteaptă prin iterații scurte.</td></tr>
<tr><td>Poziție confirmată</td><td>Feedbackul valid a îndeplinit condiția de sosire.</td><td>Permite pasul dependent de clapetă.</td></tr>
<tr><td>Termen depășit</td><td>Confirmarea lipsește la limita de timp.</td><td>Anulează pasul dependent și raportează observația. Cauza cere diagnostic separat.</td></tr>
</tbody></table>
<p>Într-un OpMode, poți emite comanda o singură dată la intrarea în stare, apoi actualizezi confirmarea și timeout-ul în <code>loop()</code>. Ține separați parametrii pentru toleranța de poziție, intervalul de confirmare și termenul maxim al acțiunii. Decide prioritatea la egalitate și verifică STOP înainte de a porni pasul următor.</p>
<p><strong>Exersează.</strong> Dacă brațul pornește de la 45° și se mișcă la \(150^\circ/\mathrm{s}\), cât durează să atingă 90° în model? Ce informație ai pierde dacă în log salvezi doar rezultatul lui <code>getPosition()</code>?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=servo-arrival-feedback&amp;team=1">Compară timerul și confirmarea în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-57">Construiește condiția de confirmare din feedback analogic</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/Servo.html">FTC RobotCore 12.0.0 · Servo</a></p>
<h2>19. Evită hard stops</h2>$atlas_text$),
(999511, 57, $atlas_text$aea9391e1d5b28545af729f40a47796f$atlas_text$, $atlas_text$8ccb01ca3422a7e34d7841cb4bbf9ef0$atlas_text$, 1, $atlas_text$<h2>Referințe pentru contractele verificate</h2>$atlas_text$, $atlas_text$<h3>Confirmarea poziției din probe de feedback proaspete</h3>
<p>MAX MK2 are o ieșire analogică separată. Pe mecanism, stabilește din calibrare ce tensiune corespunde poziției urmărite și ce bandă poți accepta. Verifică semnul și monotonia în zona folosită. Dacă traseul trece printr-un salt al semnalului sau atinge o porțiune neliniară, folosește o calibrare potrivită domeniului înainte de a lua o decizie din unghi. Exemplul de mai jos presupune că această calibrare există și produce grade.</p>
<p>Fie \(\theta_k\) unghiul din proba nouă și \(\theta_{\mathrm{ref}}\) unghiul dorit. Pentru mișcare pe un segment calibrat, distanța față de țintă este \(e_k=|\theta_k-\theta_{\mathrm{ref}}|\). În exemplul sintetic, cerem \(e_k\le 2^\circ\) pe o fereastră observată de 100 ms. Prima probă în bandă fixează începutul ferestrei. O probă în afara benzii sau o întrerupere a datelor resetează fereastra. Autorizezi pasul la prima probă nouă care încheie fereastra.</p>
<table><thead><tr><th>Caz sintetic</th><th>Prima probă în bandă</th><th>Ce se întâmplă cu fereastra</th><th>Confirmare</th></tr></thead><tbody>
<tr><td>Probe noi din 20 în 20 ms.</td><td>340 ms</td><td>100 ms fără întreruperi observate.</td><td>440 ms</td></tr>
<tr><td>Lipsesc probele între 360 și 460 ms.</td><td>340 ms</td><td>La 380 ms ultima probă are deja 40 ms. Fereastra se reia la 460 ms.</td><td>560 ms</td></tr>
<tr><td>Unghiul rămâne la 75°.</td><td>Nu intră în bandă.</td><td>Fereastra nu începe.</td><td>Respins la termenul acțiunii.</td></tr>
</tbody></table>
<p>Citește tensiunea o dată pentru fiecare probă pe care o procesezi și folosește aceeași valoare în telemetrie și în decizie. Păstrează separat timpul asociat probei și timpul iterației, acolo unde sursa de date permite să le distingi. Dacă recitești o captură din cache, numără tot proba inițială. Un șir de valori egale poate proveni și de la probe noi ale unui mecanism staționar, deci valoarea tensiunii singură nu îți spune dacă proba e nouă. Loghează volții bruți, unghiul estimat, vârsta cunoscută a probei și motivul pentru care ai confirmat sau ai resetat fereastra.</p>
<p>Fereastra verifică pozițiile eșantionate. Dacă aplicația cere să confirmi și că mecanismul aproape s-a oprit, adaugă un criteriu de viteză estimată din probe noi și validează-l pe banc. Nu folosi un opritor mecanic ca să simulezi defectul; poți injecta în testul software o poziție plauzibilă care rămâne sub țintă.</p>
<p><strong>Exersează.</strong> Dacă prima probă în bandă apare la 340 ms, la 400 ms vezi 87°, iar de la 420 ms probele rămân în bandă, când se poate confirma sosirea?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=servo-arrival-feedback">Întrerupe feedbackul în simulator</a> · <a href="https://ftcprogrammingatlas.com/node/999474">Vezi cum se leagă confirmarea de secvența servo-ului</a> · <a href="https://docs.axon-robotics.com/servos/analog-output">Axon · Ieșirea analogică</a></p>
<h2>Referințe pentru contractele verificate</h2>$atlas_text$, $atlas_text$<h3>Confirmarea poziției din probe de feedback proaspete</h3>
<p>MAX MK2 are o ieșire analogică separată. Pe mecanism, stabilește din calibrare ce tensiune corespunde poziției urmărite și ce bandă poți accepta. Verifică semnul și monotonia în zona folosită. Dacă traseul trece printr-un salt al semnalului sau atinge o porțiune neliniară, folosește o calibrare potrivită domeniului înainte de a lua o decizie din unghi. Exemplul de mai jos presupune că această calibrare există și produce grade.</p>
<p>Fie \(\theta_k\) unghiul din proba nouă și \(\theta_{\mathrm{ref}}\) unghiul dorit. Pentru mișcare pe un segment calibrat, distanța față de țintă este \(e_k=|\theta_k-\theta_{\mathrm{ref}}|\). În exemplul sintetic, cerem \(e_k\le 2^\circ\) pe o fereastră observată de 100 ms. Prima probă în bandă fixează începutul ferestrei. O probă în afara benzii sau o întrerupere a datelor resetează fereastra. Autorizezi pasul la prima probă nouă care încheie fereastra.</p>
<table><thead><tr><th>Caz sintetic</th><th>Prima probă în bandă</th><th>Ce se întâmplă cu fereastra</th><th>Confirmare</th></tr></thead><tbody>
<tr><td>Probe noi din 20 în 20 ms.</td><td>340 ms</td><td>100 ms fără întreruperi observate.</td><td>440 ms</td></tr>
<tr><td>Lipsesc probele între 360 și 460 ms.</td><td>340 ms</td><td>La 380 ms ultima probă are deja 40 ms. Fereastra se reia la 460 ms.</td><td>560 ms</td></tr>
<tr><td>Unghiul rămâne la 75°.</td><td>Nu intră în bandă.</td><td>Fereastra nu începe.</td><td>Respins la termenul acțiunii.</td></tr>
</tbody></table>
<p>Citește tensiunea o dată pentru fiecare probă pe care o procesezi și folosește aceeași valoare în telemetrie și în decizie. Păstrează separat timpul asociat probei și timpul iterației, acolo unde sursa de date permite să le distingi. Dacă recitești o captură din cache, numără tot proba inițială. Un șir de valori egale poate proveni și de la probe noi ale unui mecanism staționar, deci valoarea tensiunii singură nu îți spune dacă proba e nouă. Loghează volții bruți, unghiul estimat, vârsta cunoscută a probei și motivul pentru care ai confirmat sau ai resetat fereastra.</p>
<p>Fereastra verifică pozițiile eșantionate. Dacă aplicația cere să confirmi și că mecanismul aproape s-a oprit, adaugă un criteriu de viteză estimată din probe noi și validează-l pe banc. Nu folosi un opritor mecanic ca să simulezi defectul; poți injecta în testul software o poziție plauzibilă care rămâne sub țintă.</p>
<p><strong>Exersează.</strong> Dacă prima probă în bandă apare la 340 ms, la 400 ms vezi 87°, iar de la 420 ms probele rămân în bandă, când se poate confirma sosirea?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=servo-arrival-feedback&amp;team=1">Întrerupe feedbackul în simulator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-18">Vezi cum se leagă confirmarea de secvența servo-ului</a> · <a href="https://docs.axon-robotics.com/servos/analog-output">Axon · Ieșirea analogică</a></p>
<h2>Referințe pentru contractele verificate</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_servo_arrival_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_servo_arrival_patches where public_id=item.public_id order by ordinal loop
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

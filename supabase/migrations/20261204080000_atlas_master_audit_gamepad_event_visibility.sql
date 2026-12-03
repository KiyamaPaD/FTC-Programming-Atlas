-- Atlas audit: button sampling and telemetry visibility.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_gamepad_visibility_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_gamepad_visibility_patches values
(999475, 19, $atlas_text$75a7b448d83cf80051c3f3024eb3207f$atlas_text$, $atlas_text$0a1daa7776ec41cc67170fd96add795d$atlas_text$, 1, $atlas_text$<h2>8. Toggle logic</h2>$atlas_text$, $atlas_text$<h3>O apăsare scurtă poate cădea între două citiri</h3>
<p>În exemplul de mai sus, programul ia câte o probă a lui A. E ca și cum ai fotografia butonul din când în când. Dacă într-o fotografie este eliberat și în următoarea este apăsat, programul poate observa o apăsare nouă. Dacă apăsarea începe și se termină între fotografii, perechea de probe arată la fel ca atunci când nimeni nu apasă.</p>
<p>Scriem \(b_k\) pentru starea butonului în iterația \(k\), cu 0 pentru eliberat și 1 pentru apăsat. \(e_k\) este 1 când programul a detectat un front de apăsare. \(C_k\) este numărul de fronturi observate de la START.</p>
\[
e_k=(1-b_{k-1})b_k,\qquad C_k=C_{k-1}+e_k .
\]
<p>În Java, <code>currentA &amp;&amp; !previousA</code> aplică prima relație, iar <code>pressCount++</code> se execută numai când condiția este adevărată. După decizie, salvezi <code>currentA</code> în <code>previousA</code>. Citește butonul o singură dată pe iterație în exemplul manual. Astfel, detecția, contorul și consumatorii folosesc aceeași probă. Dacă inițializezi <code>previousA</code> din starea butonului la START, o apăsare deja activă nu este numărată drept una nouă.</p>
<table><thead><tr><th>Stare disponibilă ca apăsată</th><th>Probe ale buclei</th><th>Rezultat</th></tr></thead><tbody>
<tr><td>De la 65 ms până înainte de 90 ms</td><td>60: eliberat, 80: apăsat, 100: eliberat</td><td>Un front la 80 ms</td></tr>
<tr><td>De la 65 ms până înainte de 70 ms</td><td>60: eliberat, 80: eliberat, 100: eliberat</td><td>Niciun front</td></tr>
<tr><td>De la 80 ms până înainte de 85 ms</td><td>60: eliberat, 80: apăsat, 100: eliberat</td><td>Un front la 80 ms</td></tr>
</tbody></table>
<p>Ultimele două apăsări au aceeași durată. Rezultatul diferă fiindcă se schimbă poziția lor față de ceasul buclei. Și eliberarea dintre două apăsări trebuie văzută de detectorul manual. Dacă A apare apăsat la ambele probe și este eliberat doar între ele, detectorul vede o apăsare continuă. Simulatorul începe de la starea disponibilă în SDK. Pe robot intervin și actualizarea gamepadului, comunicația cu Driver Station și variația perioadei buclei.</p>
<p><strong>Exersează.</strong> Dacă citești la 20, 40 și 60 ms, unde ai putea plasa o apăsare de 10 ms ca să fie detectată? Unde ai plasa-o ca să fie ratată? Ce variație a contorului aștepți dacă A era deja apăsat la START și îl eliberezi fără să-l mai apeși?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=gamepad-event-visibility">Mută apăsarea pe axa timpului</a> · <a href="https://ftcprogrammingatlas.com/node/999476">Verifică dacă frontul a fost observat, chiar când dispare din afișaj</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/11.0.0/com/qualcomm/robotcore/hardware/Gamepad.html">FTC RobotCore 11.0.0 · Gamepad</a></p>
<h2>8. Toggle logic</h2>$atlas_text$, $atlas_text$<h3>O apăsare scurtă poate cădea între două citiri</h3>
<p>În exemplul de mai sus, programul ia câte o probă a lui A. E ca și cum ai fotografia butonul din când în când. Dacă într-o fotografie este eliberat și în următoarea este apăsat, programul poate observa o apăsare nouă. Dacă apăsarea începe și se termină între fotografii, perechea de probe arată la fel ca atunci când nimeni nu apasă.</p>
<p>Scriem \(b_k\) pentru starea butonului în iterația \(k\), cu 0 pentru eliberat și 1 pentru apăsat. \(e_k\) este 1 când programul a detectat un front de apăsare. \(C_k\) este numărul de fronturi observate de la START.</p>
\[
e_k=(1-b_{k-1})b_k,\qquad C_k=C_{k-1}+e_k .
\]
<p>În Java, <code>currentA &amp;&amp; !previousA</code> aplică prima relație, iar <code>pressCount++</code> se execută numai când condiția este adevărată. După decizie, salvezi <code>currentA</code> în <code>previousA</code>. Citește butonul o singură dată pe iterație în exemplul manual. Astfel, detecția, contorul și consumatorii folosesc aceeași probă. Dacă inițializezi <code>previousA</code> din starea butonului la START, o apăsare deja activă nu este numărată drept una nouă.</p>
<table><thead><tr><th>Stare disponibilă ca apăsată</th><th>Probe ale buclei</th><th>Rezultat</th></tr></thead><tbody>
<tr><td>De la 65 ms până înainte de 90 ms</td><td>60: eliberat, 80: apăsat, 100: eliberat</td><td>Un front la 80 ms</td></tr>
<tr><td>De la 65 ms până înainte de 70 ms</td><td>60: eliberat, 80: eliberat, 100: eliberat</td><td>Niciun front</td></tr>
<tr><td>De la 80 ms până înainte de 85 ms</td><td>60: eliberat, 80: apăsat, 100: eliberat</td><td>Un front la 80 ms</td></tr>
</tbody></table>
<p>Ultimele două apăsări au aceeași durată. Rezultatul diferă fiindcă se schimbă poziția lor față de ceasul buclei. Și eliberarea dintre două apăsări trebuie văzută de detectorul manual. Dacă A apare apăsat la ambele probe și este eliberat doar între ele, detectorul vede o apăsare continuă. Simulatorul începe de la starea disponibilă în SDK. Pe robot intervin și actualizarea gamepadului, comunicația cu Driver Station și variația perioadei buclei.</p>
<p><strong>Exersează.</strong> Dacă citești la 20, 40 și 60 ms, unde ai putea plasa o apăsare de 10 ms ca să fie detectată? Unde ai plasa-o ca să fie ratată? Ce variație a contorului aștepți dacă A era deja apăsat la START și îl eliberezi fără să-l mai apeși?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=gamepad-event-visibility&amp;team=1">Mută apăsarea pe axa timpului</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-20">Verifică dacă frontul a fost observat, chiar când dispare din afișaj</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/11.0.0/com/qualcomm/robotcore/hardware/Gamepad.html">FTC RobotCore 11.0.0 · Gamepad</a></p>
<h2>8. Toggle logic</h2>$atlas_text$),
(999475, 19, $atlas_text$75a7b448d83cf80051c3f3024eb3207f$atlas_text$, $atlas_text$0a1daa7776ec41cc67170fd96add795d$atlas_text$, 2, $atlas_text$<p>Cu rising edge putem construi un toggle robust: fiecare apăsare schimbă starea o singură dată.</p>$atlas_text$, $atlas_text$<p>Un toggle schimbă starea o dată pentru fiecare front de apăsare detectat.</p>$atlas_text$, $atlas_text$<p>Un toggle schimbă starea o dată pentru fiecare front de apăsare detectat.</p>$atlas_text$),
(999476, 20, $atlas_text$db21eceeef01a7e5039e46bcc20f331e$atlas_text$, $atlas_text$9694c6f28b2ef82e20b8b8df039a55b7$atlas_text$, 1, $atlas_text$<h2>8. Ce merită pus în telemetry?</h2>$atlas_text$, $atlas_text$<h3>Cum afli dacă un eveniment scurt s-a produs?</h3>
<p>Într-un test fără actuatori, butonul este vizibil ca apăsat în SDK între 65 și 90 ms. OpMode-ul îl citește la 80 ms și detectează un front. Imaginează-ți că vezi telemetria doar la 0, 100 și 200 ms. Câmpul „A apăsat acum” este fals în toate cadrele. Programul a procesat totuși evenimentul. Un contor incrementat chiar la detecție arată 0 la primul cadru și 1 la al doilea.</p>
<table><thead><tr><th>Timp (ms)</th><th>Ce vede bucla</th><th>Contor intern</th><th>Ce apare în afișajul simulat</th></tr></thead><tbody>
<tr><td>60</td><td>Eliberat</td><td>0</td><td>Fără cadru nou</td></tr>
<tr><td>80</td><td>Apăsat și front detectat</td><td>1</td><td>Fără cadru nou</td></tr>
<tr><td>100</td><td>Eliberat</td><td>1</td><td>A eliberat, contor 1, ultimul front la 80 ms</td></tr>
</tbody></table>
<p>În exemplul <code>ButtonEdge</code>, actualizează contorul în ramura care detectează frontul. Dacă ai nevoie și de cronologie, reține acolo timpul de la START, în milisecunde. Marchează ultima apăsare drept „încă nicio apăsare” până la primul front. Afișează starea curentă și contorul cu <code>telemetry.addData()</code>. Numărul de fronturi se actualizează în bucla de control, indiferent când se transmite următorul cadru. Într-un <code>LinearOpMode</code> folosești <code>telemetry.update()</code> conform exemplului de mai sus. <code>setMsTransmissionInterval()</code> stabilește un minim între transmisiile de telemetrie. Cadrele la momente fixe din tabel sunt o convenție a simulatorului.</p>
<p>După ce ai confirmat frontul, poți verifica și reacția mecanismului. De exemplu, adaugă un al doilea contor când subsistemul acceptă comanda de schimbare a stării. Dacă numărul de fronturi crește și numărul de decizii acceptate rămâne fix, verifică regulile care resping comanda, cum ar fi starea de dezarmare. Dacă valoarea crește cu trei între două cadre, dovedește trei detecții, dar timpul ultimei detecții nu îți spune când s-au produs celelalte două. Pentru ordinea exactă a evenimentelor, scrie pentru fiecare front câte o intrare datată în log, în timpul probei.</p>
<p><strong>Exersează.</strong> Două cadre arată „eliberat”, iar contorul trece de la 4 la 6. Ce poți afirma despre detecții și ce rămâne necunoscut? Dacă al doilea contor rămâne la 4, unde cauți mai întâi în cod?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=gamepad-event-visibility">Compară afișajul cu fronturile observate de buclă</a> · <a href="https://ftcprogrammingatlas.com/node/999475">Vezi când detecția poate rata complet o apăsare</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/advanced.pdf#page=69">FIRST · Intervalul de transmisie pentru telemetrie</a></p>
<h2>8. Ce merită pus în telemetry?</h2>$atlas_text$, $atlas_text$<h3>Cum afli dacă un eveniment scurt s-a produs?</h3>
<p>Într-un test fără actuatori, butonul este vizibil ca apăsat în SDK între 65 și 90 ms. OpMode-ul îl citește la 80 ms și detectează un front. Imaginează-ți că vezi telemetria doar la 0, 100 și 200 ms. Câmpul „A apăsat acum” este fals în toate cadrele. Programul a procesat totuși evenimentul. Un contor incrementat chiar la detecție arată 0 la primul cadru și 1 la al doilea.</p>
<table><thead><tr><th>Timp (ms)</th><th>Ce vede bucla</th><th>Contor intern</th><th>Ce apare în afișajul simulat</th></tr></thead><tbody>
<tr><td>60</td><td>Eliberat</td><td>0</td><td>Fără cadru nou</td></tr>
<tr><td>80</td><td>Apăsat și front detectat</td><td>1</td><td>Fără cadru nou</td></tr>
<tr><td>100</td><td>Eliberat</td><td>1</td><td>A eliberat, contor 1, ultimul front la 80 ms</td></tr>
</tbody></table>
<p>În exemplul <code>ButtonEdge</code>, actualizează contorul în ramura care detectează frontul. Dacă ai nevoie și de cronologie, reține acolo timpul de la START, în milisecunde. Marchează ultima apăsare drept „încă nicio apăsare” până la primul front. Afișează starea curentă și contorul cu <code>telemetry.addData()</code>. Numărul de fronturi se actualizează în bucla de control, indiferent când se transmite următorul cadru. Într-un <code>LinearOpMode</code> folosești <code>telemetry.update()</code> conform exemplului de mai sus. <code>setMsTransmissionInterval()</code> stabilește un minim între transmisiile de telemetrie. Cadrele la momente fixe din tabel sunt o convenție a simulatorului.</p>
<p>După ce ai confirmat frontul, poți verifica și reacția mecanismului. De exemplu, adaugă un al doilea contor când subsistemul acceptă comanda de schimbare a stării. Dacă numărul de fronturi crește și numărul de decizii acceptate rămâne fix, verifică regulile care resping comanda, cum ar fi starea de dezarmare. Dacă valoarea crește cu trei între două cadre, dovedește trei detecții, dar timpul ultimei detecții nu îți spune când s-au produs celelalte două. Pentru ordinea exactă a evenimentelor, scrie pentru fiecare front câte o intrare datată în log, în timpul probei.</p>
<p><strong>Exersează.</strong> Două cadre arată „eliberat”, iar contorul trece de la 4 la 6. Ce poți afirma despre detecții și ce rămâne necunoscut? Dacă al doilea contor rămâne la 4, unde cauți mai întâi în cod?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=gamepad-event-visibility&amp;team=1">Compară afișajul cu fronturile observate de buclă</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-19">Vezi când detecția poate rata complet o apăsare</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/advanced.pdf#page=69">FIRST · Intervalul de transmisie pentru telemetrie</a></p>
<h2>8. Ce merită pus în telemetry?</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_gamepad_visibility_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_gamepad_visibility_patches where public_id=item.public_id order by ordinal loop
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

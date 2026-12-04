-- Atlas audit: preserve event order in incident logs and replay.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_replay_order_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_replay_order_patches values
(999530, 76, $atlas_text$6a109d327db7fc1dc9a72f6abf1138cd$atlas_text$, $atlas_text$c76018a5b2cb3f896152ceb2e1bbd6e6$atlas_text$, 1, $atlas_text$<h2>Excepție completă și pachetul minim de incident</h2>$atlas_text$, $atlas_text$<h3>Două evenimente cu același timp afișat pot avea o ordine precisă</h3>
<p>Într-o probă sintetică, la 62 ms ownerul procesează anularea unei acțiuni. La 65 ms ajunge un semnal <code>READY</code> pentru aceeași acțiune. Dacă logul de diagnostic afișează timpul în trepte de 20 ms, ambele rânduri poartă valoarea 60 ms. Un export sau o îmbinare care păstrează doar timpul afișat și schimbă ordinea rândurilor poate face semnalul să pară anterior anulării.</p>
<p>Pentru timpi relativi nenegativi, cuantizarea în jos la un pas \(q\) se scrie:</p>
\[
t_{\mathrm{afisat}}=q\left\lfloor\frac{t}{q}\right\rfloor.
\]
<p>Pasul de 20 ms este o alegere a exemplului, fără legătură cu precizia garantată de RobotLog. Păstrează în captura pentru replay un timestamp monoton relativ și un număr de secvență atribuit de owner când consumă evenimentul. Secvența spune care intrare a influențat prima decizia, inclusiv când două evenimente au același timestamp. Timpul rămâne necesar pentru timeout-uri și filtre. <code>System.nanoTime()</code> permite măsurarea duratelor în procesul respectiv. Pentru fișiere DS și RC, aliniază temporal cu evenimente-santinelă și păstrează incertitudinea alinierii.</p>
<table><thead><tr><th>Sesiune</th><th>Secvență</th><th>Timp monoton relativ</th><th>Timp afișat</th><th>Intrare</th><th>Rezultat observat</th></tr></thead><tbody>
<tr><td>R1</td><td>18</td><td>62 ms</td><td>60 ms</td><td>CANCEL</td><td>Acțiune anulată.</td></tr>
<tr><td>R1</td><td>19</td><td>65 ms</td><td>60 ms</td><td>READY</td><td>Ignorat după anulare.</td></tr>
</tbody></table>
<p>Numerotează intrările în punctul comun de procesare, nu în fiecare worker cu un contor independent dacă vrei să refaci ordinea deciziilor. Pentru evenimente de senzor, precizează dacă timpul este de captură sau de consum. Un log destinat operatorului poate afișa timpi rotunjiți și mesaje selective. Captura destinată replay-ului are nevoie de intrările relevante, identificatorul sesiunii, starea inițială și configurarea folosită. Dacă un buffer elimină rânduri, înregistrează numărul pierderilor sau marchează secvențele lipsă și tratează fereastra incompletă ca atare.</p>
<p><strong>Exersează.</strong> Dacă transpui timpul la 1 ms, când mai ai nevoie de secvență? Ce poți afirma despre ordinea evenimentelor dacă ai doar timpul afișat și rânduri îmbinate din două surse?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=replay-event-order">Schimbă pasul de afișare în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999569">Verifică tranzițiile din replay</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/using_log_files/using-log-files.html">FIRST · Folosirea logurilor</a></p>
<h2>Excepție completă și pachetul minim de incident</h2>$atlas_text$, $atlas_text$<h3>Două evenimente cu același timp afișat pot avea o ordine precisă</h3>
<p>Într-o probă sintetică, la 62 ms ownerul procesează anularea unei acțiuni. La 65 ms ajunge un semnal <code>READY</code> pentru aceeași acțiune. Dacă logul de diagnostic afișează timpul în trepte de 20 ms, ambele rânduri poartă valoarea 60 ms. Un export sau o îmbinare care păstrează doar timpul afișat și schimbă ordinea rândurilor poate face semnalul să pară anterior anulării.</p>
<p>Pentru timpi relativi nenegativi, cuantizarea în jos la un pas \(q\) se scrie:</p>
\[
t_{\mathrm{afisat}}=q\left\lfloor\frac{t}{q}\right\rfloor.
\]
<p>Pasul de 20 ms este o alegere a exemplului, fără legătură cu precizia garantată de RobotLog. Păstrează în captura pentru replay un timestamp monoton relativ și un număr de secvență atribuit de owner când consumă evenimentul. Secvența spune care intrare a influențat prima decizia, inclusiv când două evenimente au același timestamp. Timpul rămâne necesar pentru timeout-uri și filtre. <code>System.nanoTime()</code> permite măsurarea duratelor în procesul respectiv. Pentru fișiere DS și RC, aliniază temporal cu evenimente-santinelă și păstrează incertitudinea alinierii.</p>
<table><thead><tr><th>Sesiune</th><th>Secvență</th><th>Timp monoton relativ</th><th>Timp afișat</th><th>Intrare</th><th>Rezultat observat</th></tr></thead><tbody>
<tr><td>R1</td><td>18</td><td>62 ms</td><td>60 ms</td><td>CANCEL</td><td>Acțiune anulată.</td></tr>
<tr><td>R1</td><td>19</td><td>65 ms</td><td>60 ms</td><td>READY</td><td>Ignorat după anulare.</td></tr>
</tbody></table>
<p>Numerotează intrările în punctul comun de procesare, nu în fiecare worker cu un contor independent dacă vrei să refaci ordinea deciziilor. Pentru evenimente de senzor, precizează dacă timpul este de captură sau de consum. Un log destinat operatorului poate afișa timpi rotunjiți și mesaje selective. Captura destinată replay-ului are nevoie de intrările relevante, identificatorul sesiunii, starea inițială și configurarea folosită. Dacă un buffer elimină rânduri, înregistrează numărul pierderilor sau marchează secvențele lipsă și tratează fereastra incompletă ca atare.</p>
<p><strong>Exersează.</strong> Dacă transpui timpul la 1 ms, când mai ai nevoie de secvență? Ce poți afirma despre ordinea evenimentelor dacă ai doar timpul afișat și rânduri îmbinate din două surse?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=replay-event-order&amp;team=1">Schimbă pasul de afișare în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-115">Verifică tranzițiile din replay</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/using_log_files/using-log-files.html">FIRST · Folosirea logurilor</a></p>
<h2>Excepție completă și pachetul minim de incident</h2>$atlas_text$),
(999569, 115, $atlas_text$5993743b5d63a9ddc8ca6004cb0b61db$atlas_text$, $atlas_text$c32bfc95631b3a930a22c95af48bdca0$atlas_text$, 1, $atlas_text$<h2>Surse pentru verificările practice</h2>$atlas_text$, $atlas_text$<h3>Un replay trebuie să compare și tranzițiile, nu doar starea finală</h3>
<p>Pornește testul de la o acțiune în așteptare. Când procesăm <code>READY</code> cât acțiunea este încă în așteptare, emitem <code>START</code>. <code>CANCEL</code> invalidează acțiunea și o lasă inactivă. Aceasta este o mașină de stări pentru testarea logicii. Ieșirile ei pot fi înregistrate fără hardware.</p>
<table><thead><tr><th>Ordine în replay</th><th>Tranziții sau efecte</th><th>Număr de START</th><th>Stare finală</th></tr></thead><tbody>
<tr><td>CANCEL apoi READY</td><td>Anulare. READY nu mai este eligibil.</td><td>0</td><td>Inactivă</td></tr>
<tr><td>READY apoi CANCEL</td><td>Pornire urmată de anulare.</td><td>1</td><td>Inactivă</td></tr>
</tbody></table>
<p>Pornește fiecare rulare de la aceeași stare și aceeași configurare. Procesează intrările în ordinea secvenței ownerului și furnizează algoritmului timpii din log, fără <code>sleep()</code> și fără a substitui timpul curent al laptopului. Dacă două intrări au timpul egal, secvențele distincte decid ordinea. Dacă secvențele sunt duplicate, lipsesc sau timpul utilizat pentru durate este inconsistent în aceeași sesiune, marchează replay-ul incomplet ori respinge fișierul conform formatului de captură. Numele evenimentului nu poate reconstitui ordinea din teren.</p>
<p>În testul de regresie verifică explicit că nu s-a emis niciun <code>START</code> după anulare și compară întreaga listă de tranziții. Testează și intrarea în care READY precedă anularea și verifică secvența <code>START → CANCEL</code>. Pentru activări care depind de mai multe bucle, ordonarea evenimentelor pe iterații poate face parte din intrarea de replay. Compararea ieșirilor reproduce logica aplicată intrărilor capturate. Efectul mecanic al unei porniri reale cere test separat.</p>
<p><strong>Exersează.</strong> Cu READY la 65 ms, în ce ordine procesezi evenimentele dacă anularea are loc tot la 65 ms și secvența ei este mai mică? Ce aserțiune ar detecta o pornire tranzitorie chiar dacă starea finală este inactivă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=replay-event-order">Compară cele două replay-uri pe aceleași evenimente</a> · <a href="https://ftcprogrammingatlas.com/node/999530">Vezi ce trebuie înregistrat pentru reproducere</a></p>
<h2>Surse pentru verificările practice</h2>$atlas_text$, $atlas_text$<h3>Un replay trebuie să compare și tranzițiile, nu doar starea finală</h3>
<p>Pornește testul de la o acțiune în așteptare. Când procesăm <code>READY</code> cât acțiunea este încă în așteptare, emitem <code>START</code>. <code>CANCEL</code> invalidează acțiunea și o lasă inactivă. Aceasta este o mașină de stări pentru testarea logicii. Ieșirile ei pot fi înregistrate fără hardware.</p>
<table><thead><tr><th>Ordine în replay</th><th>Tranziții sau efecte</th><th>Număr de START</th><th>Stare finală</th></tr></thead><tbody>
<tr><td>CANCEL apoi READY</td><td>Anulare. READY nu mai este eligibil.</td><td>0</td><td>Inactivă</td></tr>
<tr><td>READY apoi CANCEL</td><td>Pornire urmată de anulare.</td><td>1</td><td>Inactivă</td></tr>
</tbody></table>
<p>Pornește fiecare rulare de la aceeași stare și aceeași configurare. Procesează intrările în ordinea secvenței ownerului și furnizează algoritmului timpii din log, fără <code>sleep()</code> și fără a substitui timpul curent al laptopului. Dacă două intrări au timpul egal, secvențele distincte decid ordinea. Dacă secvențele sunt duplicate, lipsesc sau timpul utilizat pentru durate este inconsistent în aceeași sesiune, marchează replay-ul incomplet ori respinge fișierul conform formatului de captură. Numele evenimentului nu poate reconstitui ordinea din teren.</p>
<p>În testul de regresie verifică explicit că nu s-a emis niciun <code>START</code> după anulare și compară întreaga listă de tranziții. Testează și intrarea în care READY precedă anularea și verifică secvența <code>START → CANCEL</code>. Pentru activări care depind de mai multe bucle, ordonarea evenimentelor pe iterații poate face parte din intrarea de replay. Compararea ieșirilor reproduce logica aplicată intrărilor capturate. Efectul mecanic al unei porniri reale cere test separat.</p>
<p><strong>Exersează.</strong> Cu READY la 65 ms, în ce ordine procesezi evenimentele dacă anularea are loc tot la 65 ms și secvența ei este mai mică? Ce aserțiune ar detecta o pornire tranzitorie chiar dacă starea finală este inactivă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=replay-event-order&amp;team=1">Compară cele două replay-uri pe aceleași evenimente</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-76">Vezi ce trebuie înregistrat pentru reproducere</a></p>
<h2>Surse pentru verificările practice</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_replay_order_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_replay_order_patches where public_id=item.public_id order by ordinal loop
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

-- Atlas audit: worker queue latency and target-revision checks.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_worker_age_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_worker_age_patches values
(999547, 93, $atlas_text$c6172559e525a1d0a8a4dacd5f15504c$atlas_text$, $atlas_text$bf949b8ac5b114d5e923815d780bec29$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Ce se întâmplă când probele vin mai repede decât termină workerul?</h3>
<p>Imaginează-ți că bucla principală produce o probă la fiecare 20 ms, iar workerul are nevoie de 50 ms pentru un calcul. Bucla poate continua să ruleze, dar workerul poate procesa 20 de probe pe secundă, în timp ce primește 50. Într-un FIFO fără limită, diferența de aproximativ 30 de probe pe secundă se adaugă la coadă cât persistă această sarcină. Faptul că interfața rămâne receptivă nu spune ce vârstă au rezultatele folosite.</p>
<p>Ca să vezi de unde vine întârzierea, notează trei momente pe același ceas monoton: captura \(t_c\), începutul calculului \(t_s\) și finalul \(t_f\). Vârsta la final este timpul petrecut în coadă plus durata calculului. Dacă OpMode-ul citește rezultatul mai târziu, la \(t_u\), vârsta folosită de control mai include și așteptarea până la consum:</p>
\[
t_f-t_c=(t_s-t_c)+(t_f-t_s),\qquad a_{\mathrm{utilizare}}=t_u-t_c.
\]
<p>Într-un exemplu sintetic, probele sunt capturate la 0, 20 și 40 ms. La 50 ms se termină prima probă și workerul poate începe una nouă. Ordinea aleasă schimbă rezultatul disponibil la 100 ms:</p>
<table><thead><tr><th>Politică</th><th>Proba începută la 50 ms</th><th>Așteptare înainte de calcul</th><th>Vârsta rezultatului la 100 ms</th></tr></thead><tbody>
<tr><td>FIFO</td><td>Capturată la 20 ms</td><td>30 ms</td><td>80 ms</td></tr>
<tr><td>O singură probă în așteptare, înlocuită de ultima probă</td><td>Capturată la 40 ms</td><td>10 ms</td><td>60 ms</td></tr>
</tbody></table>
<p><code>Executors.newSingleThreadExecutor()</code> folosește o coadă fără limită. Un singur fir limitează câte sarcini rulează simultan. Dacă îl apelezi cu <code>submit()</code> la fiecare iterare, limita de un singur job din exemplul <code>SingleJob</code> nu se aplică automat. În varianta cu cea mai recentă probă, ownerul păstrează o singură intrare în așteptare și o înlocuiește doar pe aceasta. Calculul deja pornit poate termina normal. Când ownerul observă că workerul este liber, îi transmite proba păstrată atunci.</p>
<p>Alege regula în funcție de date. Pentru o estimare de poziție independentă, o probă mai nouă poate înlocui una mai veche. Pentru evenimente distincte care trebuie numărate sau acumulări de odometrie bazate pe increment, o probă omisă poate schimba răspunsul. Un FIFO cu limită are nevoie de o regulă explicită pentru depășirea capacității și de un contor al pierderilor. Pe Hub, loghează captura, începutul, finalul și consumul, apoi compară vârsta rezultatelor, lungimea cozii și perioada buclei sub aceeași sarcină.</p>
<p><strong>Exersează.</strong> Dacă durata calculului scade la 10 ms și probele rămân la 20 ms, unde dispare așteptarea în model? Dacă un rezultat terminat la 100 ms este citit abia la 115 ms, ce vârstă are proba FIFO din tabel?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=worker-result-age">Compară FIFO și ultima probă în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999548">Verifică dacă rezultatul mai corespunde țintei</a> · <a href="https://docs.oracle.com/javase/8/docs/api/java/util/concurrent/Executors.html#newSingleThreadExecutor--">Oracle Java 8 · Executor cu un singur fir</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Ce se întâmplă când probele vin mai repede decât termină workerul?</h3>
<p>Imaginează-ți că bucla principală produce o probă la fiecare 20 ms, iar workerul are nevoie de 50 ms pentru un calcul. Bucla poate continua să ruleze, dar workerul poate procesa 20 de probe pe secundă, în timp ce primește 50. Într-un FIFO fără limită, diferența de aproximativ 30 de probe pe secundă se adaugă la coadă cât persistă această sarcină. Faptul că interfața rămâne receptivă nu spune ce vârstă au rezultatele folosite.</p>
<p>Ca să vezi de unde vine întârzierea, notează trei momente pe același ceas monoton: captura \(t_c\), începutul calculului \(t_s\) și finalul \(t_f\). Vârsta la final este timpul petrecut în coadă plus durata calculului. Dacă OpMode-ul citește rezultatul mai târziu, la \(t_u\), vârsta folosită de control mai include și așteptarea până la consum:</p>
\[
t_f-t_c=(t_s-t_c)+(t_f-t_s),\qquad a_{\mathrm{utilizare}}=t_u-t_c.
\]
<p>Într-un exemplu sintetic, probele sunt capturate la 0, 20 și 40 ms. La 50 ms se termină prima probă și workerul poate începe una nouă. Ordinea aleasă schimbă rezultatul disponibil la 100 ms:</p>
<table><thead><tr><th>Politică</th><th>Proba începută la 50 ms</th><th>Așteptare înainte de calcul</th><th>Vârsta rezultatului la 100 ms</th></tr></thead><tbody>
<tr><td>FIFO</td><td>Capturată la 20 ms</td><td>30 ms</td><td>80 ms</td></tr>
<tr><td>O singură probă în așteptare, înlocuită de ultima probă</td><td>Capturată la 40 ms</td><td>10 ms</td><td>60 ms</td></tr>
</tbody></table>
<p><code>Executors.newSingleThreadExecutor()</code> folosește o coadă fără limită. Un singur fir limitează câte sarcini rulează simultan. Dacă îl apelezi cu <code>submit()</code> la fiecare iterare, limita de un singur job din exemplul <code>SingleJob</code> nu se aplică automat. În varianta cu cea mai recentă probă, ownerul păstrează o singură intrare în așteptare și o înlocuiește doar pe aceasta. Calculul deja pornit poate termina normal. Când ownerul observă că workerul este liber, îi transmite proba păstrată atunci.</p>
<p>Alege regula în funcție de date. Pentru o estimare de poziție independentă, o probă mai nouă poate înlocui una mai veche. Pentru evenimente distincte care trebuie numărate sau acumulări de odometrie bazate pe increment, o probă omisă poate schimba răspunsul. Un FIFO cu limită are nevoie de o regulă explicită pentru depășirea capacității și de un contor al pierderilor. Pe Hub, loghează captura, începutul, finalul și consumul, apoi compară vârsta rezultatelor, lungimea cozii și perioada buclei sub aceeași sarcină.</p>
<p><strong>Exersează.</strong> Dacă durata calculului scade la 10 ms și probele rămân la 20 ms, unde dispare așteptarea în model? Dacă un rezultat terminat la 100 ms este citit abia la 115 ms, ce vârstă are proba FIFO din tabel?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=worker-result-age&amp;team=1">Compară FIFO și ultima probă în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-94">Verifică dacă rezultatul mai corespunde țintei</a> · <a href="https://docs.oracle.com/javase/8/docs/api/java/util/concurrent/Executors.html#newSingleThreadExecutor--">Oracle Java 8 · Executor cu un singur fir</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
(999548, 94, $atlas_text$ad76bcbe81a25268450c9bd0436356f7$atlas_text$, $atlas_text$1387723dc8f8825eeb67b34d5bd6d951$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Un rezultat coerent poate aparține țintei anterioare</h3>
<p>În aceeași rulare de OpMode, ownerul schimbă ținta de navigație de la A la B. Un worker termină analiza unei probe pentru A după schimbare. Obiectul publicat este complet, iar poziția sa poate fi numeric validă. Ca să decizi dacă îl poți folosi, ai nevoie și de contextul în care a fost calculat.</p>
<table><thead><tr><th>Câmp din snapshot</th><th>Întrebarea la consum</th></tr></thead><tbody>
<tr><td><code>sessionId</code></td><td>Mai suntem în aceeași rulare, înainte de STOP?</td></tr>
<tr><td><code>targetRevision</code></td><td>Ținta a rămas aceeași în timpul lucrului?</td></tr>
<tr><td><code>sequence</code></td><td>Proba este mai nouă decât ultima folosită în această sesiune?</td></tr>
<tr><td><code>captureNs</code></td><td>Vârsta probei măsurată în momentul consumului este în buget?</td></tr>
</tbody></table>
<p>La fiecare schimbare de țintă care invalidează calculul, ownerul crește <code>targetRevision</code>. Trimite workerului atât valoarea țintei, cât și revizia ei, în aceeași intrare imuabilă. Rezultatul copiază revizia primită și timestamp-ul capturii. Dacă i-ai atașa revizia curentă abia după ce workerul a terminat, ai eticheta un calcul pentru A ca fiind pentru B.</p>
<p>Exemplu sintetic: proba capturată la \(100\,\mathrm{ms}\) aparține reviziei 7. Ținta se schimbă la 120 ms, iar rezultatul este consumat la 150 ms. Vârsta este \(150-100=50\,\mathrm{ms}\), sub pragul ipotetic de \(80\,\mathrm{ms}\). Rezultatul rămâne respins, fiindcă revizia activă este 8. O condiție de acceptare pentru o sesiune validă și o secvență nouă este:</p>
\[
0\le t_{\mathrm{consum}}-t_{\mathrm{capturare}}\le A_{\max}
\quad\land\quad
g_{\mathrm{rezultat}}=g_{\mathrm{activ}}.
\]
<p>Aici \(g\) este revizia țintei, iar \(A_{\max}\) este limita de vârstă, exprimată în aceeași unitate cu timestamp-urile. În Java, citește referința atomică o dată și verifică obiectul citit, imediat înainte de folosire. Verificarea și aplicarea comenzii aparțin aceluiași owner care modifică ținta. Dacă mai multe fire ar putea schimba ținta între verificare și aplicare, publicarea atomică a rezultatului singură nu ar proteja această decizie. În log, diferențiază rezultatul vechi, rezultatul pentru altă țintă și secvența repetată. Contorizează ultima secvență folosită după ce accepți proba.</p>
<p>Pentru probă, schimbă ținta A → B → A înainte de revenirea primului rezultat. Compararea valorii țintei ar găsi iar A. Prima revizie pentru A și revizia după revenire sunt diferite, deci poți respinge fără ambiguitate rezultatul inițial.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=worker-result-age">Mută momentul schimbării țintei în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999547">Compară efectul cozii asupra vârstei</a> · <a href="https://docs.oracle.com/javase/8/docs/api/java/util/concurrent/atomic/AtomicReference.html">Oracle Java 8 · AtomicReference</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Un rezultat coerent poate aparține țintei anterioare</h3>
<p>În aceeași rulare de OpMode, ownerul schimbă ținta de navigație de la A la B. Un worker termină analiza unei probe pentru A după schimbare. Obiectul publicat este complet, iar poziția sa poate fi numeric validă. Ca să decizi dacă îl poți folosi, ai nevoie și de contextul în care a fost calculat.</p>
<table><thead><tr><th>Câmp din snapshot</th><th>Întrebarea la consum</th></tr></thead><tbody>
<tr><td><code>sessionId</code></td><td>Mai suntem în aceeași rulare, înainte de STOP?</td></tr>
<tr><td><code>targetRevision</code></td><td>Ținta a rămas aceeași în timpul lucrului?</td></tr>
<tr><td><code>sequence</code></td><td>Proba este mai nouă decât ultima folosită în această sesiune?</td></tr>
<tr><td><code>captureNs</code></td><td>Vârsta probei măsurată în momentul consumului este în buget?</td></tr>
</tbody></table>
<p>La fiecare schimbare de țintă care invalidează calculul, ownerul crește <code>targetRevision</code>. Trimite workerului atât valoarea țintei, cât și revizia ei, în aceeași intrare imuabilă. Rezultatul copiază revizia primită și timestamp-ul capturii. Dacă i-ai atașa revizia curentă abia după ce workerul a terminat, ai eticheta un calcul pentru A ca fiind pentru B.</p>
<p>Exemplu sintetic: proba capturată la \(100\,\mathrm{ms}\) aparține reviziei 7. Ținta se schimbă la 120 ms, iar rezultatul este consumat la 150 ms. Vârsta este \(150-100=50\,\mathrm{ms}\), sub pragul ipotetic de \(80\,\mathrm{ms}\). Rezultatul rămâne respins, fiindcă revizia activă este 8. O condiție de acceptare pentru o sesiune validă și o secvență nouă este:</p>
\[
0\le t_{\mathrm{consum}}-t_{\mathrm{capturare}}\le A_{\max}
\quad\land\quad
g_{\mathrm{rezultat}}=g_{\mathrm{activ}}.
\]
<p>Aici \(g\) este revizia țintei, iar \(A_{\max}\) este limita de vârstă, exprimată în aceeași unitate cu timestamp-urile. În Java, citește referința atomică o dată și verifică obiectul citit, imediat înainte de folosire. Verificarea și aplicarea comenzii aparțin aceluiași owner care modifică ținta. Dacă mai multe fire ar putea schimba ținta între verificare și aplicare, publicarea atomică a rezultatului singură nu ar proteja această decizie. În log, diferențiază rezultatul vechi, rezultatul pentru altă țintă și secvența repetată. Contorizează ultima secvență folosită după ce accepți proba.</p>
<p>Pentru probă, schimbă ținta A → B → A înainte de revenirea primului rezultat. Compararea valorii țintei ar găsi iar A. Prima revizie pentru A și revizia după revenire sunt diferite, deci poți respinge fără ambiguitate rezultatul inițial.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=worker-result-age&amp;team=1">Mută momentul schimbării țintei în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-93">Compară efectul cozii asupra vârstei</a> · <a href="https://docs.oracle.com/javase/8/docs/api/java/util/concurrent/atomic/AtomicReference.html">Oracle Java 8 · AtomicReference</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_worker_age_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_worker_age_patches where public_id=item.public_id order by ordinal loop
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

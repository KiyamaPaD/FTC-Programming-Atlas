-- Atlas audit: lock contention and snapshot freshness.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_lock_snapshot_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_lock_snapshot_patches values
(999549, 95, $atlas_text$db2eeca48f5eeb7e4833ec3868419a7c$atlas_text$, $atlas_text$bc1e9941765235c3b32026981a450573$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Un lock poate întârzia bucla chiar dacă toate firele termină</h3>
<p>Imaginează-ți că un worker ține un lock comun între 35 și 65 ms ca să calculeze o estimare. Bucla principală cere ultima estimare la 40 ms. Workerul eliberează lock-ul normal, însă bucla a pierdut 25 ms înainte să poată continua. Acesta este un caz de contendență: două fire vor aceeași resursă în același timp. În exemplu, niciun fir nu rămâne blocat permanent.</p>
<p>Pentru o cerere care sosește în intervalul ocupat, într-un model cu un singur deținător și fără alte fire la rând, așteptarea minimă dedusă din cronologie este:</p>
\[
w=t_{\mathrm{eliberare}}-t_{\mathrm{cerere}}=65\,\mathrm{ms}-40\,\mathrm{ms}=25\,\mathrm{ms}.
\]
<p>Planificarea reală poate întârzia reluarea și după eliberare. Dacă bucla trebuia să verifice și la 50 și 60 ms, acele momente au trecut în timp ce firul era blocat. Un timp mediu bun pe o rulare lungă poate ascunde astfel de întârzieri locale. Într-un log pe același ceas monoton, notează momentul cererii, al achiziției și al eliberării. Diferența dintre primele două măsoară așteptarea observată, iar diferența dintre ultimele două măsoară cât ai ținut lock-ul.</p>
<table><thead><tr><th>Alegere</th><th>Consecință în buclă</th></tr></thead><tbody>
<tr><td><code>lock()</code> și calcul sub lock.</td><td>O citire concurentă poate aștepta până când se termină calculul.</td></tr>
<tr><td><code>tryLock()</code> fără timeout.</td><td>Poți renunța imediat la această citire opțională dacă lock-ul este ocupat. Trebuie decis ce faci fără actualizare.</td></tr>
<tr><td>Preiei datele și eliberezi lock-ul înainte de calcul.</td><td>Secțiunea critică poate rămâne scurtă, dacă inputul poate fi copiat rapid sau este deja imuabil.</td></tr>
</tbody></table>
<p>Dacă folosești <code>tryLock()</code>, intră în ramura cu <code>try/finally</code> numai după rezultatul <code>true</code> și eliberează lock-ul în <code>finally</code>. Fă doar operația scurtă protejată. Dacă nu primești acces, păstrează traseul de STOP și verificările obligatorii în owner. O citire opțională ratată trebuie să aibă efect explicit, cum ar fi folosirea unui snapshot încă valid sau suspendarea acțiunii care depinde de el.</p>
<p><strong>Exersează.</strong> Dacă eliberarea are loc la 65 ms, cât așteaptă o cerere la 60 ms în model? Ce valori trebuie logate ca să afli dacă întârzierea a venit din lock sau din calculele buclei?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=lock-snapshot-freshness">Mută începutul și durata secțiunii ocupate</a> · <a href="https://ftcprogrammingatlas.com/node/999550">Verifică ce vârstă are rezultatul disponibil</a> · <a href="https://docs.oracle.com/javase/8/docs/api/java/util/concurrent/locks/ReentrantLock.html#tryLock--">Oracle Java 8 · ReentrantLock.tryLock</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Un lock poate întârzia bucla chiar dacă toate firele termină</h3>
<p>Imaginează-ți că un worker ține un lock comun între 35 și 65 ms ca să calculeze o estimare. Bucla principală cere ultima estimare la 40 ms. Workerul eliberează lock-ul normal, însă bucla a pierdut 25 ms înainte să poată continua. Acesta este un caz de contendență: două fire vor aceeași resursă în același timp. În exemplu, niciun fir nu rămâne blocat permanent.</p>
<p>Pentru o cerere care sosește în intervalul ocupat, într-un model cu un singur deținător și fără alte fire la rând, așteptarea minimă dedusă din cronologie este:</p>
\[
w=t_{\mathrm{eliberare}}-t_{\mathrm{cerere}}=65\,\mathrm{ms}-40\,\mathrm{ms}=25\,\mathrm{ms}.
\]
<p>Planificarea reală poate întârzia reluarea și după eliberare. Dacă bucla trebuia să verifice și la 50 și 60 ms, acele momente au trecut în timp ce firul era blocat. Un timp mediu bun pe o rulare lungă poate ascunde astfel de întârzieri locale. Într-un log pe același ceas monoton, notează momentul cererii, al achiziției și al eliberării. Diferența dintre primele două măsoară așteptarea observată, iar diferența dintre ultimele două măsoară cât ai ținut lock-ul.</p>
<table><thead><tr><th>Alegere</th><th>Consecință în buclă</th></tr></thead><tbody>
<tr><td><code>lock()</code> și calcul sub lock.</td><td>O citire concurentă poate aștepta până când se termină calculul.</td></tr>
<tr><td><code>tryLock()</code> fără timeout.</td><td>Poți renunța imediat la această citire opțională dacă lock-ul este ocupat. Trebuie decis ce faci fără actualizare.</td></tr>
<tr><td>Preiei datele și eliberezi lock-ul înainte de calcul.</td><td>Secțiunea critică poate rămâne scurtă, dacă inputul poate fi copiat rapid sau este deja imuabil.</td></tr>
</tbody></table>
<p>Dacă folosești <code>tryLock()</code>, intră în ramura cu <code>try/finally</code> numai după rezultatul <code>true</code> și eliberează lock-ul în <code>finally</code>. Fă doar operația scurtă protejată. Dacă nu primești acces, păstrează traseul de STOP și verificările obligatorii în owner. O citire opțională ratată trebuie să aibă efect explicit, cum ar fi folosirea unui snapshot încă valid sau suspendarea acțiunii care depinde de el.</p>
<p><strong>Exersează.</strong> Dacă eliberarea are loc la 65 ms, cât așteaptă o cerere la 60 ms în model? Ce valori trebuie logate ca să afli dacă întârzierea a venit din lock sau din calculele buclei?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=lock-snapshot-freshness&amp;team=1">Mută începutul și durata secțiunii ocupate</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-96">Verifică ce vârstă are rezultatul disponibil</a> · <a href="https://docs.oracle.com/javase/8/docs/api/java/util/concurrent/locks/ReentrantLock.html#tryLock--">Oracle Java 8 · ReentrantLock.tryLock</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
(999550, 96, $atlas_text$17a8c48974367096cb340e908a796034$atlas_text$, $atlas_text$570cd6c65f46180bd1ce0006dd5ca212$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Citirea rapidă poate furniza un rezultat expirat</h3>
<p>Continuă exemplul cu un rezultat anterior capturat la 0 ms. Workerul pornește calculul pe o probă nouă la 35 ms și publică rezultatul complet la 65 ms. Dacă publică un snapshot imuabil prin <code>AtomicReference</code>, bucla poate citi referința în timpul calculului. Până la publicare, va vedea rezultatul anterior. În acest fel, disponibilitatea unei referințe și prospețimea conținutului pot fi evaluate separat.</p>
<p>Păstrează momentul capturii \(t_c\) până la consum. Momentul publicării \(t_p\) ajută diagnosticul, iar diferența \(t-t_c\) decide vârsta la verificarea din momentul \(t\):</p>
\[
a(t)=t-t_c=(t_p-t_c)+(t-t_p).
\]
<table><thead><tr><th>Momentul verificării în model</th><th>Captura disponibilă</th><th>Vârsta</th><th>Decizie la limită de 45 ms</th></tr></thead><tbody>
<tr><td>40 ms</td><td>0 ms</td><td>40 ms</td><td>Poate fi utilizată dacă trece și restul validărilor.</td></tr>
<tr><td>50 și 60 ms</td><td>0 ms</td><td>50 și 60 ms</td><td>Expirată. Acțiunea dependentă are nevoie de fallback.</td></tr>
<tr><td>70 ms</td><td>35 ms</td><td>35 ms</td><td>Rezultat nou, încă în buget.</td></tr>
</tbody></table>
<p>La publicare, rezultatul nou are deja 30 ms. Cu o limită de 20 ms ar fi prea vechi de la apariție, chiar dacă API-ul de citire răspunde imediat. Păstrează <code>captureNs</code> în rezultat în loc să îl înlocuiești cu timpul de final. Dacă workerul primește un array pe care producătorul îl reutilizează, trebuie fie să preia o copie coerentă cât timp are acces protejat, fie să primească un obiect a cărui proprietate i-a fost transferată. Copierea după ce sursa poate fi modificată poate amesteca două probe. După preluare, calculează în afara secțiunii critice și publică un rezultat complet.</p>
<p>Citește referința o singură dată pe iterație, apoi validează sesiunea, proveniența și vârsta acelei instanțe înainte de utilizare. Loghează separat captura, publicarea și consumul, plus motivul respingerii. Pentru un experiment, introdu o întârziere doar în worker și compară intervalul buclei și numărul rezultatelor respinse. Un circuit care depinde de fiecare eveniment are nevoie de o politică de coadă potrivită, nu de înlocuirea silențioasă a evenimentelor cu ultimul snapshot.</p>
<p><strong>Exersează.</strong> La limita de 45 ms, cât timp mai poate fi folosit rezultatul capturat la 35 ms? Ce ai observa dacă ai compara greșit timpul de consum doar cu cel al publicării?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=lock-snapshot-freshness">Compară timpul de așteptare și vârsta probei</a> · <a href="https://ftcprogrammingatlas.com/node/999549">Măsoară contendența unui lock</a> · <a href="https://docs.oracle.com/javase/8/docs/api/java/util/concurrent/atomic/AtomicReference.html">Oracle Java 8 · AtomicReference</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Citirea rapidă poate furniza un rezultat expirat</h3>
<p>Continuă exemplul cu un rezultat anterior capturat la 0 ms. Workerul pornește calculul pe o probă nouă la 35 ms și publică rezultatul complet la 65 ms. Dacă publică un snapshot imuabil prin <code>AtomicReference</code>, bucla poate citi referința în timpul calculului. Până la publicare, va vedea rezultatul anterior. În acest fel, disponibilitatea unei referințe și prospețimea conținutului pot fi evaluate separat.</p>
<p>Păstrează momentul capturii \(t_c\) până la consum. Momentul publicării \(t_p\) ajută diagnosticul, iar diferența \(t-t_c\) decide vârsta la verificarea din momentul \(t\):</p>
\[
a(t)=t-t_c=(t_p-t_c)+(t-t_p).
\]
<table><thead><tr><th>Momentul verificării în model</th><th>Captura disponibilă</th><th>Vârsta</th><th>Decizie la limită de 45 ms</th></tr></thead><tbody>
<tr><td>40 ms</td><td>0 ms</td><td>40 ms</td><td>Poate fi utilizată dacă trece și restul validărilor.</td></tr>
<tr><td>50 și 60 ms</td><td>0 ms</td><td>50 și 60 ms</td><td>Expirată. Acțiunea dependentă are nevoie de fallback.</td></tr>
<tr><td>70 ms</td><td>35 ms</td><td>35 ms</td><td>Rezultat nou, încă în buget.</td></tr>
</tbody></table>
<p>La publicare, rezultatul nou are deja 30 ms. Cu o limită de 20 ms ar fi prea vechi de la apariție, chiar dacă API-ul de citire răspunde imediat. Păstrează <code>captureNs</code> în rezultat în loc să îl înlocuiești cu timpul de final. Dacă workerul primește un array pe care producătorul îl reutilizează, trebuie fie să preia o copie coerentă cât timp are acces protejat, fie să primească un obiect a cărui proprietate i-a fost transferată. Copierea după ce sursa poate fi modificată poate amesteca două probe. După preluare, calculează în afara secțiunii critice și publică un rezultat complet.</p>
<p>Citește referința o singură dată pe iterație, apoi validează sesiunea, proveniența și vârsta acelei instanțe înainte de utilizare. Loghează separat captura, publicarea și consumul, plus motivul respingerii. Pentru un experiment, introdu o întârziere doar în worker și compară intervalul buclei și numărul rezultatelor respinse. Un circuit care depinde de fiecare eveniment are nevoie de o politică de coadă potrivită, nu de înlocuirea silențioasă a evenimentelor cu ultimul snapshot.</p>
<p><strong>Exersează.</strong> La limita de 45 ms, cât timp mai poate fi folosit rezultatul capturat la 35 ms? Ce ai observa dacă ai compara greșit timpul de consum doar cu cel al publicării?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=lock-snapshot-freshness&amp;team=1">Compară timpul de așteptare și vârsta probei</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-95">Măsoară contendența unui lock</a> · <a href="https://docs.oracle.com/javase/8/docs/api/java/util/concurrent/atomic/AtomicReference.html">Oracle Java 8 · AtomicReference</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_lock_snapshot_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_lock_snapshot_patches where public_id=item.public_id order by ordinal loop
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

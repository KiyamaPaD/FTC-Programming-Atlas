-- Atlas audit: watchdog detection delay and deliberate rearm.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_watchdog_rearm_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_watchdog_rearm_patches values
(999514, 60, $atlas_text$d57d25b34295ce186cf794fa3af05e70$atlas_text$, $atlas_text$ade2cb363d982c7e0cd12ca6255d94eb$atlas_text$, 1, $atlas_text$<h2>Exemple complete: heartbeat, fault persistent și cleanup</h2>$atlas_text$, $atlas_text$<h3>Termenul expiră la 80 ms, iar fault-ul este detectat la 140 ms</h3>
<p>Imaginează-ți o acțiune care a primit ultimul heartbeat valid la 0 ms. Bucla principală îl verifică la fiecare 10 ms, dar ratează iterațiile de la 40 până la 130 ms. Termenul de 80 ms trece, însă instrucțiunea care verifică vârsta rulează abia la 140 ms. În acel moment poate bloca următoarea comandă permisă de aplicație și poate cere ieșirea de oprire a mecanismului.</p>
<p>Notează cu \(t_h\) momentul ultimului progres, cu \(T\) bugetul de timp și cu \(t_k\) momentele la care ownerul execută efectiv verificarea. În absența unui heartbeat nou până la detecție:</p>
\[
t_{\mathrm{exp}}=t_h+T,\qquad
t_{\mathrm{det}}=\min\{t_k:t_k\ge t_{\mathrm{exp}}\}.
\]
<p>Cu un termen de 80 ms și fără pauză, proprietarul mecanismului detectează la 80 ms. Cu aceeași setare și pauza de mai sus, detectează la 140 ms, cu 60 ms întârziere. Dacă scurtezi termenul la 50 ms, detecția rămâne la 140 ms. Dacă termenul ar fi 30 ms, ar fi observat înainte să înceapă pauza. De aceea, o limită de vârstă din cod nu stabilește singură un timp maxim de reacție.</p>
<table><thead><tr><th>Ce măsori</th><th>Ce afli</th></tr></thead><tbody>
<tr><td>Ultimul heartbeat și pragul</td><td>Când proba trebuia să expire.</td></tr>
<tr><td>Momentul primei verificări după expirare</td><td>Când codul a observat problema.</td></tr>
<tr><td>Momentul comenzii de oprire și feedbackul mecanismului</td><td>Când ai cerut oprirea și ce a făcut mecanismul în realitate.</td></tr>
</tbody></table>
<p>În Java, compară durata printr-o diferență pe același ceas monoton, de exemplu <code>nowNs - lastHeartbeatNs &gt;= timeoutNs</code> după ce ai confirmat că există un heartbeat valid. Înregistrează <code>lastHeartbeatNs</code>, <code>detectedNs</code> și <code>stopRequestedNs</code> în logul de diagnostic. Dacă sursa poate reveni în timpul unei pauze, un timestamp recent poate ascunde intervalul fără progres. Pentru diagnosticul acelei întreruperi ai nevoie și de intervalele dintre heartbeaturi observate de producător sau de o supraveghere independentă. O validare pe banc cu ieșirile de putere deconectate poate întâi compara timestamp-urile și confirmarea comenzii, înainte de orice probă mecanică.</p>
<p><strong>Exersează.</strong> Dacă bucla revine la 110 ms și termenul expiră la 90 ms, care este întârzierea de detecție? Poți deduce din ea când s-a oprit fizic motorul?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=watchdog-rearm">Mută termenul și pauza ownerului</a> · <a href="https://ftcprogrammingatlas.com/node/999577">Urmărește ce se întâmplă după revenirea datelor</a> · <a href="https://docs.oracle.com/javase/8/docs/api/java/lang/System.html#nanoTime--">Oracle Java 8 · Măsurarea duratelor cu nanoTime</a></p>
<h2>Exemple complete: heartbeat, fault persistent și cleanup</h2>$atlas_text$, $atlas_text$<h3>Termenul expiră la 80 ms, iar fault-ul este detectat la 140 ms</h3>
<p>Imaginează-ți o acțiune care a primit ultimul heartbeat valid la 0 ms. Bucla principală îl verifică la fiecare 10 ms, dar ratează iterațiile de la 40 până la 130 ms. Termenul de 80 ms trece, însă instrucțiunea care verifică vârsta rulează abia la 140 ms. În acel moment poate bloca următoarea comandă permisă de aplicație și poate cere ieșirea de oprire a mecanismului.</p>
<p>Notează cu \(t_h\) momentul ultimului progres, cu \(T\) bugetul de timp și cu \(t_k\) momentele la care ownerul execută efectiv verificarea. În absența unui heartbeat nou până la detecție:</p>
\[
t_{\mathrm{exp}}=t_h+T,\qquad
t_{\mathrm{det}}=\min\{t_k:t_k\ge t_{\mathrm{exp}}\}.
\]
<p>Cu un termen de 80 ms și fără pauză, proprietarul mecanismului detectează la 80 ms. Cu aceeași setare și pauza de mai sus, detectează la 140 ms, cu 60 ms întârziere. Dacă scurtezi termenul la 50 ms, detecția rămâne la 140 ms. Dacă termenul ar fi 30 ms, ar fi observat înainte să înceapă pauza. De aceea, o limită de vârstă din cod nu stabilește singură un timp maxim de reacție.</p>
<table><thead><tr><th>Ce măsori</th><th>Ce afli</th></tr></thead><tbody>
<tr><td>Ultimul heartbeat și pragul</td><td>Când proba trebuia să expire.</td></tr>
<tr><td>Momentul primei verificări după expirare</td><td>Când codul a observat problema.</td></tr>
<tr><td>Momentul comenzii de oprire și feedbackul mecanismului</td><td>Când ai cerut oprirea și ce a făcut mecanismul în realitate.</td></tr>
</tbody></table>
<p>În Java, compară durata printr-o diferență pe același ceas monoton, de exemplu <code>nowNs - lastHeartbeatNs &gt;= timeoutNs</code> după ce ai confirmat că există un heartbeat valid. Înregistrează <code>lastHeartbeatNs</code>, <code>detectedNs</code> și <code>stopRequestedNs</code> în logul de diagnostic. Dacă sursa poate reveni în timpul unei pauze, un timestamp recent poate ascunde intervalul fără progres. Pentru diagnosticul acelei întreruperi ai nevoie și de intervalele dintre heartbeaturi observate de producător sau de o supraveghere independentă. O validare pe banc cu ieșirile de putere deconectate poate întâi compara timestamp-urile și confirmarea comenzii, înainte de orice probă mecanică.</p>
<p><strong>Exersează.</strong> Dacă bucla revine la 110 ms și termenul expiră la 90 ms, care este întârzierea de detecție? Poți deduce din ea când s-a oprit fizic motorul?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=watchdog-rearm&amp;team=1">Mută termenul și pauza ownerului</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-129">Urmărește ce se întâmplă după revenirea datelor</a> · <a href="https://docs.oracle.com/javase/8/docs/api/java/lang/System.html#nanoTime--">Oracle Java 8 · Măsurarea duratelor cu nanoTime</a></p>
<h2>Exemple complete: heartbeat, fault persistent și cleanup</h2>$atlas_text$),
(999577, 129, $atlas_text$225a23ad34eb25e04e2b75c01a69e8d1$atlas_text$, $atlas_text$d78802b71878fa7cb1049540618e6ba9$atlas_text$, 1, $atlas_text$<h2>Protocol de lifecycle: STOP înainte de START</h2>$atlas_text$, $atlas_text$<h3>Datele au revenit. A revenit și permisiunea de mișcare?</h3>
<p>În timpul unei rulări, un mecanism pierde un heartbeat de care depinde. Ownerul marchează incidentul, comandă oprirea potrivită mecanismului și invalidează intenția aflată în lucru. Operatorul încă ține butonul apăsat. Când datele revin, butonul apăsat rămâne o comandă veche. Dacă testezi doar <code>dateValide &amp;&amp; butonApasat</code>, mecanismul poate porni din nou chiar în iterația care observă recuperarea.</p>
<table><thead><tr><th>Moment în simulare</th><th>Ce vede ownerul</th><th>Ce permite regula de rearmare</th></tr></thead><tbody>
<tr><td>140 ms</td><td>Watchdog expirat, buton apăsat.</td><td>Revocă permisiunea și invalidează acțiunea.</td></tr>
<tr><td>240 ms</td><td>Date din nou valide, buton încă apăsat.</td><td>Păstrează acțiunea oprită.</td></tr>
<tr><td>280 ms</td><td>Date valide, buton eliberat.</td><td>Armează detecția unei apăsări noi. Comanda rămâne oprită.</td></tr>
<tr><td>340 ms</td><td>Front nou de apăsare și toate condițiile valabile.</td><td>Poate accepta o acțiune nouă.</td></tr>
</tbody></table>
<p>Pentru această politică, ownerul trebuie să observe poziția neutră <strong>după</strong> recuperare. Dacă operatorul eliberează și apasă din nou între două probe, bucla poate vedea doar „apăsat” și rearmarea trebuie să rămână blocată. Dacă proba expiră din nou după ce ai observat neutru, anulează eligibilitatea și cere din nou neutru după următoarea revenire. La STOP se aplică lifecycle-ul OpMode-ului. O revenire de senzor în aceeași sesiune și un nou <code>INIT → START</code> au reguli distincte, chiar dacă ambele pornesc cu permisiunea de mișcare revocată.</p>
<p>Când refaci o secvență, verifică ce trebuie reconstruit: o țintă nouă pentru controller, referința de poziție a mecanismului sau o observație nouă de la cameră. Un rezultat întârziat de la un worker trebuie să aibă sesiunea și revizia curente, pe lângă vârsta acceptată. Fă această verificare în owner înainte de comenzi. Pe banc, înregistrează motivul opririi, prima probă validă, momentul neutrului și prima comandă nouă. Ordinea lor arată ce a autorizat reluarea.</p>
<p><strong>Exersează.</strong> Dacă operatorul eliberează butonul la 200 ms, îl apasă la 220 ms și datele revin la 240 ms, ce mai trebuie să observe bucla? Ce se întâmplă dacă STOP sosește la 330 ms?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=watchdog-rearm">Compară rearmarea cu reluarea automată în simulator</a> · <a href="https://ftcprogrammingatlas.com/node/999514">Calculează când poate fi observată expirarea</a> · <a href="https://ftc-resources.firstinspires.org/ftc/archive/2026/team/robot-troubleshooting#page=37">FIRST · Oprirea cooperativă a OpMode-ului</a></p>
<h2>Protocol de lifecycle: STOP înainte de START</h2>$atlas_text$, $atlas_text$<h3>Datele au revenit. A revenit și permisiunea de mișcare?</h3>
<p>În timpul unei rulări, un mecanism pierde un heartbeat de care depinde. Ownerul marchează incidentul, comandă oprirea potrivită mecanismului și invalidează intenția aflată în lucru. Operatorul încă ține butonul apăsat. Când datele revin, butonul apăsat rămâne o comandă veche. Dacă testezi doar <code>dateValide &amp;&amp; butonApasat</code>, mecanismul poate porni din nou chiar în iterația care observă recuperarea.</p>
<table><thead><tr><th>Moment în simulare</th><th>Ce vede ownerul</th><th>Ce permite regula de rearmare</th></tr></thead><tbody>
<tr><td>140 ms</td><td>Watchdog expirat, buton apăsat.</td><td>Revocă permisiunea și invalidează acțiunea.</td></tr>
<tr><td>240 ms</td><td>Date din nou valide, buton încă apăsat.</td><td>Păstrează acțiunea oprită.</td></tr>
<tr><td>280 ms</td><td>Date valide, buton eliberat.</td><td>Armează detecția unei apăsări noi. Comanda rămâne oprită.</td></tr>
<tr><td>340 ms</td><td>Front nou de apăsare și toate condițiile valabile.</td><td>Poate accepta o acțiune nouă.</td></tr>
</tbody></table>
<p>Pentru această politică, ownerul trebuie să observe poziția neutră <strong>după</strong> recuperare. Dacă operatorul eliberează și apasă din nou între două probe, bucla poate vedea doar „apăsat” și rearmarea trebuie să rămână blocată. Dacă proba expiră din nou după ce ai observat neutru, anulează eligibilitatea și cere din nou neutru după următoarea revenire. La STOP se aplică lifecycle-ul OpMode-ului. O revenire de senzor în aceeași sesiune și un nou <code>INIT → START</code> au reguli distincte, chiar dacă ambele pornesc cu permisiunea de mișcare revocată.</p>
<p>Când refaci o secvență, verifică ce trebuie reconstruit: o țintă nouă pentru controller, referința de poziție a mecanismului sau o observație nouă de la cameră. Un rezultat întârziat de la un worker trebuie să aibă sesiunea și revizia curente, pe lângă vârsta acceptată. Fă această verificare în owner înainte de comenzi. Pe banc, înregistrează motivul opririi, prima probă validă, momentul neutrului și prima comandă nouă. Ordinea lor arată ce a autorizat reluarea.</p>
<p><strong>Exersează.</strong> Dacă operatorul eliberează butonul la 200 ms, îl apasă la 220 ms și datele revin la 240 ms, ce mai trebuie să observe bucla? Ce se întâmplă dacă STOP sosește la 330 ms?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=watchdog-rearm&amp;team=1">Compară rearmarea cu reluarea automată în simulator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-60">Calculează când poate fi observată expirarea</a> · <a href="https://ftc-resources.firstinspires.org/ftc/archive/2026/team/robot-troubleshooting#page=37">FIRST · Oprirea cooperativă a OpMode-ului</a></p>
<h2>Protocol de lifecycle: STOP înainte de START</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_watchdog_rearm_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_watchdog_rearm_patches where public_id=item.public_id order by ordinal loop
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

-- Autonomy audit: Homing timing and simultaneous state events.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_homing_priority_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_homing_priority_patches values
  (999570, 116, $atlas_text$85fd8d23b2162e2647b93f16d2d5aae0$atlas_text$, $atlas_text$6b832d0494b4a86d80cb54843dbf90f0$atlas_text$, 1, $atlas_text$<h2>Priorități, tranziții și o singură scriere</h2>$atlas_text$, $atlas_text$<h3>Decide ce are prioritate când două evenimente sosesc în același pas</h3>
<p>Într-o iterație, senzorul de homing poate îndeplini durata de confirmare exact când operatorul cere anularea. Imaginează-ți două blocuri <code>if</code> independente. Primul vede confirmarea și schimbă originea encoderului. Al doilea vede anularea și oprește motorul. Comanda finală e zero, dar coordonatele s-au schimbat deja. Oprirea puterii și modificarea originii sunt două efecte diferite.</p>
<p>În modelul de probă, anulezi întâi orice cerere de mișcare și de reset dacă STOP este activ. Într-un pas care continuă, verifici validitatea intrărilor și limitele. Apoi decizi tranziția și efectele ei din același set de măsurători. Notează atât comanda de motor, cât și evenimentele care se emit o singură dată. Următoarele linii arată politica explicită folosită de laborator.</p>
<table><thead><tr><th>Intrări în această iterație</th><th>Comanda axei</th><th>Eveniment de zero</th></tr></thead><tbody>
<tr><td>Contact în căutare, durată încă insuficientă</td><td>Zero</td><td>Niciunul</td></tr>
<tr><td>Contact stabil suficient de mult, fără anulare</td><td>Zero</td><td>O singură referențiere</td></tr>
<tr><td>Contact confirmabil și STOP simultan</td><td>Zero</td><td>Niciunul</td></tr>
<tr><td>Contact încă apăsat după confirmare</td><td>Zero în acest diagnostic</td><td>Niciunul</td></tr>
</tbody></table>
<p>În cod, verifică această ordine cu teste care trimit două intrări simultan. Un test care vede numai comanda zero ar trece și în varianta greșită. Verifică separat dacă a fost emis resetul și starea finală. Dacă adaptorul nu poate finaliza schimbarea originii, aplicația nu trebuie să considere coordonata validă doar pentru că modelul a cerut resetul. O comandă nouă de referențiere se tratează ca o probă nouă, cu timpi proprii.</p>
<p>Pe un stand fără mișcare, urmărește în jurul tranziției timpul citirii, secvența intrărilor, starea, comanda și evenimentul de zero. Astfel vezi dacă un eveniment de confirmare a fost blocat de regula corectă sau pur și simplu nu a fost observat.</p>
<p><strong>Exersează.</strong> Dacă STOP vine o iterație după confirmare, ce efect deja executat poate rămâne? Ce dovadă aștepți din log pentru a distinge cele două ordini?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=homing-contact-priority">Testează conflictul la același moment</a> · <a href="https://ftcprogrammingatlas.com/node/999576">Vezi cum calculezi fereastra contactului de homing</a></p>
<h2>Priorități, tranziții și o singură scriere</h2>$atlas_text$, $atlas_text$<h3>Decide ce are prioritate când două evenimente sosesc în același pas</h3>
<p>Într-o iterație, senzorul de homing poate îndeplini durata de confirmare exact când operatorul cere anularea. Imaginează-ți două blocuri <code>if</code> independente. Primul vede confirmarea și schimbă originea encoderului. Al doilea vede anularea și oprește motorul. Comanda finală e zero, dar coordonatele s-au schimbat deja. Oprirea puterii și modificarea originii sunt două efecte diferite.</p>
<p>În modelul de probă, anulezi întâi orice cerere de mișcare și de reset dacă STOP este activ. Într-un pas care continuă, verifici validitatea intrărilor și limitele. Apoi decizi tranziția și efectele ei din același set de măsurători. Notează atât comanda de motor, cât și evenimentele care se emit o singură dată. Următoarele linii arată politica explicită folosită de laborator.</p>
<table><thead><tr><th>Intrări în această iterație</th><th>Comanda axei</th><th>Eveniment de zero</th></tr></thead><tbody>
<tr><td>Contact în căutare, durată încă insuficientă</td><td>Zero</td><td>Niciunul</td></tr>
<tr><td>Contact stabil suficient de mult, fără anulare</td><td>Zero</td><td>O singură referențiere</td></tr>
<tr><td>Contact confirmabil și STOP simultan</td><td>Zero</td><td>Niciunul</td></tr>
<tr><td>Contact încă apăsat după confirmare</td><td>Zero în acest diagnostic</td><td>Niciunul</td></tr>
</tbody></table>
<p>În cod, verifică această ordine cu teste care trimit două intrări simultan. Un test care vede numai comanda zero ar trece și în varianta greșită. Verifică separat dacă a fost emis resetul și starea finală. Dacă adaptorul nu poate finaliza schimbarea originii, aplicația nu trebuie să considere coordonata validă doar pentru că modelul a cerut resetul. O comandă nouă de referențiere se tratează ca o probă nouă, cu timpi proprii.</p>
<p>Pe un stand fără mișcare, urmărește în jurul tranziției timpul citirii, secvența intrărilor, starea, comanda și evenimentul de zero. Astfel vezi dacă un eveniment de confirmare a fost blocat de regula corectă sau pur și simplu nu a fost observat.</p>
<p><strong>Exersează.</strong> Dacă STOP vine o iterație după confirmare, ce efect deja executat poate rămâne? Ce dovadă aștepți din log pentru a distinge cele două ordini?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=homing-contact-priority&amp;team=1">Testează conflictul la același moment</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-128">Vezi cum calculezi fereastra contactului de homing</a></p>
<h2>Priorități, tranziții și o singură scriere</h2>$atlas_text$),
  (999576, 128, $atlas_text$42ede90ab84f5e6e98c5c0598c9eb58e$atlas_text$, $atlas_text$54a2bad5e20923e7a75b5f3d8a8842dd$atlas_text$, 1, $atlas_text$<h2>Integrarea cu SDK</h2>$atlas_text$, $atlas_text$<h3>Separă primul contact de confirmarea originii</h3>
<p>Un comutator poate alterna scurt între apăsat și eliberat. La prima probă apăsată, scoți comanda către senzor. Pentru a confirma originea mai aștepți un interval în care toate probele observate rămân apăsate. La un REV Touch Sensor citit ca intrare digitală brută, nivelul jos înseamnă apăsat. Starea din tabel este deja convertită la sensul logic al aplicației.</p>
<table><thead><tr><th>Timp</th><th>Senzor logic</th><th>Comandă</th><th>Confirmare</th></tr></thead><tbody>
<tr><td>100 ms</td><td>Apăsat</td><td>Zero</td><td>Începe fereastra</td></tr>
<tr><td>120 ms</td><td>Eliberat</td><td>Căutarea continuă în model</td><td>Fereastra se resetează</td></tr>
<tr><td>160 ms</td><td>Apăsat</td><td>Zero</td><td>Începe o fereastră nouă</td></tr>
<tr><td>220 ms</td><td>Apăsat</td><td>Zero</td><td>60 ms de contact observat, zero permis</td></tr>
</tbody></table>
<p>Cu probe la fiecare 20 ms, în exemplu observăm și contactul de la 180 și 200 ms. Dacă axa orizontală de probă nu poate relua căutarea în siguranță după o eliberare, alege o stare de fault. Laboratorul ilustrează o reluare permisă și poate injecta STOP chiar în iterația confirmării. Poziția reală poate continua să se schimbe puțin după anularea comenzii. Pentru a verifica repetabilitatea reperului, compară poziția la oprirea măsurată în probe repetate, cu encoderul și un reper independent.</p>
<h3>Estimează spațiul dintre detecție și oprire</h3>
<p>Într-un model simplu, axa vine cu viteza \(v\), comanda se schimbă după o întârziere \(L\), iar apoi decelerează cu modulul constant \(b\). În timpul de reacție parcurge aproximativ \(vL\). În faza de frânare, viteza scade liniar până la zero în timpul \(v/b\), iar viteza medie este \(v/2\). Rezultă:</p>
\[
d_{\mathrm{oprire}}\approx vL+\frac{v^2}{2b}.
\]
<p>Cu \(v=0{,}05\,\mathrm{m/s}\), \(L=0{,}04\,\mathrm s\) și \(b=0{,}5\,\mathrm{m/s^2}\), ai 2 mm în reacție și 2,5 mm în frânare. Totalul de 4,5 mm este o estimare pentru ipotezele modelului, fără joc mecanic sau variații de sarcină. Fereastra de 60 ms stabilește când poți confirma zero. Ea nu se adaugă ca timp în care motorul rămâne comandat spre senzor. Verifică separat un termen-limită pentru căutare și deplasarea maximă admisă.</p>
<p><strong>Exersează.</strong> Ce se întâmplă cu distanța estimată dacă dublezi viteza? După primul puls de la 100 ms, de ce timpul de confirmare se măsoară abia de la 160 ms?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=homing-contact-priority">Compară contactul brut, comanda și resetul</a> · <a href="https://ftcprogrammingatlas.com/node/999570">Verifică prioritatea dintre STOP și confirmare</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/android_studios.pdf#page=200">Documentația FIRST pentru programarea FTC</a></p>
<h2>Integrarea cu SDK</h2>$atlas_text$, $atlas_text$<h3>Separă primul contact de confirmarea originii</h3>
<p>Un comutator poate alterna scurt între apăsat și eliberat. La prima probă apăsată, scoți comanda către senzor. Pentru a confirma originea mai aștepți un interval în care toate probele observate rămân apăsate. La un REV Touch Sensor citit ca intrare digitală brută, nivelul jos înseamnă apăsat. Starea din tabel este deja convertită la sensul logic al aplicației.</p>
<table><thead><tr><th>Timp</th><th>Senzor logic</th><th>Comandă</th><th>Confirmare</th></tr></thead><tbody>
<tr><td>100 ms</td><td>Apăsat</td><td>Zero</td><td>Începe fereastra</td></tr>
<tr><td>120 ms</td><td>Eliberat</td><td>Căutarea continuă în model</td><td>Fereastra se resetează</td></tr>
<tr><td>160 ms</td><td>Apăsat</td><td>Zero</td><td>Începe o fereastră nouă</td></tr>
<tr><td>220 ms</td><td>Apăsat</td><td>Zero</td><td>60 ms de contact observat, zero permis</td></tr>
</tbody></table>
<p>Cu probe la fiecare 20 ms, în exemplu observăm și contactul de la 180 și 200 ms. Dacă axa orizontală de probă nu poate relua căutarea în siguranță după o eliberare, alege o stare de fault. Laboratorul ilustrează o reluare permisă și poate injecta STOP chiar în iterația confirmării. Poziția reală poate continua să se schimbe puțin după anularea comenzii. Pentru a verifica repetabilitatea reperului, compară poziția la oprirea măsurată în probe repetate, cu encoderul și un reper independent.</p>
<h3>Estimează spațiul dintre detecție și oprire</h3>
<p>Într-un model simplu, axa vine cu viteza \(v\), comanda se schimbă după o întârziere \(L\), iar apoi decelerează cu modulul constant \(b\). În timpul de reacție parcurge aproximativ \(vL\). În faza de frânare, viteza scade liniar până la zero în timpul \(v/b\), iar viteza medie este \(v/2\). Rezultă:</p>
\[
d_{\mathrm{oprire}}\approx vL+\frac{v^2}{2b}.
\]
<p>Cu \(v=0{,}05\,\mathrm{m/s}\), \(L=0{,}04\,\mathrm s\) și \(b=0{,}5\,\mathrm{m/s^2}\), ai 2 mm în reacție și 2,5 mm în frânare. Totalul de 4,5 mm este o estimare pentru ipotezele modelului, fără joc mecanic sau variații de sarcină. Fereastra de 60 ms stabilește când poți confirma zero. Ea nu se adaugă ca timp în care motorul rămâne comandat spre senzor. Verifică separat un termen-limită pentru căutare și deplasarea maximă admisă.</p>
<p><strong>Exersează.</strong> Ce se întâmplă cu distanța estimată dacă dublezi viteza? După primul puls de la 100 ms, de ce timpul de confirmare se măsoară abia de la 160 ms?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=homing-contact-priority&amp;team=1">Compară contactul brut, comanda și resetul</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-116">Verifică prioritatea dintre STOP și confirmare</a> · <a href="https://ftc-docs-cdn.ftclive.org/booklets/en/android_studios.pdf#page=200">Documentația FIRST pentru programarea FTC</a></p>
<h2>Integrarea cu SDK</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_homing_priority_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_homing_priority_patches where public_id=item.public_id order by ordinal loop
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

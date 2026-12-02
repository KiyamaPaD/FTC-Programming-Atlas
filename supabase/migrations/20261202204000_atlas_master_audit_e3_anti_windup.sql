-- Master audit E3/01. Worked comparisons and anti-windup boundary cases.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_anti_windup_patch (
  public_id bigint primary key, team_node_id bigint not null unique,
  global_md5 text not null, team_md5 text not null, anchor text not null, chapter text not null
) on commit drop;

insert into audit_anti_windup_patch values
  (999487, 31, $atlas_text$dad60e8a10a8bb173ae6286551aca553$atlas_text$, $atlas_text$4a2f11d0f09abb09aa650245856f10cb$atlas_text$, $atlas_text$<h3>Compară cele trei metode anti-windup</h3>$atlas_text$, $atlas_text$<h3>Același pas de control, trei răspunsuri ale integralei</h3>
<p>Imaginează-ți că viteza a scăzut puțin, dar comanda e deja aproape de maxim. Înainte de a modifica un câștig, verifică ce se întâmplă între calculul regulatorului și comanda trimisă motorului. În exemplul de mai jos, toate contribuțiile sunt fracții de duty cycle. P, D și feedforward însumează 0,85. Integrala a acumulat 0,20, deci cererea este 1,05, iar limita software lasă să treacă 1,00. Presupunem o eroare constantă de 100 TPS pentru un singur pas de 20 ms și un câștig integral de 0,01 duty/tick.</p>
<p>Eroarea propune un increment de \(0{,}01\cdot100\cdot0{,}02=0{,}02\). Ce facem cu acei doi sutimi? Comparăm metodele în aceeași ordine de calcul. Motorul primește comanda limitată din iterația curentă, iar coloana I arată memoria cu care intrăm în iterația următoare.</p>
<table><thead><tr><th>Metodă și parametru</th><th>I la pasul următor</th><th>De ce</th></tr></thead><tbody>
<tr><td>Limitare integrală, maxim 0,25</td><td>0,220</td><td>Incrementul încape în limita proprie a lui I, chiar dacă suma termenilor depășește 1,00.</td></tr>
<tr><td>Integrare condiționată</td><td>0,200</td><td>Cererea e deja prea mare, iar incrementul o îndepărtează de limita utilizabilă.</td></tr>
<tr><td>Back-calculation, \(K_{aw}=30\,\mathrm{s^{-1}}\)</td><td>0,190</td><td>Corecția este \(30\cdot(1{,}00-1{,}05)\cdot0{,}02=-0{,}03\). Împreună cu incrementul de +0,02 rezultă −0,01.</td></tr>
</tbody></table>
<p>În telemetrie vezi 1,00 în toate cele trei cazuri la pasul curent. Diferența se vede în starea lui I și mai târziu în răspuns. Dacă suma celorlalți termeni scade la 0,75 înainte de pasul următor, cererile totale devin 0,970, 0,950 și 0,940. Valorile descriu această tranziție calculată. Performanța pe robot depinde de cum se schimbă în realitate viteza, sarcina și timpul buclei.</p>
<p><strong>Verifică.</strong> Dacă eroarea devine −100 TPS înaintea actualizării, recalculează cele trei stări plecând din 0,20. De ce o comandă limitată identică în trei loguri poate ascunde trei stări interne diferite?</p>
$atlas_text$),
  (999690, 235, $atlas_text$bb579093e1e797565b357144a7263d1f$atlas_text$, $atlas_text$6dc6d543e6a48c485a844a098d6e76b2$atlas_text$, $atlas_text$<p><a href="https://ftcprogrammingatlas.com/node/999487">Privire comparativă la PID robust</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=formulas&amp;entry=anti-windup">Fișa formulei</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pid">Probează efectul lui Kaw</a></p>$atlas_text$, $atlas_text$<h3>Ce compari când feedforward-ul și plafonul de putere vin după PI?</h3>
<p>Presupune că PI-ul calculează în volți pentru un flywheel. El cere 2 V, iar feedforward-ul mai cere 7 V. La o baterie de 10 V, suma de 9 V înseamnă duty 0,90 în modelul ideal. Un plafon software de 0,80 reduce comanda echivalentă la 8 V. Valoarea estimată este comanda software înmulțită cu tensiunea citită în acea iterație. Pentru o limitare internă nemăsurată, telemetria software poate doar aproxima ce ajunge la mecanism.</p>
<p>Dacă PI-ul urmărește doar contribuția lui, îi atribui cei 8 V finali după scăderea celor 7 V de feedforward. I-au rămas 1 V din cei 2 V ceruți. Aceeași diferență apare dacă lucrezi de la început cu comanda totală.</p>
\[
(8-7)-2=8-(7+2)=-1\,\mathrm{V}
\]
<p>Cu \(K_{aw}=5\,\mathrm{s^{-1}}\), \(K_I e=2\,\mathrm{V/s}\) și un pas de 0,02 s, contribuția integrală se modifică cu \((2+5\cdot(-1))\cdot0{,}02=-0{,}06\,\mathrm{V}\). De aceea compari cele două comenzi în același punct al lanțului. Dacă ai scădea direct 2 V din cei 8 V, ai obține o corecție pozitivă deși actuatorul a pierdut 1 V din cerere.</p>
<p>Identitatea presupune că tratezi aceeași contribuție feedforward în ambele calcule. Când logici precum boost sau soft start modifică suma, notează clar care termeni fac parte din cererea urmărită și unde intervine limitarea. Loghează tensiunea, cererea totală în V, duty-ul înainte și după plafon, tensiunea echivalentă și contribuția I.</p>
<p><strong>Exersează.</strong> Păstrează cererea la 9 V și plafonul de duty la 0,80. Ce reziduu obții la o baterie de 12 V? Ce se schimbă dacă plafonul scade atunci la 0,70?</p>
$atlas_text$),
  (999691, 236, $atlas_text$e31f9b01291cea14dde3960440816e50$atlas_text$, $atlas_text$313c650f586a29e080ceb831dfc8cf6c$atlas_text$, $atlas_text$<p><a href="https://ftcprogrammingatlas.com/node/999692">Integrarea condiționată</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pid">Compară cele trei metode pe aceeași plantă</a></p>$atlas_text$, $atlas_text$<h3>Ce vede motorul când schimbi câștigul din Dashboard?</h3>
<p>Motorul merge aproape de țintă și regulatorul are deja 30 ticks de eroare acumulată. La \(K_I=0{,}005\) duty/tick, memoria contribuie cu 0,15 duty. Dacă dublezi câștigul la 0,010 și păstrezi cei 30 ticks, contribuția devine imediat 0,30. Cu o limită de I la 0,25, termenul va sări de la 0,15 la 0,25 chiar dacă eroarea din acea iterație este zero. Schimbarea vine din înmulțirea aceleiași memorii cu alt câștig.</p>
<p>Pentru continuitate, pornește de la comanda pe care vrei s-o păstrezi, 0,15. Dacă stochezi suma erorii, poți determina starea echivalentă din \(S_{\mathrm{nou}}=I_{u,\mathrm{vechi}}/K_{I,\mathrm{nou}}\). Aici rezultă 15 ticks. Dacă stochezi direct contribuția I, păstrezi 0,15 și aplici câștigul nou doar incrementelor viitoare. În această arhitectură accepți că memoria reprezintă o comandă acumulată sub câștigurile folosite la momentul fiecărui pas.</p>
<p>Continuitatea depinde și de limita nouă. Dacă maximul devine 0,10, comanda I trebuie să coboare cel puțin cu 0,05. Când \(K_{I,\mathrm{nou}}=0\), formula de rescalare nu se poate folosi. Dezactivarea și reactivarea lui I cer o politică explicită a stării, de pildă resetarea pentru sesiuni comparabile între reglaje. Dacă vrei o tranziție fără salt la dezactivare, ai nevoie și de o politică pentru restul comenzii.</p>
<p>Într-un test, modifică un singur parametru când viteza e aproape de țintă. Loghează câștigul, limita, starea, contribuția I și comanda brută. Dacă I sare exact când ai scris noul câștig, poți deosebi schimbarea de stare de o reacție treptată la eroare.</p>
<p><strong>Exersează.</strong> Ce stare păstrează o contribuție de 0,12 duty la un câștig nou de 0,004 duty/tick? Cum arată tranziția dacă limita nouă este 0,08 duty?</p>
$atlas_text$),
  (999692, 237, $atlas_text$0c75a23af4597df09964e01d5d5d5412$atlas_text$, $atlas_text$5c2e3547e861d999c426a7f6906443cb$atlas_text$, $atlas_text$<p><a href="https://ftcprogrammingatlas.com/node/999690">Back-calculation</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pid">Simulatorul anti-windup</a></p>$atlas_text$, $atlas_text$<h3>Cazul de la limită, calculat pe trei iterații</h3>
<p>Consideră un mecanism unidirecțional cu ieșire în [0, 1]. P, D și feedforward însumează 0,90, iar I este 0,10. Comanda brută este exact 1,00. O eroare pozitivă propune încă +0,04 în I la fiecare pas. Contează când verifici dacă există saturație.</p>
<table><thead><tr><th>Pas</th><th>Testezi comanda curentă</th><th>Testezi comanda candidat</th></tr></thead><tbody>
<tr><td>1</td><td>Excesul curent e zero. Accepți, I devine 0,14.</td><td>Candidatul 0,90 + 0,14 = 1,04 iese din interval. I rămâne 0,10.</td></tr>
<tr><td>2</td><td>Vezi excesul +0,04. Respingi, I rămâne 0,14.</td><td>Candidatul depășește din nou maximul. I rămâne 0,10.</td></tr>
<tr><td>3, eroare inversată, pas −0,02</td><td>Permiți revenirea. I devine 0,12.</td><td>Candidatul 0,98 încape. I devine 0,08.</td></tr>
</tbody></table>
<p>Indiferent de ordine, limitarea comenzii trimise actuatorului rămâne activă. Tabelul arată starea după decizie. Clasa care primește cererea și comanda deja limitată corespunde coloanei din mijloc. Când limitele sunt cunoscute înainte de comandă, poți calcula și cererea candidatului. Cu o limită externă care se schimbă, folosește valoarea observabilă din lanțul real.</p>
<p>Un pas foarte mare poate sări de la o extremă peste cealaltă. De exemplu, la o cerere curentă de −0,10 și un increment de +1,20, testul comenzii curente vede o corecție spre interior, iar candidatul ajunge la 1,10. Dacă folosești interval fix și vrei să păstrezi partea utilă a pasului, o variantă distinctă acceptă cel mult +1,10, până la limita superioară. Protecția pentru pauze lungi și alegerea pasului contează înaintea oricărei astfel de reguli.</p>
<p><strong>Exersează.</strong> Repetă primele două rânduri pentru o comandă inițială exact 0 și increment −0,04. Ce se schimbă în al treilea rând dacă incrementul devine +0,02?</p>
$atlas_text$);

do $apply$
declare
  item record;
  g_body text;
  t_body text;
  g_anchor text;
  t_anchor text;
  doc_url constant text := 'https://www.mathworks.com/help/simulink/slref/anti-windup-control-using-a-pid-controller.html';
  doc_title constant text := 'MathWorks · Anti-windup, tracking și feedforward';
begin
  for item in select * from audit_anti_windup_patch order by public_id loop
    select content into strict g_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict t_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_node_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    g_anchor := item.anchor;
    t_anchor := case when item.public_id=999487 then item.anchor
      else substring(t_body from '(<p><a href="[^"]+">[^<]+</a> · <a href="https://ftcprogrammingatlas\.com/study-library\.html[^\n]+</p>)[[:space:]]*$')
    end;

    if md5(g_body) is distinct from item.global_md5 or md5(t_body) is distinct from item.team_md5
       or cardinality(string_to_array(g_body,g_anchor)) is distinct from 2
       or cardinality(string_to_array(t_body,t_anchor)) is distinct from 2 then
      raise exception 'Lesson % changed since audit snapshot or anchor missing',item.public_id;
    end if;

    g_body := replace(g_body,g_anchor,item.chapter||g_anchor);
    t_body := replace(t_body,t_anchor,item.chapter||t_anchor);

    if item.public_id=999692 then
      if cardinality(string_to_array(g_body,'<0\)')) is distinct from 4
         or cardinality(string_to_array(t_body,'<0\)')) is distinct from 4 then
        raise exception 'Unexpected raw inequality syntax';
      end if;
      g_body := replace(replace(g_body,'<0\)','&lt;0\)'),'>0\)','&gt;0\)');
      t_body := replace(replace(t_body,'<0\)','&lt;0\)'),'>0\)','&gt;0\)');
    end if;

    if item.public_id=999487 then
      g_body := replace(g_body,' Nu este tuning pentru robotul vostru.','');
      t_body := replace(t_body,' Nu este tuning pentru robotul vostru.','');
    end if;

    if item.public_id in (999487,999690) then
      insert into public.atlas_document_references(project_id,node_scope,public_node_id,title,url,source_type)
      select 'ftc-main','public',item.public_id,doc_title,doc_url,'docs'
      where not exists (
        select 1 from public.atlas_document_references
        where project_id='ftc-main' and node_scope='public' and public_node_id=item.public_id and url=doc_url
      );

      insert into public.atlas_document_references(project_id,node_scope,team_id,team_node_id,title,url,source_type)
      select 'ftc-main','team',1,item.team_node_id,doc_title,doc_url,'docs'
      where not exists (
        select 1 from public.atlas_document_references
        where project_id='ftc-main' and node_scope='team' and team_id=1 and team_node_id=item.team_node_id and url=doc_url
      );
    end if;

    update public.atlas_nodes set content=g_body where project_id='ftc-main' and id=item.public_id;
    update public.atlas_team_nodes set content=t_body,
      source_snapshot=public.atlas_public_source_snapshot('ftc-main',item.public_id)
      where project_id='ftc-main' and team_id=1 and id=item.team_node_id;
  end loop;
end
$apply$;

commit;

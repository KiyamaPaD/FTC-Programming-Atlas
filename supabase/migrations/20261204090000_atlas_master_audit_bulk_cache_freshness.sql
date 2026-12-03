-- Atlas audit: two-hub bulk caching and acquisition freshness.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_bulk_freshness_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_bulk_freshness_patches values
(999491, 35, $atlas_text$637bc59d3fcbb1d0b125922e6ab80f27$atlas_text$, $atlas_text$49b03bcfff7bd31dd01de43c9d1be9b5$atlas_text$, 1, $atlas_text$<h2>4. Snapshot coerent</h2>$atlas_text$, $atlas_text$<h3>Urmărește achiziția fiecărui Hub, nu ordinea apelurilor Java</h3>
<p>Imaginează-ți două encodere pe Hub-uri diferite. La fiecare iterație, programul cere din nou poziția fiecăruia. În MANUAL, <code>clearBulkCache()</code> invalidează pachetul reținut de Hub-ul respectiv. Prima citire eligibilă care urmează cere un pachet nou. Dacă uiți să invalidezi cache-ul la Hub B, apelul de poziție poate continua să întoarcă datele vechi fără să facă o achiziție nouă. Între timp, datele de la Hub A se actualizează.</p>
<p>Presupune o buclă simulată la 20 ms. Ambele Hub-uri au citit la 60 ms, apoi omitem invalidarea pentru B la 80, 100, 120 și 140 ms. În tabel, fiecare achiziție nouă este considerată instantanee. Momentele sunt alese pentru a putea urmări problema cu creionul.</p>
<table><thead><tr><th>Iterația (ms)</th><th>Ultima achiziție A (ms)</th><th>Ultima achiziție B (ms)</th><th>Vârsta probei B (ms)</th></tr></thead><tbody>
<tr><td>80</td><td>80</td><td>60</td><td>20</td></tr>
<tr><td>100</td><td>100</td><td>60</td><td>40</td></tr>
<tr><td>120</td><td>120</td><td>60</td><td>60</td></tr>
<tr><td>140</td><td>140</td><td>60</td><td>80</td></tr>
<tr><td>160</td><td>160</td><td>160</td><td>0</td></tr>
</tbody></table>
<p>Dacă encoderele măsoară două roți care merg înainte cu aceeași viteză, poziția de pe A crește, iar poziția citită de pe B pare să stea pe loc. Un algoritm de odometrie poate interpreta diferența ca o rotație. Când B se actualizează la 160 ms, diferența poate să dispară brusc. Pentru a localiza cauza, separă în log indicele iterației de numărul achiziției de date al fiecărui Hub. Un indice nou de iterație nu implică o achiziție nouă.</p>
<p>În exemplul Java <code>BulkCacheManual</code>, o singură fază de citire invalidează cache-ul fiecărui Hub și citește intrările înainte să le distribuie. Pentru diagnostic, asociază fiecărui grup de citiri Hub-ul și momentul software al cererii, dacă știi că datele provin dintr-o achiziție nouă. Dacă API-ul expune doar citirea software și nu poți stabili că proba e nouă, păstrează explicit incertitudinea. Trimiterea cererilor în aceeași iterație nu dovedește simultaneitate la nivel hardware.</p>
<p><strong>Exersează.</strong> Dacă omiți invalidarea la A și la B, ar mai vedea odometria rotația falsă din exemplu? Ce date ar lipsi în continuare? Ce se vede în log la repaus și cum confirmi că ambele capturi continuă să se actualizeze?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=bulk-cache-freshness">Simulează omisiunea invalidării pe un singur Hub</a> · <a href="https://ftcprogrammingatlas.com/node/999492">Calculează când proba a devenit prea veche</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/Hardware/10.2.0/com/qualcomm/hardware/lynx/LynxModule.BulkCachingMode.html">FTC Hardware 10.2.0 · BulkCachingMode</a></p>
<h2>4. Snapshot coerent</h2>$atlas_text$, $atlas_text$<h3>Urmărește achiziția fiecărui Hub, nu ordinea apelurilor Java</h3>
<p>Imaginează-ți două encodere pe Hub-uri diferite. La fiecare iterație, programul cere din nou poziția fiecăruia. În MANUAL, <code>clearBulkCache()</code> invalidează pachetul reținut de Hub-ul respectiv. Prima citire eligibilă care urmează cere un pachet nou. Dacă uiți să invalidezi cache-ul la Hub B, apelul de poziție poate continua să întoarcă datele vechi fără să facă o achiziție nouă. Între timp, datele de la Hub A se actualizează.</p>
<p>Presupune o buclă simulată la 20 ms. Ambele Hub-uri au citit la 60 ms, apoi omitem invalidarea pentru B la 80, 100, 120 și 140 ms. În tabel, fiecare achiziție nouă este considerată instantanee. Momentele sunt alese pentru a putea urmări problema cu creionul.</p>
<table><thead><tr><th>Iterația (ms)</th><th>Ultima achiziție A (ms)</th><th>Ultima achiziție B (ms)</th><th>Vârsta probei B (ms)</th></tr></thead><tbody>
<tr><td>80</td><td>80</td><td>60</td><td>20</td></tr>
<tr><td>100</td><td>100</td><td>60</td><td>40</td></tr>
<tr><td>120</td><td>120</td><td>60</td><td>60</td></tr>
<tr><td>140</td><td>140</td><td>60</td><td>80</td></tr>
<tr><td>160</td><td>160</td><td>160</td><td>0</td></tr>
</tbody></table>
<p>Dacă encoderele măsoară două roți care merg înainte cu aceeași viteză, poziția de pe A crește, iar poziția citită de pe B pare să stea pe loc. Un algoritm de odometrie poate interpreta diferența ca o rotație. Când B se actualizează la 160 ms, diferența poate să dispară brusc. Pentru a localiza cauza, separă în log indicele iterației de numărul achiziției de date al fiecărui Hub. Un indice nou de iterație nu implică o achiziție nouă.</p>
<p>În exemplul Java <code>BulkCacheManual</code>, o singură fază de citire invalidează cache-ul fiecărui Hub și citește intrările înainte să le distribuie. Pentru diagnostic, asociază fiecărui grup de citiri Hub-ul și momentul software al cererii, dacă știi că datele provin dintr-o achiziție nouă. Dacă API-ul expune doar citirea software și nu poți stabili că proba e nouă, păstrează explicit incertitudinea. Trimiterea cererilor în aceeași iterație nu dovedește simultaneitate la nivel hardware.</p>
<p><strong>Exersează.</strong> Dacă omiți invalidarea la A și la B, ar mai vedea odometria rotația falsă din exemplu? Ce date ar lipsi în continuare? Ce se vede în log la repaus și cum confirmi că ambele capturi continuă să se actualizeze?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=bulk-cache-freshness&amp;team=1">Simulează omisiunea invalidării pe un singur Hub</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-36">Calculează când proba a devenit prea veche</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/Hardware/10.2.0/com/qualcomm/hardware/lynx/LynxModule.BulkCachingMode.html">FTC Hardware 10.2.0 · BulkCachingMode</a></p>
<h2>4. Snapshot coerent</h2>$atlas_text$),
(999492, 36, $atlas_text$ca0048ef6f3ed83c34419133284bd0c2$atlas_text$, $atlas_text$de11672e4e913430f082d06299699668$atlas_text$, 1, $atlas_text$<h2>4. Plausibility</h2>$atlas_text$, $atlas_text$<h3>Calculează vârsta din achiziție, nu din recitirea valorii</h3>
<p>Un encoder aflat în repaus poate întoarce azi aceeași valoare ca acum o secundă, deși a fost citit din nou. Un encoder în mișcare poate întoarce și el aceeași valoare dacă citești un pachet păstrat în cache. Numărul nu distinge situațiile. Ai nevoie de două informații separate: valoarea probei și momentul în care a fost obținută.</p>
<p>Folosind același ceas monotonic, notăm cu \(t_{\mathrm{acq}}\) timpul achiziției și cu \(t_{\mathrm{now}}\) timpul la care decizi dacă folosești proba. Diferența lor este vârsta \(a\). Într-o politică simplă, accepți vârste între zero și limita \(T_{\max}\), inclusiv.</p>
\[
a=t_{\mathrm{now}}-t_{\mathrm{acq}},\qquad 0\le a\le T_{\max}.
\]
<p>În exemplul cu pachetul obținut la 60 ms, la 100 ms ai vârsta de 40 ms, iar la 120 ms ai 60 ms. Cu limita la 40 ms, proba este încă acceptată la 100 ms și expirată la 120 ms. Dacă îi schimbi timestamp-ul la 120 ms doar fiindcă ai recitit-o atunci, raportezi artificial o vârstă de zero. În <code>FreshDouble</code>, transmite la <code>update</code> timpul probei noi atunci când achiziția este confirmată. Reutilizarea aceleiași observații păstrează timpul ei original.</p>
<h3>Alege limita din eroarea pe care o accepți</h3>
<p>Dacă robotul se poate deplasa cu cel mult \(v_{\max}\), deplasarea posibilă în timpul \(a\) este cel mult \(v_{\max}a\). Rezultă fiindcă distanța este acumularea vitezei pe acel interval. Dacă accepți cel mult \(\Delta x_{\max}\) metri de deplasare neobservată, o limită simplă pentru această sursă de eroare este:</p>
\[
T_{\max}=\frac{\Delta x_{\max}}{v_{\max}},\qquad v_{\max}>0.
\]
<p>Cu un buget de 6 cm și o viteză maximă de 1,5 m/s, obții \(0{,}06/1{,}5=0{,}04\,\mathrm s\), adică 40 ms. Calculul acoperă numai deplasarea posibilă pe durata întârzierii. Erorile de măsurare, alunecarea și orientarea au bugete proprii. Dacă momentul achiziției este necunoscut, vârsta reală nu se poate determina prin simpla diferență dintre două apeluri software.</p>
<p><strong>Exersează.</strong> Ce limită obții dacă robotul poate ajunge la 3 m/s cu același buget? Dacă două probe noi au poziții egale, dar momente de achiziție diferite, ce vârstă folosești la validarea celei mai recente?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=bulk-cache-freshness">Compară pragul ales cu vârsta probei</a> · <a href="https://ftcprogrammingatlas.com/node/999491">Vezi cum o recitire Lynx poate reutiliza pachetul vechi</a> · <a href="https://docs.oracle.com/javase/8/docs/api/java/lang/System.html#nanoTime--">Java · System.nanoTime</a></p>
<h2>4. Plausibility</h2>$atlas_text$, $atlas_text$<h3>Calculează vârsta din achiziție, nu din recitirea valorii</h3>
<p>Un encoder aflat în repaus poate întoarce azi aceeași valoare ca acum o secundă, deși a fost citit din nou. Un encoder în mișcare poate întoarce și el aceeași valoare dacă citești un pachet păstrat în cache. Numărul nu distinge situațiile. Ai nevoie de două informații separate: valoarea probei și momentul în care a fost obținută.</p>
<p>Folosind același ceas monotonic, notăm cu \(t_{\mathrm{acq}}\) timpul achiziției și cu \(t_{\mathrm{now}}\) timpul la care decizi dacă folosești proba. Diferența lor este vârsta \(a\). Într-o politică simplă, accepți vârste între zero și limita \(T_{\max}\), inclusiv.</p>
\[
a=t_{\mathrm{now}}-t_{\mathrm{acq}},\qquad 0\le a\le T_{\max}.
\]
<p>În exemplul cu pachetul obținut la 60 ms, la 100 ms ai vârsta de 40 ms, iar la 120 ms ai 60 ms. Cu limita la 40 ms, proba este încă acceptată la 100 ms și expirată la 120 ms. Dacă îi schimbi timestamp-ul la 120 ms doar fiindcă ai recitit-o atunci, raportezi artificial o vârstă de zero. În <code>FreshDouble</code>, transmite la <code>update</code> timpul probei noi atunci când achiziția este confirmată. Reutilizarea aceleiași observații păstrează timpul ei original.</p>
<h3>Alege limita din eroarea pe care o accepți</h3>
<p>Dacă robotul se poate deplasa cu cel mult \(v_{\max}\), deplasarea posibilă în timpul \(a\) este cel mult \(v_{\max}a\). Rezultă fiindcă distanța este acumularea vitezei pe acel interval. Dacă accepți cel mult \(\Delta x_{\max}\) metri de deplasare neobservată, o limită simplă pentru această sursă de eroare este:</p>
\[
T_{\max}=\frac{\Delta x_{\max}}{v_{\max}},\qquad v_{\max}>0.
\]
<p>Cu un buget de 6 cm și o viteză maximă de 1,5 m/s, obții \(0{,}06/1{,}5=0{,}04\,\mathrm s\), adică 40 ms. Calculul acoperă numai deplasarea posibilă pe durata întârzierii. Erorile de măsurare, alunecarea și orientarea au bugete proprii. Dacă momentul achiziției este necunoscut, vârsta reală nu se poate determina prin simpla diferență dintre două apeluri software.</p>
<p><strong>Exersează.</strong> Ce limită obții dacă robotul poate ajunge la 3 m/s cu același buget? Dacă două probe noi au poziții egale, dar momente de achiziție diferite, ce vârstă folosești la validarea celei mai recente?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=bulk-cache-freshness&amp;team=1">Compară pragul ales cu vârsta probei</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-35">Vezi cum o recitire Lynx poate reutiliza pachetul vechi</a> · <a href="https://docs.oracle.com/javase/8/docs/api/java/lang/System.html#nanoTime--">Java · System.nanoTime</a></p>
<h2>4. Plausibility</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_bulk_freshness_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_bulk_freshness_patches where public_id=item.public_id order by ordinal loop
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

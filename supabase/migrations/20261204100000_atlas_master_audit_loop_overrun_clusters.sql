-- Atlas audit: loop overrun clustering and experimental comparisons.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_loop_clusters_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_loop_clusters_patches values
(999494, 38, $atlas_text$41517ffc798a483bd71c750a6984ff90$atlas_text$, $atlas_text$ca9cd4bb2dbdfa1cedac53c1fe10c343$atlas_text$, 1, $atlas_text$<h2>5. CSV și timestamps</h2>$atlas_text$, $atlas_text$<h3>Compară cadența buclei în A/B/A cu pragul ales înainte de test</h3>
<p>Să presupunem că vrei să afli dacă afișarea mai rară a telemetriei reduce grupurile de întârzieri. A1 și A2 folosesc setarea inițială, iar B o schimbă. Fixează înainte de test traseul sau sarcina, măsurătorile colectate, durata probei și bugetul perioadei. Schimbă numai setarea testată. Numără și raportează eventualele probe de timp pierdute de instrumentare. Lipsa unui eșantion din log îți poate întrerupe chiar seria pe care vrei s-o măsori.</p>
<p>Pentru fiecare rulare, păstrează numărul de perioade, media, p95, maximul, procentul de depășiri și cea mai lungă serie de depășiri. În exemplele de aici, p95 folosește rangul superior \(j=\lceil 0{,}95N\rceil\) din lista ordonată crescător, unde \(N\) este numărul de perioade. Cu 100 de probe citești a 95-a valoare. Declară convenția în raport, fiindcă alte instrumente pot interpola între valori. Calculează p95 după probă, pe o copie a duratelor. Păstrează secvența originală pentru calculul seriilor.</p>
<table><thead><tr><th>Rulare demonstrativă</th><th>Media</th><th>p95</th><th>Maxim</th><th>Peste 20 ms</th><th>Serie maximă</th></tr></thead><tbody>
<tr><td>A1</td><td>8,8 ms</td><td>8 ms</td><td>28 ms</td><td>4/100</td><td>4</td></tr>
<tr><td>B</td><td>8,8 ms</td><td>8 ms</td><td>28 ms</td><td>4/100</td><td>1</td></tr>
<tr><td>A2</td><td>8,8 ms</td><td>8 ms</td><td>28 ms</td><td>4/100</td><td>4</td></tr>
</tbody></table>
<p>Tabelul este sintetic. În acest exemplu, B a schimbat doar gruparea, deși toate valorile agregate din primele coloane coincid. În date reale, repetă probele și compară valorile <em>pe rulare</em>, cu aceeași definiție a unei depășiri. Nu trata o sută de perioade dintr-o singură rulare drept o sută de repetări independente ale experimentului. Rezumă rezultatele pe blocurile A1, B și A2. Dacă A2 reproduce deja rezultatul lui B, ai un motiv să verifici efecte de ordine, precum încălzirea sau modificări în sarcină, înainte de a atribui rezultatul setării.</p>
<p>Un set minim de coloane pentru această probă este <code>run_id,block,loop_index,elapsed_ms,period_ms,missing_samples</code>. Pentru un grafic care compară gruparea, păstrează aceeași scară de timp și același buget în toate rulările. Dacă vrei să corelezi o depășire cu telemetria, loghează separat când a fost programată actualizarea, cu același ceas.</p>
<p><strong>Exersează.</strong> Ce concluzie ai trage dacă p95 scade în B, dar seria maximă crește? De ce un fișier care conține doar perioadele sortate nu este suficient pentru această analiză?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=loop-overrun-clusters">Vezi ce pierde un rezumat fără ordinea probelor</a> · <a href="https://ftcprogrammingatlas.com/node/999524">Măsoară perioada și seria de depășiri</a> · <a href="https://itl.nist.gov/div898/handbook/prc/section2/prc262.htm">NIST · Ranguri și percentile</a></p>
<h2>5. CSV și timestamps</h2>$atlas_text$, $atlas_text$<h3>Compară cadența buclei în A/B/A cu pragul ales înainte de test</h3>
<p>Să presupunem că vrei să afli dacă afișarea mai rară a telemetriei reduce grupurile de întârzieri. A1 și A2 folosesc setarea inițială, iar B o schimbă. Fixează înainte de test traseul sau sarcina, măsurătorile colectate, durata probei și bugetul perioadei. Schimbă numai setarea testată. Numără și raportează eventualele probe de timp pierdute de instrumentare. Lipsa unui eșantion din log îți poate întrerupe chiar seria pe care vrei s-o măsori.</p>
<p>Pentru fiecare rulare, păstrează numărul de perioade, media, p95, maximul, procentul de depășiri și cea mai lungă serie de depășiri. În exemplele de aici, p95 folosește rangul superior \(j=\lceil 0{,}95N\rceil\) din lista ordonată crescător, unde \(N\) este numărul de perioade. Cu 100 de probe citești a 95-a valoare. Declară convenția în raport, fiindcă alte instrumente pot interpola între valori. Calculează p95 după probă, pe o copie a duratelor. Păstrează secvența originală pentru calculul seriilor.</p>
<table><thead><tr><th>Rulare demonstrativă</th><th>Media</th><th>p95</th><th>Maxim</th><th>Peste 20 ms</th><th>Serie maximă</th></tr></thead><tbody>
<tr><td>A1</td><td>8,8 ms</td><td>8 ms</td><td>28 ms</td><td>4/100</td><td>4</td></tr>
<tr><td>B</td><td>8,8 ms</td><td>8 ms</td><td>28 ms</td><td>4/100</td><td>1</td></tr>
<tr><td>A2</td><td>8,8 ms</td><td>8 ms</td><td>28 ms</td><td>4/100</td><td>4</td></tr>
</tbody></table>
<p>Tabelul este sintetic. În acest exemplu, B a schimbat doar gruparea, deși toate valorile agregate din primele coloane coincid. În date reale, repetă probele și compară valorile <em>pe rulare</em>, cu aceeași definiție a unei depășiri. Nu trata o sută de perioade dintr-o singură rulare drept o sută de repetări independente ale experimentului. Rezumă rezultatele pe blocurile A1, B și A2. Dacă A2 reproduce deja rezultatul lui B, ai un motiv să verifici efecte de ordine, precum încălzirea sau modificări în sarcină, înainte de a atribui rezultatul setării.</p>
<p>Un set minim de coloane pentru această probă este <code>run_id,block,loop_index,elapsed_ms,period_ms,missing_samples</code>. Pentru un grafic care compară gruparea, păstrează aceeași scară de timp și același buget în toate rulările. Dacă vrei să corelezi o depășire cu telemetria, loghează separat când a fost programată actualizarea, cu același ceas.</p>
<p><strong>Exersează.</strong> Ce concluzie ai trage dacă p95 scade în B, dar seria maximă crește? De ce un fișier care conține doar perioadele sortate nu este suficient pentru această analiză?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=loop-overrun-clusters&amp;team=1">Vezi ce pierde un rezumat fără ordinea probelor</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-70">Măsoară perioada și seria de depășiri</a> · <a href="https://itl.nist.gov/div898/handbook/prc/section2/prc262.htm">NIST · Ranguri și percentile</a></p>
<h2>5. CSV și timestamps</h2>$atlas_text$),
(999524, 70, $atlas_text$5b9df05010af88983a89ee6c7b8305e4$atlas_text$, $atlas_text$da7645359c2bc3e61d2623e3aefed541$atlas_text$, 1, $atlas_text$<h2>4. I/O</h2>$atlas_text$, $atlas_text$<h3>Patru întârzieri separate și patru întârzieri la rând</h3>
<p>În două loguri ai 96 de perioade de 8 ms și patru perioade de 28 ms. În primul, perioadele lente sunt repartizate în timp. În al doilea apar una după alta. Media este 8,8 ms în ambele. Dacă sortezi duratele, obții exact aceeași listă, așa că și maximul și toate percentilele coincid. Din aceste statistici nu poți reconstrui ordinea în care a mers bucla.</p>
<p>Calculează perioada \(\Delta t_k\) dintre începutul iterației anterioare și începutul celei cu indicele \(k\). Alege un buget \(T\) care are sens pentru experiment. Numim depășire cazul \(\Delta t_k>T\), deci un interval egal cu bugetul este acceptat. La fiecare depășire mărești cu unu contorul \(r\) al seriei curente. La primul interval acceptat revii la zero. \(r_{\max}\) este cea mai mare valoare observată a contorului.</p>
\[
\Delta t_k=t_k-t_{k-1},\qquad
r_k=
\begin{cases}
r_{k-1}+1,&amp;\Delta t_k>T,\\
0,&amp;\Delta t_k\le T .
\end{cases}
\]
<p>Cu un buget de 20 ms, ambele rulări au patru depășiri. În prima, cea mai lungă serie are o singură depășire. În a doua, patru perioade consecutive de 28 ms ocupă în total 112 ms. Există în continuare începuturi de iterație în acea fereastră, dar actualizările vin la distanță de 28 ms între ele. Dacă bucla urmărește o referință care se schimbă rapid, această succesiune persistă mai mult decât un singur interval lent.</p>
<p>În Java, citește <code>System.nanoTime()</code> în același punct la începutul fiecărei iterații. După prima citire, care fixează reperul, calculează diferența înaintea conversiei în milisecunde. Verifică depășirea și actualizează <code>longestOverrunStreak</code> cu <code>Math.max(longestOverrunStreak, currentStreak)</code>. Salvează și secvența de diferențe într-un buffer finit. Pentru diagnostic, o poți alinia ulterior cu începutul lucrului lent, de exemplu o citire hardware sau o operație de logare. Perioadele singure arată când apare problema, iar instrumentarea pe secțiuni ajută să verifici cauza.</p>
<p><strong>Exersează.</strong> Ce se întâmplă cu numărul de depășiri dacă ridici bugetul la 28 ms? Dacă adaugi o perioadă de 8 ms între a doua și a treia depășire grupată, ce se schimbă în seria maximă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=loop-overrun-clusters">Compară ordinea acelorași 100 de perioade</a> · <a href="https://ftcprogrammingatlas.com/node/999494">Compară configurații în probe A/B/A</a> · <a href="https://docs.oracle.com/en/java/javase/26/docs/api/java.base/java/lang/System.html#nanoTime()">Oracle · System.nanoTime</a></p>
<h2>4. I/O</h2>$atlas_text$, $atlas_text$<h3>Patru întârzieri separate și patru întârzieri la rând</h3>
<p>În două loguri ai 96 de perioade de 8 ms și patru perioade de 28 ms. În primul, perioadele lente sunt repartizate în timp. În al doilea apar una după alta. Media este 8,8 ms în ambele. Dacă sortezi duratele, obții exact aceeași listă, așa că și maximul și toate percentilele coincid. Din aceste statistici nu poți reconstrui ordinea în care a mers bucla.</p>
<p>Calculează perioada \(\Delta t_k\) dintre începutul iterației anterioare și începutul celei cu indicele \(k\). Alege un buget \(T\) care are sens pentru experiment. Numim depășire cazul \(\Delta t_k>T\), deci un interval egal cu bugetul este acceptat. La fiecare depășire mărești cu unu contorul \(r\) al seriei curente. La primul interval acceptat revii la zero. \(r_{\max}\) este cea mai mare valoare observată a contorului.</p>
\[
\Delta t_k=t_k-t_{k-1},\qquad
r_k=
\begin{cases}
r_{k-1}+1,&amp;\Delta t_k>T,\\
0,&amp;\Delta t_k\le T .
\end{cases}
\]
<p>Cu un buget de 20 ms, ambele rulări au patru depășiri. În prima, cea mai lungă serie are o singură depășire. În a doua, patru perioade consecutive de 28 ms ocupă în total 112 ms. Există în continuare începuturi de iterație în acea fereastră, dar actualizările vin la distanță de 28 ms între ele. Dacă bucla urmărește o referință care se schimbă rapid, această succesiune persistă mai mult decât un singur interval lent.</p>
<p>În Java, citește <code>System.nanoTime()</code> în același punct la începutul fiecărei iterații. După prima citire, care fixează reperul, calculează diferența înaintea conversiei în milisecunde. Verifică depășirea și actualizează <code>longestOverrunStreak</code> cu <code>Math.max(longestOverrunStreak, currentStreak)</code>. Salvează și secvența de diferențe într-un buffer finit. Pentru diagnostic, o poți alinia ulterior cu începutul lucrului lent, de exemplu o citire hardware sau o operație de logare. Perioadele singure arată când apare problema, iar instrumentarea pe secțiuni ajută să verifici cauza.</p>
<p><strong>Exersează.</strong> Ce se întâmplă cu numărul de depășiri dacă ridici bugetul la 28 ms? Dacă adaugi o perioadă de 8 ms între a doua și a treia depășire grupată, ce se schimbă în seria maximă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=loop-overrun-clusters&amp;team=1">Compară ordinea acelorași 100 de perioade</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-38">Compară configurații în probe A/B/A</a> · <a href="https://docs.oracle.com/en/java/javase/26/docs/api/java.base/java/lang/System.html#nanoTime()">Oracle · System.nanoTime</a></p>
<h2>4. I/O</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_loop_clusters_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_loop_clusters_patches where public_id=item.public_id order by ordinal loop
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

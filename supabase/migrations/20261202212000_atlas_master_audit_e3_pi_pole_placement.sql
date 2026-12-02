-- Master audit E3/05. Connect measured step metrics to PI pole placement.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_pi_poles_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_pi_poles_patches values
  (999495, 40, $atlas_text$f8b54d7f9547d1d400073d1642d03bd2$atlas_text$, $atlas_text$98e5ba27410417c23243c46f6a421247$atlas_text$, 1, $atlas_text$<h2>Repeatable step target</h2>$atlas_text$, $atlas_text$<h3>Calculează indicatorii din aceleași șase probe</h3>
<p>Un log ipotetic începe la 1.000 TPS și are ținta finală de 1.500 TPS. Notează progresul normalizat \(q=(y-1000)/500\). Eticheta „10%” corespunde vitezei 1.050 TPS, iar „90%” vitezei 1.450 TPS. Niciuna nu apare exact în log. Putem aproxima momentul trecerii presupunând că viteza variază liniar între cele două citiri care încadrează fiecare prag.</p>
<table><thead><tr><th>Timp (s)</th><th>Viteză (TPS)</th><th>Progres q</th></tr></thead><tbody>
<tr><td>0,000</td><td>1.000</td><td>0,00</td></tr>
<tr><td>0,070</td><td>1.100</td><td>0,20</td></tr>
<tr><td>0,250</td><td>1.400</td><td>0,80</td></tr>
<tr><td>0,400</td><td>1.550</td><td>1,10</td></tr>
<tr><td>0,500</td><td>1.490</td><td>0,98</td></tr>
<tr><td>0,625</td><td>1.505</td><td>1,01</td></tr>
</tbody></table>
<p>Pragul de 10% este la jumătatea segmentului dintre primele două probe, la 0,035 s. Pragul de 90% este la o treime din segmentul 0,80 → 1,10, deci la \(0{,}250+(0{,}400-0{,}250)/3=0{,}300\) s. Rise time este \(0{,}300-0{,}035=0{,}265\) s. Vârful observat are \(q=1{,}10\), adică o depășire de 50 TPS sau 10% din treapta de 500 TPS. Un vârf între două probe poate fi ratat.</p>
<p>Pentru banda de ±30 TPS, proba de la 0,400 s este în exterior. Prima probă din banda de după vârf este la 0,500 s. La 0,625 s ai trecut hold-ul de 0,125 s pentru perechea de probe observate, iar trackerul raportează 0,500 s ca intrare confirmată. Cu un log atât de rar, raportează frecvența neregulată și tratează rezultatul drept estimare din probe. Dacă apare o ieșire ulterioară, confirmarea se invalidează.</p>
<p>În Java, <code>riseTime()</code> folosește interpolarea pentru pragurile de 10% și 90%. <code>overshootPercent()</code> folosește vârful eșantionat. <code>getSettleTime()</code> folosește prima mostră din banda care a trecut hold-ul până în momentul citirii. Aceste măsurători au surse diferite de eroare, chiar dacă pornesc din același fișier CSV.</p>
<p><strong>Exersează.</strong> Dacă lipsește proba de la 0,400 s, ce vârf mai poți observa și ce se întâmplă cu estimarea timpului de creștere? Dacă prima probă a fost deja la 1.100 TPS, ce prag trebuie marcat ca necunoscut?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999627">Vezi cum aceiași poli pot produce o altă depășire</a></p>
<h2>Repeatable step target</h2>$atlas_text$, $atlas_text$<h3>Calculează indicatorii din aceleași șase probe</h3>
<p>Un log ipotetic începe la 1.000 TPS și are ținta finală de 1.500 TPS. Notează progresul normalizat \(q=(y-1000)/500\). Eticheta „10%” corespunde vitezei 1.050 TPS, iar „90%” vitezei 1.450 TPS. Niciuna nu apare exact în log. Putem aproxima momentul trecerii presupunând că viteza variază liniar între cele două citiri care încadrează fiecare prag.</p>
<table><thead><tr><th>Timp (s)</th><th>Viteză (TPS)</th><th>Progres q</th></tr></thead><tbody>
<tr><td>0,000</td><td>1.000</td><td>0,00</td></tr>
<tr><td>0,070</td><td>1.100</td><td>0,20</td></tr>
<tr><td>0,250</td><td>1.400</td><td>0,80</td></tr>
<tr><td>0,400</td><td>1.550</td><td>1,10</td></tr>
<tr><td>0,500</td><td>1.490</td><td>0,98</td></tr>
<tr><td>0,625</td><td>1.505</td><td>1,01</td></tr>
</tbody></table>
<p>Pragul de 10% este la jumătatea segmentului dintre primele două probe, la 0,035 s. Pragul de 90% este la o treime din segmentul 0,80 → 1,10, deci la \(0{,}250+(0{,}400-0{,}250)/3=0{,}300\) s. Rise time este \(0{,}300-0{,}035=0{,}265\) s. Vârful observat are \(q=1{,}10\), adică o depășire de 50 TPS sau 10% din treapta de 500 TPS. Un vârf între două probe poate fi ratat.</p>
<p>Pentru banda de ±30 TPS, proba de la 0,400 s este în exterior. Prima probă din banda de după vârf este la 0,500 s. La 0,625 s ai trecut hold-ul de 0,125 s pentru perechea de probe observate, iar trackerul raportează 0,500 s ca intrare confirmată. Cu un log atât de rar, raportează frecvența neregulată și tratează rezultatul drept estimare din probe. Dacă apare o ieșire ulterioară, confirmarea se invalidează.</p>
<p>În Java, <code>riseTime()</code> folosește interpolarea pentru pragurile de 10% și 90%. <code>overshootPercent()</code> folosește vârful eșantionat. <code>getSettleTime()</code> folosește prima mostră din banda care a trecut hold-ul până în momentul citirii. Aceste măsurători au surse diferite de eroare, chiar dacă pornesc din același fișier CSV.</p>
<p><strong>Exersează.</strong> Dacă lipsește proba de la 0,400 s, ce vârf mai poți observa și ce se întâmplă cu estimarea timpului de creștere? Dacă prima probă a fost deja la 1.100 TPS, ce prag trebuie marcat ca necunoscut?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-172">Vezi cum aceiași poli pot produce o altă depășire</a></p>
<h2>Repeatable step target</h2>$atlas_text$),
  (999627, 172, $atlas_text$1a8b1f8e0e377132c3892ceebd634286$atlas_text$, $atlas_text$8fb5f377310989d4b319afb9cc81f335$atlas_text$, 2, $atlas_text$<h3>Prerechizitul pentru polinomul caracteristic</h3>$atlas_text$, $atlas_text$<h3>Două răspunsuri la treaptă cu aceiași poli</h3>
<p>Imaginează-ți două regulatoare cu același P și același I. La primul, ținta nouă trece doar prin PI. La al doilea, ținta nouă schimbă și feedforward-ul. Ambele au același motor și aceiași doi poli în ecuația buclei. La chiar prima iterație, feedforward-ul îi dă motorului o tensiune mai mare și îl pornește cu o pantă diferită. Aici se desparte forma celor două răspunsuri.</p>
<p>Luăm modelul de mai sus, cu \(T=0{,}5\,\mathrm{s}\), \(g=2\) unități de viteză/V, \(k_P=1\) și \(k_I=2\) în unitățile modelului. Pornim din repaus, cu integratorul zero și o treaptă de referință de la 0 la 1 unitate de viteză. P cere imediat 1 V. Cu feedforward se mai adaugă \(1/g=0{,}5\) V. Din \(T\dot y=gU-y\), cu \(y(0)=0\), panta inițială este 4 unități de viteză pe secundă fără feedforward și 6 cu feedforward.</p>
<p>După treaptă, referința e constantă. Derivând ecuația motorului, termenul de feedforward constant dispare, iar răspunsul poate fi scris \(y(t)=1+A e^{-2t}+B e^{-4t}\). Cei doi exponențiali vin din poli. Pentru a afla ponderile \(A\) și \(B\), folosești poziția inițială pe grafic și panta pe care tocmai ai calculat-o.</p>
\[
A+B=-1,\qquad -2A-4B=\dot y(0^+)
\]
<table><thead><tr><th>Arhitectură</th><th>Panta inițială</th><th>Ponderi</th><th>Viteza pentru treapta unitară</th></tr></thead><tbody>
<tr><td>PI</td><td>4</td><td>\(A=0,\ B=-1\)</td><td>\(1-e^{-4t}\)</td></tr>
<tr><td>PI și feedforward</td><td>6</td><td>\(A=1,\ B=-2\)</td><td>\(1+e^{-2t}-2e^{-4t}\)</td></tr>
</tbody></table>
<p>Prima curbă urcă monoton. Pentru a doua, derivata devine zero când \(8e^{-4t}=2e^{-2t}\), adică la \(t=\ln(4)/2\approx0{,}693\) s. Atunci \(e^{-2t}=1/4\) și \(e^{-4t}=1/16\), deci viteza ajunge la \(1+1/4-2/16=1{,}125\). Depășirea este 12,5%, deși ambii poli sunt reali și negativi. Polii descriu modurile disponibile, iar felul în care intră comanda decide și cât se vede din fiecare.</p>
<h3>Aceeași diferență, văzută prin zerouri</h3>
<p>Cu stări inițiale nule, transformata Laplace înlocuiește integrala cu \(1/s\). Pentru varianta cu pondere \(w\) a comenzii feedforward, scrii \(U(s)=wR(s)/g+(k_P+k_I/s)(R(s)-Y(s))\), unde \(R(s)\) este referința și \(Y(s)\) viteza. Introdu această comandă în relația \((Ts+1)Y=gU\) și grupează termenii care înmulțesc \(Y\).</p>
\[
\frac{Y(s)}{R(s)}=\frac{(gk_P+w)s+gk_I}{Ts^2+(1+gk_P)s+gk_I}
\]
<p>Cu \(w=0\), numărătorul normalizat este \(4s+8=4(s+2)\), iar numitorul este \((s+2)(s+4)\). Zero-ul de la −2 anulează contribuția acelui mod în canalul referință–viteză. Dinamica internă rămâne de ordinul al doilea, iar modul poate reapărea la alte intrări sau la stări inițiale diferite. Cu \(w=1\), numărătorul devine \(6s+8\), zero-ul se mută la −4/3 și ambele moduri apar în răspunsul calculat.</p>
<p><strong>Leagă rezultatul de cod.</strong> Dacă integratorul adună <code>error * dtSeconds</code>, îl înmulțești cu <code>ki</code> ca să obții volți. Dacă stochezi chiar contribuția integrală, aduni <code>ki * error * dtSeconds</code>. Când tensiunea inițială disponibilă este sub 1,5 V în exemplul cu feedforward, panta de 6 devine nerealizabilă. Simularea liniară presupune comanda calculată în întregime. Într-un test FTC, verifică întâi modelul din date, limitele și pasul de eșantionare înainte de a interpreta diferența dintre grafic și robot.</p>
<p><strong>Verifică.</strong> Ce pantă, ponderi și depășire obții la \(w=0{,}5\)? Ce se întâmplă cu anularea dacă modelul estimat are un \(g\) ușor greșit?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pi-pole-placement">Compară cele două răspunsuri cu aceiași poli</a> · <a href="https://ftcprogrammingatlas.com/node/999495">Măsoară timpii într-un log de treaptă</a></p>
<p><a href="https://ctms.engin.umich.edu/CTMS/index.php?aux=Activities_DCmotorB">University of Michigan CTMS · PI pentru viteza motorului DC și efectul zeroului</a></p>
<h3>Prerechizitul pentru polinomul caracteristic</h3>$atlas_text$, $atlas_text$<h3>Două răspunsuri la treaptă cu aceiași poli</h3>
<p>Imaginează-ți două regulatoare cu același P și același I. La primul, ținta nouă trece doar prin PI. La al doilea, ținta nouă schimbă și feedforward-ul. Ambele au același motor și aceiași doi poli în ecuația buclei. La chiar prima iterație, feedforward-ul îi dă motorului o tensiune mai mare și îl pornește cu o pantă diferită. Aici se desparte forma celor două răspunsuri.</p>
<p>Luăm modelul de mai sus, cu \(T=0{,}5\,\mathrm{s}\), \(g=2\) unități de viteză/V, \(k_P=1\) și \(k_I=2\) în unitățile modelului. Pornim din repaus, cu integratorul zero și o treaptă de referință de la 0 la 1 unitate de viteză. P cere imediat 1 V. Cu feedforward se mai adaugă \(1/g=0{,}5\) V. Din \(T\dot y=gU-y\), cu \(y(0)=0\), panta inițială este 4 unități de viteză pe secundă fără feedforward și 6 cu feedforward.</p>
<p>După treaptă, referința e constantă. Derivând ecuația motorului, termenul de feedforward constant dispare, iar răspunsul poate fi scris \(y(t)=1+A e^{-2t}+B e^{-4t}\). Cei doi exponențiali vin din poli. Pentru a afla ponderile \(A\) și \(B\), folosești poziția inițială pe grafic și panta pe care tocmai ai calculat-o.</p>
\[
A+B=-1,\qquad -2A-4B=\dot y(0^+)
\]
<table><thead><tr><th>Arhitectură</th><th>Panta inițială</th><th>Ponderi</th><th>Viteza pentru treapta unitară</th></tr></thead><tbody>
<tr><td>PI</td><td>4</td><td>\(A=0,\ B=-1\)</td><td>\(1-e^{-4t}\)</td></tr>
<tr><td>PI și feedforward</td><td>6</td><td>\(A=1,\ B=-2\)</td><td>\(1+e^{-2t}-2e^{-4t}\)</td></tr>
</tbody></table>
<p>Prima curbă urcă monoton. Pentru a doua, derivata devine zero când \(8e^{-4t}=2e^{-2t}\), adică la \(t=\ln(4)/2\approx0{,}693\) s. Atunci \(e^{-2t}=1/4\) și \(e^{-4t}=1/16\), deci viteza ajunge la \(1+1/4-2/16=1{,}125\). Depășirea este 12,5%, deși ambii poli sunt reali și negativi. Polii descriu modurile disponibile, iar felul în care intră comanda decide și cât se vede din fiecare.</p>
<h3>Aceeași diferență, văzută prin zerouri</h3>
<p>Cu stări inițiale nule, transformata Laplace înlocuiește integrala cu \(1/s\). Pentru varianta cu pondere \(w\) a comenzii feedforward, scrii \(U(s)=wR(s)/g+(k_P+k_I/s)(R(s)-Y(s))\), unde \(R(s)\) este referința și \(Y(s)\) viteza. Introdu această comandă în relația \((Ts+1)Y=gU\) și grupează termenii care înmulțesc \(Y\).</p>
\[
\frac{Y(s)}{R(s)}=\frac{(gk_P+w)s+gk_I}{Ts^2+(1+gk_P)s+gk_I}
\]
<p>Cu \(w=0\), numărătorul normalizat este \(4s+8=4(s+2)\), iar numitorul este \((s+2)(s+4)\). Zero-ul de la −2 anulează contribuția acelui mod în canalul referință–viteză. Dinamica internă rămâne de ordinul al doilea, iar modul poate reapărea la alte intrări sau la stări inițiale diferite. Cu \(w=1\), numărătorul devine \(6s+8\), zero-ul se mută la −4/3 și ambele moduri apar în răspunsul calculat.</p>
<p><strong>Leagă rezultatul de cod.</strong> Dacă integratorul adună <code>error * dtSeconds</code>, îl înmulțești cu <code>ki</code> ca să obții volți. Dacă stochezi chiar contribuția integrală, aduni <code>ki * error * dtSeconds</code>. Când tensiunea inițială disponibilă este sub 1,5 V în exemplul cu feedforward, panta de 6 devine nerealizabilă. Simularea liniară presupune comanda calculată în întregime. Într-un test FTC, verifică întâi modelul din date, limitele și pasul de eșantionare înainte de a interpreta diferența dintre grafic și robot.</p>
<p><strong>Verifică.</strong> Ce pantă, ponderi și depășire obții la \(w=0{,}5\)? Ce se întâmplă cu anularea dacă modelul estimat are un \(g\) ușor greșit?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pi-pole-placement&amp;team=1">Compară cele două răspunsuri cu aceiași poli</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-40">Măsoară timpii într-un log de treaptă</a></p>
<p><a href="https://ctms.engin.umich.edu/CTMS/index.php?aux=Activities_DCmotorB">University of Michigan CTMS · PI pentru viteza motorului DC și efectul zeroului</a></p>
<h3>Prerechizitul pentru polinomul caracteristic</h3>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_pi_poles_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_pi_poles_patches where public_id=item.public_id order by ordinal loop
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

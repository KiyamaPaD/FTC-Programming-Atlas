-- Autonomy audit: regression hypotheses in Pedro and Road Runner.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_tuning_regression_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_tuning_regression_patches values
  (999626, 171, $atlas_text$7b2c2823b59af6ffb0c5c60de71b6ca4$atlas_text$, $atlas_text$67b288809673d05455b2b57cff9316e9$atlas_text$, 1, $atlas_text$<p><a href="https://pedropathing.com/docs/pathing/tuning/foresight">$atlas_text$, $atlas_text$<h3>Ce se schimbă dacă ai estimat prea sus platoul?</h3>
<p>Imaginează-ți două rigle puse lângă același grafic de viteză. Prima se termină la platoul adevărat. A doua se termină puțin mai sus. La început, distanțele măsurate cu cele două rigle seamănă. Spre final, prima distanță se apropie de zero, iar a doua păstrează o diferență aproape constantă. După logaritm, cele două seturi de puncte nu mai au aceeași pantă.</p>
<p>Notăm cu \(K\) platoul adevărat al vitezei normalizate și cu \(T\) timpul caracteristic. Ideal folosim \(K-w(t)=Ke^{-t/T}\). Dacă alegem un platou estimat \(\widehat K=K+\varepsilon\), deficitul pe care îl măsurăm este \(\varepsilon+Ke^{-t/T}\). Putem deriva logaritmul acestui deficit acolo unde el este pozitiv:</p>
\[
\frac{\mathrm d}{\mathrm dt}\ln\!\left(\frac{\widehat K-w(t)}{w_{\mathrm{ref}}}\right)
=-\frac1T\,\frac{Ke^{-t/T}}{\varepsilon+Ke^{-t/T}}.
\]
<p>În formula de mai sus, \(w_{\mathrm{ref}}>0\) are aceeași unitate cu viteza normalizată și este constantă, astfel încât argumentul logaritmului este fără unitate. Când \(\varepsilon=0\), fracția este 1 și panta rămâne constantă. Dacă platoul este prea sus, \(\varepsilon>0\), iar fracția se micșorează spre final și logaritmul se aplatizează. Dacă platoul ales este prea jos, panta devine mai abruptă înainte ca argumentul să ajungă la zero. După acel punct, logaritmul real nu mai poate fi calculat.</p>
<p>Ia \(K=40\) și \(T=0{,}40\,\mathrm s\). La \(t=0{,}40\,\mathrm s\), deficitul adevărat este \(40/e\approx14{,}72\), iar panta logaritmică este −2,50 s⁻¹. Un platou estimat la 44 produce un deficit de 18,72, iar panta locală devine aproximativ −1,97 s⁻¹. Dacă ai interpreta acea singură pantă drept constantă, ai deduce aproximativ 0,51 s. Tunerul folosește o regresie pe mai multe puncte, astfel încât estimarea sa depinde de întreaga fereastră acceptată.</p>
<p>În <code>ForesightTuner.java</code> din Quickstart Pedro 3.0.2, identificarea exemplificată aici estimează platoul din coada unei probe, împarte viteza la puterea folosită și păstrează eșantioanele dintre 10% și 80% din platoul estimat. În laborator, sistemul adevărat este cunoscut și poți modifica direct estimarea platoului. Pe robot, verifică dacă viteza târzie s-a stabilizat și dacă o altă rulare prezice același răspuns în unitățile originale. O dreaptă aparent bună poate acoperi un interval scurt în care curba logaritmică încă arată aproape liniar.</p>
<h3>Ce spun termenii din modelul de oprire?</h3>
<p>Pentru oprire între două viteze cu decelerație ideală constantă, integrarea dă \(d=v_0^2/(2A)\), unde \(A\gt0\) este modulul decelerației și \(v_0\) este viteza inițială. Dacă adăugăm un interval ipotetic \(\Delta t\) la viteza inițială înainte de frânare, se mai adaugă distanța \(v_0\Delta t\). Așa poți interpreta de ce apar un termen liniar și unul pătratic într-un model simplu de oprire. În regresia tunerului coeficienții sunt empirici. Îi interpretezi drept întârziere și decelerație numai dacă ipotezele modelului simplificat sunt validate separat.</p>
<p>Dacă ajustarea dă \(d=0{,}10v_0+0{,}02v_0^2\), în inci pentru viteze în in/s, predicțiile sunt 3 in la 10 in/s și 10 in la 20 in/s. Termenul liniar își dublează contribuția, iar termenul pătratic și-o înmulțește cu patru. Verifică predicția la o viteză ținută în afara ajustării și repetă proba pentru înainte și strafe. Măsoară separat fereastra efectivă de frânare pe robot.</p>
<p><strong>Exersează.</strong> Dacă iei un platou estimat puțin prea mic și folosești numai punctele apropiate de el, în ce direcție se deplasează estimarea lui <em>T</em>? Ce distanță de oprire prezice modelul numeric la 15 in/s?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=regression-plateau">Variază platoul în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999629">Vezi ce poate ascunde o regresie Forward Ramp</a></p>
<p><a href="https://pedropathing.com/docs/pathing/tuning/foresight">$atlas_text$, $atlas_text$<h3>Ce se schimbă dacă ai estimat prea sus platoul?</h3>
<p>Imaginează-ți două rigle puse lângă același grafic de viteză. Prima se termină la platoul adevărat. A doua se termină puțin mai sus. La început, distanțele măsurate cu cele două rigle seamănă. Spre final, prima distanță se apropie de zero, iar a doua păstrează o diferență aproape constantă. După logaritm, cele două seturi de puncte nu mai au aceeași pantă.</p>
<p>Notăm cu \(K\) platoul adevărat al vitezei normalizate și cu \(T\) timpul caracteristic. Ideal folosim \(K-w(t)=Ke^{-t/T}\). Dacă alegem un platou estimat \(\widehat K=K+\varepsilon\), deficitul pe care îl măsurăm este \(\varepsilon+Ke^{-t/T}\). Putem deriva logaritmul acestui deficit acolo unde el este pozitiv:</p>
\[
\frac{\mathrm d}{\mathrm dt}\ln\!\left(\frac{\widehat K-w(t)}{w_{\mathrm{ref}}}\right)
=-\frac1T\,\frac{Ke^{-t/T}}{\varepsilon+Ke^{-t/T}}.
\]
<p>În formula de mai sus, \(w_{\mathrm{ref}}>0\) are aceeași unitate cu viteza normalizată și este constantă, astfel încât argumentul logaritmului este fără unitate. Când \(\varepsilon=0\), fracția este 1 și panta rămâne constantă. Dacă platoul este prea sus, \(\varepsilon>0\), iar fracția se micșorează spre final și logaritmul se aplatizează. Dacă platoul ales este prea jos, panta devine mai abruptă înainte ca argumentul să ajungă la zero. După acel punct, logaritmul real nu mai poate fi calculat.</p>
<p>Ia \(K=40\) și \(T=0{,}40\,\mathrm s\). La \(t=0{,}40\,\mathrm s\), deficitul adevărat este \(40/e\approx14{,}72\), iar panta logaritmică este −2,50 s⁻¹. Un platou estimat la 44 produce un deficit de 18,72, iar panta locală devine aproximativ −1,97 s⁻¹. Dacă ai interpreta acea singură pantă drept constantă, ai deduce aproximativ 0,51 s. Tunerul folosește o regresie pe mai multe puncte, astfel încât estimarea sa depinde de întreaga fereastră acceptată.</p>
<p>În <code>ForesightTuner.java</code> din Quickstart Pedro 3.0.2, identificarea exemplificată aici estimează platoul din coada unei probe, împarte viteza la puterea folosită și păstrează eșantioanele dintre 10% și 80% din platoul estimat. În laborator, sistemul adevărat este cunoscut și poți modifica direct estimarea platoului. Pe robot, verifică dacă viteza târzie s-a stabilizat și dacă o altă rulare prezice același răspuns în unitățile originale. O dreaptă aparent bună poate acoperi un interval scurt în care curba logaritmică încă arată aproape liniar.</p>
<h3>Ce spun termenii din modelul de oprire?</h3>
<p>Pentru oprire între două viteze cu decelerație ideală constantă, integrarea dă \(d=v_0^2/(2A)\), unde \(A\gt0\) este modulul decelerației și \(v_0\) este viteza inițială. Dacă adăugăm un interval ipotetic \(\Delta t\) la viteza inițială înainte de frânare, se mai adaugă distanța \(v_0\Delta t\). Așa poți interpreta de ce apar un termen liniar și unul pătratic într-un model simplu de oprire. În regresia tunerului coeficienții sunt empirici. Îi interpretezi drept întârziere și decelerație numai dacă ipotezele modelului simplificat sunt validate separat.</p>
<p>Dacă ajustarea dă \(d=0{,}10v_0+0{,}02v_0^2\), în inci pentru viteze în in/s, predicțiile sunt 3 in la 10 in/s și 10 in la 20 in/s. Termenul liniar își dublează contribuția, iar termenul pătratic și-o înmulțește cu patru. Verifică predicția la o viteză ținută în afara ajustării și repetă proba pentru înainte și strafe. Măsoară separat fereastra efectivă de frânare pe robot.</p>
<p><strong>Exersează.</strong> Dacă iei un platou estimat puțin prea mic și folosești numai punctele apropiate de el, în ce direcție se deplasează estimarea lui <em>T</em>? Ce distanță de oprire prezice modelul numeric la 15 in/s?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=regression-plateau&amp;team=1">Variază platoul în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-174">Vezi ce poate ascunde o regresie Forward Ramp</a></p>
<p><a href="https://pedropathing.com/docs/pathing/tuning/foresight">$atlas_text$),
  (999629, 174, $atlas_text$8ba1a3cc96903717a793796542499877$atlas_text$, $atlas_text$df51b9745a3220f7cbf27ee5b76cc9db$atlas_text$, 1, $atlas_text$<h3>Calculează regresia</h3>$atlas_text$, $atlas_text$<h3>Cum poate o dreaptă să se potrivească perfect și să prezică greșit?</h3>
<p>Imaginează-ți că în timpul unei probe viteza crește, iar accelerația este și ea mai mare la vitezele ridicate. Dacă pui în grafic numai tensiunea și viteza, influența accelerației poate arăta exact ca o parte din efectul vitezei. Graficul arată curat, dar modelul poate cere prea mulți volți atunci când robotul merge cu viteză constantă.</p>
<p>Pentru sensul pozitiv folosim modelul nominal \(V=k_S+k_Vv+k_Aa\). Aici \(v\) este viteza în in/s și \(a\) accelerația în in/s². Câștigurile au unitățile care transformă fiecare termen în volți: \(k_S\) în V, \(k_V\) în V/(in/s) și \(k_A\) în V/(in/s²). În exemplul nostru \(k_S=0{,}50\), \(k_V=0{,}040\) și \(k_A=0{,}020\), în aceste unități. Construim intenționat o probă idealizată în care \(a=b+\gamma v\), cu \(b=2\,\mathrm{in/s^2}\) și \(\gamma=0{,}20\,\mathrm{s^{-1}}\). Aceasta este o ipoteză didactică, nu o proprietate impusă de Forward Ramp.</p>
<p>Înlocuiește relația accelerației în ecuația tensiunii. Putem recunoaște imediat dreapta pe care o va găsi regresia cu două coloane, <em>v</em> și <em>V</em>:</p>
\[
V=(k_S+k_Ab)+(k_V+k_A\gamma)v=0{,}54+0{,}044v.
\]
<p>La 30 in/s, dreapta cere 1,86 V. Într-o probă independentă cu aceeași viteză și accelerație zero, modelul adevărat cere \(0{,}50+0{,}040\cdot30=1{,}70\) V. Diferența, 0,16 V, este exact tensiunea asociată accelerației de 8 in/s² din proba de ajustare. Reziduul pe datele de ajustare era zero, deși predicția pe rularea la viteză constantă era prea mare.</p>
<h3>Cum verifici dacă datele pot separa efectele?</h3>
<p>O regresie multiplă ar folosi coloanele \(1\), \(v\) și \(a\) pentru cei trei coeficienți. În exemplu, a treia coloană este combinația liniară exactă \(b\cdot1+\gamma v\). Adăugarea ei la regresie nu poate identifica separat cei trei coeficienți. Pentru o separare practică, cauți măsurători la viteze apropiate și accelerații diferite, păstrând semnul și unitățile consecvente. Un set de date cu accelerație mică este util pentru o dreaptă \(k_S+k_Vv\), iar o probă cu accelerație variabilă ajută să verifici efectul lui \(k_A\). Dacă accelerația este derivată numeric dintr-o viteză zgomotoasă, inspectează și zgomotul ori întârzierile înainte să interpretezi coeficienții.</p>
<p>Într-o verificare practică păstrează o rulare completă în afara ajustării. Compară tensiunea prezisă cu tensiunea estimată din comandă și baterie, la viteze comparabile. Grupează reziduurile după viteză, accelerație și sens. Dacă vrei să convertești panta ajustată în V/(tick/s) într-una pentru in/s, notează factorul \(c\) în in/tick. Din \(v_{\mathrm{in/s}}=c\,v_{\mathrm{tick/s}}\), rezultă \(k_{V,\mathrm{in/s}}=k_{V,\mathrm{tick/s}}/c\). De exemplu, pentru \(c=0{,}02\,\mathrm{in/tick}\), panta \(0{,}001\,\mathrm{V/(tick/s)}\) devine \(0{,}050\,\mathrm{V/(in/s)}\). Verifică scara conversiei înainte de a interpreta diferența ca efect fizic.</p>
<p><strong>Exersează.</strong> Pune \(\gamma=0\) păstrând accelerația de bază. Care dintre cei doi coeficienți ai dreptei se schimbă față de modelul la viteză constantă? Dacă viteza este exprimată în in/s, dar panta a rămas în V/(tick/s), unde apare factorul \(c\)?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=regression-ramp-bias">Compară ajustarea și validarea</a> · <a href="https://ftcprogrammingatlas.com/node/999626">Vezi cum o ipoteză greșită schimbă panta din Pedro</a></p>
<h3>Calculează regresia</h3>$atlas_text$, $atlas_text$<h3>Cum poate o dreaptă să se potrivească perfect și să prezică greșit?</h3>
<p>Imaginează-ți că în timpul unei probe viteza crește, iar accelerația este și ea mai mare la vitezele ridicate. Dacă pui în grafic numai tensiunea și viteza, influența accelerației poate arăta exact ca o parte din efectul vitezei. Graficul arată curat, dar modelul poate cere prea mulți volți atunci când robotul merge cu viteză constantă.</p>
<p>Pentru sensul pozitiv folosim modelul nominal \(V=k_S+k_Vv+k_Aa\). Aici \(v\) este viteza în in/s și \(a\) accelerația în in/s². Câștigurile au unitățile care transformă fiecare termen în volți: \(k_S\) în V, \(k_V\) în V/(in/s) și \(k_A\) în V/(in/s²). În exemplul nostru \(k_S=0{,}50\), \(k_V=0{,}040\) și \(k_A=0{,}020\), în aceste unități. Construim intenționat o probă idealizată în care \(a=b+\gamma v\), cu \(b=2\,\mathrm{in/s^2}\) și \(\gamma=0{,}20\,\mathrm{s^{-1}}\). Aceasta este o ipoteză didactică, nu o proprietate impusă de Forward Ramp.</p>
<p>Înlocuiește relația accelerației în ecuația tensiunii. Putem recunoaște imediat dreapta pe care o va găsi regresia cu două coloane, <em>v</em> și <em>V</em>:</p>
\[
V=(k_S+k_Ab)+(k_V+k_A\gamma)v=0{,}54+0{,}044v.
\]
<p>La 30 in/s, dreapta cere 1,86 V. Într-o probă independentă cu aceeași viteză și accelerație zero, modelul adevărat cere \(0{,}50+0{,}040\cdot30=1{,}70\) V. Diferența, 0,16 V, este exact tensiunea asociată accelerației de 8 in/s² din proba de ajustare. Reziduul pe datele de ajustare era zero, deși predicția pe rularea la viteză constantă era prea mare.</p>
<h3>Cum verifici dacă datele pot separa efectele?</h3>
<p>O regresie multiplă ar folosi coloanele \(1\), \(v\) și \(a\) pentru cei trei coeficienți. În exemplu, a treia coloană este combinația liniară exactă \(b\cdot1+\gamma v\). Adăugarea ei la regresie nu poate identifica separat cei trei coeficienți. Pentru o separare practică, cauți măsurători la viteze apropiate și accelerații diferite, păstrând semnul și unitățile consecvente. Un set de date cu accelerație mică este util pentru o dreaptă \(k_S+k_Vv\), iar o probă cu accelerație variabilă ajută să verifici efectul lui \(k_A\). Dacă accelerația este derivată numeric dintr-o viteză zgomotoasă, inspectează și zgomotul ori întârzierile înainte să interpretezi coeficienții.</p>
<p>Într-o verificare practică păstrează o rulare completă în afara ajustării. Compară tensiunea prezisă cu tensiunea estimată din comandă și baterie, la viteze comparabile. Grupează reziduurile după viteză, accelerație și sens. Dacă vrei să convertești panta ajustată în V/(tick/s) într-una pentru in/s, notează factorul \(c\) în in/tick. Din \(v_{\mathrm{in/s}}=c\,v_{\mathrm{tick/s}}\), rezultă \(k_{V,\mathrm{in/s}}=k_{V,\mathrm{tick/s}}/c\). De exemplu, pentru \(c=0{,}02\,\mathrm{in/tick}\), panta \(0{,}001\,\mathrm{V/(tick/s)}\) devine \(0{,}050\,\mathrm{V/(in/s)}\). Verifică scara conversiei înainte de a interpreta diferența ca efect fizic.</p>
<p><strong>Exersează.</strong> Pune \(\gamma=0\) păstrând accelerația de bază. Care dintre cei doi coeficienți ai dreptei se schimbă față de modelul la viteză constantă? Dacă viteza este exprimată în in/s, dar panta a rămas în V/(tick/s), unde apare factorul \(c\)?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=regression-ramp-bias&amp;team=1">Compară ajustarea și validarea</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-171">Vezi cum o ipoteză greșită schimbă panta din Pedro</a></p>
<h3>Calculează regresia</h3>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_tuning_regression_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_tuning_regression_patches where public_id=item.public_id order by ordinal loop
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

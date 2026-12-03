-- Autonomy audit: speed profile from curvature and angular constraints.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_path_speed_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_path_speed_patches values
  (999623, 168, $atlas_text$a3d7dcad91b849451b363cb3e39f593b$atlas_text$, $atlas_text$cfe759dab486e4292e68a3ffe9b9e596$atlas_text$, 1, $atlas_text$<h3>Calculează curbura pe traseu</h3>$atlas_text$, $atlas_text$<h3>Frânarea și virajul cer două componente de accelerație</h3>
<p>Imaginează-ți robotul intrând într-un viraj și frânând în același timp. Viteza are o mărime și o direcție. Frânarea schimbă mărimea de-a lungul traseului. Virajul schimbă direcția, chiar dacă modulul vitezei ar rămâne constant. Putem separa cele două efecte cu două săgeți perpendiculare, tangenta în direcția mișcării și normala orientată spre stânga ei.</p>
<p>Notăm cu \(s\) distanța parcursă de-a lungul traseului, cu \(t\) timpul fizic și cu \(v=\mathrm ds/\mathrm dt\) viteza înainte. Fie \(T(s)\) tangenta unitară și \(N(s)\) normala unitară spre stânga. Vectorul vitezei este \(vT\). Din definiția curburii cu semn, \(\mathrm dT/\mathrm ds=\kappa N\). Aplicăm regula produsului, apoi regula lanțului pentru \(T(s(t))\):</p>
\[
\frac{\mathrm d}{\mathrm dt}(vT)=
\frac{\mathrm dv}{\mathrm dt}T+v^2\kappa N.
\]
<p>Primul termen este componenta tangențială \(a_T\), care poate fi negativă la frânare. Al doilea are componenta cu semn \(a_N=v^2\kappa\), negativă în viraj la dreapta. Pentru modulul total folosim Pitagora. Dacă în viraj ceri 48 in/s² lateral și frânezi cu 24 in/s² tangențial, modulul total este \(\sqrt{48^2+24^2}\approx53{,}67\,\mathrm{in/s^2}\). Respectarea celor două limite pe componente este o verificare diferită de respectarea unei limite pe accelerația totală. Pe mecanum contează și direcția accelerației în reperul șasiului, precum și contribuțiile individuale ale roților.</p>
<h3>Din curbura traseului la o limită de viteză</h3>
<p>Presupunem că pentru o probă alegem o limită laterală pozitivă \(A_N\), exprimată în in/s². Condiția \(v^2|\kappa|\le A_N\) ne spune cu ce viteză maximă putem aborda fiecare punct, din punctul de vedere al acestei singure componente:</p>
\[
v_{\mathrm{lateral}}=\sqrt{\frac{A_N}{|\kappa|}},
\qquad |\kappa|>0.
\]
<p>Când curbura este zero, această condiție nu impune o limită de viteză. Un profil complet poate avea în continuare o limită a motorului sau o cerință de oprire. Pentru un viraj circular cu raza 12 in și \(A_N=48\,\mathrm{in/s^2}\), obținem \(\sqrt{48\cdot12}=24\,\mathrm{in/s}\). Dacă raza scade la 3 in și limitarea laterală rămâne aceeași, viteza admisă scade la 12 in/s. În laborator, valorile sunt date de model. Pentru robot estimezi limita din probe repetate pe substratul real, cu aceeași configurație a șasiului.</p>
<p>O limită mai mică în punctul următor nu poate fi satisfăcută instantaneu. Dacă viteza este 24 in/s și trebuie să ajungi la 12 in/s cu frânare constantă de 24 in/s², distanța minimă în modelul scalar este \((24^2-12^2)/(2\cdot24)=9\,\mathrm{in}\). Dacă plafonul apare peste 5 inci, trebuia să cobori viteza mai devreme. Lecția de traiectorii reconstruiește această regulă și o aplică în ambele sensuri pe traseu.</p>
<p><strong>Exersează.</strong> La aceeași viteză, ce se întâmplă cu accelerația laterală dacă înjumătățești raza? La 18 in/s, de la ce distanță trebuie să începi să frânezi ca să ajungi la 12 in/s dacă limita de frânare este 24 in/s²?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=path-speed-budget">Variază raza și urmărește profilul</a> · <a href="https://ftcprogrammingatlas.com/node/999625">Vezi cum heading-ul poate limita viteza și mai mult</a> · <a href="https://openstax.org/books/calculus-volume-3/pages/3-4-motion-in-space">OpenStax, accelerație tangențială și normală</a></p>
<h3>Calculează curbura pe traseu</h3>$atlas_text$, $atlas_text$<h3>Frânarea și virajul cer două componente de accelerație</h3>
<p>Imaginează-ți robotul intrând într-un viraj și frânând în același timp. Viteza are o mărime și o direcție. Frânarea schimbă mărimea de-a lungul traseului. Virajul schimbă direcția, chiar dacă modulul vitezei ar rămâne constant. Putem separa cele două efecte cu două săgeți perpendiculare, tangenta în direcția mișcării și normala orientată spre stânga ei.</p>
<p>Notăm cu \(s\) distanța parcursă de-a lungul traseului, cu \(t\) timpul fizic și cu \(v=\mathrm ds/\mathrm dt\) viteza înainte. Fie \(T(s)\) tangenta unitară și \(N(s)\) normala unitară spre stânga. Vectorul vitezei este \(vT\). Din definiția curburii cu semn, \(\mathrm dT/\mathrm ds=\kappa N\). Aplicăm regula produsului, apoi regula lanțului pentru \(T(s(t))\):</p>
\[
\frac{\mathrm d}{\mathrm dt}(vT)=
\frac{\mathrm dv}{\mathrm dt}T+v^2\kappa N.
\]
<p>Primul termen este componenta tangențială \(a_T\), care poate fi negativă la frânare. Al doilea are componenta cu semn \(a_N=v^2\kappa\), negativă în viraj la dreapta. Pentru modulul total folosim Pitagora. Dacă în viraj ceri 48 in/s² lateral și frânezi cu 24 in/s² tangențial, modulul total este \(\sqrt{48^2+24^2}\approx53{,}67\,\mathrm{in/s^2}\). Respectarea celor două limite pe componente este o verificare diferită de respectarea unei limite pe accelerația totală. Pe mecanum contează și direcția accelerației în reperul șasiului, precum și contribuțiile individuale ale roților.</p>
<h3>Din curbura traseului la o limită de viteză</h3>
<p>Presupunem că pentru o probă alegem o limită laterală pozitivă \(A_N\), exprimată în in/s². Condiția \(v^2|\kappa|\le A_N\) ne spune cu ce viteză maximă putem aborda fiecare punct, din punctul de vedere al acestei singure componente:</p>
\[
v_{\mathrm{lateral}}=\sqrt{\frac{A_N}{|\kappa|}},
\qquad |\kappa|>0.
\]
<p>Când curbura este zero, această condiție nu impune o limită de viteză. Un profil complet poate avea în continuare o limită a motorului sau o cerință de oprire. Pentru un viraj circular cu raza 12 in și \(A_N=48\,\mathrm{in/s^2}\), obținem \(\sqrt{48\cdot12}=24\,\mathrm{in/s}\). Dacă raza scade la 3 in și limitarea laterală rămâne aceeași, viteza admisă scade la 12 in/s. În laborator, valorile sunt date de model. Pentru robot estimezi limita din probe repetate pe substratul real, cu aceeași configurație a șasiului.</p>
<p>O limită mai mică în punctul următor nu poate fi satisfăcută instantaneu. Dacă viteza este 24 in/s și trebuie să ajungi la 12 in/s cu frânare constantă de 24 in/s², distanța minimă în modelul scalar este \((24^2-12^2)/(2\cdot24)=9\,\mathrm{in}\). Dacă plafonul apare peste 5 inci, trebuia să cobori viteza mai devreme. Lecția de traiectorii reconstruiește această regulă și o aplică în ambele sensuri pe traseu.</p>
<p><strong>Exersează.</strong> La aceeași viteză, ce se întâmplă cu accelerația laterală dacă înjumătățești raza? La 18 in/s, de la ce distanță trebuie să începi să frânezi ca să ajungi la 12 in/s dacă limita de frânare este 24 in/s²?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=path-speed-budget&amp;team=1">Variază raza și urmărește profilul</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-170">Vezi cum heading-ul poate limita viteza și mai mult</a> · <a href="https://openstax.org/books/calculus-volume-3/pages/3-4-motion-in-space">OpenStax, accelerație tangențială și normală</a></p>
<h3>Calculează curbura pe traseu</h3>$atlas_text$),
  (999625, 170, $atlas_text$706f262507522d99134e1916ae1b369c$atlas_text$, $atlas_text$35228cd9a98b2ed4bba3fb64e4c5d176$atlas_text$, 1, $atlas_text$Road Runner</a>.</p>$atlas_text$, $atlas_text$Road Runner</a>.</p>
<h3>Același arc, alt timp de parcurgere</h3>
<p>Imaginează-ți un mecanum care descrie un sfert de cerc. În prima probă, șasiul privește tot timpul în aceeași direcție. În a doua, șasiul se rotește cu 90° pe parcursul aceluiași arc. Desenul centrului poate fi identic în ambele probe. În a doua însă, dacă deplasarea este prea rapidă, și rotirea cerută șasiului devine prea rapidă.</p>
<p>Fie \(L=\pi R/2\) lungimea arcului, \(R\) raza, \(s\in[0,L]\) distanța pe traseu și \(w=s/L\) fracția de distanță. Alegem o lege didactică pentru heading, \(\psi=\psi_0+\Delta\psi(3w^2-2w^3)\), unde \(\psi_0\) este orientarea inițială, iar \(\Delta\psi\) este rotația totală în radiani. Cubica are derivată zero la capete și concentrează schimbarea orientării spre mijloc. Aplicând regula lanțului:</p>
\[
\frac{\mathrm d\psi}{\mathrm ds}=\frac{6\Delta\psi}{L}w(1-w),
\qquad
\frac{\mathrm d\psi}{\mathrm dt}=v\frac{\mathrm d\psi}{\mathrm ds}.
\]
<p>La mijloc, \(w(1-w)=1/4\). Dacă \(R=12\,\mathrm{in}\) și \(\Delta\psi=\pi/2\), modulul derivatei heading-ului ajunge acolo la \(0{,}125\,\mathrm{rad/in}\). Cu limita unghiulară \(\Omega_{\max}=1{,}50\,\mathrm{rad/s}\), viteza de translație la mijloc este cel mult \(1{,}50/0{,}125=12\,\mathrm{in/s}\). Limita laterală din lecția de curbură permite 24 in/s pe același arc. Fiecare punct are drept plafon minimul limitelor aplicabile. Dacă heading-ul este constant, derivata lui este zero și acea limită unghiulară nu reduce viteza de translație. Tangenta traseului continuă să se rotească în ambele probe.</p>
<h3>Transformă plafonul într-un profil care poate frâna</h3>
<p>Plafonul spune ce ai voie la o poziție. Pentru o mișcare care pleacă și se termină la viteză zero, trebuie să poți ajunge la fiecare viteză din profil și să poți frâna spre limitele care urmează. Folosim un model scalar cu limita tangențială \(A_T\) în ambele sensuri. Derivând pătratul vitezei în timp și folosind \(\mathrm ds/\mathrm dt=v\), pentru o porțiune parcursă cu \(v>0\) avem \(\mathrm d(v^2)/\mathrm ds=2a_T\). Integrarea pe distanța \(\Delta s\), cu \(a_T\) constant, dă:</p>
\[
v_{i+1}^2-v_i^2=2a_T\Delta s.
\]
<p>Indicele <em>i</em> numără punctele din discretizarea distanței. Treci înainte de la viteza inițială zero, limitând pătratul vitezei următoare la valoarea curentă plus \(2A_T\Delta s\) și la plafonul local. Treci apoi invers, de la oprirea finală, pentru ca viteza anterioară să poată scădea până la cea următoare. Din vitezele finale, durata fiecărei celule cu accelerație tangențială constantă este distanța împărțită la viteza medie: \(\Delta t=2\Delta s/(v_i+v_{i+1})\).</p>
<p>Laboratorul calculează această aproximare. Pentru limita de rotire folosește maximul derivatei heading-ului în fiecare celulă, astfel încât limitele nu sunt verificate doar la capete. Modelul folosește limite separate pe translație, accelerație tangențială și laterală și viteză unghiulară. Accelerația unghiulară, jerk-ul și limitele fiecărei roți ar adăuga condiții. Road Runner 1.0 expune constrângeri de viteză și accelerație, inclusiv limite unghiulare și valori configurabile pe segment. Profilul ilustrat aici este o construcție didactică separată de implementarea builderului.</p>
<p><strong>Exersează.</strong> La mijlocul aceluiași arc, ce limită unghiulară rezultă pentru translație dacă rotești șasiul cu 45° în loc de 90°? Dacă ridici limita laterală, verifică ce se schimbă în cazul cu heading constant și în cel cu rotație.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=path-speed-budget">Compară duratele pe același arc</a> · <a href="https://ftcprogrammingatlas.com/node/999623">Dedu limita de accelerație laterală</a> · <a href="https://rr.brott.dev/docs/v1-0/guides/variable-constraints/">Road Runner 1.0, constrângeri pe segmente</a></p>$atlas_text$, $atlas_text$Road Runner</a>.</p>
<h3>Același arc, alt timp de parcurgere</h3>
<p>Imaginează-ți un mecanum care descrie un sfert de cerc. În prima probă, șasiul privește tot timpul în aceeași direcție. În a doua, șasiul se rotește cu 90° pe parcursul aceluiași arc. Desenul centrului poate fi identic în ambele probe. În a doua însă, dacă deplasarea este prea rapidă, și rotirea cerută șasiului devine prea rapidă.</p>
<p>Fie \(L=\pi R/2\) lungimea arcului, \(R\) raza, \(s\in[0,L]\) distanța pe traseu și \(w=s/L\) fracția de distanță. Alegem o lege didactică pentru heading, \(\psi=\psi_0+\Delta\psi(3w^2-2w^3)\), unde \(\psi_0\) este orientarea inițială, iar \(\Delta\psi\) este rotația totală în radiani. Cubica are derivată zero la capete și concentrează schimbarea orientării spre mijloc. Aplicând regula lanțului:</p>
\[
\frac{\mathrm d\psi}{\mathrm ds}=\frac{6\Delta\psi}{L}w(1-w),
\qquad
\frac{\mathrm d\psi}{\mathrm dt}=v\frac{\mathrm d\psi}{\mathrm ds}.
\]
<p>La mijloc, \(w(1-w)=1/4\). Dacă \(R=12\,\mathrm{in}\) și \(\Delta\psi=\pi/2\), modulul derivatei heading-ului ajunge acolo la \(0{,}125\,\mathrm{rad/in}\). Cu limita unghiulară \(\Omega_{\max}=1{,}50\,\mathrm{rad/s}\), viteza de translație la mijloc este cel mult \(1{,}50/0{,}125=12\,\mathrm{in/s}\). Limita laterală din lecția de curbură permite 24 in/s pe același arc. Fiecare punct are drept plafon minimul limitelor aplicabile. Dacă heading-ul este constant, derivata lui este zero și acea limită unghiulară nu reduce viteza de translație. Tangenta traseului continuă să se rotească în ambele probe.</p>
<h3>Transformă plafonul într-un profil care poate frâna</h3>
<p>Plafonul spune ce ai voie la o poziție. Pentru o mișcare care pleacă și se termină la viteză zero, trebuie să poți ajunge la fiecare viteză din profil și să poți frâna spre limitele care urmează. Folosim un model scalar cu limita tangențială \(A_T\) în ambele sensuri. Derivând pătratul vitezei în timp și folosind \(\mathrm ds/\mathrm dt=v\), pentru o porțiune parcursă cu \(v>0\) avem \(\mathrm d(v^2)/\mathrm ds=2a_T\). Integrarea pe distanța \(\Delta s\), cu \(a_T\) constant, dă:</p>
\[
v_{i+1}^2-v_i^2=2a_T\Delta s.
\]
<p>Indicele <em>i</em> numără punctele din discretizarea distanței. Treci înainte de la viteza inițială zero, limitând pătratul vitezei următoare la valoarea curentă plus \(2A_T\Delta s\) și la plafonul local. Treci apoi invers, de la oprirea finală, pentru ca viteza anterioară să poată scădea până la cea următoare. Din vitezele finale, durata fiecărei celule cu accelerație tangențială constantă este distanța împărțită la viteza medie: \(\Delta t=2\Delta s/(v_i+v_{i+1})\).</p>
<p>Laboratorul calculează această aproximare. Pentru limita de rotire folosește maximul derivatei heading-ului în fiecare celulă, astfel încât limitele nu sunt verificate doar la capete. Modelul folosește limite separate pe translație, accelerație tangențială și laterală și viteză unghiulară. Accelerația unghiulară, jerk-ul și limitele fiecărei roți ar adăuga condiții. Road Runner 1.0 expune constrângeri de viteză și accelerație, inclusiv limite unghiulare și valori configurabile pe segment. Profilul ilustrat aici este o construcție didactică separată de implementarea builderului.</p>
<p><strong>Exersează.</strong> La mijlocul aceluiași arc, ce limită unghiulară rezultă pentru translație dacă rotești șasiul cu 45° în loc de 90°? Dacă ridici limita laterală, verifică ce se schimbă în cazul cu heading constant și în cel cu rotație.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=path-speed-budget&amp;team=1">Compară duratele pe același arc</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-168">Dedu limita de accelerație laterală</a> · <a href="https://rr.brott.dev/docs/v1-0/guides/variable-constraints/">Road Runner 1.0, constrângeri pe segmente</a></p>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_path_speed_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_path_speed_patches where public_id=item.public_id order by ordinal loop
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

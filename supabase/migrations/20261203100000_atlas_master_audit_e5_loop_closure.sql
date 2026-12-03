-- Localization audit: robust loop closure and FTC replay.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_loop_closure_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_loop_closure_patches values
  (999564, 110, $atlas_text$1cfcd724627fc928cabe2caca7a28ca0$atlas_text$, $atlas_text$3578940315c49fc44a3098d3a7390df3$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>Ce se întâmplă dacă optimizerul primește o închidere greșită?</h2>
<p>Imaginează-ți două colțuri de teren care arată la fel. Detectorul poate propune o corespondență între ele, iar graful primește o măsurătoare coerentă ca format, dar atribuită locului greșit. Minimizarea va încerca să respecte acea relație la fel cum încearcă să respecte odometria. În acest exemplu refacem calculul pe o axă ca să vedem cât se poate deforma traseul și ce schimbă o pierdere robustă.</p>
<p>Păstrăm cele două deplasări odometrice de 1,10 m, cu varianțe independente de 0,01 m². Notăm cu <em>t</em> coordonata ultimului punct, măsurată în metri, și cu <em>c</em> coordonata propusă de închiderea buclei, în același reper. Pentru un <em>t</em> fix, cele două reziduuri odometrice au aceeași pondere și suma lor este fixă. Suma pătratelor este minimă când cele două reziduuri sunt egale, deci punctul intermediar este la \(t/2\). După această eliminare, odometria are media \(d=2{,}20\,\mathrm m\) și varianța cumulată \(v_o=0{,}02\,\mathrm m^2\). Închiderea are abaterea standard \(\sigma_c\) și reziduul fără unitate \(r=(t-c)/\sigma_c\).</p>
<p>În loc să forțăm contribuția fiecărei închideri să crească pătratic oricât de mare ar fi diferența, alegem o pierdere care crește liniar după un prag. Definim pierderea Huber cu pragul fără unitate \(\delta>0\):</p>
\[
\rho_\delta(r)=
\begin{cases}
r^2/2,& |r|\le\delta,\\
\delta |r|-\delta^2/2,& |r|>\delta .
\end{cases}
\]
<p>În interiorul pragului, derivata după <em>r</em> este <em>r</em>. În exterior este \(\delta\operatorname{sign}(r)\). Asta înseamnă că o observație mai discordantă poate crește costul, dar contribuția ei la gradient rămâne mărginită. Pragul este exprimat în abateri standard ale măsurătorii, așa că aceeași diferență în metri poate intra în altă ramură dacă schimbi încrederea declarată.</p>
<h3>Refă calculul pentru o relație la 0,90 m</h3>
<p>Cu loss pătratic și \(\sigma_c=0{,}10\,\mathrm m\), derivând costul după <em>t</em> obții \((t-d)/v_o+(t-c)/\sigma_c^2=0\). Înlocuind <em>c</em> = 0,90 m, rezultă \(t\approx 1{,}333\,\mathrm m\). Punctul intermediar coboară la aproximativ 0,667 m.</p>
<p>Cu Huber și \(\delta=1{,}5\), candidatul pătratic se află în afara pragului: reziduul normalizat depășește 1,5. Minimul Huber se caută pe ramura liniară. Cum închiderea trage capătul în jos, dar capătul rămâne deasupra valorii <em>c</em>, derivata închiderii după <em>t</em> este \(+\delta/\sigma_c\). Echilibrul între gradienți dă:</p>
\[
\frac{t-d}{v_o}+\frac{\delta}{\sigma_c}=0,
\qquad t=d-v_o\frac{\delta}{\sigma_c}=1{,}90\,\mathrm m.
\]
<p>Verificăm ramura: \((1{,}90-0{,}90)/0{,}10=10\), într-adevăr peste prag. Dacă închiderea indică în schimb 2,00 m, soluția pătratică este 2,067 m, iar reziduul normalizat are modul sub 1,5. Huber și soluția pătratică coincid în acel caz. Exemplul presupune o singură închidere și reziduuri scalare. Pe un graf SE(2) lucrezi cu reziduuri de translație și rotație în convenția factorului și cu covarianța lor.</p>
<p>Pierderea robustă a redus deformarea exemplului fals, însă a tras în continuare capătul cu 30 cm față de odometrie. Dacă o asociere greșită are reziduu mic sau dacă mai multe relații false se susțin reciproc, Huber le poate trata ca plauzibile. Verificarea geometrică a asocierii rămâne necesară. În replay păstrează traseul fără candidat, apoi adaugă fiecare candidat separat și compară modificarea cu o referință independentă.</p>
<p><strong>Exersează.</strong> Dacă schimbi \(\sigma_c\) la 0,05 m pentru închiderea de 0,90 m, cât devine capătul calculat cu Huber? Ce se întâmplă dacă pui \(\delta\) suficient de mare încât minimul pătratic să rămână în interiorul pragului?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=loop-closure">Variază închiderea și ponderea în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999565">Urmărește ce se întâmplă când corecția ajunge la follower</a> · <a href="https://gtsam.org/doxygen/a05243.html">GTSAM, estimatorul robust Huber</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>Ce se întâmplă dacă optimizerul primește o închidere greșită?</h2>
<p>Imaginează-ți două colțuri de teren care arată la fel. Detectorul poate propune o corespondență între ele, iar graful primește o măsurătoare coerentă ca format, dar atribuită locului greșit. Minimizarea va încerca să respecte acea relație la fel cum încearcă să respecte odometria. În acest exemplu refacem calculul pe o axă ca să vedem cât se poate deforma traseul și ce schimbă o pierdere robustă.</p>
<p>Păstrăm cele două deplasări odometrice de 1,10 m, cu varianțe independente de 0,01 m². Notăm cu <em>t</em> coordonata ultimului punct, măsurată în metri, și cu <em>c</em> coordonata propusă de închiderea buclei, în același reper. Pentru un <em>t</em> fix, cele două reziduuri odometrice au aceeași pondere și suma lor este fixă. Suma pătratelor este minimă când cele două reziduuri sunt egale, deci punctul intermediar este la \(t/2\). După această eliminare, odometria are media \(d=2{,}20\,\mathrm m\) și varianța cumulată \(v_o=0{,}02\,\mathrm m^2\). Închiderea are abaterea standard \(\sigma_c\) și reziduul fără unitate \(r=(t-c)/\sigma_c\).</p>
<p>În loc să forțăm contribuția fiecărei închideri să crească pătratic oricât de mare ar fi diferența, alegem o pierdere care crește liniar după un prag. Definim pierderea Huber cu pragul fără unitate \(\delta>0\):</p>
\[
\rho_\delta(r)=
\begin{cases}
r^2/2,& |r|\le\delta,\\
\delta |r|-\delta^2/2,& |r|>\delta .
\end{cases}
\]
<p>În interiorul pragului, derivata după <em>r</em> este <em>r</em>. În exterior este \(\delta\operatorname{sign}(r)\). Asta înseamnă că o observație mai discordantă poate crește costul, dar contribuția ei la gradient rămâne mărginită. Pragul este exprimat în abateri standard ale măsurătorii, așa că aceeași diferență în metri poate intra în altă ramură dacă schimbi încrederea declarată.</p>
<h3>Refă calculul pentru o relație la 0,90 m</h3>
<p>Cu loss pătratic și \(\sigma_c=0{,}10\,\mathrm m\), derivând costul după <em>t</em> obții \((t-d)/v_o+(t-c)/\sigma_c^2=0\). Înlocuind <em>c</em> = 0,90 m, rezultă \(t\approx 1{,}333\,\mathrm m\). Punctul intermediar coboară la aproximativ 0,667 m.</p>
<p>Cu Huber și \(\delta=1{,}5\), candidatul pătratic se află în afara pragului: reziduul normalizat depășește 1,5. Minimul Huber se caută pe ramura liniară. Cum închiderea trage capătul în jos, dar capătul rămâne deasupra valorii <em>c</em>, derivata închiderii după <em>t</em> este \(+\delta/\sigma_c\). Echilibrul între gradienți dă:</p>
\[
\frac{t-d}{v_o}+\frac{\delta}{\sigma_c}=0,
\qquad t=d-v_o\frac{\delta}{\sigma_c}=1{,}90\,\mathrm m.
\]
<p>Verificăm ramura: \((1{,}90-0{,}90)/0{,}10=10\), într-adevăr peste prag. Dacă închiderea indică în schimb 2,00 m, soluția pătratică este 2,067 m, iar reziduul normalizat are modul sub 1,5. Huber și soluția pătratică coincid în acel caz. Exemplul presupune o singură închidere și reziduuri scalare. Pe un graf SE(2) lucrezi cu reziduuri de translație și rotație în convenția factorului și cu covarianța lor.</p>
<p>Pierderea robustă a redus deformarea exemplului fals, însă a tras în continuare capătul cu 30 cm față de odometrie. Dacă o asociere greșită are reziduu mic sau dacă mai multe relații false se susțin reciproc, Huber le poate trata ca plauzibile. Verificarea geometrică a asocierii rămâne necesară. În replay păstrează traseul fără candidat, apoi adaugă fiecare candidat separat și compară modificarea cu o referință independentă.</p>
<p><strong>Exersează.</strong> Dacă schimbi \(\sigma_c\) la 0,05 m pentru închiderea de 0,90 m, cât devine capătul calculat cu Huber? Ce se întâmplă dacă pui \(\delta\) suficient de mare încât minimul pătratic să rămână în interiorul pragului?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=loop-closure&amp;team=1">Variază închiderea și ponderea în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-111">Urmărește ce se întâmplă când corecția ajunge la follower</a> · <a href="https://gtsam.org/doxygen/a05243.html">GTSAM, estimatorul robust Huber</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999565, 111, $atlas_text$06226fc28f75f6c6fd14f98c91f5768c$atlas_text$, $atlas_text$06226fc28f75f6c6fd14f98c91f5768c$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>Corectezi harta în timp ce followerul urmărește o țintă</h2>
<p>Imaginează-ți că robotul se deplasează, iar o închidere de buclă schimbă poziția sa estimată cu 18 cm. Roțile nu au sărit fizic 18 cm în clipa în care optimizerul a terminat. Dacă suprascrii pose-ul folosit de follower în timpul unui profil local activ, eroarea acestuia poate sări dintr-un cadru în altul și să schimbe comanda. Înainte de integrare, decide în ce reper este definit profilul și când poate fi înlocuit.</p>
<p>Folosim două repere. <code>odom</code> este reperul local al odometriei, util pentru mișcare continuă pe termen scurt. <code>map</code> este reperul de teren, în care pot apărea corecții globale. Notăm cu \({}^{a}T_b\) transformarea care exprimă în reperul <em>a</em> coordonate date în <em>b</em>. Pentru corpul robotului, <em>base</em>, relația este:</p>
\[
{}^{\mathrm{map}}T_{\mathrm{base}}=
{}^{\mathrm{map}}T_{\mathrm{odom}}\,
{}^{\mathrm{odom}}T_{\mathrm{base}}.
\]
<p>Dacă estimatorul global calculează o nouă transformare a robotului la timpul capturii, înmulțim în dreapta cu inversa transformării odometrice de la același timp. Astfel obținem \({}^{\mathrm{map}}T_{\mathrm{odom}}\). Apoi putem combina noul reper global cu odometria curentă. Folosirea pose-ului odometric de la sosirea rezultatului în locul celui de la captură ar include și mișcarea dintre cele două momente în corecție.</p>
<h3>Verifică semnul pe o singură axă</h3>
<p>La un moment comun, odometria raportează robotul la 2,20 m, în timp ce graful îl estimează la 2,02 m pe teren. În acest exemplu transformarea dintre repere este doar o translație: 2,02 − 2,20 = −0,18 m. Pentru o țintă fixă de teren la 2,60 m, coordonata locală corespunzătoare devine 2,60 − (−0,18) = 2,78 m. Distanța estimată până la acea țintă este 2,78 − 2,20 = 0,58 m. Obții tot 0,58 m dacă faci diferența direct în reperul terenului: 2,60 − 2,02.</p>
<p>Poți lăsa un segment deja planificat în reperul local să se termine, dacă acesta rămâne acceptabil, și poți recalcula următorul segment din noua transformare. Dacă ținta absolută sau o frontieră critică cere reevaluare imediată, mecanismul de supraveghere poate întrerupe segmentul și cere un profil nou. Păstrarea odometriei continue nu păstrează automat și referința continuă: dacă transformi în fiecare iterație aceeași țintă globală prin ultima transformare, ținta locală va sări în exemplu cu 18 cm.</p>
<h3>Un replay care arată dacă merită corecția</h3>
<ol>
<li>Alege o buclă repetabilă cu întoarcere lângă un marcaj măsurat independent. Înregistrează și un traseu cu două zone asemănătoare, unde o asociere falsă este plauzibilă.</li>
<li>Salvează odometria, heading-ul, capturile, versiunea reperelor, închiderile candidate, reziduurile normalizate și timpul publicării corecției. Loghează când followerul acceptă un segment nou.</li>
<li>Refolosește fiecare rulare brută pentru odometrie, localizare pe harta fixă și corecții de graf în shadow mode, când datele permit toate cele trei variante. Compară eroarea terminală la marcaj, eroarea pe momente comune și acoperirea. Verifică separat saltul maxim al reperului global și cât se schimbă referința locală dacă actualizezi ținta imediat.</li>
<li>Într-o rulare sintetică, injectează candidatul fals din lecția de pose graph. Verifică atât reziduurile, cât și eroarea față de referință. O scădere a costului intern poate însoți o mutare în direcția greșită.</li>
</ol>
<p><strong>Exersează.</strong> Dacă pose-ul global corectat ar fi 2,38 m în loc de 2,02 m, unde devine ținta de 2,60 m în <code>odom</code>? Care valoare trebuie să rămână continuă de-a lungul unui segment local fixat anterior?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999564">Dedu cum se distribuie o corecție de graf</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=loop-closure">Experimentează offline cu o închidere falsă</a> · <a href="https://github.com/ros-infrastructure/rep/blob/master/rep-0105.rst">REP-105, reperul local și reperul global</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>Corectezi harta în timp ce followerul urmărește o țintă</h2>
<p>Imaginează-ți că robotul se deplasează, iar o închidere de buclă schimbă poziția sa estimată cu 18 cm. Roțile nu au sărit fizic 18 cm în clipa în care optimizerul a terminat. Dacă suprascrii pose-ul folosit de follower în timpul unui profil local activ, eroarea acestuia poate sări dintr-un cadru în altul și să schimbe comanda. Înainte de integrare, decide în ce reper este definit profilul și când poate fi înlocuit.</p>
<p>Folosim două repere. <code>odom</code> este reperul local al odometriei, util pentru mișcare continuă pe termen scurt. <code>map</code> este reperul de teren, în care pot apărea corecții globale. Notăm cu \({}^{a}T_b\) transformarea care exprimă în reperul <em>a</em> coordonate date în <em>b</em>. Pentru corpul robotului, <em>base</em>, relația este:</p>
\[
{}^{\mathrm{map}}T_{\mathrm{base}}=
{}^{\mathrm{map}}T_{\mathrm{odom}}\,
{}^{\mathrm{odom}}T_{\mathrm{base}}.
\]
<p>Dacă estimatorul global calculează o nouă transformare a robotului la timpul capturii, înmulțim în dreapta cu inversa transformării odometrice de la același timp. Astfel obținem \({}^{\mathrm{map}}T_{\mathrm{odom}}\). Apoi putem combina noul reper global cu odometria curentă. Folosirea pose-ului odometric de la sosirea rezultatului în locul celui de la captură ar include și mișcarea dintre cele două momente în corecție.</p>
<h3>Verifică semnul pe o singură axă</h3>
<p>La un moment comun, odometria raportează robotul la 2,20 m, în timp ce graful îl estimează la 2,02 m pe teren. În acest exemplu transformarea dintre repere este doar o translație: 2,02 − 2,20 = −0,18 m. Pentru o țintă fixă de teren la 2,60 m, coordonata locală corespunzătoare devine 2,60 − (−0,18) = 2,78 m. Distanța estimată până la acea țintă este 2,78 − 2,20 = 0,58 m. Obții tot 0,58 m dacă faci diferența direct în reperul terenului: 2,60 − 2,02.</p>
<p>Poți lăsa un segment deja planificat în reperul local să se termine, dacă acesta rămâne acceptabil, și poți recalcula următorul segment din noua transformare. Dacă ținta absolută sau o frontieră critică cere reevaluare imediată, mecanismul de supraveghere poate întrerupe segmentul și cere un profil nou. Păstrarea odometriei continue nu păstrează automat și referința continuă: dacă transformi în fiecare iterație aceeași țintă globală prin ultima transformare, ținta locală va sări în exemplu cu 18 cm.</p>
<h3>Un replay care arată dacă merită corecția</h3>
<ol>
<li>Alege o buclă repetabilă cu întoarcere lângă un marcaj măsurat independent. Înregistrează și un traseu cu două zone asemănătoare, unde o asociere falsă este plauzibilă.</li>
<li>Salvează odometria, heading-ul, capturile, versiunea reperelor, închiderile candidate, reziduurile normalizate și timpul publicării corecției. Loghează când followerul acceptă un segment nou.</li>
<li>Refolosește fiecare rulare brută pentru odometrie, localizare pe harta fixă și corecții de graf în shadow mode, când datele permit toate cele trei variante. Compară eroarea terminală la marcaj, eroarea pe momente comune și acoperirea. Verifică separat saltul maxim al reperului global și cât se schimbă referința locală dacă actualizezi ținta imediat.</li>
<li>Într-o rulare sintetică, injectează candidatul fals din lecția de pose graph. Verifică atât reziduurile, cât și eroarea față de referință. O scădere a costului intern poate însoți o mutare în direcția greșită.</li>
</ol>
<p><strong>Exersează.</strong> Dacă pose-ul global corectat ar fi 2,38 m în loc de 2,02 m, unde devine ținta de 2,60 m în <code>odom</code>? Care valoare trebuie să rămână continuă de-a lungul unui segment local fixat anterior?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-110">Dedu cum se distribuie o corecție de graf</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=loop-closure&amp;team=1">Experimentează offline cu o închidere falsă</a> · <a href="https://github.com/ros-infrastructure/rep/blob/master/rep-0105.rst">REP-105, reperul local și reperul global</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_loop_closure_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_loop_closure_patches where public_id=item.public_id order by ordinal loop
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

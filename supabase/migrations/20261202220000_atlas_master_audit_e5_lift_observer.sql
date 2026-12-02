-- State-space audit: discrete lift observer and the Kalman correction convention.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_lift_observer_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_lift_observer_patches values
  (999557, 103, $atlas_text$afc740d0d97eac4814770e8d97bb6491$atlas_text$, $atlas_text$e09a84569f3754fe024fdbf96d9a532b$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Construiește un observator de stare din poziția encoderului</h3>
<p>În lecția liftului, poți deduce viteza din două poziții consecutive. Când encoderul are o abatere mică, diferența a două citiri poate oscila. Împărțirea la un interval scurt amplifică acea abatere. Un observator păstrează o estimare de poziție și viteză, o propagă folosind comanda cunoscută și o corectează cu ceea ce află din encoder.</p>
<p>Pentru pasul \(h=0{,}1\,\mathrm{s}\), folosim matricele discrete ale liftului de mai sus. \(x_k\) este starea reală, \(\hat x_k\) estimarea ei, \(u_k\) accelerația cunoscută și \(y_k\) poziția citită. Cu \(C=[1\;0]\), diferența \(r_k=y_k-C\hat x_k\) este inovația, adică partea din citire pe care estimarea n-a anticipat-o.</p>
\[
\hat x_{k+1}=A_d\hat x_k+B_du_k+Lr_k,
\qquad L=\begin{bmatrix}\ell_p\\\ell_v\end{bmatrix}
\]
<p>Formula produce direct estimarea pentru pasul următor din citirea de acum. Primul element al lui \(L\) corectează poziția, iar al doilea schimbă viteza estimată. Dacă encoderul citește cu 3 cm peste predicție și \(L=[0{,}7\;1{,}2\,\mathrm{s}^{-1}]^\mathsf{T}\), contribuțiile adăugate predicției sunt 0,021 m și 0,036 m/s.</p>
<p>Scade ecuația estimării din ecuația liftului. Termenul cu accelerația se anulează, fiind același în ambele. Pentru măsurători fără zgomot și model exact, eroarea \(e_k=x_k-\hat x_k\) evoluează astfel:</p>
\[
e_{k+1}=(A_d-LC)e_k,qquad
A_d-LC=\begin{bmatrix}1-\ell_p&amp;h\\-\ell_v&amp;1\end{bmatrix}
\]
<p>Alegem polii 0,6 și 0,7, în cercul unitate. Suma lor este 1,3, iar produsul este 0,42. Urma matricei este \(2-\ell_p\), deci \(\ell_p=0{,}7\). Determinantul este \(1-\ell_p+h\ell_v\), deci \(\ell_v=1{,}2\,\mathrm{s}^{-1}\). În prezența zgomotului de măsurare \(n_k\), apare și termenul \(-Ln_k\) în ecuația erorii. Polii mai aproape de zero sting mai repede eroarea inițială, însă alegerea câștigului poate transmite mai mult zgomot către estimarea vitezei.</p>
<p><strong>Exersează.</strong> Alege polii 0,2 și 0,3 și refă calculul. Câtă corecție de viteză ar produce acum aceeași abatere de 3 cm?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=lift-observer">Compară observatorul și diferența de poziții</a> · <a href="https://ftcprogrammingatlas.com/node/999696">Continuă cu filtrul Kalman matricial</a></p>
<p><a href="https://courses.physics.illinois.edu/ece486/sp2026/documentation/handbook/lec22.html">University of Illinois · Observatorul Luenberger și dinamica erorii</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Construiește un observator de stare din poziția encoderului</h3>
<p>În lecția liftului, poți deduce viteza din două poziții consecutive. Când encoderul are o abatere mică, diferența a două citiri poate oscila. Împărțirea la un interval scurt amplifică acea abatere. Un observator păstrează o estimare de poziție și viteză, o propagă folosind comanda cunoscută și o corectează cu ceea ce află din encoder.</p>
<p>Pentru pasul \(h=0{,}1\,\mathrm{s}\), folosim matricele discrete ale liftului de mai sus. \(x_k\) este starea reală, \(\hat x_k\) estimarea ei, \(u_k\) accelerația cunoscută și \(y_k\) poziția citită. Cu \(C=[1\;0]\), diferența \(r_k=y_k-C\hat x_k\) este inovația, adică partea din citire pe care estimarea n-a anticipat-o.</p>
\[
\hat x_{k+1}=A_d\hat x_k+B_du_k+Lr_k,
\qquad L=\begin{bmatrix}\ell_p\\\ell_v\end{bmatrix}
\]
<p>Formula produce direct estimarea pentru pasul următor din citirea de acum. Primul element al lui \(L\) corectează poziția, iar al doilea schimbă viteza estimată. Dacă encoderul citește cu 3 cm peste predicție și \(L=[0{,}7\;1{,}2\,\mathrm{s}^{-1}]^\mathsf{T}\), contribuțiile adăugate predicției sunt 0,021 m și 0,036 m/s.</p>
<p>Scade ecuația estimării din ecuația liftului. Termenul cu accelerația se anulează, fiind același în ambele. Pentru măsurători fără zgomot și model exact, eroarea \(e_k=x_k-\hat x_k\) evoluează astfel:</p>
\[
e_{k+1}=(A_d-LC)e_k,qquad
A_d-LC=\begin{bmatrix}1-\ell_p&amp;h\\-\ell_v&amp;1\end{bmatrix}
\]
<p>Alegem polii 0,6 și 0,7, în cercul unitate. Suma lor este 1,3, iar produsul este 0,42. Urma matricei este \(2-\ell_p\), deci \(\ell_p=0{,}7\). Determinantul este \(1-\ell_p+h\ell_v\), deci \(\ell_v=1{,}2\,\mathrm{s}^{-1}\). În prezența zgomotului de măsurare \(n_k\), apare și termenul \(-Ln_k\) în ecuația erorii. Polii mai aproape de zero sting mai repede eroarea inițială, însă alegerea câștigului poate transmite mai mult zgomot către estimarea vitezei.</p>
<p><strong>Exersează.</strong> Alege polii 0,2 și 0,3 și refă calculul. Câtă corecție de viteză ar produce acum aceeași abatere de 3 cm?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=lift-observer&amp;team=1">Compară observatorul și diferența de poziții</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-241">Continuă cu filtrul Kalman matricial</a></p>
<p><a href="https://courses.physics.illinois.edu/ece486/sp2026/documentation/handbook/lec22.html">University of Illinois · Observatorul Luenberger și dinamica erorii</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999696, 241, $atlas_text$4644efd6db4a783fe123b3b6eab3983f$atlas_text$, $atlas_text$e01d2426ef7b46e11a6be8ac16075b9d$atlas_text$, 1, $atlas_text$<h3>Când cresc Q, R și P?</h3>$atlas_text$, $atlas_text$<h3>Legătura cu observatorul cu câștig fix</h3>
<p>Observatorul discret din lecția State Space și filtrul Kalman folosesc ambele diferența dintre citire și poziția anticipată. În observator, alegi câștigul din polii erorii \(A_d-LC\). În filtrul de aici, corectezi o predicție la momentul măsurătorii folosind câștigul \(K_k\) calculat din covarianțele estimate și din zgomotul de măsurare.</p>
<p>Ordinea operațiilor contează. Dacă o corecție Kalman la momentul \(k\) folosește inovația \(y_k-C\hat x_{k|k-1}\), contribuția ei la predicția pentru \(k+1\) este \(A_dK_k(y_k-C\hat x_{k|k-1})\). În convenția observatorului care scrie predicția următoare într-o singură ecuație, câștigul echivalent este \(L=A_dK_k\) pentru acel pas. Astfel compari câștigurile la același moment din calcul.</p>
<p><strong>Exersează.</strong> La lift, dacă o corecție Kalman adaugă 0,02 m și 0,10 m/s în starea curentă, ce efect are acea corecție asupra poziției prezise după încă 0,1 s?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999557">Deducerea observatorului cu câștig fix</a></p>
<h3>Când cresc Q, R și P?</h3>$atlas_text$, $atlas_text$<h3>Legătura cu observatorul cu câștig fix</h3>
<p>Observatorul discret din lecția State Space și filtrul Kalman folosesc ambele diferența dintre citire și poziția anticipată. În observator, alegi câștigul din polii erorii \(A_d-LC\). În filtrul de aici, corectezi o predicție la momentul măsurătorii folosind câștigul \(K_k\) calculat din covarianțele estimate și din zgomotul de măsurare.</p>
<p>Ordinea operațiilor contează. Dacă o corecție Kalman la momentul \(k\) folosește inovația \(y_k-C\hat x_{k|k-1}\), contribuția ei la predicția pentru \(k+1\) este \(A_dK_k(y_k-C\hat x_{k|k-1})\). În convenția observatorului care scrie predicția următoare într-o singură ecuație, câștigul echivalent este \(L=A_dK_k\) pentru acel pas. Astfel compari câștigurile la același moment din calcul.</p>
<p><strong>Exersează.</strong> La lift, dacă o corecție Kalman adaugă 0,02 m și 0,10 m/s în starea curentă, ce efect are acea corecție asupra poziției prezise după încă 0,1 s?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-103">Deducerea observatorului cu câștig fix</a></p>
<h3>Când cresc Q, R și P?</h3>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_lift_observer_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_lift_observer_patches where public_id=item.public_id order by ordinal loop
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

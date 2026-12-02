-- State-space audit: lift observability and DC motor state feedback.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_state_rank_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_state_rank_patches values
  (999557, 103, $atlas_text$cb0613f686dfe3380baa163e4e4a1f5f$atlas_text$, $atlas_text$166d457d0a6ff4dfea0eb12888d7f7f2$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Două întrebări, două teste de rang</h3>
<p>Imaginează-ți două lifturi la aceeași înălțime, unul urcă și celălalt coboară. O singură citire de poziție arată la fel. După încă un pas, pozițiile se despart. Asta înseamnă că viteza lasă urme în măsurători, chiar dacă senzorul nu o măsoară direct.</p>
<p>Pentru modelul discret, numim <strong>observabilitate</strong> posibilitatea de a reconstrui starea inițială din ieșiri, cu modelul și comenzile cunoscute. Cu două stări și o ieșire, primele două citiri, după ce scazi contribuția comenzii cunoscute, sunt \(Cx_0\) și \(CA_dx_0\). În exemplul liftului, \(C=[1\;0]\).</p>
\[
\mathcal O=\begin{bmatrix}C\\CA_d\end{bmatrix}
=\begin{bmatrix}1&amp;0\\1&amp;h\end{bmatrix},
\qquad \det(\mathcal O)=h
\]
<p>Cu \(h&gt;0\), cele două ecuații determină poziția și viteza inițială. Dacă schimbi senzorul cu unul care măsoară viteza, \(C=[0\;1]\), ambele rânduri devin identice. Două lifturi cu viteze egale și poziții diferite produc aceeași serie de măsurători. Poziția absolută rămâne ascunsă fără o referință suplimentară.</p>
<p><strong>Controlabilitatea</strong> întreabă dacă două comenzi independente pot duce starea la orice poziție și viteză finală în două iterații ale modelului ideal. Pleci de la \(x_2=A_d^2x_0+A_dB_du_0+B_du_1\). Coloanele \(B_d\) și \(A_dB_d\) arată direcțiile în care cele două comenzi schimbă starea finală.</p>
\[
\mathcal C=[B_d\;A_dB_d]
=\begin{bmatrix}h^2/2&amp;3h^2/2\\h&amp;h\end{bmatrix},
\qquad \det(\mathcal C)=-h^3
\]
<p>Determinantul nenul îi permite modelului să rezolve cele două comenzi. De exemplu, din repaus, cu \(h=0{,}1\) s, comenzile +1 și −1 m/s² lasă viteza finală la zero și urcă liftul cu 1 cm. Prima comandă schimbă și poziția, și viteza. A doua anulează viteza, iar deplasările se adună. Testul algebric presupune intrări fără limite. Pe un lift real, cursa, accelerația disponibilă și zgomotul contează separat.</p>
<p><strong>Exersează.</strong> Dacă dublezi perioada și păstrezi aceleași accelerații, cât devine deplasarea? Dacă poziția are un offset necunoscut, ce senzor sau reper îți permite să-l estimezi?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=state-observability">Compară ce văd senzorii în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999682">Aplică testele de rang la modelul motorului DC</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Două întrebări, două teste de rang</h3>
<p>Imaginează-ți două lifturi la aceeași înălțime, unul urcă și celălalt coboară. O singură citire de poziție arată la fel. După încă un pas, pozițiile se despart. Asta înseamnă că viteza lasă urme în măsurători, chiar dacă senzorul nu o măsoară direct.</p>
<p>Pentru modelul discret, numim <strong>observabilitate</strong> posibilitatea de a reconstrui starea inițială din ieșiri, cu modelul și comenzile cunoscute. Cu două stări și o ieșire, primele două citiri, după ce scazi contribuția comenzii cunoscute, sunt \(Cx_0\) și \(CA_dx_0\). În exemplul liftului, \(C=[1\;0]\).</p>
\[
\mathcal O=\begin{bmatrix}C\\CA_d\end{bmatrix}
=\begin{bmatrix}1&amp;0\\1&amp;h\end{bmatrix},
\qquad \det(\mathcal O)=h
\]
<p>Cu \(h&gt;0\), cele două ecuații determină poziția și viteza inițială. Dacă schimbi senzorul cu unul care măsoară viteza, \(C=[0\;1]\), ambele rânduri devin identice. Două lifturi cu viteze egale și poziții diferite produc aceeași serie de măsurători. Poziția absolută rămâne ascunsă fără o referință suplimentară.</p>
<p><strong>Controlabilitatea</strong> întreabă dacă două comenzi independente pot duce starea la orice poziție și viteză finală în două iterații ale modelului ideal. Pleci de la \(x_2=A_d^2x_0+A_dB_du_0+B_du_1\). Coloanele \(B_d\) și \(A_dB_d\) arată direcțiile în care cele două comenzi schimbă starea finală.</p>
\[
\mathcal C=[B_d\;A_dB_d]
=\begin{bmatrix}h^2/2&amp;3h^2/2\\h&amp;h\end{bmatrix},
\qquad \det(\mathcal C)=-h^3
\]
<p>Determinantul nenul îi permite modelului să rezolve cele două comenzi. De exemplu, din repaus, cu \(h=0{,}1\) s, comenzile +1 și −1 m/s² lasă viteza finală la zero și urcă liftul cu 1 cm. Prima comandă schimbă și poziția, și viteza. A doua anulează viteza, iar deplasările se adună. Testul algebric presupune intrări fără limite. Pe un lift real, cursa, accelerația disponibilă și zgomotul contează separat.</p>
<p><strong>Exersează.</strong> Dacă dublezi perioada și păstrezi aceleași accelerații, cât devine deplasarea? Dacă poziția are un offset necunoscut, ce senzor sau reper îți permite să-l estimezi?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=state-observability&amp;team=1">Compară ce văd senzorii în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-227">Aplică testele de rang la modelul motorului DC</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999682, 227, $atlas_text$5619c2c79fd35b4645eda090d3b10208$atlas_text$, $atlas_text$cda5cdef40c6083605518519bf641892$atlas_text$, 1, $atlas_text$<h3>Ce îți spun polii despre un model discret?</h3>$atlas_text$, $atlas_text$<h3>Poți controla curentul și viteza cu o singură tensiune?</h3>
<p>Tensiunea schimbă direct panta curentului. Curentul produce apoi cuplu și schimbă viteza. În ordinea de stare \(x=[I,\omega]^\mathsf{T}\), comenzile au direcția \(B=[1/L,0]^\mathsf{T}\). Evoluția modelului transformă acea direcție în \(AB=[-R/L^2,k_t/(JL)]^\mathsf{T}\). Cele două coloane au determinant \(k_t/(JL^2)\). Cu \(k_t\ne 0\), inductanță și inerție pozitive, tensiunea poate influența ambele direcții de stare în timp, prin cuplajul curent–cuplu.</p>
<p>Dacă măsori doar viteza, \(C=[0\;1]\), ai \(CA=[k_t/J\;-b/J]\). Determinantul matricei cu rândurile \(C\) și \(CA\) este \(-k_t/J\). Intuitiv, două motoare cu aceeași viteză și curenți diferiți au accelerații diferite la aceeași sarcină. Modelul poate folosi această diferență pentru a distinge stările. Concluzia privește modelul cu intrare și sarcină cunoscute. Un cuplu de sarcină necunoscut poate imita efectul unui curent diferit, iar estimarea accelerației din encoder amplifică zgomotul.</p>
<h3>Plasează polii cu feedback din ambele stări</h3>
<p>Luăm un motor ipotetic cu \(R=1\,\Omega\), \(L=0{,}5\,\mathrm H\), \(J=0{,}02\,\mathrm{kg\,m^2}\), \(b=0{,}02\,\mathrm{N\,m\,s/rad}\) și constante \(k_e=0{,}1\,\mathrm{V\,s/rad}\), \(k_t=0{,}1\,\mathrm{N\,m/A}\). Lucrăm cu abateri de la echilibru. Dacă tensiunea de corecție este \(-k_c\Delta I-k_\omega\Delta\omega\), matricea buclei devine</p>
\[
A-BK=
\begin{bmatrix}
-2-2k_c &amp; -0{,}2-2k_\omega\\
5 &amp; -1
\end{bmatrix}
\]
<p>Alegem polii −3 și −5 pe secundă. Suma rădăcinilor trebuie să fie −8, deci \(-3-2k_c=-8\) și \(k_c=2{,}5\,\mathrm{V/A}\). Produsul trebuie să fie 15. Cu primul câștig fixat, determinantul devine \(8+10k_\omega\), deci \(k_\omega=0{,}7\,\mathrm{V\,s/rad}\). Astfel alegi dinamica erorilor în jurul punctului de lucru. Pe robot, curentul trebuie măsurat sau estimat, iar comanda este limitată de tensiunea disponibilă. Feedbackul pe stare este o altă structură decât PI-ul care acumulează eroarea de viteză.</p>
<p><strong>Exersează.</strong> Recalculează câștigurile pentru polii −4 și −5. Dacă modelul presupune \(k_t=0\), care stare își păstrează polul indiferent de feedbackul tensiunii?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999557">Vezi reconstrucția stării la lift</a> · <a href="https://ftcprogrammingatlas.com/node/999627">Compară cu plasarea polilor pentru PI</a></p>
<p><a href="https://ctms.engin.umich.edu/CTMS/index.php?example=Introduction&amp;section=ControlStateSpace">University of Michigan CTMS · Controlabilitate, observabilitate și plasarea polilor</a></p>
<h3>Ce îți spun polii despre un model discret?</h3>$atlas_text$, $atlas_text$<h3>Poți controla curentul și viteza cu o singură tensiune?</h3>
<p>Tensiunea schimbă direct panta curentului. Curentul produce apoi cuplu și schimbă viteza. În ordinea de stare \(x=[I,\omega]^\mathsf{T}\), comenzile au direcția \(B=[1/L,0]^\mathsf{T}\). Evoluția modelului transformă acea direcție în \(AB=[-R/L^2,k_t/(JL)]^\mathsf{T}\). Cele două coloane au determinant \(k_t/(JL^2)\). Cu \(k_t\ne 0\), inductanță și inerție pozitive, tensiunea poate influența ambele direcții de stare în timp, prin cuplajul curent–cuplu.</p>
<p>Dacă măsori doar viteza, \(C=[0\;1]\), ai \(CA=[k_t/J\;-b/J]\). Determinantul matricei cu rândurile \(C\) și \(CA\) este \(-k_t/J\). Intuitiv, două motoare cu aceeași viteză și curenți diferiți au accelerații diferite la aceeași sarcină. Modelul poate folosi această diferență pentru a distinge stările. Concluzia privește modelul cu intrare și sarcină cunoscute. Un cuplu de sarcină necunoscut poate imita efectul unui curent diferit, iar estimarea accelerației din encoder amplifică zgomotul.</p>
<h3>Plasează polii cu feedback din ambele stări</h3>
<p>Luăm un motor ipotetic cu \(R=1\,\Omega\), \(L=0{,}5\,\mathrm H\), \(J=0{,}02\,\mathrm{kg\,m^2}\), \(b=0{,}02\,\mathrm{N\,m\,s/rad}\) și constante \(k_e=0{,}1\,\mathrm{V\,s/rad}\), \(k_t=0{,}1\,\mathrm{N\,m/A}\). Lucrăm cu abateri de la echilibru. Dacă tensiunea de corecție este \(-k_c\Delta I-k_\omega\Delta\omega\), matricea buclei devine</p>
\[
A-BK=
\begin{bmatrix}
-2-2k_c &amp; -0{,}2-2k_\omega\\
5 &amp; -1
\end{bmatrix}
\]
<p>Alegem polii −3 și −5 pe secundă. Suma rădăcinilor trebuie să fie −8, deci \(-3-2k_c=-8\) și \(k_c=2{,}5\,\mathrm{V/A}\). Produsul trebuie să fie 15. Cu primul câștig fixat, determinantul devine \(8+10k_\omega\), deci \(k_\omega=0{,}7\,\mathrm{V\,s/rad}\). Astfel alegi dinamica erorilor în jurul punctului de lucru. Pe robot, curentul trebuie măsurat sau estimat, iar comanda este limitată de tensiunea disponibilă. Feedbackul pe stare este o altă structură decât PI-ul care acumulează eroarea de viteză.</p>
<p><strong>Exersează.</strong> Recalculează câștigurile pentru polii −4 și −5. Dacă modelul presupune \(k_t=0\), care stare își păstrează polul indiferent de feedbackul tensiunii?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-103">Vezi reconstrucția stării la lift</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-172">Compară cu plasarea polilor pentru PI</a></p>
<p><a href="https://ctms.engin.umich.edu/CTMS/index.php?example=Introduction&amp;section=ControlStateSpace">University of Michigan CTMS · Controlabilitate, observabilitate și plasarea polilor</a></p>
<h3>Ce îți spun polii despre un model discret?</h3>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_state_rank_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_state_rank_patches where public_id=item.public_id order by ordinal loop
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

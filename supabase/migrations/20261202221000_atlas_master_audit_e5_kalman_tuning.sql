-- Kalman audit: measurement variance and process covariance.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_kalman_tuning_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_kalman_tuning_patches values
  (999554, 100, $atlas_text$d8bb15bb3cf61b4376a2bd1d16b7560e$atlas_text$, $atlas_text$bf34535a0ab4dc14eb6d513c01809492$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Măsoară zgomotul, apoi verifică predicția</h3>
<p>Începe cu senzorul pe o referință fixă. Presupune că, pentru o distanță cunoscută de 10 cm, primești citirile 9, 10, 11, 12 și 13 cm. Media este 11 cm. Abaterea medie de +1 cm față de referință este un <strong>bias</strong>. Zgomotul descrie fluctuația în jurul mediei.</p>
<p>După ce scazi media, rămân abaterile −2, −1, 0, 1, 2 cm. Estimatorul varianței de eșantion folosește \(n-1\) deoarece media a fost estimată din aceleași date. Obții \((4+1+0+1+4)/4=2{,}5\,\mathrm{cm}^2\), un punct de pornire pentru \(R\). Creșterea lui \(R\) poate micșora reacția la citiri, dar nu corectează biasul. Dacă referința fixă confirmă offsetul și acesta se repetă, aplică o calibrare înainte de filtrare.</p>
<p>Acum urmărește inovația \(\nu=z-\hat x^-\), unde \(z\) este citirea, iar \(\hat x^-\) predicția. Dacă \(P^-=1\,\mathrm{cm}^2\) și \(R=2{,}5\,\mathrm{cm}^2\), filtrul anticipează o varianță a inovației de \(S=P^-+R=3{,}5\,\mathrm{cm}^2\), sub ipoteza de erori necorelate. O inovație de 4 cm este aproximativ \(4/\sqrt{3{,}5}=2{,}14\) abateri standard anticipate. Un singur punct mare poate apărea și când filtrul este calibrat. O secvență de abateri mari, întinse pe mai multe probe sau orientate în aceeași direcție, justifică verificarea modelului, a sincronizării și a senzorului.</p>
<p>În simulator, amplitudinea zgomotului generat și \(R\) presupus de filtru sunt controale separate. Modifică întâi \(R\) cu observațiile fixe. Uită-te la câștig și la eroarea de estimare. Mărește apoi fereastra fără observații. Graficul câștigului lasă gol în acea zonă, pentru că nu se face nicio corecție. La revenirea măsurătorilor poți citi câtă greutate primește prima observație.</p>
<p><strong>Exersează.</strong> Dacă dublezi toate abaterile față de medie, cu cât se schimbă varianța? Ce arată inovațiile dacă senzorul are un offset fix, iar modelul ancorează predicția la o referință calibrată?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=kalman">Compară Q, R, câștigul și eroarea în simulator</a> · <a href="https://ftcprogrammingatlas.com/node/999696">Construiește Q pentru unghi și viteză</a></p>
<p><a href="https://sreal.ucf.edu/wp-content/uploads/2017/02/kalman_intro.pdf#page=6">Welch și Bishop · Măsurarea și reglarea covarianțelor</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Măsoară zgomotul, apoi verifică predicția</h3>
<p>Începe cu senzorul pe o referință fixă. Presupune că, pentru o distanță cunoscută de 10 cm, primești citirile 9, 10, 11, 12 și 13 cm. Media este 11 cm. Abaterea medie de +1 cm față de referință este un <strong>bias</strong>. Zgomotul descrie fluctuația în jurul mediei.</p>
<p>După ce scazi media, rămân abaterile −2, −1, 0, 1, 2 cm. Estimatorul varianței de eșantion folosește \(n-1\) deoarece media a fost estimată din aceleași date. Obții \((4+1+0+1+4)/4=2{,}5\,\mathrm{cm}^2\), un punct de pornire pentru \(R\). Creșterea lui \(R\) poate micșora reacția la citiri, dar nu corectează biasul. Dacă referința fixă confirmă offsetul și acesta se repetă, aplică o calibrare înainte de filtrare.</p>
<p>Acum urmărește inovația \(\nu=z-\hat x^-\), unde \(z\) este citirea, iar \(\hat x^-\) predicția. Dacă \(P^-=1\,\mathrm{cm}^2\) și \(R=2{,}5\,\mathrm{cm}^2\), filtrul anticipează o varianță a inovației de \(S=P^-+R=3{,}5\,\mathrm{cm}^2\), sub ipoteza de erori necorelate. O inovație de 4 cm este aproximativ \(4/\sqrt{3{,}5}=2{,}14\) abateri standard anticipate. Un singur punct mare poate apărea și când filtrul este calibrat. O secvență de abateri mari, întinse pe mai multe probe sau orientate în aceeași direcție, justifică verificarea modelului, a sincronizării și a senzorului.</p>
<p>În simulator, amplitudinea zgomotului generat și \(R\) presupus de filtru sunt controale separate. Modifică întâi \(R\) cu observațiile fixe. Uită-te la câștig și la eroarea de estimare. Mărește apoi fereastra fără observații. Graficul câștigului lasă gol în acea zonă, pentru că nu se face nicio corecție. La revenirea măsurătorilor poți citi câtă greutate primește prima observație.</p>
<p><strong>Exersează.</strong> Dacă dublezi toate abaterile față de medie, cu cât se schimbă varianța? Ce arată inovațiile dacă senzorul are un offset fix, iar modelul ancorează predicția la o referință calibrată?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=kalman&amp;team=1">Compară Q, R, câștigul și eroarea în simulator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-241">Construiește Q pentru unghi și viteză</a></p>
<p><a href="https://sreal.ucf.edu/wp-content/uploads/2017/02/kalman_intro.pdf#page=6">Welch și Bishop · Măsurarea și reglarea covarianțelor</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999696, 241, $atlas_text$c8776b07b9bbafc1af9cd83c9eb38bff$atlas_text$, $atlas_text$da8eb0c1e030a4a02731d34eef781144$atlas_text$, 1, $atlas_text$<h3>Când cresc Q, R și P?</h3>$atlas_text$, $atlas_text$<h3>Construiește Q dintr-o accelerație necunoscută</h3>
<p>Modelul prezice unghiul și viteza unghiulară. Între două cadre, robotul poate avea o accelerație pe care predictorul n-o cunoaște. Dacă acea abatere de accelerație este aceeași pe durata pasului, împinge simultan unghiul și viteza. Asta explică de ce incertitudinile celor două stări pot deveni corelate.</p>
<p>Notăm abaterea de accelerație cu \(w_k\), cu medie zero și varianță \(\sigma_a^2\). Presupunem abateri independente între intervale. Într-un pas de durată \(h\), deviațiile față de predicție sunt \((h^2/2)w_k\) în unghi și \(h w_k\) în viteză. Înmulțește vectorul acestor două deviații cu transpusa lui, apoi ia media. Cum media lui \(w_k^2\) este \(\sigma_a^2\), obții:</p>
\[
Q=\sigma_a^2\begin{bmatrix}
h^4/4 &amp; h^3/2\\
h^3/2 &amp; h^2
\end{bmatrix}
\]
<p>Cu \(h=0{,}1\,\mathrm s\) și \(\sigma_a=0{,}8\,\mathrm{rad/s^2}\), varianța unghiului adăugată pe pas este 0,000016 rad², covarianța este 0,00032 rad²/s, iar varianța vitezei este 0,0064 rad²/s². Dacă dublezi intervalul și păstrezi aceeași ipoteză despre accelerație, aceste trei valori cresc de 16, 8 și 4 ori. Acest model presupune o abatere constantă pe fiecare interval. Zgomotul alb continuu integrat pe interval are o altă formulă. Alege modelul de zgomot înainte de a recalcula \(Q\) când \(h\) se schimbă.</p>
<p><strong>Exersează.</strong> Dacă înjumătățești abaterea standard a accelerației cu pasul fix, cum se schimbă toate elementele din \(Q\)? Dacă observația este un unghi, din ce probă ai putea estima \(R\) în rad²?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999554">Vezi cum estimezi R din citiri ale unei referințe fixe</a></p>
<h3>Când cresc Q, R și P?</h3>$atlas_text$, $atlas_text$<h3>Construiește Q dintr-o accelerație necunoscută</h3>
<p>Modelul prezice unghiul și viteza unghiulară. Între două cadre, robotul poate avea o accelerație pe care predictorul n-o cunoaște. Dacă acea abatere de accelerație este aceeași pe durata pasului, împinge simultan unghiul și viteza. Asta explică de ce incertitudinile celor două stări pot deveni corelate.</p>
<p>Notăm abaterea de accelerație cu \(w_k\), cu medie zero și varianță \(\sigma_a^2\). Presupunem abateri independente între intervale. Într-un pas de durată \(h\), deviațiile față de predicție sunt \((h^2/2)w_k\) în unghi și \(h w_k\) în viteză. Înmulțește vectorul acestor două deviații cu transpusa lui, apoi ia media. Cum media lui \(w_k^2\) este \(\sigma_a^2\), obții:</p>
\[
Q=\sigma_a^2\begin{bmatrix}
h^4/4 &amp; h^3/2\\
h^3/2 &amp; h^2
\end{bmatrix}
\]
<p>Cu \(h=0{,}1\,\mathrm s\) și \(\sigma_a=0{,}8\,\mathrm{rad/s^2}\), varianța unghiului adăugată pe pas este 0,000016 rad², covarianța este 0,00032 rad²/s, iar varianța vitezei este 0,0064 rad²/s². Dacă dublezi intervalul și păstrezi aceeași ipoteză despre accelerație, aceste trei valori cresc de 16, 8 și 4 ori. Acest model presupune o abatere constantă pe fiecare interval. Zgomotul alb continuu integrat pe interval are o altă formulă. Alege modelul de zgomot înainte de a recalcula \(Q\) când \(h\) se schimbă.</p>
<p><strong>Exersează.</strong> Dacă înjumătățești abaterea standard a accelerației cu pasul fix, cum se schimbă toate elementele din \(Q\)? Dacă observația este un unghi, din ce probă ai putea estima \(R\) în rad²?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-100">Vezi cum estimezi R din citiri ale unei referințe fixe</a></p>
<h3>Când cresc Q, R și P?</h3>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_kalman_tuning_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_kalman_tuning_patches where public_id=item.public_id order by ordinal loop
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

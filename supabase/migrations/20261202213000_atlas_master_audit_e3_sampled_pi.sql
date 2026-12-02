-- Master audit E3/06. Connect PI pole placement to a sampled control loop.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_sampled_pi_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_sampled_pi_patches values
  (999551, 97, $atlas_text$7d1759a49198d7142f1063b55ccc38dc$atlas_text$, $atlas_text$6d1a8c50c3ad47a13fae9e8837f759a7$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Separă perioada buclei de vârsta datelor</h3>
<p>În log sunt utile trei momente luate din același ceas monoton: începerea iterației, citirea efectivă a măsurătorii și trimiterea comenzii. Diferența dintre începuturile a două iterații îți dă perioada buclei. Diferența dintre citiri îți spune cât timp a trecut între probele folosite. Diferența dintre marcajul sursei și momentul în care folosești proba îți dă vârsta acesteia. Dacă ai doar momentul recepției, îl poți folosi ca reper local și consemna că momentul capturii rămâne necunoscut.</p>
<p>Să zicem că la 0, 20 și 40 ms rulează controlul, iar senzorul produce o probă nouă doar la 0 și 40 ms. La 20 ms ai o execuție nouă cu proba veche. Dacă derivezi o schimbare de 40 TPS între cele două citiri reale, intervalul este 40 ms și panta este 1.000 TPS/s. Dacă împarți la ultima perioadă a buclei, de 20 ms, obții 2.000 TPS/s. Notează separat când refolosești proba și cum folosești estimarea în bucla rapidă.</p>
<h3>Fă un replay înainte să alegi politica la pauză</h3>
<p>Ia o secvență ipotetică de intervale 20, 20, 160, 20, 20 ms. În intervalul de 160 ms, actuatorul păstrează mai mult vechea comandă. Chiar dacă integratorul primește timpul măsurat la revenire, o singură eroare citită la capăt nu îți spune cum a evoluat eroarea în timpul pauzei. Un replay cu perioadele în ordine îți permite să reproduci această situație. Dacă rulezi același număr de pași cu media intervalelor, ai altă succesiune de comenzi.</p>
<p>În practică, repetă testul cu o pauză injectată și marchează când măsurătoarea se învechește, când comanda se oprește sau trece în fallback și când bucla acceptă din nou date. Alege pragul pentru mecanism și starea lui. O pauză izolată și o buclă lentă în permanență sunt teste distincte.</p>
<p><strong>Verifică.</strong> Dacă două măsurători valide sunt separate de 30 ms, dar ultima iterație a durat 10 ms, ce interval folosești pentru derivată? Ce informații mai trebuie ca să estimezi varianța latenței?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999627">Vezi cum perioada de eșantionare schimbă polii unui PI</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Separă perioada buclei de vârsta datelor</h3>
<p>În log sunt utile trei momente luate din același ceas monoton: începerea iterației, citirea efectivă a măsurătorii și trimiterea comenzii. Diferența dintre începuturile a două iterații îți dă perioada buclei. Diferența dintre citiri îți spune cât timp a trecut între probele folosite. Diferența dintre marcajul sursei și momentul în care folosești proba îți dă vârsta acesteia. Dacă ai doar momentul recepției, îl poți folosi ca reper local și consemna că momentul capturii rămâne necunoscut.</p>
<p>Să zicem că la 0, 20 și 40 ms rulează controlul, iar senzorul produce o probă nouă doar la 0 și 40 ms. La 20 ms ai o execuție nouă cu proba veche. Dacă derivezi o schimbare de 40 TPS între cele două citiri reale, intervalul este 40 ms și panta este 1.000 TPS/s. Dacă împarți la ultima perioadă a buclei, de 20 ms, obții 2.000 TPS/s. Notează separat când refolosești proba și cum folosești estimarea în bucla rapidă.</p>
<h3>Fă un replay înainte să alegi politica la pauză</h3>
<p>Ia o secvență ipotetică de intervale 20, 20, 160, 20, 20 ms. În intervalul de 160 ms, actuatorul păstrează mai mult vechea comandă. Chiar dacă integratorul primește timpul măsurat la revenire, o singură eroare citită la capăt nu îți spune cum a evoluat eroarea în timpul pauzei. Un replay cu perioadele în ordine îți permite să reproduci această situație. Dacă rulezi același număr de pași cu media intervalelor, ai altă succesiune de comenzi.</p>
<p>În practică, repetă testul cu o pauză injectată și marchează când măsurătoarea se învechește, când comanda se oprește sau trece în fallback și când bucla acceptă din nou date. Alege pragul pentru mecanism și starea lui. O pauză izolată și o buclă lentă în permanență sunt teste distincte.</p>
<p><strong>Verifică.</strong> Dacă două măsurători valide sunt separate de 30 ms, dar ultima iterație a durat 10 ms, ce interval folosești pentru derivată? Ce informații mai trebuie ca să estimezi varianța latenței?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-172">Vezi cum perioada de eșantionare schimbă polii unui PI</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999627, 172, $atlas_text$7bc9c8ddd2432cc882a744be5abc97ef$atlas_text$, $atlas_text$c804f48440d5c92eba841a5a303f31b5$atlas_text$, 2, $atlas_text$<h3>Prerechizitul pentru polinomul caracteristic</h3>$atlas_text$, $atlas_text$<h3>Același PI, două perioade de eșantionare</h3>
<p>În modelul continuu, PI poate răspunde în fiecare moment. Pe Hub, citești viteza la începutul unui pas, calculezi o comandă și o lași aplicată până la următoarea actualizare. Dacă apare o schimbare între citiri, controlerul continuă temporar să folosească decizia veche. Asta se întâmplă chiar dacă modelul motorului este exact.</p>
<p>Păstrăm \(T=0{,}5\,\mathrm{s}\), \(g=2\) unități de viteză/V, \(k_P=1\) și \(k_I=2\) în unitățile modelului. Lucrăm cu abateri în jurul unei ținte constante: \(x_k\) este viteza minus ținta, \(I_k\) este integrala erorii față de valoarea sa la echilibru, iar \(u_k\) este tensiunea în plus față de echilibru. Astfel, eroarea este \(-x_k\). Calculăm comanda folosind integrala veche, apoi permitem integralei să se actualizeze pentru pasul următor. Ordinea acestor două calcule face parte din modelul ales.</p>
\[
u_k=-k_Px_k+k_I I_k,
\qquad I_{k+1}=I_k-hx_k
\]
<p>Intervalul \(h\) este în secunde. De-a lungul intervalului, comanda rămâne fixă. Motorul se apropie exponențial de viteza de echilibru \(gu_k\), cu diferența inițială \(x_k-gu_k\). După \(h\) secunde rămâne fracția \(a=e^{-h/T}\) din diferență, deci \(x_{k+1}=a x_k+b u_k\), unde \(b=g(1-a)\). Partea motorului este soluția exactă pentru comandă menținută, iar integrala controlerului este o actualizare dreptunghiulară.</p>
\[
\begin{bmatrix}x_{k+1}\\I_{k+1}\end{bmatrix}
=
\begin{bmatrix}
a-bk_P &amp; bk_I\\
-h &amp; 1
\end{bmatrix}
\begin{bmatrix}x_k\\I_k\end{bmatrix}
\]
<p>O valoare proprie \(z\) a matricei înmulțește modul său la fiecare pas. După \(n\) pași, modelul îl înmulțește cu \(z^n\). De aceea caută \(|z|&lt;1\) pentru fiecare pol discret. Pentru cei doi poli ai matricei de mai sus, suma este urma, iar produsul este determinantul. Folosești acești doi coeficienți în polinomul \(z^2-\operatorname{tr}(M)z+\det(M)\), unde \(M\) este matricea.</p>
<table><thead><tr><th>Perioada fixă</th><th>Poli calculați</th><th>Ce prezice modelul</th></tr></thead><tbody>
<tr><td>20 ms</td><td>0,9591 și 0,9232</td><td>Ambele moduri scad de la pas la pas.</td></tr>
<tr><td>750 ms</td><td>−0,1653 ± 0,9862i</td><td>Modul 1. Perechea complexă produce oscilație care persistă.</td></tr>
<tr><td>800 ms</td><td>−0,1972 ± 1,0587i</td><td>Modul 1,0769. Oscilația crește în modelul liniar.</td></tr>
</tbody></table>
<p>Poți regăsi pragul de 750 ms fără să încerci perioade la întâmplare. Înlocuiește coeficienții în determinant. Dacă \(h_s\) este valoarea numerică a perioadei în secunde, atunci \(\det(M)=a+2(1-a)(2h_s-1)=1+(1-a)(4h_s-3)\). În jurul trecerii, polii sunt conjugați complecși. Produsul lor este \(z\bar z=|z|^2\), deci trecerea prin cerc are loc atunci când determinantul ajunge la 1. Pentru \(h&gt;0\), factorul \(1-a\) este pozitiv, iar egalitatea cere \(h_s=3/4\).</p>
<p>Cu perioada de 800 ms repetată, calculele au folosit aceeași comandă prea mult la fiecare pas. Valorile \(e^{-2h}\) și \(e^{-4h}\) ar descrie eșantioane ale buclei continue închise. Aici discretizăm motorul și închidem separat bucla prin PI-ul calculat la mostre. Cele două operații produc matrici diferite. Un singur interval întârziat schimbă o tranziție și poate produce un șoc. Tabelul descrie perioade constante, iar cazul unei pauze izolate se verifică prin succesiunea reală de intervale.</p>
<p><strong>Exersează.</strong> Pune \(k_I=0\) și urmărește doar ecuația pentru viteză. Cum depinde factorul ei de \(h\)? De ce apar pragurile de 750 și 800 ms numai pentru modelul și ordinea de calcul folosite aici?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pi-sampled">Deschide laboratorul PI eșantionat</a> · <a href="https://ftcprogrammingatlas.com/node/999551">Vezi cum măsori intervalele într-un loop FTC</a></p>
<p><a href="https://ctms.engin.umich.edu/CTMS/index.php?example=Introduction&amp;section=ControlDigital">University of Michigan CTMS · Model discret și zero-order hold</a></p>
<h3>Prerechizitul pentru polinomul caracteristic</h3>$atlas_text$, $atlas_text$<h3>Același PI, două perioade de eșantionare</h3>
<p>În modelul continuu, PI poate răspunde în fiecare moment. Pe Hub, citești viteza la începutul unui pas, calculezi o comandă și o lași aplicată până la următoarea actualizare. Dacă apare o schimbare între citiri, controlerul continuă temporar să folosească decizia veche. Asta se întâmplă chiar dacă modelul motorului este exact.</p>
<p>Păstrăm \(T=0{,}5\,\mathrm{s}\), \(g=2\) unități de viteză/V, \(k_P=1\) și \(k_I=2\) în unitățile modelului. Lucrăm cu abateri în jurul unei ținte constante: \(x_k\) este viteza minus ținta, \(I_k\) este integrala erorii față de valoarea sa la echilibru, iar \(u_k\) este tensiunea în plus față de echilibru. Astfel, eroarea este \(-x_k\). Calculăm comanda folosind integrala veche, apoi permitem integralei să se actualizeze pentru pasul următor. Ordinea acestor două calcule face parte din modelul ales.</p>
\[
u_k=-k_Px_k+k_I I_k,
\qquad I_{k+1}=I_k-hx_k
\]
<p>Intervalul \(h\) este în secunde. De-a lungul intervalului, comanda rămâne fixă. Motorul se apropie exponențial de viteza de echilibru \(gu_k\), cu diferența inițială \(x_k-gu_k\). După \(h\) secunde rămâne fracția \(a=e^{-h/T}\) din diferență, deci \(x_{k+1}=a x_k+b u_k\), unde \(b=g(1-a)\). Partea motorului este soluția exactă pentru comandă menținută, iar integrala controlerului este o actualizare dreptunghiulară.</p>
\[
\begin{bmatrix}x_{k+1}\\I_{k+1}\end{bmatrix}
=
\begin{bmatrix}
a-bk_P &amp; bk_I\\
-h &amp; 1
\end{bmatrix}
\begin{bmatrix}x_k\\I_k\end{bmatrix}
\]
<p>O valoare proprie \(z\) a matricei înmulțește modul său la fiecare pas. După \(n\) pași, modelul îl înmulțește cu \(z^n\). De aceea caută \(|z|&lt;1\) pentru fiecare pol discret. Pentru cei doi poli ai matricei de mai sus, suma este urma, iar produsul este determinantul. Folosești acești doi coeficienți în polinomul \(z^2-\operatorname{tr}(M)z+\det(M)\), unde \(M\) este matricea.</p>
<table><thead><tr><th>Perioada fixă</th><th>Poli calculați</th><th>Ce prezice modelul</th></tr></thead><tbody>
<tr><td>20 ms</td><td>0,9591 și 0,9232</td><td>Ambele moduri scad de la pas la pas.</td></tr>
<tr><td>750 ms</td><td>−0,1653 ± 0,9862i</td><td>Modul 1. Perechea complexă produce oscilație care persistă.</td></tr>
<tr><td>800 ms</td><td>−0,1972 ± 1,0587i</td><td>Modul 1,0769. Oscilația crește în modelul liniar.</td></tr>
</tbody></table>
<p>Poți regăsi pragul de 750 ms fără să încerci perioade la întâmplare. Înlocuiește coeficienții în determinant. Dacă \(h_s\) este valoarea numerică a perioadei în secunde, atunci \(\det(M)=a+2(1-a)(2h_s-1)=1+(1-a)(4h_s-3)\). În jurul trecerii, polii sunt conjugați complecși. Produsul lor este \(z\bar z=|z|^2\), deci trecerea prin cerc are loc atunci când determinantul ajunge la 1. Pentru \(h&gt;0\), factorul \(1-a\) este pozitiv, iar egalitatea cere \(h_s=3/4\).</p>
<p>Cu perioada de 800 ms repetată, calculele au folosit aceeași comandă prea mult la fiecare pas. Valorile \(e^{-2h}\) și \(e^{-4h}\) ar descrie eșantioane ale buclei continue închise. Aici discretizăm motorul și închidem separat bucla prin PI-ul calculat la mostre. Cele două operații produc matrici diferite. Un singur interval întârziat schimbă o tranziție și poate produce un șoc. Tabelul descrie perioade constante, iar cazul unei pauze izolate se verifică prin succesiunea reală de intervale.</p>
<p><strong>Exersează.</strong> Pune \(k_I=0\) și urmărește doar ecuația pentru viteză. Cum depinde factorul ei de \(h\)? De ce apar pragurile de 750 și 800 ms numai pentru modelul și ordinea de calcul folosite aici?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pi-sampled&amp;team=1">Deschide laboratorul PI eșantionat</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-97">Vezi cum măsori intervalele într-un loop FTC</a></p>
<p><a href="https://ctms.engin.umich.edu/CTMS/index.php?example=Introduction&amp;section=ControlDigital">University of Michigan CTMS · Model discret și zero-order hold</a></p>
<h3>Prerechizitul pentru polinomul caracteristic</h3>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_sampled_pi_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_sampled_pi_patches where public_id=item.public_id order by ordinal loop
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

-- Autonomy audit: cubic and quintic Hermite lane transitions.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_hermite_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_hermite_patches values
  (999622, 167, $atlas_text$a8ae994d8267ac03be2e40a70b6128a1$atlas_text$, $atlas_text$b3f93c8a5e9eef01e7736c602d6baf21$atlas_text$, 1, $atlas_text$<p><strong>Mai departe</strong>$atlas_text$, $atlas_text$<h3>Construiește o schimbare de bandă cu două tangente orizontale</h3>
<p>Robotul trebuie să înainteze 12 inci și să se deplaseze lateral 8 inci. La început și la final vrei ca drumul să fie orientat înainte. Imaginează-ți două săgeți orizontale, una prinsă în fiecare capăt. Între ele, curba trebuie să urce lin. Pentru un prim exemplu alegem \(x(u)=12u\), unde \(u\) este un parametru fără unitate între 0 și 1. Rămâne să construim \(y(u)\) cu valorile 0 și 8 la capete și cu derivata zero la ambele capete.</p>
<p>Putem folosi cubica dedusă mai sus și înmulți coordonata laterală cu 8. Rezultă \(y(u)=8(3u^2-2u^3)\). La \(u=1/4\), poziția este \((3;1{,}25)\,\mathrm{in}\). Derivând, obținem \(x'=12\) și \(y'=48u(1-u)\), deci la același punct tangenta este proporțională cu \((12;9)\). Raportul 9/12 dă panta drumului în acel punct. La capete, vectorul derivată este \((12;0)\); coordonata laterală încetează să se schimbe instantaneu, în timp ce drumul continuă înainte.</p>
<p>Conversia Hermite → Bézier din paragraful precedent produce controalele \((0;0)\), \((4;0)\), \((8;8)\) și \((12;8)\), în inci. Poți desena curba folosind fie condițiile de la capete, fie aceste patru puncte. În ambele reprezentări, mărimea 12 din vectorul derivată este exprimată în inci pe unitate de parametru. Pentru viteză fizică trebuie să știi cât de repede schimbă profilul parametrul \(u\) în timp.</p>
<h3>Poți pleca de pe o dreaptă fără salt de curbură?</h3>
<p>Înainte de schimbarea de bandă, imaginează-ți că robotul urmează o dreaptă orizontală. Pe dreaptă curbura este zero. La intrarea în cubică, tangenta rămâne orizontală, dar \(y''(0)=48\). Cu \(x''=0\), formula curburii cu semn se simplifică la:</p>
\[
\kappa=\frac{12y''}{(12^2+(y')^2)^{3/2}}.
\]
<p>La început găsim \(\kappa=48/12^2=1/3\,\mathrm{in}^{-1}\). La capătul celălalt obținem \(-1/3\,\mathrm{in}^{-1}\). La o viteză de 12 in/s, curbura de intrare ar cere \(v^2\kappa=48\,\mathrm{in/s^2}\) de accelerație normală, după valoarea zero de pe dreaptă. Îmbinarea are o tangentă comună, iar curbura sare.</p>
<p>Pe această construcție, gradul trei are deja cei patru coeficienți determinați de poziții și derivatele întâi. Ca să ceri și curbură zero la ambele capete, unde \(y'=0\) și \(x'=12\), mai ai nevoie de \(y''(0)=y''(1)=0\). Quintica îți dă două condiții suplimentare de proiectare. Pentru două segmente separate, verifică valorile efective chiar în punctul comun, deoarece simpla denumire a curbei nu stabilește calitatea îmbinării.</p>
<p><strong>Exersează.</strong> La \(u=1/2\), calculează panta și curbura cubicii. Dacă dublezi viteza fizică la intrare, cu ce factor se schimbă accelerația normală cerută?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=hermite-transition">Compară cubica și quintica în același grafic</a> · <a href="https://ftcprogrammingatlas.com/node/999628">Construiește polinomul cu șase condiții</a></p>
<p><strong>Mai departe</strong>$atlas_text$, $atlas_text$<h3>Construiește o schimbare de bandă cu două tangente orizontale</h3>
<p>Robotul trebuie să înainteze 12 inci și să se deplaseze lateral 8 inci. La început și la final vrei ca drumul să fie orientat înainte. Imaginează-ți două săgeți orizontale, una prinsă în fiecare capăt. Între ele, curba trebuie să urce lin. Pentru un prim exemplu alegem \(x(u)=12u\), unde \(u\) este un parametru fără unitate între 0 și 1. Rămâne să construim \(y(u)\) cu valorile 0 și 8 la capete și cu derivata zero la ambele capete.</p>
<p>Putem folosi cubica dedusă mai sus și înmulți coordonata laterală cu 8. Rezultă \(y(u)=8(3u^2-2u^3)\). La \(u=1/4\), poziția este \((3;1{,}25)\,\mathrm{in}\). Derivând, obținem \(x'=12\) și \(y'=48u(1-u)\), deci la același punct tangenta este proporțională cu \((12;9)\). Raportul 9/12 dă panta drumului în acel punct. La capete, vectorul derivată este \((12;0)\); coordonata laterală încetează să se schimbe instantaneu, în timp ce drumul continuă înainte.</p>
<p>Conversia Hermite → Bézier din paragraful precedent produce controalele \((0;0)\), \((4;0)\), \((8;8)\) și \((12;8)\), în inci. Poți desena curba folosind fie condițiile de la capete, fie aceste patru puncte. În ambele reprezentări, mărimea 12 din vectorul derivată este exprimată în inci pe unitate de parametru. Pentru viteză fizică trebuie să știi cât de repede schimbă profilul parametrul \(u\) în timp.</p>
<h3>Poți pleca de pe o dreaptă fără salt de curbură?</h3>
<p>Înainte de schimbarea de bandă, imaginează-ți că robotul urmează o dreaptă orizontală. Pe dreaptă curbura este zero. La intrarea în cubică, tangenta rămâne orizontală, dar \(y''(0)=48\). Cu \(x''=0\), formula curburii cu semn se simplifică la:</p>
\[
\kappa=\frac{12y''}{(12^2+(y')^2)^{3/2}}.
\]
<p>La început găsim \(\kappa=48/12^2=1/3\,\mathrm{in}^{-1}\). La capătul celălalt obținem \(-1/3\,\mathrm{in}^{-1}\). La o viteză de 12 in/s, curbura de intrare ar cere \(v^2\kappa=48\,\mathrm{in/s^2}\) de accelerație normală, după valoarea zero de pe dreaptă. Îmbinarea are o tangentă comună, iar curbura sare.</p>
<p>Pe această construcție, gradul trei are deja cei patru coeficienți determinați de poziții și derivatele întâi. Ca să ceri și curbură zero la ambele capete, unde \(y'=0\) și \(x'=12\), mai ai nevoie de \(y''(0)=y''(1)=0\). Quintica îți dă două condiții suplimentare de proiectare. Pentru două segmente separate, verifică valorile efective chiar în punctul comun, deoarece simpla denumire a curbei nu stabilește calitatea îmbinării.</p>
<p><strong>Exersează.</strong> La \(u=1/2\), calculează panta și curbura cubicii. Dacă dublezi viteza fizică la intrare, cu ce factor se schimbă accelerația normală cerută?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=hermite-transition&amp;team=1">Compară cubica și quintica în același grafic</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-173">Construiește polinomul cu șase condiții</a></p>
<p><strong>Mai departe</strong>$atlas_text$),
  (999628, 173, $atlas_text$88c10d5555659ff5d220c7f707fb6b18$atlas_text$, $atlas_text$38e220b027ac82c0011f0f0de923651a$atlas_text$, 1, $atlas_text$<p><strong>Mai departe</strong>$atlas_text$, $atlas_text$<h3>Reconstruiește quintica pentru orice set de date la capete</h3>
<p>Exemplul precedent avea poziții și derivate alese să simplifice calculele. Într-un segment general, o coordonată pornește din \(p_0\) și ajunge în \(p_1\). Derivatele în parametrul geometric \(u\in[0,1]\) sunt \(d_0,d_1\), iar derivatele a doua sunt \(a_0,a_1\). Aplicăm aceeași construcție separat pentru X și Y. După ce fixăm datele de la început, rămân doar trei coeficienți necunoscuți:</p>
\[
p(u)=p_0+d_0u+\tfrac12a_0u^2+A u^3+B u^4+C u^5.
\]
<p>Imaginează-ți că ai extrapola până la celălalt capăt folosind doar primii trei termeni. Erorile rămase, adică valoarea dorită minus extrapolare, sunt \(r_0=p_1-p_0-d_0-a_0/2\), \(r_1=d_1-d_0-a_0\) și \(r_2=a_1-a_0\). Termenii de ordin trei, patru și cinci trebuie să acopere exact aceste diferențe. Evaluăm funcția și cele două derivate la 1:</p>
\[
\begin{aligned}
A+B+C&=r_0,\\
3A+4B+5C&=r_1,\\
6A+12B+20C&=r_2.
\end{aligned}
\]
<p>Scădem de trei ori prima ecuație din a doua și de șase ori prima din a treia. Obținem \(B+2C=r_1-3r_0\) și \(6B+14C=r_2-6r_0\). Eliminând \(B\), rezultă \(C=6r_0-3r_1+r_2/2\). Înlocuind înapoi, obținem \(B=-15r_0+7r_1-r_2\) și \(A=10r_0-4r_1+r_2/2\). Pentru schimbarea de bandă de 8 in, cu ambele derivate laterale și ambele derivate a doua laterale zero, \(r_0=8\), \(r_1=r_2=0\). Coeficienții sunt 80, −120 și 48.</p>
<h3>Ce se schimbă în viraj?</h3>
<p>Păstrăm \(x=12u\). În comparație cu exemplul cubic, quintica are curbură zero la intrarea și ieșirea din schimbarea de bandă fiindcă \(x''=y''=0\) acolo. În interior trebuie totuși să facă deplasarea laterală de 8 in. La \(u=1/2\), derivata laterală a cubicii este 12, iar cea a quinticii este 15. Quintica folosește o pantă mai mare în zona centrală, în acest exemplu. Curbura este zero la punctul de inflexiune al ambelor. O tangentă mai înclinată într-un punct și curbura acolo descriu proprietăți diferite ale drumului.</p>
<p>Poți descrie aceeași quintică folosind șase controale Bézier. Dacă pozițiile la capete sunt \(P_0\) și \(P_5\), pentru o singură coordonată se obține \(P_1=P_0+d_0/5\), \(P_4=P_5-d_1/5\). Diferențele de ordinul doi sunt \(20(P_2-2P_1+P_0)=a_0\) și \(20(P_5-2P_4+P_3)=a_1\). Factorul 20 vine din derivarea succesivă a gradelor cinci și patru. Astfel rezolvi pentru controalele rămase \(P_2\) și \(P_3\). Echivalența urmează din aceleași șase condiții: diferența a două polinoame care le respectă are rădăcini triple la 0 și 1, iar un polinom nenul de grad cel mult cinci nu poate avea ambele rădăcini triple.</p>
<p>Builderul Road Runner core 1.0.1 folosește cazul cu a doua derivată zero la ambele capete. Pentru un segment între \((0;0)\) și \((12;8)\) cu tangente orizontale, distanța dreaptă între capete este \(\sqrt{12^2+8^2}\approx14{,}42\,\mathrm{in}\), deci modulul derivatelor sale inițiale este 14,42 în parametrul intern. Laboratorul de aici fixează \(x'=12\) ca să poți compara izolat coordonata laterală. Builderul reparametrizează apoi traseul după lungime de arc. Profilul temporal și heading-ul trebuie analizate pentru comanda fizică.</p>
<p><strong>Exersează.</strong> În laborator, pune derivata a doua laterală finală la −48 in per unitate de parametru la pătrat. Ce curbură obții la ieșire? Cu direcția orizontală și \(x'=12\), cât ar trebui să fie această derivată pentru o rază de 6 in și semn pozitiv?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=hermite-transition">Variază derivata a doua și viteza fizică</a> · <a href="https://ftcprogrammingatlas.com/node/999622">Revino la condițiile cubicii Hermite</a></p>
<p><strong>Mai departe</strong>$atlas_text$, $atlas_text$<h3>Reconstruiește quintica pentru orice set de date la capete</h3>
<p>Exemplul precedent avea poziții și derivate alese să simplifice calculele. Într-un segment general, o coordonată pornește din \(p_0\) și ajunge în \(p_1\). Derivatele în parametrul geometric \(u\in[0,1]\) sunt \(d_0,d_1\), iar derivatele a doua sunt \(a_0,a_1\). Aplicăm aceeași construcție separat pentru X și Y. După ce fixăm datele de la început, rămân doar trei coeficienți necunoscuți:</p>
\[
p(u)=p_0+d_0u+\tfrac12a_0u^2+A u^3+B u^4+C u^5.
\]
<p>Imaginează-ți că ai extrapola până la celălalt capăt folosind doar primii trei termeni. Erorile rămase, adică valoarea dorită minus extrapolare, sunt \(r_0=p_1-p_0-d_0-a_0/2\), \(r_1=d_1-d_0-a_0\) și \(r_2=a_1-a_0\). Termenii de ordin trei, patru și cinci trebuie să acopere exact aceste diferențe. Evaluăm funcția și cele două derivate la 1:</p>
\[
\begin{aligned}
A+B+C&=r_0,\\
3A+4B+5C&=r_1,\\
6A+12B+20C&=r_2.
\end{aligned}
\]
<p>Scădem de trei ori prima ecuație din a doua și de șase ori prima din a treia. Obținem \(B+2C=r_1-3r_0\) și \(6B+14C=r_2-6r_0\). Eliminând \(B\), rezultă \(C=6r_0-3r_1+r_2/2\). Înlocuind înapoi, obținem \(B=-15r_0+7r_1-r_2\) și \(A=10r_0-4r_1+r_2/2\). Pentru schimbarea de bandă de 8 in, cu ambele derivate laterale și ambele derivate a doua laterale zero, \(r_0=8\), \(r_1=r_2=0\). Coeficienții sunt 80, −120 și 48.</p>
<h3>Ce se schimbă în viraj?</h3>
<p>Păstrăm \(x=12u\). În comparație cu exemplul cubic, quintica are curbură zero la intrarea și ieșirea din schimbarea de bandă fiindcă \(x''=y''=0\) acolo. În interior trebuie totuși să facă deplasarea laterală de 8 in. La \(u=1/2\), derivata laterală a cubicii este 12, iar cea a quinticii este 15. Quintica folosește o pantă mai mare în zona centrală, în acest exemplu. Curbura este zero la punctul de inflexiune al ambelor. O tangentă mai înclinată într-un punct și curbura acolo descriu proprietăți diferite ale drumului.</p>
<p>Poți descrie aceeași quintică folosind șase controale Bézier. Dacă pozițiile la capete sunt \(P_0\) și \(P_5\), pentru o singură coordonată se obține \(P_1=P_0+d_0/5\), \(P_4=P_5-d_1/5\). Diferențele de ordinul doi sunt \(20(P_2-2P_1+P_0)=a_0\) și \(20(P_5-2P_4+P_3)=a_1\). Factorul 20 vine din derivarea succesivă a gradelor cinci și patru. Astfel rezolvi pentru controalele rămase \(P_2\) și \(P_3\). Echivalența urmează din aceleași șase condiții: diferența a două polinoame care le respectă are rădăcini triple la 0 și 1, iar un polinom nenul de grad cel mult cinci nu poate avea ambele rădăcini triple.</p>
<p>Builderul Road Runner core 1.0.1 folosește cazul cu a doua derivată zero la ambele capete. Pentru un segment între \((0;0)\) și \((12;8)\) cu tangente orizontale, distanța dreaptă între capete este \(\sqrt{12^2+8^2}\approx14{,}42\,\mathrm{in}\), deci modulul derivatelor sale inițiale este 14,42 în parametrul intern. Laboratorul de aici fixează \(x'=12\) ca să poți compara izolat coordonata laterală. Builderul reparametrizează apoi traseul după lungime de arc. Profilul temporal și heading-ul trebuie analizate pentru comanda fizică.</p>
<p><strong>Exersează.</strong> În laborator, pune derivata a doua laterală finală la −48 in per unitate de parametru la pătrat. Ce curbură obții la ieșire? Cu direcția orizontală și \(x'=12\), cât ar trebui să fie această derivată pentru o rază de 6 in și semn pozitiv?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=hermite-transition&amp;team=1">Variază derivata a doua și viteza fizică</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-167">Revino la condițiile cubicii Hermite</a></p>
<p><strong>Mai departe</strong>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_hermite_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_hermite_patches where public_id=item.public_id order by ordinal loop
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

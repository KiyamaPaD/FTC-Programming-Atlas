-- Master audit lot E2/01. Make the mathematical prerequisites usable in the FTC curriculum.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_math_patch (
  public_id bigint primary key, team_node_id bigint not null unique,
  global_md5 text not null, team_md5 text not null,
  anchor text not null, replacement text not null
) on commit drop;

insert into audit_math_patch values
  (999592, 138, $atlas_text$b77da7d317a0833d6d64e9321f386311$atlas_text$, $atlas_text$0831e1674f16a63c6738f9b08c398d6f$atlas_text$, $atlas_text$<h2>5. Verifică înainte să treci la PIDF</h2>$atlas_text$, $atlas_text$<h2>5. Calculează o iterație de PID de mână</h2>
<p>Folosește aceleași două momente de mai sus. Eroarea e 200 TPS la 0,2 s și 100 TPS la 0,4 s. Presupune că suma semnată A adunată până la 0,2 s este 30 TPS·s. Cu dreptunghiul din dreapta mai adaugi \(100\cdot0{,}2=20\) TPS·s, deci A devine 50 TPS·s. Panta estimată a erorii este −500 TPS/s. Ai acum trei intrări cu unități diferite și vrei ca toate să producă fracții de comandă.</p>
<table><thead><tr><th>Termen</th><th>Mărimea în acest pas</th><th>Câștig ilustrativ</th><th>Contribuție</th></tr></thead><tbody>
<tr><td>P</td><td>+100 TPS</td><td>0,002 comandă/TPS</td><td>+0,20</td></tr>
<tr><td>I</td><td>+50 TPS·s</td><td>0,001 comandă/(TPS·s)</td><td>+0,05</td></tr>
<tr><td>D</td><td>−500 TPS/s</td><td>0,0001 comandă/(TPS/s)</td><td>−0,05</td></tr>
</tbody></table>
<p>Suma este 0,20 înainte de feedforward și limitare. Deși încă ești sub țintă, D scade comanda fiindcă eroarea dispare deja rapid. Aceasta este o iterație ilustrativă. Câștigurile au sens numai împreună cu unitățile și convențiile acestui exemplu. Dacă pui 200 ms ca numărul 200 într-o buclă care așteaptă secunde, aria crește de o mie de ori prea mult și panta devine de o mie de ori prea mică.</p>
<p><strong>Ce se întâmplă dacă iese același timestamp?</strong> Nu împărți la zero. Înainte de calcul, verifică dacă observația este nouă în domeniul corect de timp. Două eșantioane succesive pot raporta aceeași viteză și totuși să fie două măsurători valide. Timestamp-ul spune dacă sunt observații distincte. Pentru prima probă, încă nu ai perechea necesară estimării derivatei.</p>
<p><strong>Un exercițiu în plus.</strong> Dacă la a doua probă ținta crește la 1300 TPS și viteza rămâne 1100 TPS, eroarea devine 200 TPS. Derivata clasică a erorii între cele două probe este acum zero. Viteza tot a crescut cu 100 TPS. De aici vine diferența dintre derivarea erorii și derivarea măsurării cu semn minus. <a href="{{999689}}">Exemplul concret din FTCLib</a> arată convenția acelei implementări.</p>
<h2>6. Verifică înainte să treci la PIDF</h2>$atlas_text$),
  (999684, 229, $atlas_text$4ca3fe3b81a2c18e091bf97eda790539$atlas_text$, $atlas_text$5ce3c558a271949ebf0f64581ee47bf4$atlas_text$, $atlas_text$<h3>Cum se schimbă panta însăși?</h3>$atlas_text$, $atlas_text$<h3>Verifică Jacobianul cu un al doilea pas</h3>
<p>Pentru \(F(x,y)=(x+y^2,xy)\), dacă treci de la x = 1, y = 2 la x = 1, y = 2,01, creșterile exacte ale ieșirilor sunt 0,0401 și 0,01. Împărțind la pasul 0,01, coloana estimată numeric este (4,01; 1), aproape de a doua coloană exactă (4; 1). Cu un pas de 0,001 obții (4,001; 1). Diferența rămasă vine din termenul pătratic al lui y. În practică, un pas prea mic poate face scăderea sensibilă la rotunjirea numerelor.</p>
<p>Formal, pentru o funcție diferențiabilă la p, variația este \(F(p+\delta)-F(p)=J_F(p)\delta+r(\delta)\), unde \(\lVert r(\delta)\rVert/\lVert\delta\rVert\) tinde la zero când pasul tinde la zero. Înmulțirea cu Jacobianul descrie partea liniară. Restul spune cât ai greșit folosind acel model într-o vecinătate. La trei intrări și două ieșiri, produsul trebuie să transforme un vector cu trei componente într-unul cu două, deci Jacobianul are dimensiunea 2 × 3. Această verificare prinde ușor o transpunere accidentală.</p>
<h3>Cum se schimbă panta însăși?</h3>$atlas_text$),
  (999685, 230, $atlas_text$d55cc27e38d949d79bbf5a51f64155e0$atlas_text$, $atlas_text$b7a76cac0a8ce62ee89b0765d1c997c9$atlas_text$, $atlas_text$<h3>Determinantul măsoară aria cu semn</h3>$atlas_text$, $atlas_text$<h3>Aceeași săgeată, coordonate diferite</h3>
<p>În coordonatele terenului, alege pentru robot direcțiile locale înainte \(i_R=(0,1)\) și stânga \(j_R=(-1,0)\). Acesta este un robot rotit cu 90° față de axa x a terenului. Deplasarea \((2,1)\) în reperul robotului înseamnă de două ori înainte și o dată spre stânga. În reperul terenului este \(2i_R+j_R=(-1,2)\). Matricea \(R=\begin{bmatrix}0&-1\\1&0\end{bmatrix}\) are direcțiile locale pe coloane, exprimate pe teren. Ea schimbă coordonatele de la robot la teren. Răspunsul invers vine din \(R^{-1}=R^T\), fiindcă cele două coloane au lungimea 1 și sunt perpendiculare.</p>
<p>Poți verifica drumul invers direct. Produsul scalar dintre vectorul terenului (−1,2) și direcția înainte (0,1) dă 2. Produsul cu direcția stânga (−1,0) dă 1. Pentru o bază oblică, această regulă cu produse scalare în coloane nu mai este suficientă. Rezolvi sistemul liniar care reconstruiește vectorul ca sumă a coloanelor. Pentru poziții absolute trebuie și originea reperului, adică o translație. Matricea R singură este suficientă pentru a transforma o deplasare ori o viteză în modelul de aici.</p>
<h3>Determinantul măsoară aria cu semn</h3>$atlas_text$),
  (999687, 232, $atlas_text$24bfd8356ef1e85288b3f07f38dce047$atlas_text$, $atlas_text$b46e7ddad2bac8ce08963d2adfb001cf$atlas_text$, $atlas_text$<h3>De ce încercăm o soluție exponențială?</h3>$atlas_text$, $atlas_text$<h3>Intrarea se schimbă în timpul probei</h3>
<p>În \(\dot y+ky=u(t)\) cu k constant, înmulțește cu \(e^{kt}\). În stânga apare derivata produsului \((e^{kt}y)'\). Integrează ambele părți de la zero până la t și împarte prin \(e^{kt}\). Rezultă \(y(t)=e^{-kt}y_0+\int_0^t e^{-k(t-s)}u(s)\,\mathrm ds\). Primul termen provine din starea inițială. Al doilea adună efectele intrării la timpii s. O intrare mai veche este atenuată mai mult când k este pozitiv. Pentru u constant recuperezi soluția de echilibru deja discutată.</p>
<p>Pe o buclă cu pas h, aproximarea Euler este \(y_{n+1}=y_n+h(u_n-ky_n)\). Fără intrare, factorul unui pas e \(1-kh\). Pentru k = 2 s⁻¹ și h = 0,1 s, Euler folosește 0,8. Soluția exactă discretizată folosește \(e^{-0{,}2}\approx0{,}819\). La h = 1,1 s, Euler folosește −1,2 și prezice o amplitudine crescătoare cu semn alternant, chiar dacă soluția continuă scade. Dacă o simulare explodează, verifică metoda și pasul înainte să concluzionezi că modelul fizic este instabil.</p>
<h3>De ce încercăm o soluție exponențială?</h3>$atlas_text$);

do $apply$
declare
  item record;
  g_body text;
  t_body text;
  pidf_team_id bigint;
begin
  select id into strict pidf_team_id from public.atlas_team_nodes
    where project_id='ftc-main' and team_id=1 and source_public_node_id=999689;
  for item in select * from audit_math_patch order by public_id loop
    select content into strict g_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict t_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_node_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(g_body) is distinct from item.global_md5 or md5(t_body) is distinct from item.team_md5
       or cardinality(string_to_array(g_body,item.anchor)) <> 2
       or cardinality(string_to_array(t_body,item.anchor)) <> 2 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    update public.atlas_nodes
      set content=replace(g_body,item.anchor,replace(item.replacement,'{{999689}}','https://ftcprogrammingatlas.com/node/999689'))
      where project_id='ftc-main' and id=item.public_id;

    update public.atlas_team_nodes
      set content=replace(t_body,item.anchor,replace(item.replacement,'{{999689}}','https://ftcprogrammingatlas.com/#team-1-node-'||pidf_team_id)),
          source_snapshot=public.atlas_public_source_snapshot('ftc-main',item.public_id)
      where project_id='ftc-main' and team_id=1 and id=item.team_node_id;
  end loop;
end
$apply$;

commit;

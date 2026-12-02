-- Master audit lot E2/03. Close the bridge from math to existing FTC examples.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_bridge_patch (
  public_id bigint primary key, team_node_id bigint not null unique,
  global_md5 text not null, team_md5 text not null, anchor text not null, replacement text not null,
  next_id bigint not null, next_team_id bigint not null, source_title text not null, source_url text not null
) on commit drop;

insert into audit_bridge_patch values
  (999552, 98, $atlas_text$35925171799e7b51e3901edfafc56cf5$atlas_text$, $atlas_text$35925171799e7b51e3901edfafc56cf5$atlas_text$, $atlas_text$<h2>4. P, Q și R</h2>$atlas_text$, $atlas_text$<h3>Construiește covarianța din patru perechi de erori</h3>
<p>Fixează robotul într-o poziție măsurată separat. Din fiecare poză a camerei iei o pereche de erori (x, y) în centimetri, ambele față de poziția de referință. Folosim date ilustrative, (4,0), (2,−2), (4,−1), (2,−1). Media este (3,−1). Aceasta estimează biasul în acest experiment. Pentru zgomotul care rămâne după eliminarea mediei, lucrează cu perechile centrate (1,1), (−1,−1), (1,0), (−1,0).</p>
<p>Suma pătratelor pe x este 4. Pe y este 2. Pentru covarianță înmulțești cele două abateri <em>din aceeași poză</em>, apoi le aduni. Obții 1 + 1 + 0 + 0 = 2. Împarte fiecare sumă la n − 1 = 3. Rezultă:</p>
<p>\[R_{xy}=\frac{1}{3}\begin{bmatrix}4&2\\2&2\end{bmatrix}\,\mathrm{cm}^2.\]</p>
<p>Dacă eroarea pe x este pozitivă, eroarea pe y tinde în acest exemplu să fie pozitivă. O matrice cu diagonala corectă și covarianța pusă la zero ar pierde tocmai această informație. Verifică efectul pe două direcții. Varianța lui x + y este \(4/3+2/3+2\cdot2/3=10/3\,\mathrm{cm}^2\), iar a lui x − y este \(4/3+2/3-2\cdot2/3=2/3\,\mathrm{cm}^2\). De aceea același prag aplicat tuturor direcțiilor poate trata nepotrivit anumite erori. Un R de acest fel descrie măsurarea după reducerea biasului, în condiții apropiate de experiment. Nu transfera matricea unei probe statice direct la mișcare rapidă.</p>
<h3>O medie bună depinde de probele pe care le-a primit</h3>
<p>Pentru N probe independente, cu aceeași varianță \(\sigma^2\), varianța mediei este \(\sigma^2/N\). Patru cadre distincte cu deviație standard de 2 cm dau o medie cu deviație standard de 1 cm în ipoteza de independență. Dacă citești de patru ori exact același cadru, media reproduce aceeași valoare, iar incertitudinea rămâne cea a unui singur cadru. Într-un log verifică identificatorul sau timestamp-ul cadrului. Chiar și cadrele distincte pot fi corelate dacă dispozitivul face filtrare internă.</p>
<p><strong>Verificare.</strong> Dacă schimbi ordinea perechilor doar pe axa y, mediile și varianțele pe axe rămân aceleași, dar covarianța se poate schimba. Refă exemplul cu valorile centrate y în ordinea (0,0,−1,1). Suma produselor devine −2 și covarianța devine −2/3 cm². Perechile corecte sunt o condiție, nu un detaliu al formulei.</p>
<p><a href="{{next}}">Vezi cum Kalman leagă unghiul de viteză prin covarianță</a></p>
<h2>4. P, Q și R</h2>$atlas_text$, 999696, 241, $atlas_text$Penn State · Sample Variance–Covariance Matrix$atlas_text$, $atlas_text$https://online.stat.psu.edu/stat505/Lesson01$atlas_text$),
  (999619, 164, $atlas_text$2866e7ad6ff4d8b5e6d376d268ce1820$atlas_text$, $atlas_text$fee32cad3a3c0d114fa50adefb636e6f$atlas_text$, $atlas_text$<h3>Cum alegi precizia și cum recuperezi parametrul?</h3>$atlas_text$, $atlas_text$<h3>Integrează norma vitezei cu trapeze și cu Simpson</h3>
<p>Pentru Bézier-ul cu punctele (0,0), (6,8), (12,0), parametrizarea este \(B(u)=(12u,16u(1-u))\). Viteza parametrică are norma \(g(u)=\sqrt{12^2+(16-32u)^2}\), în in pe unitate de parametru. Lungimea este aria de sub graficul lui g pe [0,1]. Poți aproxima aria acestui grafic sau poți însuma coarde ale curbei B în plan. În ambele cazuri aproximezi aceeași lungime prin obiecte geometrice diferite.</p>
<p>Cu două subintervale egale, ai \(h=0{,}5\) și valorile \(g(0)=20\), \(g(0{,}5)=12\), \(g(1)=20\). Trapezele unesc punctele graficului prin drepte. Aria rezultată este \(h(20/2+12+20/2)=16\) in. Simpson folosește parabola care trece prin aceleași trei puncte. Integrând-o apar ponderile 1, 4, 1, deci obții \((h/3)(20+4\cdot12+20)=14{,}66667\) in. Cu patru subintervale, Simpson aplicat pe două perechi de subintervale dă circa 14,94814 in, mult mai aproape de referința 14,9437553 in.</p>
<p>În Simpson compus ai nevoie de un număr par de subintervale de lățime egală. În exemplul de aici, rafinezi de la două la patru și observi cum se schimbă rezultatul. Diferența dintre aproximări este un indiciu de convergență. Dacă ai nevoie de o limită garantată pentru o Bézier, folosește încadrarea coardă–poligon de control de mai jos. Încearcă și o dreaptă parcursă cu normă constantă. Atunci graficul lui g este orizontal și ambele reguli găsesc exact dreptunghiul, inclusiv pentru un pas mare.</p>
<p><a href="{{next}}">Compară integrarea unui grafic cu integrarea unei ecuații diferențiale</a></p>
<h3>Cum alegi precizia și cum recuperezi parametrul?</h3>$atlas_text$, 999687, 232, $atlas_text$OpenStax · Numerical Integration$atlas_text$, $atlas_text$https://openstax.org/books/calculus-volume-2/pages/3-6-numerical-integration$atlas_text$),
  (999682, 227, $atlas_text$d42579ad807b3d83387fd68b924075ba$atlas_text$, $atlas_text$6edff606701a4fc6cd9d3771a2d99e70$atlas_text$, $atlas_text$<h3>Elimină curentul pentru a obține relația intrare–ieșire</h3>$atlas_text$, $atlas_text$<h3>De ce transformata Laplace simplifică o ecuație diferențială?</h3>
<p>Ia mai întâi un model de viteză cu un singur pol. Dacă volantul pornește din repaus și comanda r sare la o valoare constantă, viteza nu sare instantaneu. Poți descrie evoluția prin \(\dot y+4y=4r\), unde coeficientul 4 are unitatea s⁻¹ și r și y sunt în TPS. Laplace transformă fiecare funcție de timp într-o funcție de s, folosind integrala \(Y(s)=\int_0^\infty e^{-st}y(t)\,\mathrm dt\), pentru valorile lui s pentru care integrala converge. Pentru semnale mărginite ca treapta din exemplu, poți lua partea reală a lui s pozitivă.</p>
<p>Aplică integrarea prin părți la transformata derivatei. Termenul de margine \([e^{-st}y(t)]_0^\infty\) dă \(-y(0)\) dacă produsul se stinge la infinit. Derivarea lui \(e^{-st}\) produce factorul \(-s\). Prin urmare:</p>
<p>\[\mathcal L\{\dot y\}=sY(s)-y(0),\qquad (s+4)Y(s)=4R(s)+y(0).\]</p>
<p><strong>Calcul complet.</strong> La o treaptă de 100 TPS, \(R(s)=100/s\). Cu pornire din repaus, \(Y(s)=400/[s(s+4)]=100/s-100/(s+4)\). În timp, aceasta este \(y(t)=100(1-e^{-4t})\). Verifică la t = 0 valoarea zero, iar după mult timp valoarea 100. La 0,25 s rezultă circa 63,2 TPS. Dacă începi de la 20 TPS, mai adaugi \(20e^{-4t}\), deci la același moment ai circa 70,6 TPS. Aceeași funcție de transfer \(G(s)=4/(s+4)\) descrie relația comandă–ieșire cu starea inițială nulă. Efectul stării inițiale se calculează separat. Aplicăm în continuare aceeași regulă pentru curent și viteză.</p>
<p><a href="{{next}}">Ecuații diferențiale și integrarea în timp</a></p>
<h3>Elimină curentul pentru a obține relația intrare–ieșire</h3>$atlas_text$, 999687, 232, $atlas_text$MIT OpenCourseWare · Laplace Transform and Initial Value Problems$atlas_text$, $atlas_text$https://ocw.mit.edu/courses/18-03sc-differential-equations-fall-2011/pages/unit-iii-fourier-series-and-laplace-transform/laplace-transform-solving-initial-value-problems/$atlas_text$),
  (999687, 232, $atlas_text$2852a92620583993a2a2207d9d723fc2$atlas_text$, $atlas_text$a3caddf384d6b8fc3fc6699a53624e97$atlas_text$, $atlas_text$<h3>De ce încercăm o soluție exponențială?</h3>$atlas_text$, $atlas_text$<h3>Trei moduri de a trece de la panta de acum la valoarea următoare</h3>
<p>Presupune că \(\dot y=f(t,y)=-2y\), \(y_0=100\) TPS și vrei să avansezi un pas de \(h=0{,}25\) s. Panta de la început este −200 TPS/s. Euler folosește numai acea pantă pe tot pasul și obține 50 TPS. Pe măsură ce y coboară, panta reală devine mai puțin negativă, așa că Euler a scăzut prea mult.</p>
<p>Metoda lui Heun, numită și trapez explicit, încearcă să țină cont de acest lucru. Folosești 50 TPS drept predicție la final, unde panta ar fi −100 TPS/s. Media pantelor de la început și de la finalul prezis este −150 TPS/s. Când aplici această medie stării inițiale, obții \(100-150\cdot0{,}25=62{,}5\) TPS. Finalul lui Euler este folosit doar pentru a evalua o a doua pantă.</p>
<p>RK4 evaluează patru pante, notate \(k_1,k_2,k_3,k_4\). Prima este la început. A doua folosește starea prezisă de prima la jumătatea pasului. A treia folosește starea prezisă de a doua la jumătate, iar a patra folosește starea prezisă de a treia la final. Pentru exemplul nostru, pantele sunt −200, −150, −162,5 și −118,75 TPS/s. Media ponderată este \((k_1+2k_2+2k_3+k_4)/6\). Aplicată pe 0,25 s, ea dă aproximativ 60,677 TPS, față de valoarea exactă \(100e^{-0{,}5}\approx60{,}653\) TPS.</p>
<table><thead><tr><th>Metodă</th><th>Viteză după 0,25 s</th><th>Eroare în modul</th><th>Evaluări ale pantei</th></tr></thead><tbody>
<tr><td>Euler</td><td>50,000 TPS</td><td>10,653 TPS</td><td>1</td></tr>
<tr><td>Heun</td><td>62,500 TPS</td><td>1,847 TPS</td><td>2</td></tr>
<tr><td>RK4</td><td>60,677 TPS</td><td>0,024 TPS</td><td>4</td></tr>
</tbody></table>
<p>Pe un model neted, compară aceeași simulare la pasul h și la jumătate de pas, pe același timp fizic. Un rezultat care se schimbă mult merită verificat înainte de comparația cu robotul. La un salt de intrare cunoscut, împarte pasul la momentul saltului. Evaluările intermediare sunt apeluri ale modelului f pe stări provizorii, distincte de citirile encoderului.</p>
<p><a href="{{next}}">Conectează simularea cu funcția de transfer a motorului</a></p>
<h3>De ce încercăm o soluție exponențială?</h3>$atlas_text$, 999682, 227, $atlas_text$MIT OpenCourseWare · Euler and Fourth-Order Runge–Kutta$atlas_text$, $atlas_text$https://ocw.mit.edu/courses/2-993j-introduction-to-numerical-analysis-for-engineering-13-002j-spring-2005/35f6d3f7c5fec6c8b26871ae86800702_lect_10.pdf$atlas_text$);

do $apply$
declare
  item record;
  g_body text;
  t_body text;
begin
  for item in select * from audit_bridge_patch order by public_id loop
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
    if not exists (
      select 1 from public.atlas_team_nodes t
      join public.atlas_nodes g on g.id=t.source_public_node_id and g.project_id=t.project_id
      where t.project_id='ftc-main' and t.team_id=1 and t.id=item.next_team_id and g.id=item.next_id
    ) then raise exception 'Missing lesson destination %',item.next_id; end if;

    insert into public.atlas_document_references(project_id,node_scope,public_node_id,title,url,source_type)
    select 'ftc-main','public',item.public_id,item.source_title,item.source_url,'docs'
    where not exists (
      select 1 from public.atlas_document_references
      where project_id='ftc-main' and node_scope='public' and public_node_id=item.public_id and url=item.source_url
    );

    insert into public.atlas_document_references(project_id,node_scope,team_id,team_node_id,title,url,source_type)
    select 'ftc-main','team',1,item.team_node_id,item.source_title,item.source_url,'docs'
    where not exists (
      select 1 from public.atlas_document_references
      where project_id='ftc-main' and node_scope='team' and team_id=1 and team_node_id=item.team_node_id and url=item.source_url
    );

    update public.atlas_nodes
      set content=replace(g_body,item.anchor,replace(item.replacement,'{{next}}','https://ftcprogrammingatlas.com/node/'||item.next_id))
      where project_id='ftc-main' and id=item.public_id;

    update public.atlas_team_nodes
      set content=replace(t_body,item.anchor,replace(item.replacement,'{{next}}','https://ftcprogrammingatlas.com/#team-1-node-'||item.next_team_id)),
          source_snapshot=public.atlas_public_source_snapshot('ftc-main',item.public_id)
      where project_id='ftc-main' and team_id=1 and id=item.team_node_id;
  end loop;
end
$apply$;

commit;

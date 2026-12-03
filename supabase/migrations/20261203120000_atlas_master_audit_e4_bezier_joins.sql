-- Autonomy audit: Bezier subdivision and continuity at a join.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_bezier_join_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_bezier_join_patches values
  (999620, 165, $atlas_text$b7417ac4b34393d7497f5d6b81112e66$atlas_text$, $atlas_text$281f4138caf95a561195dd2042eb8bf4$atlas_text$, 1, $atlas_text$<p><strong>Mai departe</strong>$atlas_text$, $atlas_text$<h3>Împarte curba fără să îi schimbi forma</h3>
<p>Imaginează-ți că desenul este deja bun și vrei să pui un punct de verificare la un sfert din <em>parametru</em>. Vrei două bucăți care reunite desenează exact linia veche. Dacă iei punctul de mijloc al curbei și muți controlul la ochi pentru fiecare bucată, forma se va schimba. Pașii de Casteljau îți dau direct punctele de control ale celor două bucăți.</p>
<p>Alege locul tăieturii \(a\in(0,1)\). Interpolează pe fiecare dintre cele două segmente ale poligonului de control, exact ca la calculul lui \(B(a)\). Numim \(L\) primul punct intermediar, \(R\) al doilea și \(M\) rezultatul ultimei interpolări:</p>
\[
L=(1-a)P_0+aP_1,\qquad
R=(1-a)P_1+aP_2,\qquad
M=(1-a)L+aR.
\]
<p>Prima bucată are controalele \((P_0,L,M)\), iar a doua \((M,R,P_2)\). Punctul comun \(M=B(a)\) este pe curbă. Cele două puncte intermediare <em>L</em> și <em>R</em> controlează direcția înainte și după tăietură.</p>
<p>De ce acestea sunt chiar bucățile originale? Pentru prima bucată, dacă \(t\in[0,1]\) este parametrul ei local, parametrul vechi este \(u=at\). În formula cu controalele \((P_0,L,M)\), coeficientul lui \(P_0\) devine:</p>
\[
(1-t)^2+2t(1-t)(1-a)+t^2(1-a)^2=(1-at)^2.
\]
<p>Coeficientul lui \(P_2\) este \(a^2t^2\), fiindcă \(P_2\) apare doar prin <em>M</em>. Toate ponderile însumează 1, deci coeficientul rămas este \(2at(1-at)\). Am reconstruit exact formula lui \(B(at)\). Pentru partea dreaptă, citește curba de la \(P_2\) spre \(P_0\), aplică același argument cu fracția \(1-a\), apoi inversează ordinea celor trei controale obținute. Parametrul vechi devine \(u=a+(1-a)t\).</p>
<p>Cu punctele de mai sus și tăietura la \(a=1/4\), găsim \(L=(1{,}5;2)\), \(R=(7{,}5;6)\) și \(M=(3;3)\), toate în inci. Dacă alegi mijlocul parametrului <em>local</em> pe a doua bucată, parametrul vechi este \(u=1/4+(3/4)(1/2)=5/8\). Pe ambele reprezentări obții \((7{,}5;3{,}75)\), în inci.</p>
<p>În Pedro Pathing, documentația pentru <code>Paths.curve()</code> folosește primul și ultimul punct drept capete și pozițiile din interior drept controale. Poți reprezenta cele două bucăți prin două curbe cu controalele de mai sus. Subdivizarea păstrează traseul geometric. Dacă segmentele au parametri de heading, de viteză sau de oprire configurați separat, verifică ce se întâmplă cu ele la traversarea tăieturii. Pentru jumătate din distanța parcursă, folosește lungimea de arc, deoarece jumătatea parametrului poate reprezenta altă fracție din distanță.</p>
<p><strong>Exersează.</strong> Determină controalele celor două bucăți pentru \(a=1/2\). Ce valoare din parametrul vechi corespunde acum lui \(t=1/4\) pe prima bucată?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=bezier-join">Mută tăietura în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999621">Verifică tangenta și curbura la îmbinare</a> · <a href="https://pedropathing.com/docs/pathing/reference/beziercurves">Pedro Pathing, controalele unei curbe Bézier</a></p>
<p><strong>Mai departe</strong>$atlas_text$, $atlas_text$<h3>Împarte curba fără să îi schimbi forma</h3>
<p>Imaginează-ți că desenul este deja bun și vrei să pui un punct de verificare la un sfert din <em>parametru</em>. Vrei două bucăți care reunite desenează exact linia veche. Dacă iei punctul de mijloc al curbei și muți controlul la ochi pentru fiecare bucată, forma se va schimba. Pașii de Casteljau îți dau direct punctele de control ale celor două bucăți.</p>
<p>Alege locul tăieturii \(a\in(0,1)\). Interpolează pe fiecare dintre cele două segmente ale poligonului de control, exact ca la calculul lui \(B(a)\). Numim \(L\) primul punct intermediar, \(R\) al doilea și \(M\) rezultatul ultimei interpolări:</p>
\[
L=(1-a)P_0+aP_1,\qquad
R=(1-a)P_1+aP_2,\qquad
M=(1-a)L+aR.
\]
<p>Prima bucată are controalele \((P_0,L,M)\), iar a doua \((M,R,P_2)\). Punctul comun \(M=B(a)\) este pe curbă. Cele două puncte intermediare <em>L</em> și <em>R</em> controlează direcția înainte și după tăietură.</p>
<p>De ce acestea sunt chiar bucățile originale? Pentru prima bucată, dacă \(t\in[0,1]\) este parametrul ei local, parametrul vechi este \(u=at\). În formula cu controalele \((P_0,L,M)\), coeficientul lui \(P_0\) devine:</p>
\[
(1-t)^2+2t(1-t)(1-a)+t^2(1-a)^2=(1-at)^2.
\]
<p>Coeficientul lui \(P_2\) este \(a^2t^2\), fiindcă \(P_2\) apare doar prin <em>M</em>. Toate ponderile însumează 1, deci coeficientul rămas este \(2at(1-at)\). Am reconstruit exact formula lui \(B(at)\). Pentru partea dreaptă, citește curba de la \(P_2\) spre \(P_0\), aplică același argument cu fracția \(1-a\), apoi inversează ordinea celor trei controale obținute. Parametrul vechi devine \(u=a+(1-a)t\).</p>
<p>Cu punctele de mai sus și tăietura la \(a=1/4\), găsim \(L=(1{,}5;2)\), \(R=(7{,}5;6)\) și \(M=(3;3)\), toate în inci. Dacă alegi mijlocul parametrului <em>local</em> pe a doua bucată, parametrul vechi este \(u=1/4+(3/4)(1/2)=5/8\). Pe ambele reprezentări obții \((7{,}5;3{,}75)\), în inci.</p>
<p>În Pedro Pathing, documentația pentru <code>Paths.curve()</code> folosește primul și ultimul punct drept capete și pozițiile din interior drept controale. Poți reprezenta cele două bucăți prin două curbe cu controalele de mai sus. Subdivizarea păstrează traseul geometric. Dacă segmentele au parametri de heading, de viteză sau de oprire configurați separat, verifică ce se întâmplă cu ele la traversarea tăieturii. Pentru jumătate din distanța parcursă, folosește lungimea de arc, deoarece jumătatea parametrului poate reprezenta altă fracție din distanță.</p>
<p><strong>Exersează.</strong> Determină controalele celor două bucăți pentru \(a=1/2\). Ce valoare din parametrul vechi corespunde acum lui \(t=1/4\) pe prima bucată?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=bezier-join&amp;team=1">Mută tăietura în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-166">Verifică tangenta și curbura la îmbinare</a> · <a href="https://pedropathing.com/docs/pathing/reference/beziercurves">Pedro Pathing, controalele unei curbe Bézier</a></p>
<p><strong>Mai departe</strong>$atlas_text$),
  (999621, 166, $atlas_text$6bafde90e84dfef2806d728a2221b1cd$atlas_text$, $atlas_text$58322d168e5eeda6dbf6ec6c8ac20552$atlas_text$, 1, $atlas_text$<p><a href="https://rr.brott.dev/docs/v1-0/guides/continuity/">$atlas_text$, $atlas_text$<h3>Aceeași curbă, doi parametri locali</h3>
<p>Taie parabola Bézier din lecția anterioară în punctul \(B(1/4)=(3;3)\). Drumul desenat rămâne același, dar fiecare bucată primește propriul parametru între 0 și 1. Prima întinde un sfert din parametrul inițial pe o unitate întreagă. A doua întinde trei sferturi. Dacă măsori viteza de parcurgere în raport cu aceste două rigle, obții valori diferite chiar în punctul în care traseul este perfect neted.</p>
<p>Notăm cu \(B_L(t)=B(at)\) partea stângă și cu \(B_R(t)=B(a+(1-a)t)\) partea dreaptă. Pentru ambele, <em>t</em> este local. Derivând după <em>t</em> prin regula lanțului, multiplicăm cu viteza cu care se schimbă parametrul inițial. La îmbinare, stânga ajunge la \(t=1\), iar dreapta pornește de la \(t=0\):</p>
\[
B_L'(1)=aB'(a),\qquad B_R'(0)=(1-a)B'(a).
\]
<p>Pentru \(a=1/4\), derivata originală este \(B'(1/4)=(12;8)\). Derivatele locale devin \((3;2)\) și \((9;6)\), în inci pe unitate de parametru. Au același sens, deci îmbinarea este \(G^1\). În acei parametri locali concatenarea nu este \(C^1\). Dacă păstrezi parametrul original, derivatele sunt ambele \((12;8)\). Acesta este motivul pentru care trebuie spus explicit în ce parametru verifici continuitatea.</p>
<h3>O tangentă comună poate ascunde un salt de curbură</h3>
<p>La o curbă regulată, \(\lVert B'\rVert\) este lungimea vectorului derivată. Împărțind derivata la această lungime obținem direcția unitară. Curbura cu semn măsoară viteza de rotație a acelei direcții pe unitatea de distanță parcursă. În plan, formula folosește determinantul celor două coloane, derivata întâi și a doua:</p>
\[
\kappa=\frac{\det(B',B'')}{\lVert B'\rVert^3}.
\]
<p>Subdivizarea multiplică derivata întâi cu un factor pozitiv <em>c</em> și derivata a doua cu \(c^2\), unde <em>c</em> este \(a\) sau \(1-a\). Numărătorul se multiplică deci cu \(c^3\), la fel ca numitorul. Curbura are aceeași valoare în stânga și în dreapta tăieturii. Îmbinarea originală este astfel \(G^2\), chiar dacă derivatele a doua locale sunt \((0;-2)\) și \((0;-18)\).</p>
<p>Modificăm acum numai capătul final al bucății din dreapta de la \((12;0)\) la \((12;6)\). Punctul de pornire și primul control din dreapta rămân \((3;3)\) și \((7{,}5;6)\). Derivata la începutul unei Bézier pătratice este de două ori vectorul dintre aceste puncte, deci rămâne \((9;6)\). A doua derivată din dreapta devine \((0;-6)\). Curbura din dreapta este acum o treime din curbura inițială, cu același semn. Trecerea rămâne \(G^1\), dar pierde \(G^2\).</p>
<p>Dacă robotul trece prin îmbinare la viteză fizică nenulă și continuă, accelerația laterală cu semn este \(v^2\kappa\). Un salt de curbură produce un salt al acelei componente. Heading-ul poate avea un profil separat, iar continuitatea accelerației tangente depinde de profilul temporal al vitezei. În Road Runner 1.0, ghidul builderului discută explicit îmbinările de tangentă și de heading, inclusiv cazurile când e necesară o oprire. Exemplele de aici arată ce poți diagnostica geometric, indiferent de biblioteca folosită.</p>
<p><strong>Exersează.</strong> Alege \(a=1/2\) fără modificarea capătului. Cum devin derivatele din stânga și din dreapta? La aceeași tăietură, modifică punctul final și spune care dintre testele \(C^1\) și \(G^2\) supraviețuiește.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=bezier-join">Compară grafic curbura din ambele părți</a> · <a href="https://ftcprogrammingatlas.com/node/999620">Dedu punctele de control ale celor două bucăți</a></p>
<p><a href="https://rr.brott.dev/docs/v1-0/guides/continuity/">$atlas_text$, $atlas_text$<h3>Aceeași curbă, doi parametri locali</h3>
<p>Taie parabola Bézier din lecția anterioară în punctul \(B(1/4)=(3;3)\). Drumul desenat rămâne același, dar fiecare bucată primește propriul parametru între 0 și 1. Prima întinde un sfert din parametrul inițial pe o unitate întreagă. A doua întinde trei sferturi. Dacă măsori viteza de parcurgere în raport cu aceste două rigle, obții valori diferite chiar în punctul în care traseul este perfect neted.</p>
<p>Notăm cu \(B_L(t)=B(at)\) partea stângă și cu \(B_R(t)=B(a+(1-a)t)\) partea dreaptă. Pentru ambele, <em>t</em> este local. Derivând după <em>t</em> prin regula lanțului, multiplicăm cu viteza cu care se schimbă parametrul inițial. La îmbinare, stânga ajunge la \(t=1\), iar dreapta pornește de la \(t=0\):</p>
\[
B_L'(1)=aB'(a),\qquad B_R'(0)=(1-a)B'(a).
\]
<p>Pentru \(a=1/4\), derivata originală este \(B'(1/4)=(12;8)\). Derivatele locale devin \((3;2)\) și \((9;6)\), în inci pe unitate de parametru. Au același sens, deci îmbinarea este \(G^1\). În acei parametri locali concatenarea nu este \(C^1\). Dacă păstrezi parametrul original, derivatele sunt ambele \((12;8)\). Acesta este motivul pentru care trebuie spus explicit în ce parametru verifici continuitatea.</p>
<h3>O tangentă comună poate ascunde un salt de curbură</h3>
<p>La o curbă regulată, \(\lVert B'\rVert\) este lungimea vectorului derivată. Împărțind derivata la această lungime obținem direcția unitară. Curbura cu semn măsoară viteza de rotație a acelei direcții pe unitatea de distanță parcursă. În plan, formula folosește determinantul celor două coloane, derivata întâi și a doua:</p>
\[
\kappa=\frac{\det(B',B'')}{\lVert B'\rVert^3}.
\]
<p>Subdivizarea multiplică derivata întâi cu un factor pozitiv <em>c</em> și derivata a doua cu \(c^2\), unde <em>c</em> este \(a\) sau \(1-a\). Numărătorul se multiplică deci cu \(c^3\), la fel ca numitorul. Curbura are aceeași valoare în stânga și în dreapta tăieturii. Îmbinarea originală este astfel \(G^2\), chiar dacă derivatele a doua locale sunt \((0;-2)\) și \((0;-18)\).</p>
<p>Modificăm acum numai capătul final al bucății din dreapta de la \((12;0)\) la \((12;6)\). Punctul de pornire și primul control din dreapta rămân \((3;3)\) și \((7{,}5;6)\). Derivata la începutul unei Bézier pătratice este de două ori vectorul dintre aceste puncte, deci rămâne \((9;6)\). A doua derivată din dreapta devine \((0;-6)\). Curbura din dreapta este acum o treime din curbura inițială, cu același semn. Trecerea rămâne \(G^1\), dar pierde \(G^2\).</p>
<p>Dacă robotul trece prin îmbinare la viteză fizică nenulă și continuă, accelerația laterală cu semn este \(v^2\kappa\). Un salt de curbură produce un salt al acelei componente. Heading-ul poate avea un profil separat, iar continuitatea accelerației tangente depinde de profilul temporal al vitezei. În Road Runner 1.0, ghidul builderului discută explicit îmbinările de tangentă și de heading, inclusiv cazurile când e necesară o oprire. Exemplele de aici arată ce poți diagnostica geometric, indiferent de biblioteca folosită.</p>
<p><strong>Exersează.</strong> Alege \(a=1/2\) fără modificarea capătului. Cum devin derivatele din stânga și din dreapta? La aceeași tăietură, modifică punctul final și spune care dintre testele \(C^1\) și \(G^2\) supraviețuiește.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=bezier-join&amp;team=1">Compară grafic curbura din ambele părți</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-165">Dedu punctele de control ale celor două bucăți</a></p>
<p><a href="https://rr.brott.dev/docs/v1-0/guides/continuity/">$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_bezier_join_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_bezier_join_patches where public_id=item.public_id order by ordinal loop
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

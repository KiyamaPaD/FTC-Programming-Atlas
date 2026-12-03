-- Autonomy audit: Bézier tangent directions and zero derivatives.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_tangent_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_tangent_patches values
  (999630, 175, $atlas_text$c050d5badf0d5f7a78ecb0fe22f0e4e9$atlas_text$, $atlas_text$87fed2dd13ef7f7d3c8e500336288863$atlas_text$, 1, $atlas_text$<p>Mai departe, $atlas_text$, $atlas_text$<h3>Construiește derivata din cele două laturi ale poligonului</h3>
<p>În formula Bézier pătratică, ponderea fiecărui punct se schimbă pe măsură ce miști parametrul \(u\) de la 0 la 1. Derivează ponderile și grupează fiecare punct cu vecinul lui. Astfel, derivata devine o interpolare între cei doi vectori ai poligonului de control:</p>
\[
B'(u)=2(1-u)(P_1-P_0)+2u(P_2-P_1).
\]
<p>La început rămâne primul vector, la capăt rămâne al doilea. În interior, cele două contribuții pot chiar să se anuleze. Pentru curba de mai sus, \(B'(1/4)=(12,8)\). Un segment mic în vecinătatea acelui punct are aproximativ direcția \((12,8)\), spre dreapta și în sus. Dacă mărești uniform parametrul, modulul derivatei îți spune câți inch parcurgi aproximativ pentru o unitate de parametru. Viteza fizică mai depinde de cât de repede poți schimba parametrul în timp. Dacă folosești heading tangent în Pedro, direcția de deplasare determină orientarea cerută. Cu heading constant, un robot mecanum poate păstra aceeași orientare pe toate porțiunile curbei.</p>
<h3>Ce se poate întâmpla când derivata devine zero?</h3>
<p>Alege punctele de control \(P_0=(0,0)\), \(P_1=(h,0)\), \(P_2=(12,0)\). Toate sunt pe aceeași axă. Înlocuind în formula curbei și simplificând obținem:</p>
\[
x(u)=2hu+(12-2h)u^2,qquad
x'(u)=2h+2(12-2h)u.
\]
<p><strong>Când \(h=0\)</strong>, primul punct de control coincide cu startul. La \(u=0\), derivata este zero, deci nu o poți împărți la normă pentru a obține un vector unitar. Totuși, orice punct imediat după start se află spre dreapta, fiindcă \(x(u)=12u^2\gt0\) pentru \(u\gt0\). În acest caz, sensul tangentei dinspre interior se poate deduce din coarda care pleacă de la start.</p>
<p><strong>Când \(h=-3\)</strong>, \(x'(u)=-6+36u\). Înainte de \(u=1/6\) te deplasezi spre stânga. La \(u=1/6\), ajungi la \(x=-0{,}5\,\mathrm{in}\), derivata se anulează și apoi pornești spre dreapta. Aici direcțiile unitare din stânga și din dreapta punctului de întoarcere sunt opuse. Vizualizată doar ca o linie pe teren, curba poate ascunde faptul că o parte a drumului este parcursă de două ori.</p>
<h3>Citește mânerul de la îmbinare</h3>
<p>Pentru două curbe pătratice cu același punct comun, compară săgeata din penultimul punct de control spre îmbinare cu săgeata din îmbinare spre următorul punct de control. Când ambele sunt nenule și au același sens, direcția geometrică se păstrează. Cu ambele segmente parametrizate separat pe \([0,1]\), derivatele coincid dacă și lungimile săgeților coincid. Dacă o săgeată are lungime zero, verifică mai întâi comportamentul curbei în vecinătate. Când sensul se inversează, tratează oprirea și relansarea ca o decizie a traiectoriei și verifică separat regula de heading.</p>
<p><strong>Exersează.</strong> Pune \(h=-6\) și calculează parametrul întoarcerii și poziția ei. Dacă ultimul mâner al primei curbe și primul mâner al celei de-a doua sunt pe aceeași dreaptă, ce altceva trebuie să verifici ca traversarea să păstreze direcția?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=bezier-tangent-reversal">Variază mânerul și urmărește semnul derivatei</a> · <a href="https://ftcprogrammingatlas.com/node/999621">Continuă cu îmbinarea a două curbe</a> · <a href="https://pedropathing.com/docs/pathing/reference/interpolation">Reguli de heading în Pedro</a></p>
<p>Mai departe, $atlas_text$, $atlas_text$<h3>Construiește derivata din cele două laturi ale poligonului</h3>
<p>În formula Bézier pătratică, ponderea fiecărui punct se schimbă pe măsură ce miști parametrul \(u\) de la 0 la 1. Derivează ponderile și grupează fiecare punct cu vecinul lui. Astfel, derivata devine o interpolare între cei doi vectori ai poligonului de control:</p>
\[
B'(u)=2(1-u)(P_1-P_0)+2u(P_2-P_1).
\]
<p>La început rămâne primul vector, la capăt rămâne al doilea. În interior, cele două contribuții pot chiar să se anuleze. Pentru curba de mai sus, \(B'(1/4)=(12,8)\). Un segment mic în vecinătatea acelui punct are aproximativ direcția \((12,8)\), spre dreapta și în sus. Dacă mărești uniform parametrul, modulul derivatei îți spune câți inch parcurgi aproximativ pentru o unitate de parametru. Viteza fizică mai depinde de cât de repede poți schimba parametrul în timp. Dacă folosești heading tangent în Pedro, direcția de deplasare determină orientarea cerută. Cu heading constant, un robot mecanum poate păstra aceeași orientare pe toate porțiunile curbei.</p>
<h3>Ce se poate întâmpla când derivata devine zero?</h3>
<p>Alege punctele de control \(P_0=(0,0)\), \(P_1=(h,0)\), \(P_2=(12,0)\). Toate sunt pe aceeași axă. Înlocuind în formula curbei și simplificând obținem:</p>
\[
x(u)=2hu+(12-2h)u^2,qquad
x'(u)=2h+2(12-2h)u.
\]
<p><strong>Când \(h=0\)</strong>, primul punct de control coincide cu startul. La \(u=0\), derivata este zero, deci nu o poți împărți la normă pentru a obține un vector unitar. Totuși, orice punct imediat după start se află spre dreapta, fiindcă \(x(u)=12u^2\gt0\) pentru \(u\gt0\). În acest caz, sensul tangentei dinspre interior se poate deduce din coarda care pleacă de la start.</p>
<p><strong>Când \(h=-3\)</strong>, \(x'(u)=-6+36u\). Înainte de \(u=1/6\) te deplasezi spre stânga. La \(u=1/6\), ajungi la \(x=-0{,}5\,\mathrm{in}\), derivata se anulează și apoi pornești spre dreapta. Aici direcțiile unitare din stânga și din dreapta punctului de întoarcere sunt opuse. Vizualizată doar ca o linie pe teren, curba poate ascunde faptul că o parte a drumului este parcursă de două ori.</p>
<h3>Citește mânerul de la îmbinare</h3>
<p>Pentru două curbe pătratice cu același punct comun, compară săgeata din penultimul punct de control spre îmbinare cu săgeata din îmbinare spre următorul punct de control. Când ambele sunt nenule și au același sens, direcția geometrică se păstrează. Cu ambele segmente parametrizate separat pe \([0,1]\), derivatele coincid dacă și lungimile săgeților coincid. Dacă o săgeată are lungime zero, verifică mai întâi comportamentul curbei în vecinătate. Când sensul se inversează, tratează oprirea și relansarea ca o decizie a traiectoriei și verifică separat regula de heading.</p>
<p><strong>Exersează.</strong> Pune \(h=-6\) și calculează parametrul întoarcerii și poziția ei. Dacă ultimul mâner al primei curbe și primul mâner al celei de-a doua sunt pe aceeași dreaptă, ce altceva trebuie să verifici ca traversarea să păstreze direcția?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=bezier-tangent-reversal&amp;team=1">Variază mânerul și urmărește semnul derivatei</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-166">Continuă cu îmbinarea a două curbe</a> · <a href="https://pedropathing.com/docs/pathing/reference/interpolation">Reguli de heading în Pedro</a></p>
<p>Mai departe, $atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_tangent_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_tangent_patches where public_id=item.public_id order by ordinal loop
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

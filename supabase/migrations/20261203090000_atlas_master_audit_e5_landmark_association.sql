-- Localization audit: joint landmark estimation and ambiguous data association.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_landmark_association_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_landmark_association_patches values
  (999562, 108, $atlas_text$db0c4c9783868b6032b0698ad4dfba4d$atlas_text$, $atlas_text$f1a88e83898c740bf408ed2113e6a984$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>Două cadre și trei măsurători care nu se potrivesc perfect</h2>
<p>Așază robotul pe o linie, cu heading fix și originea aleasă la primul cadru. Camera este aliniată cu robotul, iar observațiile sunt deja transformate în reperul lui. Din primul loc, robotul vede un tag la 3,00 m în față. Odometria spune că robotul s-a deplasat 1,20 m. Din noul loc, camera vede același tag la 2,00 m. Dacă am crede perfect primele două măsurători, la a doua captură ar trebui să vedem tagul de la 1,80 m. Diferența de 20 cm spune că datele sunt incompatibile cu un model fără erori. Nu spune care senzor a greșit cu exact 20 cm.</p>
<p>Într-o problemă de localizare, poziția tagului ar fi măsurată separat, iar necunoscuta ar fi poziția robotului. În cartografierea cu pose-uri date, cele două cadre ar propune pozițiile 3,00 m și 3,20 m pentru tag. În exemplul de SLAM tratăm ca necunoscute ambele coordonate: \(x\), poziția robotului la a doua captură, și \(m\), poziția tagului. Prima poziție a robotului este fixată la zero. Toate valorile sunt în metri, iar identificarea tagului este aceeași în ambele cadre.</p>
<h3>Ce compară minimizarea?</h3>
<p>Fiecare măsurătoare propune o relație. Odometria indică \(x\approx1{,}20\). Prima captură indică \(m\approx3{,}00\). A doua indică \(m-x\approx2{,}00\). Un reziduu este diferența dintre cantitatea pe care o prezice estimarea și valoarea măsurată. În exemplul didactic, erorile celor trei măsurători sunt independente, cu aceeași abatere standard. Putem minimiza suma pătratelor reziduurilor fără factorul comun de scalare:</p>
\[
J(x,m)=(x-1{,}20)^2+(m-3)^2+(m-x-2)^2.
\]
<p>Derivăm după fiecare necunoscută. Schimbarea lui <em>x</em> schimbă primul reziduu în același sens și ultimul în sens opus. Schimbarea lui <em>m</em> schimbă al doilea și ultimul în același sens. La minim rezultă:</p>
\[
x-1{,}20=m-x-2,\qquad m-3=-(m-x-2).
\]
<p>Din aceste egalități rezultă \(m=4{,}20-x\), apoi \(3x=3{,}40\). Estimarea comună este \(x\approx 1{,}133\,\mathrm{m}\) și \(m\approx 3{,}067\,\mathrm{m}\). Cele trei reziduuri, în ordinea măsurătorilor de mai sus, sunt aproximativ −6,67 cm, +6,67 cm și −6,67 cm. Atât poziția robotului, cât și poziția reperului s-au schimbat. Minimul este unic fiindcă, odată fixată originea, orice variație nenulă a celor două necunoscute schimbă cel puțin unul dintre primii doi termeni în direcție pătratică.</p>
<p>Dacă un senzor are abatere standard \(\sigma\) mai mică, reziduul său se împarte la \(\sigma\) înainte de pătrare. Dacă vedeam taguri diferite în cele două cadre, al treilea termen ar fi descris poziția altui tag și derivarea de mai sus n-ar mai răspunde aceleiași probleme. De aceea asocierea vine înaintea corecției. Pe un teren FTC cu pozițiile tagurilor cunoscute, poți verifica întâi localizarea cu harta fixă, comparând rezultatul cu un marcaj independent de pe teren. Un experiment de cartografiere cere să tratezi explicit coordonatele care rămân necunoscute.</p>
<p><strong>Exersează.</strong> Dacă prima captură ar fixa exact tagul la 3,00 m, ce valoare a lui <em>x</em> minimizează cei doi termeni rămași? Dacă ai elimina ancora inițială și ai deplasa toate pozițiile cu +1 m, ce s-ar schimba în diferențele măsurate?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999563">Urmărește ce se întâmplă dacă identitatea nu este cunoscută</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=landmark-association">Încearcă ipotezele de localizare în laborator</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>Două cadre și trei măsurători care nu se potrivesc perfect</h2>
<p>Așază robotul pe o linie, cu heading fix și originea aleasă la primul cadru. Camera este aliniată cu robotul, iar observațiile sunt deja transformate în reperul lui. Din primul loc, robotul vede un tag la 3,00 m în față. Odometria spune că robotul s-a deplasat 1,20 m. Din noul loc, camera vede același tag la 2,00 m. Dacă am crede perfect primele două măsurători, la a doua captură ar trebui să vedem tagul de la 1,80 m. Diferența de 20 cm spune că datele sunt incompatibile cu un model fără erori. Nu spune care senzor a greșit cu exact 20 cm.</p>
<p>Într-o problemă de localizare, poziția tagului ar fi măsurată separat, iar necunoscuta ar fi poziția robotului. În cartografierea cu pose-uri date, cele două cadre ar propune pozițiile 3,00 m și 3,20 m pentru tag. În exemplul de SLAM tratăm ca necunoscute ambele coordonate: \(x\), poziția robotului la a doua captură, și \(m\), poziția tagului. Prima poziție a robotului este fixată la zero. Toate valorile sunt în metri, iar identificarea tagului este aceeași în ambele cadre.</p>
<h3>Ce compară minimizarea?</h3>
<p>Fiecare măsurătoare propune o relație. Odometria indică \(x\approx1{,}20\). Prima captură indică \(m\approx3{,}00\). A doua indică \(m-x\approx2{,}00\). Un reziduu este diferența dintre cantitatea pe care o prezice estimarea și valoarea măsurată. În exemplul didactic, erorile celor trei măsurători sunt independente, cu aceeași abatere standard. Putem minimiza suma pătratelor reziduurilor fără factorul comun de scalare:</p>
\[
J(x,m)=(x-1{,}20)^2+(m-3)^2+(m-x-2)^2.
\]
<p>Derivăm după fiecare necunoscută. Schimbarea lui <em>x</em> schimbă primul reziduu în același sens și ultimul în sens opus. Schimbarea lui <em>m</em> schimbă al doilea și ultimul în același sens. La minim rezultă:</p>
\[
x-1{,}20=m-x-2,\qquad m-3=-(m-x-2).
\]
<p>Din aceste egalități rezultă \(m=4{,}20-x\), apoi \(3x=3{,}40\). Estimarea comună este \(x\approx 1{,}133\,\mathrm{m}\) și \(m\approx 3{,}067\,\mathrm{m}\). Cele trei reziduuri, în ordinea măsurătorilor de mai sus, sunt aproximativ −6,67 cm, +6,67 cm și −6,67 cm. Atât poziția robotului, cât și poziția reperului s-au schimbat. Minimul este unic fiindcă, odată fixată originea, orice variație nenulă a celor două necunoscute schimbă cel puțin unul dintre primii doi termeni în direcție pătratică.</p>
<p>Dacă un senzor are abatere standard \(\sigma\) mai mică, reziduul său se împarte la \(\sigma\) înainte de pătrare. Dacă vedeam taguri diferite în cele două cadre, al treilea termen ar fi descris poziția altui tag și derivarea de mai sus n-ar mai răspunde aceleiași probleme. De aceea asocierea vine înaintea corecției. Pe un teren FTC cu pozițiile tagurilor cunoscute, poți verifica întâi localizarea cu harta fixă, comparând rezultatul cu un marcaj independent de pe teren. Un experiment de cartografiere cere să tratezi explicit coordonatele care rămân necunoscute.</p>
<p><strong>Exersează.</strong> Dacă prima captură ar fixa exact tagul la 3,00 m, ce valoare a lui <em>x</em> minimizează cei doi termeni rămași? Dacă ai elimina ancora inițială și ai deplasa toate pozițiile cu +1 m, ce s-ar schimba în diferențele măsurate?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-109">Urmărește ce se întâmplă dacă identitatea nu este cunoscută</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=landmark-association&amp;team=1">Încearcă ipotezele de localizare în laborator</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999563, 109, $atlas_text$1ef4da6874fcd1e082869bb9dc9f71c3$atlas_text$, $atlas_text$a0ea0c8675b0749a672e5efc441a7952$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>Asociază detecțiile verificând poziția pe care o implică</h2>
<p>Privești pe un culoar și vezi două repere care au același aspect. Dacă presupui că primul este un reper anume din hartă, poți calcula unde ar trebui să fii. Acea poziție prezice și unde ar trebui să apară cea de-a doua detecție. O ipoteză bună trebuie să poată explica ansamblul măsurătorilor.</p>
<p>Considerăm o hartă unidimensională, cu reperele A, B și C la 3,00 m, 4,00 m și 5,50 m. Robotul este orientat în sensul pozitiv și vede doar reperele din față. Prima detecție este la 1,00 m. În acest exemplu tratăm prima detecție și pozițiile din hartă ca exacte, ca să putem calcula cele trei ipoteze direct. O detecție metrică în față respectă relația \(z=m-x\), unde <em>z</em> este distanța înainte, <em>m</em> este coordonata reperului, iar <em>x</em> este coordonata robotului. Presupunând fiecare identitate pentru prima detecție, scădem 1 m din coordonata reperului și obținem trei poziții posibile:</p>
<table><thead><tr><th>Prima detecție</th><th>Poziție robot (m)</th><th>Alte distanțe înainte (m)</th></tr></thead><tbody>
<tr><td>A</td><td>2,00</td><td>B la 2,00 și C la 3,50</td></tr>
<tr><td>B</td><td>3,00</td><td>C la 2,50</td></tr>
<tr><td>C</td><td>4,50</td><td>Niciun alt reper pe direcția de observare</td></tr>
</tbody></table>
<p>Am separat deja două filtre geometrice: același reper poate apărea o singură dată în acest model de detecție, iar un reper din spate nu poate genera niciuna dintre observații. Dacă a doua detecție este la 2,50 m, ipoteza A o explică cel mai bine cu B, la distanța prezisă de 2,00 m. Ipoteza B o explică prin C, a cărui distanță prezisă este exact 2,50 m. Ipoteza C nu explică două detecții: după ce ai atribuit prima lui C, nu mai rămâne un reper eligibil.</p>
<h3>Un scor măsoară compatibilitatea unei ipoteze</h3>
<p>Folosim o abatere standard ilustrativă \(\sigma=0{,}20\,\mathrm{m}\) pentru a doua măsurătoare. În fiecare ipoteză evaluăm cel mai bun al doilea candidat prin \(d^2=((z_2-\hat z_2)/\sigma)^2\). Aici \(z_2\) este distanța observată a doua oară, iar \(\hat z_2\) este distanța prezisă pentru perechea propusă. Pentru observația de 2,50 m, scorul este 6,25 în ipoteza A și 0 în ipoteza B. O poartă ilustrativă de trei abateri standard, \(d^2\le 9\), le păstrează pe ambele. Scorurile arată că B explică mai bine observația în model, fără să confirme identitatea. Când muți a doua detecție la 2,25 m, diferențele sunt +0,25 m și −0,25 m. Cele două scoruri coincid, iar geometria din acel cadru încă lasă două explicații.</p>
<p>Laboratorul arată cel mai bun scor pentru fiecare ipoteză. Dacă vrei probabilitatea unei ipoteze, ai nevoie de probabilități inițiale, un model al erorii și, când ipoteza are mai mulți candidați posibili, o regulă de marginalizare peste ei. Pentru o pereche fixă și erori gaussiene cu aceeași abatere, termenul de verosimilitate e proporțional cu \(\exp(-d^2/2)\). A lua minimul scorurilor între candidați, cum facem în laborator, arată cea mai bună explicație din fiecare ipoteză. Această operație răspunde la o întrebare diferită de însumarea probabilităților tuturor explicațiilor.</p>
<p>Pe un robot, eroarea primei detecții mută poziția presupusă și schimbă predicția pentru toate reperele următoare. Dacă mai există și incertitudine de heading, erorile distanță–bearing sunt în general corelate. Folosește covarianța inovației și o asociere comună când modelul o cere. Pentru replay, salvează observațiile brute, versiunea hărții, perechile eligibile și scorurile. Testează separat un cadru cu un singur reper, un cadru ambiguu și un cadru cu o detecție falsă. În exemplul nostru, ipoteza C este respinsă dacă ambele detecții trebuie explicate, însă într-un sistem cu outlieri o detecție poate rămâne fără pereche.</p>
<p><strong>Exersează.</strong> La o a doua detecție de 3,50 m, care ipoteză are scor zero? De ce nu poți folosi prima detecție de două ori ca dovadă independentă pentru aceeași poziție?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=landmark-association">Schimbă a doua observație și compară ipotezele</a> · <a href="https://ftcprogrammingatlas.com/node/999562">Vezi cum sunt estimate împreună poziția robotului și cea a reperului</a> · <a href="https://dspace.mit.edu/entities/publication/01203095-4772-47af-a23f-946ea6a39179">Zhang și colaboratorii, SLAM cu asocieri necunoscute</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>Asociază detecțiile verificând poziția pe care o implică</h2>
<p>Privești pe un culoar și vezi două repere care au același aspect. Dacă presupui că primul este un reper anume din hartă, poți calcula unde ar trebui să fii. Acea poziție prezice și unde ar trebui să apară cea de-a doua detecție. O ipoteză bună trebuie să poată explica ansamblul măsurătorilor.</p>
<p>Considerăm o hartă unidimensională, cu reperele A, B și C la 3,00 m, 4,00 m și 5,50 m. Robotul este orientat în sensul pozitiv și vede doar reperele din față. Prima detecție este la 1,00 m. În acest exemplu tratăm prima detecție și pozițiile din hartă ca exacte, ca să putem calcula cele trei ipoteze direct. O detecție metrică în față respectă relația \(z=m-x\), unde <em>z</em> este distanța înainte, <em>m</em> este coordonata reperului, iar <em>x</em> este coordonata robotului. Presupunând fiecare identitate pentru prima detecție, scădem 1 m din coordonata reperului și obținem trei poziții posibile:</p>
<table><thead><tr><th>Prima detecție</th><th>Poziție robot (m)</th><th>Alte distanțe înainte (m)</th></tr></thead><tbody>
<tr><td>A</td><td>2,00</td><td>B la 2,00 și C la 3,50</td></tr>
<tr><td>B</td><td>3,00</td><td>C la 2,50</td></tr>
<tr><td>C</td><td>4,50</td><td>Niciun alt reper pe direcția de observare</td></tr>
</tbody></table>
<p>Am separat deja două filtre geometrice: același reper poate apărea o singură dată în acest model de detecție, iar un reper din spate nu poate genera niciuna dintre observații. Dacă a doua detecție este la 2,50 m, ipoteza A o explică cel mai bine cu B, la distanța prezisă de 2,00 m. Ipoteza B o explică prin C, a cărui distanță prezisă este exact 2,50 m. Ipoteza C nu explică două detecții: după ce ai atribuit prima lui C, nu mai rămâne un reper eligibil.</p>
<h3>Un scor măsoară compatibilitatea unei ipoteze</h3>
<p>Folosim o abatere standard ilustrativă \(\sigma=0{,}20\,\mathrm{m}\) pentru a doua măsurătoare. În fiecare ipoteză evaluăm cel mai bun al doilea candidat prin \(d^2=((z_2-\hat z_2)/\sigma)^2\). Aici \(z_2\) este distanța observată a doua oară, iar \(\hat z_2\) este distanța prezisă pentru perechea propusă. Pentru observația de 2,50 m, scorul este 6,25 în ipoteza A și 0 în ipoteza B. O poartă ilustrativă de trei abateri standard, \(d^2\le 9\), le păstrează pe ambele. Scorurile arată că B explică mai bine observația în model, fără să confirme identitatea. Când muți a doua detecție la 2,25 m, diferențele sunt +0,25 m și −0,25 m. Cele două scoruri coincid, iar geometria din acel cadru încă lasă două explicații.</p>
<p>Laboratorul arată cel mai bun scor pentru fiecare ipoteză. Dacă vrei probabilitatea unei ipoteze, ai nevoie de probabilități inițiale, un model al erorii și, când ipoteza are mai mulți candidați posibili, o regulă de marginalizare peste ei. Pentru o pereche fixă și erori gaussiene cu aceeași abatere, termenul de verosimilitate e proporțional cu \(\exp(-d^2/2)\). A lua minimul scorurilor între candidați, cum facem în laborator, arată cea mai bună explicație din fiecare ipoteză. Această operație răspunde la o întrebare diferită de însumarea probabilităților tuturor explicațiilor.</p>
<p>Pe un robot, eroarea primei detecții mută poziția presupusă și schimbă predicția pentru toate reperele următoare. Dacă mai există și incertitudine de heading, erorile distanță–bearing sunt în general corelate. Folosește covarianța inovației și o asociere comună când modelul o cere. Pentru replay, salvează observațiile brute, versiunea hărții, perechile eligibile și scorurile. Testează separat un cadru cu un singur reper, un cadru ambiguu și un cadru cu o detecție falsă. În exemplul nostru, ipoteza C este respinsă dacă ambele detecții trebuie explicate, însă într-un sistem cu outlieri o detecție poate rămâne fără pereche.</p>
<p><strong>Exersează.</strong> La o a doua detecție de 3,50 m, care ipoteză are scor zero? De ce nu poți folosi prima detecție de două ori ca dovadă independentă pentru aceeași poziție?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=landmark-association&amp;team=1">Schimbă a doua observație și compară ipotezele</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-108">Vezi cum sunt estimate împreună poziția robotului și cea a reperului</a> · <a href="https://dspace.mit.edu/entities/publication/01203095-4772-47af-a23f-946ea6a39179">Zhang și colaboratorii, SLAM cu asocieri necunoscute</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_landmark_association_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_landmark_association_patches where public_id=item.public_id order by ordinal loop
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

-- Autonomy audit: Map yaw calibration and correlated vision errors.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_shared_yaw_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_shared_yaw_patches values
  (999501, 46, $atlas_text$f29e8de5ef942c587bf8f80a8eb6ba99$atlas_text$, $atlas_text$f53a4482c9777cd7a738143ad4fe7b4c$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Verifică orientarea pe hartă cu două poziții fizice</h3>
<p>Imaginează-ți două săgeți desenate pe covor, una pe +X și cealaltă pe +Y al hărții. Prima reprezintă 0°, iar a doua +90° în convenția acestui exemplu. Când așezi robotul pe prima săgeată, IMU-ul poate raporta 30° fiindcă zero-ul lui vine din alt moment. Pentru MegaTag2, metoda <code>updateRobotOrientation</code> primește yaw în grade, aliniat cu harta efectiv încărcată. Prin urmare, stabilește mai întâi ce pe teren înseamnă +X și +Y pentru harta pe care o folosești.</p>
<p>Notează cu \(y\) yaw-ul citit, cu \(s\) semnul conversiei (\(+1\) dacă orientările cresc în același sens, \(-1\) în caz contrar) și cu \(o\) offsetul în grade. Transformarea pentru un robot plan este \(\theta_F=\operatorname{wrap}(sy+o)\). Pe prima săgeată obții condiția \(0=\operatorname{wrap}(s\cdot30+o)\). O singură poziție îți permite să alegi offsetul oricare ar fi semnul. Pe a doua săgeată afli care semn este corect.</p>
<p>Dacă a doua citire este 120°, variația de la prima este +90°. Folosești \(s=+1\) și \(o=-30^\circ\). O citire ulterioară de −170° dă −200°, adică +160° în reprezentarea de la −180° la +180°. Dacă a doua citire ar fi −60°, diferența ar fi −90°. După ce confirmi convenția sursei și orientarea montajului, soluția în acest al doilea caz este \(s=-1\) și \(o=+30^\circ\). Verifică apoi o a treia direcție, de exemplu 180°. Dacă erorile depind de tilt sau de direcție, o singură schimbare de semn și un offset nu modelează problema.</p>
<h3>Compară ieșirile fără să miști robotul</h3>
<p>Cu robotul așezat pe un marcaj măsurat și cu tag-ul vizibil, loghează yaw brut, yaw trimis, pipeline, timestamp și poziția din <code>getBotpose_MT2()</code>. Poți compara <code>getBotpose()</code> în aceleași condiții, folosind marcajul fizic drept referință. Într-un OpMode de inspecție, încearcă apoi să schimbi numai offsetul transmis cu câteva grade și urmărește rezultatele ulterioare distincte. Un <code>getLatestResult()</code> imediat după trimitere poate returna o analiză deja disponibilă. Dacă ai schimbat offsetul, lasă fluxul să se stabilizeze înainte să compari seriile și înregistrează configurația folosită. Nu folosi această probă de diagnostic în bucla care conduce robotul.</p>
<p>Odometria poate folosi aceeași orientare la rotirea deplasărilor în cadrul terenului. Două rezultate apropiate între ele pot împărți deci aceeași eroare de heading. Experimentează cu marcaje măsurate ca să vezi abaterile față de teren, apoi continuă cu modelul de corelație al fuziunii.</p>
<p><strong>Exersează.</strong> Dacă yaw-ul este 50° când robotul arată către +X și 140° către +Y, ce offset folosești? De ce ai nevoie de o măsurătoare fizică atunci când compari MT2 cu odometria?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999505">Vezi efectul erorii comune în fuziune</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=vision-shared-uncertainty">Încearcă un model cu zgomot comun</a> · <a href="https://docs.limelightvision.io/docs/docs-limelight/getting-started/limelight-3a">Ghidul Limelight 3A</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Verifică orientarea pe hartă cu două poziții fizice</h3>
<p>Imaginează-ți două săgeți desenate pe covor, una pe +X și cealaltă pe +Y al hărții. Prima reprezintă 0°, iar a doua +90° în convenția acestui exemplu. Când așezi robotul pe prima săgeată, IMU-ul poate raporta 30° fiindcă zero-ul lui vine din alt moment. Pentru MegaTag2, metoda <code>updateRobotOrientation</code> primește yaw în grade, aliniat cu harta efectiv încărcată. Prin urmare, stabilește mai întâi ce pe teren înseamnă +X și +Y pentru harta pe care o folosești.</p>
<p>Notează cu \(y\) yaw-ul citit, cu \(s\) semnul conversiei (\(+1\) dacă orientările cresc în același sens, \(-1\) în caz contrar) și cu \(o\) offsetul în grade. Transformarea pentru un robot plan este \(\theta_F=\operatorname{wrap}(sy+o)\). Pe prima săgeată obții condiția \(0=\operatorname{wrap}(s\cdot30+o)\). O singură poziție îți permite să alegi offsetul oricare ar fi semnul. Pe a doua săgeată afli care semn este corect.</p>
<p>Dacă a doua citire este 120°, variația de la prima este +90°. Folosești \(s=+1\) și \(o=-30^\circ\). O citire ulterioară de −170° dă −200°, adică +160° în reprezentarea de la −180° la +180°. Dacă a doua citire ar fi −60°, diferența ar fi −90°. După ce confirmi convenția sursei și orientarea montajului, soluția în acest al doilea caz este \(s=-1\) și \(o=+30^\circ\). Verifică apoi o a treia direcție, de exemplu 180°. Dacă erorile depind de tilt sau de direcție, o singură schimbare de semn și un offset nu modelează problema.</p>
<h3>Compară ieșirile fără să miști robotul</h3>
<p>Cu robotul așezat pe un marcaj măsurat și cu tag-ul vizibil, loghează yaw brut, yaw trimis, pipeline, timestamp și poziția din <code>getBotpose_MT2()</code>. Poți compara <code>getBotpose()</code> în aceleași condiții, folosind marcajul fizic drept referință. Într-un OpMode de inspecție, încearcă apoi să schimbi numai offsetul transmis cu câteva grade și urmărește rezultatele ulterioare distincte. Un <code>getLatestResult()</code> imediat după trimitere poate returna o analiză deja disponibilă. Dacă ai schimbat offsetul, lasă fluxul să se stabilizeze înainte să compari seriile și înregistrează configurația folosită. Nu folosi această probă de diagnostic în bucla care conduce robotul.</p>
<p>Odometria poate folosi aceeași orientare la rotirea deplasărilor în cadrul terenului. Două rezultate apropiate între ele pot împărți deci aceeași eroare de heading. Experimentează cu marcaje măsurate ca să vezi abaterile față de teren, apoi continuă cu modelul de corelație al fuziunii.</p>
<p><strong>Exersează.</strong> Dacă yaw-ul este 50° când robotul arată către +X și 140° către +Y, ce offset folosești? De ce ai nevoie de o măsurătoare fizică atunci când compari MT2 cu odometria?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-50">Vezi efectul erorii comune în fuziune</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=vision-shared-uncertainty&amp;team=1">Încearcă un model cu zgomot comun</a> · <a href="https://docs.limelightvision.io/docs/docs-limelight/getting-started/limelight-3a">Ghidul Limelight 3A</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999505, 50, $atlas_text$0eefeb567e3d5a1413080052ff96765a$atlas_text$, $atlas_text$59545fa391d132eb7fd6506141679c61$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Când două surse se pun de acord fiindcă au aceeași eroare</h3>
<p>Odometria rotește deplasarea locală în coordonatele terenului cu heading-ul estimat. Dacă heading-ul are +5° eroare, o deplasare dreaptă de 1 m pe +X poate apărea cu abatere laterală de \(1\sin 5^\circ\approx0{,}087\,\mathrm m\) în acest model. Dacă trimiți aceeași orientare către MegaTag2, și poziția vizuală poate depinde de eroarea IMU. Efectul asupra poziției vizuale depinde de geometrie și trebuie măsurat. În exemplul de mai jos presupunem erori corelate pe o singură axă.</p>
<p>Fie \(e_o\) eroarea laterală a odometriei și \(e_v\) eroarea vizuală, ambele măsurate față de același reper fizic, în același moment. Dacă dăm viziunii ponderea \(w\), eroarea estimării combinate este \(e_f=(1-w)e_o+we_v\). Pentru varianță centrăm mai întâi erorile în jurul mediilor lor. Apoi pătratul sumei introduce un termen mixt. Media acelui produs dintre erori centrate este covarianța:</p>
\[
\operatorname{Var}(e_f)=(1-w)^2\sigma_o^2+w^2\sigma_v^2+
2w(1-w)\operatorname{Cov}(e_o,e_v).
\]
<p>Notăm cu \(\rho\) corelația. Ea exprimă covarianța în unități de \(\sigma_o\sigma_v\). Dacă \(\sigma_o=\sigma_v=4\,\mathrm{cm}\) și \(w=0{,}5\), modelul cu covarianță zero promite \(\operatorname{Var}(e_f)=8\,\mathrm{cm^2}\), adică deviație standard de 2,83 cm. Cu \(\rho=0{,}75\), covarianța este 12 cm² și contribuția termenului mixt este 6 cm². Rezultatul este 14 cm², adică 3,74 cm. La \(\rho=1\) și dispersii egale, unica eroare comună centrată rămâne la 4 cm oricum ai combina sursele. Exemplul calculează dispersia, iar o medie a erorii diferită de zero trebuie raportată separat drept bias.</p>
<p>Pe teren, repetă o probă cu pose verificat independent și înregistrează perechi aliniate în timp. Din fiecare pereche scade poziția de referință, apoi urmărește dacă erorile semnate cresc și scad împreună. Repetă la alte distanțe și orientări. O serie de cadre apropiate din aceeași poziție îți spune puțin despre variația între manevre, deci păstrează probe întregi pentru validare. Dacă folosești o formulă care presupune surse independente, cere ca această ipoteză să fie justificată de model și de date. Un reziduu mic între estimări poate coexista cu o eroare mare față de teren.</p>
<p><strong>Exersează.</strong> Calculează deviația standard la \(\rho=0{,}5\) și ponderi egale. Ce se întâmplă cu termenul mixt dacă pui \(w=0\)?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=vision-shared-uncertainty">Reglează corelația și ponderea în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999501">Verifică orientarea înainte de a trimite yaw către Limelight</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Când două surse se pun de acord fiindcă au aceeași eroare</h3>
<p>Odometria rotește deplasarea locală în coordonatele terenului cu heading-ul estimat. Dacă heading-ul are +5° eroare, o deplasare dreaptă de 1 m pe +X poate apărea cu abatere laterală de \(1\sin 5^\circ\approx0{,}087\,\mathrm m\) în acest model. Dacă trimiți aceeași orientare către MegaTag2, și poziția vizuală poate depinde de eroarea IMU. Efectul asupra poziției vizuale depinde de geometrie și trebuie măsurat. În exemplul de mai jos presupunem erori corelate pe o singură axă.</p>
<p>Fie \(e_o\) eroarea laterală a odometriei și \(e_v\) eroarea vizuală, ambele măsurate față de același reper fizic, în același moment. Dacă dăm viziunii ponderea \(w\), eroarea estimării combinate este \(e_f=(1-w)e_o+we_v\). Pentru varianță centrăm mai întâi erorile în jurul mediilor lor. Apoi pătratul sumei introduce un termen mixt. Media acelui produs dintre erori centrate este covarianța:</p>
\[
\operatorname{Var}(e_f)=(1-w)^2\sigma_o^2+w^2\sigma_v^2+
2w(1-w)\operatorname{Cov}(e_o,e_v).
\]
<p>Notăm cu \(\rho\) corelația. Ea exprimă covarianța în unități de \(\sigma_o\sigma_v\). Dacă \(\sigma_o=\sigma_v=4\,\mathrm{cm}\) și \(w=0{,}5\), modelul cu covarianță zero promite \(\operatorname{Var}(e_f)=8\,\mathrm{cm^2}\), adică deviație standard de 2,83 cm. Cu \(\rho=0{,}75\), covarianța este 12 cm² și contribuția termenului mixt este 6 cm². Rezultatul este 14 cm², adică 3,74 cm. La \(\rho=1\) și dispersii egale, unica eroare comună centrată rămâne la 4 cm oricum ai combina sursele. Exemplul calculează dispersia, iar o medie a erorii diferită de zero trebuie raportată separat drept bias.</p>
<p>Pe teren, repetă o probă cu pose verificat independent și înregistrează perechi aliniate în timp. Din fiecare pereche scade poziția de referință, apoi urmărește dacă erorile semnate cresc și scad împreună. Repetă la alte distanțe și orientări. O serie de cadre apropiate din aceeași poziție îți spune puțin despre variația între manevre, deci păstrează probe întregi pentru validare. Dacă folosești o formulă care presupune surse independente, cere ca această ipoteză să fie justificată de model și de date. Un reziduu mic între estimări poate coexista cu o eroare mare față de teren.</p>
<p><strong>Exersează.</strong> Calculează deviația standard la \(\rho=0{,}5\) și ponderi egale. Ce se întâmplă cu termenul mixt dacă pui \(w=0\)?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=vision-shared-uncertainty&amp;team=1">Reglează corelația și ponderea în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-46">Verifică orientarea înainte de a trimite yaw către Limelight</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_shared_yaw_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_shared_yaw_patches where public_id=item.public_id order by ordinal loop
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

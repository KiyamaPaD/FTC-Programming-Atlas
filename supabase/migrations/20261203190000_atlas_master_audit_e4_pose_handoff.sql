-- Autonomy audit: Coordinate transformations and pose handoff.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_pose_handoff_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_pose_handoff_patches values
  (999498, 43, $atlas_text$271c7bc0daf77e7ccb6e9adecdbcf483$atlas_text$, $atlas_text$104102b6722832c61967beda76a335c6$atlas_text$, 1, $atlas_text$<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$, $atlas_text$<h3>După Auto, testează separat poziția și orientarea</h3>
<p>Imaginează-ți două comenzi din TeleOp. Prima înseamnă „împinge stickul spre nord și deplasează-te spre nord”. A doua înseamnă „mergi la marcajul desenat la 24 in spre nord de punctul de start”. În prima comandă, direcția vine de la stick, iar programul are nevoie de heading ca s-o exprime în axele robotului. În a doua, programul trebuie să calculeze mai întâi direcția de la poziția curentă până la marcaj. Pentru asta are nevoie și de poziție.</p>
<p>Alege un reper în care +X este spre dreapta terenului și +Y spre nord. Auto salvează poziția \(\hat p=(0,0)\,\mathrm{in}\). În pauză, robotul este împins 6 in spre +X și rămâne orientat la fel, deci poziția sa reală devine \(p=(6,0)\,\mathrm{in}\). Marcajul rămâne \(q=(0,24)\,\mathrm{in}\). Din snapshot obții \(q-\hat p=(0,24)\), iar din poziția actuală obții \(q-p=(-6,24)\). Mișcarea corectă include 6 in spre stânga terenului. Stickul field-centric cere în continuare aceeași direcție dacă heading-ul a rămas corect.</p>
<table><thead><tr><th>Probă</th><th>Condiție</th><th>Ce observi</th></tr></thead><tbody>
<tr><td>Translație între OpModes</td><td>6 in spre +X, orientare fixă</td><td>Stickul spre nord rămâne corect. Navigarea spre marcaj cere alt vector.</td></tr>
<tr><td>Schimbare a zeroului IMU</td><td>Robotul stă pe loc, iar heading-ul de teren este +90°.</td><td>Dacă folosești yaw zero direct ca heading, o cerere +X devine +Y fizic. Păstrează sau reconstruiește offsetul.</td></tr>
<tr><td>Candidat vechi ori incompatibil</td><td>Timp expirat, sursă nesănătoasă sau altă origine</td><td>Ocolește restaurarea. Activează doar funcțiile pentru care ai o referință validă.</td></tr>
</tbody></table>
<h3>Recalculează offsetul la reset fără să schimbi heading-ul de teren</h3>
<p>Pentru robot aproape orizontal și IMU configurat corect, notează heading-ul de teren chiar înainte de un reset de yaw și citește yaw după reset. Dacă \(\theta_{F,-}\) este heading-ul de teren de dinainte, iar \(y_+\) este noul yaw, alegi offsetul \(o_+=\operatorname{wrap}(\theta_{F,-}-y_+)\). După aceea folosești \(\theta_F=\operatorname{wrap}(y+o_+)\). <code>wrap</code> readuce unghiul într-un interval de o rotație, de exemplu de la −180° inclusiv la +180° exclusiv. Verificarea este imediată: la prima citire, \(y=y_+\), termenii cu \(y_+\) se anulează, așa că obții același heading fizic. Argumentul presupune că robotul nu s-a rotit între cele două citiri și că ambele unghiuri folosesc același sens și aceleași unități. Dacă robotul s-a rotit între timp sau referința de dinainte era greșită, formula poate păstra o orientare greșită.</p>
<p>Un log de handoff trebuie să arate timestampul achiziției, frame-ul și sursa fiecărei poziții. Pentru heading, afișează yaw brut, offset și rezultatul folosit efectiv la stick. Probează întâi separat translația și resetarea de yaw. Diferența dintre probe îți arată dacă investigația începe la poziție sau la orientare.</p>
<p><strong>Exersează.</strong> Dacă robotul a fost împins 6 in spre −X, ce semn trebuie să aibă prima componentă a vectorului până la marcaj? La un heading de teren de −170° și primul yaw de +5°, ce offset păstrează orientarea?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pose-handoff-frames">Încearcă deplasarea și eroarea de heading în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999566">Dedu rotația folosită de stick</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/imu/imu.html#reset-heading">Documentația FIRST pentru resetarea heading-ului</a></p>
<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$, $atlas_text$<h3>După Auto, testează separat poziția și orientarea</h3>
<p>Imaginează-ți două comenzi din TeleOp. Prima înseamnă „împinge stickul spre nord și deplasează-te spre nord”. A doua înseamnă „mergi la marcajul desenat la 24 in spre nord de punctul de start”. În prima comandă, direcția vine de la stick, iar programul are nevoie de heading ca s-o exprime în axele robotului. În a doua, programul trebuie să calculeze mai întâi direcția de la poziția curentă până la marcaj. Pentru asta are nevoie și de poziție.</p>
<p>Alege un reper în care +X este spre dreapta terenului și +Y spre nord. Auto salvează poziția \(\hat p=(0,0)\,\mathrm{in}\). În pauză, robotul este împins 6 in spre +X și rămâne orientat la fel, deci poziția sa reală devine \(p=(6,0)\,\mathrm{in}\). Marcajul rămâne \(q=(0,24)\,\mathrm{in}\). Din snapshot obții \(q-\hat p=(0,24)\), iar din poziția actuală obții \(q-p=(-6,24)\). Mișcarea corectă include 6 in spre stânga terenului. Stickul field-centric cere în continuare aceeași direcție dacă heading-ul a rămas corect.</p>
<table><thead><tr><th>Probă</th><th>Condiție</th><th>Ce observi</th></tr></thead><tbody>
<tr><td>Translație între OpModes</td><td>6 in spre +X, orientare fixă</td><td>Stickul spre nord rămâne corect. Navigarea spre marcaj cere alt vector.</td></tr>
<tr><td>Schimbare a zeroului IMU</td><td>Robotul stă pe loc, iar heading-ul de teren este +90°.</td><td>Dacă folosești yaw zero direct ca heading, o cerere +X devine +Y fizic. Păstrează sau reconstruiește offsetul.</td></tr>
<tr><td>Candidat vechi ori incompatibil</td><td>Timp expirat, sursă nesănătoasă sau altă origine</td><td>Ocolește restaurarea. Activează doar funcțiile pentru care ai o referință validă.</td></tr>
</tbody></table>
<h3>Recalculează offsetul la reset fără să schimbi heading-ul de teren</h3>
<p>Pentru robot aproape orizontal și IMU configurat corect, notează heading-ul de teren chiar înainte de un reset de yaw și citește yaw după reset. Dacă \(\theta_{F,-}\) este heading-ul de teren de dinainte, iar \(y_+\) este noul yaw, alegi offsetul \(o_+=\operatorname{wrap}(\theta_{F,-}-y_+)\). După aceea folosești \(\theta_F=\operatorname{wrap}(y+o_+)\). <code>wrap</code> readuce unghiul într-un interval de o rotație, de exemplu de la −180° inclusiv la +180° exclusiv. Verificarea este imediată: la prima citire, \(y=y_+\), termenii cu \(y_+\) se anulează, așa că obții același heading fizic. Argumentul presupune că robotul nu s-a rotit între cele două citiri și că ambele unghiuri folosesc același sens și aceleași unități. Dacă robotul s-a rotit între timp sau referința de dinainte era greșită, formula poate păstra o orientare greșită.</p>
<p>Un log de handoff trebuie să arate timestampul achiziției, frame-ul și sursa fiecărei poziții. Pentru heading, afișează yaw brut, offset și rezultatul folosit efectiv la stick. Probează întâi separat translația și resetarea de yaw. Diferența dintre probe îți arată dacă investigația începe la poziție sau la orientare.</p>
<p><strong>Exersează.</strong> Dacă robotul a fost împins 6 in spre −X, ce semn trebuie să aibă prima componentă a vectorului până la marcaj? La un heading de teren de −170° și primul yaw de +5°, ce offset păstrează orientarea?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pose-handoff-frames&amp;team=1">Încearcă deplasarea și eroarea de heading în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-112">Dedu rotația folosită de stick</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/imu/imu.html#reset-heading">Documentația FIRST pentru resetarea heading-ului</a></p>
<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$),
  (999566, 112, $atlas_text$5d03a29b796ccebffde63e66d64a3281$atlas_text$, $atlas_text$ee721538fbd9bf848036bb1d33c3295d$atlas_text$, 1, $atlas_text$<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$, $atlas_text$<h3>De ce o eroare de heading rotește exact comanda field-centric</h3>
<p>Ții stickul spre +X al terenului. Dacă robotul este orientat la 90°, +X este spre dreapta lui. Dacă programul crede că robotul este la 0°, va comanda înainte. Robotul execută înainte în cadrul său real, care în acest exemplu arată spre +Y al terenului. Deplasarea a deviat cu 90°.</p>
<p>Scriem comanda de stick în coordonate de teren ca vectorul \(d\). Notăm cu \(\hat\theta\) heading-ul folosit de program și cu \(\theta\) heading-ul real. Programul aplică rotația \(R(-\hat\theta)\) ca să convertească deplasarea în axele robotului. Mișcarea ideală a robotului ajunge înapoi în coordonate de teren prin rotația \(R(\theta)\). Două rotații în plan se compun prin adunarea unghiurilor, deci:</p>
\[
d_{\mathrm{executat}}=R(\theta)R(-\hat\theta)d=R(\theta-\hat\theta)d.
\]
<p>Într-un model mecanum ideal, norma comenzii rămâne aceeași. Dacă heading-ul real este 100°, programul folosește 90° și comanda unitară cere +X, deplasarea rezultată este \((\cos 10^\circ,\sin 10^\circ)\approx(0{,}985,0{,}174)\). La o translație de 24 in pe direcția rezultată, componenta nedorită pe +Y ar fi \(24\sin 10^\circ\approx4{,}17\,\mathrm{in}\). Acesta e un calcul geometric. Pe robot, alunecarea, saturația și rotația în timpul manevrei pot schimba rezultatul observat.</p>
<h3>De ce deplasarea originii se vede la o țintă fixă</h3>
<p>La stick, vectorul \(d\) e deja dat. Pentru o țintă la poziția \(q\) și o poziție estimată \(\hat p\), trebuie întâi să construiești vectorul \(d=q-\hat p\). Dacă mutăm originea cu același offset pentru ambele puncte, offsetul se anulează la scădere. Dacă \(\hat p\) a rămas la valoarea din Auto și robotul s-a mișcat, scădem poziția greșită. Eroarea persistă chiar dacă rotația field-centric folosește heading-ul corect.</p>
<p>Laboratorul arată efectul celor două erori separat și împreună. Prima diagramă desenează vectorul de navigare pornind de la poziția fizică. A doua pornește din originea vectorilor și arată doar direcția stickului. Compară graficele la eroare de heading zero, apoi la poziție corectă și eroare de heading de 10°. Ambele desene folosesc aceeași convenție, cu +X spre dreapta și +Y în sus. Rapoartele dintre unghiuri se citesc din modelul matematic, iar axele pot avea scări diferite pe ecran.</p>
<p><strong>Exersează.</strong> La heading real de 25° și estimat de 40°, de ce parte a lui +X deviază robotul? Dacă ambele poziții din diferența \(q-p\) primesc offsetul \((72,72)\), arată prin scădere ce se întâmplă cu direcția comenzii.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pose-handoff-frames">Compară vectorii în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999498">Verifică ce date păstrezi din Auto</a></p>
<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$, $atlas_text$<h3>De ce o eroare de heading rotește exact comanda field-centric</h3>
<p>Ții stickul spre +X al terenului. Dacă robotul este orientat la 90°, +X este spre dreapta lui. Dacă programul crede că robotul este la 0°, va comanda înainte. Robotul execută înainte în cadrul său real, care în acest exemplu arată spre +Y al terenului. Deplasarea a deviat cu 90°.</p>
<p>Scriem comanda de stick în coordonate de teren ca vectorul \(d\). Notăm cu \(\hat\theta\) heading-ul folosit de program și cu \(\theta\) heading-ul real. Programul aplică rotația \(R(-\hat\theta)\) ca să convertească deplasarea în axele robotului. Mișcarea ideală a robotului ajunge înapoi în coordonate de teren prin rotația \(R(\theta)\). Două rotații în plan se compun prin adunarea unghiurilor, deci:</p>
\[
d_{\mathrm{executat}}=R(\theta)R(-\hat\theta)d=R(\theta-\hat\theta)d.
\]
<p>Într-un model mecanum ideal, norma comenzii rămâne aceeași. Dacă heading-ul real este 100°, programul folosește 90° și comanda unitară cere +X, deplasarea rezultată este \((\cos 10^\circ,\sin 10^\circ)\approx(0{,}985,0{,}174)\). La o translație de 24 in pe direcția rezultată, componenta nedorită pe +Y ar fi \(24\sin 10^\circ\approx4{,}17\,\mathrm{in}\). Acesta e un calcul geometric. Pe robot, alunecarea, saturația și rotația în timpul manevrei pot schimba rezultatul observat.</p>
<h3>De ce deplasarea originii se vede la o țintă fixă</h3>
<p>La stick, vectorul \(d\) e deja dat. Pentru o țintă la poziția \(q\) și o poziție estimată \(\hat p\), trebuie întâi să construiești vectorul \(d=q-\hat p\). Dacă mutăm originea cu același offset pentru ambele puncte, offsetul se anulează la scădere. Dacă \(\hat p\) a rămas la valoarea din Auto și robotul s-a mișcat, scădem poziția greșită. Eroarea persistă chiar dacă rotația field-centric folosește heading-ul corect.</p>
<p>Laboratorul arată efectul celor două erori separat și împreună. Prima diagramă desenează vectorul de navigare pornind de la poziția fizică. A doua pornește din originea vectorilor și arată doar direcția stickului. Compară graficele la eroare de heading zero, apoi la poziție corectă și eroare de heading de 10°. Ambele desene folosesc aceeași convenție, cu +X spre dreapta și +Y în sus. Rapoartele dintre unghiuri se citesc din modelul matematic, iar axele pot avea scări diferite pe ecran.</p>
<p><strong>Exersează.</strong> La heading real de 25° și estimat de 40°, de ce parte a lui +X deviază robotul? Dacă ambele poziții din diferența \(q-p\) primesc offsetul \((72,72)\), arată prin scădere ce se întâmplă cu direcția comenzii.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pose-handoff-frames&amp;team=1">Compară vectorii în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-43">Verifică ce date păstrezi din Auto</a></p>
<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_pose_handoff_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_pose_handoff_patches where public_id=item.public_id order by ordinal loop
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

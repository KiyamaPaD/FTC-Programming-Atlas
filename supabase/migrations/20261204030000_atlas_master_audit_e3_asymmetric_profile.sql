-- Autonomy audit: Signed slew reversal and asymmetric motion profiles.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_asymmetric_profile_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_asymmetric_profile_patches values
  (999516, 62, $atlas_text$07e63dca312b7b7f530c80a34d88c2d0$atlas_text$, $atlas_text$70df0570097b3b69b28314f4e8d2f90d$atlas_text$, 1, $atlas_text$<h3>Testează unde aplici limita</h3>$atlas_text$, $atlas_text$<h3>La inversarea sensului, când frânezi și când accelerezi?</h3>
<p>Imaginează-ți o sanie care merge spre stânga. Viteza ei are semn minus. Când o încetinești, viteza trece de la −1 m/s la 0 m/s, deci numărul crește, deși sania frânează. După zero, același sens al variației numerice înseamnă accelerare spre dreapta. Un limitator care alege rata doar după semnul variației folosește aceeași rată pe ambele porțiuni.</p>
<p>Pentru o referință de viteză care trebuie să schimbe sensul, poți împărți pasul în două faze. Mai întâi apropii referința de zero folosind modulul decelerației \(b\). Dacă la începutul pasului referința are modulul \(|v_k|\), timpul necesar până la zero este \(t_0=|v_k|/b\). Dacă rămâne timp din \(\Delta t\), accelerezi spre țintă folosind \(a\) și limitezi rezultatul la modulul țintei. Ambele rate sunt în m/s² pentru un semnal de viteză în m/s. Un limitator aplicat la duty cycle are rate în fracții de comandă pe secundă.</p>
<table><thead><tr><th>Condiție la începutul pasului</th><th>Operație</th></tr></thead><tbody>
<tr><td>Ținta are semn opus și \(\Delta t\le t_0\).</td><td>Reduci modulul vitezei cu \(b\Delta t\).</td></tr>
<tr><td>Ținta are semn opus și \(\Delta t\gt t_0\).</td><td>Ajungi la zero după \(t_0\), apoi folosești cel mult \(a(\Delta t-t_0)\) în sensul țintei.</td></tr>
<tr><td>Ținta este zero sau are același semn.</td><td>Te apropii de modulul cerut cu rata de accelerare sau de frânare, după cum modulul crește sau scade.</td></tr>
</tbody></table>
<p>Exemplu: ținta este +1 m/s, referința curentă este −0,06 m/s, \(b=2\,\mathrm{m/s^2}\), \(a=1\,\mathrm{m/s^2}\) și pasul e de 50 ms. Ajungi la zero după 30 ms și accelerezi încă 20 ms, deci referința nouă este +0,02 m/s. Un limitator algebric cu rată crescătoare 1 m/s² obține −0,01 m/s pe același pas. Pentru a compara politicile pe robot, loghează separat semnalul cerut, referința limitată și viteza encoderului. Calculează timpul până la zero pentru referință și măsoară-l separat pentru mecanism.</p>
<p><strong>Exersează.</strong> Dacă pasul este de 20 ms în exemplul anterior, unde rămâne referința? Dacă ținta trece de la −0,5 la −0,8 m/s, alegi rata de frânare sau de accelerare după modul?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=asymmetric-motion-profile">Compară cele două inversări în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999519">Calculează când trebuie să înceapă frânarea spre o poziție</a> · <a href="https://docs.wpilib.org/en/latest/docs/software/advanced-controls/filters/slew-rate-limiter.html">WPILib despre limitarea ratei</a></p>
<h3>Testează unde aplici limita</h3>$atlas_text$, $atlas_text$<h3>La inversarea sensului, când frânezi și când accelerezi?</h3>
<p>Imaginează-ți o sanie care merge spre stânga. Viteza ei are semn minus. Când o încetinești, viteza trece de la −1 m/s la 0 m/s, deci numărul crește, deși sania frânează. După zero, același sens al variației numerice înseamnă accelerare spre dreapta. Un limitator care alege rata doar după semnul variației folosește aceeași rată pe ambele porțiuni.</p>
<p>Pentru o referință de viteză care trebuie să schimbe sensul, poți împărți pasul în două faze. Mai întâi apropii referința de zero folosind modulul decelerației \(b\). Dacă la începutul pasului referința are modulul \(|v_k|\), timpul necesar până la zero este \(t_0=|v_k|/b\). Dacă rămâne timp din \(\Delta t\), accelerezi spre țintă folosind \(a\) și limitezi rezultatul la modulul țintei. Ambele rate sunt în m/s² pentru un semnal de viteză în m/s. Un limitator aplicat la duty cycle are rate în fracții de comandă pe secundă.</p>
<table><thead><tr><th>Condiție la începutul pasului</th><th>Operație</th></tr></thead><tbody>
<tr><td>Ținta are semn opus și \(\Delta t\le t_0\).</td><td>Reduci modulul vitezei cu \(b\Delta t\).</td></tr>
<tr><td>Ținta are semn opus și \(\Delta t\gt t_0\).</td><td>Ajungi la zero după \(t_0\), apoi folosești cel mult \(a(\Delta t-t_0)\) în sensul țintei.</td></tr>
<tr><td>Ținta este zero sau are același semn.</td><td>Te apropii de modulul cerut cu rata de accelerare sau de frânare, după cum modulul crește sau scade.</td></tr>
</tbody></table>
<p>Exemplu: ținta este +1 m/s, referința curentă este −0,06 m/s, \(b=2\,\mathrm{m/s^2}\), \(a=1\,\mathrm{m/s^2}\) și pasul e de 50 ms. Ajungi la zero după 30 ms și accelerezi încă 20 ms, deci referința nouă este +0,02 m/s. Un limitator algebric cu rată crescătoare 1 m/s² obține −0,01 m/s pe același pas. Pentru a compara politicile pe robot, loghează separat semnalul cerut, referința limitată și viteza encoderului. Calculează timpul până la zero pentru referință și măsoară-l separat pentru mecanism.</p>
<p><strong>Exersează.</strong> Dacă pasul este de 20 ms în exemplul anterior, unde rămâne referința? Dacă ținta trece de la −0,5 la −0,8 m/s, alegi rata de frânare sau de accelerare după modul?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=asymmetric-motion-profile&amp;team=1">Compară cele două inversări în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-65">Calculează când trebuie să înceapă frânarea spre o poziție</a> · <a href="https://docs.wpilib.org/en/latest/docs/software/advanced-controls/filters/slew-rate-limiter.html">WPILib despre limitarea ratei</a></p>
<h3>Testează unde aplici limita</h3>$atlas_text$),
  (999519, 65, $atlas_text$8b688fc6863ca9c888f74d7034c8211a$atlas_text$, $atlas_text$eed27496d9e07220275c8164a0b53dd6$atlas_text$, 1, $atlas_text$<h3>Ce primește controllerul?</h3>$atlas_text$, $atlas_text$<h3>Calculează profilul când frânarea are altă limită decât accelerarea</h3>
<p>Un lift poate accelera mai lent decât poate frâna. Ca să aflăm unde începe frânarea, privim aria de sub graficul viteză–timp. Pentru o mișcare de la repaus la repaus, cu accelerație \(a\gt0\) și decelerație de modul \(b\gt0\), timpul de accelerare până la viteza \(v\) este \(v/a\), iar timpul de frânare este \(v/b\). Distanțele pe cele două porțiuni sunt ariile celor două triunghiuri:</p>
\[
d_a=\frac{v^2}{2a},\qquad d_b=\frac{v^2}{2b}.
\]
<p>Ca să ai o porțiune la viteza maximă \(v_{\max}\), trebuie să încapă mai întâi ambele triunghiuri. Dacă distanța disponibilă \(d\) e prea mică, pune \(d=d_a+d_b\) și rezolvă pentru viteza de vârf:</p>
\[
v_{\text{vârf}}=\min\!\left(v_{\max},\sqrt{\frac{2d}{1/a+1/b}}\right).
\]
<p>La \(d=1\,\mathrm m\), \(a=1\,\mathrm{m/s^2}\), \(b=2\,\mathrm{m/s^2}\) și \(v_{\max}=1\,\mathrm{m/s}\), accelerarea cere 0,50 m, iar frânarea 0,25 m. Rămân 0,25 m de croazieră. Frânarea începe după 0,75 m, iar fazele durează 1 s, 0,25 s și 0,50 s. Dacă mișcarea disponibilă este doar 0,50 m, viteza de vârf scade la \(\sqrt{2/3}\approx0{,}816\,\mathrm{m/s}\), iar croaziera dispare. Road Runner 1.0 expune un minim de accelerație negativ și un maxim pozitiv prin <code>ProfileAccelerationConstraint</code>. Exemplul de aici este un profil scalar ideal.</p>
<h3>Verifică dacă o țintă nouă mai permite oprirea</h3>
<p>Dacă mecanismul se mișcă deja cu 0,8 m/s către o țintă nouă aflată la 0,10 m, modelul cu \(b=2\,\mathrm{m/s^2}\) cere \(0{,}8^2/(2\cdot2)=0{,}16\,\mathrm m\) pentru oprire. Chiar dacă începi frânarea imediat, depășești ținta cu cel puțin 0,06 m în model. Un profil de la repaus ar ascunde această problemă. Pornește replanificarea din poziția și viteza actuale și verifică distanța de frânare disponibilă. Pe mecanism, latența, încărcarea și tensiunea pot schimba distanța măsurată. Măsoară oprirea înainte de a alege o marjă.</p>
<p><strong>Exersează.</strong> Ce distanță minimă cere atingerea vitezei de 1 m/s dacă frânarea scade la 1 m/s²? La 0,10 m de țintă și \(b=2\,\mathrm{m/s^2}\), care e viteza maximă de la care poți opri în model?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=asymmetric-motion-profile">Variază distanța și decelerația în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999516">Vezi cum se schimbă sensul unei referințe de viteză</a> · <a href="https://rr.brott.dev/docs/v1-0/new-features/">Documentația Road Runner 1.0</a></p>
<h3>Ce primește controllerul?</h3>$atlas_text$, $atlas_text$<h3>Calculează profilul când frânarea are altă limită decât accelerarea</h3>
<p>Un lift poate accelera mai lent decât poate frâna. Ca să aflăm unde începe frânarea, privim aria de sub graficul viteză–timp. Pentru o mișcare de la repaus la repaus, cu accelerație \(a\gt0\) și decelerație de modul \(b\gt0\), timpul de accelerare până la viteza \(v\) este \(v/a\), iar timpul de frânare este \(v/b\). Distanțele pe cele două porțiuni sunt ariile celor două triunghiuri:</p>
\[
d_a=\frac{v^2}{2a},\qquad d_b=\frac{v^2}{2b}.
\]
<p>Ca să ai o porțiune la viteza maximă \(v_{\max}\), trebuie să încapă mai întâi ambele triunghiuri. Dacă distanța disponibilă \(d\) e prea mică, pune \(d=d_a+d_b\) și rezolvă pentru viteza de vârf:</p>
\[
v_{\text{vârf}}=\min\!\left(v_{\max},\sqrt{\frac{2d}{1/a+1/b}}\right).
\]
<p>La \(d=1\,\mathrm m\), \(a=1\,\mathrm{m/s^2}\), \(b=2\,\mathrm{m/s^2}\) și \(v_{\max}=1\,\mathrm{m/s}\), accelerarea cere 0,50 m, iar frânarea 0,25 m. Rămân 0,25 m de croazieră. Frânarea începe după 0,75 m, iar fazele durează 1 s, 0,25 s și 0,50 s. Dacă mișcarea disponibilă este doar 0,50 m, viteza de vârf scade la \(\sqrt{2/3}\approx0{,}816\,\mathrm{m/s}\), iar croaziera dispare. Road Runner 1.0 expune un minim de accelerație negativ și un maxim pozitiv prin <code>ProfileAccelerationConstraint</code>. Exemplul de aici este un profil scalar ideal.</p>
<h3>Verifică dacă o țintă nouă mai permite oprirea</h3>
<p>Dacă mecanismul se mișcă deja cu 0,8 m/s către o țintă nouă aflată la 0,10 m, modelul cu \(b=2\,\mathrm{m/s^2}\) cere \(0{,}8^2/(2\cdot2)=0{,}16\,\mathrm m\) pentru oprire. Chiar dacă începi frânarea imediat, depășești ținta cu cel puțin 0,06 m în model. Un profil de la repaus ar ascunde această problemă. Pornește replanificarea din poziția și viteza actuale și verifică distanța de frânare disponibilă. Pe mecanism, latența, încărcarea și tensiunea pot schimba distanța măsurată. Măsoară oprirea înainte de a alege o marjă.</p>
<p><strong>Exersează.</strong> Ce distanță minimă cere atingerea vitezei de 1 m/s dacă frânarea scade la 1 m/s²? La 0,10 m de țintă și \(b=2\,\mathrm{m/s^2}\), care e viteza maximă de la care poți opri în model?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=asymmetric-motion-profile&amp;team=1">Variază distanța și decelerația în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-62">Vezi cum se schimbă sensul unei referințe de viteză</a> · <a href="https://rr.brott.dev/docs/v1-0/new-features/">Documentația Road Runner 1.0</a></p>
<h3>Ce primește controllerul?</h3>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_asymmetric_profile_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_asymmetric_profile_patches where public_id=item.public_id order by ordinal loop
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

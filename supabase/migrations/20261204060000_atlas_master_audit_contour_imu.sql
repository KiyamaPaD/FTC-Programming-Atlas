-- Atlas audit: winding number and accumulated IMU yaw.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_contour_imu_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_contour_imu_patches values
(999478, 22, $atlas_text$75185708906ad92a5fc9d3e6ada5c8e1$atlas_text$, $atlas_text$825e5b7b86bce5e1b23b157b737206d0$atlas_text$, 1, $atlas_text$<h2>15. Orientation telemetry completă</h2>$atlas_text$, $atlas_text$<h3>O eroare de heading și o rotație acumulată răspund la întrebări diferite</h3>
<p>Imaginează-ți o săgeată pe un cadran. Orientările de 179° și −179° sunt la două grade distanță, chiar dacă numerele de pe ecran diferă cu 358°. Dacă vrei să orientezi robotul spre țintă pe drumul cel mai scurt, normalizezi diferența dintre țintă și citirea curentă. Dacă vrei să numeri o rotație completă, ai nevoie de istoricul citirilor. La început și la final poți vedea același yaw chiar dacă robotul s-a rotit cu 360°.</p>
<p>Notăm cu \(y_k\) yaw-ul citit la proba \(k\), exprimat în grade, și cu \(s_k\) rotația semnată acumulată de la prima probă. Funcția \(\operatorname{wrap}_{180}\) adaugă sau scade multipli de 360° până când rezultatul cade în intervalul \([-180^\circ,180^\circ)\). Dacă robotul se rotește cu strict mai puțin de 180° între două citiri valide consecutive, diferența scurtă îți recuperează variația netă a unghiului dintre ele.</p>
\[
\Delta_k=\operatorname{wrap}_{180}(y_k-y_{k-1}),\qquad s_0=0,\qquad s_k=s_{k-1}+\Delta_k .
\]
<table><thead><tr><th>Probă</th><th>Yaw (°)</th><th>Diferență brută (°)</th><th>Diferență normalizată (°)</th><th>Rotație acumulată (°)</th></tr></thead><tbody>
<tr><td>0</td><td>170</td><td>—</td><td>—</td><td>0</td></tr>
<tr><td>1</td><td>179</td><td>9</td><td>9</td><td>9</td></tr>
<tr><td>2</td><td>−179</td><td>−358</td><td>2</td><td>11</td></tr>
<tr><td>3</td><td>−169</td><td>10</td><td>10</td><td>21</td></tr>
</tbody></table>
<p>În Java, citește \(y_k\) cu <code>imu.getRobotYawPitchRollAngles().getYaw(AngleUnit.DEGREES)</code>. Funcția <code>normalizeDegrees()</code> din exemplul precedent primește de data aceasta <code>currentYaw - previousYaw</code>. Aduni diferența normalizată la total și abia apoi înlocuiești proba anterioară. Prima citire fixează reperul și lasă totalul la zero. După <code>resetYaw()</code>, pornește un segment nou de măsurare. Resetarea schimbă scara de citire și poate produce un salt fără ca robotul să se rotească.</p>
<p>Ipoteza de sub 180° trebuie verificată pentru intervalul real dintre probe, inclusiv după pauze sau după citiri invalide. Dacă vezi 10°, apoi −150°, citirile singure sunt compatibile cu −160° și cu +200°. Exact la 180° nici sensul nu se poate determina din două valori. Într-un test pe podea, înregistrează timpul probelor, yaw-ul brut și totalul și compară cu marcaje la fiecare sfert de tură. Driftul și înclinarea robotului pot afecta rezultatul. Modelul de aici presupune rotație plană.</p>
<p><strong>Exersează.</strong> Ce total dau probele −170°, −179°, 179°, 169°? De ce un regulator care caută orientarea pe drumul scurt folosește eroarea normalizată față de țintă, chiar dacă telemetria păstrează un total de peste 360°?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=contour">Compară unghiul afișat cu rotația continuă</a> · <a href="https://ftcprogrammingatlas.com/node/999686">Vezi cum aceeași rotație se regăsește într-o integrală</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/imu/imu.html#read-imu-angles-basic">FIRST Universal IMU Interface</a></p>
<h2>15. Orientation telemetry completă</h2>$atlas_text$, $atlas_text$<h3>O eroare de heading și o rotație acumulată răspund la întrebări diferite</h3>
<p>Imaginează-ți o săgeată pe un cadran. Orientările de 179° și −179° sunt la două grade distanță, chiar dacă numerele de pe ecran diferă cu 358°. Dacă vrei să orientezi robotul spre țintă pe drumul cel mai scurt, normalizezi diferența dintre țintă și citirea curentă. Dacă vrei să numeri o rotație completă, ai nevoie de istoricul citirilor. La început și la final poți vedea același yaw chiar dacă robotul s-a rotit cu 360°.</p>
<p>Notăm cu \(y_k\) yaw-ul citit la proba \(k\), exprimat în grade, și cu \(s_k\) rotația semnată acumulată de la prima probă. Funcția \(\operatorname{wrap}_{180}\) adaugă sau scade multipli de 360° până când rezultatul cade în intervalul \([-180^\circ,180^\circ)\). Dacă robotul se rotește cu strict mai puțin de 180° între două citiri valide consecutive, diferența scurtă îți recuperează variația netă a unghiului dintre ele.</p>
\[
\Delta_k=\operatorname{wrap}_{180}(y_k-y_{k-1}),\qquad s_0=0,\qquad s_k=s_{k-1}+\Delta_k .
\]
<table><thead><tr><th>Probă</th><th>Yaw (°)</th><th>Diferență brută (°)</th><th>Diferență normalizată (°)</th><th>Rotație acumulată (°)</th></tr></thead><tbody>
<tr><td>0</td><td>170</td><td>—</td><td>—</td><td>0</td></tr>
<tr><td>1</td><td>179</td><td>9</td><td>9</td><td>9</td></tr>
<tr><td>2</td><td>−179</td><td>−358</td><td>2</td><td>11</td></tr>
<tr><td>3</td><td>−169</td><td>10</td><td>10</td><td>21</td></tr>
</tbody></table>
<p>În Java, citește \(y_k\) cu <code>imu.getRobotYawPitchRollAngles().getYaw(AngleUnit.DEGREES)</code>. Funcția <code>normalizeDegrees()</code> din exemplul precedent primește de data aceasta <code>currentYaw - previousYaw</code>. Aduni diferența normalizată la total și abia apoi înlocuiești proba anterioară. Prima citire fixează reperul și lasă totalul la zero. După <code>resetYaw()</code>, pornește un segment nou de măsurare. Resetarea schimbă scara de citire și poate produce un salt fără ca robotul să se rotească.</p>
<p>Ipoteza de sub 180° trebuie verificată pentru intervalul real dintre probe, inclusiv după pauze sau după citiri invalide. Dacă vezi 10°, apoi −150°, citirile singure sunt compatibile cu −160° și cu +200°. Exact la 180° nici sensul nu se poate determina din două valori. Într-un test pe podea, înregistrează timpul probelor, yaw-ul brut și totalul și compară cu marcaje la fiecare sfert de tură. Driftul și înclinarea robotului pot afecta rezultatul. Modelul de aici presupune rotație plană.</p>
<p><strong>Exersează.</strong> Ce total dau probele −170°, −179°, 179°, 169°? De ce un regulator care caută orientarea pe drumul scurt folosește eroarea normalizată față de țintă, chiar dacă telemetria păstrează un total de peste 360°?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=contour&amp;team=1">Compară unghiul afișat cu rotația continuă</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-231">Vezi cum aceeași rotație se regăsește într-o integrală</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/imu/imu.html#read-imu-angles-basic">FIRST Universal IMU Interface</a></p>
<h2>15. Orientation telemetry completă</h2>$atlas_text$),
(999686, 231, $atlas_text$499d9cbf3436623eb48c9ad363df835a$atlas_text$, $atlas_text$4b4f158a5a559cdc9d426a1dfc486521$atlas_text$, 1, $atlas_text$<h3>Ce se întâmplă dacă excluzi punctul problematic?</h3>$atlas_text$, $atlas_text$<h3>De ce numărul de ture rămâne în integrală?</h3>
<p>Imaginează-ți că stai în origine și privești un punct care se mișcă pe contur. Mișcarea lui are două efecte pentru tine. Punctul se poate apropia sau depărta și poți fi nevoit să îți întorci privirea. Cât de aproape se află la final se vede din pozițiile de la capete. Cât ți-ai rotit privirea depinde de tot traseul. După o tură completă, direcția finală coincide cu cea inițială, dar rotația parcursă este de 360°.</p>
<p>Presupunem că drumul \(z(t)\), pentru \(a\le t\le b\), este neted pe bucăți și nu trece prin zero. La fiecare moment, \(\rho(t)=|z(t)|&gt;0\) este distanța la origine. Alegem un unghi inițial și îl urmărim continuu pe parcurs, fără să-l readucem în intervalul de afișare după fiecare citire. Notăm acest unghi cu \(\theta(t)\), în radiani. Scriem \(z(t)=\rho(t)e^{i\theta(t)}\) și derivăm produsul.</p>
\[
\begin{aligned}
z'(t)&amp;=\rho'(t)e^{i\theta(t)}+i\theta'(t)\rho(t)e^{i\theta(t)},\\
\frac{z'(t)}{z(t)}&amp;=\frac{\rho'(t)}{\rho(t)}+i\theta'(t).
\end{aligned}
\]
<p>Primul termen este derivata lui \(\ln\rho(t)\). Al doilea măsoară viteza de rotație a direcției privirii, înmulțită cu \(i\). Integrarea pe fiecare bucată și însumarea diferențelor de la capete dau:</p>
\[
\int_\gamma \frac{dz}{z}
=\ln\frac{\rho(b)}{\rho(a)}+i\bigl(\theta(b)-\theta(a)\bigr).
\]
<p>Dacă drumul este închis, \(\rho(b)=\rho(a)\), deci logaritmul este zero. Unghiurile de la capete descriu aceeași direcție, așadar diferența lor este \(2\pi n\), unde întregul \(n\) este numărul de înfășurări cu semn. De aici rezultă \(\oint_\gamma dz/z=2\pi i n\). Un tur antiorar urmat de un tur orar dă \(n=0\): contează rotația netă.</p>
<p>Uită-te acum la cercul \(z(t)=2+e^{it}\), cu \(0\le t\le2\pi\). Partea reală este cel puțin 1. Privirea rămâne în jumătatea dreaptă, unde poți alege unghiul continuu între \(-\pi/2\) și \(\pi/2\). Pleci de la \(z=3\) cu unghi zero și revii la \(z=3\) cu unghi zero, deci integrala este zero. Dacă deplasezi centrul la 1 și păstrezi raza, \(z(\pi)=0\). Raportul \(z'/z\) devine singular pe contur și calculul integral pe tot cercul nu mai este definit în sensul obișnuit.</p>
<p><strong>Exersează.</strong> Pe drumul \(z(t)=1+t\), cu \(0\le t\le1\), care dintre cele două contribuții rămâne și ce valoare are? Dacă un contur parcurge două ture antiorar și una orar în jurul originii, ce rotație netă trebuie să recuperezi?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=contour">Deplasează cercul și urmărește unghiurile</a> · <a href="https://ftcprogrammingatlas.com/node/999478">Trecerea prin ±180° în citirile IMU</a> · <a href="https://www.math.ucdavis.edu/~romik/data/uploads/teaching/math205a-2018/complex-analysis-2018.pdf#page=36">UC Davis · Complex Analysis Lecture Notes, indicele de înfășurare</a></p>
<h3>Ce se întâmplă dacă excluzi punctul problematic?</h3>$atlas_text$, $atlas_text$<h3>De ce numărul de ture rămâne în integrală?</h3>
<p>Imaginează-ți că stai în origine și privești un punct care se mișcă pe contur. Mișcarea lui are două efecte pentru tine. Punctul se poate apropia sau depărta și poți fi nevoit să îți întorci privirea. Cât de aproape se află la final se vede din pozițiile de la capete. Cât ți-ai rotit privirea depinde de tot traseul. După o tură completă, direcția finală coincide cu cea inițială, dar rotația parcursă este de 360°.</p>
<p>Presupunem că drumul \(z(t)\), pentru \(a\le t\le b\), este neted pe bucăți și nu trece prin zero. La fiecare moment, \(\rho(t)=|z(t)|&gt;0\) este distanța la origine. Alegem un unghi inițial și îl urmărim continuu pe parcurs, fără să-l readucem în intervalul de afișare după fiecare citire. Notăm acest unghi cu \(\theta(t)\), în radiani. Scriem \(z(t)=\rho(t)e^{i\theta(t)}\) și derivăm produsul.</p>
\[
\begin{aligned}
z'(t)&amp;=\rho'(t)e^{i\theta(t)}+i\theta'(t)\rho(t)e^{i\theta(t)},\\
\frac{z'(t)}{z(t)}&amp;=\frac{\rho'(t)}{\rho(t)}+i\theta'(t).
\end{aligned}
\]
<p>Primul termen este derivata lui \(\ln\rho(t)\). Al doilea măsoară viteza de rotație a direcției privirii, înmulțită cu \(i\). Integrarea pe fiecare bucată și însumarea diferențelor de la capete dau:</p>
\[
\int_\gamma \frac{dz}{z}
=\ln\frac{\rho(b)}{\rho(a)}+i\bigl(\theta(b)-\theta(a)\bigr).
\]
<p>Dacă drumul este închis, \(\rho(b)=\rho(a)\), deci logaritmul este zero. Unghiurile de la capete descriu aceeași direcție, așadar diferența lor este \(2\pi n\), unde întregul \(n\) este numărul de înfășurări cu semn. De aici rezultă \(\oint_\gamma dz/z=2\pi i n\). Un tur antiorar urmat de un tur orar dă \(n=0\): contează rotația netă.</p>
<p>Uită-te acum la cercul \(z(t)=2+e^{it}\), cu \(0\le t\le2\pi\). Partea reală este cel puțin 1. Privirea rămâne în jumătatea dreaptă, unde poți alege unghiul continuu între \(-\pi/2\) și \(\pi/2\). Pleci de la \(z=3\) cu unghi zero și revii la \(z=3\) cu unghi zero, deci integrala este zero. Dacă deplasezi centrul la 1 și păstrezi raza, \(z(\pi)=0\). Raportul \(z'/z\) devine singular pe contur și calculul integral pe tot cercul nu mai este definit în sensul obișnuit.</p>
<p><strong>Exersează.</strong> Pe drumul \(z(t)=1+t\), cu \(0\le t\le1\), care dintre cele două contribuții rămâne și ce valoare are? Dacă un contur parcurge două ture antiorar și una orar în jurul originii, ce rotație netă trebuie să recuperezi?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=contour&amp;team=1">Deplasează cercul și urmărește unghiurile</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-22">Trecerea prin ±180° în citirile IMU</a> · <a href="https://www.math.ucdavis.edu/~romik/data/uploads/teaching/math205a-2018/complex-analysis-2018.pdf#page=36">UC Davis · Complex Analysis Lecture Notes, indicele de înfășurare</a></p>
<h3>Ce se întâmplă dacă excluzi punctul problematic?</h3>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_contour_imu_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_contour_imu_patches where public_id=item.public_id order by ordinal loop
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

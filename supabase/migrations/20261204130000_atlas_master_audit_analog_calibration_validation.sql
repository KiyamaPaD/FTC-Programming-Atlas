-- Atlas audit: analog calibration validation and ADC resolution.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_analog_calibration_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_analog_calibration_patches values
(999477, 21, $atlas_text$78298542e656c30dbc691d3d39aadaa2$atlas_text$, $atlas_text$e10b5cc8e0555ead585e56c06acf4a35$atlas_text$, 1, $atlas_text$<h2>9. Color sensing</h2>$atlas_text$, $atlas_text$<h3>Verifică unghiul la mijlocul cursei</h3>
<p>Imaginează-ți un braț care merge de la 0° la 90°. Un senzor analogic montat pe braț indică 0,80 V și 2,60 V la cele două capete. Dacă tensiunea crește uniform cu unghiul, diferența de 1,80 V reprezintă întreaga cursă. Fracția de cursă parcursă se obține comparând creșterea față de primul capăt cu creșterea totală. Înmulțești apoi fracția cu 90°:</p>
\[
f=\frac{V-0{,}80\,\mathrm{V}}{2{,}60\,\mathrm{V}-0{,}80\,\mathrm{V}},\qquad \widehat\theta=90^\circ f .
\]
<p>\(V\) este tensiunea citită, \(f\) nu are unitate, iar \(\widehat\theta\) este unghiul estimat în grade. Orice dreaptă ajustată astfel va trece prin cele două puncte folosite la calibrare. Pentru a testa dreapta ai nevoie de o poziție măsurată separat, de exemplu 45° pe un reper mecanic.</p>
<table><thead><tr><th>Probă sintetică</th><th>Unghi de referință</th><th>Tensiune citită</th><th>Unghi estimat</th><th>Eroare estimat − referință</th></tr></thead><tbody>
<tr><td>Capăt de calibrare</td><td>0°</td><td>0,80 V</td><td>0°</td><td>0°</td></tr>
<tr><td>Poziție de validare</td><td>45°</td><td>1,88 V</td><td>54°</td><td>+9°</td></tr>
<tr><td>Capăt de calibrare</td><td>90°</td><td>2,60 V</td><td>90°</td><td>0°</td></tr>
</tbody></table>
<p>La 45°, dreapta ar prezice 1,70 V. Cu 1,88 V citit efectiv în exemplu, fracția calculată este \(1{,}08/1{,}80=0{,}60\), deci codul afișează 54°. Dacă mecanismul acceptă cel mult 2° eroare, maparea nu trece verificarea. O singură probă interioară infirmă toleranța în acel punct. Pentru a înțelege cauza, ai nevoie de mai multe probe.</p>
<p>În OpMode, citește o dată <code>analogInput.getVoltage()</code> per iterație și folosește aceeași probă pentru conversie și log. Înregistrează <code>referenceDeg</code>, <code>rawVolts</code>, <code>estimatedDeg</code> și <code>residualDeg</code>. Pe banc, folosește poziții interioare cunoscute și repetă apropierea din ambele sensuri, cu mecanismul în repaus la citire. Dacă abaterea se repetă cu aceeași formă, verifică montajul și transferul senzorului. Dacă se schimbă în funcție de sens, verifică jocul mecanic. Dacă valorile se împrăștie la aceeași poziție și din același sens, cuantifică răspândirea înainte să alegi filtrarea.</p>
<p>În cod, verifică tensiunea finită, diferența suficientă dintre capete și domeniul validat înainte de conversie. Dacă maparea liniară este insuficientă și răspunsul rămâne monoton și repetabil, poți interpola pe segmente între repere măsurate. Folosește alte poziții ca să validezi și această mapare. Extrapolarea dincolo de cursa măsurată cere o validare proprie.</p>
<p><strong>Exersează.</strong> La referința de 45° măsori 1,52 V. Calculează unghiul estimat și eroarea cu semn. În ce condiții ar fi utilă o nouă probă din sensul opus?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=analog-calibration-validation">Verifică toleranța în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999528">Vezi câtă eroare poate introduce convertorul analog-digital</a> · <a href="https://docs.revrobotics.com/duo-control/sensors/analog">REV · Senzori analogici</a></p>
<h2>9. Color sensing</h2>$atlas_text$, $atlas_text$<h3>Verifică unghiul la mijlocul cursei</h3>
<p>Imaginează-ți un braț care merge de la 0° la 90°. Un senzor analogic montat pe braț indică 0,80 V și 2,60 V la cele două capete. Dacă tensiunea crește uniform cu unghiul, diferența de 1,80 V reprezintă întreaga cursă. Fracția de cursă parcursă se obține comparând creșterea față de primul capăt cu creșterea totală. Înmulțești apoi fracția cu 90°:</p>
\[
f=\frac{V-0{,}80\,\mathrm{V}}{2{,}60\,\mathrm{V}-0{,}80\,\mathrm{V}},\qquad \widehat\theta=90^\circ f .
\]
<p>\(V\) este tensiunea citită, \(f\) nu are unitate, iar \(\widehat\theta\) este unghiul estimat în grade. Orice dreaptă ajustată astfel va trece prin cele două puncte folosite la calibrare. Pentru a testa dreapta ai nevoie de o poziție măsurată separat, de exemplu 45° pe un reper mecanic.</p>
<table><thead><tr><th>Probă sintetică</th><th>Unghi de referință</th><th>Tensiune citită</th><th>Unghi estimat</th><th>Eroare estimat − referință</th></tr></thead><tbody>
<tr><td>Capăt de calibrare</td><td>0°</td><td>0,80 V</td><td>0°</td><td>0°</td></tr>
<tr><td>Poziție de validare</td><td>45°</td><td>1,88 V</td><td>54°</td><td>+9°</td></tr>
<tr><td>Capăt de calibrare</td><td>90°</td><td>2,60 V</td><td>90°</td><td>0°</td></tr>
</tbody></table>
<p>La 45°, dreapta ar prezice 1,70 V. Cu 1,88 V citit efectiv în exemplu, fracția calculată este \(1{,}08/1{,}80=0{,}60\), deci codul afișează 54°. Dacă mecanismul acceptă cel mult 2° eroare, maparea nu trece verificarea. O singură probă interioară infirmă toleranța în acel punct. Pentru a înțelege cauza, ai nevoie de mai multe probe.</p>
<p>În OpMode, citește o dată <code>analogInput.getVoltage()</code> per iterație și folosește aceeași probă pentru conversie și log. Înregistrează <code>referenceDeg</code>, <code>rawVolts</code>, <code>estimatedDeg</code> și <code>residualDeg</code>. Pe banc, folosește poziții interioare cunoscute și repetă apropierea din ambele sensuri, cu mecanismul în repaus la citire. Dacă abaterea se repetă cu aceeași formă, verifică montajul și transferul senzorului. Dacă se schimbă în funcție de sens, verifică jocul mecanic. Dacă valorile se împrăștie la aceeași poziție și din același sens, cuantifică răspândirea înainte să alegi filtrarea.</p>
<p>În cod, verifică tensiunea finită, diferența suficientă dintre capete și domeniul validat înainte de conversie. Dacă maparea liniară este insuficientă și răspunsul rămâne monoton și repetabil, poți interpola pe segmente între repere măsurate. Folosește alte poziții ca să validezi și această mapare. Extrapolarea dincolo de cursa măsurată cere o validare proprie.</p>
<p><strong>Exersează.</strong> La referința de 45° măsori 1,52 V. Calculează unghiul estimat și eroarea cu semn. În ce condiții ar fi utilă o nouă probă din sensul opus?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=analog-calibration-validation&amp;team=1">Verifică toleranța în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-74">Vezi câtă eroare poate introduce convertorul analog-digital</a> · <a href="https://docs.revrobotics.com/duo-control/sensors/analog">REV · Senzori analogici</a></p>
<h2>9. Color sensing</h2>$atlas_text$),
(999528, 74, $atlas_text$c210b4a0813cb0ca391d01b27055c82e$atlas_text$, $atlas_text$a456108b85086e195334d7f5cc66a8f5$atlas_text$, 1, $atlas_text$<h2>Referințe pentru contractele verificate</h2>$atlas_text$, $atlas_text$<h3>Cât din eroarea de unghi poate veni de la ADC?</h3>
<p>La intrarea analogică ai o tensiune care poate varia continuu. Un convertor analog-digital (ADC) o încadrează într-unul dintre mai multe intervale și produce un cod. Într-un model unipolar ideal cu \(N\) biți și domeniu între 0 și \(V_{\mathrm{ref}}\), ai \(2^N\) intervale egale. Împarți lățimea domeniului la numărul de intervale și obții o treaptă de tensiune:</p>
\[
\Delta V_{\mathrm{ADC}}=\frac{V_{\mathrm{ref}}}{2^N}.
\]
<p>Dacă modelezi valoarea raportată prin centrul intervalului, tensiunea reală este cel mult la jumătate de treaptă de centru, cât timp intrarea se află în domeniu. La o mapare cu pantă \(m\), în grade pe volt, eroarea în tensiune se înmulțește cu \(|m|\). Comparăm aici estimările obținute cu aceiași coeficienți de calibrare:</p>
\[
\left|e_{\theta,\mathrm{ADC}}\right|\leq |m|\frac{\Delta V_{\mathrm{ADC}}}{2}.
\]
<p>În exemplul lecției Senzori, maparea celor două capete are panta \(m=90^\circ/1{,}80\,\mathrm{V}=50^\circ/\mathrm{V}\). Pentru un ADC <strong>ipotetic</strong> de 8 biți și 3,2 V, treapta este \(3{,}2/256=0{,}0125\,\mathrm{V}\), adică 12,5 mV. Efectul cuantizării este de cel mult \(50\cdot 0{,}0125/2=0{,}3125^\circ\). Un bit suplimentar dublează numărul de intervale și reduce această limită la 0,15625°. Abaterea de +9° calculată înainte de cuantizare rămâne în model, fiindcă tensiunea senzorului la mijloc nu urmează dreapta.</p>
<p><code>AnalogInput.getVoltage()</code> furnizează volți. Parametrii ADC din calcul sunt ipoteze didactice. Pentru un montaj real, verifică separat domeniul electric al canalului, pinul de semnal și tensiunile pe care le raportează efectiv combinația senzor–Hub. Valorile afișate cu mai multe zecimale nu demonstrează o rezoluție mai bună. Saturația, zgomotul, erorile de offset și erorile capetelor folosite la calibrare se adaugă ipotezelor care trebuie verificate pe banc.</p>
<p><strong>Exersează.</strong> La aceeași pantă și același domeniu, ce limită obții cu 6 biți? Verifică dacă o eroare repetabilă de 5° la o poziție fixă ar încăpea în această limită, în ipotezele modelului.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=analog-calibration-validation">Compară treapta ADC cu eroarea mapării</a> · <a href="https://ftcprogrammingatlas.com/node/999477">Refă validarea pe unghiuri de referință</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/AnalogInput.html">FTC RobotCore 12.0.0 · AnalogInput</a></p>
<h2>Referințe pentru contractele verificate</h2>$atlas_text$, $atlas_text$<h3>Cât din eroarea de unghi poate veni de la ADC?</h3>
<p>La intrarea analogică ai o tensiune care poate varia continuu. Un convertor analog-digital (ADC) o încadrează într-unul dintre mai multe intervale și produce un cod. Într-un model unipolar ideal cu \(N\) biți și domeniu între 0 și \(V_{\mathrm{ref}}\), ai \(2^N\) intervale egale. Împarți lățimea domeniului la numărul de intervale și obții o treaptă de tensiune:</p>
\[
\Delta V_{\mathrm{ADC}}=\frac{V_{\mathrm{ref}}}{2^N}.
\]
<p>Dacă modelezi valoarea raportată prin centrul intervalului, tensiunea reală este cel mult la jumătate de treaptă de centru, cât timp intrarea se află în domeniu. La o mapare cu pantă \(m\), în grade pe volt, eroarea în tensiune se înmulțește cu \(|m|\). Comparăm aici estimările obținute cu aceiași coeficienți de calibrare:</p>
\[
\left|e_{\theta,\mathrm{ADC}}\right|\leq |m|\frac{\Delta V_{\mathrm{ADC}}}{2}.
\]
<p>În exemplul lecției Senzori, maparea celor două capete are panta \(m=90^\circ/1{,}80\,\mathrm{V}=50^\circ/\mathrm{V}\). Pentru un ADC <strong>ipotetic</strong> de 8 biți și 3,2 V, treapta este \(3{,}2/256=0{,}0125\,\mathrm{V}\), adică 12,5 mV. Efectul cuantizării este de cel mult \(50\cdot 0{,}0125/2=0{,}3125^\circ\). Un bit suplimentar dublează numărul de intervale și reduce această limită la 0,15625°. Abaterea de +9° calculată înainte de cuantizare rămâne în model, fiindcă tensiunea senzorului la mijloc nu urmează dreapta.</p>
<p><code>AnalogInput.getVoltage()</code> furnizează volți. Parametrii ADC din calcul sunt ipoteze didactice. Pentru un montaj real, verifică separat domeniul electric al canalului, pinul de semnal și tensiunile pe care le raportează efectiv combinația senzor–Hub. Valorile afișate cu mai multe zecimale nu demonstrează o rezoluție mai bună. Saturația, zgomotul, erorile de offset și erorile capetelor folosite la calibrare se adaugă ipotezelor care trebuie verificate pe banc.</p>
<p><strong>Exersează.</strong> La aceeași pantă și același domeniu, ce limită obții cu 6 biți? Verifică dacă o eroare repetabilă de 5° la o poziție fixă ar încăpea în această limită, în ipotezele modelului.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=analog-calibration-validation&amp;team=1">Compară treapta ADC cu eroarea mapării</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-21">Refă validarea pe unghiuri de referință</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/AnalogInput.html">FTC RobotCore 12.0.0 · AnalogInput</a></p>
<h2>Referințe pentru contractele verificate</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_analog_calibration_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_analog_calibration_patches where public_id=item.public_id order by ordinal loop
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

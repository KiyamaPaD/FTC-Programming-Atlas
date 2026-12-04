-- Atlas audit: motor power and encoder port mapping.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_motor_port_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_motor_port_patches values
(999472, 16, $atlas_text$aedc9edcfb6d1933c560fa9650b1d106$atlas_text$, $atlas_text$f5d0798e1863f19ed38ce9dd1cf9e30f$atlas_text$, 1, $atlas_text$<h3>Recomandare Atlas pentru nume</h3>$atlas_text$, $atlas_text$<h3>Convenții pentru numele dispozitivelor</h3>$atlas_text$, $atlas_text$<h3>Convenții pentru numele dispozitivelor</h3>$atlas_text$),
(999472, 16, $atlas_text$aedc9edcfb6d1933c560fa9650b1d106$atlas_text$, $atlas_text$f5d0798e1863f19ed38ce9dd1cf9e30f$atlas_text$, 2, $atlas_text$<li>spații, underscore-uri și typo-uri;</li>$atlas_text$, $atlas_text$<li>caractere lipsă, spații din interiorul numelui și underscore-uri (SDK 12 curăță spațiile de la extremitățile numelui cerut);</li>$atlas_text$, $atlas_text$<li>caractere lipsă, spații din interiorul numelui și underscore-uri (SDK 12 curăță spațiile de la extremitățile numelui cerut);</li>$atlas_text$),
(999472, 16, $atlas_text$aedc9edcfb6d1933c560fa9650b1d106$atlas_text$, $atlas_text$f5d0798e1863f19ed38ce9dd1cf9e30f$atlas_text$, 3, $atlas_text$<h2>13. Ce se întâmplă dacă schimbi numele?</h2>$atlas_text$, $atlas_text$<h3>INIT reușește, dar se mișcă altă roată</h3>
<p>Ai două motoare de tracțiune, iar în configurația activă <code>left_drive</code> este la Motor 0 și <code>right_drive</code> la Motor 1, pe același Hub. Dacă puterea roții stângi ajunge fizic la Motor 1, apelul <code>hardwareMap.get(DcMotor.class, "left_drive")</code> găsește tot dispozitivul configurat pe portul 0. La o comandă trimisă acelui obiect, se mișcă roata din dreapta. Numele a fost rezolvat corect. Asocierea dintre port și roată a fost greșită.</p>
<p>Poți reconstrui traseul comenzii în două transformări. \(C\) duce numele logic \(n\) la portul configurat. \(P\) duce portul de putere la roata legată fizic. Pentru roata rezultată \(r\), întâi aplici \(C\), apoi \(P\):</p>
\[
r=P(C(n)).
\]
<p>În exemplu, \(C(\texttt{left\_drive})=0\) și \(P(0)=\text{dreapta}\). Numărul portului are sens împreună cu identificarea Hub-ului: Motor 0 de pe Control Hub și Motor 0 de pe Expansion Hub sunt canale diferite.</p>
<table><thead><tr><th>Observație</th><th>Ce verifici mai întâi</th></tr></thead><tbody>
<tr><td><code>get()</code> eșuează la INIT.</td><td>Configurația activă, numele și tipul cerut.</td></tr>
<tr><td><code>get()</code> reușește, dar mișcă roata opusă.</td><td>Mai întâi portul asociat în configurație, apoi cablul de putere care pleacă de acolo.</td></tr>
<tr><td>Roata corectă se mișcă în sens invers.</td><td>Convenția de sens, montajul și <code>setDirection()</code>, după confirmarea portului.</td></tr>
</tbody></table>
<p>Într-un OpMode de diagnostic, imediat după mapare, poți raporta <code>telemetry.addData("left_drive", "%s, port %d", leftDrive.getController().getConnectionInfo(), leftDrive.getPortNumber());</code>. Linia se adaugă în INIT după ce <code>leftDrive</code> a fost obținut ca <code>DcMotor</code>. Repetă pentru dreapta și actualizează telemetria. În SDK 12, <code>getPortNumber()</code> identifică portul pe controllerul motorului. Compară raportul cu configurația și cu etichetele de pe robot. O probă controlată, cu șasiul stabil și roțile libere, confirmă apoi separat roata mișcată.</p>
<p><strong>Exersează.</strong> Dacă inversezi atât numele în configurație, cât și cablurile de putere, ce roată va mișca <code>left_drive</code>? Ce informație ai cere din INIT ca să poți deosebi acel montaj de configurația inițială?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=motor-port-mapping">Inversează separat configurația și cablurile în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999483">Verifică traseul encoderului</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/DcMotor.html">FTC RobotCore 12.0.0 · DcMotor</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/configuring/configuring_dc_motor/configuring-dc-motor.html">FIRST · Configurarea motorului</a></p>
<h2>13. Ce se întâmplă dacă schimbi numele?</h2>$atlas_text$, $atlas_text$<h3>INIT reușește, dar se mișcă altă roată</h3>
<p>Ai două motoare de tracțiune, iar în configurația activă <code>left_drive</code> este la Motor 0 și <code>right_drive</code> la Motor 1, pe același Hub. Dacă puterea roții stângi ajunge fizic la Motor 1, apelul <code>hardwareMap.get(DcMotor.class, "left_drive")</code> găsește tot dispozitivul configurat pe portul 0. La o comandă trimisă acelui obiect, se mișcă roata din dreapta. Numele a fost rezolvat corect. Asocierea dintre port și roată a fost greșită.</p>
<p>Poți reconstrui traseul comenzii în două transformări. \(C\) duce numele logic \(n\) la portul configurat. \(P\) duce portul de putere la roata legată fizic. Pentru roata rezultată \(r\), întâi aplici \(C\), apoi \(P\):</p>
\[
r=P(C(n)).
\]
<p>În exemplu, \(C(\texttt{left\_drive})=0\) și \(P(0)=\text{dreapta}\). Numărul portului are sens împreună cu identificarea Hub-ului: Motor 0 de pe Control Hub și Motor 0 de pe Expansion Hub sunt canale diferite.</p>
<table><thead><tr><th>Observație</th><th>Ce verifici mai întâi</th></tr></thead><tbody>
<tr><td><code>get()</code> eșuează la INIT.</td><td>Configurația activă, numele și tipul cerut.</td></tr>
<tr><td><code>get()</code> reușește, dar mișcă roata opusă.</td><td>Mai întâi portul asociat în configurație, apoi cablul de putere care pleacă de acolo.</td></tr>
<tr><td>Roata corectă se mișcă în sens invers.</td><td>Convenția de sens, montajul și <code>setDirection()</code>, după confirmarea portului.</td></tr>
</tbody></table>
<p>Într-un OpMode de diagnostic, imediat după mapare, poți raporta <code>telemetry.addData("left_drive", "%s, port %d", leftDrive.getController().getConnectionInfo(), leftDrive.getPortNumber());</code>. Linia se adaugă în INIT după ce <code>leftDrive</code> a fost obținut ca <code>DcMotor</code>. Repetă pentru dreapta și actualizează telemetria. În SDK 12, <code>getPortNumber()</code> identifică portul pe controllerul motorului. Compară raportul cu configurația și cu etichetele de pe robot. O probă controlată, cu șasiul stabil și roțile libere, confirmă apoi separat roata mișcată.</p>
<p><strong>Exersează.</strong> Dacă inversezi atât numele în configurație, cât și cablurile de putere, ce roată va mișca <code>left_drive</code>? Ce informație ai cere din INIT ca să poți deosebi acel montaj de configurația inițială?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=motor-port-mapping&amp;team=1">Inversează separat configurația și cablurile în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-27">Verifică traseul encoderului</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/DcMotor.html">FTC RobotCore 12.0.0 · DcMotor</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/hardware_and_software_configuration/configuring/configuring_dc_motor/configuring-dc-motor.html">FIRST · Configurarea motorului</a></p>
<h2>13. Ce se întâmplă dacă schimbi numele?</h2>$atlas_text$),
(999483, 27, $atlas_text$b6f6e44e62c1c116d7d8e32fb52239f1$atlas_text$, $atlas_text$07ed8304fea3ac607ff36533a24c7bb9$atlas_text$, 1, $atlas_text$<h2>8. Ce trebuie să rămână în cap</h2>$atlas_text$, $atlas_text$<h3>Când două cabluri inversate ascund roata greșită</h3>
<p>Pe un șasiu cu două motoare, notează separat unde ajunge cablul de putere al fiecărei roți și unde ajunge cablul său de encoder. În configurația obișnuită, când citești encoderul prin obiectul <code>DcMotor</code> al unui canal, de exemplu 0, citirea vine de la intrarea Encoder 0 a aceluiași Hub. Pentru un encoder dedicat odometriei, asocierea cu motorul de tracțiune nu se presupune. Aici testăm numai perechile motor–encoder de tracțiune.</p>
<p>Într-un exemplu sintetic, numele <code>left_drive</code> este pe canalul 0. Inversăm cablurile de putere și pe cele de encoder. Motor 0 alimentează roata fizică din dreapta, iar encoderul acelei roți intră tot pe canalul 0. La o comandă scurtă pentru stânga, poziția citită ca <code>left_drive</code> urcă cu 100 ticks. Citirea arată credibil, însă se rotește dreapta.</p>
<p>Dacă \(F\) asociază roata cu portul fizic al encoderului, iar \(C^{-1}\) asociază acel port cu numele configurat, feedbackul pentru o roată \(r\) rotită independent se citește sub \(C^{-1}(F(r))\). Proba aceasta ocolește traseul de putere și dezvăluie inversarea ascunsă de prima probă.</p>
<table><thead><tr><th>Probă pe șasiu stabil, fără sarcină</th><th>Montaj corect</th><th>Putere și encodere inversate</th></tr></thead><tbody>
<tr><td>Comandă scurtă pentru <code>left_drive</code>.</td><td>Se mișcă stânga, variază citirea <code>left_drive</code>.</td><td>Se mișcă dreapta, variază tot citirea <code>left_drive</code>.</td></tr>
<tr><td>Rotește fizic stânga, cu ieșirile de motor la zero.</td><td>Variază citirea <code>left_drive</code>.</td><td>Variază citirea <code>right_drive</code>.</td></tr>
</tbody></table>
<p>Pe banc, urmărește mai întâi cablurile cu alimentarea oprită și notează <strong>Hub / Motor / Encoder / roată</strong>. Pentru proba de feedback, folosește un OpMode de citire care ține ieșirile la zero, fără buclă de poziție, doar pe un mecanism de tracțiune care se poate roti liber. Dacă mișcarea manuală cere forță sau mecanismul nu este accesibil în siguranță, verifică fizic traseul cablului cu robotul oprit. Înregistrează <code>getCurrentPosition()</code> înainte și după, întâi pentru o roată, apoi pentru cealaltă. Diferența în ticks este suficientă pentru a identifica intrarea care a reacționat. Zero la ambele citiri rămâne neconcludent: verifică amplitudinea mișcării, canalul folosit și continuitatea cablului înainte de a trage concluzii.</p>
<p><strong>Exersează.</strong> La comanda pentru stânga se mișcă stânga, dar crește citirea pentru dreapta. Dacă porturile din configurație sunt corecte, ce cablu verifici prima dată? Cum confirmi fără să pornești un motor?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=motor-port-mapping">Compară proba de comandă cu rotirea independentă</a> · <a href="https://ftcprogrammingatlas.com/node/999472">Verifică numele, Hub-ul și portul raportate în INIT</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/control_hard_compon/rc_components/hub/ports/ch-ports.html">FIRST · Porturile de motor și encoder</a></p>
<h2>8. Ce trebuie să rămână în cap</h2>$atlas_text$, $atlas_text$<h3>Când două cabluri inversate ascund roata greșită</h3>
<p>Pe un șasiu cu două motoare, notează separat unde ajunge cablul de putere al fiecărei roți și unde ajunge cablul său de encoder. În configurația obișnuită, când citești encoderul prin obiectul <code>DcMotor</code> al unui canal, de exemplu 0, citirea vine de la intrarea Encoder 0 a aceluiași Hub. Pentru un encoder dedicat odometriei, asocierea cu motorul de tracțiune nu se presupune. Aici testăm numai perechile motor–encoder de tracțiune.</p>
<p>Într-un exemplu sintetic, numele <code>left_drive</code> este pe canalul 0. Inversăm cablurile de putere și pe cele de encoder. Motor 0 alimentează roata fizică din dreapta, iar encoderul acelei roți intră tot pe canalul 0. La o comandă scurtă pentru stânga, poziția citită ca <code>left_drive</code> urcă cu 100 ticks. Citirea arată credibil, însă se rotește dreapta.</p>
<p>Dacă \(F\) asociază roata cu portul fizic al encoderului, iar \(C^{-1}\) asociază acel port cu numele configurat, feedbackul pentru o roată \(r\) rotită independent se citește sub \(C^{-1}(F(r))\). Proba aceasta ocolește traseul de putere și dezvăluie inversarea ascunsă de prima probă.</p>
<table><thead><tr><th>Probă pe șasiu stabil, fără sarcină</th><th>Montaj corect</th><th>Putere și encodere inversate</th></tr></thead><tbody>
<tr><td>Comandă scurtă pentru <code>left_drive</code>.</td><td>Se mișcă stânga, variază citirea <code>left_drive</code>.</td><td>Se mișcă dreapta, variază tot citirea <code>left_drive</code>.</td></tr>
<tr><td>Rotește fizic stânga, cu ieșirile de motor la zero.</td><td>Variază citirea <code>left_drive</code>.</td><td>Variază citirea <code>right_drive</code>.</td></tr>
</tbody></table>
<p>Pe banc, urmărește mai întâi cablurile cu alimentarea oprită și notează <strong>Hub / Motor / Encoder / roată</strong>. Pentru proba de feedback, folosește un OpMode de citire care ține ieșirile la zero, fără buclă de poziție, doar pe un mecanism de tracțiune care se poate roti liber. Dacă mișcarea manuală cere forță sau mecanismul nu este accesibil în siguranță, verifică fizic traseul cablului cu robotul oprit. Înregistrează <code>getCurrentPosition()</code> înainte și după, întâi pentru o roată, apoi pentru cealaltă. Diferența în ticks este suficientă pentru a identifica intrarea care a reacționat. Zero la ambele citiri rămâne neconcludent: verifică amplitudinea mișcării, canalul folosit și continuitatea cablului înainte de a trage concluzii.</p>
<p><strong>Exersează.</strong> La comanda pentru stânga se mișcă stânga, dar crește citirea pentru dreapta. Dacă porturile din configurație sunt corecte, ce cablu verifici prima dată? Cum confirmi fără să pornești un motor?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=motor-port-mapping&amp;team=1">Compară proba de comandă cu rotirea independentă</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-16">Verifică numele, Hub-ul și portul raportate în INIT</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/control_hard_compon/rc_components/hub/ports/ch-ports.html">FIRST · Porturile de motor și encoder</a></p>
<h2>8. Ce trebuie să rămână în cap</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_motor_port_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_motor_port_patches where public_id=item.public_id order by ordinal loop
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

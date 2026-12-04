-- Atlas audit: Mecanum and navigation: field and robot coordinate frames.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_mecanum_frames_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_mecanum_frames_patches values
(999479, 23, $atlas_text$190aac951c99b984a29e96dc2dec055f$atlas_text$, $atlas_text$993230c6499f533707ca961d659062dc$atlas_text$, 1, $atlas_text$<h2>13. Field-centric — iterative OpMode</h2>$atlas_text$, $atlas_text$<h3>De ce comanda înainte pe teren poate deveni strafe dreapta?</h3>
<p>Imaginează-ți o săgeată lipită pe podea, îndreptată spre +Y teren. La heading zero, robotul privește în direcția săgeții. Rotește acum șasiul cu 90° antiorar, privit de sus. Botul robotului ajunge spre −X teren, iar dreapta robotului ajunge spre +Y teren. Săgeata a rămas în același loc. Pentru a o urma, comanzi strafe dreapta.</p>
<p>Poți reconstrui calculul fără să memorezi semnul unghiului. Pentru heading \(h\) pozitiv antiorar, axa dreapta a robotului are componentele \((\cos h,\sin h)\) în cadrul terenului. Axa înainte este perpendiculară și are componentele \((-\sin h,\cos h)\). Pentru un vector de comandă \(d_F=(d_x,d_y)\), indicele \(F\) arată că numerele sunt date în cadrul terenului. Produsul scalar cu fiecare axă unitară îți spune cât din comandă cade pe axa respectivă, cu semn:</p>
\[
\begin{aligned}
d_{R,x}&amp;=d_x\cos h+d_y\sin h,\\
d_{R,y}&amp;=-d_x\sin h+d_y\cos h .
\end{aligned}
\]
<p>Indicele \(R\) înseamnă cadrul robotului. Prima componentă merge la strafe, iar a doua la comanda înainte/înapoi. Recunoști tocmai rotația cu \(-h\) din cod. Formula descrie aceeași săgeată, măsurată pe alte axe.</p>
<p>La \(h=90^\circ\), pentru comanda pe teren \((0,1)\), obții \((1,0)\) în cadrul robotului. Dacă intrarea de rotație este zero, în ordinea FL, BL, FR, BR formula de mixing din lecție dă \((1,-1,-1,1)\), în convenția de semne a nodului și înainte de orice compensare de strafe. La \(h=-90^\circ\), aceeași comandă devine \((-1,0)\). Aceste două probe la unghiuri cardinale te ajută să verifici semnul heading-ului. Verifică întâi și sensul roților în mod robot-centric.</p>
<p>În cod, componentele <code>rotX</code> și <code>rotY</code> sunt calculate din stick și heading. Funcțiile Java <code>Math.sin</code> și <code>Math.cos</code> primesc radiani. Coordonatele robotului pe teren nu apar în acest calcul, fiindcă stick-ul descrie o direcție și o intensitate. Dacă direcția este aleasă spre un punct fix din teren, calculează mai întâi diferența dintre punct și poziția robotului.</p>
<p><strong>Exersează.</strong> Ce comandă locală obții la heading 180° pentru \((0,1)\)? Ce direcție rezultă la heading +90° dacă folosești din greșeală \(+h\) în matricea de rotație?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=field-robot-point-vector">Rotește șasiul în simulator</a> · <a href="https://ftcprogrammingatlas.com/node/999527">Transformă și o poziție-țintă în cadrul robotului</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/imu/imu.html#read-imu-angles-basic">FIRST · Axele și semnul IMU</a></p>
<h2>13. Field-centric — iterative OpMode</h2>$atlas_text$, $atlas_text$<h3>De ce comanda înainte pe teren poate deveni strafe dreapta?</h3>
<p>Imaginează-ți o săgeată lipită pe podea, îndreptată spre +Y teren. La heading zero, robotul privește în direcția săgeții. Rotește acum șasiul cu 90° antiorar, privit de sus. Botul robotului ajunge spre −X teren, iar dreapta robotului ajunge spre +Y teren. Săgeata a rămas în același loc. Pentru a o urma, comanzi strafe dreapta.</p>
<p>Poți reconstrui calculul fără să memorezi semnul unghiului. Pentru heading \(h\) pozitiv antiorar, axa dreapta a robotului are componentele \((\cos h,\sin h)\) în cadrul terenului. Axa înainte este perpendiculară și are componentele \((-\sin h,\cos h)\). Pentru un vector de comandă \(d_F=(d_x,d_y)\), indicele \(F\) arată că numerele sunt date în cadrul terenului. Produsul scalar cu fiecare axă unitară îți spune cât din comandă cade pe axa respectivă, cu semn:</p>
\[
\begin{aligned}
d_{R,x}&amp;=d_x\cos h+d_y\sin h,\\
d_{R,y}&amp;=-d_x\sin h+d_y\cos h .
\end{aligned}
\]
<p>Indicele \(R\) înseamnă cadrul robotului. Prima componentă merge la strafe, iar a doua la comanda înainte/înapoi. Recunoști tocmai rotația cu \(-h\) din cod. Formula descrie aceeași săgeată, măsurată pe alte axe.</p>
<p>La \(h=90^\circ\), pentru comanda pe teren \((0,1)\), obții \((1,0)\) în cadrul robotului. Dacă intrarea de rotație este zero, în ordinea FL, BL, FR, BR formula de mixing din lecție dă \((1,-1,-1,1)\), în convenția de semne a nodului și înainte de orice compensare de strafe. La \(h=-90^\circ\), aceeași comandă devine \((-1,0)\). Aceste două probe la unghiuri cardinale te ajută să verifici semnul heading-ului. Verifică întâi și sensul roților în mod robot-centric.</p>
<p>În cod, componentele <code>rotX</code> și <code>rotY</code> sunt calculate din stick și heading. Funcțiile Java <code>Math.sin</code> și <code>Math.cos</code> primesc radiani. Coordonatele robotului pe teren nu apar în acest calcul, fiindcă stick-ul descrie o direcție și o intensitate. Dacă direcția este aleasă spre un punct fix din teren, calculează mai întâi diferența dintre punct și poziția robotului.</p>
<p><strong>Exersează.</strong> Ce comandă locală obții la heading 180° pentru \((0,1)\)? Ce direcție rezultă la heading +90° dacă folosești din greșeală \(+h\) în matricea de rotație?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=field-robot-point-vector&amp;team=1">Rotește șasiul în simulator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-73">Transformă și o poziție-țintă în cadrul robotului</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/imu/imu.html#read-imu-angles-basic">FIRST · Axele și semnul IMU</a></p>
<h2>13. Field-centric — iterative OpMode</h2>$atlas_text$),
(999527, 73, $atlas_text$2e9895da8cf04edbfca1609103560677$atlas_text$, $atlas_text$9d6fa8932240fb2886cea79b2acf100c$atlas_text$, 1, $atlas_text$<h2>Referințe pentru contractele verificate</h2>$atlas_text$, $atlas_text$<h3>Același calcul pentru un punct și un vector începe din locuri diferite</h3>
<p>Un marcaj de pe teren este în punctul \((3,1)\) m, iar centrul robotului este în \((2,1)\) m. Față de centrul robotului, marcajul se află la un metru spre +X teren. Pentru a afla asta, scazi poziția robotului înainte de orice rotație. Dacă robotul se află chiar la marcaj, scăderea dă zero, indiferent de orientare. E un test simplu pentru orice conversie de poziții.</p>
<p>Scriem \(p_F\) pentru poziția marcajului în cadrul terenului, \(o_F\) pentru poziția originii robotului și \(h\) pentru heading-ul robotului față de teren. Convenția coincide cu lecția de mecanum: la heading zero, +X este dreapta și +Y înainte. \(R(-h)\) exprimă o săgeată din teren pe axele robotului. Rezultă următoarele două conversii:</p>
\[
p_R=R(-h)(p_F-o_F),\qquad d_R=R(-h)d_F .
\]
<p>În prima formulă, \(p_F-o_F\) construiește săgeata de la robot la marcaj. În a doua, \(d_F\) este deja o săgeată, de exemplu o comandă de deplasare, și trece direct prin rotație. Pentru verificare, transformarea inversă a punctului este \(p_F=o_F+R(h)p_R\). Aduni originea abia după ce ai exprimat săgeata în cadrul terenului.</p>
<table><thead><tr><th>Probă la heading +90°</th><th>Componente pe axele terenului</th><th>Componente pe axele robotului</th></tr></thead><tbody>
<tr><td>Poziția marcajului față de robot</td><td>(3, 1) − (2, 1) = (1, 0) m</td><td>(0, −1) m, la un metru în spate</td></tr>
<tr><td>O deplasare spre +Y teren</td><td>(0, 1) m</td><td>(1, 0) m, la un metru în dreapta</td></tr>
</tbody></table>
<p>În Java poți citi un <code>Pose2D</code> prin <code>getX(DistanceUnit.METER)</code>, <code>getY(DistanceUnit.METER)</code> și <code>getHeading(AngleUnit.RADIANS)</code>. Metodele dau valori în unitățile cerute. Înainte de scădere, verifică în contractul producătorului pose-ului că poziția robotului și a țintei au aceeași origine și aceleași axe. De exemplu, o țintă primită în coordonate de cameră trebuie convertită folosind montajul camerei înainte să o combini cu un pose pe teren.</p>
<p><strong>Exersează.</strong> Pentru marcajul din tabel, unde ajunge poziția locală dacă muți robotul la \((3,1)\) fără să-l rotești? Ce obții dacă aplici formula inversă poziției locale \((0,-1)\) m din prima probă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=field-robot-point-vector">Mută robotul și compară poziția cu direcția</a> · <a href="https://ftcprogrammingatlas.com/node/999479">Aplică proiecția axelor la mecanum field-centric</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/11.0.0/org/firstinspires/ftc/robotcore/external/navigation/Pose2D.html">FTC RobotCore 11.0.0 · Pose2D</a></p>
<h2>Referințe pentru contractele verificate</h2>$atlas_text$, $atlas_text$<h3>Același calcul pentru un punct și un vector începe din locuri diferite</h3>
<p>Un marcaj de pe teren este în punctul \((3,1)\) m, iar centrul robotului este în \((2,1)\) m. Față de centrul robotului, marcajul se află la un metru spre +X teren. Pentru a afla asta, scazi poziția robotului înainte de orice rotație. Dacă robotul se află chiar la marcaj, scăderea dă zero, indiferent de orientare. E un test simplu pentru orice conversie de poziții.</p>
<p>Scriem \(p_F\) pentru poziția marcajului în cadrul terenului, \(o_F\) pentru poziția originii robotului și \(h\) pentru heading-ul robotului față de teren. Convenția coincide cu lecția de mecanum: la heading zero, +X este dreapta și +Y înainte. \(R(-h)\) exprimă o săgeată din teren pe axele robotului. Rezultă următoarele două conversii:</p>
\[
p_R=R(-h)(p_F-o_F),\qquad d_R=R(-h)d_F .
\]
<p>În prima formulă, \(p_F-o_F\) construiește săgeata de la robot la marcaj. În a doua, \(d_F\) este deja o săgeată, de exemplu o comandă de deplasare, și trece direct prin rotație. Pentru verificare, transformarea inversă a punctului este \(p_F=o_F+R(h)p_R\). Aduni originea abia după ce ai exprimat săgeata în cadrul terenului.</p>
<table><thead><tr><th>Probă la heading +90°</th><th>Componente pe axele terenului</th><th>Componente pe axele robotului</th></tr></thead><tbody>
<tr><td>Poziția marcajului față de robot</td><td>(3, 1) − (2, 1) = (1, 0) m</td><td>(0, −1) m, la un metru în spate</td></tr>
<tr><td>O deplasare spre +Y teren</td><td>(0, 1) m</td><td>(1, 0) m, la un metru în dreapta</td></tr>
</tbody></table>
<p>În Java poți citi un <code>Pose2D</code> prin <code>getX(DistanceUnit.METER)</code>, <code>getY(DistanceUnit.METER)</code> și <code>getHeading(AngleUnit.RADIANS)</code>. Metodele dau valori în unitățile cerute. Înainte de scădere, verifică în contractul producătorului pose-ului că poziția robotului și a țintei au aceeași origine și aceleași axe. De exemplu, o țintă primită în coordonate de cameră trebuie convertită folosind montajul camerei înainte să o combini cu un pose pe teren.</p>
<p><strong>Exersează.</strong> Pentru marcajul din tabel, unde ajunge poziția locală dacă muți robotul la \((3,1)\) fără să-l rotești? Ce obții dacă aplici formula inversă poziției locale \((0,-1)\) m din prima probă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=field-robot-point-vector&amp;team=1">Mută robotul și compară poziția cu direcția</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-23">Aplică proiecția axelor la mecanum field-centric</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/11.0.0/org/firstinspires/ftc/robotcore/external/navigation/Pose2D.html">FTC RobotCore 11.0.0 · Pose2D</a></p>
<h2>Referințe pentru contractele verificate</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_mecanum_frames_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_mecanum_frames_patches where public_id=item.public_id order by ordinal loop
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

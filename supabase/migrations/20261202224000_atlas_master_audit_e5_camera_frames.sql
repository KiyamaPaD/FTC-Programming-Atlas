-- Vision audit: camera extrinsics and odometry reference point.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_camera_frames_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_camera_frames_patches values
  (999503, 48, $atlas_text$4cf78a0897caa379bd35909e77e7dc4f$atlas_text$, $atlas_text$2287f035f44d111ca8d6cb42c9776540$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Reconstruiește poziția robotului dintr-un tag cunoscut</h3>
<p>Într-un exemplu plan, alegem X înainte și Y spre stânga pe robot, cu unghiurile pozitive în sens antiorar. Toate datele de mai jos sunt deja convertite în această convenție. Axele de ieșire din SDK se tratează separat. Pozițiile sunt în metri, iar unghiurile sunt date în grade pentru calculul de mână.</p>
<p>Harta pune tagul la (2,00, 1,50) m, cu orientarea 180°. Camera estimează că tagul este la (0,30, −1,10) m în reperul ei, rotit cu +90° față de ea. Din diferența orientărilor rezultă că axa camerei este la 90° în teren. Rotind vectorul cameră–tag cu 90°, obții (1,10, 0,30) m în teren. Scade-l din poziția cunoscută a tagului ca să obții poziția camerei: (0,90, 1,20) m.</p>
<p>Pe robot, obiectivul se află la 20 cm înainte și la 10 cm la stânga centrului. Camera este aliniată cu robotul, așa că și robotul are heading 90°. Offsetul local (0,20, 0,10) m devine (−0,10, 0,20) m după rotație. Acesta este vectorul de la centru la cameră. Scădem offsetul rotit din poziția camerei și aflăm centrul robotului:</p>
\[
(0{,}90,\ 1{,}20)-(-0{,}10,\ 0{,}20)=(1{,}00,\ 1{,}00)\,\mathrm m.
\]
<p>În laborator, rotește robotul și urmărește cum se mută lentila pe teren, deși centrul reconstituit rămâne fix. Dacă montura are și orientare proprie, determină heading-ul robotului din cel al camerei înainte să rotești offsetul monturii. Pentru o cameră înclinată, compune rotațiile și translațiile 3D în ordinea potrivită.</p>
<p><strong>Exersează.</strong> Dacă heading-ul este 180° și offsetul rămâne (0,20, 0,10) m, cum arată vectorul centru–cameră pe teren? Ce eroare de heading apare dacă asimilezi orientarea camerei cu a robotului atunci când montura este rotită cu 15°?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=camera-offset">Deschide laboratorul cu offsetul camerei</a> · <a href="https://ftcprogrammingatlas.com/node/999489">Compară cu reperul localizatorului</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Reconstruiește poziția robotului dintr-un tag cunoscut</h3>
<p>Într-un exemplu plan, alegem X înainte și Y spre stânga pe robot, cu unghiurile pozitive în sens antiorar. Toate datele de mai jos sunt deja convertite în această convenție. Axele de ieșire din SDK se tratează separat. Pozițiile sunt în metri, iar unghiurile sunt date în grade pentru calculul de mână.</p>
<p>Harta pune tagul la (2,00, 1,50) m, cu orientarea 180°. Camera estimează că tagul este la (0,30, −1,10) m în reperul ei, rotit cu +90° față de ea. Din diferența orientărilor rezultă că axa camerei este la 90° în teren. Rotind vectorul cameră–tag cu 90°, obții (1,10, 0,30) m în teren. Scade-l din poziția cunoscută a tagului ca să obții poziția camerei: (0,90, 1,20) m.</p>
<p>Pe robot, obiectivul se află la 20 cm înainte și la 10 cm la stânga centrului. Camera este aliniată cu robotul, așa că și robotul are heading 90°. Offsetul local (0,20, 0,10) m devine (−0,10, 0,20) m după rotație. Acesta este vectorul de la centru la cameră. Scădem offsetul rotit din poziția camerei și aflăm centrul robotului:</p>
\[
(0{,}90,\ 1{,}20)-(-0{,}10,\ 0{,}20)=(1{,}00,\ 1{,}00)\,\mathrm m.
\]
<p>În laborator, rotește robotul și urmărește cum se mută lentila pe teren, deși centrul reconstituit rămâne fix. Dacă montura are și orientare proprie, determină heading-ul robotului din cel al camerei înainte să rotești offsetul monturii. Pentru o cameră înclinată, compune rotațiile și translațiile 3D în ordinea potrivită.</p>
<p><strong>Exersează.</strong> Dacă heading-ul este 180° și offsetul rămâne (0,20, 0,10) m, cum arată vectorul centru–cameră pe teren? Ce eroare de heading apare dacă asimilezi orientarea camerei cu a robotului atunci când montura este rotită cu 15°?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=camera-offset&amp;team=1">Deschide laboratorul cu offsetul camerei</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-33">Compară cu reperul localizatorului</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999489, 33, $atlas_text$349ba29a2b13a25b2660fca5d29042fa$atlas_text$, $atlas_text$3c9aa551abea97e0ccc7948e4efe5a1e$atlas_text$, 1, $atlas_text$<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$, $atlas_text$<h3>Verifică dacă odometria și camera urmăresc același punct</h3>
<p>Localizatorul estimează poziția unui punct ales pe robot, de exemplu centrul șasiului. Camera este montată în alt punct. Pentru a compara cele două surse, exprimă poziția aceluiași punct în același reper de teren, în aceleași unități și la același moment.</p>
<p>Presupune că centrul este la (1,00, 1,00) m, iar camera stă la 20 cm înainte și 10 cm la stânga lui. Dacă în log compari direct coordonatele lentilei cu cele ale centrului, diferența depinde de heading:</p>
<table><thead><tr><th>Heading</th><th>Poziția camerei în teren (m)</th><th>Diferența aparentă față de centru</th></tr></thead><tbody>
<tr><td>0°</td><td>(1,20; 1,10)</td><td>(+20; +10) cm</td></tr>
<tr><td>90°</td><td>(0,90; 1,20)</td><td>(−10; +20) cm</td></tr>
<tr><td>180°</td><td>(0,80; 0,90)</td><td>(−20; −10) cm</td></tr>
</tbody></table>
<p>Lungimea diferenței este mereu de aproximativ 22,4 cm. Direcția ei se rotește împreună cu robotul. Într-un test cu centrul menținut pe un reper de podea, acest tipar este un indiciu că amesteci punctele urmărite sau ai un offset de montaj greșit. Verifică montura și convenția de axe înainte să interpretezi diferența ca drift sau să o treci prin testul de inovație.</p>
<p><strong>Exersează.</strong> Ce diferență aparentă obții la heading −90°? Cum ar arăta graficul dacă ai adăugat același decalaj de origine din teren la fiecare măsurătoare?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999503">Urmărește lanțul cameră–tag–teren, pas cu pas</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=camera-offset">Rotește montura în simulator</a></p>
<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$, $atlas_text$<h3>Verifică dacă odometria și camera urmăresc același punct</h3>
<p>Localizatorul estimează poziția unui punct ales pe robot, de exemplu centrul șasiului. Camera este montată în alt punct. Pentru a compara cele două surse, exprimă poziția aceluiași punct în același reper de teren, în aceleași unități și la același moment.</p>
<p>Presupune că centrul este la (1,00, 1,00) m, iar camera stă la 20 cm înainte și 10 cm la stânga lui. Dacă în log compari direct coordonatele lentilei cu cele ale centrului, diferența depinde de heading:</p>
<table><thead><tr><th>Heading</th><th>Poziția camerei în teren (m)</th><th>Diferența aparentă față de centru</th></tr></thead><tbody>
<tr><td>0°</td><td>(1,20; 1,10)</td><td>(+20; +10) cm</td></tr>
<tr><td>90°</td><td>(0,90; 1,20)</td><td>(−10; +20) cm</td></tr>
<tr><td>180°</td><td>(0,80; 0,90)</td><td>(−20; −10) cm</td></tr>
</tbody></table>
<p>Lungimea diferenței este mereu de aproximativ 22,4 cm. Direcția ei se rotește împreună cu robotul. Într-un test cu centrul menținut pe un reper de podea, acest tipar este un indiciu că amesteci punctele urmărite sau ai un offset de montaj greșit. Verifică montura și convenția de axe înainte să interpretezi diferența ca drift sau să o treci prin testul de inovație.</p>
<p><strong>Exersează.</strong> Ce diferență aparentă obții la heading −90°? Cum ar arăta graficul dacă ai adăugat același decalaj de origine din teren la fiecare măsurătoare?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-48">Urmărește lanțul cameră–tag–teren, pas cu pas</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=camera-offset&amp;team=1">Rotește montura în simulator</a></p>
<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_camera_frames_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_camera_frames_patches where public_id=item.public_id order by ordinal loop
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

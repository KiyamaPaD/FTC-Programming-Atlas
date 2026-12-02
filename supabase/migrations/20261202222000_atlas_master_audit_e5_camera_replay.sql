-- Camera audit: capture-time corrections and planar EKF replay.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_camera_replay_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_camera_replay_patches values
  (999555, 101, $atlas_text$87f11b3436ebfe0075ce7bddb2afa308$atlas_text$, $atlas_text$4e01f120f07cc5743f6d6f8477308f06$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Refă traiectoria după o corecție de heading întârziată</h3>
<p>Imaginează-ți că robotul primește acum un cadru capturat înaintea ultimelor două deplasări. Cadrul corectează heading-ul la captură cu +10°. Dacă modifici doar heading-ul curent, lași cele două deplasări calculate cu orientarea veche. Un EKF care reprocesează istoricul folosește orientarea corectată în ambele deplasări.</p>
<p>Exemplu ipotetic: la captură, poziția estimată este (1, 0) m și heading-ul este 0°. Urmează 0,20 m înainte, cu heading-ul de la începutul pasului, apoi o rotație de +20°. Următorul pas adaugă 0,30 m înainte. Fără cadru, cele două deplasări sunt proiectate în teren la 0° și 20°. După corecția de heading la captură, le reproiectezi la 10° și 30°.</p>
<table><thead><tr><th>Estimare</th><th>X (m)</th><th>Y (m)</th><th>Heading final</th></tr></thead><tbody>
<tr><td>Traiectorie calculată înainte de cadru</td><td>1,482</td><td>0,103</td><td>20°</td></tr>
<tr><td>Corecție la captură, apoi refacerea celor doi pași</td><td>1,457</td><td>0,185</td><td>30°</td></tr>
</tbody></table>
<p>De exemplu, noul Y este \(0{,}20\sin 10^\circ+0{,}30\sin 30^\circ\approx0{,}185\) m. Într-un EKF complet, reiei și propagarea covarianței, folosind Jacobianul calculat la fiecare stare refăcută. Dacă au existat măsurători între captură și prezent, aplică-le din nou în ordine temporală. Altfel, rescrii starea fără să reproduci toate informațiile folosite după captură.</p>
<p><strong>Exersează.</strong> Dacă robotul a stat pe loc între captură și recepție, ce efect are refacerea celor două deplasări asupra poziției? Ce se schimbă în formula pentru Y dacă encoderul indică mers înapoi la al doilea pas?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999694">Vezi ce trebuie păstrat în istoricul camerei</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=kalman-camera">Compară corecția la captură cu cea la recepție</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Refă traiectoria după o corecție de heading întârziată</h3>
<p>Imaginează-ți că robotul primește acum un cadru capturat înaintea ultimelor două deplasări. Cadrul corectează heading-ul la captură cu +10°. Dacă modifici doar heading-ul curent, lași cele două deplasări calculate cu orientarea veche. Un EKF care reprocesează istoricul folosește orientarea corectată în ambele deplasări.</p>
<p>Exemplu ipotetic: la captură, poziția estimată este (1, 0) m și heading-ul este 0°. Urmează 0,20 m înainte, cu heading-ul de la începutul pasului, apoi o rotație de +20°. Următorul pas adaugă 0,30 m înainte. Fără cadru, cele două deplasări sunt proiectate în teren la 0° și 20°. După corecția de heading la captură, le reproiectezi la 10° și 30°.</p>
<table><thead><tr><th>Estimare</th><th>X (m)</th><th>Y (m)</th><th>Heading final</th></tr></thead><tbody>
<tr><td>Traiectorie calculată înainte de cadru</td><td>1,482</td><td>0,103</td><td>20°</td></tr>
<tr><td>Corecție la captură, apoi refacerea celor doi pași</td><td>1,457</td><td>0,185</td><td>30°</td></tr>
</tbody></table>
<p>De exemplu, noul Y este \(0{,}20\sin 10^\circ+0{,}30\sin 30^\circ\approx0{,}185\) m. Într-un EKF complet, reiei și propagarea covarianței, folosind Jacobianul calculat la fiecare stare refăcută. Dacă au existat măsurători între captură și prezent, aplică-le din nou în ordine temporală. Altfel, rescrii starea fără să reproduci toate informațiile folosite după captură.</p>
<p><strong>Exersează.</strong> Dacă robotul a stat pe loc între captură și recepție, ce efect are refacerea celor două deplasări asupra poziției? Ce se schimbă în formula pentru Y dacă encoderul indică mers înapoi la al doilea pas?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-239">Vezi ce trebuie păstrat în istoricul camerei</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=kalman-camera&amp;team=1">Compară corecția la captură cu cea la recepție</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999694, 239, $atlas_text$092b0d1508a43129122c4b850fedcde6$atlas_text$, $atlas_text$2e9eb2a13aaa0fc770169ef8eb949f42$atlas_text$, 1, $atlas_text$<h3>Compară metodele pe același replay</h3>$atlas_text$, $atlas_text$<h3>Un cadru întârziat poate fi util o singură dată</h3>
<p>Estimatorul rulează la 50 Hz, iar camera produce în acest exemplu cadre la 10 Hz. Un rezultat poate rămâne disponibil pe mai multe iterații. Predicția rulează când trece timpul, iar corecția rulează o singură dată pentru fiecare observație nouă. Două cadre pot avea același unghi măsurat. Identifică observația după un marcaj de captură sau identificator de cadru fiabil, cu politica de resetare a sursei documentată.</p>
<table><thead><tr><th>Situație în log</th><th>Ce face estimatorul</th></tr></thead><tbody>
<tr><td>Cadru nou, captură încă în istoricul disponibil</td><td>Corectează starea și covarianța la captură, apoi reface evoluția până în prezent.</td></tr>
<tr><td>Același cadru este citit din nou</td><td>Păstrează numai pașii de predicție. Cadrul a contribuit deja la estimare.</td></tr>
<tr><td>Cadru nou, captură anterioară istoricului disponibil</td><td>Marchează observația drept prea veche pentru metoda bazată pe istoric.</td></tr>
<tr><td>Cadru mai vechi decât unul deja corectat, dar încă în istoric</td><td>Inserează în ordine și reprocesează evenimentele ulterioare dacă estimatorul acceptă această situație. Altfel, înregistrează respingerea după politica sa.</td></tr>
</tbody></table>
<p>De exemplu, robotul se rotește cu 45°/s, iar cadrul a fost capturat cu 80 ms în urmă. În această fereastră unghiul se schimbă cu 3,6°. Dacă măsurătoarea este tratată ca fiind din prezent, inovația amestecă eroarea estimatorului cu rotația dintre captură și recepție. În laborator, cele două filtre folosesc exact aceleași cadre și același model. Diferența este momentul la care aplică fiecare corecție.</p>
<p><strong>Exersează.</strong> După o reconectare, sursa pornește din nou numerotarea cadrelor. Ce indiciu îți trebuie ca să deosebești cadrele noii sesiuni de duplicatele celei vechi?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=kalman-camera">Compară erorile celor două filtre</a> · <a href="https://ftcprogrammingatlas.com/node/999555">Vezi refacerea traiectoriei într-un EKF</a></p>
<p><a href="https://docs.wpilib.org/en/latest/docs/software/advanced-controls/state-space/state-space-pose-estimators.html">WPILib · Fuziune de poziție și compensarea latenței</a></p>
<h3>Compară metodele pe același replay</h3>$atlas_text$, $atlas_text$<h3>Un cadru întârziat poate fi util o singură dată</h3>
<p>Estimatorul rulează la 50 Hz, iar camera produce în acest exemplu cadre la 10 Hz. Un rezultat poate rămâne disponibil pe mai multe iterații. Predicția rulează când trece timpul, iar corecția rulează o singură dată pentru fiecare observație nouă. Două cadre pot avea același unghi măsurat. Identifică observația după un marcaj de captură sau identificator de cadru fiabil, cu politica de resetare a sursei documentată.</p>
<table><thead><tr><th>Situație în log</th><th>Ce face estimatorul</th></tr></thead><tbody>
<tr><td>Cadru nou, captură încă în istoricul disponibil</td><td>Corectează starea și covarianța la captură, apoi reface evoluția până în prezent.</td></tr>
<tr><td>Același cadru este citit din nou</td><td>Păstrează numai pașii de predicție. Cadrul a contribuit deja la estimare.</td></tr>
<tr><td>Cadru nou, captură anterioară istoricului disponibil</td><td>Marchează observația drept prea veche pentru metoda bazată pe istoric.</td></tr>
<tr><td>Cadru mai vechi decât unul deja corectat, dar încă în istoric</td><td>Inserează în ordine și reprocesează evenimentele ulterioare dacă estimatorul acceptă această situație. Altfel, înregistrează respingerea după politica sa.</td></tr>
</tbody></table>
<p>De exemplu, robotul se rotește cu 45°/s, iar cadrul a fost capturat cu 80 ms în urmă. În această fereastră unghiul se schimbă cu 3,6°. Dacă măsurătoarea este tratată ca fiind din prezent, inovația amestecă eroarea estimatorului cu rotația dintre captură și recepție. În laborator, cele două filtre folosesc exact aceleași cadre și același model. Diferența este momentul la care aplică fiecare corecție.</p>
<p><strong>Exersează.</strong> După o reconectare, sursa pornește din nou numerotarea cadrelor. Ce indiciu îți trebuie ca să deosebești cadrele noii sesiuni de duplicatele celei vechi?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=kalman-camera&amp;team=1">Compară erorile celor două filtre</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-101">Vezi refacerea traiectoriei într-un EKF</a></p>
<p><a href="https://docs.wpilib.org/en/latest/docs/software/advanced-controls/state-space/state-space-pose-estimators.html">WPILib · Fuziune de poziție și compensarea latenței</a></p>
<h3>Compară metodele pe același replay</h3>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_camera_replay_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_camera_replay_patches where public_id=item.public_id order by ordinal loop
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

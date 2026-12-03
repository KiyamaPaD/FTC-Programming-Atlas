-- Vision audit: cluster reference point and frame age.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_vision_timing_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_vision_timing_patches values
  (999567, 113, $atlas_text$be3c97f93fa2ef27c6667adbdcbfb652$atlas_text$, $atlas_text$1382152707a14f2b5196acd01fe4abd7$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>De la sticker la punctul pe care vrei să-l urmărești</h2>
<p>Imaginează-ți două stickere lipite la stânga și la dreapta unei deschideri. Dacă aliniez robotul la stickerul care se vede, direcția se schimbă atunci când mâna acoperă un sticker și rămâne vizibil celălalt. Un cluster are o origine definită în geometria ansamblului. SDK-ul poate raporta acea origine din oricare membru detectat. Dacă mai mulți membri ai aceluiași cluster apar în același cadru, <code>AprilTagProcessor.getDetections()</code> returnează o singură detecție pentru acel cluster. Un membru al unui cluster definit apare prin cluster chiar și atunci când este singurul membru vizibil.</p>
<h3>Calculează cât deviezi dacă alegi stickerul</h3>
<p>Într-o vedere de sus idealizată, exprimăm punctele prin distanța laterală \(x\), pozitivă la dreapta, și distanța înainte \(y\), pozitivă în fața obiectivului. Camera este orizontală. Deschiderea este la \((0;2{,}00)\,\mathrm m\), iar un sticker se află la \((0{,}20;2{,}00)\,\mathrm m\). Aceste dimensiuni sunt doar pentru exemplu. Unghiul nostru pozitiv spre dreapta este:</p>
\[
\beta_{\mathrm{dreapta}}=\operatorname{atan2}(x,y).
\]
<p>Raportul dintre deplasarea laterală și cea înainte este \(0{,}20/2{,}00=0{,}10\). Unghiul până la sticker este aproximativ 5,71°, iar până la deschidere este 0°. Dacă stickerul vizibil este cel simetric din stânga, semnul devierii se inversează. Formula folosește deliberat convenția descrisă aici. În codul FTC, verifică semnul câmpului <code>ftcPose.bearing</code> printr-o deplasare mică și cunoscută la stânga și la dreapta înainte de a conecta feedback-ul.</p>
<p>Pentru un suport rotit, offsetul dintre un sticker și originea clusterului se definește în reperul suportului. Îl rotești în reperul camerei înainte să-l aduni la coordonata stickerului. Altfel, o deplasare locală orizontală continuă să fie aplicată pe aceeași axă a camerei chiar și după rotirea suportului. Când <code>ftcPose</code> este deja raportat pentru cluster, originea definită a fost luată în calcul. Aplicarea aceluiași offset încă o dată mută punctul urmărit.</p>
<h3>Identitate, geometrie și prospețime</h3>
<p>Pentru lista întoarsă de procesor în SDK 12.0, identificatorul unui single este <code>id</code>; verifică dacă <code>metadata</code> și <code>ftcPose</code> sunt disponibile înainte să interpretezi poziția. Pentru un cluster returnat de procesor, FIRST documentează existența metadatelor. Folosești numele din metadate pentru identitatea logică, iar procentul de membri vizibili te ajută să descrii condiția observației. Două clustere pot apărea în același cadru. Decizia de a folosi unul pentru control cere să verifici ținta dorită și geometria ei.</p>
<p>Notează timestamp-ul capturii pentru fiecare rezultat utilizat. O listă care conține același cluster în două citiri consecutive nu dovedește că l-ai văzut două cadre la rând. După o pauză sau o reconectare, confirmarea se bazează pe observații noi din sesiunea curentă. Pentru relocalizare, verifică dacă ansamblul este fix față de teren. O turelă poate folosi un punct relativ pe o țintă mobilă, în timp ce poziția aceleiași ținte în harta globală rămâne necunoscută.</p>
<p><strong>Exersează.</strong> Dacă stickerul rămâne la 20 cm lateral, dar distanța înainte scade la 1 m, cât devine unghiul până la sticker? Câte detecții de cluster aștepți într-un cadru cu trei membri ai aceluiași ansamblu și un membru dintr-un alt ansamblu?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999568">Măsoară cât de veche este observația ajunsă la regulator</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=vision-frame-age">Încearcă simulatorul de prospețime a cadrelor</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>De la sticker la punctul pe care vrei să-l urmărești</h2>
<p>Imaginează-ți două stickere lipite la stânga și la dreapta unei deschideri. Dacă aliniez robotul la stickerul care se vede, direcția se schimbă atunci când mâna acoperă un sticker și rămâne vizibil celălalt. Un cluster are o origine definită în geometria ansamblului. SDK-ul poate raporta acea origine din oricare membru detectat. Dacă mai mulți membri ai aceluiași cluster apar în același cadru, <code>AprilTagProcessor.getDetections()</code> returnează o singură detecție pentru acel cluster. Un membru al unui cluster definit apare prin cluster chiar și atunci când este singurul membru vizibil.</p>
<h3>Calculează cât deviezi dacă alegi stickerul</h3>
<p>Într-o vedere de sus idealizată, exprimăm punctele prin distanța laterală \(x\), pozitivă la dreapta, și distanța înainte \(y\), pozitivă în fața obiectivului. Camera este orizontală. Deschiderea este la \((0;2{,}00)\,\mathrm m\), iar un sticker se află la \((0{,}20;2{,}00)\,\mathrm m\). Aceste dimensiuni sunt doar pentru exemplu. Unghiul nostru pozitiv spre dreapta este:</p>
\[
\beta_{\mathrm{dreapta}}=\operatorname{atan2}(x,y).
\]
<p>Raportul dintre deplasarea laterală și cea înainte este \(0{,}20/2{,}00=0{,}10\). Unghiul până la sticker este aproximativ 5,71°, iar până la deschidere este 0°. Dacă stickerul vizibil este cel simetric din stânga, semnul devierii se inversează. Formula folosește deliberat convenția descrisă aici. În codul FTC, verifică semnul câmpului <code>ftcPose.bearing</code> printr-o deplasare mică și cunoscută la stânga și la dreapta înainte de a conecta feedback-ul.</p>
<p>Pentru un suport rotit, offsetul dintre un sticker și originea clusterului se definește în reperul suportului. Îl rotești în reperul camerei înainte să-l aduni la coordonata stickerului. Altfel, o deplasare locală orizontală continuă să fie aplicată pe aceeași axă a camerei chiar și după rotirea suportului. Când <code>ftcPose</code> este deja raportat pentru cluster, originea definită a fost luată în calcul. Aplicarea aceluiași offset încă o dată mută punctul urmărit.</p>
<h3>Identitate, geometrie și prospețime</h3>
<p>Pentru lista întoarsă de procesor în SDK 12.0, identificatorul unui single este <code>id</code>; verifică dacă <code>metadata</code> și <code>ftcPose</code> sunt disponibile înainte să interpretezi poziția. Pentru un cluster returnat de procesor, FIRST documentează existența metadatelor. Folosești numele din metadate pentru identitatea logică, iar procentul de membri vizibili te ajută să descrii condiția observației. Două clustere pot apărea în același cadru. Decizia de a folosi unul pentru control cere să verifici ținta dorită și geometria ei.</p>
<p>Notează timestamp-ul capturii pentru fiecare rezultat utilizat. O listă care conține același cluster în două citiri consecutive nu dovedește că l-ai văzut două cadre la rând. După o pauză sau o reconectare, confirmarea se bazează pe observații noi din sesiunea curentă. Pentru relocalizare, verifică dacă ansamblul este fix față de teren. O turelă poate folosi un punct relativ pe o țintă mobilă, în timp ce poziția aceleiași ținte în harta globală rămâne necunoscută.</p>
<p><strong>Exersează.</strong> Dacă stickerul rămâne la 20 cm lateral, dar distanța înainte scade la 1 m, cât devine unghiul până la sticker? Câte detecții de cluster aștepți într-un cadru cu trei membri ai aceluiași ansamblu și un membru dintr-un alt ansamblu?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-114">Măsoară cât de veche este observația ajunsă la regulator</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=vision-frame-age&amp;team=1">Încearcă simulatorul de prospețime a cadrelor</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999568, 114, $atlas_text$d26eec312f9444a878ad9abc184a6230$atlas_text$, $atlas_text$9fb11a7719a987468567c360ec95ee0e$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>Același FPS la ieșire, observații de vârste diferite</h2>
<p>Imaginează-ți că webcam-ul trimite o imagine la fiecare 33,3 ms, iar un worker din aplicația ta consumă 100 ms pentru o analiză. Când o analiză se termină, între timp au sosit deja alte imagini. Dacă workerul ia mereu cea mai veche imagine în așteptare, primești rezultate într-un ritm constant, dar fiecare rezultat descrie o situație tot mai veche. Acesta este un model de coadă propus pentru un worker propriu, cu timpi ideali. Strategia internă a VisionPortal trebuie verificată separat.</p>
<p>Notăm cu \(t_c\) timpul capturii, cu \(t_s\) timpul la care începe analiza și cu \(t_u\) timpul la care regulatorul folosește rezultatul. Pe același ceas monoton, vârsta este \(t_u-t_c\). În laborator, regulatorul vede rezultatul imediat la final, așa că vârsta este așteptare plus procesare:</p>
\[
t_u-t_c=(t_s-t_c)+(t_u-t_s).
\]
<p>Cu 30 FPS la cameră și 100 ms de analiză, workerul termină 10 cadre pe secundă. Într-o coadă FIFO, la finalul celor două secunde, ultimul rezultat calculat poate proveni din captura de la aproximativ 0,633 s. Vârsta este 1,367 s. Dacă alegi la începutul fiecărei analize cea mai nouă captură disponibilă și elimini cadrele mai vechi din așteptare, termini tot 10 analize pe secundă. În exemplul cu perioadele exact aliniate, vârsta rămâne 100 ms. Pentru perioade nealiniate, mai apare o așteptare între zero și o perioadă de captură, în modelul cu sosiri regulate.</p>
<h3>Câtă mișcare încape într-o întârziere?</h3>
<p>La viteză constantă \(v=1{,}50\,\mathrm{m/s}\), o observație de vârstă \(a=0{,}10\,\mathrm s\) descrie robotul cu 15 cm în urmă pe direcția de deplasare. Pentru o aplicație care admite o diferență de cel mult \(e=0{,}06\,\mathrm m\) numai din decalajul temporal, bugetul idealizat este:</p>
\[
a_{\max}=e/v=0{,}04\,\mathrm s=40\,\mathrm{ms}.
\]
<p>Aici chiar și rezultatul cel mai proaspăt din exemplu depășește bugetul. Poți măsura dacă o configurație mai rapidă face diferența sau poți aplica observația la timpul capturii și propaga starea la timpul curent, dacă ai un model și istoric suficient de bune. Pentru o turelă care rotește, bugetul se exprimă similar cu viteza unghiulară și abaterea unghiulară tolerată, în unități compatibile.</p>
<h3>Ce măsori când schimbi o singură setare de cameră</h3>
<ol>
<li>Cu aceeași scenă, măsoară separat <code>VisionPortal.getFps()</code>, ritmul de observații noi folosite, vârsta la consum și p95 al buclei. FIRST documentează <code>getFps()</code> drept ritmul cadrelor procesate de portal. Riscul de a folosi o observație veche se vede în vârstă.</li>
<li>Cu o detecție proaspătă, loghează captura, momentul consumului și ID-ul sesiunii. Calculează vârsta când timestamp-urile sunt comparabile. În SDK, timestamp-ul din detecție nu este disponibil dacă lista este goală. Dacă ai nevoie și de statistici pentru cadre fără tag, folosește o sursă de timestamp la nivel de cadru, de exemplu argumentul de captură dintr-un <code>VisionProcessor</code>, și identifică procesorul măsurat.</li>
<li>Repetă la distanță, cu mișcare și lumină diferită. Pentru fiecare setare observă și cadrele fără detecție, reacționările greșite și timpul de reactivare. După oprirea și reluarea fluxului, cere o observație nouă înainte să reactivezi corecțiile.</li>
</ol>
<p><strong>Exersează.</strong> Dacă procesarea durează 25 ms la 30 FPS și nu există altă sursă de întârziere, ar trebui să se formeze o coadă? La 120°/s, ce decalaj unghiular produce o observație de 80 ms?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=vision-frame-age">Compară cele două politici de coadă</a> · <a href="https://ftcprogrammingatlas.com/node/999567">Vezi ce poziție raportează o detecție de cluster</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h2>Același FPS la ieșire, observații de vârste diferite</h2>
<p>Imaginează-ți că webcam-ul trimite o imagine la fiecare 33,3 ms, iar un worker din aplicația ta consumă 100 ms pentru o analiză. Când o analiză se termină, între timp au sosit deja alte imagini. Dacă workerul ia mereu cea mai veche imagine în așteptare, primești rezultate într-un ritm constant, dar fiecare rezultat descrie o situație tot mai veche. Acesta este un model de coadă propus pentru un worker propriu, cu timpi ideali. Strategia internă a VisionPortal trebuie verificată separat.</p>
<p>Notăm cu \(t_c\) timpul capturii, cu \(t_s\) timpul la care începe analiza și cu \(t_u\) timpul la care regulatorul folosește rezultatul. Pe același ceas monoton, vârsta este \(t_u-t_c\). În laborator, regulatorul vede rezultatul imediat la final, așa că vârsta este așteptare plus procesare:</p>
\[
t_u-t_c=(t_s-t_c)+(t_u-t_s).
\]
<p>Cu 30 FPS la cameră și 100 ms de analiză, workerul termină 10 cadre pe secundă. Într-o coadă FIFO, la finalul celor două secunde, ultimul rezultat calculat poate proveni din captura de la aproximativ 0,633 s. Vârsta este 1,367 s. Dacă alegi la începutul fiecărei analize cea mai nouă captură disponibilă și elimini cadrele mai vechi din așteptare, termini tot 10 analize pe secundă. În exemplul cu perioadele exact aliniate, vârsta rămâne 100 ms. Pentru perioade nealiniate, mai apare o așteptare între zero și o perioadă de captură, în modelul cu sosiri regulate.</p>
<h3>Câtă mișcare încape într-o întârziere?</h3>
<p>La viteză constantă \(v=1{,}50\,\mathrm{m/s}\), o observație de vârstă \(a=0{,}10\,\mathrm s\) descrie robotul cu 15 cm în urmă pe direcția de deplasare. Pentru o aplicație care admite o diferență de cel mult \(e=0{,}06\,\mathrm m\) numai din decalajul temporal, bugetul idealizat este:</p>
\[
a_{\max}=e/v=0{,}04\,\mathrm s=40\,\mathrm{ms}.
\]
<p>Aici chiar și rezultatul cel mai proaspăt din exemplu depășește bugetul. Poți măsura dacă o configurație mai rapidă face diferența sau poți aplica observația la timpul capturii și propaga starea la timpul curent, dacă ai un model și istoric suficient de bune. Pentru o turelă care rotește, bugetul se exprimă similar cu viteza unghiulară și abaterea unghiulară tolerată, în unități compatibile.</p>
<h3>Ce măsori când schimbi o singură setare de cameră</h3>
<ol>
<li>Cu aceeași scenă, măsoară separat <code>VisionPortal.getFps()</code>, ritmul de observații noi folosite, vârsta la consum și p95 al buclei. FIRST documentează <code>getFps()</code> drept ritmul cadrelor procesate de portal. Riscul de a folosi o observație veche se vede în vârstă.</li>
<li>Cu o detecție proaspătă, loghează captura, momentul consumului și ID-ul sesiunii. Calculează vârsta când timestamp-urile sunt comparabile. În SDK, timestamp-ul din detecție nu este disponibil dacă lista este goală. Dacă ai nevoie și de statistici pentru cadre fără tag, folosește o sursă de timestamp la nivel de cadru, de exemplu argumentul de captură dintr-un <code>VisionProcessor</code>, și identifică procesorul măsurat.</li>
<li>Repetă la distanță, cu mișcare și lumină diferită. Pentru fiecare setare observă și cadrele fără detecție, reacționările greșite și timpul de reactivare. După oprirea și reluarea fluxului, cere o observație nouă înainte să reactivezi corecțiile.</li>
</ol>
<p><strong>Exersează.</strong> Dacă procesarea durează 25 ms la 30 FPS și nu există altă sursă de întârziere, ar trebui să se formeze o coadă? La 120°/s, ce decalaj unghiular produce o observație de 80 ms?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=vision-frame-age&amp;team=1">Compară cele două politici de coadă</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-113">Vezi ce poziție raportează o detecție de cluster</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999568, 114, $atlas_text$d26eec312f9444a878ad9abc184a6230$atlas_text$, $atlas_text$9fb11a7719a987468567c360ec95ee0e$atlas_text$, 2, $atlas_text$<td>Camera FPS</td><td>Cadre procesate/produse pe secundă.</td><td>Nu îl confunda cu numărul apelurilor getLatestResult.</td>$atlas_text$, $atlas_text$<td>VisionPortal FPS</td><td>Cadre procesate pe secundă, raportate de getFps().</td><td>Compară-l cu ritmul observațiilor proaspete folosite de regulator.</td>$atlas_text$, $atlas_text$<td>VisionPortal FPS</td><td>Cadre procesate pe secundă, raportate de getFps().</td><td>Compară-l cu ritmul observațiilor proaspete folosite de regulator.</td>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_vision_timing_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_vision_timing_patches where public_id=item.public_id order by ordinal loop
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

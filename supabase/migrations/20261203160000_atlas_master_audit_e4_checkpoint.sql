-- Autonomy audit: planned markers and checkpoint confirmation.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_checkpoint_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_checkpoint_patches values
  (999624, 169, $atlas_text$c5def92003b7dcee42c027e2a057192d$atlas_text$, $atlas_text$c5def92003b7dcee42c027e2a057192d$atlas_text$, 1, $atlas_text$<p><a href="https://rr.brott.dev/docs/v1-0/migration/">$atlas_text$, $atlas_text$<h3>Un marker programat spune când să ceri o acțiune</h3>
<p>Într-o autonomie, poți porni un mecanism din timp cât să fie gata la următoarea oprire. Dar dacă mecanismul intră într-o zonă unde poate lovi un obstacol, ai nevoie și de o verificare a situației fizice. Cronometrul și profilul planificat îți spun când era prevăzută trecerea. Localizarea sau un senzor îți oferă dovada disponibilă despre trecerea efectivă.</p>
<p>Să luăm ruta spre checkpointul de la 24 in. Profilul didactic cere 12 in/s, dar robotul începe să se miște după 0,40 s și realizează 9 in/s. În plan, poziția de 18 in este atinsă la \(18/12=1{,}50\,\mathrm s\). În acel moment, robotul real din exemplu a mers \(9(1{,}50-0{,}40)=9{,}90\,\mathrm{in}\). Mecanismul poate primi o cerere la 1,50 s, iar regula de execuție o poate ține în așteptare până la confirmarea distanței. În acest model, confirmarea poziției de 18 in vine la \(0{,}40+18/9=2{,}40\,\mathrm s\). Diferența dintre programare și confirmare este de 0,90 s.</p>
<h3>Ce calculează Road Runner 1.0.1?</h3>
<p>În <code>TrajectoryActionBuilder</code>, <code>afterDisp(ds, action)</code> ancorează decalajul nenegativ <em>ds</em> la deplasarea capătului ultimului segment adăugat. Când construiește acțiunea, biblioteca caută în profilul planificat timpul corespunzător deplasării segmentului plus <em>ds</em>, apoi execută acțiunea în paralel după acea așteptare. Cere o traiectorie în curs de construire. Dacă decalajul iese din traiectoria curentă, documentația metodei spune că începutul acțiunii este limitat la intervalul traiectoriei. Verifică markerul mai ales lângă o pauză sau un <code>stopAndAdd</code>, unde builderul închide o traiectorie.</p>
<p><code>afterTime(dt, action)</code> folosește un decalaj de timp. Într-o traiectorie în curs, adaugă acel decalaj la timpul planificat de la capătul segmentului de referință. În exemplul de mai sus, după schimbarea vitezei planificate la 8 in/s, markerul de deplasare programat la 18 in se mută la 2,25 s față de startul acelei traiectorii. Un marker temporal rămas la 1,50 s de la același start corespunde acum la 12 in în plan. În ambele cazuri, păstrează separată verificarea poziției măsurate.</p>
<h3>De ce 50% din parametrul Bézier poate fi înainte de jumătate?</h3>
<p>Alege o Bézier pătratică pe aceeași axă cu punctele de control 0, 6 și 24 in. Din formula Bézier, coordonata este \(x(u)=12u+12u^2\), pentru parametrul geometric \(u\) între 0 și 1. La \(u=0{,}50\) obții 9 in. Pentru jumătate din distanță, adică 12 in, rezolvi \(u^2+u=1\) și obții \(u=(\sqrt5-1)/2\approx0{,}618\). Pe o curbă cu parametru neuniform, verifică ce înseamnă pragul pe care îl citești. Documentația Pedro folosește progresul parametric al punctului cel mai apropiat în condiția de final. Pentru un reper fizic, compară separat poziția sau distanța de arc. La un traseu care revine aproape de el însuși, un prag pe progres are nevoie și de contextul segmentului activ.</p>
<p><strong>Exersează.</strong> Dacă robotul măsurat rămâne la 7 in/s și întârzierea rămâne 0,40 s, când atinge 18 in? Pentru polinomul de mai sus, unde se află la \(u=0{,}75\)?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=autonomy-checkpoint">Variază profilul și întârzierea în simulator</a> · <a href="https://ftcprogrammingatlas.com/node/999591">Aplică verificarea în autonomia cu checkpoint</a> · <a href="https://github.com/acmerobotics/road-runner/blob/v1.0.1/road-runner/actions/src/main/kotlin/com/acmerobotics/roadrunner/Actions.kt">Implementarea markerilor în Road Runner v1.0.1</a></p>
<p><a href="https://rr.brott.dev/docs/v1-0/migration/">$atlas_text$, $atlas_text$<h3>Un marker programat spune când să ceri o acțiune</h3>
<p>Într-o autonomie, poți porni un mecanism din timp cât să fie gata la următoarea oprire. Dar dacă mecanismul intră într-o zonă unde poate lovi un obstacol, ai nevoie și de o verificare a situației fizice. Cronometrul și profilul planificat îți spun când era prevăzută trecerea. Localizarea sau un senzor îți oferă dovada disponibilă despre trecerea efectivă.</p>
<p>Să luăm ruta spre checkpointul de la 24 in. Profilul didactic cere 12 in/s, dar robotul începe să se miște după 0,40 s și realizează 9 in/s. În plan, poziția de 18 in este atinsă la \(18/12=1{,}50\,\mathrm s\). În acel moment, robotul real din exemplu a mers \(9(1{,}50-0{,}40)=9{,}90\,\mathrm{in}\). Mecanismul poate primi o cerere la 1,50 s, iar regula de execuție o poate ține în așteptare până la confirmarea distanței. În acest model, confirmarea poziției de 18 in vine la \(0{,}40+18/9=2{,}40\,\mathrm s\). Diferența dintre programare și confirmare este de 0,90 s.</p>
<h3>Ce calculează Road Runner 1.0.1?</h3>
<p>În <code>TrajectoryActionBuilder</code>, <code>afterDisp(ds, action)</code> ancorează decalajul nenegativ <em>ds</em> la deplasarea capătului ultimului segment adăugat. Când construiește acțiunea, biblioteca caută în profilul planificat timpul corespunzător deplasării segmentului plus <em>ds</em>, apoi execută acțiunea în paralel după acea așteptare. Cere o traiectorie în curs de construire. Dacă decalajul iese din traiectoria curentă, documentația metodei spune că începutul acțiunii este limitat la intervalul traiectoriei. Verifică markerul mai ales lângă o pauză sau un <code>stopAndAdd</code>, unde builderul închide o traiectorie.</p>
<p><code>afterTime(dt, action)</code> folosește un decalaj de timp. Într-o traiectorie în curs, adaugă acel decalaj la timpul planificat de la capătul segmentului de referință. În exemplul de mai sus, după schimbarea vitezei planificate la 8 in/s, markerul de deplasare programat la 18 in se mută la 2,25 s față de startul acelei traiectorii. Un marker temporal rămas la 1,50 s de la același start corespunde acum la 12 in în plan. În ambele cazuri, păstrează separată verificarea poziției măsurate.</p>
<h3>De ce 50% din parametrul Bézier poate fi înainte de jumătate?</h3>
<p>Alege o Bézier pătratică pe aceeași axă cu punctele de control 0, 6 și 24 in. Din formula Bézier, coordonata este \(x(u)=12u+12u^2\), pentru parametrul geometric \(u\) între 0 și 1. La \(u=0{,}50\) obții 9 in. Pentru jumătate din distanță, adică 12 in, rezolvi \(u^2+u=1\) și obții \(u=(\sqrt5-1)/2\approx0{,}618\). Pe o curbă cu parametru neuniform, verifică ce înseamnă pragul pe care îl citești. Documentația Pedro folosește progresul parametric al punctului cel mai apropiat în condiția de final. Pentru un reper fizic, compară separat poziția sau distanța de arc. La un traseu care revine aproape de el însuși, un prag pe progres are nevoie și de contextul segmentului activ.</p>
<p><strong>Exersează.</strong> Dacă robotul măsurat rămâne la 7 in/s și întârzierea rămâne 0,40 s, când atinge 18 in? Pentru polinomul de mai sus, unde se află la \(u=0{,}75\)?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=autonomy-checkpoint&amp;team=1">Variază profilul și întârzierea în simulator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-131">Aplică verificarea în autonomia cu checkpoint</a> · <a href="https://github.com/acmerobotics/road-runner/blob/v1.0.1/road-runner/actions/src/main/kotlin/com/acmerobotics/roadrunner/Actions.kt">Implementarea markerilor în Road Runner v1.0.1</a></p>
<p><a href="https://rr.brott.dev/docs/v1-0/migration/">$atlas_text$),
  (999591, 131, $atlas_text$03a9ce9364c3a432be4e9733fc62187c$atlas_text$, $atlas_text$c0e693ab66c2197e5bbb78556fb76312$atlas_text$, 1, $atlas_text$<p>Documentație:$atlas_text$, $atlas_text$<h3>6. Repetă offline decizia de la checkpoint</h3>
<p>În preview vezi o rută ideală. Pentru proba de decizie, pornește din A, urmărește primele 24 in și tratează sosirea în B ca un rezultat care trebuie verificat. Când followerul termină, salvează motivul ieșirii, pose-ul estimat și timpul. Dacă proba confirmă poziția și heading-ul în marjă, începe pauza de 0,35 s. La finalul pauzei verifică din nou. Abia apoi trimiți comanda pentru deplasarea laterală spre C.</p>
<table><thead><tr><th>Probă</th><th>Ce observi</th><th>Decizie a rutinei</th></tr></thead><tbody>
<tr><td>Sosire în termen</td><td>Poziția și heading-ul sunt în marjă înainte și după pauză.</td><td>Pornește B → C o singură dată.</td></tr>
<tr><td>Follower terminat prea departe de B</td><td>Starea internă este terminată, iar abaterea măsurată e prea mare.</td><td>Oprește ruta la B și loghează abaterea.</td></tr>
<tr><td>Deadline depășit</td><td>Segmentul nu a terminat valid în timpul permis.</td><td>Încheie încercarea și nu porni B → C.</td></tr>
<tr><td>Alunecare în pauză</td><td>Prima verificare a trecut, iar a doua nu mai trece.</td><td>Oprește ruta înaintea deplasării laterale.</td></tr>
</tbody></table>
<p>Folosim un model de calcul pe o singură axă ca să verificăm limita externă. Primul segment are 24 in. Robotul idealizat pornește efectiv după 0,40 s și apoi avansează cu 9 in/s până se oprește în B. Sosirea este la \(0{,}40+24/9\approx3{,}07\,\mathrm s\). Cu deadline de 4 s, modelul îi dă timp să ajungă, iar după pauză comanda pentru parcare poate pleca la aproximativ 3,42 s. Cu deadline de 2,80 s, la expirare sunt parcurși \(9(2{,}80-0{,}40)=21{,}60\,\mathrm{in}\). Ruta se oprește fără să pornească al doilea segment.</p>
<p>În laborator, măsurarea după oprirea exactă la B reprezintă confirmarea simplificată. Pe robot, exemplul verifică pose-ul și heading-ul, iar scenariul de test compară estimarea cu marcajul fizic. Notează separat timpul de start al segmentului, timpul programat al markerului, trecerea estimată prin prag și momentul în care comanda spre C este emisă. La reluarea autonomiei inițializează din nou stările și cererile de marker pentru rularea curentă, ca o cerere rămasă în memorie să nu pornească un mecanism în proba următoare.</p>
<p><strong>Exersează.</strong> Cu aceeași întârziere și o viteză de 8 in/s, ce deadline minim cere modelul pentru a ajunge în B? Dacă timpul ajunge, dar robotul se deplasează 3 in lateral în pauză, ce ramură ar trebui să vezi în log?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=autonomy-checkpoint">Repetă online sosirea și expirarea</a> · <a href="https://ftcprogrammingatlas.com/node/999624">Vezi diferența dintre timpul, deplasarea și confirmarea markerului</a></p>
<p>Documentație:$atlas_text$, $atlas_text$<h3>6. Repetă offline decizia de la checkpoint</h3>
<p>În preview vezi o rută ideală. Pentru proba de decizie, pornește din A, urmărește primele 24 in și tratează sosirea în B ca un rezultat care trebuie verificat. Când followerul termină, salvează motivul ieșirii, pose-ul estimat și timpul. Dacă proba confirmă poziția și heading-ul în marjă, începe pauza de 0,35 s. La finalul pauzei verifică din nou. Abia apoi trimiți comanda pentru deplasarea laterală spre C.</p>
<table><thead><tr><th>Probă</th><th>Ce observi</th><th>Decizie a rutinei</th></tr></thead><tbody>
<tr><td>Sosire în termen</td><td>Poziția și heading-ul sunt în marjă înainte și după pauză.</td><td>Pornește B → C o singură dată.</td></tr>
<tr><td>Follower terminat prea departe de B</td><td>Starea internă este terminată, iar abaterea măsurată e prea mare.</td><td>Oprește ruta la B și loghează abaterea.</td></tr>
<tr><td>Deadline depășit</td><td>Segmentul nu a terminat valid în timpul permis.</td><td>Încheie încercarea și nu porni B → C.</td></tr>
<tr><td>Alunecare în pauză</td><td>Prima verificare a trecut, iar a doua nu mai trece.</td><td>Oprește ruta înaintea deplasării laterale.</td></tr>
</tbody></table>
<p>Folosim un model de calcul pe o singură axă ca să verificăm limita externă. Primul segment are 24 in. Robotul idealizat pornește efectiv după 0,40 s și apoi avansează cu 9 in/s până se oprește în B. Sosirea este la \(0{,}40+24/9\approx3{,}07\,\mathrm s\). Cu deadline de 4 s, modelul îi dă timp să ajungă, iar după pauză comanda pentru parcare poate pleca la aproximativ 3,42 s. Cu deadline de 2,80 s, la expirare sunt parcurși \(9(2{,}80-0{,}40)=21{,}60\,\mathrm{in}\). Ruta se oprește fără să pornească al doilea segment.</p>
<p>În laborator, măsurarea după oprirea exactă la B reprezintă confirmarea simplificată. Pe robot, exemplul verifică pose-ul și heading-ul, iar scenariul de test compară estimarea cu marcajul fizic. Notează separat timpul de start al segmentului, timpul programat al markerului, trecerea estimată prin prag și momentul în care comanda spre C este emisă. La reluarea autonomiei inițializează din nou stările și cererile de marker pentru rularea curentă, ca o cerere rămasă în memorie să nu pornească un mecanism în proba următoare.</p>
<p><strong>Exersează.</strong> Cu aceeași întârziere și o viteză de 8 in/s, ce deadline minim cere modelul pentru a ajunge în B? Dacă timpul ajunge, dar robotul se deplasează 3 in lateral în pauză, ce ramură ar trebui să vezi în log?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=autonomy-checkpoint&amp;team=1">Repetă online sosirea și expirarea</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-169">Vezi diferența dintre timpul, deplasarea și confirmarea markerului</a></p>
<p>Documentație:$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_checkpoint_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_checkpoint_patches where public_id=item.public_id order by ordinal loop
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

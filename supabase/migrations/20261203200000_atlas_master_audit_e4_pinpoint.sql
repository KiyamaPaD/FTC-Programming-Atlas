-- Autonomy audit: Pinpoint pod offsets and follower localization diagnostics.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_pinpoint_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_pinpoint_patches values
  (999496, 41, $atlas_text$42168de7eee9e324dc93e6af17aebcd5$atlas_text$, $atlas_text$f4af72bd6fd61d3092bd2e0395ee92f6$atlas_text$, 1, $atlas_text$<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$, $atlas_text$<h3>De ce numără encoderul dacă rotești robotul pe loc?</h3>
<p>Imaginează-ți o roată de odometrie montată în stânga robotului, orientată înainte. Dacă învârți robotul spre stânga în jurul centrului, roata ajunge să se miște înapoi pe tangenta cercului ei. Encoderul vede mișcare, chiar dacă punctul pe care vrem să-l urmărim, centrul, nu s-a deplasat. Un pod montat exact pe axa longitudinală nu ar avea această componentă la o rotație ideală în jurul centrului.</p>
<p>Folosim axele robotului: +X înainte, +Y stânga și unghiul \(\theta\) pozitiv în sens antiorar. Notăm cu \(b\) poziția laterală a podului X și cu \(a\) poziția longitudinală a podului Y față de punctul urmărit. Pentru a vedea semnele, rotește în minte o săgeată orientată spre stânga și alta orientată înainte. Când unghiul crește, vârful primei pleacă înapoi, iar vârful celei de-a doua pleacă spre stânga. Prin urmare, dacă \(df\) și \(dl\) sunt deplasările instantanee ale punctului urmărit pe axele robotului, distanțele locale pe care le măsoară cele două poduri sunt:</p>
\[
ds_X=df-b\,d\theta,\qquad ds_Y=dl+a\,d\theta.
\]
<p>Termenii cu unghiul vin din lungimea arcului. La raza \(|b|\), o variație de un radian produce un arc de lungime \(|b|\). Unghiul intră în ecuație în radiani. Rezolvând în raport cu punctul urmărit, obții \(df=ds_X+b\,d\theta\) și \(dl=ds_Y-a\,d\theta\). Acesta este un model plan ideal pentru poduri orientate corect și fără alunecare. Ghidul goBILDA pentru primul model confirmă convenția geometrică a offseturilor, iar documentația Pedro folosește podul X pentru înainte și Y pentru deplasarea laterală.</p>
<h3>Un tur complet poate ascunde un offset greșit</h3>
<p>Podul X se află la \(b=80\,\mathrm{mm}\) în stânga centrului. Pentru o rotație antiorară de 90°, encoderul măsoară pe direcția lui \(-80\pi/2\approx-125{,}66\,\mathrm{mm}\). Cu offsetul corect, termenul de compensare este +125,66 mm. Dacă ai configurat 100 mm, rămân \((100-80)\pi/2\approx31{,}42\,\mathrm{mm}\) de mișcare falsă acumulată pe axa înainte a robotului. Acea axă se rotește continuu în teren, așa că eroarea finală în teren are alte coordonate.</p>
<p>Notăm eroarea de offset cu \(\varepsilon=20\,\mathrm{mm}\). În model, mica deplasare falsă înainte este \(\varepsilon\,d\theta\). Proiecțiile ei în teren sunt înmulțite cu \(\cos\theta\) și \(\sin\theta\). Dacă heading-ul inițial este zero și unghiul parcurs este \(\varphi\), adunarea acestor proiecții pe tot arcul dă:</p>
\[
e_X=\int_0^\varphi\varepsilon\cos\theta\,d\theta=\varepsilon\sin\varphi,\qquad
e_Y=\int_0^\varphi\varepsilon\sin\theta\,d\theta=\varepsilon(1-\cos\varphi).
\]
<p>La un sfert de tură rezultă \((20,20)\,\mathrm{mm}\), deci aproximativ 28,28 mm eroare în teren. La o jumătate de tură obții 40 mm eroare. La o tură completă, cele două integrale dau zero prin compensarea proiecțiilor. Pe robot, compară traseul estimat la mai multe unghiuri, în ambele sensuri, și măsoară dacă punctul urmărit chiar a rămas fix. Un punct final bun poate ascunde abaterea din timpul manevrei. Formulele ilustrează geometria și nu presupun o anumită implementare numerică în firmware.</p>
<p><strong>Exersează.</strong> Ce semn are citirea podului X la o rotație antiorară dacă podul este pe dreapta? La o eroare de offset de −10 mm, ce eroare de teren vezi după 180° în model?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pinpoint-offset-scale">Variază offsetul în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999497">Vezi cum o eroare de măsurare afectează follower-ul</a> · <a href="https://pedropathing.com/docs/pathing/tuning/localization/pinpoint">Documentația Pedro pentru Pinpoint</a> · <a href="https://www.gobilda.com/content/user_manuals/3110-0002-0001%20User%20Guide.pdf">Ghidul goBILDA 0001 pentru geometria offseturilor</a></p>
<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$, $atlas_text$<h3>De ce numără encoderul dacă rotești robotul pe loc?</h3>
<p>Imaginează-ți o roată de odometrie montată în stânga robotului, orientată înainte. Dacă învârți robotul spre stânga în jurul centrului, roata ajunge să se miște înapoi pe tangenta cercului ei. Encoderul vede mișcare, chiar dacă punctul pe care vrem să-l urmărim, centrul, nu s-a deplasat. Un pod montat exact pe axa longitudinală nu ar avea această componentă la o rotație ideală în jurul centrului.</p>
<p>Folosim axele robotului: +X înainte, +Y stânga și unghiul \(\theta\) pozitiv în sens antiorar. Notăm cu \(b\) poziția laterală a podului X și cu \(a\) poziția longitudinală a podului Y față de punctul urmărit. Pentru a vedea semnele, rotește în minte o săgeată orientată spre stânga și alta orientată înainte. Când unghiul crește, vârful primei pleacă înapoi, iar vârful celei de-a doua pleacă spre stânga. Prin urmare, dacă \(df\) și \(dl\) sunt deplasările instantanee ale punctului urmărit pe axele robotului, distanțele locale pe care le măsoară cele două poduri sunt:</p>
\[
ds_X=df-b\,d\theta,\qquad ds_Y=dl+a\,d\theta.
\]
<p>Termenii cu unghiul vin din lungimea arcului. La raza \(|b|\), o variație de un radian produce un arc de lungime \(|b|\). Unghiul intră în ecuație în radiani. Rezolvând în raport cu punctul urmărit, obții \(df=ds_X+b\,d\theta\) și \(dl=ds_Y-a\,d\theta\). Acesta este un model plan ideal pentru poduri orientate corect și fără alunecare. Ghidul goBILDA pentru primul model confirmă convenția geometrică a offseturilor, iar documentația Pedro folosește podul X pentru înainte și Y pentru deplasarea laterală.</p>
<h3>Un tur complet poate ascunde un offset greșit</h3>
<p>Podul X se află la \(b=80\,\mathrm{mm}\) în stânga centrului. Pentru o rotație antiorară de 90°, encoderul măsoară pe direcția lui \(-80\pi/2\approx-125{,}66\,\mathrm{mm}\). Cu offsetul corect, termenul de compensare este +125,66 mm. Dacă ai configurat 100 mm, rămân \((100-80)\pi/2\approx31{,}42\,\mathrm{mm}\) de mișcare falsă acumulată pe axa înainte a robotului. Acea axă se rotește continuu în teren, așa că eroarea finală în teren are alte coordonate.</p>
<p>Notăm eroarea de offset cu \(\varepsilon=20\,\mathrm{mm}\). În model, mica deplasare falsă înainte este \(\varepsilon\,d\theta\). Proiecțiile ei în teren sunt înmulțite cu \(\cos\theta\) și \(\sin\theta\). Dacă heading-ul inițial este zero și unghiul parcurs este \(\varphi\), adunarea acestor proiecții pe tot arcul dă:</p>
\[
e_X=\int_0^\varphi\varepsilon\cos\theta\,d\theta=\varepsilon\sin\varphi,\qquad
e_Y=\int_0^\varphi\varepsilon\sin\theta\,d\theta=\varepsilon(1-\cos\varphi).
\]
<p>La un sfert de tură rezultă \((20,20)\,\mathrm{mm}\), deci aproximativ 28,28 mm eroare în teren. La o jumătate de tură obții 40 mm eroare. La o tură completă, cele două integrale dau zero prin compensarea proiecțiilor. Pe robot, compară traseul estimat la mai multe unghiuri, în ambele sensuri, și măsoară dacă punctul urmărit chiar a rămas fix. Un punct final bun poate ascunde abaterea din timpul manevrei. Formulele ilustrează geometria și nu presupun o anumită implementare numerică în firmware.</p>
<p><strong>Exersează.</strong> Ce semn are citirea podului X la o rotație antiorară dacă podul este pe dreapta? La o eroare de offset de −10 mm, ce eroare de teren vezi după 180° în model?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pinpoint-offset-scale&amp;team=1">Variază offsetul în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-42">Vezi cum o eroare de măsurare afectează follower-ul</a> · <a href="https://pedropathing.com/docs/pathing/tuning/localization/pinpoint">Documentația Pedro pentru Pinpoint</a> · <a href="https://www.gobilda.com/content/user_manuals/3110-0002-0001%20User%20Guide.pdf">Ghidul goBILDA 0001 pentru geometria offseturilor</a></p>
<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$),
  (999497, 42, $atlas_text$bf6a835ec69e7a868bc1338c1870bf33$atlas_text$, $atlas_text$9318528d25fbeb3266933556cb9c8167$atlas_text$, 1, $atlas_text$<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$, $atlas_text$<h3>Când logul spune „am ajuns”, iar ruleta spune altceva</h3>
<p>Așază pe teren două marcaje la 60 in distanță. Într-un test simplu, robotul pleacă din primul și încearcă să ajungă în al doilea. Dacă localizer-ul exagerează fiecare deplasare cu 20%, la numai 50 in fizici raportează deja 60 in. Un regulator care face eroarea estimată zero ajunge la punctul indicat de senzor. De aici poate rezulta o eroare fizică repetabilă de 10 in chiar și cu eroare zero în log.</p>
<p>Scriem \(x\) pentru distanța fizică pe linie, \(\hat x\) pentru cea estimată și \(k\) pentru raportul estimat/fizic dintr-o probă de împingere. În modelul ideal cu origine corectă și scară constantă, \(\hat x=kx\). Pentru o țintă \(r\), la un endpoint ideal care se oprește exact când \(\hat x=r\), distanța reală și eroarea fizică sunt:</p>
\[
x=\frac r k,\qquad r-x=r\left(1-\frac1k\right).
\]
<p>Aici \(k\) este un raport de scară al localizării, fără unități. Pentru \(k=0{,}8\), ținta estimată de 60 in corespunde la 75 in pe teren, adică 15 in după marcaj. Exemplul presupune o deplasare monotonă pe linie, \(k>0\) și oprire instantanee la prag. El explică ce poate face o scară greșită. Foresight are profil de viteză, prag parametric și logică de finalizare proprii.</p>
<h3>Schimbă câte o cauză și păstrează o măsurătoare independentă</h3>
<table><thead><tr><th>Probă</th><th>Ce compari</th><th>Ce investighezi mai întâi</th></tr></thead><tbody>
<tr><td>Împingere dreaptă, follower fără comandă</td><td>Marcaje măsurate la 24 și 48 in față de creșterea poziției estimate.</td><td>Dacă raportul estimat/fizic păstrează aceeași abatere la ambele distanțe, verifică rezoluția, unitățile și roata.</td></tr>
<tr><td>Rotație fără translația punctului urmărit</td><td>Poziția raportată la 90°, 180° și 360°.</td><td>Dacă poziția pleacă și revine, verifică offseturile și dacă punctul a rămas fix.</td></tr>
<tr><td>Traseu scurt rulând follower-ul</td><td>Ținta, pose-ul estimat și poziția măsurată la final, în același reper.</td><td>Dacă măsurarea și estimarea coincid, dar nu ajung la țintă, investighează comanda, dinamica și criteriile de finalizare.</td></tr>
</tbody></table>
<p>În prima probă, scade poziția estimată la start din poziția estimată la final înainte de a calcula raportul. Astfel, un offset constant al originii nu intră în calculul scării. Compară aceeași axă și aceleași unități. Abateri care diferă mult între sensuri sau viteze pot indica alunecare, joc mecanic sau o orientare greșită. Un singur factor nu explică sigur acele date. În ultima probă, loghează separat când s-a eliberat <code>isBusy()</code> și poziția după stabilizare, ca să vezi dacă diferența apare la estimare sau la oprire.</p>
<p><strong>Exersează.</strong> Dacă robotul împins 40 in raportează 44 in, la ce distanță fizică va indica modelul că a atins 60 in? Dacă ambele citiri estimate au +5 in în plus din cauza originii, cum le prelucrezi ca să măsori doar scara?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pinpoint-offset-scale">Schimbă raportul de scară în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999496">Dedu eroarea de offset din proba de rotație</a> · <a href="https://pedropathing.com/docs/pathing/tuning/localization">Testele de localizare din documentația Pedro</a></p>
<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$, $atlas_text$<h3>Când logul spune „am ajuns”, iar ruleta spune altceva</h3>
<p>Așază pe teren două marcaje la 60 in distanță. Într-un test simplu, robotul pleacă din primul și încearcă să ajungă în al doilea. Dacă localizer-ul exagerează fiecare deplasare cu 20%, la numai 50 in fizici raportează deja 60 in. Un regulator care face eroarea estimată zero ajunge la punctul indicat de senzor. De aici poate rezulta o eroare fizică repetabilă de 10 in chiar și cu eroare zero în log.</p>
<p>Scriem \(x\) pentru distanța fizică pe linie, \(\hat x\) pentru cea estimată și \(k\) pentru raportul estimat/fizic dintr-o probă de împingere. În modelul ideal cu origine corectă și scară constantă, \(\hat x=kx\). Pentru o țintă \(r\), la un endpoint ideal care se oprește exact când \(\hat x=r\), distanța reală și eroarea fizică sunt:</p>
\[
x=\frac r k,\qquad r-x=r\left(1-\frac1k\right).
\]
<p>Aici \(k\) este un raport de scară al localizării, fără unități. Pentru \(k=0{,}8\), ținta estimată de 60 in corespunde la 75 in pe teren, adică 15 in după marcaj. Exemplul presupune o deplasare monotonă pe linie, \(k>0\) și oprire instantanee la prag. El explică ce poate face o scară greșită. Foresight are profil de viteză, prag parametric și logică de finalizare proprii.</p>
<h3>Schimbă câte o cauză și păstrează o măsurătoare independentă</h3>
<table><thead><tr><th>Probă</th><th>Ce compari</th><th>Ce investighezi mai întâi</th></tr></thead><tbody>
<tr><td>Împingere dreaptă, follower fără comandă</td><td>Marcaje măsurate la 24 și 48 in față de creșterea poziției estimate.</td><td>Dacă raportul estimat/fizic păstrează aceeași abatere la ambele distanțe, verifică rezoluția, unitățile și roata.</td></tr>
<tr><td>Rotație fără translația punctului urmărit</td><td>Poziția raportată la 90°, 180° și 360°.</td><td>Dacă poziția pleacă și revine, verifică offseturile și dacă punctul a rămas fix.</td></tr>
<tr><td>Traseu scurt rulând follower-ul</td><td>Ținta, pose-ul estimat și poziția măsurată la final, în același reper.</td><td>Dacă măsurarea și estimarea coincid, dar nu ajung la țintă, investighează comanda, dinamica și criteriile de finalizare.</td></tr>
</tbody></table>
<p>În prima probă, scade poziția estimată la start din poziția estimată la final înainte de a calcula raportul. Astfel, un offset constant al originii nu intră în calculul scării. Compară aceeași axă și aceleași unități. Abateri care diferă mult între sensuri sau viteze pot indica alunecare, joc mecanic sau o orientare greșită. Un singur factor nu explică sigur acele date. În ultima probă, loghează separat când s-a eliberat <code>isBusy()</code> și poziția după stabilizare, ca să vezi dacă diferența apare la estimare sau la oprire.</p>
<p><strong>Exersează.</strong> Dacă robotul împins 40 in raportează 44 in, la ce distanță fizică va indica modelul că a atins 60 in? Dacă ambele citiri estimate au +5 in în plus din cauza originii, cum le prelucrezi ca să măsori doar scara?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=pinpoint-offset-scale&amp;team=1">Schimbă raportul de scară în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-41">Dedu eroarea de offset din proba de rotație</a> · <a href="https://pedropathing.com/docs/pathing/tuning/localization">Testele de localizare din documentația Pedro</a></p>
<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_pinpoint_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_pinpoint_patches where public_id=item.public_id order by ordinal loop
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

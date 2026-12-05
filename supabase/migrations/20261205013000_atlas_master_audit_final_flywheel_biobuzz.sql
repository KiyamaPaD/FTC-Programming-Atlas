-- Atlas audit: compare flywheel axis topology and verify BIOBUZZ against TU12.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_final_flywheel_biobuzz (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_final_flywheel_biobuzz values
(999506, 51, $atlas_text$8484a5dc833b6b4ad562472d0488d521$atlas_text$, $atlas_text$cc43e9206e3820611a7c0b0aeb28e404$atlas_text$, 1, $atlas_text$<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$, $atlas_text$<h3>Două encodere pot măsura două viteze sau aceeași viteză</h3>
<p>Începe cu schema mecanică. Dacă roțile top și bottom sunt pe axe independente, fiecare are propria viteză. Dacă două motoare sunt legate rigid de același ax, axul are o singură viteză, iar cele două motoare pot contribui simultan la cuplul lui. Numărul de encodere este același în ambele cazuri, dar semnificația citirilor se schimbă.</p>
<table><thead><tr><th>Arhitectură</th><th>Ce compari în telemetrie</th><th>Ce poate ascunde media</th></tr></thead><tbody>
<tr><td>Top și bottom independente</td><td>Ținta și eroarea fiecărei axe, după conversia encoderului și a transmisiei.</td><td>La o țintă de 100 rad/s pe ambele axe, 90 și 110 dau media 100, deși fiecare are o eroare de 10 rad/s.</td></tr>
<tr><td>Două motoare pe ax comun</td><td>Cele două viteze convertite la unitățile, sensul și raportul axului comun. Verifică separat curentul fiecărui motor când diagnostichezi distribuția sarcinii.</td><td>Citirile convertite de 90 și 110 dau tot media 100, dar modelul rigid are o singură viteză. Investighează semnul, raportul, momentele citirilor sau jocul transmisiei.</td></tr>
</tbody></table>
<p>În simulator, frânarea scurtă a discului 1 duce la 90 și 100 rad/s cu axe independente. Pe axul rigid comun, ambele discuri ajung la 95 rad/s. Aceasta este evoluția imediată într-un model ideal. Pe robot, alimentarea comună poate face ca sarcina unei axe să se vadă și în viteza celeilalte, chiar dacă nu au legătură mecanică.</p>
<p><strong>Exersează.</strong> Dacă top arată 90 rad/s și bottom 110 rad/s, iar toleranța este de 5 rad/s la o țintă de 100, câte axe satisfac criteriul individual?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=flywheel-axis-coupling">Compară axele în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999521">Continuă cu inerția și impulsul</a></p>
<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$, $atlas_text$<h3>Două encodere pot măsura două viteze sau aceeași viteză</h3>
<p>Începe cu schema mecanică. Dacă roțile top și bottom sunt pe axe independente, fiecare are propria viteză. Dacă două motoare sunt legate rigid de același ax, axul are o singură viteză, iar cele două motoare pot contribui simultan la cuplul lui. Numărul de encodere este același în ambele cazuri, dar semnificația citirilor se schimbă.</p>
<table><thead><tr><th>Arhitectură</th><th>Ce compari în telemetrie</th><th>Ce poate ascunde media</th></tr></thead><tbody>
<tr><td>Top și bottom independente</td><td>Ținta și eroarea fiecărei axe, după conversia encoderului și a transmisiei.</td><td>La o țintă de 100 rad/s pe ambele axe, 90 și 110 dau media 100, deși fiecare are o eroare de 10 rad/s.</td></tr>
<tr><td>Două motoare pe ax comun</td><td>Cele două viteze convertite la unitățile, sensul și raportul axului comun. Verifică separat curentul fiecărui motor când diagnostichezi distribuția sarcinii.</td><td>Citirile convertite de 90 și 110 dau tot media 100, dar modelul rigid are o singură viteză. Investighează semnul, raportul, momentele citirilor sau jocul transmisiei.</td></tr>
</tbody></table>
<p>În simulator, frânarea scurtă a discului 1 duce la 90 și 100 rad/s cu axe independente. Pe axul rigid comun, ambele discuri ajung la 95 rad/s. Aceasta este evoluția imediată într-un model ideal. Pe robot, alimentarea comună poate face ca sarcina unei axe să se vadă și în viteza celeilalte, chiar dacă nu au legătură mecanică.</p>
<p><strong>Exersează.</strong> Dacă top arată 90 rad/s și bottom 110 rad/s, iar toleranța este de 5 rad/s la o țintă de 100, câte axe satisfac criteriul individual?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=flywheel-axis-coupling&amp;team=1">Compară axele în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-67">Continuă cu inerția și impulsul</a></p>
<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$),
(999521, 67, $atlas_text$03c6679054493f499be44e690f2422f9$atlas_text$, $atlas_text$821d7cee40762de630da3aaf8969bdc8$atlas_text$, 1, $atlas_text$<h3>Calculează efectul inerției</h3>$atlas_text$, $atlas_text$<h3>Ce inerție intră în calcul?</h3>
<p>Imaginează-ți două discuri identice. Fiecare are inerția \(J=0{,}002\,\mathrm{kg\,m^2}\) și se rotește inițial cu \(100\,\mathrm{rad/s}\). Un impuls de frânare de \(0{,}020\,\mathrm{N\,m\,s}\) pe discul 1 îi schimbă viteza. Impulsul de frânare este cuplul de frânare acumulat în timp. Pentru un cuplu constant, calculezi produsul dintre cuplu și durata aplicării lui.</p>
<p>Dacă axele sunt independente și ignori celelalte efecte, discul 1 pierde \(0{,}020/0{,}002=10\,\mathrm{rad/s}\), iar discul 2 își păstrează viteza. Dacă discurile sunt fixate pe un ax rigid comun, inerția afectată este \(0{,}004\,\mathrm{kg\,m^2}\), iar ambele pierd \(0{,}020/0{,}004=5\,\mathrm{rad/s}\). Aceste cifre descriu răspunsul la același impuls impus în simulator.</p>
<p>Cu o transmisie, alege mai întâi axul de referință. Dacă rotorul unui motor se rotește de trei ori mai repede decât axul de ieșire, într-un model rigid ideal energia rotorului este \(\tfrac12 J_m(3\omega_{\mathrm{ieșire}})^2\). Simbolul \(J_m\) este inerția rotorului. Rescriind energia în funcție de viteza axului de ieșire, contribuția rotorului la inerția echivalentă devine \(9J_m\). De exemplu, \(J_m=0{,}0002\,\mathrm{kg\,m^2}\) contribuie cu \(0{,}0018\,\mathrm{kg\,m^2}\) raportat la ieșire. Repetă conversia pentru fiecare componentă antrenată de transmisie și adună contribuțiile. Pentru două axe independente, calculezi câte o inerție echivalentă pentru fiecare axă.</p>
<p><strong>Exersează.</strong> Dacă dublezi inerția celui de-al doilea disc și păstrezi impulsul pe primul, care dintre cele două grafice își schimbă răspunsul imediat?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=flywheel-axis-coupling">Compară axele în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999506">Continuă cu citirea encoderelor</a></p>
<h3>Calculează efectul inerției</h3>$atlas_text$, $atlas_text$<h3>Ce inerție intră în calcul?</h3>
<p>Imaginează-ți două discuri identice. Fiecare are inerția \(J=0{,}002\,\mathrm{kg\,m^2}\) și se rotește inițial cu \(100\,\mathrm{rad/s}\). Un impuls de frânare de \(0{,}020\,\mathrm{N\,m\,s}\) pe discul 1 îi schimbă viteza. Impulsul de frânare este cuplul de frânare acumulat în timp. Pentru un cuplu constant, calculezi produsul dintre cuplu și durata aplicării lui.</p>
<p>Dacă axele sunt independente și ignori celelalte efecte, discul 1 pierde \(0{,}020/0{,}002=10\,\mathrm{rad/s}\), iar discul 2 își păstrează viteza. Dacă discurile sunt fixate pe un ax rigid comun, inerția afectată este \(0{,}004\,\mathrm{kg\,m^2}\), iar ambele pierd \(0{,}020/0{,}004=5\,\mathrm{rad/s}\). Aceste cifre descriu răspunsul la același impuls impus în simulator.</p>
<p>Cu o transmisie, alege mai întâi axul de referință. Dacă rotorul unui motor se rotește de trei ori mai repede decât axul de ieșire, într-un model rigid ideal energia rotorului este \(\tfrac12 J_m(3\omega_{\mathrm{ieșire}})^2\). Simbolul \(J_m\) este inerția rotorului. Rescriind energia în funcție de viteza axului de ieșire, contribuția rotorului la inerția echivalentă devine \(9J_m\). De exemplu, \(J_m=0{,}0002\,\mathrm{kg\,m^2}\) contribuie cu \(0{,}0018\,\mathrm{kg\,m^2}\) raportat la ieșire. Repetă conversia pentru fiecare componentă antrenată de transmisie și adună contribuțiile. Pentru două axe independente, calculezi câte o inerție echivalentă pentru fiecare axă.</p>
<p><strong>Exersează.</strong> Dacă dublezi inerția celui de-al doilea disc și păstrezi impulsul pe primul, care dintre cele două grafice își schimbă răspunsul imediat?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=flywheel-axis-coupling&amp;team=1">Compară axele în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-51">Continuă cu citirea encoderelor</a></p>
<h3>Calculează efectul inerției</h3>$atlas_text$),
(999589, 10, $atlas_text$3856dbcff44af5239184ee07756120b7$atlas_text$, $atlas_text$d97c2e6ddf913924f26d9cc9763c1ab2$atlas_text$, 1, $atlas_text$<p><strong>Version gate:</strong> conținutul a fost construit pe BIOBUZZ Competition Manual <strong>TU02</strong>, actualizat la <strong>24 septembrie 2026</strong>. Înainte de un eveniment oficial verifică întotdeauna ultimul Team Update și versiunea curentă a manualului.</p>$atlas_text$, $atlas_text$<p><strong>Referința acestei lecții este BIOBUZZ Competition Manual TU12, publicat pe 3 decembrie 2026.</strong> Verifică ediția aplicabilă evenimentului și actualizările secțiunilor folosite. Conform §1.7.3, un Team Update publicat după ședința driverilor de la eveniment nu se aplică acelui eveniment.</p>$atlas_text$, $atlas_text$<p><strong>Referința acestei lecții este BIOBUZZ Competition Manual TU12, publicat pe 3 decembrie 2026.</strong> Verifică ediția aplicabilă evenimentului și actualizările secțiunilor folosite. Conform §1.7.3, un Team Update publicat după ședința driverilor de la eveniment nu se aplică acelui eveniment.</p>$atlas_text$),
(999589, 10, $atlas_text$3856dbcff44af5239184ee07756120b7$atlas_text$, $atlas_text$d97c2e6ddf913924f26d9cc9763c1ab2$atlas_text$, 2, $atlas_text$<p>La începutul unui match, ele sunt distribuite între FLOWERS, GARDENS și roboți. Fiecare robot prezent poate porni cu până la <strong>4 POLLEN preloaded</strong>, conform setup-ului oficial.</p>$atlas_text$, $atlas_text$<p>La începutul meciului, POLLEN sunt distribuite între FLOWERS, GARDENS și roboți. Fiecare robot prezent trebuie să pornească în contact cu <strong>exact 4 POLLEN alocate lui</strong>. Acestea pot fi în robot, pe robot sau pe dale în contact cu robotul, integral pe partea alianței sale. Vezi §10.3.1 și G304.G.</p>$atlas_text$, $atlas_text$<p>La începutul meciului, POLLEN sunt distribuite între FLOWERS, GARDENS și roboți. Fiecare robot prezent trebuie să pornească în contact cu <strong>exact 4 POLLEN alocate lui</strong>. Acestea pot fi în robot, pe robot sau pe dale în contact cu robotul, integral pe partea alianței sale. Vezi §10.3.1 și G304.G.</p>$atlas_text$),
(999589, 10, $atlas_text$3856dbcff44af5239184ee07756120b7$atlas_text$, $atlas_text$d97c2e6ddf913924f26d9cc9763c1ab2$atlas_text$, 3, $atlas_text$Un TIP contează când HIVE-ul trece efectiv dintr-o stare stabilă în cealaltă. Nu este suficient să se miște puțin sau să oscileze.$atlas_text$, $atlas_text$Un TIP contează după trecerea dintr-o stare stabilă în cealaltă și contactul amortizorului din noua poziție cu cadrul (§10.5.1).$atlas_text$, $atlas_text$Un TIP contează după trecerea dintr-o stare stabilă în cealaltă și contactul amortizorului din noua poziție cu cadrul (§10.5.1).$atlas_text$),
(999589, 10, $atlas_text$3856dbcff44af5239184ee07756120b7$atlas_text$, $atlas_text$d97c2e6ddf913924f26d9cc9763c1ab2$atlas_text$, 4, $atlas_text$<p>În manualul TU02, pentru categoria <strong>All Other Events</strong>, pragurile sunt:</p>$atlas_text$, $atlas_text$<p>În tabelul 10-3 al manualului TU12, pragurile de mai jos se aplică la <strong>Regional Championships</strong> și la <strong>All Other Events</strong>, cu excepția posibilă pentru Premier Events. Tabelul 10-2 dă separat RP pentru victorie și egal:</p>$atlas_text$, $atlas_text$<p>În tabelul 10-3 al manualului TU12, pragurile de mai jos se aplică la <strong>Regional Championships</strong> și la <strong>All Other Events</strong>, cu excepția posibilă pentru Premier Events. Tabelul 10-2 dă separat RP pentru victorie și egal:</p>$atlas_text$),
(999589, 10, $atlas_text$3856dbcff44af5239184ee07756120b7$atlas_text$, $atlas_text$d97c2e6ddf913924f26d9cc9763c1ab2$atlas_text$, 5, $atlas_text$<p>Pentru <strong>Regional Championships</strong> și <strong>FIRST Championship</strong>, manualul TU02 lasă anumite thresholds ca TBA și spune că vor fi publicate prin Team Updates. Nu copia pragurile unui meet și nu presupune că vor fi identice la toate nivelurile.</p>$atlas_text$, $atlas_text$<p>Pentru <strong>FIRST Championship</strong>, pragurile sunt încă TBA în TU12. Organizatorii de <strong>Premier Events</strong> își pot stabili propriile praguri. Verifică rubrica evenimentului înainte de a folosi un prag în planul de meci.</p>$atlas_text$, $atlas_text$<p>Pentru <strong>FIRST Championship</strong>, pragurile sunt încă TBA în TU12. Organizatorii de <strong>Premier Events</strong> își pot stabili propriile praguri. Verifică rubrica evenimentului înainte de a folosi un prag în planul de meci.</p>$atlas_text$),
(999589, 10, $atlas_text$3856dbcff44af5239184ee07756120b7$atlas_text$, $atlas_text$d97c2e6ddf913924f26d9cc9763c1ab2$atlas_text$, 6, $atlas_text$<p>Se face trecerea AUTO → TELEOP. Nu este o perioadă liberă de scoring sau de mișcare. Respectă procedura Driver Station și regulile de timing.</p>$atlas_text$, $atlas_text$<p>În cele 8 secunde se pregătește TELEOP. Conform §10.5, un HIVE TIP complet înainte de startul TELEOP este atribuit AUTO. Acțiunile din tranziție pot atrage penalizări. Pentru decizii de joc citește împreună procedura din §10.4 și criteriile din §10.5.</p>$atlas_text$, $atlas_text$<p>În cele 8 secunde se pregătește TELEOP. Conform §10.5, un HIVE TIP complet înainte de startul TELEOP este atribuit AUTO. Acțiunile din tranziție pot atrage penalizări. Pentru decizii de joc citește împreună procedura din §10.4 și criteriile din §10.5.</p>$atlas_text$),
(999589, 10, $atlas_text$3856dbcff44af5239184ee07756120b7$atlas_text$, $atlas_text$d97c2e6ddf913924f26d9cc9763c1ab2$atlas_text$, 7, $atlas_text$<li><strong>G409</strong> — nu prinde/deflecta strategic scoring elements imediat după HIVE TIP;</li>$atlas_text$, $atlas_text$<li><strong>G409</strong> — robotul nu poate prinde sau devia un element eliberat de HIVE înainte ca elementul să atingă altceva decât acel robot. Caracterul STRATEGIC schimbă sancțiunea;</li>$atlas_text$, $atlas_text$<li><strong>G409</strong> — robotul nu poate prinde sau devia un element eliberat de HIVE înainte ca elementul să atingă altceva decât acel robot. Caracterul STRATEGIC schimbă sancțiunea;</li>$atlas_text$),
(999589, 10, $atlas_text$3856dbcff44af5239184ee07756120b7$atlas_text$, $atlas_text$d97c2e6ddf913924f26d9cc9763c1ab2$atlas_text$, 8, $atlas_text$<li><strong>G411</strong> — nu hoard-ui scoring elements și nu bloca strategic accesul adversarului;</li>$atlas_text$, $atlas_text$<li><strong>G411</strong> — o alianță nu poate împiedica adversarul să acceseze mai mult de opt elemente. Jocul ofensiv obișnuit rămâne permis conform precizării din TU12;</li>$atlas_text$, $atlas_text$<li><strong>G411</strong> — o alianță nu poate împiedica adversarul să acceseze mai mult de opt elemente. Jocul ofensiv obișnuit rămâne permis conform precizării din TU12;</li>$atlas_text$),
(999589, 10, $atlas_text$3856dbcff44af5239184ee07756120b7$atlas_text$, $atlas_text$d97c2e6ddf913924f26d9cc9763c1ab2$atlas_text$, 9, $atlas_text$<li>La events cu pragurile standard TU02: SWARM = 16 puncte LEAVE/PARK, POLLINATOR 1 = 4 TIPS, POLLINATOR 2 = 7 TIPS.</li>$atlas_text$, $atlas_text$<li>Conform TU12, pragurile standard aplicabile inclusiv la Regional Championships sunt SWARM = 16 puncte LEAVE/PARK, POLLINATOR 1 = 4 TIPS, POLLINATOR 2 = 7 TIPS. Verifică separat Premier Events și FIRST Championship.</li>$atlas_text$, $atlas_text$<li>Conform TU12, pragurile standard aplicabile inclusiv la Regional Championships sunt SWARM = 16 puncte LEAVE/PARK, POLLINATOR 1 = 4 TIPS, POLLINATOR 2 = 7 TIPS. Verifică separat Premier Events și FIRST Championship.</li>$atlas_text$),
(999589, 10, $atlas_text$3856dbcff44af5239184ee07756120b7$atlas_text$, $atlas_text$d97c2e6ddf913924f26d9cc9763c1ab2$atlas_text$, 10, $atlas_text$<li>Threshold-urile Regional Championship / FIRST Championship pot fi diferite și trebuie verificate în Team Updates.</li>$atlas_text$, $atlas_text$<li>Notează categoria evenimentului și ediția manualului înainte să folosești tabelul de praguri în strategie.</li>$atlas_text$, $atlas_text$<li>Notează categoria evenimentului și ediția manualului înainte să folosești tabelul de praguri în strategie.</li>$atlas_text$),
(999589, 10, $atlas_text$3856dbcff44af5239184ee07756120b7$atlas_text$, $atlas_text$d97c2e6ddf913924f26d9cc9763c1ab2$atlas_text$, 11, $atlas_text$<h2>Resurse oficiale</h2>$atlas_text$, $atlas_text$<h3>Exercițiu de regulament la 61 s și la 60 s</h3>
<p>Alianța a obținut un TIP și încă nu a folosit acea ocazie pentru a introduce un NECTAR. Un membru al echipei vrea să îl introducă prin LOADING ZONE. Robotul vrea să pună alt NECTAR în FLOWER.</p>
<table><thead><tr><th>Ce verifici</th><th>61 s pe timerul principal al terenului</th><th>60 s pe timerul principal al terenului</th></tr></thead><tbody>
<tr><td>Intrarea rezervelor pe FIELD, G426 și G427</td><td>Echipa poate folosi intrarea deblocată prin acel TIP, respectând procedura.</td><td>Echipa poate introduce toate rezervele rămase, respectând aceeași procedură.</td></tr>
<tr><td>NECTAR în volumul de scoring FLOWER, G410 și G418</td><td>Intrarea NECTAR-ului în volum este prematură și atrage MAJOR FOUL per NECTAR.</td><td>Robotul poate introduce NECTAR-ul prin partea de sus, respectând criteriile FLOWER.</td></tr>
</tbody></table>
<p>În fișa de strategie, notează regula, ediția manualului și semnalul folosit de driver. O alertă din program poate ajuta driverul să se pregătească. Semnalul de referință pentru prag rămâne afișajul principal al terenului. Pentru criteriile de punctare consultă separat §10.5.2.</p>
<p><a href="https://ftc-resources.firstinspires.org/ftc/game/cm-html/BIOBUZZ%20Competition%20Manual%20-%20TU12.htm">FIRST · Competition Manual TU12</a> · <a href="https://ftc-resources.firstinspires.org/ftc/game/tu-12">FIRST · Team Update 12</a></p>
<h2>Resurse oficiale</h2>$atlas_text$, $atlas_text$<h3>Exercițiu de regulament la 61 s și la 60 s</h3>
<p>Alianța a obținut un TIP și încă nu a folosit acea ocazie pentru a introduce un NECTAR. Un membru al echipei vrea să îl introducă prin LOADING ZONE. Robotul vrea să pună alt NECTAR în FLOWER.</p>
<table><thead><tr><th>Ce verifici</th><th>61 s pe timerul principal al terenului</th><th>60 s pe timerul principal al terenului</th></tr></thead><tbody>
<tr><td>Intrarea rezervelor pe FIELD, G426 și G427</td><td>Echipa poate folosi intrarea deblocată prin acel TIP, respectând procedura.</td><td>Echipa poate introduce toate rezervele rămase, respectând aceeași procedură.</td></tr>
<tr><td>NECTAR în volumul de scoring FLOWER, G410 și G418</td><td>Intrarea NECTAR-ului în volum este prematură și atrage MAJOR FOUL per NECTAR.</td><td>Robotul poate introduce NECTAR-ul prin partea de sus, respectând criteriile FLOWER.</td></tr>
</tbody></table>
<p>În fișa de strategie, notează regula, ediția manualului și semnalul folosit de driver. O alertă din program poate ajuta driverul să se pregătească. Semnalul de referință pentru prag rămâne afișajul principal al terenului. Pentru criteriile de punctare consultă separat §10.5.2.</p>
<p><a href="https://ftc-resources.firstinspires.org/ftc/game/cm-html/BIOBUZZ%20Competition%20Manual%20-%20TU12.htm">FIRST · Competition Manual TU12</a> · <a href="https://ftc-resources.firstinspires.org/ftc/game/tu-12">FIRST · Team Update 12</a></p>
<h2>Resurse oficiale</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_final_flywheel_biobuzz order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_final_flywheel_biobuzz where public_id=item.public_id order by ordinal loop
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

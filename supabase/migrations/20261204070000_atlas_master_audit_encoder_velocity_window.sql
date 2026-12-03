-- Atlas audit: motor feedback and encoder sampling windows.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_encoder_window_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_encoder_window_patches values
(999473, 17, $atlas_text$2f93dc0e141ebf741df32c1ea2eb4f74$atlas_text$, $atlas_text$1defbcc9a7e13ebd6f48690a165a39d2$atlas_text$, 1, $atlas_text$<h2>10. RUN_TO_POSITION</h2>$atlas_text$, $atlas_text$<h3>Urmărește comanda, mișcarea și citirea separat</h3>
<p>Pe un stand de probă marchezi axul cu o linie. În <code>RUN_WITHOUT_ENCODER</code>, o comandă <code>setPower(0.20)</code> cere Hub-ului să acționeze motorul cu o comandă normalizată de 0,20. Hub-ul comandă etajul de putere, iar curentul din motor produce cuplu. Axul pornește dacă acest cuplu învinge frecarea și sarcina din acel moment. În același timp, traseul de măsurare merge în sens invers. Când axul trece de un prag al encoderului, Hub-ul poate actualiza contorul citit prin <code>getCurrentPosition()</code>. Poți folosi contorul în acest mod chiar dacă Hub-ul nu îl folosește pentru reglarea vitezei.</p>
<p>O singură valoare de telemetrie nu identifică problema. O comandă de 0,20 nu îți spune câte rotații pe minut ai obținut, iar două poziții egale la 20 ms distanță nu îți spun dacă axul a stat pe loc. Citește împreună comanda, observația mecanică și variația contorului.</p>
<table><thead><tr><th>Ce observi</th><th>Ce verifici mai departe</th></tr></thead><tbody>
<tr><td>Axul se rotește vizibil, contorul rămâne fix pe mai multe rotații</td><td>Verifică portul și cablul encoderului, maparea motorului și dacă citirile provin din iterații cu date proaspete.</td></tr>
<tr><td>Axul se deplasează încet, iar contorul urcă doar în anumite iterații</td><td>Compară prima și ultima poziție pe un interval mai lung. Unele perechi de citiri pot cădea între aceleași două praguri ale encoderului.</td></tr>
<tr><td>Motorul se rotește, dar axul de ieșire nu urmărește mișcarea</td><td>Verifică prinderea transmisiei și axul de care este legat encoderul înainte să folosești contorul ca măsură a ieșirii.</td></tr>
<tr><td>Comanda este nenulă, axul și contorul rămân pe loc</td><td>Oprește proba și verifică alimentarea, configurarea portului și dacă axul are un blocaj mecanic.</td></tr>
</tbody></table>
<p>Pe stand, înregistrează timpul și poziția la fiecare citire, alături de comanda trimisă și de <code>getVelocity()</code> dacă ai <code>DcMotorEx</code>. Din același log, calculează viteza în ferestre de aproximativ 20 ms și 200 ms, folosind timpul efectiv dintre probe. Dacă motorul pare să se miște uniform, dar estimarea din două poziții are alternanțe între zero și valori mari, verifică pasul de măsurare înainte să schimbi regulatorul.</p>
<p><strong>Exersează.</strong> Axul face trei rotații vizibile, iar poziția citită este mereu zero. Ce informație cauți pentru a separa un cablu de encoder de o citire veche? Dacă lași comanda constantă și adaugi sarcină, de ce măsori din nou viteza în loc să deduci rezultatul din comandă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=encoder-velocity-window">Simulează citirea contorului la viteză mică</a> · <a href="https://ftcprogrammingatlas.com/node/999485">Deducerea vitezei din două citiri de encoder</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-motor-modes/tech-tip-motor-modes.html">FIRST · Motor Modes and Encoders</a></p>
<h2>10. RUN_TO_POSITION</h2>$atlas_text$, $atlas_text$<h3>Urmărește comanda, mișcarea și citirea separat</h3>
<p>Pe un stand de probă marchezi axul cu o linie. În <code>RUN_WITHOUT_ENCODER</code>, o comandă <code>setPower(0.20)</code> cere Hub-ului să acționeze motorul cu o comandă normalizată de 0,20. Hub-ul comandă etajul de putere, iar curentul din motor produce cuplu. Axul pornește dacă acest cuplu învinge frecarea și sarcina din acel moment. În același timp, traseul de măsurare merge în sens invers. Când axul trece de un prag al encoderului, Hub-ul poate actualiza contorul citit prin <code>getCurrentPosition()</code>. Poți folosi contorul în acest mod chiar dacă Hub-ul nu îl folosește pentru reglarea vitezei.</p>
<p>O singură valoare de telemetrie nu identifică problema. O comandă de 0,20 nu îți spune câte rotații pe minut ai obținut, iar două poziții egale la 20 ms distanță nu îți spun dacă axul a stat pe loc. Citește împreună comanda, observația mecanică și variația contorului.</p>
<table><thead><tr><th>Ce observi</th><th>Ce verifici mai departe</th></tr></thead><tbody>
<tr><td>Axul se rotește vizibil, contorul rămâne fix pe mai multe rotații</td><td>Verifică portul și cablul encoderului, maparea motorului și dacă citirile provin din iterații cu date proaspete.</td></tr>
<tr><td>Axul se deplasează încet, iar contorul urcă doar în anumite iterații</td><td>Compară prima și ultima poziție pe un interval mai lung. Unele perechi de citiri pot cădea între aceleași două praguri ale encoderului.</td></tr>
<tr><td>Motorul se rotește, dar axul de ieșire nu urmărește mișcarea</td><td>Verifică prinderea transmisiei și axul de care este legat encoderul înainte să folosești contorul ca măsură a ieșirii.</td></tr>
<tr><td>Comanda este nenulă, axul și contorul rămân pe loc</td><td>Oprește proba și verifică alimentarea, configurarea portului și dacă axul are un blocaj mecanic.</td></tr>
</tbody></table>
<p>Pe stand, înregistrează timpul și poziția la fiecare citire, alături de comanda trimisă și de <code>getVelocity()</code> dacă ai <code>DcMotorEx</code>. Din același log, calculează viteza în ferestre de aproximativ 20 ms și 200 ms, folosind timpul efectiv dintre probe. Dacă motorul pare să se miște uniform, dar estimarea din două poziții are alternanțe între zero și valori mari, verifică pasul de măsurare înainte să schimbi regulatorul.</p>
<p><strong>Exersează.</strong> Axul face trei rotații vizibile, iar poziția citită este mereu zero. Ce informație cauți pentru a separa un cablu de encoder de o citire veche? Dacă lași comanda constantă și adaugi sarcină, de ce măsori din nou viteza în loc să deduci rezultatul din comandă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=encoder-velocity-window&amp;team=1">Simulează citirea contorului la viteză mică</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-29">Deducerea vitezei din două citiri de encoder</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-motor-modes/tech-tip-motor-modes.html">FIRST · Motor Modes and Encoders</a></p>
<h2>10. RUN_TO_POSITION</h2>$atlas_text$),
(999473, 17, $atlas_text$2f93dc0e141ebf741df32c1ea2eb4f74$atlas_text$, $atlas_text$1defbcc9a7e13ebd6f48690a165a39d2$atlas_text$, 2, $atlas_text$<h2>19. Ce aleg pentru un mecanism?</h2>$atlas_text$, $atlas_text$<h2>19. Comenzi în funcție de mecanism</h2>$atlas_text$, $atlas_text$<h2>19. Comenzi în funcție de mecanism</h2>$atlas_text$),
(999485, 29, $atlas_text$d5d0f6e84726692999c11d8f4fcd2b65$atlas_text$, $atlas_text$784dbc560cd933e925fe3ddec5a5b6f0$atlas_text$, 1, $atlas_text$<h2>Diagnostic: o rotație reală și semnul ei</h2>$atlas_text$, $atlas_text$<h3>Cum află encoderul în ce sens se rotește?</h3>
<p>Imaginează-ți două semnale digitale, A și B, care trec de la 0 la 1 la poziții puțin decalate ale axului. Când rotești axul într-un sens, A poate trece primul la 1. Când îl rotești în sensul opus, B trece primul. Cele două semnale permit circuitului care numără să distingă sensul.</p>
<table><thead><tr><th>Sens ales pentru exemplu</th><th>Perechile A/B observate în ordine</th><th>Contor după ciclu, dacă numeri toate fronturile</th></tr></thead><tbody>
<tr><td>Pozitiv</td><td>00 → 10 → 11 → 01 → 00</td><td>+4</td></tr>
<tr><td>Negativ</td><td>00 → 01 → 11 → 10 → 00</td><td>−4</td></tr>
</tbody></table>
<p>În exemplu, perechea revine la 00 la sfârșitul ambelor mișcări. Ordinea tranzițiilor păstrează informația despre sens și permite actualizarea contorului. O tranziție aparentă 00 → 11 schimbă ambii biți și este compatibilă cu o tranziție intermediară omisă în oricare dintre sensuri. Numărarea tuturor fronturilor este regula ilustrată în tabel. Pentru un dispozitiv concret, verifică ce înseamnă valorile din datasheet și măsoară câți ticks sunt raportați după o rotație a axului de referință.</p>
<h3>De ce apar zero și vârfuri la viteză constantă?</h3>
<p>Imaginează-ți o riglă care afișează doar centimetri întregi. Dacă obiectul avansează câte 3 mm la fiecare citire, uneori afișajul rămâne la același centimetru. Encoderul incremental ideal are același tip de limită. La \(15\,\mathrm{ticks/s}\), axul avansează în medie \(0{,}3\) din distanța dintre două praguri în 20 ms. Contorul poate crește cu zero sau cu un tick la fiecare citire, în funcție de locul în care a pornit axul în intervalul dintre praguri.</p>
<p>Notează cu \(N(t)\) poziția citită la timpul \(t\), în ticks întregi. Pentru o fereastră de \(T\) secunde, măsori diferența de poziție și o împarți la timpul scurs:</p>
\[
\widehat v(t)=\frac{N(t)-N(t-T)}{T}.
\]
<p>Fiecare tick în plus în numărător schimbă viteza estimată cu \(1/T\), în ticks/s. La \(T=0{,}02\,\mathrm s\), estimarea sare între 0 și 50 ticks/s în exemplul nostru. La \(T=0{,}20\,\mathrm s\), mișcarea constantă acoperă exact trei intervale de encoder. În modelul ideal, diferența dintre contori este atunci 3, deci estimarea dă \(3/0{,}20=15\,\mathrm{ticks/s}\).</p>
<h3>De unde vine limita erorii?</h3>
<p>În modelul simulatorului, poziția continuă \(q(t)\) este exprimată în distanțe dintre praguri. Contorul afișat este \(N(t)=\lfloor q(t)\rfloor\). Definim \(\varepsilon(t)=q(t)-N(t)\), fracțiunea dintr-un tick care rămâne între praguri. Ea este întotdeauna în intervalul \([0,1)\). Dacă înlocuiești pozițiile continue cu cele cuantizate, eroarea suplimentară de viteză este:</p>
\[
\widehat v(t)-\frac{q(t)-q(t-T)}{T}=\frac{\varepsilon(t-T)-\varepsilon(t)}{T}.
\]
<p>Diferența dintre cele două fracțiuni are modul strict mai mic decât 1, deci eroarea de cuantizare față de <em>viteza medie din fereastră</em> are modul sub \(1/T\). Asta nu limitează diferența față de viteza instantanee. În timpul unei opriri, fereastra încă include probe de când axul se mișca. Dacă \(T=200\) ms, estimarea poate rămâne nenulă după oprire până când ultima bucată de mișcare iese din fereastră.</p>
<p>Pentru o estimare în Java pornind de la poziție, păstrează o probă mai veche împreună cu timpul ei. La fiecare iterație, calculează diferența dintre pozițiile citite prin <code>getCurrentPosition()</code> și împarte la diferența de timp în secunde. Așteaptă două probe distincte cu timp scurs pozitiv. Golește istoricul după resetarea originii sau întreruperea fluxului. Dacă ai timpi de buclă variabili, folosește diferența măsurată pentru perechea aleasă. <code>DcMotorEx.getVelocity()</code> raportează ticks/s prin API și poate fi măsurat separat. Formula de mai sus descrie estimarea din propriile citiri de poziție.</p>
<p><strong>Exersează.</strong> Care este pasul de viteză pentru o fereastră de 80 ms? Dacă roata se blochează brusc, de ce o fereastră mai lungă ar putea întârzia detectarea, chiar dacă graficul din mers era mai uniform?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=encoder-velocity-window">Compară ferestrele de măsurare</a> · <a href="https://ftcprogrammingatlas.com/node/999473">Verifică separat comanda motorului și mișcarea</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/11.1.0/com/qualcomm/robotcore/hardware/DcMotorEx.html">FTC RobotCore 11.1.0 · DcMotorEx</a></p>
<h2>Diagnostic: o rotație reală și semnul ei</h2>$atlas_text$, $atlas_text$<h3>Cum află encoderul în ce sens se rotește?</h3>
<p>Imaginează-ți două semnale digitale, A și B, care trec de la 0 la 1 la poziții puțin decalate ale axului. Când rotești axul într-un sens, A poate trece primul la 1. Când îl rotești în sensul opus, B trece primul. Cele două semnale permit circuitului care numără să distingă sensul.</p>
<table><thead><tr><th>Sens ales pentru exemplu</th><th>Perechile A/B observate în ordine</th><th>Contor după ciclu, dacă numeri toate fronturile</th></tr></thead><tbody>
<tr><td>Pozitiv</td><td>00 → 10 → 11 → 01 → 00</td><td>+4</td></tr>
<tr><td>Negativ</td><td>00 → 01 → 11 → 10 → 00</td><td>−4</td></tr>
</tbody></table>
<p>În exemplu, perechea revine la 00 la sfârșitul ambelor mișcări. Ordinea tranzițiilor păstrează informația despre sens și permite actualizarea contorului. O tranziție aparentă 00 → 11 schimbă ambii biți și este compatibilă cu o tranziție intermediară omisă în oricare dintre sensuri. Numărarea tuturor fronturilor este regula ilustrată în tabel. Pentru un dispozitiv concret, verifică ce înseamnă valorile din datasheet și măsoară câți ticks sunt raportați după o rotație a axului de referință.</p>
<h3>De ce apar zero și vârfuri la viteză constantă?</h3>
<p>Imaginează-ți o riglă care afișează doar centimetri întregi. Dacă obiectul avansează câte 3 mm la fiecare citire, uneori afișajul rămâne la același centimetru. Encoderul incremental ideal are același tip de limită. La \(15\,\mathrm{ticks/s}\), axul avansează în medie \(0{,}3\) din distanța dintre două praguri în 20 ms. Contorul poate crește cu zero sau cu un tick la fiecare citire, în funcție de locul în care a pornit axul în intervalul dintre praguri.</p>
<p>Notează cu \(N(t)\) poziția citită la timpul \(t\), în ticks întregi. Pentru o fereastră de \(T\) secunde, măsori diferența de poziție și o împarți la timpul scurs:</p>
\[
\widehat v(t)=\frac{N(t)-N(t-T)}{T}.
\]
<p>Fiecare tick în plus în numărător schimbă viteza estimată cu \(1/T\), în ticks/s. La \(T=0{,}02\,\mathrm s\), estimarea sare între 0 și 50 ticks/s în exemplul nostru. La \(T=0{,}20\,\mathrm s\), mișcarea constantă acoperă exact trei intervale de encoder. În modelul ideal, diferența dintre contori este atunci 3, deci estimarea dă \(3/0{,}20=15\,\mathrm{ticks/s}\).</p>
<h3>De unde vine limita erorii?</h3>
<p>În modelul simulatorului, poziția continuă \(q(t)\) este exprimată în distanțe dintre praguri. Contorul afișat este \(N(t)=\lfloor q(t)\rfloor\). Definim \(\varepsilon(t)=q(t)-N(t)\), fracțiunea dintr-un tick care rămâne între praguri. Ea este întotdeauna în intervalul \([0,1)\). Dacă înlocuiești pozițiile continue cu cele cuantizate, eroarea suplimentară de viteză este:</p>
\[
\widehat v(t)-\frac{q(t)-q(t-T)}{T}=\frac{\varepsilon(t-T)-\varepsilon(t)}{T}.
\]
<p>Diferența dintre cele două fracțiuni are modul strict mai mic decât 1, deci eroarea de cuantizare față de <em>viteza medie din fereastră</em> are modul sub \(1/T\). Asta nu limitează diferența față de viteza instantanee. În timpul unei opriri, fereastra încă include probe de când axul se mișca. Dacă \(T=200\) ms, estimarea poate rămâne nenulă după oprire până când ultima bucată de mișcare iese din fereastră.</p>
<p>Pentru o estimare în Java pornind de la poziție, păstrează o probă mai veche împreună cu timpul ei. La fiecare iterație, calculează diferența dintre pozițiile citite prin <code>getCurrentPosition()</code> și împarte la diferența de timp în secunde. Așteaptă două probe distincte cu timp scurs pozitiv. Golește istoricul după resetarea originii sau întreruperea fluxului. Dacă ai timpi de buclă variabili, folosește diferența măsurată pentru perechea aleasă. <code>DcMotorEx.getVelocity()</code> raportează ticks/s prin API și poate fi măsurat separat. Formula de mai sus descrie estimarea din propriile citiri de poziție.</p>
<p><strong>Exersează.</strong> Care este pasul de viteză pentru o fereastră de 80 ms? Dacă roata se blochează brusc, de ce o fereastră mai lungă ar putea întârzia detectarea, chiar dacă graficul din mers era mai uniform?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=encoder-velocity-window&amp;team=1">Compară ferestrele de măsurare</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-17">Verifică separat comanda motorului și mișcarea</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/11.1.0/com/qualcomm/robotcore/hardware/DcMotorEx.html">FTC RobotCore 11.1.0 · DcMotorEx</a></p>
<h2>Diagnostic: o rotație reală și semnul ei</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_encoder_window_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_encoder_window_patches where public_id=item.public_id order by ordinal loop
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

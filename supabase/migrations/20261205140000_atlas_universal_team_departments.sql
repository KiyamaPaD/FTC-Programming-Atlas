-- Add practical department structures and a cross-department engineering handoff.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

do $apply$
declare
  item record;
  global_body text;
  team_body text;
  team_section text;
begin
  for item in
    select * from (values
    (999030::bigint, 4::bigint, '77ff9bf9212143d3026b3608b13437e3', '4d8a948bddfcff27846341a735677fb2', $atlas_html$<h3>Cum împarți responsabilitățile și cum urmărești munca</h3>$atlas_html$, $atlas_html$<h3>Departamentele echipei și ce livrează fiecare</h3>
<p>Începe cu întrebarea „ce trebuie să iasă bine până la primul eveniment?” Din răspuns se văd responsabilitățile. Numărul de departamente depinde de oameni, volumul de muncă și cât de des se schimbă robotul. „Departament” poate însemna o grupă stabilă sau doar un rol asumat de un elev, cu un coleg de rezervă. În modelul Nație găsești proiectare 3D, asamblare, programare, Drive Team, organizare, comunicare și relații cu partenerii. Poți grupa aceste funcții în felul în care echipa poate lucra cel mai bine.</p>
<table><thead><tr><th>Funcția</th><th>Ce face în practică</th><th>Ce predă și cui</th></tr></thead><tbody>
<tr><td>Strategie de joc și scouting</td><td>Analizează cerințele și compromisurile de joc. Urmărește cicluri, reușite, erori și compatibilitatea de alianță.</td><td>Priorități măsurabile pentru tehnic și Drive Team. Pentru fiecare cerință, stabilește regula relevantă și cum veți valida utilitatea funcției în meci.</td></tr>
<tr><td>Proiectare 3D și CAD</td><td>Modelează șasiul și mecanismele. Verifică spațiul ocupat pe toată cursa, prinderile, toleranțele, accesul pentru montaj și rutarea cablurilor.</td><td>Ansamblu CAD cu revizie, listă de piese și cote pentru atelier, electronică și software. Clarifică ce dimensiuni sunt propuneri și care au fost măsurate pe robot.</td></tr>
<tr><td>Mecanică, fabricație și asamblare</td><td>Construiește, aliniază și întreține. Rezolvă jocul mecanic, frecarea, deformarea, vibrațiile și accesul la intervenții rapide.</td><td>Ansamblu montat, abateri față de CAD, dimensiuni măsurate, piese de rezervă și pași de demontare. Raportează schimbările către CAD, cablaj și software.</td></tr>
<tr><td>Electrică și electronică</td><td>Gestionează alimentarea, hub-urile, cablurile, senzorii, montajul și diagnosticarea semnalelor. Planifică accesul la conectică și verifică funcționarea pe cursa mecanismului.</td><td>Inventar electric, hartă a porturilor, etichete și verificări documentate. Predă programării denumirea, tipul, poziția și sensul de citire ale fiecărui dispozitiv.</td></tr>
<tr><td>Software și control</td><td>Dezvoltă TeleOp, autonomii, subsisteme, control, odometrie, vision și instrumente de test. Traduce observațiile fizice în limite, unități și semnale pe care driverul le poate verifica.</td><td>Versiune testată, mapare comenzi, configurația hardware, parametrii de calibrare și instrucțiuni de utilizare. Semnalează mecanicii limitările care apar în teste.</td></tr>
<tr><td>Testare și integrare</td><td>Verifică robotul complet, după aceleași criterii între revizii. Planifică testele când se modifică un mecanism, cablajul sau codul.</td><td>Raport scurt cu configurația exactă, condițiile de probă, reușite, erori și decizia de acceptare. Poate fi o responsabilitate rotativă.</td></tr>
<tr><td>Drive Team și pit</td><td>Drive Team exersează pornirea, coordonarea alianței și mișcările repetabile. Pit-ul pregătește robotul, sculele, inventarul și intervențiile dintre meciuri.</td><td>Feedback despre dificultățile din meci, alături de jurnalul intervențiilor. Componența oficială a Drive Team se verifică în manualul sezonului.</td></tr>
<tr><td>Management, logistică și finanțe</td><td>Ține calendarul, sarcinile, stocurile, transportul și bugetul. Coordonează relația cu liceul, mentorii și organizatorul.</td><td>Termene confirmate, buget aprobat, inventar, responsabil și rezervă pentru fiecare activitate critică.</td></tr>
<tr><td>Comunicare, outreach și parteneriate</td><td>Organizează demonstrații, recrutări și colaborări. Administrează prezența publică și relația cu partenerii, împreună cu responsabilii adulți ai instituției.</td><td>Calendar de activități, materiale aprobate și rezultate măsurabile. Pentru un atelier contează și ce au învățat participanții, pe lângă numărul lor.</td></tr>
<tr><td>Documentație și prezentare</td><td>Adună de la toate funcțiile schițe, date și decizii. Pregătește portofoliul și antrenează membrii să își explice contribuția.</td><td>Dosar legat de sursele originale și un portofoliu care respectă cerințele ediției și evenimentului. Fiecare elev documentează propria muncă de la început.</td></tr>
</tbody></table>
<h3>Trei moduri de a grupa același volum de muncă</h3>
<table><thead><tr><th>Structură posibilă</th><th>Când se potrivește</th><th>Ce clarifici de la început</th></tr></thead><tbody>
<tr><td><strong>Hardware, Control, Organizare.</strong> Hardware include CAD și asamblare. Control include cablajul, senzorii și software-ul. Organizarea acoperă calendarul, bugetul, comunicarea și documentația.</td><td>Echipă mică. Membrii pot avea mai multe roluri și își pot explica rapid ce au schimbat.</td><td>Un titular pentru cablaj, un titular pentru cod și un coleg care poate face ambele verificări de bază. Decideți cine planifică antrenamentele de driving.</td></tr>
<tr><td><strong>Inginerie mecanică, Electronică, Software, Operațiuni.</strong> Mecanica poate ține CAD-ul și fabricația împreună. Electronica poate sta în Hardware sau în Control. Echipa poate avea un coordonator de integrare.</td><td>Mai multe mecanisme sunt construite în paralel, iar numărul de dispozitive și schimbări face utilă o persoană dedicată electronicii.</td><td>Aceeași hartă de porturi și aceeași versiune de robot pentru toți. Dacă electronica este în Hardware, software-ul participă la alegerea senzorilor. Dacă este în Control, CAD-ul cere devreme volumul pentru hub-uri, conectori și cabluri.</td></tr>
<tr><td><strong>CAD separat de atelier, electronică separată de software.</strong> Echipa poate împărți în continuare software-ul în subsisteme și autonomii sau mecanica în șasiu și mecanisme.</td><td>Mai mulți elevi pot lucra eficient în paralel și există revizii distincte de proiectare, fabricație și integrare.</td><td>Cine eliberează o revizie pentru fabricație, cine validează ansamblul și cine decide trecerea la următorul test. Responsabilul fiecărui mecanism urmărește problema până funcționează pe robot.</td></tr>
</tbody></table>
<p>Mai puteți lucra pe <strong>subansamble</strong>. Pentru un lift, desemnați un grup cu un elev care proiectează, unul care asamblează, unul care testează senzorii și unul care scrie controlul. Coordonatorii pe specialități stabilesc convențiile comune. Grupul livrează liftul complet și demonstrabil. Acest model e util când mecanismele evoluează în paralel și ar trebui să ajungă repede la probe integrate.</p>
<h3>Când merită să separi două roluri</h3>
<ul>
<li>Dacă atelierul așteaptă să iasă desenele, stabilește o revizie eliberată pentru fabricație. Separarea CAD–atelier devine utilă când ambele au suficientă muncă independentă și pot verifica împreună piesa fabricată.</li>
<li>Dacă programatorii pierd timp reconstruind configurația după fiecare cablare, desemnează un responsabil de electronică și o singură hartă a porturilor. Decide după câteva sprinturi dacă e suficient un rol sau e justificat un departament.</li>
<li>Dacă un singur elev poate depana autonomia, bateria sau un anumit mecanism, pune un coleg să repete verificarea și să actualizeze fișa. Ai o rezervă reală când acel coleg poate face proba fără ajutorul titularului.</li>
<li>Dacă doi coordonatori pot bloca aceeași schimbare, scrie cine decide rezultatul, cine execută și cine validează. Membrii care vor folosi sistemul trebuie să dea feedback înainte de aprobarea lui.</li>
</ul>
<p><strong>Exercițiu.</strong> O echipă are șase elevi și trebuie să aducă la următorul meet un robot care circulă fiabil și efectuează o sarcină de joc. Alegeți trei grupe, apoi distribuiți CAD, montaj, electronică, software, driving și logistică. Scrieți lângă fiecare cine execută, cine poate prelua și ce dovadă verificați vineri. Dacă adăugați trei membri, identificați blocajul pe care îl rezolvă o separare a rolurilor și ce informație trebuie predată între grupe.</p>
<p><a href="https://natie.ro/api/files/public/10">Nație Prin Educație · Structura Echipei FTC</a> · <a href="https://www.firstinspires.org/resources/library/ftc/team-management-resources">FIRST · resurse pentru management</a> · <a href="https://ftcprogrammingatlas.com/node/999585">Atlas · exemplu de predare tehnică între departamente</a></p>

<h3>Cum urmărești munca săptămânală</h3>$atlas_html$),
    (999585::bigint, 6::bigint, 'ab12461360670a676d6984bc49347131', '4555573cb1b5e79e1943efbc1d5673fc', $atlas_html$<h2>14. Inspection mindset</h2>$atlas_html$, $atlas_html$<h3>Ce predai între CAD, atelier, electronică și software</h3>
<p>Imaginează-ți că echipa schimbă tamburul unui lift de la o rază efectivă de 12 mm la 15 mm. Dacă tamburul păstrează o rază efectivă constantă, o rotație trage aproximativ 75,4 mm de cablu în prima versiune și 94,2 mm în a doua. Rezultă aproximativ 25% mai multă cursă per rotație și, la aceeași forță pe cablu, 25% mai mult cuplu la tambur. Straturile de cablu, alunecarea și jocul pot schimba măsurătorile. De aceea noua rază trebuie să ajungă în CAD, în fișa mecanismului și în calibrarea din cod.</p>
<table><thead><tr><th>Cine</th><th>Ce verifică înainte de predare</th><th>Dovada</th></tr></thead><tbody>
<tr><td>CAD</td><td>Revizia tamburului, prinderile, cursa și spațiul cablurilor în toate pozițiile. Confirmă că schimbarea încape pe robot cu mecanismele vecine.</td><td>Link la ansamblul cu revizie, cote, cursă propusă și piesele înlocuite.</td></tr>
<tr><td>Asamblare</td><td>Ce piesă a intrat fizic pe robot, câtă cursă există în realitate, cât joc are ansamblul și ce s-a modificat față de desen.</td><td>Revizia montată, cursa măsurată în mm și observații despre aliniere sau blocaje.</td></tr>
<tr><td>Electronică</td><td>Porturile motorului, encoderului și senzorului de reper. Urmărește traseul cablurilor pe toată cursa și accesul la conectori.</td><td>Harta de porturi cu revizie și un test în care starea senzorului este schimbată fizic și observată în telemetrie.</td></tr>
<tr><td>Software</td><td>Recalibrează conversia dintre ticks și mm, sensul și limitele de mișcare după măsurătorile reale. Verifică din nou erorile de poziție, comportamentul la sens invers și la oprire.</td><td>Versiunea testată împreună cu revizia mecanică, valorile măsurate și pragurile folosite.</td></tr>
<tr><td>Integrare și driving</td><td>Execută aceeași serie de probe înainte și după schimbare. Decide împreună dacă mecanismul câștigă timp, precizie sau fiabilitate în sarcina de joc.</td><td>Rezultate pe ambele versiuni, blocaje rămase și decizia de păstrare sau revenire.</td></tr>
</tbody></table>
<p>Pentru probă, alegeți înainte câte încercări faceți și ce înseamnă reușita. De exemplu, măsurați dacă liftul ajunge de zece ori la aceeași înălțime fără să atingă capătul mecanic și dacă driverul poate folosi comanda în condițiile planificate. Notați alături versiunea CAD, componenta montată, configurația hub-ului și revizia de cod. Dacă poziția din telemetrie diferă de ruletă, comparați mai întâi modelul de conversie cu cursa observată.</p>
<p><a href="https://ftcprogrammingatlas.com/node/999030">Atlas · roluri și modele de echipă</a> · <a href="https://ftcprogrammingatlas.com/node/999586">Atlas · predarea către driver</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/robot_building/wiring_guide/wiring-guide.html">FIRST · Robot Wiring Guide</a></p>

<h2>14. Inspection mindset</h2>$atlas_html$)
    ) as lessons(public_id, team_node_id, global_md5, team_md5, anchor, section)
    order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id = 'ftc-main' and id = item.public_id and content_format = 'html'
      for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id = 'ftc-main' and team_id = 1 and id = item.team_node_id
        and source_public_node_id = item.public_id and content_format = 'html'
      for update;

    if md5(global_body) is distinct from item.global_md5
        or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since the department revision snapshot', item.public_id;
    end if;
    if cardinality(string_to_array(global_body, item.anchor)) <> 2
        or cardinality(string_to_array(team_body, item.anchor)) <> 2 then
      raise exception 'Expected one insertion point in each version of lesson %', item.public_id;
    end if;

    team_section := replace(item.section, 'https://ftcprogrammingatlas.com/node/999030"', 'https://ftcprogrammingatlas.com/#team-1-node-4"');
    team_section := replace(team_section, 'https://ftcprogrammingatlas.com/node/999585"', 'https://ftcprogrammingatlas.com/#team-1-node-6"');
    team_section := replace(team_section, 'https://ftcprogrammingatlas.com/node/999586"', 'https://ftcprogrammingatlas.com/#team-1-node-7"');

    update public.atlas_nodes
      set content = replace(global_body, item.anchor, item.section)
      where project_id = 'ftc-main' and id = item.public_id;
    update public.atlas_team_nodes
      set content = replace(team_body, item.anchor, team_section),
          source_snapshot = public.atlas_public_source_snapshot('ftc-main', item.public_id)
      where project_id = 'ftc-main' and team_id = 1 and id = item.team_node_id;
  end loop;
end
$apply$;

commit;

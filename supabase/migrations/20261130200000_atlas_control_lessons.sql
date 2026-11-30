-- FTC Programming Atlas: repair and expand the estimation, control and SLAM lessons.
-- Update the published lessons and their InfotronX #19119 counterparts in place.
-- The project and team identifiers match the existing publication mapping.
begin;

do $revision$
declare
  row_data record;
  current_node record;
  revised text;
  expected_embed text;
  block_pattern text;
  snippet_id bigint;
begin
  for current_node in
    select id, id as global_id, false as team_scope, content
    from public.atlas_nodes
    where project_id = 'ftc-main' and content_format = 'html'
    union all
    select id, source_public_node_id, true, content
    from public.atlas_team_nodes
    where project_id = 'ftc-main' and team_id = 1 and content_format = 'html'
  loop
    revised := regexp_replace(current_node.content, $lesson$<h2>Media de la InfotronX de adăugat</h2>[[:space:]]*<p>[^<]*</p>$lesson$, '', 'g');

    for row_data in select * from (values
    ($lesson$Ilustrație WPILib, nu măsurare InfotronX.$lesson$, $lesson$Ilustrație WPILib.$lesson$),
    ($lesson$ Fotografia este o referință FIRST, nu o fotografie a robotului InfotronX.$lesson$, $lesson$$lesson$),
    ($lesson$Sunt valorile unui desen de ghid, nu măsurători InfotronX.$lesson$, $lesson$Dimensiunile provin din exemplul geometric al ghidului.$lesson$),
    ($lesson$Nu este fotografia robotului InfotronX și nu furnizează offset-urile voastre.$lesson$, $lesson$Măsoară offset-urile în configurația fizică a robotului.$lesson$),
    ($lesson$Nu este montajul InfotronX. $lesson$, $lesson$$lesson$),
    ($lesson$Titlul și autorul sunt confirmate; „30x” este afirmația din titlul autorului, nu un rezultat InfotronX.$lesson$, $lesson$„30x” este afirmația din titlul videoclipului.$lesson$),
    ($lesson$Fără măsurători reale nu putem declara pragurile validate pe InfotronX.$lesson$, $lesson$Validează pragurile pe date colectate cu mecanismul încărcat.$lesson$),
    ($lesson$axele sunt Time/Value fără unități FTC, nu măsurări InfotronX.$lesson$, $lesson$axele sunt timp și amplitudine în unități generice.$lesson$),
    ($lesson$FRAGMENT — ID de exemplu, nu calibrare InfotronX măsurată.$lesson$, $lesson$ID de exemplu pentru legarea fișierelor unei rulări.$lesson$),
    ($lesson$ Lecțiile extinse de calcul diferențial/integral rămân în backlog-ul de matematică.$lesson$, $lesson$$lesson$),
    ($lesson$Titlu și autor verificate prin YouTube oEmbed; nu este un test pe robotul InfotronX.$lesson$, $lesson$$lesson$),
    ($lesson$Introducere conceptuală oficială; nu este integrare FTC sau test pe robotul InfotronX. Titlu și autor verificate prin YouTube oEmbed.$lesson$, $lesson$Introducere în conceptele metodei.$lesson$),
    ($lesson$ Nu sunt coeficienți măsurați pe InfotronX.$lesson$, $lesson$$lesson$),
    ($lesson$Aceste valori ilustrează matematica, nu sunt un tuning InfotronX.$lesson$, $lesson$Aceste valori sunt date sintetice pentru calcul.$lesson$),
    ($lesson$ Nodurile independente de matematică/fizică rămân în backlog; aici folosim numai teoria necesară exemplului și declarăm limitele.$lesson$, $lesson$$lesson$),
    ($lesson$Întrebarea utilă pentru InfotronX este: ce nu poate estima suficient de bine sistemul actual și ce informație nouă aduce SLAM?$lesson$, $lesson$Ce nu poate estima suficient de bine sistemul actual? Ce informație nouă ar aduce SLAM?$lesson$),
    ($lesson$Codul PlanarModel oferă numai modelul și Jacobian-ul testabile; pseudocodul explică estimatorul complet. Nu pretindem că acest helper este un EKF complet cu istoric, solver matricial și integrare hardware.$lesson$, $lesson$PlanarModel calculează predicția și Jacobianul. Estimatorul complet mai are nevoie de observații sincronizate, operații matriciale și istoricul intrărilor.$lesson$),
    ($lesson$<h2>Media recomandată</h2>$lesson$, $lesson$<h2>Exemplu video de reglare pe flywheel</h2>$lesson$),
    ($lesson$Pentru poză/captură de la voi: un singur grafic cu target și measured, axe în secunde/ticks/s, apoi raw/applied și tensiunea pe alte axe.$lesson$, $lesson$Compară pe același grafic ținta și viteza măsurată, în ticks/s în funcție de timp. Pe panouri aliniate în timp, urmărește comanda cerută, comanda aplicată și tensiunea.$lesson$),
    ($lesson$De la voi: video scurt al colectării normale și al unei recuperări controlate, sincronizat cu state/retries/current/velocity/applied. Fără măsurători reale nu putem declara pragurile validate pe InfotronX.$lesson$, $lesson$Compară o colectare normală cu o recuperare controlată sincronizând filmarea cu starea, numărul de încercări, curentul, viteza și comanda aplicată. Diferențele dintre rulări te ajută să verifici pragurile mecanismului încărcat.$lesson$),
    ($lesson$De la voi: fotografie cu numele porturilor, tipul motorului și traseul alimentării; un CSV voltage/velocity/current cu timestamp-uri și durata citirii. Nu inventăm curbe pentru robotul vostru.$lesson$, $lesson$Înregistrează tensiunea, viteza și curentul împreună cu momentul și durata citirii. Notează porturile și tipul motorului pentru a putea repeta proba în aceeași configurație.$lesson$),
    ($lesson$De la voi: video cu zona senzorului, polaritate obiect prezent/absent, minimum 20–50 de treceri și CSV cu timestamp-uri. Dwell-ul și eroarea temporală provin din acest montaj, nu dintr-o valoare generică de pe internet.$lesson$, $lesson$Testează întâi polaritatea cu senzorul liber și acoperit. Apoi măsoară cât timp rămâne activ semnalul în 20–50 de treceri. Compară durata cu perioada buclei pentru a estima riscul de a rata un eveniment.$lesson$),
    ($lesson$dacă |a|<1 și Q mic$lesson$, $lesson$dacă \(|a|&lt;1\) și Q este mic$lesson$),
    ($lesson$\[A_d=\begin{bmatrix}1&amp;\Delta t\\0&amp;1\end{bmatrix},\qquad B_d=\begin{bmatrix}\frac12\Delta t^2\\\Delta t\end{bmatrix}\] sunt deja discrete.$lesson$, $lesson$Cele două matrice de mai jos sunt deja discrete.</p><p>\[A_d=\begin{bmatrix}1&amp;\Delta t\\0&amp;1\end{bmatrix}\]</p><p>\[B_d=\begin{bmatrix}\frac12\Delta t^2\\\Delta t\end{bmatrix}\]</p><p>$lesson$),
    ($lesson$<h2>Media proprie</h2><p>Capturi Auto și TeleOp cu același frame, unități, timestamp/age și pose source; video al tranziției care arată dacă robotul a fost mișcat. Întrebare: un snapshot vechi de 1 s este sigur dacă cineva a împins robotul 20 cm? Nu; freshness temporală nu este aceeași cu validitate geometrică.</p>$lesson$, $lesson$<h2>Verifică transferul de poziție</h2><p>Compară poziția, unitățile și timpul capturii în Auto și TeleOp. Dacă robotul a fost împins 20 cm după salvare, poziția rămâne invalidă chiar dacă snapshot-ul are doar o secundă.</p>$lesson$),
    ($lesson$<h2>Media proprie</h2><p>Un screenshot Dashboard cu command, raw TPS, V și A etichetate și un CSV din aceeași rulare. Adaugă config ID și RunMode în captură. Un tabel cu mean și variația pe fiecare platou este mai util decât o singură valoare citită din ochi.</p>$lesson$, $lesson$<h2>Ce se vede în log?</h2><p>Înregistrează comanda, viteza brută, tensiunea și curentul din aceeași rulare. Calculează media și variația vitezei pe fiecare platou după ce răspunsul s-a stabilizat.</p>$lesson$),
    ($lesson$<h2>Media proprie</h2><p>Graficul ideal are verticale pentru feed-start, contact/beam și confirmare, două curbe de viteză și benzile READY. Etichetează unitățile. Un clip în slow-motion arată dacă feeder-ul și minimumul corespund aceleiași bile.</p>$lesson$, $lesson$<h2>Leagă scăderea vitezei de o lansare</h2><p>Pe același ax temporal marchează pornirea alimentării, confirmarea senzorului și minimul fiecărei viteze. Dacă cele două minime apar în lansări diferite, compararea lor măsoară altceva decât efectul aceleiași bile.</p>$lesson$),
    ($lesson$<h2>Media proprie și verificare</h2><p>Un clip DS/Dashboard cu banda de intrare, banda de ieșire și indicatorul READY explică mai mult decât un LED izolat. Întrebare: dacă top rămâne în banda largă, dar nu în cea strictă, înainte de prima confirmare a perechii, ar trebui să fie READY? În definiția de aici, nu.</p>$lesson$, $lesson$<h2>Exercițiu. Când intră sistemul în READY?</h2><p>Dacă unul dintre motoare intră doar în banda largă înainte de prima confirmare a perechii, READY rămâne dezactivat. Banda strictă permite intrarea în READY, iar banda largă decide când se pierde o stare READY deja obținută.</p>$lesson$),
    ($lesson$<h2>Media proprie</h2><p>Video lateral care include ieșirea și separarea bilelor, sincronizat cu timeline-ul stărilor. Adaugă punctul unde este beam-ul: schimbarea poziției senzorului schimbă sensul metricii. Întrebare: de ce o ieșire confirmată nu garantează o țintă lovită?</p>$lesson$, $lesson$<h2>Ce confirmă senzorul de trecere?</h2><p>Un senzor la ieșire confirmă trecerea bilei prin fascicul. Pentru a măsura precizia lansării, notează separat dacă bila a ajuns în țintă și corelează evenimentul cu aceeași lansare din log.</p>$lesson$),
    ($lesson$<h2>Media proprie</h2><p>Grafice suprapuse target/raw/output pentru fiecare controller și un tabel per-shot. Forma dreptunghiulară a comenzii bang-bang este așteptată; ce contează este dacă viteza și lansările rămân acceptabile. Nu presupune că un controller neliniar este automat mai rapid.</p>$lesson$, $lesson$<h2>Cum compari două răspunsuri?</h2><p>Suprapune viteza țintă, viteza măsurată și comanda pentru aceleași lansări. La bang-bang, comanda poate avea segmente dreptunghiulare. Măsoară cât durează revenirea în banda de viteză și variația duratei de la o lansare la alta.</p>$lesson$),
    ($lesson$<h2>Media care merită adăugată</h2><p>Fotografie laterală cu rigla în același plan cu gap-ul; fotografie de sus a intrării; clip fix cu hood-ul și opritorul vizibile. Adaugă dimensiuni și config ID, nu doar o imagine frumoasă. În resursa REV de mai jos, distanța de 115 mm este între centrele ansamblului lor; nu este gap universal de 115 mm și nu este recomandare pentru robotul vostru.</p>$lesson$, $lesson$<h2>Măsoară deschiderea mecanismului</h2><p>Ține rigla în planul deschiderii când faci o măsurare din lateral. În exemplul REV din surse, 115 mm este distanța dintre centrele ansamblului și descrie o altă dimensiune decât spațiul liber dintre suprafețe.</p>$lesson$),
    ($lesson$<h2>Media proprie</h2><p>Un grafic cu raw plus trei τ, pe o singură lansare, cu target și marker vertical. Nu îl netezi încă o dată în programul de plotare. Întrebare: de ce o curbă mai frumoasă poate duce la un READY mai puțin corect?</p>$lesson$, $lesson$<h2>Exercițiu. Cât întârzie semnalul filtrat?</h2><p>Din aceeași lansare, compară viteza brută cu trei ieșiri filtrate folosind constante de timp diferite. Marchează când fiecare curbă revine în banda READY. Un filtru mai lent poate amâna confirmarea sau poate ascunde o scădere scurtă.</p>$lesson$),
    ($lesson$<h2>Media proprie</h2><p>Două grafice aliniate: unul pentru target step, unul pentru shot la target constant. Un al treilea panou cu termenul D face diferența vizibilă. Valorile de mai sus sunt exerciții numerice, nu recomandări de gains pentru shooter.</p>$lesson$, $lesson$<h2>Compară o schimbare de țintă cu o lansare</h2><p>Separă două probe. În prima schimbi ținta fără lansare. În a doua păstrezi ținta și lansezi. Urmărește termenul derivativ în ambele probe ca să distingi răspunsul la o comandă de răspunsul la o perturbație fizică.</p>$lesson$),
    ($lesson$<h2>Ce media să pui aici</h2><p>O filmare fixă de lateral pentru feeder/contact, una a țintei, screenshot cu raw top/bottom + READY și fișierul CSV final. Un screenshot fără unități sau fără config ID nu permite reproducerea. Publică rezultatele reale cu numărul probelor, nu un procent rotunjit din patru bile.</p>$lesson$, $lesson$<h2>Ce trebuie să conțină rezultatul?</h2><p>Leagă fiecare lansare din log de configurația activă și de rezultatul la țintă. Raportează numărul de reușite și numărul total de probe împreună cu unitățile și configurația mecanică.</p>$lesson$),
    ($lesson$<h2>Media proprie</h2><p>Fotografie de sus cu săgeți +forward/+left și numele fiecărei roți; screenshot al aceluiași pose în două cadre, cu originea desenată. Diagrama Pedro din sursa de mai jos ajută la orientare, dar nu înlocuiește frame-ul declarat în proiectul vostru.</p>$lesson$, $lesson$<h2>Verifică semnul axelor pe robot</h2><p>Mișcă robotul înainte și apoi la stânga, în probe separate. Notează ce coordonată crește în fiecare probă și repetă cu robotul rotit la 90°. Schimbarea sensului în cadrul terenului dezvăluie unde trebuie aplicată rotația.</p>$lesson$)
    ) as edits(previous, replacement)
    loop
      revised := replace(revised, row_data.previous, row_data.replacement);
    end loop;

    for row_data in select * from (values
    (999552, 2108, 537, $lesson$State vector conceptual$lesson$, $lesson$<h3>Ce păstrăm într-o stare de robot?</h3><p>Pentru un robot care se deplasează în plan, poți păstra poziția, orientarea și viteza. Encoderul raportează rotații, din care modelul obține o deplasare. Camera poate furniza o poziție absolută dacă observă un reper cu poziție cunoscută. Decide ce este stare și ce este observație după ce alegi modelul și întrebi ce poate măsura fiecare senzor.</p>$lesson$),
    (999552, 2248, 677, $lesson$Estimator vocabulary$lesson$, $lesson$$lesson$),
    (999555, 2111, 540, $lesson$EKF pipeline$lesson$, $lesson$<h3>Actualizarea covarianței, după măsurare</h3><p>Definim \(M=I-KH\). Forma Joseph adună covarianța de predicție rămasă după corecție și contribuția zgomotului din măsurare.</p><p>\[P^+=MP^-M^\mathsf{T}+KRK^\mathsf{T}\]</p><p>Identitatea \(I\) are dimensiunea stării. Dacă actualizezi doar poziția cu un senzor scalar, \(H\) are o singură linie, \(K\) o singură coloană, iar \(P^+\) rămâne o matrice pătrată pentru întreaga stare.</p>$lesson$),
    (999555, 2253, 682, $lesson$EKF pipeline pseudocode$lesson$, $lesson$<h3>Cum se citește matricea Jacobiană?</h3><p>Prima coloană răspunde la întrebarea „ce se schimbă dacă modific doar X?”. A doua face același lucru pentru Y, iar a treia pentru heading. Notăm cu \(f_\theta\) și \(g_\theta\) cele două derivate calculate mai sus.</p><p>\[F=\begin{bmatrix}1&amp;0&amp;f_\theta\\0&amp;1&amp;g_\theta\\0&amp;0&amp;1\end{bmatrix}\]</p><p>Departe de tăietura de reprezentare a unghiului, derivata heading-ului prezis față de heading-ul actual este 1. În jurul tăieturii de la ±π, comparația numerică trebuie făcută folosind diferența pe arcul scurt.</p>$lesson$),
    (999556, 2112, 541, $lesson$Innovation gate conceptual$lesson$, $lesson$$lesson$),
    (999556, 2254, 683, $lesson$Mahalanobis gate pseudocode$lesson$, $lesson$$lesson$),
    (999557, 2113, 542, $lesson$State-space mental model$lesson$, $lesson$$lesson$),
    (999557, 2255, 684, $lesson$State-space dimensions mental map$lesson$, $lesson$<h3>Dimensiunile vin din ce intră și ce iese</h3><p>Cu \(n\) stări, \(m\) intrări și \(p\) ieșiri, o matrice are câte o coloană pentru fiecare componentă care intră în produs și câte o linie pentru fiecare componentă rezultată.</p><table><thead><tr><th>Matrice și dimensiune</th><th>Transformă</th></tr></thead><tbody><tr><td>A \(n\times n\)</td><td>Starea în contribuția la evoluție</td></tr><tr><td>B \(n\times m\)</td><td>Comanda în contribuția la evoluție</td></tr><tr><td>C \(p\times n\)</td><td>Starea în ieșire</td></tr><tr><td>D \(p\times m\)</td><td>Comanda direct în ieșire</td></tr></tbody></table>$lesson$),
    (999558, 2114, 543, $lesson$LQR concept$lesson$, $lesson$$lesson$),
    (999558, 2256, 685, $lesson$LQR control law$lesson$, $lesson$$lesson$),
    (999559, 2115, 544, $lesson$MPC loop conceptual$lesson$, $lesson$<h3>Cum calculăm costul unei secvențe?</h3>
<p>Scriem \(u_0,u_1,u_2\) pentru comenzi și \(x_1,x_2,x_3\) pentru pozițiile prezise după ele. Costul fiecărui pas folosește poziția de la sfârșitul pasului.</p>
<p>\[J_{\text{pași}}=\sum_{i=0}^{2}\bigl[(x_{i+1}-r)^2+0{,}01u_i^2\bigr]\]</p>
<p>La final adăugăm \(4(x_3-r)^2\), ca ultima poziție prezisă să conteze mai mult. În cod, un candidat care iese din intervalul permis este abandonat chiar dacă ar ajunge apoi la țintă.</p>$lesson$),
    (999559, 2257, 686, $lesson$MPC control loop pseudocode$lesson$, $lesson$<h3>Ce face bucla cu răspunsul solverului?</h3><ol><li>Salvează estimarea folosită, timpul ei și identificatorul sesiunii înainte de a cere rezolvarea.</li><li>Când rezultatul revine, verifică dacă aparține sesiunii active, dacă estimarea are încă vârsta permisă și dacă starea actuală a rămas suficient de aproape de cea folosită în calcul.</li><li>Dacă statusul este OK, comanda este finită și se încadrează în limitele actuale, aplică prima comandă prin controlerul mecanismului. La TIMEOUT, INFEASIBLE sau o verificare eșuată, treci la comportamentul de rezervă.</li></ol><p>Exemplul Java din lecție rezolvă problema discretă și raportează status. Verificările de sesiune și de stare aparțin buclei care primește rezultatul, mai ales dacă solverul rulează separat.</p>$lesson$),
    (999560, 2258, 687, $lesson$Identification CSV schema$lesson$, $lesson$$lesson$),
    (999561, 2117, 546, $lesson$Escalation rule$lesson$, $lesson$$lesson$),
    (999561, 2260, 689, $lesson$Controller selection rubric$lesson$, $lesson$$lesson$),
    (999562, 2118, 547, $lesson$Problem classification$lesson$, $lesson$$lesson$),
    (999562, 2261, 690, $lesson$Problem classifier$lesson$, $lesson$$lesson$),
    (999563, 2119, 548, $lesson$Association gate$lesson$, $lesson$$lesson$),
    (999563, 2262, 691, $lesson$Association pseudocode$lesson$, $lesson$$lesson$),
    (999564, 2120, 549, $lesson$Pose graph mental model$lesson$, $lesson$$lesson$),
    (999564, 2263, 692, $lesson$Pose graph sketch$lesson$, $lesson$$lesson$),
    (999565, 2121, 550, $lesson$FTC SLAM go/no-go$lesson$, $lesson$$lesson$),
    (999565, 2264, 693, $lesson$SLAM go/no-go checklist$lesson$, $lesson$$lesson$)
    ) as snippets(global_node, global_snippet, team_snippet, title, replacement)
    where global_node = current_node.global_id
    loop
      snippet_id := case when current_node.team_scope then row_data.team_snippet else row_data.global_snippet end;
      expected_embed := format('<div data-atlas-embed="code" data-atlas-id="%s" contenteditable="false"></div>', snippet_id);
      if strpos(revised, expected_embed) > 0 then
        block_pattern := '<h3>[^<]*</h3>[[:space:]]*<p>[^<]*</p>[[:space:]]*' || expected_embed;
        if revised !~ block_pattern then
          raise exception 'Unexpected markup for a replaced snippet % in node %', snippet_id, current_node.id;
        end if;
        -- Insert the replacement literally so TeX backslashes survive.
        revised := replace(revised, substring(revised from block_pattern), row_data.replacement);
        if current_node.team_scope then
          delete from public.atlas_team_node_code_snippets
          where project_id = 'ftc-main' and team_id = 1 and node_id = current_node.id
            and id = snippet_id and title = row_data.title and language = 'text';
        else
          delete from public.atlas_node_code_snippets
          where project_id = 'ftc-main' and node_id = current_node.id
            and id = snippet_id and title = row_data.title and language = 'text';
        end if;
        if not found then
          raise exception 'Replaced snippet % no longer matches its published lesson', snippet_id;
        end if;
      end if;
    end loop;

    for row_data in select * from (values
    (999552, $lesson$<h2>Exemplu. Din două citiri estimăm viteza</h2>
<p>Un lift trece de la 20 cm la 24 cm în 0,1 s. Viteza medie este 40 cm/s. Dacă ultima citire are o eroare de +1 cm, viteza calculată sare la 50 cm/s. Aceeași eroare aplicată ambelor citiri deplasează pozițiile cu 1 cm, dar dispare din diferență. Semnul și legătura dintre erorile probelor contează când transformăm poziția în viteză.</p>
<p>În modelul cu viteză constantă, aceste două citiri ajung ca să determinăm poziția și viteza. Dacă mecanismul accelerează între citiri, diferența oferă viteza medie pe interval. La finalul intervalului viteza instantanee poate fi diferită. Un estimator trebuie să includă această diferență în model sau în incertitudinea de proces.</p>$lesson$),
    (999553, $lesson$<h2>Exemplu. Trei observații după o derivă</h2>
<p>Robotul stă pe loc. Predicția arată 30°, iar un reper absolut indică 20°. Cu \(\beta=0{,}2\), prima corecție elimină 2° din diferența de 10°. Dacă gyro-ul indică exact zero și vin încă două observații noi de 20°, estimarea evoluează astfel.</p>
<table><thead><tr><th>Observația</th><th>Predicția</th><th>Corecția</th><th>Rezultatul</th></tr></thead><tbody><tr><td>1</td><td>30°</td><td>−2°</td><td>28°</td></tr><tr><td>2</td><td>28°</td><td>−1,6°</td><td>26,4°</td></tr><tr><td>3</td><td>26,4°</td><td>−1,28°</td><td>25,12°</td></tr></tbody></table>
<p>După fiecare observație rămân 80% din eroarea anterioară. Dacă singurul cadru al camerei ajunge de trei ori în OpMode, corecția trebuie să se oprească la 28°. Celelalte două treceri prin loop nu aduc informație nouă.</p>$lesson$),
    (999554, $lesson$<h2>Continuarea calculului. Ce se întâmplă când lipsește o probă?</h2>
<p>După calculul din tabel avem 11,11 cm și o varianță de 2,22 cm². Considerăm două intervale cu increment zero și câte 1 cm² incertitudine adăugată de model. Dacă senzorul tace în ambele intervale, estimarea rămâne 11,11 cm, iar varianța ajunge la 4,22 cm².</p>
<p>La revenirea senzorului cu 12 cm și varianță de 4 cm², gain-ul este \(K=4{,}22/(4{,}22+4)\approx0{,}514\). Corecția adaugă aproximativ 0,46 cm, deci rezultatul este 11,57 cm. Între timp, incertitudinea predicției a crescut, iar observația nouă primește mai multă greutate decât ar fi primit imediat după corecția anterioară.</p>$lesson$),
    (999555, $lesson$<h2>Exemplu. O măsurare pe Y poate corecta și heading-ul</h2>
<p>Robotul estimează că are heading zero și merge înainte. În acest caz, o eroare inițială pozitivă de heading duce și la o eroare pozitivă a poziției Y prezise. Jacobianul transferă această legătură în covarianța predicției.</p>
<p>Presupunem că blocul Y–heading al lui \(P^-\) are varianța pe Y de 0,01 m² și covarianța dintre heading și Y de 0,004 rad·m. Dacă măsurăm doar Y, cu varianța 0,01 m², obținem \(S=0{,}02\,\mathrm{m}^2\). Pentru o inovație de +0,10 m, corecția pe Y este +0,05 m, iar cea de heading este \((0{,}004/0{,}02)\cdot0{,}10=0{,}02\,\mathrm{rad}\), adică aproximativ 1,15°.</p>
<p>Când covarianța încrucișată este zero, aceeași măsurare actualizează Y și lasă heading-ul neschimbat în acel pas. Citirea directă și informația dedusă din model au astfel roluri diferite.</p>$lesson$),
    (999556, $lesson$<h2>Exemplu. Un tag întârziat cu 120 ms</h2>
<p>La captură, odometria estimează 1,00 m pe axa X. Când ajunge cadrul, odometria arată deja 1,12 m. Camera raportează 1,02 m, măsurată la captură. Dacă o compari cu prezentul, reziduul pare −10 cm. Dacă o compari cu predicția de la captură, reziduul este +2 cm. Semnul aparent al corecției se inversează.</p>
<p>Cu varianța inovației de 16 cm², cele două comparații dau \(d^2=6{,}25\), respectiv \(d^2=0{,}25\). Aplică testul la captură, folosește corecția rezultată la acel moment și propagă din nou mișcarea până în prezent. Un buffer de poziții singur poate furniza comparația temporală. Pentru reluarea unui filtru complet trebuie păstrate și intrările și covarianțele relevante.</p>$lesson$),
    (999557, $lesson$<h2>Exemplu. Cum află encoderul viteza unui lift?</h2>
<p>Encoderul furnizează poziția. În două măsurări consecutive vedem 0,20 m și 0,235 m, cu \(\Delta t=0{,}1\,\mathrm s\) și accelerația cunoscută de 1 m/s². Din deplasare scădem contribuția accelerației, adică 0,005 m. Rămân 0,030 m, iar împărțirea la 0,1 s dă viteza inițială de 0,30 m/s. Asta face viteza observabilă în modelul ideal.</p>
<p>Dacă măsori doar viteza, două lifturi care pornesc la înălțimi diferite pot avea exact aceeași serie de viteze. Diferența de poziție inițială rămâne ascunsă. O referință de poziție, cum ar fi un senzor de homing, furnizează informația lipsă.</p>$lesson$),
    (999558, $lesson$<h2>De unde vine ecuația Riccati în exemplul scalar?</h2>
<p>Când starea curentă este \(x\), costul din pasul actual este \(x^2+u^2\). Presupunem că suma minimă a costurilor viitoare, când pornim din starea \(x+u\), este \(P(x+u)^2\). Alegem <em>u</em> pentru a minimiza suma celor trei termeni.</p>
<p>\[\frac{\mathrm d}{\mathrm d u}\bigl[x^2+u^2+P(x+u)^2\bigr]=2u+2P(x+u)\]</p>
<p>Egalând cu zero obținem \(u=-Px/(1+P)\). Înlocuim această comandă în cost și obținem \((1+P-P^2/(1+P))x^2\). Deoarece orizontul este infinit, costul minim văzut de la pasul actual are din nou coeficientul \(P\). Egalitatea coeficienților produce ecuația folosită mai sus.</p>$lesson$),
    (999559, $lesson$<h2>Exemplu. Planul se schimbă după o perturbare</h2>
<p>Din 0,20 m către 0,50 m, modelul alege secvența [1, 1, 1] și prezice 0,30 m după prima comandă. La următoarea măsurare găsește 0,47 m. Recalculăm din 0,47 m. Cu [0, 0, 0], cele trei erori sunt de 0,03 m, iar cu ponderea terminală costul este \(7\cdot0{,}03^2=0{,}0063\). Orice comandă nenulă are singură cost de cel puțin 0,01. Așadar noul optim începe cu 0, deși a doua comandă din planul vechi era +1.</p>$lesson$),
    (999560, $lesson$<h2>Exemplu. Model bun la fit, eroare pe o rulare nouă</h2>
<p>Într-o rulare separată, modelul de mai sus prezice 0,65 V la 15 rad/s și 0,95 V la 25 rad/s. Logul arată că au fost necesari 0,75 V și 1,05 V. Ambele reziduuri, măsurat minus prezis, sunt +0,10 V. În aceste două puncte modelul subestimează efortul cu aceeași valoare.</p>
<p>O diferență aproape constantă sugerează un termen constant insuficient. O diferență care crește cu viteza sugerează o pantă greșită. Două puncte sunt suficiente pentru observația din exemplu. Pentru a identifica o cauză fizică ai nevoie de rulări repetate și de condiții controlate, inclusiv sarcina și sensul de rotație.</p>$lesson$),
    (999561, $lesson$<h2>Exemplu. De ce eroarea medie nu alege controllerul</h2>
<p>Două teste folosesc același lift și aceeași limită de 60 cm. Controllerul A are eroare medie absolută de 0,5 cm, dar într-o probă ajunge la 61 cm. Controllerul B are eroare medie de 0,8 cm și o poziție maximă de 59,5 cm. Cu o limită obligatorie de 60 cm, A eșuează chiar dacă urmărește mai precis în medie.</p>
<p>Dacă ambele variante respectă limitele și timpul de răspuns, compară variația de la o probă la alta și costul de calcul. Notează și durata petrecută în saturație. Un controller care cere continuu mai mult decât poate livra actuatorul va răspunde diferit pe robot față de model.</p>$lesson$),
    (999562, $lesson$<h2>Exemplu. Aceeași observație, două întrebări</h2>
<p>Robotul este orientat pe +X și vede un reper la 2 m în față și 1 m în stânga. Dacă reperul este măsurat în hartă la (5,4), scazi vectorul observației și obții robotul la (3,3). Asta este localizare pentru orientare cunoscută.</p>
<p>Dacă robotul este deja localizat la (3,3), aduni vectorul observației și obții reperul la (5,4). Asta este cartografiere. Dacă ambele poziții sunt necunoscute, (3,3) și (5,4) se potrivesc la fel de bine ca (0,0) și (2,1). Observația fixează relația dintre cele două poziții. O ancoră sau alegerea unui reper global fixează originea.</p>$lesson$),
    (999563, $lesson$<h2>Exemplu. A doua detecție rezolvă o ambiguitate a primei</h2>
<p>Într-un cadru, observația A se potrivește aproape la fel de bine cu reperele 1 și 2. Observația B se potrivește numai cu reperul 1. Dacă reperele sunt distincte, fiecare apare cel mult o dată, iar geometria ansamblului este coerentă, atribuirea B → 1 lasă pentru A candidatul 2. Rezolvarea împreună folosește o informație pe care scorul individual al lui A nu o vede.</p>
<p>Când B lipsește sau este nevalidă, A rămâne ambiguă. Când un algoritm acceptă numai perechile cu scor mic, trebuie să poată lăsa o observație neasociată. Forțarea unei perechi complete poate transforma o detecție falsă într-o corecție de hartă.</p>$lesson$),
    (999564, $lesson$<h2>Exemplu. Dacă reperul de la capăt este mai precis?</h2>
<p>Reluăm cele două măsurări de 1,10 m și măsurarea capătului la 2,00 m. Păstrăm varianțele odometriei la 0,01 m², dar varianța capătului devine 0,0025 m². Diferența de 0,20 m se distribuie proporțional cu varianțele: 0,0889 m pe fiecare segment odometric și 0,0222 m pe măsurarea independentă.</p>
<p>Rezultatul este aproximativ \(x_1=1{,}0111\,\mathrm m\) și \(x_2=2{,}0222\,\mathrm m\). Față de cazul cu ponderi egale, graful se apropie de capătul de 2,00 m pentru că măsurarea lui are varianța mai mică. Aceeași pondere mare poate deforma traseul dacă relația de închidere a buclei a fost asociată greșit.</p>$lesson$),
    (999565, $lesson$<h2>Exemplu. O evaluare cu cadre pierdute</h2>
<p>Testezi două metode pe aceleași 100 de momente. A produce estimări valide în 99 de momente, cu RMSE de 4 cm. B produce estimări în 70 de momente, cu RMSE de 3 cm. Cele 30 de momente lipsă coincid cu trecerea prin zona fără textură. Dacă raportezi numai RMSE pe estimările valide, pierzi tocmai informația despre zona dificilă.</p>
<p>Raportează eroarea pe momentele comune, acoperirea pentru fiecare metodă și durata celei mai lungi întreruperi. Pentru decizia de integrare, compară întreruperile cu timpul în care controlul poate continua în mod acceptabil cu odometria locală.</p>$lesson$)
    ) as expansions(global_node, lesson)
    where global_node = current_node.global_id
    loop
      if strpos(revised, split_part(row_data.lesson, '</h2>', 1)) = 0 then
        if strpos(revised, '<h2>Mini-lab pe robot</h2>') = 0 then
          raise exception 'Missing lab section in node %', current_node.id;
        end if;
        revised := replace(revised, '<h2>Mini-lab pe robot</h2>', row_data.lesson || '<h2>Mini-lab pe robot</h2>');
      end if;
    end loop;

    if revised is distinct from current_node.content then
      if current_node.team_scope then
        update public.atlas_team_nodes set content = revised, updated_at = now()
        where project_id = 'ftc-main' and team_id = 1 and id = current_node.id
          and content is not distinct from current_node.content;
      else
        update public.atlas_nodes set content = revised, updated_at = now()
        where project_id = 'ftc-main' and id = current_node.id
          and content is not distinct from current_node.content;
      end if;
      if not found then
        raise exception 'Node % was edited during the revision', current_node.id;
      end if;
    end if;
  end loop;
end;
$revision$;

commit;

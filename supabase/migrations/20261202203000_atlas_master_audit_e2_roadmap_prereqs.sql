-- Master audit E2/04. Integrate prerequisites in the existing roadmaps without replacing step IDs.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table roadmap_prereq_plan (
  global_id bigint primary key, team_roadmap_id bigint not null unique, title text not null,
  old_global_description text, old_team_description text, global_description text, team_description text,
  old_global_steps jsonb not null, old_team_steps jsonb not null
) on commit drop;

create temporary table roadmap_prereq_steps (
  global_id bigint not null, node_id bigint not null, team_node_id bigint not null,
  global_step_id bigint unique, team_step_id bigint unique, position integer not null,
  global_optional boolean not null, team_optional boolean not null, global_note text, team_note text,
  primary key (global_id, node_id), unique (global_id, position),
  check ((global_step_id is null) = (team_step_id is null))
) on commit drop;

insert into roadmap_prereq_plan values
  (97, 1, '00 — Parcurs recomandat Programming', 'InfotronX #19119 · Roadmap-ul scurt și practic pentru un programator nou . Urmează-l ca overview, apoi intră pe capitolele detaliate.', 'InfotronX #19119 · Roadmap-ul scurt și practic pentru un programator nou . Urmează-l ca overview, apoi intră pe capitolele detaliate.', 'Primul parcurs de programare FTC. Începi cu Java și hardware, citești encoderul și un grafic, apoi treci la control, odometrie și o autonomie completă.', 'InfotronX #19119 · Primul parcurs de programare FTC. Începi cu Java și hardware, citești encoderul și un grafic, apoi treci la control, odometrie și o autonomie completă.', '[[1169, 0, 999032, false, ""], [1170, 1, 999469, false, ""], [1171, 2, 999470, false, ""], [1172, 3, 999471, false, ""], [1173, 4, 999472, false, ""], [1174, 5, 999473, false, ""], [1175, 6, 999475, false, ""], [1176, 7, 999476, false, ""], [1177, 8, 999477, false, ""], [1178, 9, 999479, false, ""], [1179, 10, 999484, false, ""], [1180, 11, 999482, false, ""], [1181, 12, 999489, false, ""], [1182, 13, 999497, false, ""], [1183, 14, 999504, false, ""], [1184, 15, 999506, false, ""], [1492, 16, 999591, false, "Previzualizează ruta, verifică checkpointul și rulează aceeași autonomie cu biblioteca echipei tale."]]', '[[1, 0, 999032, false, ""], [2, 1, 999469, false, ""], [3, 2, 999470, false, ""], [4, 3, 999471, false, ""], [5, 4, 999472, false, ""], [6, 5, 999473, false, ""], [7, 6, 999475, false, ""], [8, 7, 999476, false, ""], [9, 8, 999477, false, ""], [10, 9, 999479, false, ""], [11, 10, 999484, false, ""], [12, 11, 999482, false, ""], [13, 12, 999489, false, ""], [14, 13, 999497, false, ""], [15, 14, 999504, false, ""], [16, 15, 999506, false, ""], [219, 16, 999591, false, "Previzualizează ruta, verifică checkpointul și rulează aceeași autonomie cu biblioteca echipei tale."]]'),
  (101, 5, 'Capitolul 4 — Control loops și motion', 'InfotronX #19119 · Aici începe controlul serios: encodere, PID, feedforward, velocity control și motion profiles.', 'InfotronX #19119 · Aici începe controlul serios: encodere, PID, feedforward, velocity control și motion profiles.', 'De la măsurarea cu encoderul la reglaj. Citești graficele înainte de a regla, apoi treci la feedforward, control robust și profiluri de mișcare.', 'InfotronX #19119 · De la măsurarea cu encoderul la reglaj. Citești graficele înainte de a regla, apoi treci la feedforward, control robust și profiluri de mișcare.', '[[1209, 1, 999485, false, ""], [1210, 2, 999482, false, ""], [1211, 3, 999486, false, ""], [1212, 4, 999488, false, ""], [1710, 5, 999689, true, ""], [1213, 6, 999487, false, ""], [1711, 7, 999691, true, ""], [1712, 8, 999692, true, ""], [1713, 9, 999690, true, ""], [1587, 10, 999627, true, "Aprofundare: dedu câștigurile PI din doi poli doriți."], [1214, 11, 999495, false, ""], [1714, 12, 999695, true, ""], [1215, 13, 999516, false, ""], [1216, 14, 999519, false, ""]]', '[[41, 1, 999485, false, ""], [42, 2, 999482, false, ""], [43, 3, 999486, false, ""], [44, 4, 999488, false, ""], [793, 5, 999689, true, ""], [45, 6, 999487, false, ""], [794, 7, 999691, true, ""], [795, 8, 999692, true, ""], [796, 9, 999690, true, ""], [670, 10, 999627, true, "Aprofundare: dedu câștigurile PI din doi poli doriți."], [46, 11, 999495, false, ""], [797, 12, 999695, true, ""], [47, 13, 999516, false, ""], [48, 14, 999519, false, ""]]'),
  (111, 15, 'Capitolul 14 — State Estimation & Sensor Fusion', 'InfotronX #19119 · Public advanced curriculum pentru InfotronX.', 'InfotronX #19119 · Public advanced curriculum pentru InfotronX.', 'De la zgomotul unei măsurători la fuziune. Treci prin covarianță, un filtru scalar, modelul matricial și EKF, apoi tratezi latența și observațiile atipice.', 'InfotronX #19119 · De la zgomotul unei măsurători la fuziune. Treci prin covarianță, un filtru scalar, modelul matricial și EKF, apoi tratezi latența și observațiile atipice.', '[[1270, 1, 999552, false, ""], [1271, 2, 999553, false, ""], [1272, 3, 999554, false, ""], [1717, 4, 999696, true, ""], [1273, 5, 999555, false, ""], [1274, 6, 999556, false, ""]]', '[[102, 1, 999552, false, ""], [103, 2, 999553, false, ""], [104, 3, 999554, false, ""], [800, 4, 999696, true, ""], [105, 5, 999555, false, ""], [106, 6, 999556, false, ""]]'),
  (112, 16, 'Capitolul 15 — Advanced Control — State Space, LQR & MPC', 'InfotronX #19119 · Public advanced curriculum pentru InfotronX.', 'InfotronX #19119 · Public advanced curriculum pentru InfotronX.', 'Scrii dinamica în spațiul stărilor, construiești și validezi un model, apoi alegi între LQR și MPC pe baza obiectivelor și a constrângerilor.', 'InfotronX #19119 · Scrii dinamica în spațiul stărilor, construiești și validezi un model, apoi alegi între LQR și MPC pe baza obiectivelor și a constrângerilor.', '[[1718, 1, 999682, true, ""], [1275, 2, 999557, false, ""], [1276, 3, 999558, false, ""], [1277, 4, 999559, false, ""], [1719, 5, 999688, true, ""], [1278, 6, 999560, false, ""], [1279, 7, 999561, false, ""]]', '[[801, 1, 999682, true, ""], [107, 2, 999557, false, ""], [108, 3, 999558, false, ""], [109, 4, 999559, false, ""], [802, 5, 999688, true, ""], [110, 6, 999560, false, ""], [111, 7, 999561, false, ""]]'),
  (121, 33, 'Fundamente de control FTC — de la encoder la PIDF', 'Un traseu de la măsurare la reglaj. Citești grafice, calculezi cu unități, modelezi un flywheel și urmărești răspunsul PIDF la sarcină.', 'Un traseu de la măsurare la reglaj. Citești grafice, calculezi cu unități, modelezi un flywheel și urmărești răspunsul PIDF la sarcină.', 'Un traseu de la măsurare la reglaj. Citești grafice, calculezi cu unități, modelezi un flywheel și urmărești răspunsul PIDF la sarcină.', 'Un traseu de la măsurare la reglaj. Citești grafice, calculezi cu unități, modelezi un flywheel și urmărești răspunsul PIDF la sarcină.', '[[1496, 1, 999485, false, "Transformă ticks în rotații și verifică unitatea citirii."], [1497, 2, 999592, false, "Învață să citești o pantă și să aduni aria erorii."], [1498, 3, 999521, false, "Află ce fac cuplul și inerția pe un flywheel."], [1499, 4, 999482, false, "Calculează o iterație PIDF și compară trei curbe."], [1504, 5, 999507, false, "Măsoară voltajul necesar la mai multe viteze și verifică unde modelul liniar își pierde precizia."], [1500, 6, 999486, false, "Construiește comanda de bază din modelul motorului."], [1501, 7, 999487, true, "Învață când să oprești integrala și de ce filtrăm D."], [1738, 8, 999691, true, ""], [1739, 9, 999692, true, ""], [1740, 10, 999690, true, ""], [1624, 11, 999627, true, "Aprofundare: dedu câștigurile PI din doi poli doriți."], [1502, 12, 999508, true, "Măsoară căderea și timpul de recuperare."], [1506, 13, 999523, true, "Compară un salt de țintă cu o scădere reală de viteză și vezi când filtrarea derivatei ajută."], [1509, 14, 999516, true, "Construiește o rampă de viteză care ține cont de timpul măsurat al buclei."], [1510, 15, 999519, true, "Construiește un profil de poziție și leagă referința de feedforward."]]', '[[584, 1, 999485, false, "Transformă ticks în rotații și verifică unitatea citirii."], [593, 2, 999592, false, "Învață să citești o pantă și să aduni aria erorii."], [591, 3, 999521, false, "Află ce fac cuplul și inerția pe un flywheel."], [583, 4, 999482, false, "Calculează o iterație PIDF și compară trei curbe."], [587, 5, 999507, false, "Măsoară voltajul necesar la mai multe viteze și verifică unde modelul liniar își pierde precizia."], [585, 6, 999486, false, "Construiește comanda de bază din modelul motorului."], [586, 7, 999487, true, "Învață când să oprești integrala și de ce filtrăm D."], [821, 8, 999691, true, ""], [822, 9, 999692, true, ""], [823, 10, 999690, true, ""], [707, 11, 999627, true, "Aprofundare: dedu câștigurile PI din doi poli doriți."], [588, 12, 999508, true, "Măsoară căderea și timpul de recuperare."], [592, 13, 999523, true, "Compară un salt de țintă cu o scădere reală de viteză și vezi când filtrarea derivatei ajută."], [589, 14, 999516, true, "Construiește o rampă de viteză care ține cont de timpul măsurat al buclei."], [590, 15, 999519, true, "Construiește un profil de poziție și leagă referința de feedforward."]]'),
  (124, 36, 'Fundamente matematice — de la derivate la stabilitate', 'Parcurs de matematică pentru control, estimare și autonomie. Poate fi parcurs independent de lecțiile FTC.', 'Parcurs de matematică pentru control, estimare și autonomie. Poate fi parcurs independent de lecțiile FTC.', 'Fundamente pentru control, estimare și autonomie. După calcul și dinamica sistemelor urmează aplicații la motoare, măsurători și curbe. Analiza complexă este o extensie separată.', 'Fundamente pentru control, estimare și autonomie. După calcul și dinamica sistemelor urmează aplicații la motoare, măsurători și curbe. Analiza complexă este o extensie separată.', '[[1741, 1, 999592, false, ""], [1742, 2, 999685, false, ""], [1743, 3, 999684, false, ""], [1744, 4, 999687, false, ""], [1745, 5, 999686, false, ""], [1746, 6, 999688, false, ""], [1747, 7, 999619, false, ""], [1748, 8, 999623, false, ""]]', '[[824, 1, 999592, false, ""], [825, 2, 999685, false, ""], [826, 3, 999684, false, ""], [827, 4, 999687, false, ""], [828, 5, 999686, false, ""], [829, 6, 999688, false, ""], [830, 7, 999619, false, ""], [831, 8, 999623, false, ""]]');

insert into roadmap_prereq_steps values
  (97, 999032, 11, 1169, 1, 0, false, false, '', ''),
  (97, 999469, 12, 1170, 2, 1, false, false, '', ''),
  (97, 999470, 13, 1171, 3, 2, false, false, '', ''),
  (97, 999471, 14, 1172, 4, 3, false, false, '', ''),
  (97, 999472, 16, 1173, 5, 4, false, false, '', ''),
  (97, 999473, 17, 1174, 6, 5, false, false, '', ''),
  (97, 999474, 18, null, null, 6, true, true, 'Parcurge pasul dacă mecanismul folosește un servo sau un CRServo.', 'Parcurge pasul dacă mecanismul folosește un servo sau un CRServo.'),
  (97, 999475, 19, 1175, 7, 7, false, false, '', ''),
  (97, 999476, 20, 1176, 8, 8, false, false, '', ''),
  (97, 999481, 25, null, null, 9, true, true, 'Revino aici când ai de coordonat mai multe acțiuni fără să blochezi bucla.', 'Revino aici când ai de coordonat mai multe acțiuni fără să blochezi bucla.'),
  (97, 999477, 21, 1177, 9, 10, false, false, '', ''),
  (97, 999478, 22, null, null, 11, false, false, 'Stabilește semnul heading-ului înainte de condusul field-centric și de odometrie.', 'Stabilește semnul heading-ului înainte de condusul field-centric și de odometrie.'),
  (97, 999479, 23, 1178, 10, 12, false, false, '', ''),
  (97, 999484, 28, 1179, 11, 13, false, false, '', ''),
  (97, 999485, 29, null, null, 14, false, false, 'Distinge ticks, TPS și RPM înainte de controlul vitezei sau estimarea distanței.', 'Distinge ticks, TPS și RPM înainte de controlul vitezei sau estimarea distanței.'),
  (97, 999592, 138, null, null, 15, false, false, 'Calculează eroarea, panta ei și acumularea înainte de primul PID.', 'Calculează eroarea, panta ei și acumularea înainte de primul PID.'),
  (97, 999482, 26, 1180, 12, 16, false, false, '', ''),
  (97, 999489, 33, 1181, 13, 17, false, false, '', ''),
  (97, 999497, 42, 1182, 14, 18, false, false, '', ''),
  (97, 999504, 49, 1183, 15, 19, false, false, '', ''),
  (97, 999506, 51, 1184, 16, 20, false, false, '', ''),
  (97, 999591, 131, 1492, 219, 21, false, false, 'Previzualizează ruta, verifică checkpointul și rulează aceeași autonomie cu biblioteca echipei tale.', 'Previzualizează ruta, verifică checkpointul și rulează aceeași autonomie cu biblioteca echipei tale.'),
  (101, 999485, 29, 1209, 41, 1, false, false, '', ''),
  (101, 999592, 138, null, null, 2, false, false, 'Calculează o iterație PID și verifică unitățile.', 'Calculează o iterație PID și verifică unitățile.'),
  (101, 999482, 26, 1210, 42, 3, false, false, '', ''),
  (101, 999495, 40, 1214, 46, 4, false, false, '', ''),
  (101, 999486, 30, 1211, 43, 5, false, false, '', ''),
  (101, 999488, 32, 1212, 44, 6, false, false, '', ''),
  (101, 999689, 234, 1710, 793, 7, true, true, '', ''),
  (101, 999487, 31, 1213, 45, 8, false, false, '', ''),
  (101, 999691, 236, 1711, 794, 9, true, true, '', ''),
  (101, 999692, 237, 1712, 795, 10, true, true, '', ''),
  (101, 999690, 235, 1713, 796, 11, true, true, '', ''),
  (101, 999695, 240, 1714, 797, 12, true, true, '', ''),
  (101, 999516, 62, 1215, 47, 13, false, false, '', ''),
  (101, 999519, 65, 1216, 48, 14, false, false, '', ''),
  (101, 999687, 232, null, null, 15, true, true, 'Pregătire pentru Pole Placement. Leagă rădăcinile ecuației de modurile din răspuns.', 'Pregătire pentru Pole Placement. Leagă rădăcinile ecuației de modurile din răspuns.'),
  (101, 999627, 172, 1587, 670, 16, true, true, 'După răspunsul la treaptă și ecuații diferențiale, deduci câștigurile PI din doi poli doriți.', 'După răspunsul la treaptă și ecuații diferențiale, deduci câștigurile PI din doi poli doriți.'),
  (111, 999552, 98, 1270, 102, 1, false, false, '', ''),
  (111, 999553, 99, 1271, 103, 2, false, false, '', ''),
  (111, 999554, 100, 1272, 104, 3, false, false, '', ''),
  (111, 999696, 241, 1717, 800, 4, false, false, 'Prerechizit pentru EKF. Urmărește predicția, corecția și dimensiunile matricelor.', 'Prerechizit pentru EKF. Urmărește predicția, corecția și dimensiunile matricelor.'),
  (111, 999684, 229, null, null, 5, true, true, 'Recapitulează Jacobianul dacă ai nevoie înainte de liniarizarea din EKF.', 'Recapitulează Jacobianul dacă ai nevoie înainte de liniarizarea din EKF.'),
  (111, 999555, 101, 1273, 105, 6, false, false, '', ''),
  (111, 999556, 102, 1274, 106, 7, false, false, '', ''),
  (112, 999685, 230, null, null, 1, true, true, 'Recapitulează matricele, rangul și vectorii proprii înainte de State Space.', 'Recapitulează matricele, rangul și vectorii proprii înainte de State Space.'),
  (112, 999557, 103, 1275, 107, 2, false, false, '', ''),
  (112, 999687, 232, null, null, 3, true, true, 'Leagă ecuațiile de poli înainte de aplicația pe motor.', 'Leagă ecuațiile de poli înainte de aplicația pe motor.'),
  (112, 999682, 227, 1718, 801, 4, true, true, 'Aplică State Space și Laplace la modelul unui motor DC.', 'Aplică State Space și Laplace la modelul unui motor DC.'),
  (112, 999560, 106, 1278, 110, 5, false, false, 'Identifică și validează modelul înainte de a regla un controler bazat pe el.', 'Identifică și validează modelul înainte de a regla un controler bazat pe el.'),
  (112, 999558, 104, 1276, 108, 6, false, false, '', ''),
  (112, 999559, 105, 1277, 109, 7, false, false, '', ''),
  (112, 999688, 233, 1719, 802, 8, true, true, '', ''),
  (112, 999561, 107, 1279, 111, 9, false, false, '', ''),
  (121, 999485, 29, 1496, 584, 1, false, false, 'Transformă ticks în rotații și verifică unitatea citirii.', 'Transformă ticks în rotații și verifică unitatea citirii.'),
  (121, 999592, 138, 1497, 593, 2, false, false, 'Învață să citești o pantă și să aduni aria erorii.', 'Învață să citești o pantă și să aduni aria erorii.'),
  (121, 999521, 67, 1498, 591, 3, false, false, 'Află ce fac cuplul și inerția pe un flywheel.', 'Află ce fac cuplul și inerția pe un flywheel.'),
  (121, 999482, 26, 1499, 583, 4, false, false, 'Calculează o iterație PIDF și compară trei curbe.', 'Calculează o iterație PIDF și compară trei curbe.'),
  (121, 999495, 40, null, null, 5, true, true, 'Citește rise time, overshoot și settling înainte de a compara reglaje.', 'Citește rise time, overshoot și settling înainte de a compara reglaje.'),
  (121, 999507, 53, 1504, 587, 6, false, false, 'Măsoară voltajul necesar la mai multe viteze și verifică unde modelul liniar își pierde precizia.', 'Măsoară voltajul necesar la mai multe viteze și verifică unde modelul liniar își pierde precizia.'),
  (121, 999486, 30, 1500, 585, 7, false, false, 'Construiește comanda de bază din modelul motorului.', 'Construiește comanda de bază din modelul motorului.'),
  (121, 999487, 31, 1501, 586, 8, true, true, 'Învață când să oprești integrala și de ce filtrăm D.', 'Învață când să oprești integrala și de ce filtrăm D.'),
  (121, 999691, 236, 1738, 821, 9, true, true, '', ''),
  (121, 999692, 237, 1739, 822, 10, true, true, '', ''),
  (121, 999690, 235, 1740, 823, 11, true, true, '', ''),
  (121, 999508, 54, 1502, 588, 12, true, true, 'Măsoară căderea și timpul de recuperare.', 'Măsoară căderea și timpul de recuperare.'),
  (121, 999523, 69, 1506, 592, 13, true, true, 'Compară un salt de țintă cu o scădere reală de viteză și vezi când filtrarea derivatei ajută.', 'Compară un salt de țintă cu o scădere reală de viteză și vezi când filtrarea derivatei ajută.'),
  (121, 999516, 62, 1509, 589, 14, true, true, 'Construiește o rampă de viteză care ține cont de timpul măsurat al buclei.', 'Construiește o rampă de viteză care ține cont de timpul măsurat al buclei.'),
  (121, 999519, 65, 1510, 590, 15, true, true, 'Construiește un profil de poziție și leagă referința de feedforward.', 'Construiește un profil de poziție și leagă referința de feedforward.'),
  (121, 999687, 232, null, null, 16, true, true, 'Pregătire pentru extensia Pole Placement, dacă alegi să o parcurgi.', 'Pregătire pentru extensia Pole Placement, dacă alegi să o parcurgi.'),
  (121, 999627, 172, 1624, 707, 17, true, true, 'Aprofundare: dedu câștigurile PI din doi poli doriți.', 'Aprofundare: dedu câștigurile PI din doi poli doriți.'),
  (124, 999592, 138, 1741, 824, 1, false, false, '', ''),
  (124, 999685, 230, 1742, 825, 2, false, false, '', ''),
  (124, 999684, 229, 1743, 826, 3, false, false, '', ''),
  (124, 999687, 232, 1744, 827, 4, false, false, '', ''),
  (124, 999688, 233, 1746, 829, 5, false, false, '', ''),
  (124, 999682, 227, null, null, 6, true, true, 'Aplică ecuațiile diferențiale și Laplace la un motor DC.', 'Aplică ecuațiile diferențiale și Laplace la un motor DC.'),
  (124, 999552, 98, null, null, 7, true, true, 'Aplică matricele la bias, varianță și covarianță.', 'Aplică matricele la bias, varianță și covarianță.'),
  (124, 999619, 164, 1747, 830, 8, false, false, '', ''),
  (124, 999623, 168, 1748, 831, 9, false, false, '', ''),
  (124, 999686, 231, 1745, 828, 10, true, true, 'Extensie de analiză complexă. O poți citi separat de traseul principal de control.', 'Extensie de analiză complexă. O poți citi separat de traseul principal de control.');

lock table public.atlas_roadmaps, public.atlas_team_roadmaps,
  public.atlas_roadmap_steps, public.atlas_team_roadmap_steps in share row exclusive mode;

do $$
declare
  route record;
  step record;
  inserted_global_id bigint;
  inserted_team_id bigint;
begin
  for route in select * from roadmap_prereq_plan loop
    if not exists (
      select 1 from public.atlas_roadmaps r
      where r.id = route.global_id and r.project_id = 'ftc-main'
        and r.title = route.title and r.description is not distinct from route.old_global_description
    ) or not exists (
      select 1 from public.atlas_team_roadmaps r
      where r.id = route.team_roadmap_id and r.project_id = 'ftc-main' and r.team_id = 1
        and r.description is not distinct from route.old_team_description
    ) then
      raise exception 'Roadmap metadata changed for %', route.global_id;
    end if;

    if route.old_global_steps is distinct from (
      select jsonb_agg(jsonb_build_array(s.id, s.position, s.node_id, s.is_optional, s.note) order by s.position)
      from public.atlas_roadmap_steps s where s.roadmap_id = route.global_id and s.project_id = 'ftc-main'
    ) or route.old_team_steps is distinct from (
      select jsonb_agg(jsonb_build_array(s.id, s.position, n.source_public_node_id, s.is_optional, s.note) order by s.position)
      from public.atlas_team_roadmap_steps s
      join public.atlas_team_nodes n on n.id = s.node_id
      where s.roadmap_id = route.team_roadmap_id and s.project_id = 'ftc-main' and s.team_id = 1
    ) then
      raise exception 'Roadmap steps changed for %', route.global_id;
    end if;

    if exists (
      select 1 from jsonb_array_elements(route.old_global_steps) old
      where not exists (
        select 1 from roadmap_prereq_steps s where s.global_id = route.global_id
          and s.global_step_id = (old->>0)::bigint and s.node_id = (old->>2)::bigint
      )
    ) or exists (
      select 1 from jsonb_array_elements(route.old_team_steps) old
      where not exists (
        select 1 from roadmap_prereq_steps s where s.global_id = route.global_id
          and s.team_step_id = (old->>0)::bigint and s.node_id = (old->>2)::bigint
      )
    ) then
      raise exception 'Plan would replace an existing step for %', route.global_id;
    end if;
  end loop;

  if exists (
    select 1 from roadmap_prereq_steps s
    where not exists (
      select 1 from public.atlas_team_nodes n where n.id = s.team_node_id
        and n.source_public_node_id = s.node_id and n.project_id = 'ftc-main' and n.team_id = 1
    )
  ) then
    raise exception 'Roadmap lesson mapping changed';
  end if;

  -- Move the existing rows out of the destination range before assigning the new order.
  update public.atlas_roadmap_steps s set position = s.position + 1000000
    from roadmap_prereq_steps p where s.id = p.global_step_id;
  update public.atlas_team_roadmap_steps s set position = s.position + 1000000
    from roadmap_prereq_steps p where s.id = p.team_step_id;

  update public.atlas_roadmap_steps s
    set position = p.position, is_optional = p.global_optional, note = p.global_note
    from roadmap_prereq_steps p where s.id = p.global_step_id;
  update public.atlas_team_roadmap_steps s
    set position = p.position, is_optional = p.team_optional, note = p.team_note
    from roadmap_prereq_steps p where s.id = p.team_step_id;

  for step in
    select s.*, r.team_roadmap_id from roadmap_prereq_steps s
    join roadmap_prereq_plan r using (global_id)
    where s.global_step_id is null order by s.global_id, s.position
  loop
    insert into public.atlas_roadmap_steps(project_id, roadmap_id, node_id, position, is_optional, note)
      values ('ftc-main', step.global_id, step.node_id, step.position, step.global_optional, step.global_note)
      returning id into inserted_global_id;
    insert into public.atlas_team_roadmap_steps(project_id, team_id, roadmap_id, node_id, position, is_optional, note)
      values ('ftc-main', 1, step.team_roadmap_id, step.team_node_id, step.position, step.team_optional, step.team_note)
      returning id into inserted_team_id;
    insert into public.atlas_global_publication_map(project_id, source_team_id, entity_kind, source_id, public_id)
      values ('ftc-main', 1, 'step', inserted_team_id, inserted_global_id);
    update roadmap_prereq_steps set global_step_id = inserted_global_id, team_step_id = inserted_team_id
      where global_id = step.global_id and node_id = step.node_id;
  end loop;

  update public.atlas_roadmaps r set description = p.global_description
    from roadmap_prereq_plan p where r.id = p.global_id and r.description is distinct from p.global_description;
  update public.atlas_team_roadmaps r set description = p.team_description
    from roadmap_prereq_plan p where r.id = p.team_roadmap_id and r.description is distinct from p.team_description;

  if exists (
    select 1 from roadmap_prereq_steps p join roadmap_prereq_plan r using (global_id)
    left join public.atlas_roadmap_steps g on g.id = p.global_step_id and g.roadmap_id = r.global_id
    left join public.atlas_team_roadmap_steps t on t.id = p.team_step_id and t.roadmap_id = r.team_roadmap_id
    where (g.node_id, g.position, g.is_optional, g.note) is distinct from (p.node_id, p.position, p.global_optional, p.global_note)
       or (t.node_id, t.position, t.is_optional, t.note) is distinct from (p.team_node_id, p.position, p.team_optional, p.team_note)
  ) or exists (
    select 1 from roadmap_prereq_plan r
    where (select count(*) from roadmap_prereq_steps p where p.global_id = r.global_id)
       <> (select count(*) from public.atlas_roadmap_steps g where g.roadmap_id = r.global_id)
       or (select count(*) from roadmap_prereq_steps p where p.global_id = r.global_id)
       <> (select count(*) from public.atlas_team_roadmap_steps t where t.roadmap_id = r.team_roadmap_id)
  ) then
    raise exception 'Roadmap post-migration validation failed';
  end if;
end $$;

commit;

begin;
do $g$ begin if (select md5(value) from atlas_translations where project_id='ftc-main' and id=3078 and entity_type='node' and field_name='content' and language='en') is distinct from '9ca0a31ace5d1485d06bab59be3444cf' then raise exception 'English shaft terminology source changed'; end if; end $g$;
update atlas_translations set value=replace(value,$new$With 560 encoder ticks per revolution and 1,120 ticks recorded in one second, the measured shaft turns at two revolutions per second, or 120 rpm. With an ideal external 3:1 reduction, the output would turn at 40 rpm. This assumes the correct counting convention, the correct gear ratio and no lost motion. If the encoder data already refer to the output of the internal gearbox, do not apply that same gearbox ratio a second time.$new$,$old$With 560 ticks per rotation and 1,120 ticks in one second, the read tree makes two rotations per second, i.e. 120 rpm. With an ideal external reduction 3:1, the output would have 40 rpm. The assumptions are the correct counting convention, the correct ratio and the absence of movement loss. If the encoder data are already expressed at the output of the internal reducer, do not apply the same reducer the second time.$old$) where project_id='ftc-main' and id=3078 and entity_type='node' and field_name='content' and language='en';
update atlas_translations set value=replace(value,$new$Count from the measured shaft$new$,$old$Number of tree read$old$) where project_id='ftc-main' and id=3078 and entity_type='node' and field_name='content' and language='en';
update atlas_translations set value=replace(value,$new$Units, gear ratio and measured shaft$new$,$old$Units, report and measured trees$old$) where project_id='ftc-main' and id=3078 and entity_type='node' and field_name='content' and language='en';
update atlas_translations set value=replace(value,$new$An encoder can provide an observation of the shaft it measures.$new$,$old$An encoder can provide an observation on the tree it measures.$old$) where project_id='ftc-main' and id=3078 and entity_type='node' and field_name='content' and language='en';
do $g$ begin if (select md5(value) from atlas_translations where project_id='ftc-main' and id=3078 and entity_type='node' and field_name='content' and language='en') is distinct from '4fb9a3fa39a12a6be9d19e1228e1fd2b' then raise exception 'English shaft terminology source changed'; end if; end $g$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=3018 and entity_type='node' and field_name='content' and language='en') is distinct from '3d11c44807d26119faab16211066256a' then raise exception 'Content changed: atlas_translations/3018'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$$english$ from 9828 for 8766) where project_id='ftc-main' and id=3018 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$<blockquote data-cse-translation-status="CSE-04-pending"><p><strong>Romanian expansion available.</strong> CSE-04 has been added in Romanian; the English text below covers the earlier revision.</p></blockquote>

$english$ from 1 for 0) where project_id='ftc-main' and id=3018 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=3018 and entity_type='node' and field_name='content' and language='en') is distinct from '1915e7c4f50197cba8d8e164beaf7db2' then raise exception 'Content changed: atlas_translations/3018'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999573) is distinct from '283c2b1d7a4293d13a2ca90b6b2b1f81' then raise exception 'Content changed: atlas_nodes/999573'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $english$
<p><strong>Stare.</strong> CSE-04 RO; fotografii suplimentare ale versiunilor reale: MEDIA REQUIRED. Sursele oficiale sunt legate lângă afirmații. Conținutul și resursele anterioare sunt păstrate. Urmează alimentarea și defectele sistemului de control.</p>$english$ from 20310 for 0) where project_id='ftc-main' and id=999573;
update public.atlas_nodes set content=overlay(content placing $english$<h3>Evaluare, glosar și provocare</h3>
<p>De ce nu citește un VoltageSensor din TeamCode bateria internă Driver Hub? Ce diferență este între internet disponibil și RC conectat? Ce dovedește un buton observat pe gamepad2? Cum separi un proces DS închis de un dispozitiv complet oprit?</p>
<p><strong>Provocare.</strong> Primești un jurnal cu două schimbări simultane: actualizarea OS și actualizarea DS. Gamepadul începe să funcționeze. Scrie concluzia demonstrată pentru combinația nouă și ce verificare suplimentară ar separa efectul fiecărei schimbări. Nu declara că ambele erau necesare fără dovadă.</p>
$english$ from 19991 for 0) where project_id='ftc-main' and id=999573;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999573) is distinct from '35ca46bf41ad1890d402bd1fbaa16d51' then raise exception 'Content changed: atlas_nodes/999573'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2517 and entity_type='node' and field_name='content' and language='en') is distinct from '4e5b10eea2707804dbcd3ad68d5e5537' then raise exception 'Content changed: atlas_translations/2517'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$$english$ from 7372 for 8192) where project_id='ftc-main' and id=2517 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 7310 for 61) where project_id='ftc-main' and id=2517 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$<blockquote data-cse-translation-status="CSE-24-pending"><p><strong>Romanian expansion available.</strong> CSE-24 documentation has been added in Romanian. The earlier English revision below does not include this expansion; device and visual validation remain pending.</p></blockquote>

$english$ from 1 for 0) where project_id='ftc-main' and id=2517 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2517 and entity_type='node' and field_name='content' and language='en') is distinct from '8983cd1752fdc96271e0165298977ae7' then raise exception 'Content changed: atlas_translations/2517'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2447 and entity_type='node' and field_name='content' and language='en') is distinct from '8fb7543424309730de1141584ff438ab' then raise exception 'Content changed: atlas_translations/2447'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$$english$ from 7719 for 50377) where project_id='ftc-main' and id=2447 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 7657 for 61) where project_id='ftc-main' and id=2447 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$<blockquote data-atlas-translation-status="ro-extensions-pending"><p><strong>Romanian extensions are available.</strong> The English lesson below does not yet include all Romanian additions. Device validation remains pending.</p></blockquote>
$english$ from 1 for 0) where project_id='ftc-main' and id=2447 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2447 and entity_type='node' and field_name='content' and language='en') is distinct from '1e3eaa716e31791f59e072ed0531cfb4' then raise exception 'Content changed: atlas_translations/2447'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999530) is distinct from 'b0f210e4b3ac3792757a45604f364f64' then raise exception 'Content changed: atlas_nodes/999530'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $english$

$english$ from 35862 for 0) where project_id='ftc-main' and id=999530;
update public.atlas_nodes set content=overlay(content placing $english$<h3>Evaluare și continuare</h3>

$english$ from 35560 for 0) where project_id='ftc-main' and id=999530;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999530) is distinct from '375350be5a0a84457e62a47a68a52f89' then raise exception 'Content changed: atlas_nodes/999530'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2446 and entity_type='node' and field_name='content' and language='en') is distinct from '235ba20e9bec9cb0296738999211557e' then raise exception 'Content changed: atlas_translations/2446'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$$english$ from 7573 for 8190) where project_id='ftc-main' and id=2446 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 7444 for 128) where project_id='ftc-main' and id=2446 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$<blockquote data-cse-translation-status="CSE-03-pending"><p><strong>Romanian expansion available.</strong> CSE-03 is available in Romanian; the English text below covers the earlier revision.</p></blockquote>

$english$ from 1 for 0) where project_id='ftc-main' and id=2446 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2446 and entity_type='node' and field_name='content' and language='en') is distinct from '3efd38b5c3d6a4ec18808be5f20a2259' then raise exception 'Content changed: atlas_translations/2446'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999529) is distinct from '5596ec66afcbe0642072e13d24a0ffe3' then raise exception 'Content changed: atlas_nodes/999529'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $english$
$english$ from 19825 for 0) where project_id='ftc-main' and id=999529;
update public.atlas_nodes set content=overlay(content placing $english$<h3>Evaluare și provocare</h3>
<p>De ce o conexiune DS–RC bună nu demonstrează legătura spre Expansion Hub? Care este diferența dintre adresa modulului și portul motorului? De ce o schimbare de adresă poate afecta o configurație salvată? Ce dovadă separă „modul nedetectat” de „program care citește dispozitivul greșit”?</p>
<p><strong>Provocare.</strong> Primești un jurnal cu două schimbări simultane: cablu înlocuit și configurație recreată. Robotul revine. Scrie ce se poate afirma sigur și ce experiment controlat ar separa ipotezele. Revenirea nu este, singură, dovada că ambele schimbări erau necesare.</p>
$english$ from 19525 for 0) where project_id='ftc-main' and id=999529;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999529) is distinct from '118d17ff0eef1bf447f3f3a5144508b6' then raise exception 'Content changed: atlas_nodes/999529'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2742 and entity_type='node' and field_name='content' and language='en') is distinct from '87575397d100d4ca249ce729f0949ff6' then raise exception 'Content changed: atlas_translations/2742'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$$english$ from 4684 for 8653) where project_id='ftc-main' and id=2742 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 4622 for 61) where project_id='ftc-main' and id=2742 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$<blockquote data-cse-translation-status="CSE-23-pending"><p><strong>Romanian expansion available.</strong> CSE-23 documentation has been added in Romanian. The earlier English revision below does not include this expansion; device and visual validation remain pending.</p></blockquote>

$english$ from 1 for 0) where project_id='ftc-main' and id=2742 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2742 and entity_type='node' and field_name='content' and language='en') is distinct from '807e2aafbab19a0fd83997e6c0bed5fe' then raise exception 'Content changed: atlas_translations/2742'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2185 and entity_type='node' and field_name='content' and language='en') is distinct from '3dca4848cedb56259e9d17b50e4b5d5d' then raise exception 'Content changed: atlas_translations/2185'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$$english$ from 7611 for 15589) where project_id='ftc-main' and id=2185 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 7549 for 61) where project_id='ftc-main' and id=2185 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$<blockquote data-atlas-translation-status="ro-extensions-pending"><p><strong>Romanian extensions are available.</strong> The English lesson below does not yet include all Romanian additions. Device validation remains pending.</p></blockquote>
$english$ from 1 for 0) where project_id='ftc-main' and id=2185 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2185 and entity_type='node' and field_name='content' and language='en') is distinct from '5e8356776c8c98a14b8f1ad09f80aa98' then raise exception 'Content changed: atlas_translations/2185'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1443 and entity_type='node' and field_name='content' and language='en') is distinct from '5fb4e251437a7abd3433daf2b90fb0bd' then raise exception 'Content changed: atlas_translations/1443'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$$english$ from 13937 for 8718) where project_id='ftc-main' and id=1443 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 13837 for 99) where project_id='ftc-main' and id=1443 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$<blockquote data-cse-translation-status="CSE-02-pending"><p><strong>Romanian expansion available.</strong> CSE-02 has been added in Romanian. The English text below covers the earlier revision; the new material is awaiting translation.</p></blockquote>

$english$ from 1 for 0) where project_id='ftc-main' and id=1443 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1443 and entity_type='node' and field_name='content' and language='en') is distinct from 'bfa181713cfda5ae768eb16ab77dbcf9' then raise exception 'Content changed: atlas_translations/1443'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999483) is distinct from '70d9ea43f0fddde9fb8ea1362b7e8cd0' then raise exception 'Content changed: atlas_nodes/999483'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $english$<h3>Evaluare și provocare</h3>
<p>Explică de ce 8 GB de stocare nu înseamnă 8 GB RAM. Arată o situație în care un dispozitiv detectat pe USB nu demonstrează funcționarea RC. De ce o intrare analogică tolerantă la un anumit semnal nu autorizează același semnal pe I2C? Identifică în fișă o valoare care necesită confirmare și spune ce document ar putea-o clarifica.</p>
<p><strong>Provocare.</strong> Primești un inventar în care un port este numit după forma mufei, un canal este confundat cu un conector și o capacitate nominală este trecută drept spațiu liber. Corectează clasificările fără a porni robotul. Precizează apoi ce măsurare ar fi necesară pentru fiecare afirmație rămasă.</p>
$english$ from 31240 for 0) where project_id='ftc-main' and id=999483;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999483) is distinct from '31eab68347b1d61083882ba3fd53dab3' then raise exception 'Content changed: atlas_nodes/999483'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1048 and entity_type='node' and field_name='content' and language='en') is distinct from 'b932a810027ef575cf60ce603687e74c' then raise exception 'Content changed: atlas_translations/1048'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$$english$ from 9723 for 16517) where project_id='ftc-main' and id=1048 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 9661 for 61) where project_id='ftc-main' and id=1048 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$<blockquote data-atlas-translation-status="ro-extensions-pending"><p><strong>Romanian extensions are available.</strong> The English lesson below does not yet include all Romanian additions. Device validation remains pending.</p></blockquote>
$english$ from 1 for 0) where project_id='ftc-main' and id=1048 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1048 and entity_type='node' and field_name='content' and language='en') is distinct from 'd9e338a0a82557b4e6df69b7018b8663' then raise exception 'Content changed: atlas_translations/1048'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=837 and entity_type='node' and field_name='content' and language='en') is distinct from '82b6b5389bb504baf2163e53c0ee3c98' then raise exception 'Content changed: atlas_translations/837'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$$english$ from 22133 for 26154) where project_id='ftc-main' and id=837 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$<blockquote data-atlas-translation-status="ro-extensions-pending"><p><strong>Romanian extensions are available.</strong> The English lesson below does not yet include all Romanian additions. Device validation remains pending.</p></blockquote>
$english$ from 1 for 0) where project_id='ftc-main' and id=837 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=837 and entity_type='node' and field_name='content' and language='en') is distinct from '06c7ad11727b73d76125b674b8d5a5df' then raise exception 'Content changed: atlas_translations/837'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999469) is distinct from '60e53461cd6d1a0f60bcdbaeb1e37c65' then raise exception 'Content changed: atlas_nodes/999469'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $english$<h3>Evaluare și predare</h3>
<p>Predă altui coleg o fișă cu sistemul stației, shell-ul, calea ADB, versiunea observată, metoda USB, identificatorul țintei și rezultatul exact. Nu publica parole sau chei. Explică de ce un executabil disponibil, un transport autorizat și o aplicație funcțională sunt trei verificări diferite. Provocarea finală este reproducerea accesului fără ghicirea unui director sau alegerea primei ținte din listă.</p>

$english$ from 52298 for 0) where project_id='ftc-main' and id=999469;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999469) is distinct from '0fe456ddfa25e1c469ab2227383bb5c6' then raise exception 'Content changed: atlas_nodes/999469'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=3078 and entity_type='node' and field_name='content' and language='en') is distinct from '4fb9a3fa39a12a6be9d19e1228e1fd2b' then raise exception 'Content changed: atlas_translations/3078'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$$english$ from 12874 for 27595) where project_id='ftc-main' and id=3078 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 12812 for 61) where project_id='ftc-main' and id=3078 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$<blockquote data-atlas-translation-status="ro-extensions-pending"><p><strong>Romanian extensions are available.</strong> The English lesson below does not yet include all Romanian additions. Device validation remains pending.</p></blockquote>
$english$ from 1 for 0) where project_id='ftc-main' and id=3078 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=3078 and entity_type='node' and field_name='content' and language='en') is distinct from '5b344e0673d3c1421b31176736c1538c' then raise exception 'Content changed: atlas_translations/3078'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999586) is distinct from '3a8e61975f25dcc2d2eb29929ef61360' then raise exception 'Content changed: atlas_nodes/999586'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $english$

<section data-cse-module="CSE-36" data-cse-status="capstone-published-not-administered">
<h2>CSE-36 — Robot Recovery Challenge: evaluarea finală</h2>
<p>Provocarea finală verifică dacă poți continua o investigație din dovezi și poți justifica o recuperare. Nu premiază schimbarea rapidă a cât mai multor componente. Este o evaluare educațională propusă de Atlas, nu o certificare oficială FIRST, REV sau a unui robot.</p>
<p><strong>Material de lucru:</strong> <a href="https://github.com/KiyamaPaD/FTC-Programming-Atlas/blob/main/docs/cse/robot-recovery-challenge-ro.md">robot-recovery-challenge-ro.md</a>. Fișa conține dosare sintetice și criterii de evaluare. Nu are rezultate completate și nu reprezintă un examen administrat.</p>
<h3>1. Două niveluri de probă</h3>
<p>Partea documentară folosește un inventar fictiv, fragmente și condiții declarate. Partea practică, dacă este organizată, are nevoie de un robot de test identificat, un responsabil și proceduri compatibile. Rezultatul documentar nu se transformă automat în promovarea părții practice.</p>
<p>Defecțiunile de antrenament trebuie alese fără deteriorare: fișier de configurație demonstrativ, date sintetice vechi sau un dosar de loguri. Nu se creează scurtcircuite, ESD, alimentare greșită ori întreruperi de update. Dacă mediul nu permite o probă controlată, evaluarea rămâne pe documente.</p>
<h3>2. Pachetul primit</h3>
<table><thead><tr><th>Element</th><th>Ce trebuie să conțină</th><th>Ce nu presupui</th></tr></thead><tbody>
<tr><td>Inventar</td><td>Produse, versiuni cunoscute și topologie</td><td>Versiuni lipsă completate din memorie</td></tr>
<tr><td>Baseline</td><td>Configurație și artefacte cu proveniență</td><td>Că un fișier numit final este verificat</td></tr>
<tr><td>Dovezi</td><td>Loguri/observații și intervale</td><td>Că fragmentul acoperă tot incidentul</td></tr>
<tr><td>Restricții</td><td>Operații și condiții permise</td><td>Că orice recovery de pe internet se aplică</td></tr>
</tbody></table>
<p>Dacă pachetul este incomplet, identificarea informației lipsă face parte din evaluare. Nu trebuie să ghicești o cauză pentru a produce un raport aparent încheiat. Un plan de verificare precis poate fi răspunsul corect la un dosar insuficient.</p>
<h3>3. Dosarul A: eroare de bind</h3>
<p>Primești numai fragmentul sintetic <code>java.net.BindException: Address already in use</code>. Nu există portul sau proprietarul listener-ului. Folosește CSE-19 și CSE-22 pentru a explica ce se știe, ce lipsește și ce colectare ar separa pornirea repetată de alte explicații.</p>
<p>Nu atribui eroarea unei biblioteci numai după numele ei în stack trace. Nu cere schimbarea parolei Wi-Fi pentru a elibera un endpoint local. Criteriul este alegerea stratului corect și păstrarea necunoscutelor.</p>
<h3>4. Dosarul B: identitate de modul</h3>
<p>În inventarul fictiv, configurația așteaptă un modul la ID 3, iar observația din client indică ID 4 pentru unitatea înlocuită. Nu ai o probă funcțională. Propune verificarea țintei, a compatibilității și a configurației, apoi o schimbare justificată potrivită produsului.</p>
<p>Nu deduce că modulul este defect doar din neconcordanță. Nici schimbarea ID-ului nu certifică toate canalele. CSE-28 și CSE-32 explică diferența dintre identificare și validarea funcției.</p>
<h3>5. Dosarul C: informație veche</h3>
<p>Ceasul sintetic este comun: proba a fost capturată la 100 ms și folosită la 2500 ms. Regula exercițiului acceptă maximum 1000 ms vechime. Calculează vârsta și decide dacă acea probă poate îndeplini regula. Pragul este didactic, nu limită FTC universală.</p>
<p>Răspunsul trebuie să separe invalidarea datelor de diagnosticul transportului. O observație veche nu dovedește singură pierdere Wi-Fi; CSE-23 oferă și modelul unei cozi. Definește ce condiție nouă ar permite reluarea deciziei.</p>
<h3>6. Planul intervenției</h3>
<ol><li>Identifică ținta și baseline-ul.</li><li>Salvează dovezile și descrie intervalul acoperit.</li><li>Formulează cel puțin două ipoteze unde datele permit alternative.</li><li>Alege o verificare care le diferențiază.</li><li>Propune recuperarea și revenirea documentată.</li><li>Definește probele de validare și limitele concluziei.</li></ol>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/troubleshooting-the-control-system">REV — General Troubleshooting</a> este un reper pentru restrângerea sistematică a problemei. <a href="https://swehb.nasa.gov/spaces/SWEHBVD/pages/140640400/8.5+-+SW+Failure+Modes+and+Effects+Analysis">NASA FMEA</a> este reperul conceptual pentru efecte și bariere din CSE-34. Fișa și punctajul Atlas sunt propuneri proprii.</p>
<h3>7. Rubrica propusă</h3>
<table><thead><tr><th>Categorie</th><th>Maxim</th><th>Dovadă</th></tr></thead><tbody>
<tr><td>Identificare și baseline</td><td>20</td><td>Țintă, versiuni și necunoscute explicite</td></tr>
<tr><td>Conservarea dovezilor</td><td>20</td><td>Originale, timp și acoperire</td></tr>
<tr><td>Raționament</td><td>20</td><td>Ipoteze și probă diferențiatoare</td></tr>
<tr><td>Plan de recuperare</td><td>20</td><td>Compatibilitate, efecte și revenire</td></tr>
<tr><td>Validare și predare</td><td>20</td><td>Criterii, rezultate și limite</td></tr>
</tbody></table>
<p>Pragul educațional propus este 80/100, cu respectarea criteriilor critice ale fișei. Punctajul nu compensează date inventate, modificarea țintei greșite sau o intervenție care distruge dovada fără justificare. Evaluatorul consemnează rezultatul pentru partea efectiv administrată.</p>
<h3>8. Debrief și remedierea lacunelor</h3>
<p>După evaluare, revizuiește întâi deciziile care au consumat informație ori au lărgit problema. Leagă fiecare lacună de lecția necesară și repetă numai proba relevantă. Nu cere refacerea tuturor capitolelor pentru o eroare izolată de interpretare.</p>
<p>O reușită pe o singură configurație nu certifică orice model sau firmware. Fișa finală trebuie să spună ce a fost analizat, ce s-a executat și în ce condiții. Publicarea rubricii nu înseamnă că echipa sau robotul a promovat-o.</p>
<h3>Închiderea ramurii RO</h3>
<p>CSE-36 închide lista celor 36 de teme ale roadmap-ului. Închiderea editorială a nucleelor RO este distinctă de auditul complet, traducerea EN și validările hardware/media rămase, inclusiv tururile condiționate de versiune. Inventarul de închidere al repository-ului păstrează aceste diferențe.</p>

</section>
$english$ from 52059 for 3) where project_id='ftc-main' and id=999586;
update public.atlas_nodes set content=overlay(content placing $english$
$english$ from 31025 for 0) where project_id='ftc-main' and id=999586;
update public.atlas_nodes set content=overlay(content placing $english$<h3>Evaluare, glosar și provocare</h3>
<p>Explică de ce un ecran Android funcțional nu dovedește funcționarea motorului. Transformă 1.120 ticuri pe secundă în rpm pentru convenția exemplului și numește arborele. Propune o observație care separă o mapare greșită de o transmisie care patinează. Un răspuns bun precizează atât măsura, cât și concluzia pe care măsura nu o permite.</p>
<p><strong>Provocare.</strong> Primești o schemă cu un nume care indică alt port și un calcul care aplică aceeași reducere de două ori. Corectează documentele, justifică schimbările și spune ce verificare fizică mai este necesară. Nu trebuie să pornești un motor ca să identifici o contradicție în documente.</p>
$english$ from 29996 for 0) where project_id='ftc-main' and id=999586;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999586) is distinct from '154b25004853a2d2633e8ec70d81ccea' then raise exception 'Content changed: atlas_nodes/999586'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2188 and entity_type='node' and field_name='content' and language='en') is distinct from '6ae975a0a5ebef1a922fd85b84babe85' then raise exception 'Content changed: atlas_translations/2188'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$$english$ from 7568 for 13650) where project_id='ftc-main' and id=2188 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 7506 for 61) where project_id='ftc-main' and id=2188 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$<blockquote data-atlas-translation-status="ro-extensions-pending"><p><strong>Romanian extensions are available.</strong> The English lesson below does not yet include all Romanian additions. Device validation remains pending.</p></blockquote>
$english$ from 1 for 0) where project_id='ftc-main' and id=2188 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=2188 and entity_type='node' and field_name='content' and language='en') is distinct from '3c517965808e3df4b92202fffca3b843' then raise exception 'Content changed: atlas_translations/2188'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1727 and entity_type='node' and field_name='content' and language='en') is distinct from 'f114f12cfb080232da9bf6335bc8f4c4' then raise exception 'Content changed: atlas_translations/1727'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$$english$ from 6452 for 93577) where project_id='ftc-main' and id=1727 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 6390 for 61) where project_id='ftc-main' and id=1727 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$<blockquote data-atlas-translation-status="ro-extensions-pending"><p><strong>Romanian extensions are available.</strong> The English lesson below does not yet include all Romanian additions. Device validation remains pending.</p></blockquote>
$english$ from 1 for 0) where project_id='ftc-main' and id=1727 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1727 and entity_type='node' and field_name='content' and language='en') is distinct from '702bb1bcc2df272d09f679092e0b21a4' then raise exception 'Content changed: atlas_translations/1727'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=3019 and entity_type='node' and field_name='content' and language='en') is distinct from 'f83482f68f56b4a793ac90f4fae6f204' then raise exception 'Content changed: atlas_translations/3019'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$$english$ from 8526 for 57454) where project_id='ftc-main' and id=3019 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$<blockquote data-atlas-translation-status="ro-extensions-pending"><p><strong>Romanian extensions are available.</strong> The English lesson below does not yet include all Romanian additions. Device validation remains pending.</p></blockquote>
$english$ from 1 for 0) where project_id='ftc-main' and id=3019 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=3019 and entity_type='node' and field_name='content' and language='en') is distinct from '4323cb7187acca9838ddb98824900b7d' then raise exception 'Content changed: atlas_translations/3019'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999574) is distinct from '0af66c785ee61e08d86373b838a60825' then raise exception 'Content changed: atlas_nodes/999574'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $english$

$english$ from 47891 for 0) where project_id='ftc-main' and id=999574;
update public.atlas_nodes set content=overlay(content placing $english$<h3>Evaluare și surse vizuale</h3>

$english$ from 47435 for 0) where project_id='ftc-main' and id=999574;
update public.atlas_nodes set content=overlay(content placing $english$

$english$ from 23023 for 0) where project_id='ftc-main' and id=999574;
update public.atlas_nodes set content=overlay(content placing $english$<h3>Evaluare, glosar și continuare</h3>

$english$ from 22732 for 0) where project_id='ftc-main' and id=999574;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999574) is distinct from 'a9fd2713f294dda75ea771b3d2049f47' then raise exception 'Content changed: atlas_nodes/999574'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1607 and entity_type='node' and field_name='content' and language='en') is distinct from '2c00ef350508c714d1309af9ba49d0d9' then raise exception 'Content changed: atlas_translations/1607'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$$english$ from 6730 for 19186) where project_id='ftc-main' and id=1607 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 6668 for 61) where project_id='ftc-main' and id=1607 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$<blockquote data-atlas-translation-status="ro-extensions-pending"><p><strong>Romanian extensions are available.</strong> The English lesson below does not yet include all Romanian additions. Device validation remains pending.</p></blockquote>
$english$ from 1 for 0) where project_id='ftc-main' and id=1607 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1607 and entity_type='node' and field_name='content' and language='en') is distinct from '44734c3f7c0c2102717ad92ab75f6447' then raise exception 'Content changed: atlas_translations/1607'; end if; end $guard$;
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1444 and entity_type='node' and field_name='content' and language='en') is distinct from '2e8c4c82540b18acb09895ac857c276d' then raise exception 'Content changed: atlas_translations/1444'; end if; end $guard$;
update public.atlas_translations set value=overlay(value placing $english$$english$ from 10692 for 24509) where project_id='ftc-main' and id=1444 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$$english$ from 10619 for 72) where project_id='ftc-main' and id=1444 and entity_type='node' and field_name='content' and language='en';
update public.atlas_translations set value=overlay(value placing $english$<blockquote data-field-view-translation-status="FV-DRAW-01-pending"><p><strong>Romanian expansion available.</strong> The Field View drawing, seasonal background guide, and source catalog have been published in Romanian. This earlier English revision does not yet include that extension. Android compilation and Control Hub validation remain pending.</p></blockquote>

$english$ from 1 for 0) where project_id='ftc-main' and id=1444 and entity_type='node' and field_name='content' and language='en';
do $guard$ begin if (select md5(value) from public.atlas_translations where project_id='ftc-main' and id=1444 and entity_type='node' and field_name='content' and language='en') is distinct from 'd8577170187e1b5b8173976f65a70455' then raise exception 'Content changed: atlas_translations/1444'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999484) is distinct from 'bc9d4a97a372e0a1462ed9910d6d0f1b' then raise exception 'Content changed: atlas_nodes/999484'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $english$9. Verificare de înțelegere</h3>
<details><summary>De ce folosim (0,0) pentru imagine și tot (0,0) pentru robotul din centru?</summary><p>Metodele din exemplu au cadre implicite diferite: imaginea folosește page frame, conturul field frame. Valorile egale nu indică aceeași poziție fizică între cadre.</p></details>
<details><summary>Dacă aleg BIOBUZZ în Config, am actualizat și harta AprilTag?</summary><p>Nu. Indexul schimbă calea imaginii. Harta de tag-uri și localizarea au configurații și surse separate.</p></details>
<details><summary>Pot folosi pentru toate sezoanele o fotografie făcută din tribune?</summary><p>Perspectiva și porțiunile ascunse fac maparea geometrică dificilă. Alege o imagine top-down din sursele de mai sus; testează reperele înainte de integrare.</p></details>
<h3>$english$ from 44681 for 0) where project_id='ftc-main' and id=999484;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999484) is distinct from 'c2ac07f0fcd143b9421a0e629a6491e4' then raise exception 'Content changed: atlas_nodes/999484'; end if; end $guard$;
commit;

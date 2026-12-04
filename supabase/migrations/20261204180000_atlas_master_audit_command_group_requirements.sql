-- Atlas audit: sequential command groups retain subsystem requirements.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_command_group_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_command_group_patches values
(999536, 82, $atlas_text$dc89e2aeb3306b0696dd28b4bfd2a36f$atlas_text$, $atlas_text$0a19700ecef42f55a2771f21f266841b$atlas_text$, 3, $atlas_text$<h2>Laborator fără motoare: urmărește lifecycle-ul</h2>$atlas_text$, $atlas_text$<h3>Cine deține șasiul după ce alinierea s-a terminat?</h3>
<p>Robotul se aliniază cu șasiul, apoi ridică un braț. Alinierea folosește <code>Drive</code>, iar ridicarea folosește <code>Arm</code>. Ai de ales ce contract vrei pentru secvență. Poate fi necesar ca șasiul să rămână rezervat până când brațul ajunge într-o poziție sigură. Dacă brațul se poate mișca în timp ce operatorul conduce, comanda manuală ar trebui să primească din nou <code>Drive</code> imediat după aliniere.</p>
<p>Notează cu \(R(c)\) mulțimea resurselor declarate de comanda \(c\). Dacă framework-ul rezervă toate resursele grupului la admitere, atunci pentru această secvență:</p>
\[
R(\mathrm{grup})=R(\mathrm{aliniere})\cup R(\mathrm{brat})
=\{\mathrm{Drive},\mathrm{Arm}\}.
\]
<p>Într-o astfel de implementare, comanda activă din interior poate lucra doar cu brațul, dar schedulerul încă vede grupul drept proprietar al ambelor resurse. Când coordonezi două comenzi programate separat, resursele alăturate pot avea proprietari diferiți. Coordonatorul trebuie să lanseze etapa de braț numai după o finalizare acceptată a alinierii. La o întrerupere sau la un timeout, etapa următoare nu pornește automat.</p>
<table><thead><tr><th>Contractul acțiunii</th><th>Ce se întâmplă cu Drive în faza brațului</th><th>Ce urmărești în log</th></tr></thead><tbody>
<tr><td>Secvența păstrează exclusiv șasiul până la final.</td><td>Comanda implicită așteaptă.</td><td>Încheierea alinierii, sfârșitul grupului și prima execuție manuală.</td></tr>
<tr><td>După aliniere, brațul nu mai depinde de șasiu.</td><td>Comanda implicită poate reveni.</td><td>Finalizarea acceptată a alinierii, pornirea brațului și proprietarii celor două resurse.</td></tr>
</tbody></table>
<p>Rezervarea unei resurse reglează admiterea comenzilor. Ca să menții șasiul oprit în faza brațului, definește și comportamentul de ieșire al alinierii ori al subsistemului. Un requirement singur nu trimite zero la motoare. Pentru diagnostic, începe fără actuatoare: înregistrează numărul iterației, proprietarul și apelurile de lifecycle. Astfel vezi când se schimbă proprietarul înainte să pui în mișcare hardware-ul.</p>
<p><strong>Exersează.</strong> Dacă brațul ar bloca roțile în timpul ridicării, care contract exprimă mai bine acțiunea? Cine trebuie să anuleze etapa brațului dacă alinierea s-a întrerupt?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=command-group-requirements">Compară proprietarii în cele două variante</a> · <a href="https://ftcprogrammingatlas.com/node/999539">Verifică ordinea efectivă în FTCLib 2.1.1</a></p>
<h2>Laborator fără motoare: urmărește lifecycle-ul</h2>$atlas_text$, $atlas_text$<h3>Cine deține șasiul după ce alinierea s-a terminat?</h3>
<p>Robotul se aliniază cu șasiul, apoi ridică un braț. Alinierea folosește <code>Drive</code>, iar ridicarea folosește <code>Arm</code>. Ai de ales ce contract vrei pentru secvență. Poate fi necesar ca șasiul să rămână rezervat până când brațul ajunge într-o poziție sigură. Dacă brațul se poate mișca în timp ce operatorul conduce, comanda manuală ar trebui să primească din nou <code>Drive</code> imediat după aliniere.</p>
<p>Notează cu \(R(c)\) mulțimea resurselor declarate de comanda \(c\). Dacă framework-ul rezervă toate resursele grupului la admitere, atunci pentru această secvență:</p>
\[
R(\mathrm{grup})=R(\mathrm{aliniere})\cup R(\mathrm{brat})
=\{\mathrm{Drive},\mathrm{Arm}\}.
\]
<p>Într-o astfel de implementare, comanda activă din interior poate lucra doar cu brațul, dar schedulerul încă vede grupul drept proprietar al ambelor resurse. Când coordonezi două comenzi programate separat, resursele alăturate pot avea proprietari diferiți. Coordonatorul trebuie să lanseze etapa de braț numai după o finalizare acceptată a alinierii. La o întrerupere sau la un timeout, etapa următoare nu pornește automat.</p>
<table><thead><tr><th>Contractul acțiunii</th><th>Ce se întâmplă cu Drive în faza brațului</th><th>Ce urmărești în log</th></tr></thead><tbody>
<tr><td>Secvența păstrează exclusiv șasiul până la final.</td><td>Comanda implicită așteaptă.</td><td>Încheierea alinierii, sfârșitul grupului și prima execuție manuală.</td></tr>
<tr><td>După aliniere, brațul nu mai depinde de șasiu.</td><td>Comanda implicită poate reveni.</td><td>Finalizarea acceptată a alinierii, pornirea brațului și proprietarii celor două resurse.</td></tr>
</tbody></table>
<p>Rezervarea unei resurse reglează admiterea comenzilor. Ca să menții șasiul oprit în faza brațului, definește și comportamentul de ieșire al alinierii ori al subsistemului. Un requirement singur nu trimite zero la motoare. Pentru diagnostic, începe fără actuatoare: înregistrează numărul iterației, proprietarul și apelurile de lifecycle. Astfel vezi când se schimbă proprietarul înainte să pui în mișcare hardware-ul.</p>
<p><strong>Exersează.</strong> Dacă brațul ar bloca roțile în timpul ridicării, care contract exprimă mai bine acțiunea? Cine trebuie să anuleze etapa brațului dacă alinierea s-a întrerupt?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=command-group-requirements&amp;team=1">Compară proprietarii în cele două variante</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-85">Verifică ordinea efectivă în FTCLib 2.1.1</a></p>
<h2>Laborator fără motoare: urmărește lifecycle-ul</h2>$atlas_text$),
(999536, 82, $atlas_text$dc89e2aeb3306b0696dd28b4bfd2a36f$atlas_text$, $atlas_text$0a19700ecef42f55a2771f21f266841b$atlas_text$, 1, $atlas_text$href="https://ftcprogrammingatlas.com/node/999537"$atlas_text$, $atlas_text$href="https://ftcprogrammingatlas.com/node/999537"$atlas_text$, $atlas_text$href="https://ftcprogrammingatlas.com/#team-1-node-83"$atlas_text$),
(999536, 82, $atlas_text$dc89e2aeb3306b0696dd28b4bfd2a36f$atlas_text$, $atlas_text$0a19700ecef42f55a2771f21f266841b$atlas_text$, 2, $atlas_text$href="https://ftcprogrammingatlas.com/node/999539"$atlas_text$, $atlas_text$href="https://ftcprogrammingatlas.com/node/999539"$atlas_text$, $atlas_text$href="https://ftcprogrammingatlas.com/#team-1-node-85"$atlas_text$),
(999539, 85, $atlas_text$e3f3026c81bfe86d45ab839683c19dcf$atlas_text$, $atlas_text$20157d0dbb60981ee418af282ba153aa$atlas_text$, 1, $atlas_text$<h2>Surse pentru verificările practice</h2>$atlas_text$, $atlas_text$<h3>De ce comanda implicită revine abia după ultimul copil?</h3>
<p>În FTCLib 2.1.1, <code>SequentialCommandGroup.addCommands()</code> adună cerințele copiilor, iar schedulerul programează grupul cu toate aceste cerințe. Dacă alinierea cere <code>Drive</code> și ridicarea cere <code>Arm</code>, grupul rămâne proprietar pentru ambele inclusiv când execută doar ridicarea. Regula explică de ce un <code>Drive.periodic()</code> care continuă să apară în log nu dovedește că a revenit comanda implicită.</p>
<table><thead><tr><th>Moment</th><th>Ce face grupul</th><th>Ce face comanda implicită pe Drive</th></tr></thead><tbody>
<tr><td>Iterațiile 1–3.</td><td>Execută alinierea. În iterația 3 apelează <code>end(false)</code> pentru aliniere și inițializează comanda brațului.</td><td>Drive este rezervat.</td></tr>
<tr><td>Iterațiile 4–7.</td><td>Execută comanda brațului. La finalul grupului, schedulerul eliberează ambele cerințe.</td><td>Schedulerul o poate inițializa la sfârșitul iterației 7, dacă Drive rămâne liber.</td></tr>
<tr><td>Iterația 8.</td><td>Secvența s-a încheiat.</td><td>Prima execuție a comenzii manuale implicite, în ipotezele exemplului.</td></tr>
</tbody></table>
<p>Comparația folosește o comandă implicită care cere numai <code>Drive</code>, fără alte programări între timp. Cu etape programate separat și <code>Drive</code> eliberat la finalul iterației 3, prima execuție manuală poate fi la iterația 4, în paralel cooperativ cu brațul. Cât timp secvența rulează, o cerere <em>explicită</em> pentru <code>Drive</code> poate în schimb întrerupe întregul grup dacă acesta este întreruptibil. Atunci copilul activ primește <code>end(true)</code>. O comandă implicită eligibilă doar când resursa e liberă și o cerere explicită urmează reguli diferite.</p>
<p>Pentru probă, urmărește <code>initialize()</code>, <code>execute()</code> și <code>end(interrupted)</code> ale fiecărui copil și ale comenzii implicite. Compară jurnalul cu proprietarul raportat de <code>CommandScheduler.requiring(drive)</code> înainte și după <code>run()</code>. Dacă logul conține <code>initialize()</code> la iterația 7 și prima aplicare manuală abia la 8, diferența poate fi normală: depinde dacă noua comandă scrie deja din <code>initialize()</code> sau abia din <code>execute()</code>.</p>
<p><strong>Exersează.</strong> Dacă brațul are nevoie de încă trei iterații, când se mută prima execuție manuală? Ce apel de final aștepți la braț dacă grupul e întrerupt în acea etapă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=command-group-requirements">Modifică durata etapei de braț în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999536">Alege contractul de rezervare pentru secvență</a> · <a href="https://github.com/FTCLib/FTCLib/blob/v2.1.1/core/src/main/java/com/arcrobotics/ftclib/command/SequentialCommandGroup.java">FTCLib 2.1.1 · SequentialCommandGroup</a> · <a href="https://github.com/FTCLib/FTCLib/blob/v2.1.1/core/src/main/java/com/arcrobotics/ftclib/command/CommandScheduler.java">FTCLib 2.1.1 · CommandScheduler</a></p>
<h2>Surse pentru verificările practice</h2>$atlas_text$, $atlas_text$<h3>De ce comanda implicită revine abia după ultimul copil?</h3>
<p>În FTCLib 2.1.1, <code>SequentialCommandGroup.addCommands()</code> adună cerințele copiilor, iar schedulerul programează grupul cu toate aceste cerințe. Dacă alinierea cere <code>Drive</code> și ridicarea cere <code>Arm</code>, grupul rămâne proprietar pentru ambele inclusiv când execută doar ridicarea. Regula explică de ce un <code>Drive.periodic()</code> care continuă să apară în log nu dovedește că a revenit comanda implicită.</p>
<table><thead><tr><th>Moment</th><th>Ce face grupul</th><th>Ce face comanda implicită pe Drive</th></tr></thead><tbody>
<tr><td>Iterațiile 1–3.</td><td>Execută alinierea. În iterația 3 apelează <code>end(false)</code> pentru aliniere și inițializează comanda brațului.</td><td>Drive este rezervat.</td></tr>
<tr><td>Iterațiile 4–7.</td><td>Execută comanda brațului. La finalul grupului, schedulerul eliberează ambele cerințe.</td><td>Schedulerul o poate inițializa la sfârșitul iterației 7, dacă Drive rămâne liber.</td></tr>
<tr><td>Iterația 8.</td><td>Secvența s-a încheiat.</td><td>Prima execuție a comenzii manuale implicite, în ipotezele exemplului.</td></tr>
</tbody></table>
<p>Comparația folosește o comandă implicită care cere numai <code>Drive</code>, fără alte programări între timp. Cu etape programate separat și <code>Drive</code> eliberat la finalul iterației 3, prima execuție manuală poate fi la iterația 4, în paralel cooperativ cu brațul. Cât timp secvența rulează, o cerere <em>explicită</em> pentru <code>Drive</code> poate în schimb întrerupe întregul grup dacă acesta este întreruptibil. Atunci copilul activ primește <code>end(true)</code>. O comandă implicită eligibilă doar când resursa e liberă și o cerere explicită urmează reguli diferite.</p>
<p>Pentru probă, urmărește <code>initialize()</code>, <code>execute()</code> și <code>end(interrupted)</code> ale fiecărui copil și ale comenzii implicite. Compară jurnalul cu proprietarul raportat de <code>CommandScheduler.requiring(drive)</code> înainte și după <code>run()</code>. Dacă logul conține <code>initialize()</code> la iterația 7 și prima aplicare manuală abia la 8, diferența poate fi normală: depinde dacă noua comandă scrie deja din <code>initialize()</code> sau abia din <code>execute()</code>.</p>
<p><strong>Exersează.</strong> Dacă brațul are nevoie de încă trei iterații, când se mută prima execuție manuală? Ce apel de final aștepți la braț dacă grupul e întrerupt în acea etapă?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=command-group-requirements&amp;team=1">Modifică durata etapei de braț în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-82">Alege contractul de rezervare pentru secvență</a> · <a href="https://github.com/FTCLib/FTCLib/blob/v2.1.1/core/src/main/java/com/arcrobotics/ftclib/command/SequentialCommandGroup.java">FTCLib 2.1.1 · SequentialCommandGroup</a> · <a href="https://github.com/FTCLib/FTCLib/blob/v2.1.1/core/src/main/java/com/arcrobotics/ftclib/command/CommandScheduler.java">FTCLib 2.1.1 · CommandScheduler</a></p>
<h2>Surse pentru verificările practice</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_command_group_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_command_group_patches where public_id=item.public_id order by ordinal loop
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

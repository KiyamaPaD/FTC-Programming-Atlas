-- Atlas audit: distinguish the active hot reload from the installed APK.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_sloth_provenance_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_sloth_provenance_patches values
(999533, 79, $atlas_text$b0a613112646d418511a40b3299b8970$atlas_text$, $atlas_text$184830bcb28b35d4d9aeb8053ddd586f$atlas_text$, 1, $atlas_text$<h2>Termeni și unități</h2>$atlas_text$, $atlas_text$<h3>Verifică separat upload-ul, activarea și APK-ul instalat</h3>
<p>Pornește de la o instalare completă cunoscută. Într-un OpMode de probă fără comenzi de mișcare, afișează un marcaj dintr-o clasă TeamCode eligibilă pentru reload și păstrează separat identificatorul APK-ului instalat. Pentru primul marcaj, poți folosi rezultatul unei metode care întoarce <code>"logic-01"</code>, schimbată apoi în <code>"logic-02"</code>. Un câmp <code>static final String</code> inițializat cu un literal poate fi înlocuit cu valoarea sa la compilarea clasei care îl citește, ceea ce îngreunează interpretarea probei.</p>
<table><thead><tr><th>Etapă</th><th>Marcaj logic așteptat</th><th>APK instalat</th></tr></thead><tbody>
<tr><td>Rulare inițială.</td><td>logic-01</td><td>Revizia 1</td></tr>
<tr><td>Upload reușit în timpul OpMode-ului.</td><td>OpMode-ul în curs arată logic-01.</td><td>Revizia 1</td></tr>
<tr><td>OpMode-ul s-a încheiat și pornești o rulare nouă după procesarea schimbării.</td><td>logic-02, dacă schimbarea este eligibilă și a fost încărcată.</td><td>Revizia 1</td></tr>
<tr><td>Restart după activare.</td><td>logic-02 poate persista pe robot.</td><td>Revizia 1</td></tr>
</tbody></table>
<p>Dacă testul modifică o clasă <code>@Pinned</code> sau o subclasă care intră sub această regulă, verifică modificarea prin instalare completă. Procedează la fel pentru schimbări de dependențe. Pentru proba de release, urmează configurația documentată de Sloth care execută <code>removeSlothRemote</code> înaintea instalării complete și verifică iar marcajul la INIT.</p>
<p><strong>Exersează.</strong> Dacă după restart încă vezi logic-02, ce verifici ca să afli dacă revizia 2 este în APK sau în codul încărcat dinamic?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=sloth-reload-provenance">Compară APK-ul cu componenta activă în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999534">Continuă cu verificarea setărilor în Slothboard</a> · <a href="https://github.com/Dairy-Foundation/Sloth">Dairy Foundation · Limitele reload-ului și taskurile Gradle</a></p>
<h2>Termeni și unități</h2>$atlas_text$, $atlas_text$<h3>Verifică separat upload-ul, activarea și APK-ul instalat</h3>
<p>Pornește de la o instalare completă cunoscută. Într-un OpMode de probă fără comenzi de mișcare, afișează un marcaj dintr-o clasă TeamCode eligibilă pentru reload și păstrează separat identificatorul APK-ului instalat. Pentru primul marcaj, poți folosi rezultatul unei metode care întoarce <code>"logic-01"</code>, schimbată apoi în <code>"logic-02"</code>. Un câmp <code>static final String</code> inițializat cu un literal poate fi înlocuit cu valoarea sa la compilarea clasei care îl citește, ceea ce îngreunează interpretarea probei.</p>
<table><thead><tr><th>Etapă</th><th>Marcaj logic așteptat</th><th>APK instalat</th></tr></thead><tbody>
<tr><td>Rulare inițială.</td><td>logic-01</td><td>Revizia 1</td></tr>
<tr><td>Upload reușit în timpul OpMode-ului.</td><td>OpMode-ul în curs arată logic-01.</td><td>Revizia 1</td></tr>
<tr><td>OpMode-ul s-a încheiat și pornești o rulare nouă după procesarea schimbării.</td><td>logic-02, dacă schimbarea este eligibilă și a fost încărcată.</td><td>Revizia 1</td></tr>
<tr><td>Restart după activare.</td><td>logic-02 poate persista pe robot.</td><td>Revizia 1</td></tr>
</tbody></table>
<p>Dacă testul modifică o clasă <code>@Pinned</code> sau o subclasă care intră sub această regulă, verifică modificarea prin instalare completă. Procedează la fel pentru schimbări de dependențe. Pentru proba de release, urmează configurația documentată de Sloth care execută <code>removeSlothRemote</code> înaintea instalării complete și verifică iar marcajul la INIT.</p>
<p><strong>Exersează.</strong> Dacă după restart încă vezi logic-02, ce verifici ca să afli dacă revizia 2 este în APK sau în codul încărcat dinamic?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=sloth-reload-provenance&amp;team=1">Compară APK-ul cu componenta activă în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-80">Continuă cu verificarea setărilor în Slothboard</a> · <a href="https://github.com/Dairy-Foundation/Sloth">Dairy Foundation · Limitele reload-ului și taskurile Gradle</a></p>
<h2>Termeni și unități</h2>$atlas_text$),
(999534, 80, $atlas_text$4c410965656373bb73abb71fbf551114$atlas_text$, $atlas_text$23dc45457eccea7ae2c2d970f201807e$atlas_text$, 1, $atlas_text$<h2>Road Runner fără vanilla Dashboard</h2>$atlas_text$, $atlas_text$<h3>Urmărește trei indicii când o setare apare cu valoarea veche</h3>
<p>Într-o probă pasivă, afișează un marcaj al codului, valoarea citită de OpMode din câmpul clasei marcate cu <code>@Config</code> și rezultatul care folosește valoarea. De exemplu, pornește cu <code>SCALE = 2.0</code> și afișează <code>3.0 * SCALE</code>. Schimbă <code>SCALE</code> în 4,0 din browser și verifică în aceeași iterație dacă valoarea citită devine 4,0 și rezultatul devine 12,0. Citește câmpul în loop pentru această probă.</p>
<ul><li>Dacă marcajul logic rămâne vechi după încheierea OpMode-ului, verifică întâi dacă modificarea era eligibilă și a fost activată.</li><li>Dacă marcajul e nou, iar câmpul lipsește din browser, verifică adnotarea, providerul instalat și clientul web conectat la Hub-ul vizat.</li><li>Dacă OpMode-ul arată 4,0 drept valoare citită, dar rezultatul rămâne 6,0, urmărește unde este calculat acel rezultat și dacă folosește o copie veche a câmpului.</li></ul>
<p>O editare a valorii din browser servește drept probă de comunicare cu runtime-ul. O modificare a inițializatorului în TeamCode este o probă separată de deploy. Notează valoarea observată după fiecare etapă, inclusiv după restart, fiindcă persistența codului încărcat și persistența valorilor editate sunt întrebări diferite. Dacă schimbi providerul Dashboard, verifică arborele dependențelor și instalează complet noul APK înainte de a repeta proba.</p>
<p><strong>Exersează.</strong> Dacă noul marcaj logic apare după reload, ce verificări mai trebuie să treacă înainte să atribui funcționarea unui provider nou?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=sloth-reload-provenance">Încearcă o schimbare de dependență în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999533">Revino la protocolul pentru marcaje</a> · <a href="https://github.com/Dairy-Foundation/Sloth#ftc-dashboard">Dairy Foundation · FTC Dashboard și Slothboard</a></p>
<h2>Road Runner fără vanilla Dashboard</h2>$atlas_text$, $atlas_text$<h3>Urmărește trei indicii când o setare apare cu valoarea veche</h3>
<p>Într-o probă pasivă, afișează un marcaj al codului, valoarea citită de OpMode din câmpul clasei marcate cu <code>@Config</code> și rezultatul care folosește valoarea. De exemplu, pornește cu <code>SCALE = 2.0</code> și afișează <code>3.0 * SCALE</code>. Schimbă <code>SCALE</code> în 4,0 din browser și verifică în aceeași iterație dacă valoarea citită devine 4,0 și rezultatul devine 12,0. Citește câmpul în loop pentru această probă.</p>
<ul><li>Dacă marcajul logic rămâne vechi după încheierea OpMode-ului, verifică întâi dacă modificarea era eligibilă și a fost activată.</li><li>Dacă marcajul e nou, iar câmpul lipsește din browser, verifică adnotarea, providerul instalat și clientul web conectat la Hub-ul vizat.</li><li>Dacă OpMode-ul arată 4,0 drept valoare citită, dar rezultatul rămâne 6,0, urmărește unde este calculat acel rezultat și dacă folosește o copie veche a câmpului.</li></ul>
<p>O editare a valorii din browser servește drept probă de comunicare cu runtime-ul. O modificare a inițializatorului în TeamCode este o probă separată de deploy. Notează valoarea observată după fiecare etapă, inclusiv după restart, fiindcă persistența codului încărcat și persistența valorilor editate sunt întrebări diferite. Dacă schimbi providerul Dashboard, verifică arborele dependențelor și instalează complet noul APK înainte de a repeta proba.</p>
<p><strong>Exersează.</strong> Dacă noul marcaj logic apare după reload, ce verificări mai trebuie să treacă înainte să atribui funcționarea unui provider nou?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=sloth-reload-provenance&amp;team=1">Încearcă o schimbare de dependență în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-79">Revino la protocolul pentru marcaje</a> · <a href="https://github.com/Dairy-Foundation/Sloth#ftc-dashboard">Dairy Foundation · FTC Dashboard și Slothboard</a></p>
<h2>Road Runner fără vanilla Dashboard</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_sloth_provenance_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_sloth_provenance_patches where public_id=item.public_id order by ordinal loop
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

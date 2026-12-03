-- Autonomy audit: Circular hue and wrapped color masks.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_hue_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_hue_patches values
  (999504, 49, $atlas_text$1e48a8a51657380509ca711ab94b23cf$atlas_text$, $atlas_text$773ba675513eb1166409c163ca88f771$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Construiește masca roșie la trecerea dintre 179 și 0</h3>
<p>Într-o imagine HSV pe 8 biți produsă prin <code>COLOR_RGB2HSV</code>, o nuanță la codul 179 este lângă 0 pe cercul culorilor. Dacă vrei roșu în jurul lui 0 cu toleranța de 6 coduri, raze de câte 12° în ambele sensuri, pixelii eligibili au \(H\in[174,179]\cup[0,6]\). Codul 173 este la 7 pași de 0 și cade în afara măștii. Codul 174 este exact pe margine și intră.</p>
<p><code>Core.inRange</code> primește câte o limită inferioară și superioară pentru fiecare canal. Pentru masca joasă poți folosi limitele <code>Scalar(0, 100, 60)</code> și <code>Scalar(6, 255, 255)</code>. Pentru masca înaltă schimbi numai limitele de hue la 174 și 179. Unești cele două rezultate cu <code>Core.bitwise_or</code>. Fiecare mască are 255 pentru pixelii eligibili și 0 pentru restul. Un pixel poate trece prin oricare ramură, iar ambele verifică aceleași praguri inclusive pentru S și V.</p>
<table><thead><tr><th>Pixel HSV</th><th>Verdict</th><th>De ce</th></tr></thead><tbody>
<tr><td>(178, 210, 180)</td><td>Acceptat</td><td>Intră în intervalul înalt.</td></tr>
<tr><td>(3, 210, 180)</td><td>Acceptat</td><td>Intră în intervalul jos.</td></tr>
<tr><td>(178, 55, 180)</td><td>Respins</td><td>Saturația este sub 100.</td></tr>
<tr><td>(3, 210, 45)</td><td>Respins</td><td>Valoarea este sub 60.</td></tr>
</tbody></table>
<p>Dacă adaptezi <code>FreshColorProcessor</code>, alocă masca a doua o singură dată ca <code>Mat</code> reutilizabil și elibereaz-o odată cu celelalte resurse ale procesorului. Schimbă masca înainte de momente sau contururi. Dacă două regiuni roșii sunt separate, păstrează decizia pe contururi individuale când urmărești un obiect. Un pixel la marginea intervalului poate intra sau ieși la o variație mică a culorii, deci inspectează masca pe secvențe cu umbră și reflexii. Pragurile din tabel sunt didactice.</p>
<p><strong>Exersează.</strong> Ce se întâmplă cu HSV (179, 100, 60)? Ce coduri înalte incluzi dacă lărgești toleranța de la 6 la 10?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=hue-circular-mask">Încearcă pragul circular în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999594">Dedu distanța circulară și efectul saturației</a> · <a href="https://docs.opencv.org/4.x/da/d97/tutorial_threshold_inRange.html">OpenCV inRange</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Construiește masca roșie la trecerea dintre 179 și 0</h3>
<p>Într-o imagine HSV pe 8 biți produsă prin <code>COLOR_RGB2HSV</code>, o nuanță la codul 179 este lângă 0 pe cercul culorilor. Dacă vrei roșu în jurul lui 0 cu toleranța de 6 coduri, raze de câte 12° în ambele sensuri, pixelii eligibili au \(H\in[174,179]\cup[0,6]\). Codul 173 este la 7 pași de 0 și cade în afara măștii. Codul 174 este exact pe margine și intră.</p>
<p><code>Core.inRange</code> primește câte o limită inferioară și superioară pentru fiecare canal. Pentru masca joasă poți folosi limitele <code>Scalar(0, 100, 60)</code> și <code>Scalar(6, 255, 255)</code>. Pentru masca înaltă schimbi numai limitele de hue la 174 și 179. Unești cele două rezultate cu <code>Core.bitwise_or</code>. Fiecare mască are 255 pentru pixelii eligibili și 0 pentru restul. Un pixel poate trece prin oricare ramură, iar ambele verifică aceleași praguri inclusive pentru S și V.</p>
<table><thead><tr><th>Pixel HSV</th><th>Verdict</th><th>De ce</th></tr></thead><tbody>
<tr><td>(178, 210, 180)</td><td>Acceptat</td><td>Intră în intervalul înalt.</td></tr>
<tr><td>(3, 210, 180)</td><td>Acceptat</td><td>Intră în intervalul jos.</td></tr>
<tr><td>(178, 55, 180)</td><td>Respins</td><td>Saturația este sub 100.</td></tr>
<tr><td>(3, 210, 45)</td><td>Respins</td><td>Valoarea este sub 60.</td></tr>
</tbody></table>
<p>Dacă adaptezi <code>FreshColorProcessor</code>, alocă masca a doua o singură dată ca <code>Mat</code> reutilizabil și elibereaz-o odată cu celelalte resurse ale procesorului. Schimbă masca înainte de momente sau contururi. Dacă două regiuni roșii sunt separate, păstrează decizia pe contururi individuale când urmărești un obiect. Un pixel la marginea intervalului poate intra sau ieși la o variație mică a culorii, deci inspectează masca pe secvențe cu umbră și reflexii. Pragurile din tabel sunt didactice.</p>
<p><strong>Exersează.</strong> Ce se întâmplă cu HSV (179, 100, 60)? Ce coduri înalte incluzi dacă lărgești toleranța de la 6 la 10?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=hue-circular-mask&amp;team=1">Încearcă pragul circular în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-139">Dedu distanța circulară și efectul saturației</a> · <a href="https://docs.opencv.org/4.x/da/d97/tutorial_threshold_inRange.html">OpenCV inRange</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999594, 139, $atlas_text$6361d81f6227242d71dcda5c861a4e0a$atlas_text$, $atlas_text$afb4129064f2c6517e900a0ec2f293f0$atlas_text$, 1, $atlas_text$<h2>5. Mini-laborator în intake</h2>$atlas_text$, $atlas_text$<h3>Măsoară diferența de hue pe un cerc</h3>
<p>Pe un ceas, ora 11 este la un pas de ora 12. Dacă tai cadranul la 12 și scrii numerele într-un șir, aceeași vecinătate arată ca o distanță de 11. Nuanța din HSV are aceeași proprietate. Pentru camera modelată aici, OpenCV codifică o rotație în 180 de trepte, de la 0 la 179. Când compari două coduri valide \(h_1,h_2\), poți merge în două sensuri pe cerc. Un drum are lungimea diferenței absolute, iar celălalt completează cercul:</p>
\[
d=|h_1-h_2|,\qquad d_H=\min(d,180-d).
\]
<p>Între 178 și 2, diferența obișnuită este 176. Trecând prin 179 și 0 ajungi în 4 pași, echivalentul a 8°. Între 5 și 20, drumul drept pe șir este și cel mai scurt pe cerc, cu 15 pași. Pentru hue în grade, perioada din aceeași formulă este 360. Prototipurile RGB normalizate de mai sus rămân puncte în spațiul RGB și folosesc distanțele lor obișnuite.</p>
<h3>De ce un hue apropiat poate fi o dovadă slabă</h3>
<p>La două citiri aproape gri, \((100,99,98)\) și \((100,98,99)\), maximul este același iar diferența dintre maxim și minim este doar 2. Când roșul este maxim și diferența \(M-m\) este pozitivă, nuanța în grade se calculează ca \(60(G-B)/(M-m)\), readusă în intervalul \([0,360)\). Verifică numărătorul: în prima citire este +1, în a doua −1. Obții 30° și 330°, adică o diferență circulară de 60°, deși canalele G și B s-au modificat cu doar o unitate fiecare. Saturația ambelor citiri este \(2/100=0{,}02\). Hue este sensibil aici fiindcă numitorul este mic. Dacă toate canalele coincid, hue nu mai oferă informație despre o nuanță distinctă.</p>
<p>Pentru clase colorate, verifică mai întâi dacă pixelul are suficient semnal și saturație, apoi întreabă cât de apropiată este nuanța de prototip. Calibrează pragurile pe date nemăsurate la training. Dacă o clasă neutră contează în strategie, poți decide pentru ea folosind alte indicii decât nuanța. Această distanță măsoară diferența dintre codurile de hue și este doar o parte din clasificare.</p>
<p><strong>Exersează.</strong> Calculează distanța circulară dintre 177 și 4. Apoi compară două scene cu aceeași distanță de hue, una cu S=40 și una cu S=220. Care trece pragul S=100?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=hue-circular-mask">Compară distanțele și pragul de saturație în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999504">Construiește masca roșie în OpenCV</a> · <a href="https://docs.opencv.org/4.x/de/d25/imgproc_color_conversions.html">Conversia RGB–HSV în OpenCV</a></p>
<h2>5. Mini-laborator în intake</h2>$atlas_text$, $atlas_text$<h3>Măsoară diferența de hue pe un cerc</h3>
<p>Pe un ceas, ora 11 este la un pas de ora 12. Dacă tai cadranul la 12 și scrii numerele într-un șir, aceeași vecinătate arată ca o distanță de 11. Nuanța din HSV are aceeași proprietate. Pentru camera modelată aici, OpenCV codifică o rotație în 180 de trepte, de la 0 la 179. Când compari două coduri valide \(h_1,h_2\), poți merge în două sensuri pe cerc. Un drum are lungimea diferenței absolute, iar celălalt completează cercul:</p>
\[
d=|h_1-h_2|,\qquad d_H=\min(d,180-d).
\]
<p>Între 178 și 2, diferența obișnuită este 176. Trecând prin 179 și 0 ajungi în 4 pași, echivalentul a 8°. Între 5 și 20, drumul drept pe șir este și cel mai scurt pe cerc, cu 15 pași. Pentru hue în grade, perioada din aceeași formulă este 360. Prototipurile RGB normalizate de mai sus rămân puncte în spațiul RGB și folosesc distanțele lor obișnuite.</p>
<h3>De ce un hue apropiat poate fi o dovadă slabă</h3>
<p>La două citiri aproape gri, \((100,99,98)\) și \((100,98,99)\), maximul este același iar diferența dintre maxim și minim este doar 2. Când roșul este maxim și diferența \(M-m\) este pozitivă, nuanța în grade se calculează ca \(60(G-B)/(M-m)\), readusă în intervalul \([0,360)\). Verifică numărătorul: în prima citire este +1, în a doua −1. Obții 30° și 330°, adică o diferență circulară de 60°, deși canalele G și B s-au modificat cu doar o unitate fiecare. Saturația ambelor citiri este \(2/100=0{,}02\). Hue este sensibil aici fiindcă numitorul este mic. Dacă toate canalele coincid, hue nu mai oferă informație despre o nuanță distinctă.</p>
<p>Pentru clase colorate, verifică mai întâi dacă pixelul are suficient semnal și saturație, apoi întreabă cât de apropiată este nuanța de prototip. Calibrează pragurile pe date nemăsurate la training. Dacă o clasă neutră contează în strategie, poți decide pentru ea folosind alte indicii decât nuanța. Această distanță măsoară diferența dintre codurile de hue și este doar o parte din clasificare.</p>
<p><strong>Exersează.</strong> Calculează distanța circulară dintre 177 și 4. Apoi compară două scene cu aceeași distanță de hue, una cu S=40 și una cu S=220. Care trece pragul S=100?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=hue-circular-mask&amp;team=1">Compară distanțele și pragul de saturație în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-49">Construiește masca roșie în OpenCV</a> · <a href="https://docs.opencv.org/4.x/de/d25/imgproc_color_conversions.html">Conversia RGB–HSV în OpenCV</a></p>
<h2>5. Mini-laborator în intake</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_hue_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_hue_patches where public_id=item.public_id order by ordinal loop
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

-- Keep existing step IDs and place color mathematics after the camera lesson.
do $roadmap$
declare
  slot integer;
begin
  perform id from public.atlas_roadmaps where project_id='ftc-main' and id=103 for update;
  perform id from public.atlas_team_roadmaps where project_id='ftc-main' and team_id=1 and id=7 for update;

  if (select array_agg(node_id order by position) from public.atlas_roadmap_steps
      where project_id='ftc-main' and roadmap_id=103 and position>=7)
      is distinct from array[999504,999503,999505]::bigint[]
     or (select array_agg(node_id order by position) from public.atlas_team_roadmap_steps
      where project_id='ftc-main' and team_id=1 and roadmap_id=7 and position>=7)
      is distinct from array[49,48,50]::bigint[]
     or (select array_agg(position order by position) from public.atlas_roadmap_steps
      where project_id='ftc-main' and roadmap_id=103 and position>=7) is distinct from array[7,8,9]
     or (select array_agg(position order by position) from public.atlas_team_roadmap_steps
      where project_id='ftc-main' and team_id=1 and roadmap_id=7 and position>=7) is distinct from array[7,8,9]
     or exists (select 1 from public.atlas_roadmap_steps where project_id='ftc-main' and roadmap_id=103 and node_id=999594)
     or exists (select 1 from public.atlas_team_roadmap_steps where project_id='ftc-main' and team_id=1 and roadmap_id=7 and node_id=139) then
    raise exception 'Vision roadmap changed since the audit snapshot';
  end if;

  for slot in reverse 9..8 loop
    update public.atlas_roadmap_steps set position=slot+1 where project_id='ftc-main' and roadmap_id=103 and position=slot;
    update public.atlas_team_roadmap_steps set position=slot+1 where project_id='ftc-main' and team_id=1 and roadmap_id=7 and position=slot;
  end loop;

  insert into public.atlas_roadmap_steps(project_id,roadmap_id,node_id,position,note,is_optional)
    values ('ftc-main',103,999594,8,'Distanțe de culoare și praguri HSV.',true);
  insert into public.atlas_team_roadmap_steps(project_id,team_id,roadmap_id,node_id,position,note,is_optional)
    values ('ftc-main',1,7,139,8,'Distanțe de culoare și praguri HSV.',true);
end
$roadmap$;

commit;

-- Atlas audit: compare sampling times for power diagnostics and Lynx reads.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_power_sample_skew_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_power_sample_skew_patches values
(999490, 34, $atlas_text$bb5f21dd6e3d7226699dd12bf9f4e5fc$atlas_text$, $atlas_text$0d6c82eaaf2ef0efa7253826e252fd0d$atlas_text$, 1, $atlas_text$<h3>Bateria în experiment</h3>$atlas_text$, $atlas_text$<h3>Tensiunea și curentul trebuie să descrie aceeași sarcină</h3>
<p>În loggerul de mai sus, tensiunea și curenții se citesc succesiv. Într-o probă cu o sarcină scurtă, apelul de tensiune poate prinde căderea, iar apelul de curent poate veni după ce sarcina s-a terminat. Valoarea afișată într-un rând de log nu este automat o pereche măsurată în același moment.</p>
<p>Într-un model didactic, sistemul stă la 12,8 V și 2 A. Sarcina ridică totalul la 10 A între 100 și 200 ms, iar tensiunea coboară la 11,84 V. Citirea tensiunii la 120 ms și cea a curentului la 130 ms descriu aceeași fază. Cu această pereche, căderea de 0,96 V împărțită la creșterea de 8 A dă 0,12 Ω. Rezultatul este rezistența echivalentă aleasă în model. O citire a curentului la 220 ms dă din nou 2 A. Diferența față de repaus ajunge zero și raportul nu se mai poate calcula.</p>
<p>Pentru o estimare de rezistență aparentă pe robot, folosește un punct de măsură cunoscut, compară două faze stabile din aceeași probă și verifică dacă ai curentul total care trece prin calea evaluată. Suma a doi curenți de motor poate fi utilă pentru comparații între acele motoare. Ea poate omite alte sarcini. Chiar cu date potrivite, raportul estimat poate include și rezistența cablurilor sau a conectorilor dintre baterie și punctul de măsură.</p>
<p><strong>Exersează.</strong> Dacă sarcina se termină la 200 ms și tensiunea se citește la 120 ms, de la ce decalaj începe curentul să descrie repausul?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=power-sample-skew">Schimbă decalajul dintre citiri în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999529">Vezi ce înseamnă aceeași iterație la citirile Lynx</a></p>
<h3>Bateria în experiment</h3>$atlas_text$, $atlas_text$<h3>Tensiunea și curentul trebuie să descrie aceeași sarcină</h3>
<p>În loggerul de mai sus, tensiunea și curenții se citesc succesiv. Într-o probă cu o sarcină scurtă, apelul de tensiune poate prinde căderea, iar apelul de curent poate veni după ce sarcina s-a terminat. Valoarea afișată într-un rând de log nu este automat o pereche măsurată în același moment.</p>
<p>Într-un model didactic, sistemul stă la 12,8 V și 2 A. Sarcina ridică totalul la 10 A între 100 și 200 ms, iar tensiunea coboară la 11,84 V. Citirea tensiunii la 120 ms și cea a curentului la 130 ms descriu aceeași fază. Cu această pereche, căderea de 0,96 V împărțită la creșterea de 8 A dă 0,12 Ω. Rezultatul este rezistența echivalentă aleasă în model. O citire a curentului la 220 ms dă din nou 2 A. Diferența față de repaus ajunge zero și raportul nu se mai poate calcula.</p>
<p>Pentru o estimare de rezistență aparentă pe robot, folosește un punct de măsură cunoscut, compară două faze stabile din aceeași probă și verifică dacă ai curentul total care trece prin calea evaluată. Suma a doi curenți de motor poate fi utilă pentru comparații între acele motoare. Ea poate omite alte sarcini. Chiar cu date potrivite, raportul estimat poate include și rezistența cablurilor sau a conectorilor dintre baterie și punctul de măsură.</p>
<p><strong>Exersează.</strong> Dacă sarcina se termină la 200 ms și tensiunea se citește la 120 ms, de la ce decalaj începe curentul să descrie repausul?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=power-sample-skew&amp;team=1">Schimbă decalajul dintre citiri în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-75">Vezi ce înseamnă aceeași iterație la citirile Lynx</a></p>
<h3>Bateria în experiment</h3>$atlas_text$),
(999529, 75, $atlas_text$e0d5d1b494c2a7a2df51dc5370120dfe$atlas_text$, $atlas_text$dfd22f4d55a8b13d4fc4fd91dc385d7f$atlas_text$, 1, $atlas_text$<h2>Referințe pentru exemplele verificate</h2>$atlas_text$, $atlas_text$<h3>Două citiri din aceeași iterație pot avea timpi diferiți</h3>
<p>În modul <code>MANUAL</code>, o golire a cache-ului permite următoarei citiri eligibile să aducă o probă nouă pentru acel hub. Golirea cache-urilor la începutul iterației nu sincronizează achiziția pe două hub-uri. De exemplu, prima citire de encoder pe A și prima citire pe B pot declanșa tranzacții separate. Citirile care reutilizează cache-ul pot primi o probă preluată mai devreme în aceeași iterație.</p>
<p>Pentru a vedea ordinea apelurilor, înregistrează numărul iterației, sursa, începutul și sfârșitul fiecărei citiri cu același ceas monoton, de exemplu <code>System.nanoTime()</code>. Diferența dintre sfârșit și început măsoară durata apelului. Timestamp-ul luat după un getter din cache nu datează proba din acel cache. Nici timestamp-urile din jurul unei tranzacții de transport nu indică direct momentul intern în care senzorul a măsurat.</p>
<table><thead><tr><th>Din același loop</th><th>Ce notezi</th></tr></thead><tbody>
<tr><td>Poziție encoder A și poziție encoder B pe hub-uri diferite</td><td>Identitatea fiecărui hub și ordinea primelor citiri eligibile după golire.</td></tr>
<tr><td>Tensiune și curent din loggerul de putere</td><td>Sursa fiecărei citiri și faza sarcinii în care a fost făcută. Verifică separat ce oferă API-ul în versiunea folosită.</td></tr>
<tr><td>Aceeași valoare extrasă de două ori din același cache</td><td>Două accesări software ale unei probe. Le poți marca prin același număr de iterație în exemplul cu o golire pe ciclu.</td></tr>
</tbody></table>
<p>Laboratorul ilustrează efectul decalajului dintre probele de putere prin momente alese explicit. Folosește-l ca să vezi ce se întâmplă dacă o citire cade după fereastra de sarcină, chiar dacă ambele valori ajung în același rând.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=power-sample-skew">Compară fazele de sarcină în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999490">Revino la exemplul de cădere a tensiunii</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/Hardware/6.2.1/com/qualcomm/hardware/lynx/LynxModule.BulkCachingMode.html">FTC SDK · Contractul BulkCachingMode</a></p>
<h2>Referințe pentru exemplele verificate</h2>$atlas_text$, $atlas_text$<h3>Două citiri din aceeași iterație pot avea timpi diferiți</h3>
<p>În modul <code>MANUAL</code>, o golire a cache-ului permite următoarei citiri eligibile să aducă o probă nouă pentru acel hub. Golirea cache-urilor la începutul iterației nu sincronizează achiziția pe două hub-uri. De exemplu, prima citire de encoder pe A și prima citire pe B pot declanșa tranzacții separate. Citirile care reutilizează cache-ul pot primi o probă preluată mai devreme în aceeași iterație.</p>
<p>Pentru a vedea ordinea apelurilor, înregistrează numărul iterației, sursa, începutul și sfârșitul fiecărei citiri cu același ceas monoton, de exemplu <code>System.nanoTime()</code>. Diferența dintre sfârșit și început măsoară durata apelului. Timestamp-ul luat după un getter din cache nu datează proba din acel cache. Nici timestamp-urile din jurul unei tranzacții de transport nu indică direct momentul intern în care senzorul a măsurat.</p>
<table><thead><tr><th>Din același loop</th><th>Ce notezi</th></tr></thead><tbody>
<tr><td>Poziție encoder A și poziție encoder B pe hub-uri diferite</td><td>Identitatea fiecărui hub și ordinea primelor citiri eligibile după golire.</td></tr>
<tr><td>Tensiune și curent din loggerul de putere</td><td>Sursa fiecărei citiri și faza sarcinii în care a fost făcută. Verifică separat ce oferă API-ul în versiunea folosită.</td></tr>
<tr><td>Aceeași valoare extrasă de două ori din același cache</td><td>Două accesări software ale unei probe. Le poți marca prin același număr de iterație în exemplul cu o golire pe ciclu.</td></tr>
</tbody></table>
<p>Laboratorul ilustrează efectul decalajului dintre probele de putere prin momente alese explicit. Folosește-l ca să vezi ce se întâmplă dacă o citire cade după fereastra de sarcină, chiar dacă ambele valori ajung în același rând.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=power-sample-skew&amp;team=1">Compară fazele de sarcină în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-34">Revino la exemplul de cădere a tensiunii</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/Hardware/6.2.1/com/qualcomm/hardware/lynx/LynxModule.BulkCachingMode.html">FTC SDK · Contractul BulkCachingMode</a></p>
<h2>Referințe pentru exemplele verificate</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_power_sample_skew_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_power_sample_skew_patches where public_id=item.public_id order by ordinal loop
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

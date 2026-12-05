-- Didactic audit: derive arc length and complex contour notation.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_didactic_arc_contour (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_didactic_arc_contour values
(999619, 164, $atlas_text$bf6552c87dd05555d7458034a435a61e$atlas_text$, $atlas_text$e958f10430010b2dc441186cb742e092$atlas_text$, 1, $atlas_text$<h3>Jumătate din cât?</h3>$atlas_text$, $atlas_text$<h3>Ce se schimbă dacă refaci traseul în sens invers?</h3>
<p>În formula de mai sus, \(q\) este cursorul care parcurge graficul, \(u\) este locul unde oprești cursorul și \(s(u)\) este distanța adunată până acolo. Pe o curbă dată de un program de traiectorii, \(q\) poate fi o fracție fără unitate. Dacă \(x,y\) sunt în inci, \(x'(q),y'(q)\) au unitatea inci pe unitate de parametru. Pentru un pas mic, Pitagora dă lungimea \(\sqrt{x'(q)^2+y'(q)^2}\,|\Delta q|\). Modulul apare fiindcă lungimea fiecărei bucăți este pozitivă chiar când cursorul merge înapoi.</p>
<p>Imaginează-ți acum aceleași puncte pe o curbă măsurată cu patru coarde. La întoarcere, fiecare coardă are diferențele schimbate din \((\Delta x,\Delta y)\) în \((-\Delta x,-\Delta y)\). Pătratele și suma lungimilor rămân egale. Pentru formula continuă, poți construi traseul de întoarcere prin \(\widetilde\gamma(q)=\gamma(1-q)\) pe \([0,1]\). Derivata își schimbă semnul, dar norma se păstrează la punctul corespunzător. Dacă doar inversezi limitele aceleiași integrale reale, obții o valoare negativă. Lungimea fizică la întoarcere se calculează cu parametrizarea traseului inversat.</p>
<h3>Jumătate din cât?</h3>$atlas_text$, $atlas_text$<h3>Ce se schimbă dacă refaci traseul în sens invers?</h3>
<p>În formula de mai sus, \(q\) este cursorul care parcurge graficul, \(u\) este locul unde oprești cursorul și \(s(u)\) este distanța adunată până acolo. Pe o curbă dată de un program de traiectorii, \(q\) poate fi o fracție fără unitate. Dacă \(x,y\) sunt în inci, \(x'(q),y'(q)\) au unitatea inci pe unitate de parametru. Pentru un pas mic, Pitagora dă lungimea \(\sqrt{x'(q)^2+y'(q)^2}\,|\Delta q|\). Modulul apare fiindcă lungimea fiecărei bucăți este pozitivă chiar când cursorul merge înapoi.</p>
<p>Imaginează-ți acum aceleași puncte pe o curbă măsurată cu patru coarde. La întoarcere, fiecare coardă are diferențele schimbate din \((\Delta x,\Delta y)\) în \((-\Delta x,-\Delta y)\). Pătratele și suma lungimilor rămân egale. Pentru formula continuă, poți construi traseul de întoarcere prin \(\widetilde\gamma(q)=\gamma(1-q)\) pe \([0,1]\). Derivata își schimbă semnul, dar norma se păstrează la punctul corespunzător. Dacă doar inversezi limitele aceleiași integrale reale, obții o valoare negativă. Lungimea fizică la întoarcere se calculează cu parametrizarea traseului inversat.</p>
<h3>Jumătate din cât?</h3>$atlas_text$),
(999619, 164, $atlas_text$bf6552c87dd05555d7458034a435a61e$atlas_text$, $atlas_text$e958f10430010b2dc441186cb742e092$atlas_text$, 2, $atlas_text$În laborator, valoarea de arc este calculată din 512 coarde, fără a pretinde că reproduce algoritmul intern al unei biblioteci.$atlas_text$, $atlas_text$În laborator poți alege numărul de coarde, de la una la 512. La o singură coardă, graficul unește direct capetele. Alege patru și apoi opt ca să verifici valorile exemplului. Aproximarea folosește metoda coardelor, independent de metoda internă a bibliotecilor.$atlas_text$, $atlas_text$În laborator poți alege numărul de coarde, de la una la 512. La o singură coardă, graficul unește direct capetele. Alege patru și apoi opt ca să verifici valorile exemplului. Aproximarea folosește metoda coardelor, independent de metoda internă a bibliotecilor.$atlas_text$),
(999686, 231, $atlas_text$5177a6b7f65b452f473547faf24d3b97$atlas_text$, $atlas_text$6d67a1c1ec713d356e9c7cd03bcd27b4$atlas_text$, 1, $atlas_text$<h3>Din două produse simple în două integrale reale</h3>$atlas_text$, $atlas_text$<h3>Citește punctul și deplasarea înainte de integrală</h3>
<p>În \(z=x+iy\), \(x\) este coordonata orizontală, iar \(y\) coordonata verticală. Unitatea imaginară \(i\) satisface \(i^2=-1\). De exemplu, \(z=2+i\) este punctul \((2,1)\). Dacă îl înmulțești cu \(i\), obții \(-1+2i\), punctul \((-1,2)\). Înmulțirea cu \(i\) rotește un punct sau un vector cu 90° antiorar.</p>
<p>Notează cu \(t\) poziția cursorului pe traseu. Când cursorul avansează cu un pas \(\Delta t\), deplasarea este \(\Delta z=x(t+\Delta t)-x(t)+i[y(t+\Delta t)-y(t)]\). Împărțind la \(\Delta t\) și trecând la limită obții \(z'(t)=x'(t)+iy'(t)\). Asta dă \(dz=z'(t)dt\) în integrală. Când vezi \(\oint_\gamma f(z)\,dz\), simbolul \(\oint\) spune că traseul \(\gamma\) este închis. Cursorul parcurge tot intervalul chiar dacă pozițiile lui din capete coincid.</p>
<h3>Din două produse simple în două integrale reale</h3>$atlas_text$, $atlas_text$<h3>Citește punctul și deplasarea înainte de integrală</h3>
<p>În \(z=x+iy\), \(x\) este coordonata orizontală, iar \(y\) coordonata verticală. Unitatea imaginară \(i\) satisface \(i^2=-1\). De exemplu, \(z=2+i\) este punctul \((2,1)\). Dacă îl înmulțești cu \(i\), obții \(-1+2i\), punctul \((-1,2)\). Înmulțirea cu \(i\) rotește un punct sau un vector cu 90° antiorar.</p>
<p>Notează cu \(t\) poziția cursorului pe traseu. Când cursorul avansează cu un pas \(\Delta t\), deplasarea este \(\Delta z=x(t+\Delta t)-x(t)+i[y(t+\Delta t)-y(t)]\). Împărțind la \(\Delta t\) și trecând la limită obții \(z'(t)=x'(t)+iy'(t)\). Asta dă \(dz=z'(t)dt\) în integrală. Când vezi \(\oint_\gamma f(z)\,dz\), simbolul \(\oint\) spune că traseul \(\gamma\) este închis. Cursorul parcurge tot intervalul chiar dacă pozițiile lui din capete coincid.</p>
<h3>Din două produse simple în două integrale reale</h3>$atlas_text$),
(999686, 231, $atlas_text$5177a6b7f65b452f473547faf24d3b97$atlas_text$, $atlas_text$6d67a1c1ec713d356e9c7cd03bcd27b4$atlas_text$, 2, $atlas_text$Pe cercul unitate orientat antiorar, \(z(t)=\cos t+i\sin t=e^{it}\), pentru t între 0 și \(2\pi\). Derivând, \(z'(t)=ie^{it}\). În integrală înlocuiești \(dz=z'(t)dt\) și \(z=e^{it}\). Factorii exponențiali se reduc.$atlas_text$, $atlas_text$Pe cercul unitate antiorar, \(z(t)=\cos t+i\sin t=e^{it}\). Parametrul \(t\) este un unghi în radiani, de la \(0\) la \(2\pi\). Derivând separat coordonatele, obții \(z'(t)=-\sin t+i\cos t\). Înmulțind \(z(t)\) cu \(i\), obții \(i\cos t+i^2\sin t=-\sin t+i\cos t\), exact același lucru. Așadar \(z'(t)=iz(t)\), iar prin împărțire la \(z(t)\) rămâne \(i\) peste tot. Pornești și ajungi la același punct \(z=1\), dar unghiul parcurge \(2\pi\).$atlas_text$, $atlas_text$Pe cercul unitate antiorar, \(z(t)=\cos t+i\sin t=e^{it}\). Parametrul \(t\) este un unghi în radiani, de la \(0\) la \(2\pi\). Derivând separat coordonatele, obții \(z'(t)=-\sin t+i\cos t\). Înmulțind \(z(t)\) cu \(i\), obții \(i\cos t+i^2\sin t=-\sin t+i\cos t\), exact același lucru. Așadar \(z'(t)=iz(t)\), iar prin împărțire la \(z(t)\) rămâne \(i\) peste tot. Pornești și ajungi la același punct \(z=1\), dar unghiul parcurge \(2\pi\).$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_didactic_arc_contour order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_didactic_arc_contour where public_id=item.public_id order by ordinal loop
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

-- Autonomy audit: Replanning clearance and Road Runner time references.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_replan_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_replan_patches values
  (999543, 89, $atlas_text$501be50c470a76cba0e2ae875d9f2843$atlas_text$, $atlas_text$8d43c978e2ac22edc2236be66b85feaa$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Un start corect poate schimba coridorul</h3>
<p>Ai planificat o linie de la \((0,0)\) la \((24,0)\), în inch. După o oprire, robotul se află la \((0,8)\). Refaci linia din poziția măsurată ca să elimini saltul la început. Acum verifică întregul segment nou. Un obiect la \((12,4)\) era la 4 in de linia veche. Linia nouă trece exact prin el, la jumătatea segmentului.</p>
<p>Aproximăm robotul și obstacolul prin discuri. Raza de excludere este suma razelor celor două discuri și a unei rezerve. Dacă distanța minimă de la centrul obstacolului la segment este cel mult raza de excludere, respingem segmentul. Pentru un șasiu dreptunghiular, discul robotului poate fi un cerc care îl cuprinde complet. Acesta poate respinge unele treceri fezabile, însă acoperă orice heading al șasiului modelat.</p>
<h3>Calculează apropierea maximă cu o proiecție</h3>
<p>Notează cu \(A\) startul, cu \(B\) ținta, cu \(C\) centrul obstacolului și cu \(v=B-A\) direcția segmentului. Un punct de pe dreaptă este \(A+uv\). În punctul cel mai apropiat de \(C\), vectorul de la punct spre \(C\) este perpendicular pe \(v\), deci \((C-A)\cdot v-u(v\cdot v)=0\). Soluția dă fracția de-a lungul dreptei. O limităm la intervalul segmentului:</p>
\[
u_*=\operatorname{clip}_{[0,1]}\!\left(\frac{(C-A)\cdot v}{v\cdot v}\right),
\qquad d=\|C-(A+u_*v)\|.
\]
<p>Sub 0, perpendiculara cade înainte de start, deci verifici startul. Peste 1 verifici capătul. Dacă \(A=B\), segmentul este un singur punct și folosești direct \(\|C-A\|\), fără împărțire. Definim marja \(m=d-R\), unde \(R\) este raza de excludere. La \(R=3\,\mathrm{in}\), ruta veche are 1 in marjă, iar cea recalculată are −3 in. Pentru ruta recalculată, rămâi oprit și verifici alt segment sau sari etapa.</p>
<p>Exemplul aplică testul unei linii și unui obstacol fix cunoscut. Pentru un lanț de segmente verifici fiecare segment. Pentru o curbă, eșantionarea rară poate rata abaterea dintre puncte. Localizarea, obstacolele în mișcare și spațiul ocupat de mecanisme sunt ipoteze separate, de validat înainte să folosești rezultatul ca permisiune de deplasare.</p>
<p><strong>Exersează.</strong> Dacă obstacolul trece în \((26,0)\), unde cade punctul cel mai apropiat pe segmentul inițial? Cât trebuie să fie rezerva dacă discul obstacolului are 1 in, discul robotului 6 in și raza de excludere dorită este 8 in?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=route-replan-clearance">Mută startul și verifică marja în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999544">Vezi ce schimbă același start în traiectoria Road Runner</a> · <a href="https://pedropathing.com/docs/pathing">Documentația Pedro despre generarea traseelor din mers</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Un start corect poate schimba coridorul</h3>
<p>Ai planificat o linie de la \((0,0)\) la \((24,0)\), în inch. După o oprire, robotul se află la \((0,8)\). Refaci linia din poziția măsurată ca să elimini saltul la început. Acum verifică întregul segment nou. Un obiect la \((12,4)\) era la 4 in de linia veche. Linia nouă trece exact prin el, la jumătatea segmentului.</p>
<p>Aproximăm robotul și obstacolul prin discuri. Raza de excludere este suma razelor celor două discuri și a unei rezerve. Dacă distanța minimă de la centrul obstacolului la segment este cel mult raza de excludere, respingem segmentul. Pentru un șasiu dreptunghiular, discul robotului poate fi un cerc care îl cuprinde complet. Acesta poate respinge unele treceri fezabile, însă acoperă orice heading al șasiului modelat.</p>
<h3>Calculează apropierea maximă cu o proiecție</h3>
<p>Notează cu \(A\) startul, cu \(B\) ținta, cu \(C\) centrul obstacolului și cu \(v=B-A\) direcția segmentului. Un punct de pe dreaptă este \(A+uv\). În punctul cel mai apropiat de \(C\), vectorul de la punct spre \(C\) este perpendicular pe \(v\), deci \((C-A)\cdot v-u(v\cdot v)=0\). Soluția dă fracția de-a lungul dreptei. O limităm la intervalul segmentului:</p>
\[
u_*=\operatorname{clip}_{[0,1]}\!\left(\frac{(C-A)\cdot v}{v\cdot v}\right),
\qquad d=\|C-(A+u_*v)\|.
\]
<p>Sub 0, perpendiculara cade înainte de start, deci verifici startul. Peste 1 verifici capătul. Dacă \(A=B\), segmentul este un singur punct și folosești direct \(\|C-A\|\), fără împărțire. Definim marja \(m=d-R\), unde \(R\) este raza de excludere. La \(R=3\,\mathrm{in}\), ruta veche are 1 in marjă, iar cea recalculată are −3 in. Pentru ruta recalculată, rămâi oprit și verifici alt segment sau sari etapa.</p>
<p>Exemplul aplică testul unei linii și unui obstacol fix cunoscut. Pentru un lanț de segmente verifici fiecare segment. Pentru o curbă, eșantionarea rară poate rata abaterea dintre puncte. Localizarea, obstacolele în mișcare și spațiul ocupat de mecanisme sunt ipoteze separate, de validat înainte să folosești rezultatul ca permisiune de deplasare.</p>
<p><strong>Exersează.</strong> Dacă obstacolul trece în \((26,0)\), unde cade punctul cel mai apropiat pe segmentul inițial? Cât trebuie să fie rezerva dacă discul obstacolului are 1 in, discul robotului 6 in și raza de excludere dorită este 8 in?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=route-replan-clearance&amp;team=1">Mută startul și verifică marja în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-90">Vezi ce schimbă același start în traiectoria Road Runner</a> · <a href="https://pedropathing.com/docs/pathing">Documentația Pedro despre generarea traseelor din mers</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999544, 90, $atlas_text$32940e69279f0463f8fd809d66c53fa2$atlas_text$, $atlas_text$a7d684619d475e0def3f3e76f347f75c$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Ce referință vede regulatorul în prima clipă?</h3>
<p>Ai o acțiune planificată din \(A=(0,0)\) către \(B=(24,0)\). După o oprire, odometria validată pune robotul la \((0,8)\). Acțiunea veche cere poziția \((0,0)\) în prima clipă. Eroarea transversală inițială este −8 in în convenția țintă minus măsurătoare. <code>TimeTrajectory</code> în Road Runner 1.0.1 combină un <code>PosePath</code> cu un <code>TimeProfile</code>. Varianta uzuală din quickstart ia referința de la timpul curent și folosește feedback ca să reducă abaterea.</p>
<p>Din pose-ul acceptat poți construi o acțiune nouă către aceeași țintă. Asta face să dispară abaterea inițială de poziție în exemplu, dar schimbă drumul. Compară în log poziția măsurată, poziția de start a traiectoriei și eroarea la primul apel. Construiește după validarea pose-ului, o singură dată la tranziție și fă verificarea geometrică înainte de lansare. În acest exemplu robotul a ajuns deja în repaus. O relansare în mers mai cere compatibilitatea vitezei și a direcției la îmbinare.</p>
<h3>Din segment și timp până la viteză</h3>
<p>Folosim \(q(u)=A+u(B-A)\), cu \(u\) între 0 și 1. Ca să separăm forma de programarea în timp, alegem un profil didactic \(u(z)=3z^2-2z^3\), unde \(z=t/T\), iar \(T\) este durata în secunde. Profilul pornește și termină cu viteză zero. Din regula lanțului:</p>
\[
\frac{dq}{dt}=(B-A)\frac{du}{dt}
=(B-A)\frac{6z(1-z)}{T}.
\]
<p>La jumătatea unui profil de 3 s, \(z=0{,}5\), deci \(u=0{,}5\) și \(du/dt=0{,}5\,\mathrm{s^{-1}}\). Pentru startul vechi, referința de poziție este \((12,0)\), iar viteza de translație este \((12,0)\,\mathrm{in/s}\). Pentru startul nou \((0,8)\), referința este \((12,4)\), iar viteza devine \((12,-4)\,\mathrm{in/s}\). Cele două profile ating jumătatea în același timp, dar referințele complete diferă. Profilul cubic din laborator este ilustrativ. Road Runner generează profilul în funcție de traseul și constrângerile configurate.</p>
<p><strong>Exersează.</strong> Dacă păstrezi segmentul și dublezi durata, ce se întâmplă cu viteza la jumătate? Ce verificare trebuie refăcută dacă schimbi startul, dar ții ținta și durata fixe?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=route-replan-clearance">Compară cele două referințe în timp</a> · <a href="https://ftcprogrammingatlas.com/node/999543">Dedu distanța minimă către obstacol</a> · <a href="https://rr.brott.dev/docs/v1-0-1/core/kdoc/core/com.acmerobotics.roadrunner/-time-trajectory/index.html">API TimeTrajectory 1.0.1</a> · <a href="https://rr.brott.dev/docs/v1-0/guides/path-following/">Ghidul Road Runner despre urmărire</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Ce referință vede regulatorul în prima clipă?</h3>
<p>Ai o acțiune planificată din \(A=(0,0)\) către \(B=(24,0)\). După o oprire, odometria validată pune robotul la \((0,8)\). Acțiunea veche cere poziția \((0,0)\) în prima clipă. Eroarea transversală inițială este −8 in în convenția țintă minus măsurătoare. <code>TimeTrajectory</code> în Road Runner 1.0.1 combină un <code>PosePath</code> cu un <code>TimeProfile</code>. Varianta uzuală din quickstart ia referința de la timpul curent și folosește feedback ca să reducă abaterea.</p>
<p>Din pose-ul acceptat poți construi o acțiune nouă către aceeași țintă. Asta face să dispară abaterea inițială de poziție în exemplu, dar schimbă drumul. Compară în log poziția măsurată, poziția de start a traiectoriei și eroarea la primul apel. Construiește după validarea pose-ului, o singură dată la tranziție și fă verificarea geometrică înainte de lansare. În acest exemplu robotul a ajuns deja în repaus. O relansare în mers mai cere compatibilitatea vitezei și a direcției la îmbinare.</p>
<h3>Din segment și timp până la viteză</h3>
<p>Folosim \(q(u)=A+u(B-A)\), cu \(u\) între 0 și 1. Ca să separăm forma de programarea în timp, alegem un profil didactic \(u(z)=3z^2-2z^3\), unde \(z=t/T\), iar \(T\) este durata în secunde. Profilul pornește și termină cu viteză zero. Din regula lanțului:</p>
\[
\frac{dq}{dt}=(B-A)\frac{du}{dt}
=(B-A)\frac{6z(1-z)}{T}.
\]
<p>La jumătatea unui profil de 3 s, \(z=0{,}5\), deci \(u=0{,}5\) și \(du/dt=0{,}5\,\mathrm{s^{-1}}\). Pentru startul vechi, referința de poziție este \((12,0)\), iar viteza de translație este \((12,0)\,\mathrm{in/s}\). Pentru startul nou \((0,8)\), referința este \((12,4)\), iar viteza devine \((12,-4)\,\mathrm{in/s}\). Cele două profile ating jumătatea în același timp, dar referințele complete diferă. Profilul cubic din laborator este ilustrativ. Road Runner generează profilul în funcție de traseul și constrângerile configurate.</p>
<p><strong>Exersează.</strong> Dacă păstrezi segmentul și dublezi durata, ce se întâmplă cu viteza la jumătate? Ce verificare trebuie refăcută dacă schimbi startul, dar ții ținta și durata fixe?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=route-replan-clearance&amp;team=1">Compară cele două referințe în timp</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-89">Dedu distanța minimă către obstacol</a> · <a href="https://rr.brott.dev/docs/v1-0-1/core/kdoc/core/com.acmerobotics.roadrunner/-time-trajectory/index.html">API TimeTrajectory 1.0.1</a> · <a href="https://rr.brott.dev/docs/v1-0/guides/path-following/">Ghidul Road Runner despre urmărire</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_replan_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_replan_patches where public_id=item.public_id order by ordinal loop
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

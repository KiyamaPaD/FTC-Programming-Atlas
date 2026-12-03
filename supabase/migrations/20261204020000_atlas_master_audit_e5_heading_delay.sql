-- Autonomy audit: Complementary heading bias and camera observation time.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_heading_delay_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_heading_delay_patches values
  (999553, 99, $atlas_text$58f26a28aa5f5fafa88284e8a37dbb91$atlas_text$, $atlas_text$594bb35d29e65af8ebc0d0c003c8336a$atlas_text$, 1, $atlas_text$<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Separă întârzierea camerei de deriva giroscopului</h3>
<p>Imaginează-ți că robotul se rotește uniform cu 60°/s, iar camera oferă o orientare corectă la captură. Dacă rezultatul ajunge după 100 ms, el descrie orientarea cu 6° în urmă. În contrast, un bias pozitiv al giroscopului adaugă câte puțin la estimare chiar în fiecare predicție. Cele două erori au origini diferite și pot avea semne opuse.</p>
<p>Considerăm o corecție nouă la fiecare \(P\) secunde. Notăm cu \(e_k\) eroarea orientării imediat după corecția \(k\), cu \(b\) biasul giroscopului în grade pe secundă și cu \(D\) eroarea observației față de orientarea curentă. Folosim unghiuri desfășurate pentru deducere. Înainte de următoarea corecție, eroarea devine \(e_{k-1}+bP\). Filtrul păstrează fracția \(a=\exp(-P/\tau)\) din predicție și mută restul ponderii către reper:</p>
\[
e_k=a(e_{k-1}+bP)+(1-a)D.
\]
<p>După multe corecții, când \(b,D,P\) rămân constante, eroarea imediat după corecție se apropie de valoarea fixă \(e_*\). Punem \(e_{k-1}=e_k=e_*\), mutăm termenul \(ae_*\) în stânga și împărțim la \(1-a\):</p>
\[
e_*=D+\frac{a}{1-a}bP.
\]
<p>Cu giroscop fără bias, rămâne \(e_*=D\). Dacă folosești orientarea veche direct, \(D=-6^\circ\) în proba de mai sus. O constantă de timp mai mare încetinește apropierea de acea eroare. Ca să tratezi vârsta observației, o poți aduce în prezent cu rotația integrată între captură și utilizare. În modelul de rotație uniformă, măsori \(\omega+b\) în loc de \(\omega\), așa că eroarea observației transportate devine \(D=bL\), unde \(L\) este vârsta ei. Transportul în timp elimină termenul datorat mișcării nominale și păstrează eroarea giroscopului din acel interval.</p>
<p>De exemplu, la \(P=0{,}25\,\mathrm s\), \(\tau=0{,}5\,\mathrm s\) și \(b=1^\circ/\mathrm s\), termenul de derivă din formula limitei este aproximativ 0,39°. Pentru \(L=0{,}1\,\mathrm s\), filtrul cu observație veche ajunge la circa −5,61° după o corecție, iar cel cu transport prin gyro la circa +0,49°. Între corecții, eroarea mai crește cu până la \(bP\). Dacă viteza se schimbă în timpul întârzierii, trebuie integrată viteza din istoric pe intervalul respectiv. Verifică și faptul că sursa externă are o referință proprie. Gravitația poate ancora pitch și roll, dar nu stabilește yaw în jurul verticalei.</p>
<p><strong>Exersează.</strong> Dacă robotul se rotește în sens opus cu aceeași viteză, ce se schimbă în \(D\) pentru observația veche? Dacă robotul se oprește, când dispare diferența datorată mișcării din noile observații întârziate?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=complementary-heading-delay">Variază latența și deriva în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999693">Reconstruiește momentul unei observații pe stand</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/imu/imu.html">Documentația FIRST despre IMU și derivă</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$, $atlas_text$<h3>Separă întârzierea camerei de deriva giroscopului</h3>
<p>Imaginează-ți că robotul se rotește uniform cu 60°/s, iar camera oferă o orientare corectă la captură. Dacă rezultatul ajunge după 100 ms, el descrie orientarea cu 6° în urmă. În contrast, un bias pozitiv al giroscopului adaugă câte puțin la estimare chiar în fiecare predicție. Cele două erori au origini diferite și pot avea semne opuse.</p>
<p>Considerăm o corecție nouă la fiecare \(P\) secunde. Notăm cu \(e_k\) eroarea orientării imediat după corecția \(k\), cu \(b\) biasul giroscopului în grade pe secundă și cu \(D\) eroarea observației față de orientarea curentă. Folosim unghiuri desfășurate pentru deducere. Înainte de următoarea corecție, eroarea devine \(e_{k-1}+bP\). Filtrul păstrează fracția \(a=\exp(-P/\tau)\) din predicție și mută restul ponderii către reper:</p>
\[
e_k=a(e_{k-1}+bP)+(1-a)D.
\]
<p>După multe corecții, când \(b,D,P\) rămân constante, eroarea imediat după corecție se apropie de valoarea fixă \(e_*\). Punem \(e_{k-1}=e_k=e_*\), mutăm termenul \(ae_*\) în stânga și împărțim la \(1-a\):</p>
\[
e_*=D+\frac{a}{1-a}bP.
\]
<p>Cu giroscop fără bias, rămâne \(e_*=D\). Dacă folosești orientarea veche direct, \(D=-6^\circ\) în proba de mai sus. O constantă de timp mai mare încetinește apropierea de acea eroare. Ca să tratezi vârsta observației, o poți aduce în prezent cu rotația integrată între captură și utilizare. În modelul de rotație uniformă, măsori \(\omega+b\) în loc de \(\omega\), așa că eroarea observației transportate devine \(D=bL\), unde \(L\) este vârsta ei. Transportul în timp elimină termenul datorat mișcării nominale și păstrează eroarea giroscopului din acel interval.</p>
<p>De exemplu, la \(P=0{,}25\,\mathrm s\), \(\tau=0{,}5\,\mathrm s\) și \(b=1^\circ/\mathrm s\), termenul de derivă din formula limitei este aproximativ 0,39°. Pentru \(L=0{,}1\,\mathrm s\), filtrul cu observație veche ajunge la circa −5,61° după o corecție, iar cel cu transport prin gyro la circa +0,49°. Între corecții, eroarea mai crește cu până la \(bP\). Dacă viteza se schimbă în timpul întârzierii, trebuie integrată viteza din istoric pe intervalul respectiv. Verifică și faptul că sursa externă are o referință proprie. Gravitația poate ancora pitch și roll, dar nu stabilește yaw în jurul verticalei.</p>
<p><strong>Exersează.</strong> Dacă robotul se rotește în sens opus cu aceeași viteză, ce se schimbă în \(D\) pentru observația veche? Dacă robotul se oprește, când dispare diferența datorată mișcării din noile observații întârziate?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=complementary-heading-delay&amp;team=1">Variază latența și deriva în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-238">Reconstruiește momentul unei observații pe stand</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/imu/imu.html">Documentația FIRST despre IMU și derivă</a></p>
<h2>Mini-lab pe robot</h2>$atlas_text$),
  (999693, 238, $atlas_text$0827f62f1c5a6eb5bb3e803f3e3ef721$atlas_text$, $atlas_text$41d860787d0ab4b073fd78d4c799ded4$atlas_text$, 1, $atlas_text$<p><strong>Verificare.</strong>$atlas_text$, $atlas_text$<h3>Pune unghiul camerei și encoderul pe aceeași axă de timp</h3>
<p>Pentru o probă de măsurare fără buclă automată, fixează un AprilTag pe perete și rotește manual camera pe stand. Când apare rezultatul, imaginea reprezintă unghiul pe care îl avea camera la captură. Encoderul citit acum poate arăta alt unghi. Adunarea lor poate face ca markerul fix să pară că se deplasează.</p>
<p>Alege o convenție în care unghiurile pozitive cresc spre același sens. Notăm cu \(q_c\) unghiul mecanic la captură, cu \(o\) abaterea axei optice față de axa mecanică și cu \(e_c\) unghiul markerului în imagine, convertit la convenția aleasă după proba de semn. Pe un stand plan și cu rotație efectivă în jurul centrului optic, direcția markerului în reperul standului este:</p>
\[
\theta_{\mathrm{marker}}=\operatorname{wrap}(q_c+o+e_c).
\]
<p>Exemplu: encoderul avea 10° la captură, axa optică adaugă 2°, iar imaginea raportează +8°. Direcția rezultată este 20°. Dacă encoderul are acum 16° și îl folosești direct, obții 26° pentru același marker. Discrepanța este chiar rotația dintre captură și citirea curentă. Când standul se rotește la 60°/s, 100 ms explică acea diferență de 6°.</p>
<p>Într-un jurnal de diagnostic, păstrează unghiul encoderului împreună cu timpul host. După conversia ceasurilor, caută două probe care încadrează momentul capturii. Pentru un interval scurt în care rotația este aproape uniformă, poți interpola pe arcul scurt. Dacă ai 9° la 0,98 s și 11° la 1,02 s, la 1,00 s rezultă 10°. Dacă observația este în afara istoricului, marchează acea pereche drept nealiniată. Pentru rezultate cu latență estimată, repetă testul la două viteze și în ambele sensuri ca să vezi dacă reziduul își schimbă semnul odată cu rotația. O deplasare laterală a centrului optic în timpul rotirii poate schimba și ea direcția observată, mai ales aproape de marker.</p>
<p><strong>Exersează.</strong> Cu \(q_c=16^\circ\), \(q_{\mathrm{acum}}=10^\circ\), \(o=2^\circ\) și \(e_c=2^\circ\), ce direcție calculezi din observația aliniată? Ce ar rezulta dacă ai lua encoderul de acum?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999553">Vezi cum latența intră într-un filtru complementar</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=complementary-heading-delay">Compară o observație veche cu una transportată</a></p>
<p><strong>Verificare.</strong>$atlas_text$, $atlas_text$<h3>Pune unghiul camerei și encoderul pe aceeași axă de timp</h3>
<p>Pentru o probă de măsurare fără buclă automată, fixează un AprilTag pe perete și rotește manual camera pe stand. Când apare rezultatul, imaginea reprezintă unghiul pe care îl avea camera la captură. Encoderul citit acum poate arăta alt unghi. Adunarea lor poate face ca markerul fix să pară că se deplasează.</p>
<p>Alege o convenție în care unghiurile pozitive cresc spre același sens. Notăm cu \(q_c\) unghiul mecanic la captură, cu \(o\) abaterea axei optice față de axa mecanică și cu \(e_c\) unghiul markerului în imagine, convertit la convenția aleasă după proba de semn. Pe un stand plan și cu rotație efectivă în jurul centrului optic, direcția markerului în reperul standului este:</p>
\[
\theta_{\mathrm{marker}}=\operatorname{wrap}(q_c+o+e_c).
\]
<p>Exemplu: encoderul avea 10° la captură, axa optică adaugă 2°, iar imaginea raportează +8°. Direcția rezultată este 20°. Dacă encoderul are acum 16° și îl folosești direct, obții 26° pentru același marker. Discrepanța este chiar rotația dintre captură și citirea curentă. Când standul se rotește la 60°/s, 100 ms explică acea diferență de 6°.</p>
<p>Într-un jurnal de diagnostic, păstrează unghiul encoderului împreună cu timpul host. După conversia ceasurilor, caută două probe care încadrează momentul capturii. Pentru un interval scurt în care rotația este aproape uniformă, poți interpola pe arcul scurt. Dacă ai 9° la 0,98 s și 11° la 1,02 s, la 1,00 s rezultă 10°. Dacă observația este în afara istoricului, marchează acea pereche drept nealiniată. Pentru rezultate cu latență estimată, repetă testul la două viteze și în ambele sensuri ca să vezi dacă reziduul își schimbă semnul odată cu rotația. O deplasare laterală a centrului optic în timpul rotirii poate schimba și ea direcția observată, mai ales aproape de marker.</p>
<p><strong>Exersează.</strong> Cu \(q_c=16^\circ\), \(q_{\mathrm{acum}}=10^\circ\), \(o=2^\circ\) și \(e_c=2^\circ\), ce direcție calculezi din observația aliniată? Ce ar rezulta dacă ai lua encoderul de acum?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-99">Vezi cum latența intră într-un filtru complementar</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=complementary-heading-delay&amp;team=1">Compară o observație veche cu una transportată</a></p>
<p><strong>Verificare.</strong>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_heading_delay_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_heading_delay_patches where public_id=item.public_id order by ordinal loop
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

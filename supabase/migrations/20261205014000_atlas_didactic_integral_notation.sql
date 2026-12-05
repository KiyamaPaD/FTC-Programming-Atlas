-- Didactic audit: teach integral notation and link the signed-accumulation lab.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_didactic_integral (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_didactic_integral values
(999592, 138, $atlas_text$2e832f631b2502355b63b778dba5cae1$atlas_text$, $atlas_text$923dc502f4f255147bca58837d7565d6$atlas_text$, 1, $atlas_text$<h2>5. Calculează o iterație de PID de mână</h2>$atlas_text$, $atlas_text$<h3>Cum citești integrala și de unde vine formula</h3>
<p>Începe cu întrebarea „câtă eroare semnată s-a strâns de la începutul măsurătorii până acum?”. Dacă eroarea este aproape constantă într-o bucată scurtă, contribuția acelei bucăți este eroarea citită înmulțită cu durata. Aduni apoi contribuțiile pe tot intervalul. În cazul a două bucăți de câte 0,2 s din exemplul de mai sus, pornești de la 0, adaugi 20 și scazi 10. Ai acumulat 10 TPS·s, adică 10 ticks în acest model.</p>
<table><thead><tr><th>Notație în \(A(t)=\int_0^t e(s)\,ds\)</th><th>Cum o citești pe grafic</th></tr></thead><tbody>
<tr><td>\(0\) și \(t\)</td><td>Capătul de plecare și capătul final, pe axa timpului. De exemplu, \(t=0{,}4\) s.</td></tr>
<tr><td>\(s\) și \(e(s)\)</td><td>\(s\) este un moment de care te folosești când parcurgi intervalul. \(e(s)\) este înălțimea cu semn a erorii în acel moment, în TPS.</td></tr>
<tr><td>\(ds\)</td><td>Indică timpul ca variabilă de integrare. În suma din care pornești, lățimea unei bucăți este \(\Delta s\), măsurată în secunde.</td></tr>
<tr><td>\(\int\) și \(A(t)\)</td><td>Semnul de integrală indică limita sumelor când lățimile tind spre zero. \(A(t)\) este acumularea rezultată până la \(t\).</td></tr>
</tbody></table>
<p>Poți reconstrui calculul discret astfel. La pasul \(k\), citești eroarea \(e_k\) și măsori durata \(\Delta t_k\) de la citirea precedentă. Aproximarea din lecție folosește valoarea de la sfârșitul bucății, deci \(A_k=A_{k-1}+e_k\Delta t_k\). În laborator vei folosi valoarea de la începutul bucății ca să vezi efectul alegerii dreptunghiurilor. Pentru o funcție continuă, ambele alegeri duc la aceeași limită.</p>
<p><strong>Încearcă înainte de calcul.</strong> Dacă inversezi capetele, acumularea exactă de 10 devine −10. Aria geometrică a celor două dreptunghiuri rămâne 30 TPS·s. Poți explica de ce semnul contribuțiilor contează în primul calcul?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=formulas&amp;entry=definite-integral">Fișa integralei definite</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=definite-integral-rectangles">Mută capetele și compară dreptunghiurile în laborator</a></p>
<h2>5. Calculează o iterație de PID de mână</h2>$atlas_text$, $atlas_text$<h3>Cum citești integrala și de unde vine formula</h3>
<p>Începe cu întrebarea „câtă eroare semnată s-a strâns de la începutul măsurătorii până acum?”. Dacă eroarea este aproape constantă într-o bucată scurtă, contribuția acelei bucăți este eroarea citită înmulțită cu durata. Aduni apoi contribuțiile pe tot intervalul. În cazul a două bucăți de câte 0,2 s din exemplul de mai sus, pornești de la 0, adaugi 20 și scazi 10. Ai acumulat 10 TPS·s, adică 10 ticks în acest model.</p>
<table><thead><tr><th>Notație în \(A(t)=\int_0^t e(s)\,ds\)</th><th>Cum o citești pe grafic</th></tr></thead><tbody>
<tr><td>\(0\) și \(t\)</td><td>Capătul de plecare și capătul final, pe axa timpului. De exemplu, \(t=0{,}4\) s.</td></tr>
<tr><td>\(s\) și \(e(s)\)</td><td>\(s\) este un moment de care te folosești când parcurgi intervalul. \(e(s)\) este înălțimea cu semn a erorii în acel moment, în TPS.</td></tr>
<tr><td>\(ds\)</td><td>Indică timpul ca variabilă de integrare. În suma din care pornești, lățimea unei bucăți este \(\Delta s\), măsurată în secunde.</td></tr>
<tr><td>\(\int\) și \(A(t)\)</td><td>Semnul de integrală indică limita sumelor când lățimile tind spre zero. \(A(t)\) este acumularea rezultată până la \(t\).</td></tr>
</tbody></table>
<p>Poți reconstrui calculul discret astfel. La pasul \(k\), citești eroarea \(e_k\) și măsori durata \(\Delta t_k\) de la citirea precedentă. Aproximarea din lecție folosește valoarea de la sfârșitul bucății, deci \(A_k=A_{k-1}+e_k\Delta t_k\). În laborator vei folosi valoarea de la începutul bucății ca să vezi efectul alegerii dreptunghiurilor. Pentru o funcție continuă, ambele alegeri duc la aceeași limită.</p>
<p><strong>Încearcă înainte de calcul.</strong> Dacă inversezi capetele, acumularea exactă de 10 devine −10. Aria geometrică a celor două dreptunghiuri rămâne 30 TPS·s. Poți explica de ce semnul contribuțiilor contează în primul calcul?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=formulas&amp;entry=definite-integral&amp;team=1">Fișa integralei definite</a> · <a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=definite-integral-rectangles&amp;team=1">Mută capetele și compară dreptunghiurile în laborator</a></p>
<h2>5. Calculează o iterație de PID de mână</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_didactic_integral order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_didactic_integral where public_id=item.public_id order by ordinal loop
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

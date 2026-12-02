-- Master audit E3/07. Estimate and validate the first-order motor model.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_motor_id_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_motor_id_patches values
  (999507, 53, $atlas_text$e8181660569620e907d90704b120b370$atlas_text$, $atlas_text$13a53069aec8741d65fec9f5841dce16$atlas_text$, 1, $atlas_text$<h2>Ce spun și ce nu spun graficele</h2>$atlas_text$, $atlas_text$<h3>Separă caracterizarea statică de testul dinamic de validare</h3>
<p>Pe primul banc de date păstrează platouri de viteză și tensiune, cu rotație în același sens. Din acestea poți construi o dreaptă pentru comanda de menținere. Pe un al doilea banc păstrează treapta completă, inclusiv marcajul comenzii, înainte de creșterea vitezei. Acea porțiune îți spune cât de repede răspunde mecanismul.</p>
<p>La o treaptă reală, citește mai întâi tensiunea aplicată în timp și caută trei repere: platoul inițial, momentul comenzii și platoul final. Dacă bateria coboară vizibil în timpul treptei, predicția construită pentru tensiune constantă lucrează cu altă intrare decât motorul. Poți analiza o rulare cu tensiune aproximativ constantă sau poți simula modelul cu intrarea înregistrată la fiecare eșantion.</p>
<p>Pentru validare păstrează o altă rulare întreagă. De exemplu, calibrează la 2 → 4 V și validează la 3 → 4,5 V în aceeași zonă mecanică. Păstrează separat reziduurile din timpul urcării și cele de pe platou. Dacă un log are 20 de probe din tranzient și alte 980 de probe aproape perfecte din platou, o singură medie poate ascunde eroarea exact din intervalul care contează pentru recuperare.</p>
<p><strong>Verifică.</strong> Dacă ținta finală este corect prezisă, dar curba măsurată ajunge acolo mai târziu, ce date ai loga ca să separi răspunsul motorului de latența senzorului?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999560">Calculează câștigul și constanta de timp dintr-o treaptă</a></p>
<h2>Ce spun și ce nu spun graficele</h2>$atlas_text$, $atlas_text$<h3>Separă caracterizarea statică de testul dinamic de validare</h3>
<p>Pe primul banc de date păstrează platouri de viteză și tensiune, cu rotație în același sens. Din acestea poți construi o dreaptă pentru comanda de menținere. Pe un al doilea banc păstrează treapta completă, inclusiv marcajul comenzii, înainte de creșterea vitezei. Acea porțiune îți spune cât de repede răspunde mecanismul.</p>
<p>La o treaptă reală, citește mai întâi tensiunea aplicată în timp și caută trei repere: platoul inițial, momentul comenzii și platoul final. Dacă bateria coboară vizibil în timpul treptei, predicția construită pentru tensiune constantă lucrează cu altă intrare decât motorul. Poți analiza o rulare cu tensiune aproximativ constantă sau poți simula modelul cu intrarea înregistrată la fiecare eșantion.</p>
<p>Pentru validare păstrează o altă rulare întreagă. De exemplu, calibrează la 2 → 4 V și validează la 3 → 4,5 V în aceeași zonă mecanică. Păstrează separat reziduurile din timpul urcării și cele de pe platou. Dacă un log are 20 de probe din tranzient și alte 980 de probe aproape perfecte din platou, o singură medie poate ascunde eroarea exact din intervalul care contează pentru recuperare.</p>
<p><strong>Verifică.</strong> Dacă ținta finală este corect prezisă, dar curba măsurată ajunge acolo mai târziu, ce date ai loga ca să separi răspunsul motorului de latența senzorului?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-106">Calculează câștigul și constanta de timp dintr-o treaptă</a></p>
<h2>Ce spun și ce nu spun graficele</h2>$atlas_text$),
  (999560, 106, $atlas_text$d14fb79f7af31594e791af4aedcf9ec6$atlas_text$, $atlas_text$19c44c6cfb15e8e9dfaf9cfbe296f2a8$atlas_text$, 2, $atlas_text$<h2>4. Validation și reziduuri</h2>$atlas_text$, $atlas_text$<h3>Construiește un model din două platouri și o trecere de prag</h3>
<p>Imaginează-ți o volantă care merge stabil la 400 TPS. Aplici o treaptă de tensiune și viteza se așază la 800 TPS. Platourile îți spun cât a crescut viteza. Constați cât de repede a crescut urmărind forma curbei dintre ele.</p>
<p>Date ipotetice: tensiunea aplicată trece de la 2 la 4 V. Lucrezi într-o zonă de rotație pozitivă. Câștigul local este \(g=(800-400)/(4-2)=200\ \mathrm{TPS/V}\). Am folosit diferența celor două platouri pentru a estima panta locală. Într-un log real, o cădere a bateriei poate schimba tensiunea chiar dacă duty-ul rămâne fix. Înregistrează tensiunea echivalentă după limitare și verifică dacă treapta a fost aproximativ constantă.</p>
<p>Între platouri, presupunem un model de ordinul întâi. Plecăm de la viteza inițială \(y_0\) și numim \(y_\infty\) viteza finală. Diferența rămasă până la platou scade exponențial, cu constanta de timp \(T\).</p>
\[
y(t)=y_0+(y_\infty-y_0)(1-e^{-t/T})
\]
<p>La \(t=T\), fracția parcursă este \(1-e^{-1}\approx0{,}6321\), deci ținta intermediară este aproximativ 652,85 TPS. Dacă logul are 611,05 TPS la 0,30 s și 685,40 TPS la 0,50 s, trecerea de prag se estimează prin interpolare.</p>
\[
\widehat T=0{,}30+0{,}20\frac{652{,}85-611{,}05}{685{,}40-611{,}05}
\approx0{,}412\,\mathrm{s}
\]
<p>În simulator, modelul care a generat acele două probe are \(T=0{,}400\) s. Segmentul drept dintre probe aproximează o curbă, de unde apare diferența. Cu citiri mai dese, estimarea trecerii se apropie. Dacă semnalul este zgomotos, pragul poate fi trecut prea devreme. Un fit al curbei pe mai multe probe poate fi verificat apoi pe o rulare complet separată.</p>
<p><strong>Validează înainte de tuning.</strong> Pornește o a doua rulare la 600 TPS și treci de la 3 la 4,5 V. Modelul prezice un nou platou de 900 TPS. Calculează predicția cu \(\widehat T\) în fiecare moment al celui de-al doilea log și scade-o din valoarea observată. Dacă reziduurile sunt negative în timpul urcării și mici pe platou, modelul a estimat plauzibil câștigul, dar a prezis o urcare prea rapidă. O întârziere de achiziție sau o altă sarcină poate produce un tipar asemănător. Verifică aceste ipoteze pe probe noi înainte să atribui cauza lui \(T\).</p>
<p><strong>Exersează.</strong> Ce prag folosești când treapta coboară de la 800 la 400 TPS? Dacă ambele rulări au același platou și constante de timp diferite, ce arată RMSE când incluzi foarte multe probe din regimul staționar?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=motor-identification">Estimează constanta și compară reziduurile în simulator</a> · <a href="https://ftcprogrammingatlas.com/node/999507">Vezi cum pregătești logul de caracterizare</a></p>
<p><a href="https://ctms.engin.umich.edu/CTMS/index.php?aux=Activities_DCmotorA">University of Michigan CTMS · Identificarea răspunsului motorului DC</a></p>
<h2>4. Validation și reziduuri</h2>$atlas_text$, $atlas_text$<h3>Construiește un model din două platouri și o trecere de prag</h3>
<p>Imaginează-ți o volantă care merge stabil la 400 TPS. Aplici o treaptă de tensiune și viteza se așază la 800 TPS. Platourile îți spun cât a crescut viteza. Constați cât de repede a crescut urmărind forma curbei dintre ele.</p>
<p>Date ipotetice: tensiunea aplicată trece de la 2 la 4 V. Lucrezi într-o zonă de rotație pozitivă. Câștigul local este \(g=(800-400)/(4-2)=200\ \mathrm{TPS/V}\). Am folosit diferența celor două platouri pentru a estima panta locală. Într-un log real, o cădere a bateriei poate schimba tensiunea chiar dacă duty-ul rămâne fix. Înregistrează tensiunea echivalentă după limitare și verifică dacă treapta a fost aproximativ constantă.</p>
<p>Între platouri, presupunem un model de ordinul întâi. Plecăm de la viteza inițială \(y_0\) și numim \(y_\infty\) viteza finală. Diferența rămasă până la platou scade exponențial, cu constanta de timp \(T\).</p>
\[
y(t)=y_0+(y_\infty-y_0)(1-e^{-t/T})
\]
<p>La \(t=T\), fracția parcursă este \(1-e^{-1}\approx0{,}6321\), deci ținta intermediară este aproximativ 652,85 TPS. Dacă logul are 611,05 TPS la 0,30 s și 685,40 TPS la 0,50 s, trecerea de prag se estimează prin interpolare.</p>
\[
\widehat T=0{,}30+0{,}20\frac{652{,}85-611{,}05}{685{,}40-611{,}05}
\approx0{,}412\,\mathrm{s}
\]
<p>În simulator, modelul care a generat acele două probe are \(T=0{,}400\) s. Segmentul drept dintre probe aproximează o curbă, de unde apare diferența. Cu citiri mai dese, estimarea trecerii se apropie. Dacă semnalul este zgomotos, pragul poate fi trecut prea devreme. Un fit al curbei pe mai multe probe poate fi verificat apoi pe o rulare complet separată.</p>
<p><strong>Validează înainte de tuning.</strong> Pornește o a doua rulare la 600 TPS și treci de la 3 la 4,5 V. Modelul prezice un nou platou de 900 TPS. Calculează predicția cu \(\widehat T\) în fiecare moment al celui de-al doilea log și scade-o din valoarea observată. Dacă reziduurile sunt negative în timpul urcării și mici pe platou, modelul a estimat plauzibil câștigul, dar a prezis o urcare prea rapidă. O întârziere de achiziție sau o altă sarcină poate produce un tipar asemănător. Verifică aceste ipoteze pe probe noi înainte să atribui cauza lui \(T\).</p>
<p><strong>Exersează.</strong> Ce prag folosești când treapta coboară de la 800 la 400 TPS? Dacă ambele rulări au același platou și constante de timp diferite, ce arată RMSE când incluzi foarte multe probe din regimul staționar?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=motor-identification&amp;team=1">Estimează constanta și compară reziduurile în simulator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-53">Vezi cum pregătești logul de caracterizare</a></p>
<p><a href="https://ctms.engin.umich.edu/CTMS/index.php?aux=Activities_DCmotorA">University of Michigan CTMS · Identificarea răspunsului motorului DC</a></p>
<h2>4. Validation și reziduuri</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_motor_id_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_motor_id_patches where public_id=item.public_id order by ordinal loop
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

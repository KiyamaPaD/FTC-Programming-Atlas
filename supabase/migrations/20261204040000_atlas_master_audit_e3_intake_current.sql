-- Autonomy audit: Intake jam evidence and current RMS.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_intake_current_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_intake_current_patches values
  (999512, 58, $atlas_text$2854021dc027518396cf9f0e8fa8f3c2$atlas_text$, $atlas_text$a313907a568c8fd5bc337bf5f4a73a9a$atlas_text$, 1, $atlas_text$<h2>Multi-signal jam detector</h2>$atlas_text$, $atlas_text$<h3>Verifică dacă măsurătorile descriu aceeași porțiune de mișcare</h3>
<p>Imaginează-ți că intake-ul întâlnește o piesă, viteza scade pentru scurt timp, apoi revine. Dacă măsori curentul înainte de contact și viteza după contact, cele două valori pot descrie stări fizice diferite. Un singur număr de iterație în log arată când ai prelucrat valorile. Nu dovedește că măsurătorile au fost achiziționate simultan.</p>
<p>Pentru o probă, înregistrează timpul de citire al fiecărui canal și comanda aplicată în acel interval. Dacă dispozitivul nu oferă timestamp de achiziție, menționează că timpul host datează citirea și că vârsta internă poate fi necunoscută. Măsoară durata operațiilor de citire și evită să combini o valoare veche reținută în program cu una nouă. Un eșantion lipsă sau prea vechi înseamnă că dovada are o pauză. În exemplul de detector, ownerul decide oprirea sau fault-ul când datele devin invalide.</p>
<h3>Numără timpul observat, de la prima probă suspectă</h3>
<p>Într-un jurnal didactic, citirile sosesc la fiecare 50 ms, iar regula cere să vezi curent ridicat și viteză mică timp de 150 ms, cu comanda de mers deja activă. O suspiciune la 0, 50 și 100 ms oferă doar 100 ms de observație. La o probă tot suspectă la 150 ms poți confirma. Dacă proba de la 150 ms e normală, revii la așteptare. Dacă e invalidă, niciun calcul de timp nu o poate transforma în dovadă de blocaj sau de mers normal.</p>
<p>În laborator, un puls de 150 ms începe la timpul zero și se termină chiar înainte ca proba de la 150 ms să fie clasificată. Detectorul vede trei citiri suspecte și nu confirmă. Cu pulsul prelungit la 175 ms, a patra citire rămâne suspectă și confirmarea vine la 150 ms. Dacă motorul rămâne suficient de rapid, aceeași formă de curent poate genera o alertă fără a declanșa verdictul de blocaj. Pragurile sunt alese pentru exemplu.</p>
<p>Înainte să conectezi recuperarea, redă un jurnal normal și unul cu date sintetice de blocaj, cu ieșirile mecanismului inhibate. Compară fiecare tranziție cu motivul ei din log. Include trecerea dintre pornire și mers și o probă lipsă chiar înainte de termen. Distingi astfel eroarea detectorului de eroarea unei tranziții a automatului de stări.</p>
<p><strong>Exersează.</strong> Dacă prima probă suspectă vine la 50 ms, care este cel mai timpuriu moment de confirmare? Ce concluzie poți trage când curentul este mare dar datele de viteză sunt invalide?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=intake-current-persistence">Variază durata și viteza în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999517">Compară energia disipată la același curent mediu</a></p>
<h2>Multi-signal jam detector</h2>$atlas_text$, $atlas_text$<h3>Verifică dacă măsurătorile descriu aceeași porțiune de mișcare</h3>
<p>Imaginează-ți că intake-ul întâlnește o piesă, viteza scade pentru scurt timp, apoi revine. Dacă măsori curentul înainte de contact și viteza după contact, cele două valori pot descrie stări fizice diferite. Un singur număr de iterație în log arată când ai prelucrat valorile. Nu dovedește că măsurătorile au fost achiziționate simultan.</p>
<p>Pentru o probă, înregistrează timpul de citire al fiecărui canal și comanda aplicată în acel interval. Dacă dispozitivul nu oferă timestamp de achiziție, menționează că timpul host datează citirea și că vârsta internă poate fi necunoscută. Măsoară durata operațiilor de citire și evită să combini o valoare veche reținută în program cu una nouă. Un eșantion lipsă sau prea vechi înseamnă că dovada are o pauză. În exemplul de detector, ownerul decide oprirea sau fault-ul când datele devin invalide.</p>
<h3>Numără timpul observat, de la prima probă suspectă</h3>
<p>Într-un jurnal didactic, citirile sosesc la fiecare 50 ms, iar regula cere să vezi curent ridicat și viteză mică timp de 150 ms, cu comanda de mers deja activă. O suspiciune la 0, 50 și 100 ms oferă doar 100 ms de observație. La o probă tot suspectă la 150 ms poți confirma. Dacă proba de la 150 ms e normală, revii la așteptare. Dacă e invalidă, niciun calcul de timp nu o poate transforma în dovadă de blocaj sau de mers normal.</p>
<p>În laborator, un puls de 150 ms începe la timpul zero și se termină chiar înainte ca proba de la 150 ms să fie clasificată. Detectorul vede trei citiri suspecte și nu confirmă. Cu pulsul prelungit la 175 ms, a patra citire rămâne suspectă și confirmarea vine la 150 ms. Dacă motorul rămâne suficient de rapid, aceeași formă de curent poate genera o alertă fără a declanșa verdictul de blocaj. Pragurile sunt alese pentru exemplu.</p>
<p>Înainte să conectezi recuperarea, redă un jurnal normal și unul cu date sintetice de blocaj, cu ieșirile mecanismului inhibate. Compară fiecare tranziție cu motivul ei din log. Include trecerea dintre pornire și mers și o probă lipsă chiar înainte de termen. Distingi astfel eroarea detectorului de eroarea unei tranziții a automatului de stări.</p>
<p><strong>Exersează.</strong> Dacă prima probă suspectă vine la 50 ms, care este cel mai timpuriu moment de confirmare? Ce concluzie poți trage când curentul este mare dar datele de viteză sunt invalide?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=intake-current-persistence&amp;team=1">Variază durata și viteza în laborator</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-63">Compară energia disipată la același curent mediu</a></p>
<h2>Multi-signal jam detector</h2>$atlas_text$),
  (999517, 63, $atlas_text$b3985ccac371abc20bad6a9ec5db7cb2$atlas_text$, $atlas_text$6e5ae9671e719f732c6f23bccd17c774$atlas_text$, 1, $atlas_text$<h2>CurrentGuard</h2>$atlas_text$, $atlas_text$<h3>Două semnale cu același curent mediu pot încălzi diferit</h3>
<p>Considerăm două semnale idealizate de curent prin aceeași rezistență. Primul stă la 4 A. Al doilea stă jumătate din timp la 6 A și jumătate la 2 A. Ambele au media 4 A. În fiecare moment însă pierderea rezistivă depinde de pătratul curentului. La 4 A, pătratul este 16. Pentru impulsuri, media pătratelor este \((6^2+2^2)/2=20\), cu 25% mai mare.</p>
<p>Curentul efectiv, sau RMS, este curentul constant care ar produce aceeași pierdere medie pe aceeași rezistență. Pentru mai multe intervale în care presupunem curent aproximativ constant, îl deduci egalând energiile pierdute:</p>
\[
R I_{\mathrm{RMS}}^2 T=R\sum_i I_i^2\Delta t_i,
\qquad
I_{\mathrm{RMS}}=\sqrt{\frac{\sum_i I_i^2\Delta t_i}{T}},
\qquad T=\sum_i\Delta t_i.
\]
<p>În exemplu, curentul efectiv al impulsurilor este \(\sqrt{20}\approx4{,}47\,\mathrm A\). Dacă păstrezi un jurnal cu intervale diferite, fiecare pătrat trebuie ponderat cu durata lui. O mostră de 10 ms și una de 100 ms au contribuții diferite. Pătratul valorii medii ar pierde tocmai efectul variației pe care dorim să-l măsurăm.</p>
<p>În FTC, <code>getCurrent(CurrentUnit.AMPS)</code> furnizează o citire de curent, iar <code>isOverCurrent()</code> indică depășirea pragului de alertă configurat. Un istoric de citiri host poate fi folosit pentru un indicator comparativ de sarcină pe intervale. Dacă măsurătorile nu rezolvă PWM-ul sau alte variații rapide, indicatorul nu recuperează RMS-ul real din bobinaj. Pentru temperatură ar trebui modelate și răcirea și schimbarea rezistenței. O valoare RMS mare nu spune singură dacă mecanismul s-a blocat. Pentru verdict folosește viteza, comanda și persistența măsurătorilor.</p>
<p><strong>Exersează.</strong> La 6 A timp de 100 ms și 2 A timp de 300 ms, ce medie și ce RMS obții? Dacă motorul se rotește normal dar curentul rămâne ridicat, ce poți diagnostica din istoric înainte de a declara blocaj?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=intake-current-persistence">Compară impulsul cu un curent constant de aceeași medie</a> · <a href="https://ftcprogrammingatlas.com/node/999512">Construiește verdictul din măsurători aliniate</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/10.2.0/com/qualcomm/robotcore/hardware/DcMotorEx.html">FTC SDK, contractul alertelor de curent</a></p>
<h2>CurrentGuard</h2>$atlas_text$, $atlas_text$<h3>Două semnale cu același curent mediu pot încălzi diferit</h3>
<p>Considerăm două semnale idealizate de curent prin aceeași rezistență. Primul stă la 4 A. Al doilea stă jumătate din timp la 6 A și jumătate la 2 A. Ambele au media 4 A. În fiecare moment însă pierderea rezistivă depinde de pătratul curentului. La 4 A, pătratul este 16. Pentru impulsuri, media pătratelor este \((6^2+2^2)/2=20\), cu 25% mai mare.</p>
<p>Curentul efectiv, sau RMS, este curentul constant care ar produce aceeași pierdere medie pe aceeași rezistență. Pentru mai multe intervale în care presupunem curent aproximativ constant, îl deduci egalând energiile pierdute:</p>
\[
R I_{\mathrm{RMS}}^2 T=R\sum_i I_i^2\Delta t_i,
\qquad
I_{\mathrm{RMS}}=\sqrt{\frac{\sum_i I_i^2\Delta t_i}{T}},
\qquad T=\sum_i\Delta t_i.
\]
<p>În exemplu, curentul efectiv al impulsurilor este \(\sqrt{20}\approx4{,}47\,\mathrm A\). Dacă păstrezi un jurnal cu intervale diferite, fiecare pătrat trebuie ponderat cu durata lui. O mostră de 10 ms și una de 100 ms au contribuții diferite. Pătratul valorii medii ar pierde tocmai efectul variației pe care dorim să-l măsurăm.</p>
<p>În FTC, <code>getCurrent(CurrentUnit.AMPS)</code> furnizează o citire de curent, iar <code>isOverCurrent()</code> indică depășirea pragului de alertă configurat. Un istoric de citiri host poate fi folosit pentru un indicator comparativ de sarcină pe intervale. Dacă măsurătorile nu rezolvă PWM-ul sau alte variații rapide, indicatorul nu recuperează RMS-ul real din bobinaj. Pentru temperatură ar trebui modelate și răcirea și schimbarea rezistenței. O valoare RMS mare nu spune singură dacă mecanismul s-a blocat. Pentru verdict folosește viteza, comanda și persistența măsurătorilor.</p>
<p><strong>Exersează.</strong> La 6 A timp de 100 ms și 2 A timp de 300 ms, ce medie și ce RMS obții? Dacă motorul se rotește normal dar curentul rămâne ridicat, ce poți diagnostica din istoric înainte de a declara blocaj?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=intake-current-persistence&amp;team=1">Compară impulsul cu un curent constant de aceeași medie</a> · <a href="https://ftcprogrammingatlas.com/#team-1-node-58">Construiește verdictul din măsurători aliniate</a> · <a href="https://javadoc.io/static/org.firstinspires.ftc/RobotCore/10.2.0/com/qualcomm/robotcore/hardware/DcMotorEx.html">FTC SDK, contractul alertelor de curent</a></p>
<h2>CurrentGuard</h2>$atlas_text$),
  (999512, 58, $atlas_text$2854021dc027518396cf9f0e8fa8f3c2$atlas_text$, $atlas_text$a313907a568c8fd5bc337bf5f4a73a9a$atlas_text$, 2, $atlas_text$De la voi: video scurt al colectării normale și al unei recuperări controlate, sincronizat cu state/retries/current/velocity/applied. Validează pragurile pe date colectate cu mecanismul încărcat.$atlas_text$, $atlas_text$Sincronizează un video al colectării normale și al recuperării cu starea, numărul de încercări, curentul, viteza și comanda aplicată. Validează pragurile pe date colectate cu mecanismul încărcat.$atlas_text$, $atlas_text$Sincronizează un video al colectării normale și al recuperării cu starea, numărul de încercări, curentul, viteza și comanda aplicată. Validează pragurile pe date colectate cu mecanismul încărcat.$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_intake_current_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_intake_current_patches where public_id=item.public_id order by ordinal loop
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

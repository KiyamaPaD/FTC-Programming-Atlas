-- Master audit lot E2/02. Explain distinct electrical and mechanical time scales.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_math_patch (
  public_id bigint primary key, team_node_id bigint not null unique,
  global_md5 text not null, team_md5 text not null,
  anchor text not null, replacement text not null
) on commit drop;

insert into audit_math_patch values
  (999680, 225, $atlas_text$af0fda6c143338e5891d6e72ab7afb35$atlas_text$, $atlas_text$c4126611b0d79f9de288fd798f8b62b3$atlas_text$, $atlas_text$<p><strong>Verificare.</strong>$atlas_text$, $atlas_text$<h3>O tură idealizată calculată în patru puncte</h3>
<p>Într-un model cu o singură spiră, fixează semnul astfel încât înainte de comutare cuplul să fie \(\tau=K\sin\theta\), unde \(K=NBI A\) este valoarea maximă în modul. Cu 20 de spire, câmp de 0,1 T, curent de 2 A și aria unei spire de 0,004 m², rezultă 0,016 N·m. La 0° ai cuplu zero. La 90° ai +0,016 N·m. La 180° revii la zero. La 270°, dacă ai păstra curentul cu același sens, ai obține −0,016 N·m. Comutatorul schimbă sensul curentului după trecerea din prima jumătate a turei, așa că acel ultim punct contribuie în direcția inițială.</p>
<p><strong>Ce vezi pe mecanism?</strong> Contactul periilor, spațiul dintre lamele și inductanța fac tranziția reală mai complicată. Schimbarea de semn din model descrie scopul comutației. O mărime măsurată la ax, precum cuplul instantaneu, poate avea ondulație în jurul valorii medii. În laboratorul de cuplu legat de lecție, compară semnul cuplului cu și fără comutație.</p>
<p><strong>Verificare.</strong>$atlas_text$),
  (999681, 226, $atlas_text$1389195e3e5942961f87a34fb436ed2b$atlas_text$, $atlas_text$aa86d6bf06b4e1747e8ff5f46c74d801$atlas_text$, $atlas_text$<p><strong>Verificare.</strong>$atlas_text$, $atlas_text$<h3>Citește tensiunea la bornele motorului, nu doar duty-ul</h3>
<p>Într-o punte H idealizată, cele patru comutatoare pot pune cele două borne ale motorului la potențiale diferite. Alegem tensiunea motorului ca potențialul bornei A minus potențialul bornei B. Cu A la 12 V și B la 0, motorul vede +12 V. Inversează cele două borne și obții −12 V. Cu ambele borne la același potențial, motorul vede aproximativ 0 V, iar o cale conductoare poate permite curentului din bobină să recircule. Cu bornele lăsate libere, traseul curentului depinde de diodele și protecțiile driverului. Acea stare nu este echivalentă cu scurtarea bornelor.</p>
<p>La un semnal ideal cu +12 V timp de 50% din perioadă și 0 V în rest, media este 6 V. Dacă folosești în schimb +12 V în prima jumătate și −12 V în a doua, media este zero. Ai același duty numeric, însă două comenzi medii diferite. Tensiunea medie aproximează comportamentul doar dacă ținem cont de schema de comutare și de cât de mult variază curentul între impulsuri. Aceste două forme sunt exemple de modelare. Forma de undă a Hub-ului trebuie confirmată separat.</p>
<p><strong>Verificare.</strong>$atlas_text$),
  (999682, 227, $atlas_text$2fa821729dad8415d3d09ffdc8f1beec$atlas_text$, $atlas_text$5aa08994ae3b22e0d51914b372f6e5e3$atlas_text$, $atlas_text$<p><strong>Verificare.</strong>$atlas_text$, $atlas_text$<h3>Ce îți spun polii despre un model discret?</h3>
<p>Dezvoltând numitorul funcției de transfer, coeficienții sunt \(LJ\), \(Lb+RJ\) și \(Rb+k_ek_t\). Cu valorile exemplului anterior, obții 0,0006, 0,0064 și 0,0056 în unitățile modelului. Rădăcinile numitorului sunt aproximativ −0,962 s⁻¹ și −9,705 s⁻¹. Ambele moduri scad în timp, iar cel al doilea scade inițial mult mai repede. Viteza pe care o măsori poate arăta preponderent modul lent. Identificarea celui rapid cere o rezoluție temporală suficientă și un experiment care îl excite.</p>
<p>Pentru h = 0,01 s, metoda Euler înlocuiește matricea de stare prin \(A_d\approx I+hA\) și intrările prin \(B_d\approx hB\), \(E_d\approx hE\). În această formulă, I este matricea identitate, nu curentul. Factorii Euler pentru moduri sunt aproximativ 0,9904 și 0,9030. Pentru intrări menținute constante pe durata fiecărui pas, tranziția exactă a stării libere are factorii \(e^{h\lambda}\), aproximativ 0,9904 și 0,9075. Dacă mărești pasul Euler la 0,25 s, factorul rapid devine −1,426 și simularea prezice creștere cu alternare de semn. Modelul continuu are în continuare doi poli negativi. Într-un simulator verifică pasul înainte să folosești rezultatul drept dovadă de instabilitate fizică.</p>
<p><strong>Verificare.</strong>$atlas_text$),
  (999683, 228, $atlas_text$71b5cbf3627f36e9307efa42d8442ed5$atlas_text$, $atlas_text$4bd0929cfca2313fa64c44680d0f44bd$atlas_text$, $atlas_text$<p><strong>Verificare.</strong>$atlas_text$, $atlas_text$<h3>Separă un front PWM de o schimbare de sarcină</h3>
<p>Imaginează-ți o fereastră foarte scurtă în care viteza rămâne aproximativ constantă și Back EMF este 8 V. La R = 2 Ω, L = 0,2 H și I = 2 A, dacă tensiunea la borne este 12 V, rezultă \(\dot I=(12-4-8)/0{,}2=0\) A/s. Dacă driverul schimbă starea și bornele sunt la același potențial în model, tensiunea instantanee la motor devine 0 V. În același punct, panta ar deveni \((0-4-8)/0{,}2=-60\) A/s. Într-un interval ipotetic de 1 ms, estimarea de prim ordin este o scădere de aproximativ 0,06 A. Curentul rămâne aproape continuu chiar când tensiunea schimbă nivelul brusc.</p>
<p>Acum păstrează tensiunea de 12 V, dar presupune că o sarcină a redus viteza suficient ca Back EMF să scadă la 6 V. La 2 A, panta se schimbă în \((12-4-6)/0{,}2=10\) A/s. Curentul tinde spre 3 A dacă acea viteză și tensiunea se păstrează. Acesta este un efect de urmărit pe o fereastră mecanică mai lentă. Un log cu ritm prea lent pentru PWM poate surprinde creșterea curentului mediu sub sarcină și rata fronturile individuale de comutare.</p>
<p><strong>Verificare.</strong>$atlas_text$);

do $apply$
declare
  item record;
  g_body text;
  t_body text;
  pidf_team_id bigint;
begin
  select id into strict pidf_team_id from public.atlas_team_nodes
    where project_id='ftc-main' and team_id=1 and source_public_node_id=999689;
  for item in select * from audit_math_patch order by public_id loop
    select content into strict g_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict t_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_node_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(g_body) is distinct from item.global_md5 or md5(t_body) is distinct from item.team_md5
       or cardinality(string_to_array(g_body,item.anchor)) <> 2
       or cardinality(string_to_array(t_body,item.anchor)) <> 2 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    update public.atlas_nodes
      set content=replace(g_body,item.anchor,replace(item.replacement,'{{999689}}','https://ftcprogrammingatlas.com/node/999689'))
      where project_id='ftc-main' and id=item.public_id;

    update public.atlas_team_nodes
      set content=replace(t_body,item.anchor,replace(item.replacement,'{{999689}}','https://ftcprogrammingatlas.com/#team-1-node-'||pidf_team_id)),
          source_snapshot=public.atlas_public_source_snapshot('ftc-main',item.public_id)
      where project_id='ftc-main' and team_id=1 and id=item.team_node_id;
  end loop;
end
$apply$;

commit;

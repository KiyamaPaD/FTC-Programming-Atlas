-- Master audit E3/02. Explain derivative paths and replace the incomplete 2DOF demonstration.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_derivative_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_derivative_patches values
  (999482, 26, $atlas_text$90a83af41d24fa9be80ecc87b2a2aba3$atlas_text$, $atlas_text$a768a6c18cef160533ef5ad1da3dfa76$atlas_text$, 1, $atlas_text$<h3>5. Formula completă și dicționarul gain-urilor</h3>$atlas_text$, $atlas_text$<h4>Aceeași derivată, două cauze diferite</h4>
<p>Într-o buclă de viteză, notează ținta cu \(r\) și viteza măsurată cu \(y\), ambele în TPS. Eroarea este diferența lor. Scade erorile din două iterații și grupează separat ce a schimbat programul și ce a măsurat encoderul.</p>
\[
e_k-e_{k-1}=(r_k-r_{k-1})-(y_k-y_{k-1})
\]
<p>Ținta de 1.500 TPS sare la 2.000 TPS între două iterații separate de 10 ms. Viteza rămâne pentru moment la 1.500 TPS. Așadar \(\Delta r=500\) TPS și \(\Delta y=0\). Raportul diferențelor este \(500/0{,}010=50\,000\,\mathrm{TPS/s}\). Cu \(K_d=0{,}00002\) duty·s/TPS, termenul D brut ajunge exact la +1,00 duty, înainte să adaugi P, I și feedforward. Encoderul a măsurat aceeași viteză. Vârful provine integral din schimbarea țintei.</p>
<p>Pentru D pe măsurare păstrezi doar termenul \(-K_d\Delta y/\Delta t\). Semnul minus provine din \(e=r-y\). La aceeași schimbare a țintei rezultă zero. Dacă ținta stă fixă și viteza scade cu 50 TPS în 10 ms, ambele formule dau +0,10 duty. Într-un PID de viteză derivata măsurării este accelerația exprimată în TPS/s, adică ticks/s². Unitatea se schimbă la controlul poziției, unde derivata este o viteză.</p>
<p><strong>Verifică.</strong> Cu țintă fixă, ce comandă D obții dacă viteza crește cu 50 TPS în același timp? Repetă cu ținta și viteza crescând ambele cu 50 TPS. Ce parte a diferenței dispare la fiecare implementare?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999523">Continuă cu ponderile de referință din PID 2DOF</a></p>
<h3>5. Formula completă și dicționarul gain-urilor</h3>$atlas_text$, $atlas_text$<h4>Aceeași derivată, două cauze diferite</h4>
<p>Într-o buclă de viteză, notează ținta cu \(r\) și viteza măsurată cu \(y\), ambele în TPS. Eroarea este diferența lor. Scade erorile din două iterații și grupează separat ce a schimbat programul și ce a măsurat encoderul.</p>
\[
e_k-e_{k-1}=(r_k-r_{k-1})-(y_k-y_{k-1})
\]
<p>Ținta de 1.500 TPS sare la 2.000 TPS între două iterații separate de 10 ms. Viteza rămâne pentru moment la 1.500 TPS. Așadar \(\Delta r=500\) TPS și \(\Delta y=0\). Raportul diferențelor este \(500/0{,}010=50\,000\,\mathrm{TPS/s}\). Cu \(K_d=0{,}00002\) duty·s/TPS, termenul D brut ajunge exact la +1,00 duty, înainte să adaugi P, I și feedforward. Encoderul a măsurat aceeași viteză. Vârful provine integral din schimbarea țintei.</p>
<p>Pentru D pe măsurare păstrezi doar termenul \(-K_d\Delta y/\Delta t\). Semnul minus provine din \(e=r-y\). La aceeași schimbare a țintei rezultă zero. Dacă ținta stă fixă și viteza scade cu 50 TPS în 10 ms, ambele formule dau +0,10 duty. Într-un PID de viteză derivata măsurării este accelerația exprimată în TPS/s, adică ticks/s². Unitatea se schimbă la controlul poziției, unde derivata este o viteză.</p>
<p><strong>Verifică.</strong> Cu țintă fixă, ce comandă D obții dacă viteza crește cu 50 TPS în același timp? Repetă cu ținta și viteza crescând ambele cu 50 TPS. Ce parte a diferenței dispare la fiecare implementare?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-69">Continuă cu ponderile de referință din PID 2DOF</a></p>
<h3>5. Formula completă și dicționarul gain-urilor</h3>$atlas_text$),
  (999482, 26, $atlas_text$90a83af41d24fa9be80ecc87b2a2aba3$atlas_text$, $atlas_text$a768a6c18cef160533ef5ad1da3dfa76$atlas_text$, 2, $atlas_text$„30x” aparține titlului autorului, nu este un rezultat verificat pe robotul vostru; teoria și unitățile se verifică după sursele și versiunea SDK indicate aici.$atlas_text$, $atlas_text$Multiplicatorul „30x” este afirmația autorului din titlu. Pentru a evalua un rezultat similar, compară timpul de răspuns în aceleași condiții și verifică unitățile din log.$atlas_text$, $atlas_text$Multiplicatorul „30x” este afirmația autorului din titlu. Pentru a evalua un rezultat similar, compară timpul de răspuns în aceleași condiții și verifică unitățile din log.$atlas_text$),
  (999487, 31, $atlas_text$8ec185cd8fb5e1137ce77be0a032602b$atlas_text$, $atlas_text$52c96e8c76bc569265738beb587e7d1a$atlas_text$, 1, $atlas_text$<h2>6. Filtrarea derivativei</h2>
<p>Un low-pass pe derivată poate reduce noise, dar orice filtru adaugă latență. Filtrează cât trebuie, nu până când graficul «arată frumos».</p>$atlas_text$, $atlas_text$<h2>6. Filtrarea derivatei și filtrarea întregii măsurători</h2>
<p>Derivarea privește diferența dintre două probe. Dacă viteza afișată oscilează doar cu 4 TPS de la o probă la alta, împărțirea la 20 ms transformă acea diferență în 200 TPS/s. Un filtru poate micșora contribuția pe care o adaugă D la comandă. Alegerea locului unde îl introduci decide și dacă P și I reacționează imediat la o schimbare reală.</p>
<p>Presupune o țintă constantă de 1.000 TPS și o coborâre măsurată la 980 TPS la primul pas de 20 ms. Plecăm cu derivata filtrată la zero și EMA cu \(\alpha=0{,}5\). Pentru variantele de mai jos păstrăm aceleași câștiguri și aceleași mostre.</p>
<table><thead><tr><th>Ce filtrezi</th><th>Eroarea pentru P și I</th><th>Panta cu semn pentru D</th></tr></thead><tbody>
<tr><td>Doar derivata măsurării</td><td>20 TPS, din viteza brută 980</td><td>+500 TPS/s, jumătate din panta brută +1.000</td></tr>
<tr><td>Măsurarea înainte de P, I și D</td><td>10 TPS, din viteza filtrată 990</td><td>+500 TPS/s, din diferența 1.000 → 990</td></tr>
</tbody></table>
<p>Cu \(K_p=0{,}001\) duty/TPS, P contribuie cu +0,020 în prima arhitectură și +0,010 în a doua. Cu \(K_i=0{,}01\) duty/tick, integrala primește +0,004, respectiv +0,002 duty la acel pas. Dacă a doua probă rămâne 980 TPS, D mai vede +250 TPS/s în ambele variante. Pentru un pas fix, același α și stări inițiale compatibile, diferența dintre două valori filtrate este aceeași cu filtrarea diferențelor. Echivalența urmează din linearitatea actualizării EMA. La pas variabil intervin coeficienți care se schimbă și împărțirea la intervale diferite.</p>
<p><strong>Ceasul relevant este cel al probelor.</strong> Imaginează-ți o citire de 1.000 TPS la 0 ms, aceeași probă reutilizată la 10 ms și o probă nouă de 1.020 TPS la 20 ms. Panta cu semn este −1.000 TPS/s. Dacă tratezi duplicatul drept probă nouă, vei calcula mai întâi zero și apoi −2.000 TPS/s. Într-o buclă care citește mai des decât se actualizează senzorul, păstrează ultimul timestamp acceptat și folosește timpul dintre probele proaspete. Două probe proaspete pot avea aceeași valoare.</p>
<p><strong>În cod.</strong> În MeasurementDerivative, <code>raw</code> este panta cu semn, iar <code>value</code> este panta filtrată. Ieșirea se înmulțește cu \(K_d\) în regulator. Clasa primește <code>dt</code> ca argument. Apelantul decide ce probă e nouă, dacă păstrează rezultatul între actualizări și când expiră măsurarea. Un NaN marchează invalidarea calculului.</p>
<p><strong>Verifică.</strong> Refă primul pas cu \(\alpha=0{,}25\). Cât devin P și D în cele două arhitecturi? Ce urme în log arată o probă reutilizată la 10 ms?</p>
<p><a href="https://ftcprogrammingatlas.com/node/999695">Deducerea filtrului trece-jos și legătura cu timpul fizic</a></p>$atlas_text$, $atlas_text$<h2>6. Filtrarea derivatei și filtrarea întregii măsurători</h2>
<p>Derivarea privește diferența dintre două probe. Dacă viteza afișată oscilează doar cu 4 TPS de la o probă la alta, împărțirea la 20 ms transformă acea diferență în 200 TPS/s. Un filtru poate micșora contribuția pe care o adaugă D la comandă. Alegerea locului unde îl introduci decide și dacă P și I reacționează imediat la o schimbare reală.</p>
<p>Presupune o țintă constantă de 1.000 TPS și o coborâre măsurată la 980 TPS la primul pas de 20 ms. Plecăm cu derivata filtrată la zero și EMA cu \(\alpha=0{,}5\). Pentru variantele de mai jos păstrăm aceleași câștiguri și aceleași mostre.</p>
<table><thead><tr><th>Ce filtrezi</th><th>Eroarea pentru P și I</th><th>Panta cu semn pentru D</th></tr></thead><tbody>
<tr><td>Doar derivata măsurării</td><td>20 TPS, din viteza brută 980</td><td>+500 TPS/s, jumătate din panta brută +1.000</td></tr>
<tr><td>Măsurarea înainte de P, I și D</td><td>10 TPS, din viteza filtrată 990</td><td>+500 TPS/s, din diferența 1.000 → 990</td></tr>
</tbody></table>
<p>Cu \(K_p=0{,}001\) duty/TPS, P contribuie cu +0,020 în prima arhitectură și +0,010 în a doua. Cu \(K_i=0{,}01\) duty/tick, integrala primește +0,004, respectiv +0,002 duty la acel pas. Dacă a doua probă rămâne 980 TPS, D mai vede +250 TPS/s în ambele variante. Pentru un pas fix, același α și stări inițiale compatibile, diferența dintre două valori filtrate este aceeași cu filtrarea diferențelor. Echivalența urmează din linearitatea actualizării EMA. La pas variabil intervin coeficienți care se schimbă și împărțirea la intervale diferite.</p>
<p><strong>Ceasul relevant este cel al probelor.</strong> Imaginează-ți o citire de 1.000 TPS la 0 ms, aceeași probă reutilizată la 10 ms și o probă nouă de 1.020 TPS la 20 ms. Panta cu semn este −1.000 TPS/s. Dacă tratezi duplicatul drept probă nouă, vei calcula mai întâi zero și apoi −2.000 TPS/s. Într-o buclă care citește mai des decât se actualizează senzorul, păstrează ultimul timestamp acceptat și folosește timpul dintre probele proaspete. Două probe proaspete pot avea aceeași valoare.</p>
<p><strong>În cod.</strong> În MeasurementDerivative, <code>raw</code> este panta cu semn, iar <code>value</code> este panta filtrată. Ieșirea se înmulțește cu \(K_d\) în regulator. Clasa primește <code>dt</code> ca argument. Apelantul decide ce probă e nouă, dacă păstrează rezultatul între actualizări și când expiră măsurarea. Un NaN marchează invalidarea calculului.</p>
<p><strong>Verifică.</strong> Refă primul pas cu \(\alpha=0{,}25\). Cât devin P și D în cele două arhitecturi? Ce urme în log arată o probă reutilizată la 10 ms?</p>
<p><a href="https://ftcprogrammingatlas.com/#team-1-node-240">Deducerea filtrului trece-jos și legătura cu timpul fizic</a></p>$atlas_text$),
  (999523, 69, $atlas_text$e0f66f9983e168c9373c8ba948e16b5f$atlas_text$, $atlas_text$ea1f7bb037c50b28f640989b1ed64861$atlas_text$, 1, $atlas_text$<h2>Compară o schimbare de țintă cu o lansare</h2><p>Separă două probe. În prima schimbi ținta fără lansare. În a doua păstrezi ținta și lansezi. Urmărește termenul derivativ în ambele probe ca să distingi răspunsul la o comandă de răspunsul la o perturbație fizică.</p>$atlas_text$, $atlas_text$<h2>De ce beta schimbă răspunsul la țintă fără să schimbe câștigul pe măsurare</h2>
<p>Imaginează-ți două probe pornite din același echilibru. În prima schimbi ținta. În a doua ținta stă fixă și viteza scade sub sarcină. Pentru ca comparația să fie clară, privim diferența proporționalului față de valoarea lui inițială.</p>
\[
\Delta P=K_p\beta\Delta r-K_p\Delta y
\]
<p>Formula se obține scăzând \(K_p(\beta r_0-y_0)\) din \(K_p(\beta r_1-y_1)\). La \(K_p=0{,}001\) duty/TPS, o treaptă de +300 TPS produce imediat +0,300 duty la \(\beta=1\) și +0,120 la \(\beta=0{,}4\), cât timp viteza încă stă pe loc. Dacă ții ținta fixă și viteza scade cu 300 TPS, \(\Delta P=+0{,}300\) în ambele cazuri. Beta cântărește contribuția programului la comandă, iar coeficientul măsurării rămâne \(-K_p\).</p>
<p>Aceeași construcție explică rolul lui gamma. Scrie variația semnalului care intră în derivată ca \(\gamma\Delta r-\Delta y\). Când ținta se mișcă, gamma stabilește partea din panta ei care se transmite lui D. Când ținta e fixă, produsul \(\gamma\Delta r\) e zero pentru orice gamma. Rezultatul compară răspunsul la aceeași măsurătoare și aceeași istorie a filtrului. Pe robot, alte comenzi pot schimba viteza următoare și traiectoriile vor diferi.</p>
<p><strong>Când deducerea prezice comportamentul.</strong> În modelul liniar, cu aceleași câștiguri, același feedforward și fără saturație, ponderile de referință intră numai pe calea lui r. La r fix, ele dispar din ecuația variațiilor datorate unei perturbări. Pe FTC, clamp-ul și anti-windup-ul pot muta bucla într-un alt regim după o treaptă de țintă. De aceea loghează separat comanda brută și comanda aplicată.</p>
<p><strong>Exersează.</strong> Calculează \(\Delta P\) dacă ținta și viteza cresc simultan cu 100 TPS la \(\beta=0{,}4\). Dacă \(\gamma=0\), care este semnul lui D în acea iterație, plecând dintr-un filtru cu stare zero și presupunând \(K_d&gt;0\)?</p>$atlas_text$, $atlas_text$<h2>De ce beta schimbă răspunsul la țintă fără să schimbe câștigul pe măsurare</h2>
<p>Imaginează-ți două probe pornite din același echilibru. În prima schimbi ținta. În a doua ținta stă fixă și viteza scade sub sarcină. Pentru ca comparația să fie clară, privim diferența proporționalului față de valoarea lui inițială.</p>
\[
\Delta P=K_p\beta\Delta r-K_p\Delta y
\]
<p>Formula se obține scăzând \(K_p(\beta r_0-y_0)\) din \(K_p(\beta r_1-y_1)\). La \(K_p=0{,}001\) duty/TPS, o treaptă de +300 TPS produce imediat +0,300 duty la \(\beta=1\) și +0,120 la \(\beta=0{,}4\), cât timp viteza încă stă pe loc. Dacă ții ținta fixă și viteza scade cu 300 TPS, \(\Delta P=+0{,}300\) în ambele cazuri. Beta cântărește contribuția programului la comandă, iar coeficientul măsurării rămâne \(-K_p\).</p>
<p>Aceeași construcție explică rolul lui gamma. Scrie variația semnalului care intră în derivată ca \(\gamma\Delta r-\Delta y\). Când ținta se mișcă, gamma stabilește partea din panta ei care se transmite lui D. Când ținta e fixă, produsul \(\gamma\Delta r\) e zero pentru orice gamma. Rezultatul compară răspunsul la aceeași măsurătoare și aceeași istorie a filtrului. Pe robot, alte comenzi pot schimba viteza următoare și traiectoriile vor diferi.</p>
<p><strong>Când deducerea prezice comportamentul.</strong> În modelul liniar, cu aceleași câștiguri, același feedforward și fără saturație, ponderile de referință intră numai pe calea lui r. La r fix, ele dispar din ecuația variațiilor datorate unei perturbări. Pe FTC, clamp-ul și anti-windup-ul pot muta bucla într-un alt regim după o treaptă de țintă. De aceea loghează separat comanda brută și comanda aplicată.</p>
<p><strong>Exersează.</strong> Calculează \(\Delta P\) dacă ținta și viteza cresc simultan cu 100 TPS la \(\beta=0{,}4\). Dacă \(\gamma=0\), care este semnul lui D în acea iterație, plecând dintr-un filtru cu stare zero și presupunând \(K_d&gt;0\)?</p>$atlas_text$),
  (999523, 69, $atlas_text$e0f66f9983e168c9373c8ba948e16b5f$atlas_text$, $atlas_text$ea1f7bb037c50b28f640989b1ed64861$atlas_text$, 2, $atlas_text$<h3>2DOF PID core</h3><p>FRAGMENT DEMO în OpMode fără actuator. TwoDofPid din acest nod; step de 500 TPS/20 ms, τD=20 ms. D ideal ar fi 2,5; filtrarea primei trepte dă 1,25, output se limitează la 1. Valorile nu sunt tuning recomandat.</p>$atlas_text$, $atlas_text$<h3>Experiment Java — treaptă de țintă și cădere de viteză</h3><p>FIȘIER COMPLET — TwoDofStepDemo.java, împreună cu TwoDofPid.java din această lecție. Se rulează la consolă. Afișează D, comanda brută și comanda limitată. Copiază clasele în același director și rulează <code>javac TwoDofPid.java TwoDofStepDemo.java</code>, apoi <code>java TwoDofStepDemo</code>. Primul apel inițializează istoricul la 1.500 TPS. Al doilea schimbă exact o intrare. Compară coloana D pentru gamma 0 și 1 și urmărește ce se taie prin limitarea la [0, 1].</p>$atlas_text$, $atlas_text$<h3>Experiment Java — treaptă de țintă și cădere de viteză</h3><p>FIȘIER COMPLET — TwoDofStepDemo.java, împreună cu TwoDofPid.java din această lecție. Se rulează la consolă. Afișează D, comanda brută și comanda limitată. Copiază clasele în același director și rulează <code>javac TwoDofPid.java TwoDofStepDemo.java</code>, apoi <code>java TwoDofStepDemo</code>. Primul apel inițializează istoricul la 1.500 TPS. Al doilea schimbă exact o intrare. Compară coloana D pentru gamma 0 și 1 și urmărește ce se taie prin limitarea la [0, 1].</p>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
  demo_code constant text := $atlas_text$public final class TwoDofStepDemo
{
    private static final double STEP_SECONDS = 0.020;
    private static final double INITIAL_TPS = 1500;

    public static void main(String[] args)
    {
        compare("Treapta de tinta", 2000, INITIAL_TPS);
        compare("Cadere de viteza", INITIAL_TPS, 1280);
    }

    private static void compare(String label, double targetTps, double measuredTps)
    {
        System.out.println(label);
        runCase(1, targetTps, measuredTps);
        runCase(0, targetTps, measuredTps);
    }

    private static void runCase(double gamma, double targetTps, double measuredTps)
    {
        // Kp, Ki and feedforward are zero to isolate D.
        TwoDofPid controller = new TwoDofPid(0, 0, 0.0001, 1, gamma, 0.020, 0, 1);
        controller.update(INITIAL_TPS, INITIAL_TPS, 0, STEP_SECONDS);
        double applied = controller.update(targetTps, measuredTps, 0, STEP_SECONDS);
        System.out.printf(java.util.Locale.ROOT,
            "gamma=%.0f D=%.2f brut=%.2f limitat=%.2f%n",
            gamma, controller.dTerm, controller.unsaturated, applied);
    }
}
$atlas_text$;
  demo_title constant text := $atlas_text$Experiment Java — treaptă de țintă și cădere de viteză$atlas_text$;
  demo_description constant text := $atlas_text$FIȘIER COMPLET — TwoDofStepDemo.java, împreună cu TwoDofPid.java din această lecție. Se rulează la consolă. Afișează D, comanda brută și comanda limitată.$atlas_text$;
begin
  update public.atlas_node_code_snippets
    set title=demo_title, description=demo_description, code=demo_code
    where project_id='ftc-main' and id=2200 and node_id=999523 and language='java'
      and md5(code)=$atlas_text$1c03bc9533027802f394e42f6a89d7ca$atlas_text$ and title='2DOF PID core';
  if not found then raise exception 'Global 2DOF demo changed since audit'; end if;

  update public.atlas_team_node_code_snippets
    set title=demo_title, description=demo_description, code=demo_code
    where project_id='ftc-main' and team_id=1 and id=629 and node_id=69 and language='java'
      and md5(code)=$atlas_text$1c03bc9533027802f394e42f6a89d7ca$atlas_text$ and title='2DOF PID core';
  if not found then raise exception 'Team 2DOF demo changed since audit'; end if;

  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_derivative_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_derivative_patches where public_id=item.public_id order by ordinal loop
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

-- Master audit E3/04. Document hysteresis, READY, and measured flywheel recovery.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_recovery_patches (
  public_id bigint not null, team_id bigint not null, global_md5 text not null, team_md5 text not null,
  ordinal integer not null, anchor text not null, global_replacement text not null, team_replacement text not null,
  primary key (public_id, ordinal)
) on commit drop;

insert into audit_recovery_patches values
  (999508, 54, $atlas_text$66a1bb874fe81174088266551b35e70a$atlas_text$, $atlas_text$e651ee399947d5bdd9c7edaa2087831f$atlas_text$, 1, $atlas_text$<h2>Surse și continuare</h2>$atlas_text$, $atlas_text$<h3>Fereastra de măsurare poate răsturna concluzia</h3>
<p>Imaginează-ți două loguri în care viteza minimă apare la 90 ms după contact. În logul A, banda este atinsă prima oară la 190 ms, dar viteza o depășește și reintră la 310 ms. În logul B, prima intrare este la 240 ms, apoi probele rămân în bandă. Cu hold de 100 ms și probe valide la fiecare 10 ms, READY se confirmă la 410 ms pentru A și 340 ms pentru B. Dacă iei doar prima intrare, A pare mai rapid. Dacă transferul așteaptă o confirmare stabilă, B poate alimenta cu 70 ms mai devreme în acest exemplu.</p>
<p>Păstrează patru repere distincte în fiecare rând de rezultat: markerul ales ca origine, minimul observat, prima intrare și confirmarea. Dacă ai doar <code>FEED_START</code> și contactul real vine la 35 ms după, o confirmare raportată la 340 ms după comandă înseamnă 305 ms după contact. Comparația devine incorectă dacă o rulare pornește cronometrul la comandă și alta la contact. Dacă markerul este doar un proxy, notează-l în raport și păstrează aceeași definiție peste runde.</p>
<p>Pentru o salvă, următoarea lansare poate întrerupe observarea. Marchează încercarea „recovery neconfirmat înainte de următorul contact” și păstrează timpul observat până acolo. Excluderea acestor rânduri lasă în raport doar cazurile care au reușit să recupereze. Dacă schimbi și intervalul feeder-ului, notează-l separat de performanța de viteză.</p>
<p><strong>Verifică.</strong> În exemplul B, ce raportezi dacă al doilea contact vine la 300 ms? Cum se modifică timpii A și B dacă ambele loguri folosesc comanda de alimentare emisă cu 35 ms înaintea contactului?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=flywheel-recovery">Compară recuperarea în modelul de ordinul întâi</a></p>
<h2>Surse și continuare</h2>$atlas_text$, $atlas_text$<h3>Fereastra de măsurare poate răsturna concluzia</h3>
<p>Imaginează-ți două loguri în care viteza minimă apare la 90 ms după contact. În logul A, banda este atinsă prima oară la 190 ms, dar viteza o depășește și reintră la 310 ms. În logul B, prima intrare este la 240 ms, apoi probele rămân în bandă. Cu hold de 100 ms și probe valide la fiecare 10 ms, READY se confirmă la 410 ms pentru A și 340 ms pentru B. Dacă iei doar prima intrare, A pare mai rapid. Dacă transferul așteaptă o confirmare stabilă, B poate alimenta cu 70 ms mai devreme în acest exemplu.</p>
<p>Păstrează patru repere distincte în fiecare rând de rezultat: markerul ales ca origine, minimul observat, prima intrare și confirmarea. Dacă ai doar <code>FEED_START</code> și contactul real vine la 35 ms după, o confirmare raportată la 340 ms după comandă înseamnă 305 ms după contact. Comparația devine incorectă dacă o rulare pornește cronometrul la comandă și alta la contact. Dacă markerul este doar un proxy, notează-l în raport și păstrează aceeași definiție peste runde.</p>
<p>Pentru o salvă, următoarea lansare poate întrerupe observarea. Marchează încercarea „recovery neconfirmat înainte de următorul contact” și păstrează timpul observat până acolo. Excluderea acestor rânduri lasă în raport doar cazurile care au reușit să recupereze. Dacă schimbi și intervalul feeder-ului, notează-l separat de performanța de viteză.</p>
<p><strong>Verifică.</strong> În exemplul B, ce raportezi dacă al doilea contact vine la 300 ms? Cum se modifică timpii A și B dacă ambele loguri folosesc comanda de alimentare emisă cu 35 ms înaintea contactului?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=flywheel-recovery&amp;team=1">Compară recuperarea în modelul de ordinul întâi</a></p>
<h2>Surse și continuare</h2>$atlas_text$),
  (999509, 55, $atlas_text$213d8ac7888a7fd0cd12c1d0846c551f$atlas_text$, $atlas_text$1c7626d77c99ed2c42b915e3f455197b$atlas_text$, 2, $atlas_text$<h2>Când trebuie pierdut READY imediat</h2>$atlas_text$, $atlas_text$<h3>Două axe bune în momente diferite și un singur cronometru</h3>
<p>Consideră două lansatoare independente, fiecare la ținta lui, cu bandă de intrare ±25 TPS, bandă de ieșire ±45 TPS și hold de 60 ms. Erorile din tabel sunt absolute. Eșantioanele sunt proaspete și sosesc la fiecare 20 ms. Cronometrul începe doar când ambele axe sunt simultan în banda strictă.</p>
<table><thead><tr><th>Timp (ms)</th><th>Abatere A / B (TPS)</th><th>Decizia</th></tr></thead><tbody>
<tr><td>0</td><td>18 / 37</td><td>OFF. A este în bandă, B încă nu.</td></tr>
<tr><td>20</td><td>21 / 24</td><td>Pornește hold-ul comun.</td></tr>
<tr><td>40</td><td>28 / 22</td><td>A iese din banda de intrare. Șterge cronometrul.</td></tr>
<tr><td>60</td><td>24 / 22</td><td>Pornește o fereastră nouă.</td></tr>
<tr><td>80 și 100</td><td>23 / 22</td><td>Ambele rămân în bandă. Hold-ul continuă.</td></tr>
<tr><td>120</td><td>24 / 20</td><td>Au trecut 60 ms de la proba de la 60 ms. READY.</td></tr>
<tr><td>140</td><td>38 / 20</td><td>READY rămâne activ sub pragul de ieșire.</td></tr>
<tr><td>160</td><td>46 / 20</td><td>READY cade imediat.</td></tr>
</tbody></table>
<p>Pragul larg are sens doar după confirmare. La 40 ms, abaterea de 28 TPS încă respectă banda de ieșire, însă READY nu fusese obținut. La 140 ms, abaterea mai mare de 38 TPS respectă aceeași bandă, iar starea se păstrează pentru că istoricul este diferit. La <code>FEED_START</code> pornește un ciclu nou prin resetarea gate-ului. Altfel, o lansare care nu produce imediat o abatere mare poate lăsa activ READY din lansarea precedentă.</p>
<p><strong>Verifică.</strong> Dacă proba de la 100 ms este stale și replay-ul marchează datele ca invalide, de unde pornește următorul hold? Ce se întâmplă dacă feeder-ul pornește exact la 140 ms?</p>
<h2>Când trebuie pierdut READY imediat</h2>$atlas_text$, $atlas_text$<h3>Două axe bune în momente diferite și un singur cronometru</h3>
<p>Consideră două lansatoare independente, fiecare la ținta lui, cu bandă de intrare ±25 TPS, bandă de ieșire ±45 TPS și hold de 60 ms. Erorile din tabel sunt absolute. Eșantioanele sunt proaspete și sosesc la fiecare 20 ms. Cronometrul începe doar când ambele axe sunt simultan în banda strictă.</p>
<table><thead><tr><th>Timp (ms)</th><th>Abatere A / B (TPS)</th><th>Decizia</th></tr></thead><tbody>
<tr><td>0</td><td>18 / 37</td><td>OFF. A este în bandă, B încă nu.</td></tr>
<tr><td>20</td><td>21 / 24</td><td>Pornește hold-ul comun.</td></tr>
<tr><td>40</td><td>28 / 22</td><td>A iese din banda de intrare. Șterge cronometrul.</td></tr>
<tr><td>60</td><td>24 / 22</td><td>Pornește o fereastră nouă.</td></tr>
<tr><td>80 și 100</td><td>23 / 22</td><td>Ambele rămân în bandă. Hold-ul continuă.</td></tr>
<tr><td>120</td><td>24 / 20</td><td>Au trecut 60 ms de la proba de la 60 ms. READY.</td></tr>
<tr><td>140</td><td>38 / 20</td><td>READY rămâne activ sub pragul de ieșire.</td></tr>
<tr><td>160</td><td>46 / 20</td><td>READY cade imediat.</td></tr>
</tbody></table>
<p>Pragul larg are sens doar după confirmare. La 40 ms, abaterea de 28 TPS încă respectă banda de ieșire, însă READY nu fusese obținut. La 140 ms, abaterea mai mare de 38 TPS respectă aceeași bandă, iar starea se păstrează pentru că istoricul este diferit. La <code>FEED_START</code> pornește un ciclu nou prin resetarea gate-ului. Altfel, o lansare care nu produce imediat o abatere mare poate lăsa activ READY din lansarea precedentă.</p>
<p><strong>Verifică.</strong> Dacă proba de la 100 ms este stale și replay-ul marchează datele ca invalide, de unde pornește următorul hold? Ce se întâmplă dacă feeder-ul pornește exact la 140 ms?</p>
<h2>Când trebuie pierdut READY imediat</h2>$atlas_text$),
  (999518, 64, $atlas_text$9f3028c736e17b559988c535d0c46393$atlas_text$, $atlas_text$427dce2724ae018dcd7a16049b61eefb$atlas_text$, 3, $atlas_text$<h2>TBH: o memorie a traversărilor targetului</h2>$atlas_text$, $atlas_text$<h3>Histerezisul îi dă comenzii memorie</h3>
<p>În varianta de recuperare hibridă, P + F ține în mod normal viteza, iar un boost poate cere comanda maximă când eroarea crește suficient. Pentru a decide când pornești boost-ul, pornește din eroarea semnată \(e=r-y\), cu ținta \(r\) și viteza măsurată \(y\) în TPS. O valoare pozitivă înseamnă că roata este sub țintă. Folosim pragul ON de 60 TPS și pragul OFF de 25 TPS. Sunt numere pentru exemplu.</p>
<table><thead><tr><th>Eroare curentă</th><th>Boost înainte</th><th>Boost după</th><th>Ce a decis</th></tr></thead><tbody>
<tr><td>43 TPS</td><td>OFF</td><td>OFF</td><td>Eroarea rămâne între praguri.</td></tr>
<tr><td>61 TPS</td><td>OFF</td><td>ON</td><td>Eroarea a trecut strict peste 60 TPS.</td></tr>
<tr><td>43 TPS</td><td>ON</td><td>ON</td><td>Aceeași eroare de mai sus, cu alt istoric.</td></tr>
<tr><td>25 TPS</td><td>ON</td><td>OFF</td><td>Eroarea a ajuns la pragul de oprire.</td></tr>
</tbody></table>
<p>Memoria este un singur boolean <code>boostEnabled</code>, păstrat între iterații. Când este activ, îl păstrezi doar cât timp <code>errorTps &gt; offThresholdTps</code>. Când este inactiv, îl pornești dacă <code>errorTps &gt; onThresholdTps</code>. În Java poți scrie regula explicit sau ca expresie condițională.</p>
<pre><code>if (boostEnabled)
{
    boostEnabled = errorTps &gt; offThresholdTps;
}
else
{
    boostEnabled = errorTps &gt; onThresholdTps;
}</code></pre>
<p>Forma compactă este <code>boostEnabled = boostEnabled ? errorTps &gt; offThresholdTps : errorTps &gt; onThresholdTps</code>. Clasa BangBangFlywheel din lecție folosește o bandă în jurul țintei pentru a comuta între două niveluri. Boost-ul din tabel folosește două praguri pozitive și revine la P + F când se stinge.</p>
<h3>Când boost-ul schimbă efectiv comanda</h3>
<p>Pentru \(u_b=F+K_pe\), plafonul \(u_{\max}\) este atins când \(e\ge(u_{\max}-F)/K_p\), dacă \(K_p&gt;0\). Cu FF = 0,75, plafon 1 și \(K_p=0{,}002\) duty/TPS, pragul de saturație este 125 TPS. La eroare de 150 TPS, P + F cere 1,05, deci comanda limitată e deja 1,00. La 70 TPS, P + F cere 0,89 și boost-ul mai poate adăuga 0,11. Dacă ai crescut deja P astfel încât acesta să atingă plafonul la 70 TPS, boost-ul are efect abia când cele două comenzi se despart mai târziu sau deloc.</p>
<p><strong>Verifică.</strong> Din starea OFF, ce se întâmplă exact la 60 TPS? Cu FF = 0,75 și eroare 70 TPS, cât de mare trebuie să fie P ca să atingă singur plafonul? Compară în simulator viteza, comanda executată și starea boost-ului.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=flywheel-recovery">Laboratorul de recuperare P + F cu boost</a></p>
<h2>TBH: o memorie a traversărilor targetului</h2>$atlas_text$, $atlas_text$<h3>Histerezisul îi dă comenzii memorie</h3>
<p>În varianta de recuperare hibridă, P + F ține în mod normal viteza, iar un boost poate cere comanda maximă când eroarea crește suficient. Pentru a decide când pornești boost-ul, pornește din eroarea semnată \(e=r-y\), cu ținta \(r\) și viteza măsurată \(y\) în TPS. O valoare pozitivă înseamnă că roata este sub țintă. Folosim pragul ON de 60 TPS și pragul OFF de 25 TPS. Sunt numere pentru exemplu.</p>
<table><thead><tr><th>Eroare curentă</th><th>Boost înainte</th><th>Boost după</th><th>Ce a decis</th></tr></thead><tbody>
<tr><td>43 TPS</td><td>OFF</td><td>OFF</td><td>Eroarea rămâne între praguri.</td></tr>
<tr><td>61 TPS</td><td>OFF</td><td>ON</td><td>Eroarea a trecut strict peste 60 TPS.</td></tr>
<tr><td>43 TPS</td><td>ON</td><td>ON</td><td>Aceeași eroare de mai sus, cu alt istoric.</td></tr>
<tr><td>25 TPS</td><td>ON</td><td>OFF</td><td>Eroarea a ajuns la pragul de oprire.</td></tr>
</tbody></table>
<p>Memoria este un singur boolean <code>boostEnabled</code>, păstrat între iterații. Când este activ, îl păstrezi doar cât timp <code>errorTps &gt; offThresholdTps</code>. Când este inactiv, îl pornești dacă <code>errorTps &gt; onThresholdTps</code>. În Java poți scrie regula explicit sau ca expresie condițională.</p>
<pre><code>if (boostEnabled)
{
    boostEnabled = errorTps &gt; offThresholdTps;
}
else
{
    boostEnabled = errorTps &gt; onThresholdTps;
}</code></pre>
<p>Forma compactă este <code>boostEnabled = boostEnabled ? errorTps &gt; offThresholdTps : errorTps &gt; onThresholdTps</code>. Clasa BangBangFlywheel din lecție folosește o bandă în jurul țintei pentru a comuta între două niveluri. Boost-ul din tabel folosește două praguri pozitive și revine la P + F când se stinge.</p>
<h3>Când boost-ul schimbă efectiv comanda</h3>
<p>Pentru \(u_b=F+K_pe\), plafonul \(u_{\max}\) este atins când \(e\ge(u_{\max}-F)/K_p\), dacă \(K_p&gt;0\). Cu FF = 0,75, plafon 1 și \(K_p=0{,}002\) duty/TPS, pragul de saturație este 125 TPS. La eroare de 150 TPS, P + F cere 1,05, deci comanda limitată e deja 1,00. La 70 TPS, P + F cere 0,89 și boost-ul mai poate adăuga 0,11. Dacă ai crescut deja P astfel încât acesta să atingă plafonul la 70 TPS, boost-ul are efect abia când cele două comenzi se despart mai târziu sau deloc.</p>
<p><strong>Verifică.</strong> Din starea OFF, ce se întâmplă exact la 60 TPS? Cu FF = 0,75 și eroare 70 TPS, cât de mare trebuie să fie P ca să atingă singur plafonul? Compară în simulator viteza, comanda executată și starea boost-ului.</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=flywheel-recovery&amp;team=1">Laboratorul de recuperare P + F cu boost</a></p>
<h2>TBH: o memorie a traversărilor targetului</h2>$atlas_text$);

do $apply$
declare
  item record;
  edit record;
  global_body text;
  team_body text;
begin
  for item in
    select distinct public_id, team_id, global_md5, team_md5 from audit_recovery_patches order by public_id
  loop
    select content into strict global_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict team_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_id
        and source_public_node_id=item.public_id and content_format='html' for update;

    if md5(global_body) is distinct from item.global_md5 or md5(team_body) is distinct from item.team_md5 then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;

    for edit in select * from audit_recovery_patches where public_id=item.public_id order by ordinal loop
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

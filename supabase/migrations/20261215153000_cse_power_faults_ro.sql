begin;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999490) is distinct from 'a777f379f3949097fb876ee0a71c748d' then raise exception 'Source changed'; end if; end $guard$;
update public.atlas_nodes set content=$cse$<article data-atlas-rewrite="deep-v2" data-atlas-clean="strict-v6">
<h2>Power Diagnostics — battery sag, current și brownout</h2>
<p>Când robotul «merge perfect pe stand» și moare exact când pornesc două motoare, problema poate să nu fie deloc PID. Alimentarea este parte din sistemul de control: tensiunea scade sub sarcină, cablurile au rezistență, iar hub-ul are limite.</p>
<blockquote><p><strong>Pe românește:</strong> O baterie nu este un rezervor de 12 V perfect. Este mai degrabă un rezervor legat printr-un furtun: când ceri debit mare, presiunea la capăt poate scădea.</p></blockquote>
<h2>Ce vei ști la final</h2><ul>
<li>diferențiezi open-circuit voltage de voltage under load;</li>
<li>înțelegi modelul simplu \(V_{\mathrm{load}}\approx V_{\mathrm{open}}-IR\);</li>
<li>corelezi current spikes cu velocity drop și reset/brownout;</li>
<li>separi battery issue de wiring issue;</li>
<li>construiești un test sigur de power health.</li>
</ul>
<h2>Prerechizite</h2><ul>
<li>Cablarea și conectarea hardware-ului FTC</li>
<li>FTC SDK Advanced Hardware APIs — VoltageSensor și DcMotorEx</li>
</ul>
<h2>1. Voltage sag</h2>
<p>Tensiunea bateriei scade când curentul crește din cauza rezistenței interne a bateriei + rezistenței cablurilor/conectorilor. Un screenshot cu «12,8 V înainte de meci» nu spune ce se întâmplă când drivetrain + shooter trag curent simultan.</p>
<h2>2. Current</h2>
<p>Curentul unui motor crește cu sarcina și poate deveni foarte mare aproape de stall. <code>DcMotorEx.getCurrent()</code> este util pentru trend/diagnostic; nu îl transforma direct în «forță pe bilă» fără model.</p>
<h2>3. Brownout și reset</h2>
<p>Dacă tensiunea sistemului cade suficient, dispozitivele pot deveni instabile, se pot reseta sau pot produce simptome care par software. Logurile și timestamp-urile sunt esențiale.</p>
<h2>4. Cablarea contează</h2>
<p>Un conector slăbit, contact oxidat, siguranță/switch problematic sau cablu subdimensionat poate adăuga rezistență. Verifică traseul de putere complet, nu doar bateria.</p>
<h2>5. Compensare software</h2>
<p>Voltage compensation poate ajuta modelul de feedforward, dar nu repară o baterie moartă sau un cablu prost. Și nu trebuie aplicată de două ori în straturi diferite.</p>
<h2>Termeni și unități</h2><table><thead><tr><th>Termen</th><th>Ce înseamnă</th></tr></thead><tbody>
<tr><td><strong>V_open</strong></td><td>tensiunea fără sarcină semnificativă.</td></tr>
<tr><td><strong>V_load</strong></td><td>tensiunea în timp ce consumatorii trag curent.</td></tr>
<tr><td><strong>voltage sag</strong></td><td>scăderea V sub sarcină.</td></tr>
<tr><td><strong>brownout</strong></td><td>stare de tensiune prea joasă pentru funcționare stabilă.</td></tr>
<tr><td><strong>stall current</strong></td><td>curent foarte mare când motorul nu se poate roti.</td></tr>
<tr><td><strong>internal resistance</strong></td><td>rezistența echivalentă care produce cădere de tensiune la curent.</td></tr>
</tbody></table>
<h2>Exemplu calculat — EXEMPLU IPOTETIC</h2>
<p>EXEMPLU IPOTETIC: V_open = 13,0 V, curent total = 20 A, rezistență echivalentă = 0,04 Ω. \(\Delta V\approx IR=0{,}8\,\mathrm V\), deci \(V_{\mathrm{load}}\approx12{,}2\,\mathrm V\). Dacă rezistența crește la 0,08 Ω din cablare/conectori, aceeași sarcină ar produce ~1,6 V cădere.</p>
<h2>Exemplu practic</h2>
<div data-atlas-embed="code" data-atlas-id="2146"></div>
<h2>Snippet 2 — DIAGNOSTIC</h2>
<div data-atlas-embed="code" data-atlas-id="2147"></div>
<h2>Diagnostic: simptom → cauză → verificare → remediere</h2>
<table><thead><tr><th>Simptom</th><th>Cauză probabilă</th><th>Verifică</th><th>Remediere</th></tr></thead><tbody>
<tr><td>Velocity cade când pornește alt mecanism</td><td>sag / bus voltage</td><td>voltage exact în același timestamp</td><td>baterie/cablare/compensare</td></tr>
<tr><td>Motor are current mare și velocity ~0</td><td>stall/jam</td><td>current+velocity</td><td>oprește, inspectează mecanica</td></tr>
<tr><td>Robot reset random la sarcină</td><td>brownout/conexiune</td><td>logs + voltage min</td><td>power path complet</td></tr>
<tr><td>Voltage bun pe stand, prost în meci</td><td>battery internal resistance / load</td><td>load test</td><td>scoate bateria slabă din rotație</td></tr>
</tbody></table>
<h2>Mini-lab / protocol de testare</h2><ol>
<li>Baterie încărcată și mecanică sigură.</li>
<li>Loghează voltage la 20–50 Hz împreună cu current/velocity.</li>
<li>Rulează motorul singur, apoi combinat cu drivetrain/shooter.</li>
<li>Notează voltage minimum și momentul exact al oricărei anomalii.</li>
<li>Repetă cu altă baterie și aceleași condiții.</li>
<li>Dacă diferența persistă, inspectează switch/conectori/cabluri.</li>
</ol>
<h2>Când NU folosești / când nu tragi concluzia asta</h2><ul>
<li>Nu folosi doar voltage static ca verdict de sănătate.</li>
<li>Nu crește current alert până «nu mai apare».</li>
<li>Nu face battery compensation ca să ascunzi o problemă electrică.</li>
</ul>
<h2>Ce să îți notezi</h2><ul>
<li>măsoară sub sarcină</li>
<li>current și voltage se interpretează împreună</li>
<li>software nu repară contactele electrice</li>
</ul>
<h2>Surse originale și lectură suplimentară</h2><ul>
<li><strong>[OFICIAL]</strong> <a href="https://docs.revrobotics.com/duo-control">REV — Control System Overview</a> — hardware/power context</li>
<li><strong>[OFICIAL]</strong> <a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/VoltageSensor.html">FTC RobotCore — VoltageSensor</a> — API de tensiune</li>
<li><strong>[OFICIAL]</strong> <a href="https://javadoc.io/doc/org.firstinspires.ftc/RobotCore/12.0.0/com/qualcomm/robotcore/hardware/DcMotorEx.html">FTC RobotCore — DcMotorEx</a> — current/alerts</li>
</ul>
<h2>Mini-recapitulare</h2>
<p>Power diagnostics înseamnă corelarea tensiunii sub sarcină, curentului și comportamentului mecanic. Voltage sag este efect fizic; brownout-ul este consecință posibilă; wiring-ul poate amplifica problema.</p>
<h2>Verifică-te</h2><ol>
<li>De ce 13 V fără sarcină nu garantează o baterie bună?</li>
<li>Ce înseamnă I·R în modelul simplu?</li>
<li>De ce current nu este direct egal cu forța pe proiectil?</li>
</ol>
<h2>Exercițiu practic</h2>
<p>Fă un run cu shooter singur și unul cu shooter+drivetrain. Compară Vmin, current și recovery.</p>
<p><strong>Urmează:</strong> REV Lynx — Bulk Caching AUTO vs MANUAL.</p>

<section><h2>Exemple complete: de la citire pasivă la sarcină controlată</h2>
<p>Ordinea recomandată: monitor pasiv de tensiune, diagnostic pasiv de curent, apoi testul controlat @Disabled. Citirile voltage/current sunt succesive, nu un snapshot perfect simultan. Suma curenților M1+M2 nu este curentul total al robotului și nu se introduce ca atare în estimarea rezistenței bateriei.</p><p>La test notează bateria/încărcarea, sarcina, durata, Vmin, curenții și intervalul real de eșantionare. Loggerul încearcă maximum 20 mesaje/s; telemetry are ritmul ei. Nu interpreta lipsa unui minim scurt în log ca dovadă că nu a existat.</p><h3>Battery voltage monitor</h3><p>FIȘIER COMPLET — BatteryVoltageMonitor.java. Selectează cea mai mică citire validă dintre VoltageSensor-urile disponibile și păstrează minimul observat în timpul OpMode-ului.</p><div data-atlas-embed="code" data-atlas-id="1987" contenteditable="false"></div><h3>Per-motor current diagnostic</h3><p>FIȘIER COMPLET — MotorCurrentDiagnostic.java. Citește curentul unui DcMotorEx și folosește un current alert configurabil. Pragul este parametru de test, nu limită universală. Test pasiv la power zero. setCurrentAlert definește un prag raportat de API, nu un circuit de întrerupere automată. Pentru sarcină controlată vezi exemplul următor.</p><div data-atlas-embed="code" data-atlas-id="1988" contenteditable="false"></div><h3>Controlled sag test logger</h3><p>FIȘIER COMPLET — ControlledSagTest.java, @Disabled. Motor1/motor2 la 0.30 doar cât A este ținut după START; verifică montajul și sarcina înainte. RobotLog încearcă cel mult 20 mesaje/s, separat de telemetry; nu garantează capturarea tranzienților. Curentul este suma celor două motoare, nu totalul robotului. Citirile sunt succesive; finally comandă zero.</p><div data-atlas-embed="code" data-atlas-id="1989" contenteditable="false"></div>
</section>
</article><h3>Tensiunea și curentul trebuie să descrie aceeași sarcină</h3>
<p>În loggerul de mai sus, tensiunea și curenții se citesc succesiv. Într-o probă cu o sarcină scurtă, apelul de tensiune poate prinde căderea, iar apelul de curent poate veni după ce sarcina s-a terminat. Valoarea afișată într-un rând de log nu este automat o pereche măsurată în același moment.</p>
<p>Într-un model didactic, sistemul stă la 12,8 V și 2 A. Sarcina ridică totalul la 10 A între 100 și 200 ms, iar tensiunea coboară la 11,84 V. Citirea tensiunii la 120 ms și cea a curentului la 130 ms descriu aceeași fază. Cu această pereche, căderea de 0,96 V împărțită la creșterea de 8 A dă 0,12 Ω. Rezultatul este rezistența echivalentă aleasă în model. O citire a curentului la 220 ms dă din nou 2 A. Diferența față de repaus ajunge zero și raportul nu se mai poate calcula.</p>
<p>Pentru o estimare de rezistență aparentă pe robot, folosește un punct de măsură cunoscut, compară două faze stabile din aceeași probă și verifică dacă ai curentul total care trece prin calea evaluată. Suma a doi curenți de motor poate fi utilă pentru comparații între acele motoare. Ea poate omite alte sarcini. Chiar cu date potrivite, raportul estimat poate include și rezistența cablurilor sau a conectorilor dintre baterie și punctul de măsură.</p>
<p><strong>Exersează.</strong> Dacă sarcina se termină la 200 ms și tensiunea se citește la 120 ms, de la ce decalaj începe curentul să descrie repausul?</p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=power-sample-skew">Schimbă decalajul dintre citiri în laborator</a> · <a href="https://ftcprogrammingatlas.com/node/999529">Vezi ce înseamnă aceeași iterație la citirile Lynx</a></p>
<h3>Bateria în experiment</h3><ul><li><a href="https://ftcprogrammingatlas.com/node/999681">Electricitate pentru FTC</a></li><li><a href="https://ftcprogrammingatlas.com/study-library.html?view=labs&amp;entry=sag">Simulatorul căderii de tensiune</a></li></ul>

<section data-cse-module="CSE-05">
<h2>CSE-05 — Alimentarea ca traseu complet și diagnosticarea defectelor</h2>
<p>Într-un robot FTC, alimentarea nu se termină la eticheta bateriei. Curentul trece printr-un circuit care include bateria, protecția ei, întrerupătorul, cablurile, conectorii și distribuția către consumatori. Orice porțiune comună mai multor consumatori poate influența comportamentul întregului robot. Un motor care pornește poate coincide cu pierderea comunicației, fără ca problema inițială să fie rețeaua. Invers, o deconectare nu demonstrează singură un defect electric. Obiectivul acestui capitol este să construiești o explicație verificabilă, pornind de la starea sistemului și de la dovezi.</p>
<h3>1. Desenează circuitul pe care îl ai efectiv</h3>
<p>Pe o foaie, urmărește alimentarea de la bornele bateriei până la Control Hub și, dacă există, până la Expansion Hub și celelalte dispozitive. Include întoarcerea curentului, nu numai firul pozitiv. Marchează fiecare conexiune detașabilă și fiecare segment comun. Cablul RS485 transportă comunicația între huburi; nu înlocuiește traseul de putere. Un Expansion Hub poate avea alimentare și totuși să nu comunice, sau poate pierde alimentarea în timp ce Control Hub continuă să funcționeze.</p>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/robot_building/wiring_guide/wiring-guide.html">Ghidul oficial FIRST pentru cablare</a> explică distribuția de 12 V, accesul la întrerupător și fixarea cablurilor. Folosește schema reală a robotului pentru identificarea segmentelor comune. O distribuție cu ramuri diferite nu elimină rezistența bateriei sau a segmentului comun dinaintea ramificării.</p>
<p>Exemplu conceptual: huburile A și B au o ramură de alimentare comună până la punctul X. Dacă ambele se resetează simultan, segmentul comun merită investigat. Dacă numai B dispare, ramura lui este o ipoteză mai specifică. Aceste observații ordonează investigația; nu exclud automat un defect software sau două probleme independente. Notează ce ai observat direct și ce ai dedus.</p>
<h3>2. Clasifică evenimentul înainte să alegi remedierea</h3>
<table><thead><tr><th>Observație</th><th>Întrebarea următoare</th><th>Concluzie încă nejustificată</th></tr></thead><tbody>
<tr><td>Niciun semn de pornire</td><td>Ajunge alimentare la dispozitiv prin traseul prevăzut?</td><td>„Aplicația este coruptă.”</td></tr>
<tr><td>Repornire când pornesc mecanismele</td><td>Ce arată tensiunea, jurnalul și starea huburilor în jurul evenimentului?</td><td>„PID-ul a resetat Android.”</td></tr>
<tr><td>Dispare numai Expansion Hub</td><td>Ce se întâmplă cu alimentarea și comunicația ramurii lui?</td><td>„Sigur este cablul RS485.”</td></tr>
<tr><td>DS pierde legătura, RC pare activ</td><td>Există dovezi de restart sau numai de întrerupere a comunicației?</td><td>„Bateria este defectă.”</td></tr>
<tr><td>O ieșire nu mai mișcă mecanismul</td><td>Comanda, portul, cablarea și mecanica sunt coerente?</td><td>„Tot robotul a intrat în brownout.”</td></tr>
</tbody></table>
<p>Separă dispariția unui mesaj de recuperarea funcției. După o repornire, faptul că rețeaua apare din nou nu dovedește că RC comunică bine cu modulele sau că robotul este gata de activare. Revenirea trebuie verificată pe straturi, cu mecanismele într-o stare sigură.</p>
<h3>3. Tensiunea măsurată are un loc și un moment</h3>
<p>O valoare trebuie însoțită de locul măsurării, sarcina activă și moment. Tensiunea raportată de un senzor al hubului nu reprezintă automat tensiunea exactă de la bornele bateriei în aceeași clipă. Un afișaj lent poate rata o întrerupere scurtă. De aceea formularea corectă este „minimul observat în această înregistrare”, nu „minimul absolut al sistemului”. Păstrează limitările chiar dacă graficul arată curat.</p>
<p>Model didactic: la un curent de 10 A, un segment cu rezistență echivalentă de 0,03 Ω produce o cădere de 0,30 V. La 20 A, același model produce 0,60 V. Pierderea rezistivă crește de la 3 W la 12 W, deoarece P = I²R. Valorile sunt ipotetice, nu specificații pentru un conector FTC și nu praguri de acceptare. Ele arată de ce un contact aparent neimportant poate conta mai mult când pornesc mai multe mecanisme.</p>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/robot_building/best_practices/power-management.html">FIRST Power Management</a> leagă cererea simultană a consumatorilor de căderi de tensiune și posibile pierderi de alimentare sau comunicație. Planifică sarcinile și măsoară comportamentul combinației reale. O comandă mai mică poate reduce cererea într-un anumit caz, dar efectul depinde de mecanică și de controller; verifică-l, nu îl presupune.</p>
<h3>4. Inspecția fără alimentare vine înaintea probei dinamice</h3>
<p>Oprește sistemul și deconectează bateria înainte de inspecția conexiunilor. Urmărește izolația, fixarea bateriei, cablurile prinse în mecanisme, tensiunea mecanică pe mufe și contactele vizibil deteriorate. Manipulează conectorul potrivit, fără să tragi de fire. Nu provoca deconectări prin mișcarea cablurilor pe un robot activ și nu crea un blocaj de motor pentru a obține un grafic spectaculos.</p>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/12v-battery-best-practices-and-troubleshooting">REV Battery Best Practices</a> recomandă verificarea conectorului, firelor și siguranței și avertizează împotriva folosirii bateriei cu deteriorări serioase. Respectă instrucțiunile încărcătorului și bateriei concrete. O siguranță arsă cere și investigarea cauzei; înlocuirea ei cu o valoare mai mare sau ocolirea protecției nu constituie diagnostic.</p>
<p>Nu confunda verificarea continuității cu testul sub sarcină. Un contact poate părea conectat la o verificare simplă și totuși să introducă pierderi în exploatare. Măsurarea electrică directă cere instrument și procedură potrivite: nu pune multimetrul configurat pentru curent direct între bornele bateriei. Pentru laboratorul acestui capitol sunt suficiente inspecția nealimentată și analiza jurnalelor existente.</p>
<h3>5. Bateria de referință este o comparație controlată</h3>
<p>Etichetează bateriile prin identificatori neutri, de exemplu A și B. Notează încărcarea, perioada de răcire/repaus, sarcina și condițiile probei. Înlocuiește bateria cu sistemul oprit, păstrând celelalte condiții. Dacă fenomenul dispare cu B, ai o asociere utilă cu schimbarea bateriei și reconectarea ei. Nu ai separat încă starea bateriei de un contact refăcut în timpul schimbării.</p>
<p>O comparație repetată poate întări ipoteza, dar nu justifica repetarea unui eveniment care produce încălzire, opriri sau deteriorare. Dacă există semne anormale, oprește proba și rezolvă problema înainte de continuare. Scopul este stabilirea unei configurații fiabile, nu acumularea de resetări. Nu declara bateria „bună” pentru toate sarcinile doar fiindcă robotul pornește.</p>
<h3>6. Jurnalul leagă efectul de context</h3>
<p>Pentru fiecare eveniment, înregistrează identificatorul probei, bateria, versiunea codului, mecanismele comandate, momentul comenzii, tensiunea observată, mesajele DS/RC și ce dispozitive au rămas active. Distinge timpul dispozitivului de timpul loggerului și notează dacă ceasurile sunt sincronizate. Un restart poate întrerupe chiar înregistrarea de care aveai nevoie; lipsa ultimei linii nu demonstrează singură o anumită cauză.</p>
<p><a href="https://docs.revrobotics.com/duo-control/troubleshooting-the-control-system/control-hub-troubleshooting">REV Control Hub Troubleshooting</a> tratează deconectarea asociată pornirii unui mecanism ca posibil indiciu de brownout și recomandă colectarea tiparelor și datelor de diagnostic. Păstrează formularea probabilistică. Sunetul de deconectare este un semnal de eveniment, nu un voltmetru și nici un diagnostic complet.</p>
<h3>7. Mini-laborator pasiv — trei dosare, trei ipoteze</h3>
<p>Folosește următoarele dosare fictive. Nu executa defectele pe robot. Pentru fiecare, scrie observația, două ipoteze, următoarea verificare și condiția de revenire la o stare cunoscută.</p>
<table><thead><tr><th>Dosar</th><th>Date disponibile</th><th>Ce trebuie separat</th></tr></thead><tbody>
<tr><td>A</td><td>DS pierde legătura după comandă; jurnalul are un gol; nu există citiri rapide de tensiune.</td><td>Restart al RC, problemă de alimentare și pierdere radio rămân ipoteze distincte.</td></tr>
<tr><td>B</td><td>Control Hub rămâne activ; Expansion Hub dispare; schema arată o ramură separată pentru acesta.</td><td>Alimentarea locală, RS485 și configurația cer dovezi diferite.</td></tr>
<tr><td>C</td><td>Cu bateria B nu mai apare problema; schimbarea a presupus și reconectarea mufei.</td><td>Îmbunătățirea observată nu izolează automat bateria de contact.</td></tr>
</tbody></table>
<p><strong>Rezultat așteptat:</strong> niciun dosar nu permite verdict definitiv numai din datele furnizate. O fișă bună propune o verificare care distinge ipotezele. <strong>Rezultat observat:</strong> completează cu propria analiză, fără să inventezi citiri. <strong>Revenire:</strong> păstrează schema și configurația de referință, marchează componentele suspecte și documentează ce condiții trebuie îndeplinite înainte de reactivare.</p>
<h3>8. Remediere, verificare și limită a concluziei</h3>
<p>După înlocuirea unui element, verifică întâi montajul fără alimentare, apoi pornirea și comunicația, apoi funcția în condițiile planificate pentru acel robot. Alege probe graduale, cu operator și oprire accesibilă. Nu combina remedierea electrică, schimbarea parametrilor de control și actualizarea software într-un singur experiment dacă vrei să identifici efectul fiecărei schimbări.</p>
<p>Raportul final poate spune: „În condițiile înregistrate, configurația B a terminat probele fără simptomul anterior.” Pentru a spune „problema este eliminată” trebuie să definești ce condiții ai verificat și ce a rămas netestat. Simulatorul de sag ajută la înțelegerea modelului; nu certifică bateria, conectorii sau protecțiile unui robot real.</p>
<h3>Verifică-te</h3>
<ol><li>De ce alimentarea unui hub și comunicația lui sunt două verificări separate?</li><li>Ce elemente comune investighezi când două huburi se resetează împreună?</li><li>De ce un minim bun în telemetrie nu exclude un tranzient scurt?</li><li>Ce variabilă suplimentară se schimbă atunci când înlocuiești bateria?</li><li>Ce pierdere produce modelul de 0,03 Ω la 20 A și de ce nu devine prag hardware?</li></ol>
<p><strong>Repere de corectare:</strong> alimentarea nu garantează date valide; se urmărește traseul comun; eșantionarea are limite; reconectarea poate modifica contactul; exemplul dă 12 W și folosește o rezistență ipotetică. Pentru protecțiile software continuă cu <a href="https://ftcprogrammingatlas.com/node/999517">Current-Aware Motor Control</a>; pentru circuit și unități revino la <a href="https://ftcprogrammingatlas.com/node/999681">Electricitate pentru FTC</a>.</p>
<p><strong>Glosar:</strong> traseu de putere — circuitul de alimentare și întoarcere; ramură — porțiune dedicată unui grup de consumatori; sag — scădere de tensiune sub sarcină; brownout — alimentare insuficientă pentru funcționare stabilă; configurație de referință — stare documentată cu comportament cunoscut; minim observat — cea mai mică valoare capturată, în limitele măsurării.</p>
<p><strong>Stare editorială:</strong> CSE-05 RO. Scenariile sunt fictive; laboratorul este pasiv. Validarea pe hardware nu este executată. Fotografii suplimentare ale traseului real și exemple măsurate: MEDIA REQUIRED. Extensia EN urmează după etapa RO.</p>
</section>$cse$ where project_id='ftc-main' and id=999490;
update public.atlas_translations set value=$cse$<blockquote data-cse-translation-status="CSE-05-pending"><p><strong>Romanian expansion available.</strong> CSE-05 has been added in Romanian; the English text below covers the earlier revision.</p></blockquote>
$cse$||value where project_id='ftc-main' and entity_type='node' and entity_id=999490 and field_name='content' and language='en' and position('CSE-05-pending' in value)=0;
commit;
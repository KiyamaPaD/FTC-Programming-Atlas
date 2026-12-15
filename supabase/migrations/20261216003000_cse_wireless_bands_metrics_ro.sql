begin;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999574) is distinct from '3a90a0ccf163937940c777ee9f37a577' then raise exception 'Source changed'; end if; end $guard$;
update public.atlas_nodes set content=replace(content,'</article>',$cse$
<section data-cse-module="CSE-18" data-cse-status="documented-wireless-metrics-device-validation-pending">
<h2>CSE-18 — 2,4 GHz versus 5 GHz: interferență, latență și pierderi</h2>
<p>O conexiune utilă robotului trebuie să transporte informația la timp, în condițiile în care robotul va lucra. Numărul de bare sau o valoare mare în Mbps nu descriu singure acest comportament. Capitolul leagă alegerea benzii de observații măsurabile și arată cum compari două configurații fără să confunzi o medie bună cu o legătură constantă.</p>
<p><strong>Obiective:</strong> deosebești banda de canal și de lățimea canalului; separi puterea semnalului de rata legăturii; explici latența, variația întârzierii și lipsa răspunsurilor; proiectezi o comparație repetabilă. Prerechizite: CSE-16 și CSE-17 din această lecție. Nu sunt prescrise canale universale, praguri oficiale de ping sau modificări pe un dispozitiv cu versiune necunoscută.</p>
<h3>1. Banda, canalul și lățimea canalului</h3>
<p>Banda este regiunea de frecvențe, de exemplu 2,4 GHz sau 5 GHz. Canalul este o alocare în acea regiune. Lățimea canalului descrie cât spectru este ocupat; nu este același lucru cu rata de transfer în Mbps. Două configurații care au numere de canal diferite pot totuși utiliza spectru care se suprapune, în funcție de lățime și planul de canale.</p>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/control_system_troubleshooting/monitoring_wireless_environment/monitoring-wireless-environment.html">FIRST — Monitoring the Wireless Environment</a> ilustrează suprapunerea canalelor de 2,4 GHz și folosește exemplul american 1/6/11. Nu transforma schema într-o listă universală de canale permise: regiunea, dispozitivul și configurația contează. Pagina descrie și traficul non-Wi-Fi ca posibil factor de degradare.</p>
<p><a href="https://www.cisco.com/c/en/us/td/docs/wireless/controller/9800/technical-reference/c9800-best-practices.html">Cisco — Catalyst 9800 Best Practices</a> explică agregarea canalelor de 20 MHz pentru lățimi mai mari și compromisurile în medii dense. Folosim sursa pentru concept, nu pentru comenzi de configurare Control Hub. „5 GHz nu se suprapune niciodată” este prea general dacă ignori lățimile agregate. Un meniu Cisco nu certifică existența aceleiași opțiuni pe hub.</p>
<h3>2. Alegerea benzii pentru ansamblul real</h3>
<p><a href="https://docs.revrobotics.com/duo-control/menu/control-hub-gs/updating-wifi-settings">REV — Updating Wi-Fi Settings</a> documentează cele două benzi ale Control Hub și recomandă 5 GHz pentru comunicația robotului în competiție, cu verificarea compatibilității Driver Station. Această recomandare nu înseamnă că orice client poate folosi orice canal sau că 5 GHz elimină interferența.</p>
<p>FIRST descrie raza mai limitată a benzii de 5 GHz ca un avantaj posibil într-o sală aglomerată. Pentru proiectul tău, întrebarea rămâne concretă: funcționează ansamblul în pozițiile și orientările necesare? Un test cu hub-ul pe masă și clientul lângă el nu reprezintă automat robotul complet, cu panouri, mecanisme și operator la distanța de lucru.</p>
<p>Construiește o matrice cu fiecare client necesar, banda disponibilă și rezultatul observat. Dacă un client nu vede rețeaua după schimbare, nu deduce imediat că parola este greșită. Revino la identificare și compatibilitate folosind CSE-17. Nu copia tabele istorice de telefoane drept certificare pentru toate dispozitivele actuale.</p>
<h3>3. Semnal puternic și canal disponibil sunt întrebări diferite</h3>
<p><a href="https://ftc-docs.firstinspires.org/en/latest/tech_tips/tech-tips/tech-tip-wifi-monitoring/tech-tip-wifi-monitoring.html">FIRST — Monitoring Your Robot’s Wi-Fi Connection</a> separă Signal Strength de Link Speed. Primul descrie nivelul semnalului, al doilea rata legăturii negociate. Pagina explică efectele distanței, zgomotului și congestiei, precum și influența orientării robotului și a metalului din apropiere.</p>
<p>Gândește-te la o sală în care auzi clar vorbitorul, dar trebuie să aștepți ca alții să termine. Această analogie explică de ce un semnal puternic nu garantează acces imediat la mediu. Două rețele prezente nu înseamnă automat două surse cu aceeași încărcare: una poate transmite rar, cealaltă mult. Numărarea SSID-urilor este o observație incompletă.</p>
<p>Rata afișată a legăturii nu este volumul util de date livrate aplicației pe secundă. Păstrează în raport eticheta indicatorului exact așa cum apare în instrument și explică ce măsoară. Nu converti o valoare în Mbps în milisecunde de răspuns fără un model și date suplimentare.</p>
<h3>4. Limitele indicatorilor Driver Station</h3>
<p>Ghidul FIRST de monitorizare descrie comutarea afișajului prin atingerea zonei rețelei/pingului. El avertizează și despre un bug Driver Hub: Link Speed poate rămâne la valoarea negociată inițial, afectând și barele. Înainte de concluzii, înregistrează versiunea și verifică dacă observația este actualizată pe dispozitivul tău; nu declarăm aici un build testat sau remediat.</p>
<p>O captură este utilă dacă se știe când și în ce condiții a fost făcută. O valoare care a rămas fixă nu dovedește că mediul a rămas identic. Păstrează logurile, intervalul și acțiunile din aceeași perioadă. Acest lucru permite altui membru să compare comportamentul fără să ghicească ordinea evenimentelor.</p>
<h3>5. Latență, RTT și prospețimea datelor</h3>
<p>Latența trebuie definită prin capetele măsurării. <a href="https://www.rfc-editor.org/rfc/rfc2681">RFC 2681</a> definește o metrică dus-întors; un RTT include ambele direcții și condițiile răspunsului. Nu împărți automat RTT la doi pentru a pretinde o măsurare pe un singur sens: direcțiile pot avea comportamente diferite. Metoda și timpul de procesare al răspunsului influențează interpretarea.</p>
<p>Pentru robot, sunt întrebări distincte: cât durează schimbul de rețea, cât durează iterația locală și cât de veche este observația folosită de control? Un pachet sosit acum poate conține o imagine produsă mai devreme. Reia secțiunea celor trei ceasuri din această lecție și documentează sursa fiecărui timp.</p>
<p>Exemplu ipotetic: operatorul vede o întârziere, dar măsurarea rețelei nu se schimbă în același interval. Următorul pas este corelarea cu timpul de procesare și cu sursa datelor, nu declararea rețelei perfecte. O singură metrică reduce incertitudinea pentru o întrebare, fără să explice întregul lanț.</p>
<h3>6. Jitter: scrie formula, nu doar numele</h3>
<p><a href="https://www.rfc-editor.org/rfc/rfc3393">RFC 3393</a> avertizează că termenul jitter are utilizări diferite și definește IP Packet Delay Variation prin diferențe între întârzieri pe un singur sens pentru perechi selectate. O deviație standard a pingurilor sau o diferență între RTT-uri nu trebuie prezentată automat ca aceeași metrică.</p>
<p>În laboratorul de mai jos raportăm explicit media diferențelor absolute dintre RTT-uri consecutive disponibile și alăturate în lista originală. Este un indicator didactic al variației RTT, nu implementarea metricii one-way din RFC. Când lipsește o probă, nu unim arbitrar vecinii aflați de o parte și de alta a ei.</p>
<p>Compară și mediana, percentila și maximul. Media poate ascunde rare întârzieri mari; maximul depinde de durata probei și de numărul de observații. O percentilă calculată pe un eșantion mic poate varia mult. Definește metoda de calcul pentru ca două rapoarte să fie comparabile.</p>
<h3>7. Pierderi, răspunsuri absente și limita observației</h3>
<p><a href="https://www.rfc-editor.org/rfc/rfc7680">RFC 7680</a>, care înlocuiește RFC 2680, include în definiția pierderii un prag de așteptare și cere raportarea lui. Absența unui răspuns dus-întors nu localizează singură pierderea: pot fi afectate cererea, răspunsul ori producerea acestuia. Într-un raport practic scrie mai întâi ce ai observat.</p>
<p>Un salt în numărul unei probe afișate poate apărea și dacă aplicația a omis publicarea sau afișarea. Nu îl eticheta fără dovezi drept pachet radio pierdut. Similar, retransmisiile de la niveluri inferioare pot modifica întârzierea fără să apară ca pierderi în rezultatul aplicației. Capitolul CSE-20 dezvoltă diagnosticul, după separarea serviciilor și porturilor în CSE-19.</p>
<h3>8. Laborator local cu date sintetice</h3>
<p>Două serii fictive conțin câte 20 de probe. A are răspunsuri constante; B are un vârf și o probă fără răspuns în fereastra didactică de 500 ms. <code>None</code> marchează acest ultim caz. Nu este prag oficial FTC, iar datele nu provin de la un robot. Programul nu transmite trafic.</p>
<pre><code class="language-python">from math import ceil, isclose
from statistics import mean, median

def summary(samples):
    valid = [x for x in samples if x is not None]
    ordered = sorted(valid)
    pairs = [(a, b) for a, b in zip(samples, samples[1:])
             if a is not None and b is not None]
    return {
        "mean_ms": round(mean(valid), 2),
        "median_ms": median(valid),
        "p95_nearest_rank_ms": ordered[ceil(0.95 * len(ordered)) - 1],
        "max_ms": max(valid),
        "unanswered_pct": 100 * (len(samples) - len(valid)) / len(samples),
        "adjacent_rtt_absdiff_ms": round(
            mean(abs(b - a) for a, b in pairs), 2),
    }

a = summary([30] * 20)
b = summary([20] * 18 + [220, None])
assert a["mean_ms"] == 30
assert b["median_ms"] == 20
assert b["p95_nearest_rank_ms"] == 220
assert b["unanswered_pct"] == 5
assert isclose(b["adjacent_rtt_absdiff_ms"], 11.11)
print("A", a)
print("B", b)
</code></pre>
<table><thead><tr><th>Serie fictivă</th><th>Media răspunsurilor</th><th>Mediană</th><th>p95 nearest-rank</th><th>Maxim</th><th>Fără răspuns</th></tr></thead><tbody>
<tr><td>A</td><td>30 ms</td><td>30 ms</td><td>30 ms</td><td>30 ms</td><td>0%</td></tr>
<tr><td>B</td><td>30,53 ms</td><td>20 ms</td><td>220 ms</td><td>220 ms</td><td>5%</td></tr>
</tbody></table>
<p><strong>Interpretare:</strong> mediile răspunsurilor sunt apropiate, dar seriile au comportamente diferite. Proba absentă nu este înlocuită cu zero și nu intră în media răspunsurilor; procentul ei este raportat separat. p95 este definit aici prin rangul rotunjit în sus și, pentru numai 19 răspunsuri în B, selectează chiar maximul.</p>
<p><strong>Limite:</strong> funcția presupune date nenegative și cel puțin două răspunsuri alăturate; nu este parser general de loguri. Nu atribuie seriile benzilor de 2,4 sau 5 GHz și nu stabilește o cauză radio. <strong>Observație pe robot:</strong> neexecutată. <strong>Revenire:</strong> exemplul nu modifică echipamente sau setări.</p>
<h3>9. Compararea configurațiilor în atelier</h3>
<p>Pregătește o fișă cu dispozitive/versiuni, bandă/canal, poziție, orientare, durată, sarcina aplicației și metoda măsurării. Schimbă o variabilă bine definită, apoi repetă ordinea A–B–A pentru a observa dacă diferența persistă când revii. Aceasta reduce unele ambiguități, fără să transforme mediul radio variabil într-un experiment perfect controlat.</p>
<p>Păstrează durata și numărul de probe comparabile. Înregistrează și rezultate nefavorabile. Dacă ai făcut măsurarea numai cu mecanismele oprite, scrie asta. Dacă ai schimbat simultan poziția hub-ului și canalul, nu atribui întregul efect canalului. O verificare în atelier nu certifică performanța în altă sală.</p>
<p>Definește criterii de acceptare pentru funcția robotului și condițiile testului; nu inventa o limită universală de milisecunde. La un eveniment, coordonează modificările cu personalul tehnic. Procedura de schimbare și reconectare este în CSE-17; nu efectua trafic de încărcare asupra altor rețele pentru acest laborator.</p>
<h3>Evaluare și surse vizuale</h3>
<p><strong>Întrebări:</strong> de ce Mbps nu înseamnă RTT? Cum se deosebește lățimea canalului de bandă? De ce un semnal puternic nu exclude așteptarea? Ce formulă numești jitter? Ce dovedește un răspuns absent? De ce rezultatul B nu identifică banda folosită? <strong>Master challenge:</strong> proiectează un raport în care alt coleg poate reproduce metoda și poate vedea separat datele, calculele și ipotezele.</p>
<p>Diagramele de spectru din FIRST Monitoring the Wireless Environment și exemplele de afișaj din FIRST Monitoring Your Robot’s Wi-Fi Connection sunt resurse oficiale legate mai sus. Nu sunt capturi ale dispozitivelor testate în această etapă. <strong>Glosar:</strong> RTT — timp dus-întors; throughput — debit util; link speed — rata legăturii; percentilă — prag determinat din distribuția datelor; congestie — competiție pentru resursele disponibile.</p>
<p><strong>Stare editorială:</strong> CSE-18 RO, 16 decembrie 2026. Explicații și laborator sintetic local; măsurătorile radio, confirmarea indicatorilor pe versiuni și capturile proprii rămân DEVICE VALIDATION PENDING / MEDIA REQUIRED. EN după RO. Urmează CSE-19 — servere HTTP, porturi și conflicte de bind.</p>
</section>
</article>$cse$) where project_id='ftc-main' and id=999574;
update public.atlas_translations set value=$cse$<blockquote data-cse-translation-status="CSE-18-pending"><p><strong>Romanian expansion available.</strong> CSE-18 wireless bands, interference and measurement fundamentals have been added in Romanian with a synthetic local lab. The earlier English revision below does not include this expansion; device measurements remain pending.</p></blockquote>
$cse$||value where project_id='ftc-main' and entity_type='node' and entity_id=999574 and field_name='content' and language='en' and position('CSE-18-pending' in value)=0;
commit;

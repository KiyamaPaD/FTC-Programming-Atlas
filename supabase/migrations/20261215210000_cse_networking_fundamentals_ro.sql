begin;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999574) is distinct from 'cda13d2c87d3e43d2b8a836f552f0c8e' then raise exception 'Source changed'; end if; end $guard$;
update public.atlas_nodes set content=replace(content,'</article>',$cse$
<section data-cse-module="CSE-16" data-cse-status="documented-networking-core-device-validation-pending">
<h2>CSE-16 — TCP/IP și bazele rețelelor pentru FTC</h2>
<p>„Sunt conectat la Wi-Fi, dar pagina nu merge” descrie un simptom, nu cauza. Conexiunea radio, configurația IP, transportul și aplicația sunt etape diferite. În acest capitol înveți să numești fiecare etapă și să formulezi o verificare care răspunde unei întrebări precise. Exemplele numerice sunt didactice; adresele reale se citesc din sistemul folosit.</p>
<p><strong>Obiective:</strong> deosebești IP de MAC, explici DHCP, citești un URL, identifici rolurile client/server și compari TCP, UDP, HTTP și WebSocket. Prerechizite: arhitectura din <a href="https://ftcprogrammingatlas.com/node/999586">sistemul de control FTC</a>. Această extensie pregătește configurarea access point-ului din CSE-17, studiul radio din CSE-18 și conflictele de porturi din CSE-19.</p>
<h3>1. Patru întrebări înainte de depanare</h3>
<table><thead><tr><th>Nivel practic</th><th>Întrebarea</th><th>Ce dovedește răspunsul</th></tr></thead><tbody>
<tr><td>Legătură</td><td>La ce rețea este asociată interfața?</td><td>Există o asociere declarată, nu acces garantat la aplicație.</td></tr>
<tr><td>IP și rutare</td><td>Ce adresă, prefix și rută sunt folosite?</td><td>Identifică configurația prin care sistemul încearcă să ajungă la destinație.</td></tr>
<tr><td>Transport</td><td>Ce protocol și ce port sunt vizate?</td><td>Identifică punctul de acces al serviciului.</td></tr>
<tr><td>Aplicație</td><td>Ce cerere primește ce răspuns?</td><td>Separă disponibilitatea serviciului de funcționarea operației cerute.</td></tr>
</tbody></table>
<p>Imaginează-ți că ajungi la o clădire: intrarea în curte, găsirea clădirii și găsirea biroului sunt verificări distincte. Analogia ajută orientarea, dar rețeaua nu garantează că fiecare „birou” există doar pentru că adresa clădirii este corectă. Păstrează observațiile pe niveluri și evită verdictul general „internetul robotului este stricat”.</p>
<h3>2. IP, prefix și gateway</h3>
<p>O adresă IPv4 identifică o interfață în contextul rețelei. Prefixul arată partea de rețea. În exemplul <code>192.168.43.23/24</code>, rețeaua este <code>192.168.43.0/24</code>, iar masca echivalentă este <code>255.255.255.0</code>. Nu deduce prefixul numai din primele numere ale adresei; înregistrează configurația efectivă.</p>
<p>Gateway-ul este următorul router folosit pentru rutele care îl indică. Dacă destinația este considerată locală, comunicarea nu necesită trecerea printr-un router către internet. Un gateway sau un DNS configurat nu certifică existența accesului la internet. Invers, absența internetului nu împiedică în sine un serviciu local să funcționeze.</p>
<p><a href="https://www.rfc-editor.org/rfc/rfc1918">RFC 1918</a> rezervă intervale IPv4 private, inclusiv <code>192.168.0.0/16</code>. Aceste adrese pot fi reutilizate în rețele separate. Două hub-uri aflate în rețele distincte pot avea aceeași adresă numerică; aceasta nu este numărul unic al robotului. Înainte de acces, identifică și rețeaua, nu numai IP-ul memorat.</p>
<h3>3. MAC și rezoluția locală</h3>
<p>MAC este o adresă de nivel legătură a interfeței, distinctă de IP, SSID și parola rețelei. În familia de rețele discutată aici apare uzual ca șase octeți hexazecimali. Pentru IPv4 pe o legătură compatibilă, ARP rezolvă corespondența dintre o adresă de protocol și adresa de legătură necesară transmisiei; baza mecanismului este <a href="https://www.rfc-editor.org/rfc/rfc826">RFC 826</a>.</p>
<p>Aceste identități au scopuri diferite: SSID numește rețeaua, MAC identifică interfața la nivelul legăturii, iar IP participă la adresare și rutare. Niciuna nu este, singură, dovada că ai deschis aplicația dorită. Nu copia o adresă MAC în câmpul URL și nu trata recunoașterea unei adrese ca autentificare a utilizatorului.</p>
<h3>4. DHCP și rolurile care coexistă</h3>
<p><a href="https://www.rfc-editor.org/rfc/rfc2131">DHCP, RFC 2131</a>, permite unui client să obțină parametri de configurare, precum o adresă IP, de la un server. Într-un flux inițial uzual apar Discover, Offer, Request și ACK. Atribuirea dinamică poate avea o durată de valabilitate, numită lease. O adresă obținută anterior nu trebuie presupusă actuală pentru orice conectare viitoare.</p>
<p>„Server” descrie un rol într-un protocol. Access point-ul oferă acces la legătura radio; serverul DHCP furnizează configurație; serverul web răspunde cererilor web. Același echipament poate îndeplini mai multe roluri. Faptul că DHCP a furnizat o adresă nu demonstrează că serverul web rulează. Faptul că browserul este client HTTP nu îl transformă în Driver Station.</p>
<p>Exercițiu de raționament: laptopul primește o adresă, dar consola nu se deschide. Ce știm? Există o configurație IP observată. Ce lipsește? Verificarea destinației, a rutei, a portului și a serviciului. Nu reseta toate componentele înainte de a nota ce etapă a funcționat.</p>
<h3>5. Citește URL-ul consolei</h3>
<p>Ghidul <a href="https://docs.revrobotics.com/duo-control/menu/control-hub-gs/connect-to-the-control-hub-robot-control-console">REV — Connect to the Robot Control Console</a> documentează accesul local Wi-Fi la <code>192.168.43.1:8080</code>. Pentru citirea explicită a componentelor folosim <code>http://192.168.43.1:8080/</code>. Este reperul metodei documentate; altă interfață de service poate avea altă adresă.</p>
<table><thead><tr><th>Componentă</th><th>Valoare în exemplu</th><th>Semnificație</th></tr></thead><tbody>
<tr><td>Schemă</td><td>http</td><td>Protocolul cererii web</td></tr>
<tr><td>Host</td><td>192.168.43.1</td><td>Destinația numerică</td></tr>
<tr><td>Port</td><td>8080</td><td>Punctul serviciului vizat</td></tr>
<tr><td>Cale</td><td>/</td><td>Resursa cerută în serviciu</td></tr>
</tbody></table>
<p>Portul și calea nu se substituie: <code>:8080</code> nu înseamnă <code>/8080</code>. Introdu adresa în bara de adrese. Folosirea unui IP literal elimină nevoia de a rezolva un nume DNS pentru acel host, dar nu repară o rută greșită. Nu schimba automat schema în HTTPS presupunând că orice serviciu HTTP oferă și TLS.</p>
<h3>6. Port, socket și conexiune</h3>
<p>Un endpoint de transport se descrie prin protocol, adresă și port. Un socket este obiectul prin care programul folosește comunicarea. Pentru o conexiune TCP urmărești ambele capete: adresa și portul clientului, respectiv adresa și portul serverului. Clientul folosește frecvent un port local temporar; nu trebuie să copieze portul serverului pe partea sa.</p>
<p>Exemplu conceptual: <code>192.168.43.23:53000</code> comunică prin TCP cu <code>192.168.43.1:8080</code>. Numărul 53000 este ales doar pentru ilustrare. Mai mulți clienți pot accesa același serviciu fără ca fiecare să primească un port de server diferit. Porturile TCP și UDP aparțin unor spații distincte; același număr nu certifică același protocol.</p>
<p>Consecința pentru diagnostic este concretă: notează protocolul împreună cu portul. „Portul 8080” fără context nu descrie tot serviciul. Mecanismele de bind, serviciile care concurează și interpretarea unei excepții de adresă ocupată sunt dezvoltate în CSE-19, după configurarea accesului și studiul legăturii radio.</p>
<h3>7. TCP și UDP: proprietăți, nu clasament</h3>
<p><a href="https://www.rfc-editor.org/rfc/rfc9293">TCP, RFC 9293</a>, oferă aplicației un flux de octeți fiabil și ordonat, cu detectarea pierderilor și retransmisii. Fluxul nu păstrează automat granițele mesajelor aplicației: două scrieri nu obligă receptorul să facă două citiri corespunzătoare. Protocolul aplicației trebuie să definească delimitarea. Fiabilitatea nu promite un termen maxim de livrare sau succesul unei operații după o cădere definitivă.</p>
<p><a href="https://www.rfc-editor.org/rfc/rfc768">UDP, RFC 768</a>, este baza modelului cu datagrame; mecanismul de bază nu garantează livrarea, ordinea sau protecția împotriva duplicatelor. Aplicația poate adăuga numere de secvență, confirmări sau alte mecanisme. RFC-ul de bază nu este inventarul tuturor extensiilor ulterioare. Alegerea UDP nu produce automat latență mică și nu înlocuiește măsurarea rețelei.</p>
<p>Pentru robot, întrebarea utilă este ce înseamnă o informație întârziată. O comandă veche poate fi inutilă chiar dacă ajunge intactă. De aceea trebuie separate integritatea, ordinea și prospețimea. Capitolul nu atribuie tuturor canalelor FTC același transport: verifică documentația și implementarea versiunii SDK pentru canalul concret analizat.</p>
<h3>8. HTTP și WebSocket</h3>
<p><a href="https://www.rfc-editor.org/rfc/rfc9110">HTTP, RFC 9110</a>, definește semantica cererilor și răspunsurilor: metodă, țintă, cod de stare, antete și conținut. Un răspuns HTTP primit arată că s-a realizat un schimb cu un serviciu; codul și conținutul trebuie interpretate pentru operația cerută. Versiunea contează: HTTP/3 folosește QUIC peste UDP, deci afirmația „orice HTTP este TCP” este prea largă.</p>
<p><a href="https://www.rfc-editor.org/rfc/rfc6455">WebSocket, RFC 6455</a>, descrie handshake-ul și schimbul bidirecțional de mesaje peste conexiunea TCP a protocolului de bază. Nu cere prin definiție un număr de port separat de serviciul web. O pagină încărcată nu dovedește că s-a stabilit și canalul ei de date live.</p>
<p>Într-o interfață de telemetrie, poți avea HTML vizibil și valori înghețate. Desparte încărcarea paginii, conectarea fluxului și producerea datelor de către aplicație. Aceasta este o ipoteză de investigație, nu o afirmație despre protocolul fiecărei versiuni Dashboard sau Panels. Identifică biblioteca și buildul înainte să documentezi canalul concret.</p>
<h3>9. Laborator pasiv: URL și subrețea</h3>
<p>Rulează în Python 3 următorul exemplu. El interpretează șiruri și calculează apartenența la o rețea; nu deschide socket-uri și nu trimite pachete. Adresa laptopului și prefixul sunt fictive, nu valori impuse dispozitivului tău. API-urile sunt documentate în <a href="https://docs.python.org/3/library/ipaddress.html">ipaddress</a> și <a href="https://docs.python.org/3/library/urllib.parse.html">urllib.parse</a>.</p>
<pre><code class="language-python">from ipaddress import ip_address, ip_interface
from urllib.parse import urlsplit

url = urlsplit("http://192.168.43.1:8080/")
laptop = ip_interface("192.168.43.23/24")
hub = ip_address(url.hostname)
other = ip_address("192.168.44.23")

assert (url.scheme, url.hostname, url.port, url.path) == (
    "http", "192.168.43.1", 8080, "/"
)
assert str(laptop.network) == "192.168.43.0/24"
assert hub in laptop.network
assert other not in laptop.network
print(url.scheme, url.hostname, url.port, url.path)
print(laptop.network, hub in laptop.network, other in laptop.network)
</code></pre>
<p><strong>Rezultat așteptat:</strong> prima linie arată componentele URL; a doua arată <code>192.168.43.0/24 True False</code>. Acest calcul confirmă apartenența numerică pentru prefixul introdus. Aceeași subrețea nu garantează accesul; o destinație din altă subrețea poate fi accesibilă prin rutare. Nu transforma rezultatul într-un test de conectivitate.</p>
<p><strong>Observație pe robot:</strong> neexecutată. <strong>Revenire:</strong> exemplul nu schimbă configurații. Pentru o fișă reală, citește SSID-ul, interfața, IP-ul, prefixul și adresa serviciului; păstrează necunoscute câmpurile neobservate. Nu folosi valorile demonstrative ca justificare pentru a seta manual IP-ul hub-ului.</p>
<h3>10. Trei dosare de diagnostic</h3>
<ol><li><strong>SSID corect, adresă necunoscută:</strong> verifică întâi configurația interfeței; nu afirma că serviciul web a căzut.</li><li><strong>URL scris cu /8080:</strong> corectează separarea host/port/cale și repetă accesul documentat; o greșeală de URL nu dovedește interferență radio.</li><li><strong>Pagina apare, datele rămân vechi:</strong> notează momentul și canalul afectat; investighează separat fluxul și sursa datelor. Nu folosi încărcarea paginii drept certificat al întregului sistem.</li></ol>
<p>Pentru fiecare dosar scrie observația, ipoteza, verificarea și limita concluziei. Nu inventa un timp de răspuns și nu numi o verificare „trecută” fără rezultat înregistrat. Compară cu măsurătorile și cele trei ceasuri explicate anterior în această lecție.</p>
<h3>Evaluare, glosar și continuare</h3>
<p><strong>Evaluare:</strong> explică de ce aceeași adresă privată poate apărea pe două rețele; ce oferă DHCP; de ce portul nu este calea; ce lipsește pentru delimitarea mesajelor TCP; de ce UDP nu garantează prospețimea; ce dovedește exclusiv laboratorul Python. <strong>Master challenge:</strong> construiește o fișă de acces pentru un coleg, cu câmpuri pentru interfață, SSID, adresă/prefix, rută, protocol, port, cale și dovada obținută la fiecare nivel.</p>
<p><strong>Glosar:</strong> endpoint — capăt de comunicare; lease — alocare cu valabilitate; subnet — subrețea; gateway — următor router pe o rută; datagramă — unitate de date UDP; flux — succesiune de octeți TCP; handshake — negocierea inițială; client/server — roluri într-un protocol.</p>
<p><strong>Stare editorială:</strong> CSE-16 RO, 15 decembrie 2026. Nucleu documentat și laborator local pasiv; probele pe dispozitive rămân DEVICE VALIDATION PENDING, capturile suplimentare MEDIA REQUIRED. EN după etapa RO. Urmează CSE-17 — Control Hub Access Point.</p>
</section>
</article>$cse$) where project_id='ftc-main' and id=999574;
update public.atlas_translations set value=$cse$<blockquote data-cse-translation-status="CSE-16-pending"><p><strong>Romanian expansion available.</strong> CSE-16 networking fundamentals and a passive local lab have been added in Romanian. The English text below covers the earlier revision; device validation remains pending.</p></blockquote>
$cse$||value where project_id='ftc-main' and entity_type='node' and entity_id=999574 and field_name='content' and language='en' and position('CSE-16-pending' in value)=0;
commit;

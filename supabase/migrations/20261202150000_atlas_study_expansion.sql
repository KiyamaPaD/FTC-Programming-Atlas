-- Expand the public curriculum and its InfotronX mirror atomically.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table expansion_lessons (
  key text primary key, title text unique, x numeric, y numeric, parent text, source text, body text
) on commit drop;
insert into expansion_lessons values
  ('electric', 'Electricitate pentru FTC — sarcină, tensiune și putere', 1720, 2890, '999473', 'https://openstax.org/details/books/university-physics-volume-2', '<h2>Ce cumpără bateria cu un volt?</h2>
<p>Imaginează-ți două motoare conectate la aceeași baterie. La borne pot avea aceeași tensiune, dar motorul care împinge un mecanism greu poate trage mai mult curent. Tensiunea descrie energia disponibilă pentru fiecare unitate de sarcină. Curentul descrie câtă sarcină trece într-o secundă. Împreună arată câtă energie se transferă pe secundă.</p>
<h3>De la sarcină la putere</h3>
<p>Alege un sens pozitiv printr-un fir și numește \(Q\) sarcina netă care a trecut, în coulombi. Raportul dintre transfer și durata lui este curentul mediu. Când intervalul devine foarte scurt, obții curentul instantaneu \(I=dQ/dt\), în amperi, adică C/s. O diferență de potențial de 1 V corespunde la 1 J pentru fiecare C. La tensiune constantă, energia transferată este \(W=UQ\). Împărțind un transfer mic la durata lui rezultă \(P=UI\), în wați.</p>
<h3>Două reguli de contabilitate</h3>
<p>Într-un nod al unui circuit staționar, sarcina electrică nu se adună. Dacă intră 5 A și pleacă 2 A pe o ramură, cealaltă preia 3 A. Pe o buclă de circuit concentrat, când termenii inductivi sunt incluși în elementele modelului, suma variațiilor de tensiune este zero. Dacă sursa ridică potențialul cu 12 V și o rezistență de cablaj consumă 1 V, la restul circuitului rămân 11 V.</p>
<p>Pentru un rezistor ideal cu rezistență constantă, \(U=RI\). Înlocuind în putere obții \(P=I^2R\). La \(R=0{,}05\,\Omega\), trecerea de la 10 A la 20 A crește disiparea de la 5 W la 20 W. De aceea o rezistență mică de contact poate deveni importantă sub sarcină mare.</p>
<h3>În robot și în log</h3>
<p>Cu un driver PWM, bucla locală prin motor poate purta curent și când bateria nu livrează acel curent prin driver în acel moment. Într-un convertor ideal cu flux de putere în sensul alimentării, egalarea puterilor medii dă aproximativ \(I_{bat}=D I_{motor}\) pentru curent de motor aproape constant. La D = 0,5 și 8 A în motor, modelul dă 4 A medii din baterie. Modul de comutare, ondulația și pierderile schimbă acest rezultat. În log, marchează clar ce canal ai citit. Compară aceeași baterie în repaus și în două teste scurte cu sarcini diferite.</p>
<p><strong>Verificare.</strong> Dacă trec 3 C în 0,2 s, care este curentul mediu? La aceeași tensiune, câtă putere consumă două ramuri de 2 A și 3 A împreună?</p>
<p><a href="{{motor}}">Cum transformă motorul curentul în rotație</a> · <a href="{{999490}}">Tensiunea sub sarcină</a> · <a href="{{study:formulas:current}}">Formule de electricitate</a> · <a href="{{study:labs:sag}}">Laboratorul de voltage sag</a></p>'),
  ('motor', 'Motor DC cu perii — câmp magnetic, cuplu și comutație', 1720, 2660, 'electric', 'https://openstax.org/details/books/university-physics-volume-2', '<h2>De ce o bobină se rotește mai mult de jumătate de tură?</h2>
<p>Curentul dintr-un fir produce un câmp magnetic în jurul lui. Înfășoară firul de mai multe ori și contribuțiile spirelor se adună. O bobină alimentată are astfel doi poli. Un magnet permanent din stator furnizează câmpul în care se află bobina. Pe cele două laturi ale buclei curentul are sensuri opuse, deci forțele magnetice pot forma un cuplu în jurul axului.</p>
<h3>Ce parte rămâne fixă și ce se mișcă?</h3>
<p>Statorul ține magneții, rotorul poartă bobinele, axul transmite cuplul, rulmenții ghidează axul. Periile conduc curentul către lamelele comutatorului care se rotește împreună cu rotorul. În modelul cu o singură buclă, cuplul scade când bobina se apropie de aliniere. Când rotorul trece în următoarea jumătate a rotației, comutatorul schimbă conexiunea aceleiași bobine, inversând curentul astfel încât cuplul să împingă în continuare în sensul rotației. Mai multe bobine ajută să existe cuplu și în zonele în care una singură ar trece printr-un punct mort.</p>
<h3>Forță, braț, accelerație</h3>
<p>Pentru o porțiune dreaptă de lungime \(\ell\), în câmp uniform de modul \(B\), forța are modulul \(F=B I\ell\sin\varphi\), unde \(\varphi\) este unghiul dintre direcția curentului și câmp. Un braț perpendicular de 2 cm și două forțe de câte 0,2 N pe laturi opuse produc \(2\cdot0{,}02\cdot0{,}2=0{,}008\,\mathrm{N\,m}\). Dacă sensul uneia dintre forțe din desen ar fi inversat, momentele s-ar anula în acea geometrie.</p>
<p>Lanțul este comandă normalizată → comutarea driverului → tensiune la motor → curent → forțe magnetice → cuplu net → accelerație unghiulară. Sarcina, frecarea și inerția intervin după producerea cuplului. Encoderul măsoară o consecință a rotației. Un encoder în cuadratură furnizează două semnale decalate A și B. Ordinea tranzițiilor separă sensurile, apoi se adună sau se scad ticks. Motorul se poate roti fără encoder, iar firmware-ul are nevoie de feedback pentru un mod care reglează viteza după encoder.</p>
<h3>Cum îl verifici?</h3>
<p>Observă mecanismul fără sarcină cu o comandă mică. Compară sensul mecanic cu sensul creșterii poziției și al vitezei măsurate. Notează configurația encoderului și raportul de transmisie. La un motor brushless, comutația este electronică și mecanismul cu perii descris aici nu se aplică.</p>
<p><strong>Verificare.</strong> Ce s-ar întâmpla dacă ai alimenta o singură bobină fără comutație? Cum se modifică accelerația inițială dacă dublezi inerția și păstrezi cuplul net?</p>
<p><a href="{{rl}}">Bobina, inductanța și Back EMF</a> · <a href="{{999485}}">Semnalele encoderului</a> · <a href="{{study:labs:pwm}}">Laboratorul PWM</a> · <a href="{{study:labs:motor-commutation}}">Cuplul la diferite unghiuri</a></p>'),
  ('rl', 'Inductanță și Back EMF — de ce scade curentul când motorul accelerează', 2200, 2660, 'motor', 'https://ctms.engin.umich.edu/CTMS/?example=MotorSpeed&section=SystemModeling', '<h2>Două fenomene folosesc aceeași bobină</h2>
<p>Dacă schimbi curentul prin bobină, câmpul ei magnetic se schimbă. Dacă rotești o bobină într-un câmp magnetic, fluxul prin ea se schimbă chiar și cu curent constant. Ambele schimbări pot induce tensiune. Diferența dintre ele explică ce vezi chiar la pornirea motorului și ce vezi după ce a accelerat.</p>
<h3>Fluxul și inductanța</h3>
<p>Fluxul magnetic \(\Phi\) măsoară componenta câmpului care străbate o suprafață, în weberi. Pentru o buclă plană de arie A în câmp uniform, \(\Phi=BA\cos\theta\), unde θ este unghiul dintre câmp și normala suprafeței. Legea lui Faraday dă tensiunea indusă \(\mathcal E=-N\,d\Phi/dt\) pentru N spire identice. Semnul lui Lenz arată că efectul electric tinde să se opună variației fluxului. Într-o bobină liniară idealizată, fluxul înlănțuit este proporțional cu curentul și coeficientul este inductanța \(L\), măsurată în henry. Energia acumulată este \(LI^2/2\), din integrarea puterii \(LI\dot I\).</p>
<h3>Calculează o pornire RL</h3>
<p>Cu rotorul considerat nemișcat pe fereastra studiată, \(U=RI+L\dot I\). Un salt instantaneu al lui I ar cere un impuls de tensiune, deci la tensiune finită curentul rămâne continuu. Scrie \(z=I-U/R\). Pentru U constant, \(\dot z=-(R/L)z\). Dacă \(I(0)=0\), rezultă \(I(t)=(U/R)(1-e^{-Rt/L})\). La U = 12 V, R = 2 Ω și L = 0,2 H, după o constantă de timp \(L/R=0{,}1\,\mathrm{s}\), curentul este \(6(1-e^{-1})\approx3{,}79\,\mathrm{A}\). Valorile sunt ipotetice.</p>
<h3>Ce se schimbă când rotorul se rotește?</h3>
<p>Rotația induce Back EMF, aproximată prin \(E=k_e\omega\). Ea intră în bilanțul de tensiune \(U=RI+L\dot I+E\). Când curentul variază lent, \(I\approx(U-E)/R\). La aceeași comandă de tensiune, dacă sarcina reduce viteza, E scade, I crește și cuplul \(k_t I\) crește. O limită de curent a driverului poate tăia această relație. La ax blocat, E dispare, iar pierderea \(I^2R\) poate supraîncălzi motorul.</p>
<p>La un volant care recuperează după sarcină, măsoară tensiunea, viteza și curentul cu timpi proprii. Un curent ridicat la viteză mică poate fi normal imediat după pornire. Durata, temperatura și contextul diferențiază pornirea de o blocare persistentă.</p>
<p><strong>Verificare.</strong> Ce valoare are curentul după timp lung într-un RL ideal? La U = 12 V, R = 2 Ω și E = 8 V, cât curent rămâne în regim staționar?</p>
<p><a href="{{model}}">Modelul complet al motorului</a> · <a href="{{study:labs:rl}}">Laboratorul RL</a> · <a href="{{study:labs:back-emf}}">Laboratorul Back EMF</a></p>'),
  ('model', 'De la motorul DC la matrice și funcția de transfer', 2200, 2420, 'rl', 'https://ctms.engin.umich.edu/CTMS/?example=MotorSpeed&section=SystemModeling', '<h2>Două lucruri trebuie să supraviețuiască între pași</h2>
<p>Ca să prezici ce urmează pentru un motor, este util să știi cât de repede se rotește și cât curent circulă deja prin bobină. Curentul contează pentru cuplu acum. Viteza contează pentru Back EMF acum. Cu aceleași tensiune și viteză, două motoare cu curenți inițiali diferiți pot avea accelerații diferite. Acesta este motivul pentru care modelul păstrează ambele valori în stare.</p>
<h3>Izolează derivatele, apoi adună coeficienții</h3>
<p>Fie comanda \(u=U\) în V și perturbația \(d=\tau_{\mathrm{load}}\) în N·m. Curentul I se măsoară în A, viteza ω în rad/s, R în Ω, L în H, J în kg·m², b în N·m·s/rad. \(k_e\) convertește viteza în volți, iar \(k_t\) curentul în cuplu.</p>
<p>\[\begin{aligned}\dot I&=-\frac RL I-\frac{k_e}{L}\omega+\frac uL\\
\dot\omega&=\frac{k_t}{J}I-\frac bJ\omega-\frac dJ\end{aligned}\]</p>
<p>Prima linie spune cum tensiunea împinge curentul în sus, rezistența și Back EMF îl trag în jos. A doua transformă cuplul net în accelerație. Punând coeficienții lui I și ω în coloanele matricei A, obții sistemul \(\dot x=Ax+Bu+Ed\), cu \(x=(I,\omega)^T\).</p>
<p>\[A=\begin{bmatrix}-R/L&-k_e/L\\k_t/J&-b/J\end{bmatrix}\]</p>
<p>\[B=\begin{bmatrix}1/L\\0\end{bmatrix},\qquad E=\begin{bmatrix}0\\-1/J\end{bmatrix}\]</p>
<p>Dacă măsurăm numai viteza, \(y=Cx+Du\) cu \(C=[0\ \ 1]\) și D = 0. De exemplu, la R = 2 Ω, L = 0,2 H, U = 8 V, I = 0 și ω = 0, \(\dot I=40\,\mathrm{A/s}\). Cu sarcină zero, \(\dot\omega=0\) la acel instant. Imediat ce I devine pozitiv, apare accelerația.</p>
<h3>Elimină curentul pentru a obține relația intrare–ieșire</h3>
<p>Ia condiții inițiale nule și d = 0. Transformata Laplace transformă derivatele în înmulțiri cu s. Obții \((Ls+R)I(s)+k_e\Omega(s)=U(s)\) și \((Js+b)\Omega(s)=k_tI(s)\). Înlocuiește I(s) din a doua relație în prima.</p>
<p>\[\frac{\Omega(s)}{U(s)}=\frac{k_t}{(Ls+R)(Js+b)+k_ek_t}\]</p>
<p>Dacă timpul electric este mult mai scurt decât timpul mecanic și zona experimentului permite aproximația, se poate neglija \(L\dot I\). Modelul de viteză își pierde atunci un pol. Compară primul segment al răspunsului la treaptă între cele două modele înainte să alegi ordinul. Parametrii încălziți, frecarea statică și saturația pot face ca datele reale să difere substanțial.</p>
<p><strong>Verificare.</strong> Cum se modifică C dacă senzorul măsoară curentul? Ce termen trebuie păstrat dacă există o sarcină nenulă în proba de identificare?</p>
<p><a href="{{999557}}">Lecția State Space</a> · <a href="{{999560}}">Identificare din date</a> · <a href="{{study:formulas:dc-motor}}">Fișa de formule a motorului</a></p>'),
  ('multivar', 'Funcții de mai multe variabile — de la pantă la Jacobian și Hessian', 2200, 3400, '999592', 'https://openstax.org/details/books/calculus-volume-3', '<h2>Ce pantă are un teren în care poți merge în orice direcție?</h2>
<p>Pe o dreaptă alegi înainte sau înapoi. Pe o suprafață poți merge spre est, spre nord sau între ele. Dacă înălțimea este dată de \(f(x,y)\), pentru o pantă spre est schimbi x și păstrezi y. Pentru orice altă direcție ai nevoie de o combinație a variațiilor.</p>
<h3>O ieșire înseamnă un gradient</h3>
<p>Fie \(f(x,y)=x^2+xy+2y^2\). Derivând după x cu y fix, \(f_x=2x+y\). Derivând după y cu x fix, \(f_y=x+4y\). Vectorul acestor două derivate este gradientul. În (1,2), \(\nabla f=(4,9)\). Pentru un pas mic \(\delta=(a,b)\) scrie \(f(1+a,2+b)\) și dezvoltă. Termenii liniari sunt \(4a+9b\), iar restul este \(a^2+ab+2b^2\). Pentru o direcție unitară v, derivata direcțională este \(\nabla f\cdot v\). La v = (0,1) obții 9. Produsul scalar atinge maximul când v arată în direcția gradientului, dacă gradientul este nenul.</p>
<h3>Mai multe ieșiri înseamnă un Jacobian</h3>
<p>Fie \(F(x,y)=(x+y^2,xy)\). Prima ieșire își schimbă valoarea cu aproximativ \(dx+2y\,dy\). A doua se schimbă cu \(y\,dx+x\,dy\). Pune coeficienții pe linii, câte una pentru fiecare ieșire. La (1,2) obții \(J_F=\begin{smallmatrix}1&4\\2&1\end{smallmatrix}\) cu liniile în ordinea ieșirilor. Un pas (0,01,0) schimbă ieșirile cu 0,01 și 0,02 în acest exemplu. Într-un EKF, aceeași construcție furnizează o aproximație locală a dinamicii sau a senzorului.</p>
<h3>Cum se schimbă panta însăși?</h3>
<p>Pentru f scalară, derivă fiecare componentă a gradientului. Obții Hessianul, o matrice a derivatelor parțiale de ordinul doi. Pentru f de mai sus, el este constant, \(H=\begin{smallmatrix}2&1\\1&4\end{smallmatrix}\). Verifică \(\delta^TH\delta/2=a^2+ab+2b^2\). Aici Taylor de ordin doi este exact deoarece f este de gradul doi. Pentru funcții mai generale, termenul pătratic caracterizează forma doar local. La un punct critic, Hessianul pozitiv definit indică minim local strict, iar Hessianul indefinit indică o șa. Un Hessian cu valori proprii nule poate cere analiză suplimentară. La origine, \(x^4\) și \(-x^4\) au același Hessian zero, dar extreme opuse.</p>
<p><strong>Verificare.</strong> Calculează panta lui f în (1,2) în direcția (1,0). Ce dimensiune are Jacobianul unei funcții cu trei intrări și două ieșiri?</p>
<p><a href="{{linear}}">Transformări liniare și determinant</a> · <a href="{{999555}}">Jacobianul în EKF</a> · <a href="{{study:labs:linear-transform}}">Laboratorul transformărilor</a></p>'),
  ('linear', 'Transformări liniare — coloane, determinant și direcții proprii', 2200, 3630, 'multivar', 'https://ocw.mit.edu/courses/18-06-linear-algebra-spring-2010/', '<h2>Urmărește ce se întâmplă cu două săgeți</h2>
<p>Un vector din plan poate fi scris ca x pași în direcția primei săgeți de bază plus y pași în direcția celei de-a doua. Dacă o transformare păstrează adunarea și multiplicarea cu un număr, imaginile celor două săgeți stabilesc imaginea oricărui vector. Coloanele matricei sunt tocmai aceste imagini.</p>
<h3>Determinantul măsoară aria cu semn</h3>
<p>Scrie coloanele drept \(v_1=(a,c)\) și \(v_2=(b,d)\). Pătratul unitate devine un paralelogram. Aria lui este produsul lungimii bazei cu proiecția perpendiculară a celei de-a doua coloane. Un vector perpendicular pe prima coloană este \((-c,a)\). Aplicând formula proiecției, factorii de normalizare se simplifică și obții aria orientată \(ad-bc\). Semnul arată orientarea, modulul arată aria. Dacă prima coloană e zero, aria e deja zero. Determinantul zero înseamnă că planul se turtește într-un subspațiu de dimensiune mai mică.</p>
<h3>Direcții proprii</h3>
<p>Un vector propriu nenul \(v\) își păstrează dreapta după aplicarea lui A. Numărul \(\lambda\) din \(Av=\lambda v\) este factorul de scalare în acea direcție. Relația se rescrie \((A-\lambda I)v=0\). Un nucleu nenul cere ca \(A-\lambda I\) să nu fie inversabilă, deci determinantul ei este zero. De aici provine polinomul caracteristic.</p>
<p>Pentru \(A=\begin{smallmatrix}2&1\\0&3\end{smallmatrix}\), determinantul este 6 și polinomul caracteristic poate fi scris \((2-\lambda)(3-\lambda)\). Direcțiile (1,0) și (1,1) au factorii 2 și 3. Construiește P cu acești vectori drept coloane. Atunci \(AP=PD\) cu D diagonală, deci \(A=PDP^{-1}\). O matrice poate avea prea puțini vectori proprii pentru această descompunere. De exemplu, forfecarea dată de liniile (1,1) și (0,1) are doar dreapta proprie orizontală.</p>
<p>Într-un model discret \(x_{k+1}=Ax_k\), o stare inițială pe o direcție proprie este multiplicată la pasul k cu \(\lambda^k\). Modulul lui λ mai mic de 1 înseamnă că acea componentă scade. La un model continuu \(\dot x=Ax\), factorul devine \(e^{\lambda t}\), deci contează semnul părții reale.</p>
<p><strong>Verificare.</strong> Ce se întâmplă cu aria dacă înmulțești numai o coloană cu −2? De ce testul unei singure direcții proprii nu stabilește stabilitatea tuturor modurilor?</p>
<p><a href="{{ode}}">Ecuații diferențiale</a> · <a href="{{study:labs:linear-transform}}">Laboratorul determinantului geometric</a> · <a href="{{999557}}">Legătura cu starea unui robot</a></p>'),
  ('ode', 'Ecuații diferențiale — exponentul, amortizarea și rădăcina dublă', 2680, 3400, 'multivar', 'https://ocw.mit.edu/courses/18-03-differential-equations-spring-2010/', '<h2>Când necunoscuta este o evoluție întreagă</h2>
<p>Dacă un motor deconectat încetinește din cauza unei frecări vâscoase, viteza se pierde mai repede la început. O instrucțiune precum \(\dot y=-ky\) spune cum se schimbă viteza în fiecare clipă. \(y\) este o funcție necunoscută, \(\dot y\) este derivata ei în timp, iar \(k>0\) are unitatea s⁻¹.</p>
<h3>Separă variația de timp</h3>
<p>Pentru y nenulă, \(dy/y=-k\,dt\). Integrarea dă \(\log|y|=-kt+C\). Exponențiind și folosind \(y(0)=y_0\) obții \(y=y_0e^{-kt}\). Verificarea prin derivare include și soluția zero, pierdută temporar când am împărțit la y. Pentru \(k=2\,\mathrm{s}^{-1}\) și \(y_0=100\) TPS, după 0,5 s rămân aproximativ 36,8 TPS. Pentru o ecuație cu intrare constantă \(\dot y=-ky+c\), scade echilibrul \(c/k\), apoi aplică aceeași deducere abaterii.</p>
<h3>De ce încercăm o soluție exponențială?</h3>
<p>În \(a\ddot y+b\dot y+cy=0\), derivând \(y=e^{\lambda t}\) obținem aceeași funcție înmulțită succesiv cu λ și λ². Factorul exponențial este nenul. Ecuația diferențială rămâne astfel \(a\lambda^2+b\lambda+c=0\), cu a nenul.</p>
<ul>
<li>Cu rădăcini reale diferite, cele două exponențiale au ritmuri diferite. O combinație a lor poate satisface două condiții inițiale independente.</li>
<li>Cu rădăcină dublă λ, încearcă \(y=e^{\lambda t}z(t)\). După substituție, coeficienții lui z și z′ sunt polinomul caracteristic și derivata lui evaluate la λ. Ambii se anulează. Rămâne \(az''''=0\), deci \(z=C_1+C_2t\).</li>
<li>Cu rădăcini conjugate \(\alpha\pm i\beta\), identitatea Euler transformă cele două exponențiale în funcțiile reale \(e^{\alpha t}\cos(\beta t)\) și \(e^{\alpha t}\sin(\beta t)\). α controlează anvelopa, β viteza oscilației.</li>
</ul>
<p>Pentru \(\ddot y+4\dot y+4y=0\), rădăcina dublă este −2. Dacă \(y(0)=1\) și \(\dot y(0)=0\), atunci \(C_1=1\) și \(C_2-2C_1=0\), deci \(y=(1+2t)e^{-2t}\). În pole placement, alegerea polinomului țintește aceste ritmuri pentru un model declarat. Un actuator saturat și un model inexact pot schimba răspunsul real.</p>
<p><strong>Verificare.</strong> Ce rădăcini are \(\ddot y+2\dot y+5y=0\)? De ce nu poate o singură exponențială să îndeplinească orice două condiții inițiale?</p>
<p><a href="{{999627}}">Pole placement pentru PI</a> · <a href="{{model}}">Modelul motorului</a> · <a href="{{study:labs:poles}}">Simulatorul polilor</a></p>'),
  ('lowpass', 'Filtru trece-jos de ordinul întâi — EMA, timp fizic și frecvență', 5280, 2347, '999522', 'https://www.dspguide.com/ch15.htm', '<h2>Șapte probe înseamnă mereu aceeași durată?</h2>
<p>O medie pe șapte eșantioane acoperă 60 ms când pasul este 10 ms și 300 ms când pasul este 50 ms, măsurând distanța dintre prima și ultima probă. Dacă bucla are jitter, o fereastră exprimată în probe se dilată sau se contractă. Pentru ca filtrul să aibă o viteză de reacție măsurată în secunde, alegem o constantă de timp.</p>
<h3>Deducerea coeficientului</h3>
<p>Consideră \(T\dot y_f+y_f=y\), unde T este în secunde și semnalele y și \(y_f\) au aceeași unitate. Pe intervalul unui pas, tratează y drept constant. Atunci \(e_f=y_f-y\) satisface \(\dot e_f=-e_f/T\), deci se multiplică cu \(e^{-\Delta t/T}\). Revenind la \(y_f\), formula devine \(y_f\leftarrow y_f+\alpha(y-y_f)\), cu \(\alpha=1-e^{-\Delta t/T}\). Dacă ai în schimb un α de referință, factorul de memorie la pasul nou este \((1-\alpha_{ref})^{\Delta t/\Delta t_{ref}}\).</p>
<p>Cu T = 0,1 s și pași de 10 și 30 ms, rezultă α de aproximativ 0,095 și 0,259. Dacă y este 100 pe toată durata de 40 ms, iar filtrul începe la 0, ambele actualizări dau aproximativ 32,97. Un singur pas de 40 ms dă aceeași valoare în aceeași ipoteză. Pe robot, alege reprezentarea intrării pe interval conform timestamp-urilor. Tratează separat eșantioanele lipsă și pauzele în runtime.</p>
<h3>Care frecvențe trec?</h3>
<p>Transformata Laplace aplicată cu stare inițială zero dă \(H(s)=1/(Ts+1)\). Pentru o sinusoidă cu frecvență unghiulară \(\omega\), modulul răspunsului este \(1/\sqrt{1+(T\omega)^2}\). La \(\omega=1/T\), amplitudinea este \(1/\sqrt2\) din cea de intrare și frecvența este \(f_c=1/(2\pi T)\). Câștigul scade pe măsură ce frecvența crește, iar faza întârzie. Acest model continuu justifică selecția unui T. Discretizarea și frecvența de eșantionare limitează ce apare în date, mai ales aproape de Nyquist.</p>
<p>Într-un log de flywheel, identifică mai întâi evenimentul de sarcină cu o referință independentă. Măsoară amplitudinea dipului și întârzierea filtrului în raport cu proba brută și verifică dacă atât zgomotul, cât și evenimentul rămân vizibile. Pentru valori aberante izolate un filtru median poate fi mai potrivit. Când semnalul este curat, măsurătoarea brută păstrează reacția cea mai rapidă.</p>
<p><strong>Verificare.</strong> Ce se întâmplă cu α când dublezi pasul? De ce un filtru trece-jos montat după eșantionare nu poate recupera un semnal aliasat?</p>
<p><a href="{{study:formulas:ema}}">Fișa EMA</a> · <a href="{{study:labs:filters}}">Compară SMA, EMA și mediană</a></p>'),
  ('kalman', 'Kalman matricial — de la un unghi la unghi și viteză', 5860, 5800, '999554', 'https://docs.wpilib.org/en/stable/docs/software/advanced-controls/state-space/state-space-observers.html', '<h2>Cum estimezi ceva ce senzorul nu măsoară direct?</h2>
<p>O cameră poate măsura un unghi din când în când. Când lipsește o imagine, poți propaga ultimul unghi dacă ai și o estimare a vitezei unghiulare. În plus, două observații de unghi la timpi diferiți pot corecta indirect viteza. Aici intră covarianța în poveste.</p>
<h3>Starea și cele două tipuri de zgomot</h3>
<p>Starea \(x=(\theta,\omega)^T\) conține unghiul în radiani și viteza în rad/s. Pentru pasul \(\Delta t\) și viteză aproximativ constantă, \(A=\begin{smallmatrix}1&\Delta t\\0&1\end{smallmatrix}\). Dacă intrarea u este accelerație unghiulară ținută constant pe pas, \(B=(\Delta t^2/2,\Delta t)^T\). Camera măsoară numai unghiul, deci \(C=[1\ \ 0]\). Matricea 2×2 P are varianțele erorilor pe diagonală și covarianța unghi–viteză în afara diagonalei. Q descrie incertitudinea adăugată de model pe pas, iar R este matricea măsurării, aici 1×1 în rad².</p>
<h3>De unde vin cele cinci relații?</h3>
<p>Aplică A și B estimării de stare. Pentru eroare, B dispare dacă u este cunoscută. Înmulțind eroarea propagată cu transpusa ei și luând media rezultă \(P^-=APA^T+Q\) când zgomotul de proces este necorelat cu eroarea inițială.</p>
<p>\[\begin{aligned}\hat x^-&=A\hat x+Bu\\ P^-&=APA^T+Q\\ \nu&=z-C\hat x^-\\ S&=CP^-C^T+R\end{aligned}\]</p>
<p>Reziduul ν este diferența pe care o poate vedea senzorul. Dacă eroarea nouă are forma \((I-KC)e^- - Kv\), unde v este zgomotul măsurării, varianța rezultată este suma covarianțelor celor doi termeni pentru erori independente sau necorelate. Minimizarea urmei după K duce la \(KS=P^-C^T\). Practic, rezolvă sistemul liniar în S ori folosește un factor Cholesky dacă S este pozitiv definită. În exemplul cu o singură măsurătoare se reduce la împărțire.</p>
<p>\[\begin{aligned}K&=P^-C^TS^{-1}\\ \hat x^+&=\hat x^-+K\nu\end{aligned}\]</p>
<p>Forma simplificată \(P^+=(I-KC)P^-\) este echivalentă în aritmetică exactă cu forma Joseph la câștigul optim. Forma Joseph păstrează explicit suma a două covarianțe.</p>
<p>\[P^+=(I-KC)P^-(I-KC)^T+KRK^T\]</p>
<h3>Numere mici pe care le poți calcula</h3>
<p>Ia \(P^-\) cu liniile numerice (0,04; 0,02) și (0,02; 0,09), fiecare în unitățile poziției sale. Pentru R = 0,01 rad², S = 0,05 rad² și K are componentele 0,8 și 0,4 s⁻¹. Un reziduu de 0,10 rad schimbă unghiul estimat cu 0,08 rad și viteza cu 0,04 rad/s. Camera a influențat viteza prin covarianța nenulă. Dacă nu primești o observație nouă, păstrează predicția și P⁻. La reproiectarea retrospectivă a unui cadru întârziat, corectează la timpul cadrului și propagă din nou seria de predicții. Un unghi periodic cere reziduu calculat pe arcul scurt și o convenție coerentă.</p>
<p><strong>Verificare.</strong> Cât este câștigul pentru viteză dacă acea covarianță este zero? De ce nu trebuie folosit de cinci ori același cadru când bucla rulează mai repede decât camera?</p>
<p><a href="{{999555}}">Extinderea la EKF</a> · <a href="{{prediction}}">Timestamp și extrapolare</a> · <a href="{{study:labs:kalman}}">Laboratorul Kalman scalar</a> · <a href="{{study:labs:kalman-camera}}">Laboratorul cu unghi și viteză</a></p>'),
  ('vision', 'Limelight 3A — urmărirea unui AprilTag cu un suport panoramic', 3760, 5107, '999502', 'https://docs.limelightvision.io/docs/docs-limelight/apis/ftc-programming', '<h2>Un tag în stânga imaginii este o măsurătoare de unghi</h2>
<p>Pe un stand FTC, un suport panoramic poate roti camera ca să păstreze un AprilTag fix în cadru. Întâi verifică detectarea pe camera nemișcată. Alege un pipeline AprilTag și stabilește din start ID-ul markerului urmărit. Schimbă orientarea suportului cu puțin, apoi observă în log dacă abaterea din imagine scade. Calibrarea semnului unește convenția camerei cu convenția motorului.</p>
<h3>Ce citești din API?</h3>
<p>Configurează dispozitivul \(\texttt{Limelight3A}\) în hardwareMap, selectează pipeline-ul cu <code>pipelineSwitch()</code> și începe polling-ul cu <code>start()</code>. <code>getLatestResult()</code> dă ultimul rezultat disponibil. Verifică lipsa rezultatului, <code>isValid()</code>, vârsta și identitatea observației. Pentru mai multe taguri, extrage rezultatul fiducial cu ID-ul dorit conform Javadoc-ului SDK instalat. <code>getTx()</code> de la rezultatul general raportează offsetul orizontal al țintei selectate de pipeline, în grade. Evită atribuirea acelui unghi unui ID diferit doar pentru că apare în aceeași imagine. După oprirea OpMode-ului, oprește polling-ul cu <code>stop()</code>.</p>
<h3>Întâi un P care micșorează eroarea</h3>
<p>Definește e în radiani cu semn ales astfel încât o comandă pozitivă să reducă o eroare pozitivă. Un P exterior poate produce o referință \(\omega_{ref}=K_P e\), în rad/s pentru axa suportului. Dacă e = 10° ≈ 0,1745 rad și \(K_P=2\,\mathrm{s^{-1}}\), viteza dorită este 0,349 rad/s. Cu 560 ticks pe tură a axei (după transmisie), asta înseamnă \(0{,}349\cdot560/(2\pi)\approx31{,}1\) TPS. Viteza internă cere o referință convertită la encoderul efectiv folosit. Dacă folosești un P care produce direct duty cycle, K are alte unități și semnalul merge la comanda normalizată.</p>
<p>Un PD poate adăuga amortizare dacă ansamblul trece repetat peste centrul imaginii. Folosește o viteză măsurată coerentă cu bucla. O derivată a offsetului din cameră poate amplifica zgomotul și poate reprezenta atât rotația camerei, cât și mișcarea bazei. Încearcă întâi P și verifică frecarea, jocul și latența. Dacă mecanismul se oprește mereu ușor în afara centrului, documentează separat rezoluția, frecarea și limitele.</p>
<h3>Ce face bucla când cadrul nu mai este valid?</h3>
<p>Înregistrează stările urmărește, observație lipsă și limită mecanică. Când ID-ul dispare sau cadrul este prea vechi, comandă viteza zero și reia urmărirea după o observație nouă validă. Starea de limită are prioritate asupra urmăririi. Pe stand, compară eroarea și procentul de timp fără detecție când tagul rămâne la locul lui și când îl deplasezi lent.</p>
<p><strong>Verificare.</strong> Ce observi dacă inversarea greșită a semnului face ca e să crească? De ce două cadre cu același timestamp nu sunt două observații?</p>
<p><a href="{{prediction}}">Ce schimbă latența cadrului</a> · <a href="{{999488}}">Regulatorul intern de viteză</a> · <a href="{{999503}}">Geometria AprilTag</a></p>'),
  ('prediction', 'Limelight și predicție — timestamp, întârziere și cadre pierdute', 4280, 5107, 'vision', 'https://docs.limelightvision.io/docs/docs-limelight/apis/ftc-programming', '<h2>Camera îți arată unde era markerul acum câteva zeci de milisecunde</h2>
<p>Dacă suportul se rotește cu 90°/s, în 60 ms își schimbă direcția cu 5,4°. Un tag centrat în cadrul vechi poate fi departe de centru acum. Citirea repetată a ultimului rezultat la 100 Hz nu determină camera să producă 100 de cadre pe secundă.</p>
<h3>Notează momentul și reperul fiecărei valori</h3>
<p>În log, ține coloane distincte pentru timpul din bucla Java, identificatorul sau timestamp-ul cadrului și valorile de latență raportate de cameră. Verifică Javadoc-ul versiunii instalate pentru semnificație și ceas. Un timestamp local camerei și \(\texttt{System.nanoTime()}\) din Control Hub au origini diferite. O scădere directă între ele nu dă vârsta. Folosește fie un offset măsurat între ceasuri, fie reconstruiește aproximativ momentul evenimentului pe ceasul local pornind de la recepție și latențele cunoscute. Evită scăderea de două ori a aceleiași etape de latență.</p>
<p>Dacă unghiul relativ al tagului la captură era +8° și suportul s-a rotit cu +5,4° în direcția tagului fără mișcare de translație sau a markerului, eroarea curentă este aproximativ +2,6°. Cu o bază mobilă, rotește mai întâi observația din cadrul camerei în cel al bazei, folosind unghiul axei la captură și extrinsecele camerei. Dacă vrei o poziție în teren, adaugă transformarea din reperul bazei în teren la acel timp. O cameră montată pe suport mobil are extrinsece dependente de unghi.</p>
<h3>Treapta simplă, apoi filtrul cu model</h3>
<p>Începe cu extrapolarea pe viteza encoderului. Calculează eroarea brută și cea extrapolată pe același log. Dacă ai nevoie și de o estimare a vitezei relative a tagului, încearcă un model cu stare unghi și viteză. Kalman prezice între cadre și corectează numai la observații distincte, cu varianță bazată pe calitatea detectării. O măsurătoare derivată din aceleași date poate avea erori corelate cu senzorul deja folosit. De exemplu, două estimări care citesc aceeași IMU nu sunt observații independente.</p>
<p>După o pierdere scurtă a tagului, o predicție poate rămâne informativă pentru telemetrie, cu incertitudine în creștere. Separă decizia fizică a suportului de afișarea estimării. Compară pe replay condiții cu cadre lipsă și rotații la viteze cunoscute, folosind eroare RMS și eroare maximă. O predicție pe viteză constantă poate eșua la o schimbare bruscă de direcție, mai ales dacă intervalul fără detecție este mare.</p>
<p><strong>Verificare.</strong> La 180°/s și 30 ms, care este deplasarea unghiulară? Cum recunoști într-un log refolosirea aceluiași cadru?</p>
<p><a href="{{kalman}}">Matematica estimatorului cu două stări</a> · <a href="{{999556}}">Latență și gating în fuziune</a> · <a href="{{study:labs:kalman-camera}}">Simulează latența și observațiile lipsă</a></p>'),
  ('integral-limit', 'Anti-windup — limitarea contribuției integrale', 3760, 2780, '999487', 'https://www.mathworks.com/help/simulink/slref/anti-windup-control-using-a-pid-controller.html', '<h2>Pune limita în unitatea pe care o poți interpreta</h2>
<p>Într-un PID discret, de fiecare dată când măsurătoarea rămâne sub țintă acumulezi aproximativ o arie \(e\Delta t\). Dacă ținta nu poate fi atinsă și actuatorul a ajuns deja la capăt, aria continuă să crească. După schimbarea țintei, ea poate solicita încă o comandă mare.</p>
<h3>Limitează starea înainte sau după înmulțire?</h3>
<p>Poți stoca \(S=\int e\,dt\), în unitatea erorii înmulțită cu secunde. Atunci \(I_u=K_I S\). Sau poți stoca direct \(I_u\), în unitatea comenzii, cu actualizare \(I_u\leftarrow I_u+K_I e\Delta t\). Presupune că e este în TPS și u în fracție de duty cycle. S este în ticks, iar \(K_I\) în fracție pe tick. Dacă vrei \(|I_u|\le 0{,}25\) și \(K_I=0{,}005\), limita lui S este 50 ticks. Dacă dublezi câștigul fără să reduci limita lui S, permiți contribuției să ajungă la 0,50. Stocarea în unitatea comenzii face obiectivul mai ușor de verificat în telemetrie.</p>
<h3>Ce parte rămâne nerezolvată?</h3>
<p>O limită de 0,25 este locală termenului I. Dacă P + F contribuie deja 0,95, actuatorul cu maxim 1 poate folosi doar încă 0,05. Limitarea fixă reduce acumularea, dar nu garantează descărcarea rapidă când limita totală se schimbă. O limită inferioară asimetrică este posibilă la mecanisme care folosesc numai comenzi pozitive.</p>
<p>În Java poți stoca I_u ca <code>double</code>. La începutul fiecărei iterații validează e, dt și câștigul. Actualizează \(I_u\leftarrow \operatorname{clip}(I_u+K_I e\Delta t,I_{min},I_{max})\). Înregistrează separat contribuția I, comanda brută și comanda executată. Decide explicit dacă un nou regim păstrează starea integrală sau o resetează. Activarea și dezactivarea unui termen în timpul reglajului pot produce un salt de comandă.</p>
<p><strong>Verificare.</strong> Dacă limita lui S rămâne 50 ticks și câștigul devine 0,002, cât poate contribui I? De ce limita integralului și limita actuatorului au roluri distincte?</p>
<p><a href="{{conditional}}">Integrarea condiționată</a> · <a href="{{study:labs:pid}}">Compară cele trei metode pe aceeași plantă</a></p>'),
  ('conditional', 'Anti-windup — integrarea condiționată în ambele sensuri', 3760, 3010, 'integral-limit', 'https://www.mathworks.com/help/simulink/slref/anti-windup-control-using-a-pid-controller.html', '<h2>Oprește integrarea doar când împinge mai adânc în saturație</h2>
<p>Dacă motorul a primit deja comanda maximă, o creștere suplimentară a termenului I nu poate schimba tensiunea livrată. Dacă eroarea s-a inversat și termenul I poate scădea, acel pas poate elibera comanda din saturație. O condiție care blochează integral orice actualizare la saturație o poate ține blocată exact când ai nevoie să se descarce.</p>
<h3>Regula de semne</h3>
<p>Fie \(u_b\) comanda brută și \(u_f\) comanda limitată, ambele în volți sau ambele în unități normalizate. Actualizarea propusă a termenului I este \(\Delta I=K_Ie\Delta t\). La saturație superioară \(u_b-u_f>0\), respinge \(\Delta I>0\) și permite \(\Delta I<0\). La saturație inferioară \(u_b-u_f<0\), respinge \(\Delta I<0\) și permite \(\Delta I>0\). Regula unificată respinge când \((u_b-u_f)\Delta I>0\). La egalitate, poți verifica și comanda candidatului după actualizare dacă vrei să eviți traversarea limitei în pasul curent.</p>
<p>Exemplu cu limite [0,1]. Dacă \(u_b=1{,}18\), atunci \(u_f=1\). Un pas de +0,03 este blocat. Un pas de −0,03 rămâne permis, chiar dacă următoarea comandă poate fi încă peste 1. Dacă \(u_b=-0{,}2\), \(u_f=0\), un pas pozitiv de +0,03 ajută actuatorul să iasă de sub limită.</p>
<h3>Citește diferența în etapa corectă</h3>
<p>Dacă voltage compensation, boost și soft start își modifică efectele după limitatorul văzut de PID, o comparație cu valoarea intermediară poate minți regulatorul. Calculează diferența în aceleași unități de comandă după toate limitările relevante. Dacă semnalul P + I este în volți și comanda finală este un duty cycle, multiplică duty-ul final cu tensiunea validă înainte de comparație. O limită internă inaccesibilă driverului software poate necesita o aproximare documentată.</p>
<p>La un test pe simulator, notează momentul în care ținta redevine realizabilă și compară timpul până la ieșirea din saturație. Dacă la schimbarea țintei se schimbă și ceilalți parametri, comparația nu mai izolează metoda.</p>
<p><strong>Verificare.</strong> Încearcă \(u_b=-0{,}3\) și \(\Delta I=-0{,}05\) cu minim zero. Ce decizie ia regula? De ce este important semnul lui \(\Delta I\), nu numai semnul erorii?</p>
<p><a href="{{back-calculation}}">Back-calculation</a> · <a href="{{study:labs:pid}}">Simulatorul anti-windup</a></p>'),
  ('back-calculation', 'Anti-windup — back-calculation din comanda executată', 3280, 3020, 'conditional', 'https://www.mathworks.com/help/simulink/slref/anti-windup-control-using-a-pid-controller.html', '<h2>Regulatorul poate primi feedback chiar despre propria comandă</h2>
<p>Dacă algoritmul cere 1,3 și motorul primește cel mult 1, diferența −0,3 spune cât din cerere a fost tăiat. Poți folosi diferența pentru a coborî starea integrală în timp ce actuatorul este saturat. Aceasta este ideea de back-calculation.</p>
<h3>Un ecou controlat al diferenței</h3>
<p>Stochează \(I_u\) în unitatea de comandă. Fără saturație \(\dot I_u=K_Ie\). Adaugă un termen care se anulează când actuatorul poate executa cererea.</p>
<p>\[\dot I_u=K_Ie+K_{aw}(u_f-u_b)\]</p>
<p>\(K_{aw}\) este în s⁻¹, pentru ca ambii termeni din dreapta să fie comandă pe secundă. Ține temporar P, F, D și limita fixate și ignoră termenul \(K_I e\) pentru a izola feedbackul. Cum \(u_b=c+I_u\), rezultă \(\dot I_u=-K_{aw}(I_u-(u_f-c))\). Diferența se descarcă exponențial cu timpul caracteristic \(1/K_{aw}\), cât timp acele ipoteze țin.</p>
<p>Cu \(K_{aw}=5\,\mathrm{s^{-1}}\), \(u_f-u_b=-0{,}3\), \(K_Ie=0{,}4\,\mathrm{s^{-1}}\) și pas de 20 ms, incrementul Euler al lui I este \(0{,}02(0{,}4-1{,}5)=-0{,}022\). Chiar dacă eroarea cere puțin mai multă comandă, saturația descarcă mai repede integrala. Pentru compensare de tensiune, convertește comanda executată înapoi în unitatea lui \(I_u\) înainte de scădere.</p>
<h3>Când creșterea câștigului devine o problemă?</h3>
<p>Pentru modelul local de descărcare, discretizarea Euler are factorul \(1-K_{aw}\Delta t\). Când este negativ, răspunsul discret alternează. Pentru magnitudine cel puțin 1, modelul de descărcare nu converge în general. Această analiză locală nu este o garanție de stabilitate a întregii bucle. Tratamentul pauzelor, frecvenței variabile și limitărilor ulterioare rămâne esențial.</p>
<p><strong>Verificare.</strong> Ce corecție apare când \(u_f=u_b\)? Pentru pas de 0,02 s și \(K_{aw}=60\,\mathrm{s^{-1}}\), factorul modelului local este pozitiv sau negativ?</p>
<p><a href="{{999487}}">Privire comparativă la PID robust</a> · <a href="{{study:formulas:anti-windup}}">Fișa formulei</a> · <a href="{{study:labs:pid}}">Probează efectul lui Kaw</a></p>'),
  ('contour', 'Integrale de contur — cum apare 2πi pe cercul unitate', 2200, 3860, 'linear', 'https://ocw.mit.edu/courses/18-04-complex-variables-with-applications-spring-2018/', '<h2>Ce adunăm când ne deplasăm pe o curbă în planul complex?</h2>
<p>O integrală de linie pentru lungime adună mărimile segmentelor mici. La o integrală complexă, deplasarea mică păstrează direcția. Scrie \(z=x+iy\), deci \(dz=dx+i\,dy\). Înmulțirea cu \(f(z)=u+iv\) poate roti și scala deplasarea înainte s-o aduni.</p>
<h3>Din două produse simple în două integrale reale</h3>
<p>Dezvoltarea dă \((u+iv)(dx+i\,dy)=(u\,dx-v\,dy)+i(v\,dx+u\,dy)\). Fiecare paranteză este o integrală curbilinie reală orientată. Când schimbi parametrizarea fără să schimbi sensul și cu regularitatea necesară, substituția păstrează valoarea. Când inversezi sensul, \(dz\) își inversează contribuția.</p>
<h3>Parametrizează înainte să calculezi</h3>
<p>Pe cercul unitate orientat antiorar, \(z(t)=\cos t+i\sin t=e^{it}\), pentru t între 0 și \(2\pi\). Derivând, \(z''(t)=ie^{it}\). În integrală înlocuiești \(dz=z''(t)dt\) și \(z=e^{it}\). Factorii exponențiali se reduc.</p>
<p>\[\oint_{|z|=1}\frac{dz}{z}=\int_0^{2\pi}\frac{ie^{it}}{e^{it}}\,dt=2\pi i\]</p>
<p>Pe același cerc parcurs orar, \(z=e^{-it}\), iar integrandul devine −i, deci rezultatul este \(-2\pi i\). Pentru \(f(z)=1\), integrala este însă deplasarea totală, adică zero. Pentru \(f(z)=1/z\), singularitatea din 0 împiedică aplicarea directă a teoremei lui Cauchy pe întregul disc. Faptul că drumul este închis singur nu stabilește valoarea.</p>
<p>În control, principiul argumentului folosește variația orientată a argumentului pe un contur pentru a număra zerouri și poli în anumite ipoteze. Aceasta oferă legătura către Nyquist. Înainte de criteriul propriu-zis, separă pozițiile polilor funcției de buclă de pozițiile rădăcinilor ecuației buclei închise.</p>
<p><strong>Verificare.</strong> Folosește \(z=2e^{it}\) pentru cercul de rază 2 și repetă calculul. Ce integrală obții dacă \(f(z)=z\) pe cercul unitate?</p>
<p><a href="{{999619}}">Lungimea de arc și rolul lui ds</a> · <a href="{{ode}}">Exponentul complex în oscilații</a> · <a href="{{study:labs:contour}}">Simulatorul conturului</a></p>'),
  ('lyapunov', 'Stabilitate Lyapunov — cum demonstrezi scăderea fără să rezolvi ecuația', 2720, 3640, 'ode', 'https://underactuated.mit.edu/lyapunov.html', '<h2>Poți urmări o măsură a depărtării de echilibru</h2>
<p>La o bilă într-un vas amortizat, poziția se poate apropia și depărta periodic de centru, în timp ce energia totală scade. Ideea se generalizează. Construiești o funcție \(V(x)\) cu minim în echilibru și verifici cât de repede se schimbă de-a lungul dinamicii.</p>
<h3>Un exemplu pe o dreaptă</h3>
<p>Pentru \(\dot x=-kx\), cu \(k>0\), echilibrul este zero. Alege \(V=x^2/2\). Ea este zero la origine și strict pozitivă oriunde altundeva. Derivând de-a lungul soluției prin regula lanțului, \(\dot V=x\dot x=-kx^2=-2kV\). O stare care pornește aproape de zero rămâne în intervalul unde \(V\) este sub valoarea inițială și se apropie de zero. În acest exemplu poți obține direct \(V(t)=V(0)e^{-2kt}\), fără să calculezi mai întâi x(t).</p>
<h3>Stabilitate și atracție</h3>
<p>Stabilitate în sens Lyapunov înseamnă că pornind suficient de aproape poți rămâne oricât de aproape. Stabilitate asimptotică mai cere convergență. Pentru \(\dot x=0\), \(V=x^2/2\) este constantă. Orice stare suficient de apropiată rămâne aproape, dar o stare nenulă nu tinde la zero. De aceea o derivată doar nepozitivă cere informație suplimentară pentru convergență.</p>
<h3>Subniveluri și domeniul verificat</h3>
<p>În mai multe dimensiuni, poți analiza mulțimea \(V(x)\le c\). Dacă se află într-o zonă unde \(\dot V\) are semnul necesar, frontiera ei oferă o limită pentru stările inițiale incluse în analiză. O demonstrație locală nu acoperă automat stări aflate în afara regiunii, de exemplu cele în care motorul este saturat. Dacă pornești de la un model de robot, introdu saturația în ecuația folosită sau restrânge demonstrația la o regiune unde ea nu intervine.</p>
<p><strong>Verificare.</strong> Ce semn are \(\dot V\) pentru \(\dot x=+kx\)? Cum diferă oscilația nedisipativă de o mișcare care converge?</p>
<p><a href="{{999558}}">LQR și costul pătratic</a> · <a href="{{ode}}">Soluții ale ecuațiilor diferențiale</a> · <a href="{{study:labs:lyapunov}}">Simulează variația lui V</a></p>'),
  ('ftclib', 'FTCLib PIDFController 2.1.1 — starea, perioada și schimbarea țintei', 3280, 2790, '999482', 'https://github.com/FTCLib/FTCLib/blob/98e921bf9eac506c2bbe80a0cddf51ae33f1cbb6/core/src/main/java/com/arcrobotics/ftclib/controller/PIDFController.java', '<h2>Același nume PIDF poate ascunde două bucle foarte diferite</h2>
<p>În FTCLib, un obiect Java calculează numeric un output. Apelantul decide ce reprezintă numărul și unde merge. În regulatorul motorului din Hub, ținta de viteză este o intrare în firmware. O valoare FTCLib de 0,25 poate reprezenta duty cycle într-o implementare, în timp ce <code>setVelocity(0.25)</code> cere 0,25 ticks/s. Compatibilitatea numerică a tipului <code>double</code> nu asigură compatibilitatea unităților.</p>
<h3>Ce se acumulează, ce se derivează</h3>
<p>Versiunea 2.1.1 calculează eroarea \(e=r-y\) și folosește secunde dintr-un ceas monoton între apelurile <code>calculate</code>. <code>getPeriod()</code> dă perioada calculată. Primul apel după inițializare sau resetare are pas zero. Derivata din <code>calculate</code> rămâne zero când modulul pasului nu depășește 1 μs. La fiecare pas, se acumulează \(S\leftarrow S+e\Delta t\), apoi se limitează S la intervalul configurat. Limitele implicite sunt −1 și +1 pentru S. <code>setIntegrationBounds()</code> schimbă limitele stării S înainte de înmulțirea cu \(K_I\). Pentru e în TPS, S se măsoară în ticks.</p>
<p>Formula de output este \(K_P e+K_I S+K_D\dot e+K_F r\). <code>setPIDF()</code> schimbă câștigurile și păstrează stările. <code>clearTotalError()</code> șterge numai aria acumulată. <code>reset()</code> șterge aria, eroarea precedentă stocată în câmpul dedicat și timestamp-ul folosit pentru pas. Erorile expuse pot păstra valori vechi până la următorul calcul.</p>
<h3>Cazul important cu două argumente</h3>
<p><code>calculate(y)</code> folosește ținta deja setată. <code>calculate(y,r)</code> apelează mai întâi setterul țintei. Acesta recalculează eroarea pe baza ultimei măsurători disponibile. Apelul intern <code>calculate(y)</code> salvează tocmai acea valoare ca eroare anterioară și compară cu eroarea pe măsurătoarea nouă. Dacă vechea și noua măsurătoare sunt ambele 1500 TPS, iar ținta crește la 2000 TPS, ambele erori din diferența internă sunt 500 TPS. D din acel apel este zero chiar dacă P și F se schimbă imediat. Citirea <code>getVelocityError()</code> între setter și calcul poate vedea însă o valoare intermediară, calculată cu perioada veche, inclusiv nevalidă dacă perioada e zero.</p>
<p><code>getPositionError()</code> este eroarea de proces, iar <code>getVelocityError()</code> derivata erorii. Pentru o buclă de viteză, a doua poate fi în TPS/s. <code>setTolerance(p,v)</code> configurează pragurile de modul pentru cele două erori. <code>atSetPoint()</code> le compară strict cu pragurile. Valorile implicite sunt 0,05 și infinit, în unitățile erorii respective. Într-un mecanism care trebuie să rămână stabil înainte de acțiune, adaugă o durată minimă de confirmare și validează timestamp-urile.</p>
<h3>Verifică regulatorul înainte să muți mecanismul</h3>
<p>Testează câștigurile pe o serie de măsurători numerice. Repetă cu țintă constantă, cu o treaptă de referință și cu o pauză de buclă. Alege și declară unitatea output-ului înainte de conectarea la SDK. Într-o cascadă, ieșirea buclei exterioare de poziție poate fi o referință în TPS, iar regulatorul interior urmărește viteza. Două bucle suprapuse pentru aceeași mărime cer analiză separată.</p>
<p><strong>Verificare.</strong> Dacă aria erorii este limitată la ±10 ticks și \(K_I=0{,}02\) duty/tick, cât poate contribui termenul I? Ce efect are multiplicarea lui \(K_F\) cu ținta atunci când eroarea este zero?</p>
<p><a href="{{999488}}">Semantica setPower și setVelocity</a> · <a href="{{999523}}">Derivative kick în formula ideală</a> · <a href="{{study:labs:derivative}}">Laborator D</a></p>');
create temporary table expansion_edges (src text, dst text, label text, points jsonb, primary key(src,dst)) on commit drop;
insert into expansion_edges values
  ('999473', 'electric', 'fizica alimentării', '[{"x":2116.0,"y":2964.6}]'),
  ('electric', 'motor', 'curent → cuplu', '[{"x":1895.0,"y":2848.0}]'),
  ('motor', 'rl', 'dinamica bobinei', '[{"x":2135.0,"y":2733.0}]'),
  ('rl', 'model', 'model electric și mecanic', '[{"x":2375.0,"y":2613.0}]'),
  ('999592', 'multivar', 'pantă în mai multe direcții', '[{"x":2377.5,"y":3348.0}]'),
  ('multivar', 'linear', 'algebră liniară', '[{"x":2375.0,"y":3588.0}]'),
  ('multivar', 'ode', 'modele care evoluează', '[{"x":2615.0,"y":3473.0}]'),
  ('999522', 'lowpass', 'filtru în timp fizic', '[{"x":5220.5,"y":2420.0}]'),
  ('999554', 'kalman', 'predicție cu două stări', '[{"x":6027.0,"y":5756.5}]'),
  ('999502', 'vision', 'aplicație de urmărire', '[{"x":3680.5,"y":5180.0}]'),
  ('vision', 'prediction', 'observație întârziată', '[{"x":4195.0,"y":5180.0}]'),
  ('999487', 'integral-limit', 'limitarea integralei', '[{"x":3940.5,"y":2737.1}]'),
  ('integral-limit', 'conditional', 'condiția de integrare', '[{"x":3935.0,"y":2968.0}]'),
  ('conditional', 'back-calculation', 'feedback al saturației', '[{"x":3695.0,"y":3088.0}]'),
  ('linear', 'contour', 'parcurs de matematică', '[{"x":2375.0,"y":3818.0}]'),
  ('ode', 'lyapunov', 'stabilitate din dinamică', '[{"x":2875.0,"y":3593.0}]'),
  ('999482', 'ftclib', 'PIDF software', '[{"x":3158.75,"y":2979.3}]');
create temporary table expansion_patches (key text primary key, body text) on commit drop;
insert into expansion_patches values
  ('999473', '<h3>Mai departe, de la baterie la rotație</h3><ul><li><a href="{{electric}}">Electricitate pentru FTC</a></li><li><a href="{{motor}}">Motor DC cu perii</a></li><li><a href="{{study:labs:pwm}}">Laboratorul PWM</a></li></ul>'),
  ('999482', '<h3>Exersează PID pe aceeași plantă</h3><ul><li><a href="{{study:formulas:pid}}">Formula PID</a></li><li><a href="{{study:labs:pid}}">Simulator PID și anti-windup</a></li></ul>'),
  ('999486', '<h3>De la formulă la test</h3><ul><li><a href="{{model}}">Modelul electric și mecanic al motorului</a></li><li><a href="{{study:formulas:feedforward}}">Formulă și deducere feedforward</a></li><li><a href="{{study:labs:voltage-comp}}">Laboratorul de compensare</a></li></ul>'),
  ('999487', '<h3>Compară cele trei metode anti-windup</h3><ul><li><a href="{{integral-limit}}">Limitarea contribuției integrale</a></li><li><a href="{{conditional}}">Integrarea condiționată</a></li><li><a href="{{back-calculation}}">Back-calculation</a></li><li><a href="{{study:labs:pid}}">Simulatorul comun</a></li></ul>'),
  ('999488', '<h3>Legătura cu regulatorul software</h3><ul><li><a href="{{ftclib}}">FTCLib PIDFController 2.1.1</a></li></ul><p>În implementarea de referință OpenRC-Turbo, <code>LynxDcMotorController</code> limitează cererea <code>setPower()</code> la intervalul normalizat înainte să aleagă comanda Lynx. În <code>RUN_WITHOUT_ENCODER</code> expediază comanda de putere normalizată. În <code>RUN_USING_ENCODER</code> o scalează în funcție de viteza maximă configurată a tipului motorului și expediază o țintă de viteză. În <code>RUN_TO_POSITION</code> acea cale setează o țintă pentru viteza buclei interne, iar în <code>STOP_AND_RESET_ENCODER</code> calea nu trimite o comandă de motor. Pentru <code>setVelocity()</code>, implementarea comută din modurile fără control de viteză sau de poziție în <code>RUN_USING_ENCODER</code> și trimite ținta în ticks/s. Setează modul explicit în inițializare pentru a clarifica intenția.</p>
<p>În aceeași referință, <code>setVelocity()</code> nu scrie coeficienți. Se folosesc cei aflați în Hub, care pot fi configurați după tipul motorului sau modificați explicit. Citește <code>getPIDFCoefficients(DcMotor.RunMode.RUN_USING_ENCODER)</code> după configurarea motorului și notează algoritmul, tipul motorului, SDK-ul și firmware-ul. Într-un PID software cu ieșire în volți, convertește la comandă normalizată înainte de <code>setPower()</code>. O limitare explicită înainte de apel îți permite să înregistrezi saturația și să actualizezi anti-windup cu valoarea pe care ai ales să o trimiți.</p>
<p><a href="https://github.com/OpenFTC/OpenRC-Turbo/blob/63035e7b37b2b27e9516538a7f35649fb6105f34/Hardware/src/main/java/com/qualcomm/hardware/lynx/LynxDcMotorController.java">Referință OpenRC-Turbo, instantaneul 63035e7</a> · <a href="https://ftc-docs.firstinspires.org/en/latest/programming_resources/shared/pidf_coefficients/pidf-coefficients.html">Exemplul FIRST pentru coeficienți PIDF</a></p>
<p>OpenRC-Turbo este o referință publică pentru traseul Java. Confirmă comportamentul concret pe combinația de SDK, Hub și firmware folosită.</p>'),
  ('999490', '<h3>Bateria în experiment</h3><ul><li><a href="{{electric}}">Electricitate pentru FTC</a></li><li><a href="{{study:labs:sag}}">Simulatorul căderii de tensiune</a></li></ul>'),
  ('999501', '<h3>Aplică citirea camerei</h3><ul><li><a href="{{vision}}">Urmărirea unui AprilTag cu un suport panoramic</a></li></ul>'),
  ('999502', '<h3>De la validitate la urmărire</h3><ul><li><a href="{{vision}}">Controlul suportului panoramic</a></li><li><a href="{{prediction}}">Predicție și cadre pierdute</a></li></ul>'),
  ('999521', '<h3>Calculează efectul inerției</h3><ul><li><a href="{{study:formulas:flywheel}}">Fișa energiei de rotație</a></li><li><a href="{{study:labs:flywheel}}">Laboratorul energiei flywheel-ului</a></li></ul>'),
  ('999522', '<h3>De la probe la timp fizic</h3><ul><li><a href="{{lowpass}}">Deducerea filtrului trece-jos</a></li><li><a href="{{study:labs:filters}}">Compară SMA, EMA și mediană</a></li></ul>'),
  ('999523', '<h3>Compară cele trei semnale D</h3><ul><li><a href="{{study:labs:derivative}}">Simulatorul derivative kick</a></li></ul>'),
  ('999526', '<h3>Urmărește conversia unei tensiuni</h3><ul><li><a href="{{study:labs:adc}}">Laboratorul ADC</a></li></ul><p><code>hardwareMap.voltageSensor</code> este o mapare Java de dispozitive de tip <code>VoltageSensor</code>. <code>iterator()</code> creează un iterator peste intrări, iar <code>next()</code> obține primul senzor disponibil, nu tensiunea. O mapare goală cere verificarea <code>hasNext()</code>. Cu două Hub-uri, identifică dispozitivul pe care vrei să îl măsori înainte de a interpreta seria. Apelezi <code>getVoltage()</code> pe senzorul ales.</p>
<p>În referința OpenRC-Turbo 63035e7, <code>LynxVoltageSensor.getVoltage()</code> construiește o comandă <code>LynxGetADCCommand</code> pentru <code>BATTERY_MONITOR</code> în modul <code>ENGINEERING</code>, primește răspunsul și transformă milivolții în volți prin factorul 0,001. De exemplu, răspunsul ingineresc 11850 înseamnă 11,85 V. Aceasta este o conversie de unități a răspunsului, după cuantizare și conversie hardware. Referința definește și canale pentru curenții motoarelor și temperatura controlerului. Lățimea ADC și ritmul de eșantionare al firmware-ului nu se pot deduce din numele acestor canale.</p>
<p><a href="https://github.com/OpenFTC/OpenRC-Turbo/blob/63035e7b37b2b27e9516538a7f35649fb6105f34/Hardware/src/main/java/com/qualcomm/hardware/lynx/LynxVoltageSensor.java">Implementarea publică de referință</a></p>'),
  ('999491', '<h3>Testează numărul de cereri</h3><ul><li><a href="{{study:labs:bulk-timing}}">Simulatorul Bulk Reading și latență</a></li></ul><p>În MANUAL, <code>clearBulkCache()</code> invalidează cache-ul Hub-ului. Citirea eligibilă următoare cere o captură nouă și apoi alte citiri eligibile o pot reutiliza până la invalidare. Ține un singur loc responsabil pentru golirea cache-ului fiecărui Hub. Două Hub-uri au capturi distincte, chiar dacă le citești în aceeași iterație. Dacă un localizer își gestionează propriul cache, verifică ce face înainte să adaugi o a doua invalidare.</p>
<p>Numără separat tranzacțiile care nu intră în acel pachet. În referința OpenRC-Turbo, tensiunea bateriei și curentul motorului folosesc ADC, iar tranzacțiile I²C au propriile comenzi. Distinge între eligibilitatea pentru cache și faptul că implementarea unei citiri poate folosi un răspuns de tip bulk chiar în modul OFF. Cronometrează bucla cu aceeași secvență hardware și loghează distribuția timpilor, inclusiv percentilele și vârful.</p>'),
  ('999516', '<h3>Testează unde aplici limita</h3><ul><li><a href="{{study:labs:slew}}">Simulatorul rampelor</a></li></ul>'),
  ('999495', '<h3>Testează poziția polilor</h3><ul><li><a href="{{study:labs:poles}}">Simulatorul de ordinul al doilea</a></li></ul>'),
  ('999554', '<h3>De la un număr la un vector</h3><ul><li><a href="{{kalman}}">Kalman matricial</a></li><li><a href="{{study:labs:kalman}}">Simulator cu măsurători lipsă</a></li></ul>'),
  ('999555', '<h3>Prerechizite și exemple</h3><ul><li><a href="{{multivar}}">Jacobieni din funcții de mai multe variabile</a></li><li><a href="{{kalman}}">Kalman cu stare unghi și viteză</a></li></ul>'),
  ('999557', '<h3>Model fizic și prerechizite</h3><ul><li><a href="{{model}}">Modelul complet al motorului DC</a></li><li><a href="{{linear}}">Transformări liniare și valori proprii</a></li></ul>'),
  ('999558', '<h3>Reglează funcția de cost</h3><ul><li><a href="{{study:labs:lqr}}">LQR scalar cu q și r reglabile</a></li><li><a href="{{lyapunov}}">Stabilitate Lyapunov</a></li></ul>'),
  ('999559', '<h3>Încearcă optimizarea recurentă</h3><ul><li><a href="{{study:labs:mpc}}">MPC scalar cu orizont variabil</a></li></ul>'),
  ('999592', '<h3>Continuă pe traseul de matematică</h3><ul><li><a href="{{multivar}}">Funcții de mai multe variabile</a></li><li><a href="{{ode}}">Ecuații diferențiale</a></li><li><a href="{{study:formulas:}}">Biblioteca de formule</a></li></ul>'),
  ('999619', '<h3>De la demonstrație la experiment</h3><ul><li><a href="{{study:formulas:arc}}">Fișa lungimii de arc</a></li><li><a href="{{study:labs:autonomy}}">Simulatorul curbelor</a></li></ul>'),
  ('999623', '<h3>Calculează curbura pe traseu</h3><ul><li><a href="{{study:formulas:curvature}}">Fișa curburii și accelerației normale</a></li></ul>'),
  ('999627', '<h3>Prerechizitul pentru polinomul caracteristic</h3><ul><li><a href="{{ode}}">Ecuații diferențiale și rădăcini</a></li></ul>'),
  ('999629', '<h3>Calculează regresia</h3><ul><li><a href="{{study:formulas:least-squares}}">Fișa celor mai mici pătrate</a></li></ul>');
create temporary table expansion_examples (key text primary key, title text, description text, code text) on commit drop;
insert into expansion_examples values
  ('back-calculation', 'Integrator back-calculation în unități de comandă', 'MODEL JAVA — apel după calculul comenzii brute și al comenzii efective. Resetează starea la trecerea într-un regim independent. Testat prin compilare și execuție locală, fără robot.', 'public final class TrackingIntegrator
{
    private double output;

    public double output()
    {
        return output;
    }

    public void reset()
    {
        output = 0.0;
    }

    public boolean update(double error, double dt, double ki, double kaw,
                          double requested, double applied)
    {
        if (!Double.isFinite(error) || !Double.isFinite(dt)
            || !Double.isFinite(ki) || !Double.isFinite(kaw)
            || !Double.isFinite(requested) || !Double.isFinite(applied)
            || dt <= 0.0 || dt > 0.10 || ki < 0.0 || kaw < 0.0 || kaw * dt >= 1.0)
        {
            return false;
        }

        double next = output + dt * (ki * error + kaw * (applied - requested));
        if (!Double.isFinite(next))
        {
            return false;
        }

        output = next;
        return true;
    }
}'),
  ('lowpass', 'EMA cu coeficient derivat din timpul fizic', 'MODEL JAVA — construiește o instanță înainte de buclă. Calculează dt în secunde între două observații valide. Apelează reset() explicit când începi un experiment nou. Testat local, fără robot.', 'public final class TimeBasedEma
{
    private final double timeConstant;
    private double filtered = Double.NaN;

    public TimeBasedEma(double timeConstant)
    {
        if (!Double.isFinite(timeConstant) || timeConstant <= 0.0)
        {
            throw new IllegalArgumentException("Positive time constant required");
        }
        this.timeConstant = timeConstant;
    }

    public void reset()
    {
        filtered = Double.NaN;
    }

    public double update(double measurement, double dt)
    {
        if (!Double.isFinite(measurement) || !Double.isFinite(dt) || dt < 0.0)
        {
            return filtered;
        }
        if (Double.isNaN(filtered))
        {
            filtered = measurement;
            return filtered;
        }

        double alpha = -Math.expm1(-dt / timeConstant);
        filtered = (1.0 - alpha) * filtered + alpha * measurement;
        return filtered;
    }
}'),
  ('conditional', 'Regulă Java pentru integrarea condiționată', 'MODEL JAVA — primește comanda brută și comanda executată în aceeași unitate. Calculează incrementul I doar pentru o mostră validă și dt acceptat. Testat local, fără robot.', 'public final class ConditionalIntegration
{
    private ConditionalIntegration()
    {
    }

    public static double update(double integralOutput, double increment,
                                double requested, double applied)
    {
        if (!Double.isFinite(integralOutput) || !Double.isFinite(increment)
            || !Double.isFinite(requested) || !Double.isFinite(applied))
        {
            throw new IllegalArgumentException("Finite controller values required");
        }

        boolean pushesHigh = requested > applied && increment > 0.0;
        boolean pushesLow = requested < applied && increment < 0.0;
        double candidate = integralOutput + increment;
        if (pushesHigh || pushesLow || !Double.isFinite(candidate))
        {
            return integralOutput;
        }
        return candidate;
    }
}'),
  ('integral-limit', 'Limitarea termenului I în unitatea actuatorului', 'MODEL JAVA — primește starea integrală, incrementul calculat cu Ki·e·dt și limitele contribuției I. Verifică dt în bucla apelantă. Testat local, fără robot.', 'public final class LimitedIntegral
{
    private LimitedIntegral()
    {
    }

    public static double update(double integralOutput, double increment,
                                double minimum, double maximum)
    {
        if (!Double.isFinite(integralOutput) || !Double.isFinite(increment)
            || !Double.isFinite(minimum) || !Double.isFinite(maximum) || minimum > maximum)
        {
            throw new IllegalArgumentException("Finite values and ordered limits required");
        }

        return Math.max(minimum, Math.min(maximum, integralOutput + increment));
    }
}');
create temporary table expansion_roadmaps (global_id bigint, team_id bigint, anchor text, ordinal integer, key text, primary key(global_id,key)) on commit drop;
insert into expansion_roadmaps values
  (99, 3, '999473', 1, 'electric'),
  (99, 3, '999473', 2, 'motor'),
  (99, 3, '999473', 3, 'rl'),
  (101, 5, '999487', 1, 'integral-limit'),
  (101, 5, '999487', 2, 'conditional'),
  (101, 5, '999487', 3, 'back-calculation'),
  (101, 5, '999495', 1, 'lowpass'),
  (101, 5, '999488', 1, 'ftclib'),
  (103, 7, '999502', 1, 'vision'),
  (103, 7, '999502', 2, 'prediction'),
  (111, 15, '999554', 1, 'kalman'),
  (112, 16, '999557', -1, 'model'),
  (112, 16, '999559', 1, 'lyapunov'),
  (121, 33, '999487', 1, 'integral-limit'),
  (121, 33, '999487', 2, 'conditional'),
  (121, 33, '999487', 3, 'back-calculation'),
  (120, 32, '999473', 1, 'electric'),
  (120, 32, '999473', 2, 'motor'),
  (120, 32, '999473', 3, 'rl'),
  (120, 32, '999487', 1, 'integral-limit'),
  (120, 32, '999487', 2, 'conditional'),
  (120, 32, '999487', 3, 'back-calculation'),
  (120, 32, '999488', 1, 'ftclib'),
  (120, 32, '999502', 1, 'vision'),
  (120, 32, '999502', 2, 'prediction'),
  (120, 32, '999522', 1, 'lowpass'),
  (120, 32, '999554', 1, 'kalman'),
  (120, 32, '999557', -1, 'model'),
  (120, 32, '999559', 1, 'lyapunov'),
  (120, 32, '999485', 1, '999592'),
  (120, 32, '999485', 2, 'linear'),
  (120, 32, '999485', 3, 'multivar'),
  (120, 32, '999485', 4, 'ode'),
  (120, 32, '999485', 5, 'contour');
create temporary table expansion_routes (key text primary key, public_id bigint unique, team_id bigint unique) on commit drop;
insert into expansion_routes
select g.id::text,g.id,t.id from public.atlas_nodes g
join public.atlas_team_nodes t on t.project_id=g.project_id and t.team_id=1 and t.source_public_node_id=g.id
where g.project_id='ftc-main' and g.id in (999473,999482,999485,999486,999487,999488,999490,999491,999495,999501,999502,999503,999516,999521,999522,999523,999526,999554,999555,999556,999557,999558,999559,999560,999592,999619,999623,999627,999629);

do $apply$
declare
  item record;
  dest record;
  public_id bigint;
  team_node_id bigint;
  g_id bigint;
  t_id bigint;
  new_count integer := (select count(*) from expansion_lessons);
  previous_count integer;
  g_doc text;
  t_doc text;
  g_math_roadmap bigint;
  t_math_roadmap bigint;
  roadmap_note constant text := 'Future Ideas · Rework Roadmap: trasee pentru Voluntar începător, Programator FTC, Control Engineer, Autonomy Engineer, Mathematical Foundations, Advanced Control și Research. Păstrează progresul existent și afișează prerechizitele între trasee.';
begin
  lock table public.atlas_nodes, public.atlas_team_nodes, public.atlas_roadmap_steps, public.atlas_team_roadmap_steps in share row exclusive mode;

  select count(*) into previous_count
    from expansion_lessons l join public.atlas_nodes n on n.project_id='ftc-main' and n.title=l.title;
  if previous_count > 0 then
    if previous_count <> new_count
      or (select count(*) from expansion_lessons l
          join public.atlas_nodes n on n.project_id='ftc-main' and n.title=l.title
          join public.atlas_team_nodes t on t.project_id=n.project_id and t.team_id=1 and t.source_public_node_id=n.id) <> new_count
    then raise exception 'Some expansion titles already exist or are missing their team copies'; end if;
    return;
  end if;
  if exists (
    select 1 from expansion_lessons a join expansion_lessons b on a.key < b.key
      where a.x < b.x+366 and b.x < a.x+366 and a.y < b.y+162 and b.y < a.y+162
    union all
    select 1 from expansion_lessons a
      join public.atlas_nodes n on n.project_id='ftc-main'
        and a.x < n.x+coalesce(n.width,372)+16 and n.x < a.x+366
        and a.y < n.y+coalesce(n.height,146)+16 and n.y < a.y+162
      join public.atlas_node_departments d on d.project_id=n.project_id and d.node_id=n.id and d.department_id=2
    union all
    select 1 from expansion_lessons a
      join public.atlas_team_nodes n on n.project_id='ftc-main' and n.team_id=1 and n.department_id=2
        and a.x < n.x+coalesce(n.width,372)+16 and n.x < a.x+366
        and a.y < n.y+coalesce(n.height,146)+16 and n.y < a.y+162
  ) then raise exception 'Expansion node overlaps an existing or planned card'; end if;

  for item in select * from expansion_lessons order by x,y,key loop
    -- Pick the nearby existing branch as the taxonomy source, walking through new parents.
    select r.* into dest from expansion_routes r
    join (
      with recursive ancestors(key) as (
        select item.parent::text
        union all select l.parent from ancestors a join expansion_lessons l on l.key=a.key
      )
      select key from ancestors where key ~ '^[0-9]+$'
    ) a on a.key=r.key;
    if not found then raise exception 'Missing existing parent for %', item.key; end if;
    insert into public.atlas_nodes(project_id,title,tag,x,y,width,height,content,content_format,category_id,difficulty_id)
    select 'ftc-main',item.title,g.tag,item.x,item.y,350,146,'','html',g.category_id,g.difficulty_id
      from public.atlas_nodes g where g.id=dest.public_id
    returning id into public_id;
    insert into public.atlas_node_departments(project_id,node_id,department_id) values('ftc-main',public_id,2);
    insert into public.atlas_team_nodes(project_id,team_id,department_id,title,tag,x,y,width,height,content,content_format,
        category_id,difficulty_id,team_category_id,team_difficulty_id,created_by,source_public_node_id,source_imported_at)
      select 'ftc-main',1,2,item.title,t.tag,item.x,item.y,350,146,'','html',
        t.category_id,t.difficulty_id,t.team_category_id,t.team_difficulty_id,t.created_by,public_id,now()
      from public.atlas_team_nodes t where t.id=dest.team_id
    returning id into team_node_id;
    insert into expansion_routes values(item.key,public_id,team_node_id);
    insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
      values('ftc-main',1,'node',team_node_id,public_id);
  end loop;

  for item in
    select l.key,l.title,l.source,l.body,r.public_id,r.team_id,false as is_patch
      from expansion_lessons l join expansion_routes r using(key)
    union all
    select p.key,null,null,p.body,r.public_id,r.team_id,true
      from expansion_patches p left join expansion_routes r using(key)
  loop
    if item.public_id is null or item.team_id is null then raise exception 'Missing node pair for %', item.key; end if;
    g_doc := item.body;
    t_doc := item.body;
    for dest in select r.* from expansion_routes r loop
      g_doc := replace(g_doc,'{{'||dest.key||'}}','https://ftcprogrammingatlas.com/node/'||dest.public_id);
      t_doc := replace(t_doc,'{{'||dest.key||'}}','https://ftcprogrammingatlas.com/#team-1-node-'||dest.team_id);
    end loop;
    g_doc := regexp_replace(g_doc,'\{\{study:(formulas|labs):\}\}','https://ftcprogrammingatlas.com/study-library.html?view=\1','g');
    t_doc := regexp_replace(t_doc,'\{\{study:(formulas|labs):\}\}','https://ftcprogrammingatlas.com/study-library.html?view=\1&amp;team=1','g');
    g_doc := regexp_replace(g_doc,'\{\{study:(formulas|labs):([a-z-]+)\}\}','https://ftcprogrammingatlas.com/study-library.html?view=\1&amp;entry=\2','g');
    t_doc := regexp_replace(t_doc,'\{\{study:(formulas|labs):([a-z-]+)\}\}','https://ftcprogrammingatlas.com/study-library.html?view=\1&amp;entry=\2&amp;team=1','g');
    if g_doc like '%{{%' or t_doc like '%{{%' then raise exception 'Unresolved lesson link in %',item.key; end if;
    update public.atlas_nodes n set content=case when item.is_patch then coalesce(n.content,'')||g_doc else g_doc end
      where n.project_id='ftc-main' and n.id=item.public_id and n.content_format='html';
    if not found then raise exception 'Unexpected public content format for %',item.key; end if;
    update public.atlas_team_nodes n set
      content=case when item.is_patch then coalesce(n.content,'')||t_doc else t_doc end,
      source_snapshot=public.atlas_public_source_snapshot('ftc-main',item.public_id)
      where n.project_id='ftc-main' and n.team_id=1 and n.id=item.team_id and n.content_format='html';
    if not found then raise exception 'Unexpected team content format for %',item.key; end if;
    if item.source is not null then
      insert into public.atlas_document_references(project_id,node_scope,public_node_id,title,url,source_type,is_primary)
        values('ftc-main','public',item.public_id,'Referință tehnică',item.source,'docs',true);
      insert into public.atlas_document_references(project_id,node_scope,team_id,team_node_id,title,url,source_type,is_primary)
        values('ftc-main','team',1,item.team_id,'Referință tehnică',item.source,'docs',true);
    end if;
  end loop;

  for item in select e.*,a.public_id as src_public,b.public_id as dst_public,
      a.team_id as src_team,b.team_id as dst_team
    from expansion_edges e join expansion_routes a on a.key=e.src join expansion_routes b on b.key=e.dst
  loop
    insert into public.atlas_edges(project_id,source_id,target_id,label,control_points)
      values('ftc-main',item.src_public,item.dst_public,item.label,item.points) returning id into g_id;
    insert into public.atlas_team_edges(project_id,team_id,source_id,target_id,label,control_points)
      values('ftc-main',1,item.src_team,item.dst_team,item.label,item.points) returning id into t_id;
    insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
      values('ftc-main',1,'edge',t_id,g_id);
  end loop;

  for item in select e.*,r.public_id,r.team_id from expansion_examples e join expansion_routes r using(key) loop
    insert into public.atlas_node_code_snippets(project_id,node_id,language,title,description,code,sort_order)
      values('ftc-main',item.public_id,'java',item.title,item.description,item.code,1) returning id into g_id;
    insert into public.atlas_team_node_code_snippets(project_id,team_id,node_id,language,title,description,code,sort_order)
      values('ftc-main',1,item.team_id,'java',item.title,item.description,item.code,1) returning id into t_id;
    insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
      values('ftc-main',1,'code',t_id,g_id);
  end loop;

  -- Neutralize two public examples and their publication mirrors without changing their IDs.
  update public.atlas_node_code_snippets set code=replace(code,'"InfotronX"','"FTC_ATLAS"')
    where project_id='ftc-main' and id=2086;
  update public.atlas_node_code_snippets set description=replace(description,
    'ID de exemplu, nu calibrare InfotronX măsurată.','Identificator pentru o configurație demonstrativă.')
    where project_id='ftc-main' and id=2204;
  update public.atlas_team_node_code_snippets t
    set code=replace(t.code,'"InfotronX"','"FTC_ATLAS"'),
        description=replace(t.description,'ID de exemplu, nu calibrare InfotronX măsurată.',
          'Identificator pentru o configurație demonstrativă.')
    from public.atlas_global_publication_map m
    where m.project_id='ftc-main' and m.source_team_id=1 and m.entity_kind='code'
      and m.public_id in (2086,2204) and t.project_id=m.project_id and t.team_id=1 and t.id=m.source_id;

  -- Record the full public content baseline once references and examples are present.
  update public.atlas_team_nodes t
    set source_snapshot=public.atlas_public_source_snapshot('ftc-main',r.public_id)
    from expansion_routes r join expansion_lessons l using(key)
    where t.project_id='ftc-main' and t.team_id=1 and t.id=r.team_id;

  if exists (
    select 1 from expansion_roadmaps e join expansion_routes r on r.key=e.anchor
    where not exists(select 1 from public.atlas_roadmap_steps s where s.project_id='ftc-main' and s.roadmap_id=e.global_id and s.node_id=r.public_id)
      or not exists(select 1 from public.atlas_team_roadmap_steps s where s.project_id='ftc-main' and s.team_id=1 and s.roadmap_id=e.team_id and s.node_id=r.team_id)
  ) then raise exception 'A roadmap step anchor is missing'; end if;

  create temporary table expansion_order on commit drop as
  with old_steps as (
    select 'public' scope,s.roadmap_id,s.id,s.node_id,s.position
      from public.atlas_roadmap_steps s where s.project_id='ftc-main' and s.roadmap_id in(select global_id from expansion_roadmaps)
    union all
    select 'team',s.roadmap_id,s.id,s.node_id,s.position
      from public.atlas_team_roadmap_steps s where s.project_id='ftc-main' and s.team_id=1 and s.roadmap_id in(select team_id from expansion_roadmaps)
  ), candidates as (
    select scope,roadmap_id,id,node_id,position*10::bigint ord from old_steps
    union all
    select s.scope,s.roadmap_id,null,case when s.scope='public' then r.public_id else r.team_id end,s.position*10::bigint+e.ordinal
      from expansion_roadmaps e join expansion_routes r using(key) join expansion_routes a on a.key=e.anchor
      join old_steps s on (s.scope='public' and s.roadmap_id=e.global_id and s.node_id=a.public_id)
                       or (s.scope='team' and s.roadmap_id=e.team_id and s.node_id=a.team_id)
  )
  select scope,roadmap_id,id,node_id,row_number() over(partition by scope,roadmap_id order by ord,id,node_id)::integer as new_position
  from candidates;

  update public.atlas_roadmap_steps s set position=s.position+1000000
    from expansion_order o where o.scope='public' and o.id=s.id;
  update public.atlas_team_roadmap_steps s set position=s.position+1000000
    from expansion_order o where o.scope='team' and o.id=s.id;
  update public.atlas_roadmap_steps s set position=o.new_position
    from expansion_order o where o.scope='public' and o.id=s.id;
  update public.atlas_team_roadmap_steps s set position=o.new_position
    from expansion_order o where o.scope='team' and o.id=s.id;
  insert into public.atlas_roadmap_steps(project_id,roadmap_id,node_id,position,is_optional)
    select 'ftc-main',roadmap_id,node_id,new_position,true from expansion_order where scope='public' and id is null;
  insert into public.atlas_team_roadmap_steps(project_id,team_id,roadmap_id,node_id,position,is_optional)
    select 'ftc-main',1,roadmap_id,node_id,new_position,true from expansion_order where scope='team' and id is null;

  insert into public.atlas_roadmaps(project_id,title,slug,description,department_id,is_active,sort_order)
    values('ftc-main','Fundamente matematice — de la derivate la stabilitate','fundamente-matematice',
      'Parcurs de matematică pentru control, estimare și autonomie. Poate fi parcurs independent de lecțiile FTC.',2,true,125)
    returning id into g_math_roadmap;
  insert into public.atlas_team_roadmaps(project_id,team_id,title,description,department_id,is_active,sort_order)
    values('ftc-main',1,'Fundamente matematice — de la derivate la stabilitate',
      'Parcurs de matematică pentru control, estimare și autonomie. Poate fi parcurs independent de lecțiile FTC.',2,true,125)
    returning id into t_math_roadmap;
  insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
    values('ftc-main',1,'roadmap',t_math_roadmap,g_math_roadmap);
  for item in
    select r.*,c.ordinality as pos from unnest(array['999592','linear','multivar','ode','contour','lyapunov','999619','999623'])
      with ordinality as c(key,ordinality) join expansion_routes r using(key)
  loop
    insert into public.atlas_roadmap_steps(project_id,roadmap_id,node_id,position,is_optional)
      values('ftc-main',g_math_roadmap,item.public_id,item.pos,false) returning id into g_id;
    insert into public.atlas_team_roadmap_steps(project_id,team_id,roadmap_id,node_id,position,is_optional)
      values('ftc-main',1,t_math_roadmap,item.team_id,item.pos,false) returning id into t_id;
    insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
      values('ftc-main',1,'step',t_id,g_id);
  end loop;

  insert into public.atlas_global_publication_map(project_id,source_team_id,entity_kind,source_id,public_id)
    select 'ftc-main',1,'step',t.id,g.id
    from expansion_roadmaps e join expansion_routes r using(key)
      join public.atlas_roadmap_steps g on g.roadmap_id=e.global_id and g.node_id=r.public_id
      join public.atlas_team_roadmap_steps t on t.roadmap_id=e.team_id and t.node_id=r.team_id and t.team_id=1;

  update public.atlas_roadmaps r set description=concat_ws(E'\n\n',nullif(r.description,''),roadmap_note)
    where r.project_id='ftc-main' and r.id=120;
  update public.atlas_team_roadmaps r set description=concat_ws(E'\n\n',nullif(r.description,''),roadmap_note)
    where r.project_id='ftc-main' and r.team_id=1 and r.id=32;

  if exists (
    select 1 from expansion_routes r join expansion_lessons l using(key)
    where not exists (select 1 from public.atlas_edges e where e.project_id='ftc-main' and e.target_id=r.public_id)
       or not exists (select 1 from public.atlas_team_edges e where e.project_id='ftc-main' and e.team_id=1 and e.target_id=r.team_id)
  ) then raise exception 'A new lesson is orphaned'; end if;
end
$apply$;

commit;

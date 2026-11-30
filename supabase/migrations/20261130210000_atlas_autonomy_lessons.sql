-- Worked autonomy lessons for the public Atlas and its InfotronX Programming mirror.
begin;

create temporary table autonomy_lessons (
  node_id bigint primary key,
  anchor text not null,
  marker text not null,
  section text not null
) on commit drop;

insert into autonomy_lessons (node_id, anchor, marker, section) values
  (999591, $lesson$<h3>1. Desenează ruta și notează originea</h3>$lesson$, $lesson$<h2>De la un desen pe teren la o autonomie</h2>$lesson$, $lesson$
<h2>De la un desen pe teren la o autonomie</h2>
<p>Imaginează-ți că robotul pleacă din colț, ocolește un obstacol și ajunge la țintă. În mijloc trebuie să se deplaseze spre dreapta cu fața spre țintă. Aici apar trei întrebări diferite. Unde trece centrul robotului? Unde privește robotul? Cât de repede ajunge în fiecare punct?</p>
<table><thead><tr><th>Mărime</th><th>Ce descrie</th></tr></thead><tbody><tr><td>Traseul</td><td>Locul prin care trece centrul, de pildă o linie urmată de o curbă.</td></tr><tr><td>Heading</td><td>Direcția în care privește șasiul. Pe mecanum poate rămâne fixă în timp ce robotul se deplasează lateral.</td></tr><tr><td>Traiectoria în timp</td><td>Unde trebuie să fie robotul și cum trebuie să fie orientat la fiecare moment.</td></tr><tr><td>Follower</td><td>Algoritmul care compară mișcarea dorită cu poziția estimată și comandă șasiul.</td></tr><tr><td>Strategia</td><td>Decide când se pornește un traseu, când se activează mecanismele și ce se întâmplă dacă robotul ratează condiția de sosire.</td></tr></tbody></table>
<p>Pe o linie de 24 in, la 12 in/s, parcurgerea ideală durează 2 s. Dacă impui plecare și oprire cu viteză zero, robotul trebuie să accelereze și să frâneze. Traseul desenat rămâne de 24 in, dar legea de mișcare și durata se schimbă. Poți verifica separat desenul, viteza și regulile de sosire.</p>
<h3>Prima probă cu două direcții</h3>
<p>Pe o schiță, desenează o săgeată în direcția în care se mișcă centrul robotului și una în direcția în care privește șasiul. La o deplasare laterală pură, săgețile sunt perpendiculare. Când un mecanum ocolește un obstacol păstrând ținta în față, săgeata tangentei se rotește odată cu drumul, iar heading-ul poate fi păstrat sau comandat separat.</p>
<p>În <a href="https://ftcprogrammingatlas.com/autonomy-lab.html">laboratorul de autonomii</a> poți deplasa același punct pe curbă fie în pași egali de parametru, fie în pași egali de distanță. Apoi vezi cum se construiește curba în <a href="https://ftcprogrammingatlas.com/node/999541">Pedro</a> sau în <a href="https://ftcprogrammingatlas.com/node/999544">Road Runner</a>.</p>
$lesson$),
  (999541, $lesson$<h3>Pedro 3 — linii, curbe și oglindire</h3>$lesson$, $lesson$<h2>Bézier, construită din segmente</h2>$lesson$, $lesson$
<h2>Bézier, construită din segmente</h2>
<p>Pune pe hârtie punctele A și B. Pentru a găsi un punct aflat la un sfert din drum, pornești din A și aduni un sfert din vectorul B − A. Generalizăm cu o riglă parametrizată de la 0 la 1. Scriem \(L_u(A,B)=A+u(B-A)\), unde \(u\) este fracția de pe segment. Coordonatele X și Y se calculează prin aceeași regulă.</p>
<p>Adaugă acum trei puncte, \(P_0,P_1,P_2\). Marchezi fracția \(u\) pe segmentele \(P_0P_1\) și \(P_1P_2\). Pe noul segment dintre cele două marcaje alegi din nou aceeași fracție \(u\). Punctul rezultat se mișcă pe curbă când schimbi \(u\). Repetarea interpolării se numește <strong>algoritmul de Casteljau</strong>.</p>
<h3>De unde apar 1, 2, 1?</h3>
<p>Scriem \(a=1-u\), \(b=u\). Primul marcaj este \(aP_0+bP_1\), iar al doilea \(aP_1+bP_2\). Interpolarea dintre ele este \(a(aP_0+bP_1)+b(aP_1+bP_2)\). Punctul \(P_1\) apare pe două căi, fiecare cu coeficientul \(ab\). Înlocuim \(a\) și \(b\) și obținem</p>
<p>\[B(u)=(1-u)^2P_0+2u(1-u)P_1+u^2P_2.\]</p>
<p>La fiecare nivel alegi o contribuție din stânga, cu factor \(1-u\), sau una din dreapta, cu factor \(u\). Pentru a ajunge la \(P_i\) după \(n\) niveluri, alegi de \(i\) ori dreapta. Există \(\binom ni\) astfel de alegeri. Așa apar coeficienții binomiali pentru gradul \(n\).</p>
<p>\[B(u)=\sum_{i=0}^n\binom ni(1-u)^{n-i}u^iP_i.\]</p>
<p>Ponderile sunt nenegative pe \([0,1]\) și suma lor este \(((1-u)+u)^n=1\). Curba este astfel o medie ponderată a punctelor și stă în învelișul lor convex, adică în regiunea delimitată de un elastic întins în jurul lor. La \(u=0\) rămâne doar \(P_0\), iar la \(u=1\) doar \(P_n\).</p>
<h3>Un punct de control pe care robotul nu îl vizitează</h3>
<p>Alegem \((0,0)\), \((6,8)\) și \((12,0)\), în inci. La \(u=1/2\) cele două marcaje sunt \((3,4)\) și \((9,4)\). Mijlocul lor este \((6,4)\). Dacă obstacolul este la \((6,5)\), faptul că mânerul este deasupra lui la \((6,8)\) spune prea puțin despre distanța reală față de obstacol. Desenul și dimensiunea șasiului decid dacă ai loc.</p>
<p>Din formulă, \(x=12u\) și \(y=16u(1-u)\). Înlocuim \(u=x/12\) și obținem parabola \(y=4x/3-x^2/9\), pentru \(0\leq x\leq12\). Exemplul are o formă explicită fiindcă \(x\) crește liniar. O curbă cu întoarcere poate avea mai multe valori Y pentru același X, iar parametrizarea le descrie pe toate.</p>
<h3>Cum citesc tangentele din desen?</h3>
<p>Diferențiind parabola în funcție de \(u\), obții \(B'(u)=(12,16-32u)\). La plecare ai \((12,16)=2(P_1-P_0)\), la sosire \((12,-16)=2(P_2-P_1)\). Prin derivarea formulei generale, la \(u=0\) contribuie doar termenii lui \(P_0,P_1\); la \(u=1\) doar ultimii doi. Factorul 2 devine gradul \(n\). Dacă două puncte vecine de la capăt coincid, derivata de la acel capăt este zero și direcția trebuie analizată separat.</p>
<p>În Pedro 3, <code>Paths.curve(start, control, end)</code> folosește mânerul ca punct de control. <code>Paths.through(start, middle, end)</code> construiește o curbă care trece prin <code>middle</code>. Mută mânerul în <a href="https://ftcprogrammingatlas.com/autonomy-lab.html">laborator</a> și urmărește simultan punctul, cele două interpolări și tangenta. Încearcă \(u=0\), \(1/2\), \(1\) înainte de a mișca sliderul.</p>
<p>Mai departe, <a href="https://ftcprogrammingatlas.com/node/999542">lungimea de arc și curbura</a> ne spun câți inci mai sunt și cât de strâns virează traseul. <a href="https://pedropathing.com/docs/pathing/reference/beziercurves">Referința oficială Pedro despre Bézier</a></p>
$lesson$),
  (999542, $lesson$<h2>2. Ce controlează fiecare setare Foresight</h2>$lesson$, $lesson$<h2>O integrală care măsoară drumul</h2>$lesson$, $lesson$
<h2>O integrală care măsoară drumul</h2>
<p>Imaginează-ți că întinzi un fir exact peste traseu. Pentru a-i măsura lungimea cu rigla, poți întâi să unești câteva puncte ale curbei cu segmente. La fiecare pas, Pitagora dă lungimea segmentului din diferențele \(\Delta x\) și \(\Delta y\). Când segmentele sunt scurte, ai aproximativ \(\Delta x=x'(u)\Delta u\) și \(\Delta y=y'(u)\Delta u\). Radicalul vine direct din lungimea ipotenuzei.</p>
<p>Scriem \(s(u)\) pentru lungimea deja parcursă de-a lungul curbei până la parametrul \(u\). Variabila \(q\) parcurge toate valorile intermediare dintre 0 și \(u\). Limita sumei segmentelor este integrala de lungime de arc, adică integrala curbilinie de speța I a funcției constante 1.</p>
<p>\[s(u)=\int_0^u\sqrt{x'(q)^2+y'(q)^2}\,\mathrm dq.\]</p>
<p>În \(\int_C 1,\mathrm ds\), simbolul \(\mathrm ds\) înseamnă distanța elementară de-a lungul curbei \(C\). Inversarea sensului lasă lungimea totală neschimbată. Dacă ai integra densitatea unei sârme \(\rho(x,y)\) pe același drum, ai aduna \(\rho,\mathrm ds\) și ai obține masă. Lungimea apare când densitatea din formulă este înlocuită cu factorul 1.</p>
<h3>Jumătate din cât?</h3>
<p>Ia Bézier-ul cu punctele \((0,0),(0,0),(12,0)\). Rezultă \((12u^2,0)\), adică o dreaptă parcursă neuniform în raport cu \(u\). La \(u=0{,}5\) ai mers 3 in din 12. Pe \([0,1]\) viteza parametrică este \(24u\), deci \(s(u)=12u^2\). Jumătatea de drum este la \(u=\sqrt{1/2}\approx0{,}707\). La început derivata este zero. Lungimea integrală rămâne definită, însă formula curburii de mai jos cere viteză parametrică nenulă.</p>
<p>Dacă timpul fizic se notează cu \(\tau\), regula lanțului spune că viteza este \(\lVert B'(u)\rVert\,\mathrm du/\mathrm d\tau\) pentru progres înainte. La viteză constantă \(v\), setezi \(s=v\tau\) și cauți \(u\) care satisface \(s(u)=v\tau\). Pe robot, o lege \(s(\tau)\) cu accelerare și frânare oferă o plecare și o sosire mai realiste.</p>
<h3>De la integrală la cod</h3>
<p>În sursa Pedro core 3.0.2, <code>BezierCurve</code> aproximează numeric prin subdiviziuni. Compară coarda dintre capete cu cele două coarde obținute prin punctul de mijloc. Unde diferența e suficient de mare, împarte din nou. Perechile parametru–lungime sunt păstrate într-un tabel pentru căutare și interpolare. Criteriul de mijloc și limita de adâncime fac din rezultat o aproximare. În tag-ul verificat, metodele sunt <code>pathCompletion(u)</code> și <code>parameter(fraction)</code>. În documentația web, exemplele folosesc <code>getPathCompletion</code> și <code>getT</code>. Pentru cod compilabil, verifică API-ul dependenței instalate.</p>
<p>Road Runner core 1.0.1 integrează numeric norma derivatei și inversează prin interpolare în tabelul cu lungimi acumulate. Metoda sa compară estimări numerice de tip Simpson pe intervale subdivizate. În ambele cazuri, aceeași idee matematică transformă parametrul geometric în distanță, prin metode numerice diferite.</p>
<h2>Cât de repede se rotește tangenta?</h2>
<p>O linie păstrează aceeași direcție indiferent câți inci mergi. Pe un cerc cu raza \(R\), un arc de lungime \(s\) rotește tangenta cu \(s/R\) radiani. De aceea curbura este \(1/R\), iar virajele cu rază mai mică au curbură mai mare. Pe o curbă regulată folosim aceeași întrebare local. Câți radiani se schimbă unghiul tangentei \(\theta\) pe unitatea de distanță?</p>
<p>\[\kappa=\frac{\mathrm d\theta}{\mathrm ds}.\]</p>
<p>Notăm vectorul tangent cu \(B'(u)=(a,b)\). Atunci un pas mic schimbă vectorul prin \((a',b')\Delta u\). Componenta de-a lungul normalei stângi, adică direcția perpendiculară \((-b,a)/\sqrt{a^2+b^2}\), este responsabilă de rotație. Proiectăm pe normală și împărțim la lungimea tangentei ca să obținem schimbarea unghiului. Rezultă \(\theta'(u)=(ab'-ba')/(a^2+b^2)\). Împărțim încă o dată la \(s'(u)=\sqrt{a^2+b^2}\), fiindcă vrem schimbarea pe inch, în loc de schimbarea pe unitate de \(u\).</p>
<p>\[\kappa(u)=\frac{x'y''-y'x''}{(x'^2+y'^2)^{3/2}}.\]</p>
<p>Într-un plan cu Y în sus și sens trigonometric pozitiv, \(\kappa\) este pozitivă pentru viraj la stânga și negativă pentru viraj la dreapta. Pentru parabola cu \(x=12u\), \(y=16u(1-u)\), la \(u=1/2\) avem \(x'=12, y'=0, x''=0, y''=-32\). Atunci \(\kappa=-2/9\,\mathrm{in}^{-1}\), iar raza locală este \(1/|\kappa|=4{,}5\,\mathrm{in}\). Pentru graficul \(y=f(x)\) poți alege parametrul \(u=x\); obții direct \(f''/(1+f'^2)^{3/2}\).</p>
<p>La viteză \(v\), direcția vitezei se schimbă în timp cu \(\kappa v\), deci accelerația normală are modulul \(v^2|\kappa|\). Dacă dublezi viteza pe aceeași curbă, accelerația normală crește de patru ori. La raza de 4,5 in și 18 in/s rezultă 72 in/s². Aceasta este o cerință cinematică a mișcării, iar limita reală se măsoară pe șasiu. Formula singură nu prezice aderența sau alunecarea mecanum.</p>
<p>În <a href="https://ftcprogrammingatlas.com/autonomy-lab.html">laborator</a>, compară 50% din parametru cu 50% din arc pe segmentul neuniform. Apoi aplatizează parabola și urmărește cum curbura se apropie de zero. <a href="https://github.com/Pedro-Pathing/PedroPathing/blob/v3.0.2/core/src/main/java/com/pedropathing/paths/curves/bezier/BezierCurve.java">Sursa Pedro 3.0.2</a> · <a href="https://github.com/acmerobotics/road-runner/blob/v1.0.1/road-runner/core/src/main/kotlin/com/acmerobotics/roadrunner/Curves.kt">Sursa curbelor Road Runner 1.0.1</a></p>
<h3>Verifică singur cu patru segmente</h3>
<p>Pe Bézier-ul \((0,0),(6,8),(12,0)\), eșantionează \(u=0,1/4,1/2,3/4,1\). Coordonatele sunt \((0,0),(3,3),(6,4),(9,3),(12,0)\). Cele două segmente exterioare au lungimea \(\sqrt{18}\), iar cele din mijloc \(\sqrt{10}\). Prin urmare, patru coarde dau \(2(\sqrt{18}+\sqrt{10})\approx14{,}81\) in, față de 12 in pe coarda dintre capete. Când dublezi numărul de coarde, suma se apropie de aproximativ 14,94 in. În laborator, valoarea de arc este calculată din 512 coarde, fără a pretinde că reproduce algoritmul intern al unei biblioteci.</p>
$lesson$),
  (999543, $lesson$<h2>3. Cum legi simptomul de o ipoteză</h2>$lesson$, $lesson$<h2>Regresia din Pedro AutoTune. De ce ia logaritm?</h2>$lesson$, $lesson$
<h2>Regresia din Pedro AutoTune. De ce ia logaritm?</h2>
<p>Comanzi o putere constantă. La început robotul câștigă repede viteză, apoi se apropie de un platou. Măsurăm cât mai lipsește până la platou. Dacă această diferență se înjumătățește cam la fiecare interval fix, răspunsul este aproximativ exponențial. Asta permite estimarea timpului caracteristic din logul de viteză.</p>
<p>Pentru o probă idealizată care pleacă de la zero, notăm cu \(w(t)\) viteza împărțită la comanda de putere constantă, cu \(K\) platoul aceleiași mărimi și cu \(T\) constanta de timp, în secunde. Modelul spune \(K-w(t)=Ke^{-t/T}\). După un interval \(T\), mai rămâne \(1/e\), adică aproximativ 37% din diferența inițială.</p>
<p>Deficitul scade curbat, dar logaritmul îl transformă în dreaptă. Pentru \(K-w(t)&gt;0\), aplicăm \(\ln\) și folosim regula \(\ln(ab)=\ln a+\ln b\). Dacă vrei un argument adimensional, împarți toate deficitele la aceeași viteză de referință. Termenul constant se mută, iar panta rămâne aceeași.</p>
<p>\[\ln(K-w(t))=\ln K-\frac{t}{T}.\]</p>
<p>De pildă, dacă deficitul scade de la 20 la 10 între 0,20 s și 0,40 s, panta este \((\ln 10-\ln 20)/0{,}20\), aproximativ −3,466 pe secundă. Atunci \(T=-1/m\approx0{,}289\,\mathrm s\). Cu un log real calculezi panta din mai multe puncte folosind <a href="https://ftcprogrammingatlas.com/node/999546">aceeași construcție a regresiei liniare</a>. Aici axele sunt timpul și logaritmul deficitului, iar panta ne spune timpul de răspuns. În Forward Ramp din RR, axele sunt viteza și tensiunea, iar panta ne spune efectul vitezei asupra tensiunii.</p>
<p>Quickstart Pedro 3.0.2 estimează platoul din ultimele probe, normalizează viteza prin puterea aplicată și selectează zona aproximativ 10–80% din platou pentru ajustarea lui \(T\). Aproape de platou deficitul este mic, iar zgomotul poate schimba mult logaritmul sau îi poate face argumentul nepozitiv. Dacă panta iese pozitivă, dacă platoul încă urcă sau dacă rotațiile encoderului au semn greșit, interpretarea fizică a ajustării eșuează. La identificarea frânării, același tuner colectează perechi viteză inițială–distanță de oprire și ajustează o expresie de forma \(bv+av^2\) pentru probele respective. Cele două identificări folosesc mărimi și modele diferite.</p>
<p><a href="https://pedropathing.com/docs/pathing/tuning/foresight">Ghidul Foresight AutoTune</a> · <a href="https://github.com/Pedro-Pathing/Quickstart/blob/v3.0.2/TeamCode/src/main/java/org/firstinspires/ftc/teamcode/pedro/procedures/ForesightTuner.java">ForesightTuner din Quickstart 3.0.2</a></p>
$lesson$),
  (999544, $lesson$<h3>RR 1.0 — traseu prin TrajectoryActionBuilder</h3>$lesson$, $lesson$<h2>Ce este un spline și ce îi dai lui Road Runner?</h2>$lesson$, $lesson$
<h2>Ce este un spline și ce îi dai lui Road Runner?</h2>
<p>Imaginează-ți două bucăți de drum care se întâlnesc. Pot avea același capăt și totuși să formeze un colț. Dacă vrei să treci fără oprire, trebuie să le faci să plece în aceeași direcție la îmbinare. Un <strong>spline</strong> îmbină bucăți polinomiale cu condiții precise la îmbinări. În biblioteci, cuvântul desemnează adesea și o singură bucată pe care o poți lega de alta.</p>
<p>La Bézier am dat punctele de control. La interpolarea <strong>Hermite</strong> dăm date despre capete. Spunem unde începe și unde se termină curba, apoi cât și în ce direcție se schimbă poziția acolo. Dacă scriem funcția separat pentru X și Y, derivata fiecărei coordonate este componenta vectorului tangent.</p>
<h3>Construiește cubica din patru condiții</h3>
<p>Un exemplu pe o singură axă este \(p(u)=a+bu+cu^2+du^3\), cu \(u\) între 0 și 1. Vrem să trecem de la 0 la 1 și să avem derivata zero la ambele capete. Din \(p(0)=0\) și \(p'(0)=0\) obținem \(a=b=0\). Mai rămân \(c+d=1\) și \(2c+3d=0\). Scădem de două ori prima ecuație din a doua și găsim \(d=-2\), apoi \(c=3\). Polinomul este \(3u^2-2u^3\).</p>
<p>Ca să trecem la gradul cinci, cerem și derivata a doua zero la ambele capete. Scriem \(p(u)=a+bu+cu^2+du^3+eu^4+fu^5\). La început, \(p(0)=p'(0)=p''(0)=0\) dă direct \(a=b=c=0\). La final, \(p(1)=1\), \(p'(1)=0\), \(p''(1)=0\) dau</p>
<p>\[\begin{aligned}d+e+f&amp;=1\\3d+4e+5f&amp;=0\\6d+12e+20f&amp;=0.\end{aligned}\]</p>
<p>Scazi de trei ori prima ecuație din a doua și de șase ori prima din a treia. Rămân \(e+2f=-3\) și \(6e+14f=-6\). Așadar \(f=6\), \(e=-15\), \(d=10\). Rezultă \(10u^3-15u^4+6u^5\). Dacă alegi \(x=12u\) și \(y=8p(u)\), obții un traseu în formă de S care pornește și ajunge cu tangentă orizontală. Derivata \(y'\) zero la capete nu spune că robotul se oprește. Acolo \(x'=12\), iar viteza în timp depinde de profilul de mișcare.</p>
<h3>Hermite și Bézier pot descrie aceeași curbă</h3>
<p>Pornește de la o cubică Hermite cu pozițiile \(A,B\) și derivatele \(v_0,v_1\) în raport cu \(u\). Pentru o cubică Bézier știm că derivata inițială este \(3(P_1-P_0)\), iar cea finală \(3(P_3-P_2)\). Alegem \(P_0=A\), \(P_1=A+v_0/3\), \(P_2=B-v_1/3\), \(P_3=B\). Cele două polinoame au aceleași patru condiții. Diferența lor ar avea rădăcini duble în 0 și 1, deci ar trebui să fie de grad cel puțin patru ca să fie nenulă. Fiind cubică, diferența este identic zero.</p>
<h3>Ce face efectiv builderul?</h3>
<p>În Road Runner core 1.0.1, <code>splineTo</code> construiește câte un polinom de grad cel mult cinci pentru X și Y. Înainte de reparametrizarea după lungime, vectorii derivați la capete sunt direcțiile tangentelor înmulțite cu distanța dreaptă dintre capete. Derivatele de ordinul al doilea sunt zero la capetele acelei bucăți. Exemplul nostru în formă de S ilustrează condițiile Hermite, fără să copieze alegerea automată a mărimii tangentelor de către builder.</p>
<p>În apelul <code>splineToConstantHeading(new Vector2d(24, 18), Math.PI / 2)</code>, \(\pi/2\) setează tangenta la sosire. Heading-ul șasiului se păstrează. Varianta <code>splineToLinearHeading</code> primește o poză finală cu heading și separat o tangentă. Când alegi metoda, întreabă întâi care săgeată vrei să modifici: deplasarea sau orientarea șasiului.</p>
<p>În <a href="https://ftcprogrammingatlas.com/autonomy-lab.html">laborator</a> selectează Hermite quintic și verifică tangentele la cele două capete. <a href="https://rr.brott.dev/docs/v1-0/guides/tangents/">Ghidul oficial despre tangente</a> · <a href="https://github.com/acmerobotics/road-runner/blob/v1.0.1/road-runner/core/src/main/kotlin/com/acmerobotics/roadrunner/Builders.kt">Builderul din core 1.0.1</a></p>
$lesson$),
  (999545, $lesson$<h2>Mini-lab pe robot</h2>$lesson$, $lesson$<h2>După 12 inci sau după o secundă?</h2>$lesson$, $lesson$
<h2>După 12 inci sau după o secundă?</h2>
<p>Imaginează-ți că vrei să ridici liftul după ce robotul a trecut de un obstacol. Dacă pornești acțiunea după o secundă, iar profilul mai lent ajunge la obstacol abia după 1,4 s, liftul pornește prea devreme. Când momentul depinde de traseu, un marker de deplasare urmărește distanța din plan. Când mecanismul are nevoie de o durată după o comandă, timpul este mărimea potrivită.</p>
<p>În Road Runner 1.0, <code>afterDisp(...)</code> exprimă un decalaj de deplasare după elementul anterior al builderului, într-o traiectorie, iar <code>afterTime(...)</code> exprimă un decalaj de timp. Un marker din plan nu confirmă prezența fizică a robotului în acel punct. Dacă mecanismul se poate lovi de obstacol, condiția de execuție trebuie să folosească și verificarea potrivită a poziției sau a senzorului.</p>
<p>Exercițiu: pe un drum de 24 in, robotul parcurge primii 6 in în 0,5 s și apoi următorii 6 in în 1 s. Calculează când trece de 12 in și ce ar face un marker pus la 1 s. Răspuns: trece la 1,5 s. La 1 s, markerul de timp ar porni înainte de punctul cerut.</p>
<p><a href="https://rr.brott.dev/docs/v1-0/migration/">Exemplele oficiale de markeri în Road Runner</a></p>
$lesson$),
  (999546, $lesson$<h2>3. Constraints pe segmente</h2>$lesson$, $lesson$<h2>De unde vine dreapta din Forward Ramp?</h2>$lesson$, $lesson$
<h2>De unde vine dreapta din Forward Ramp?</h2>
<p>La o comandă mică, șasiul abia se mișcă. Dacă vrei mai multă viteză, îi dai mai mulți volți. Imaginează-ți că scrii pe un grafic patru măsurări, cu viteza pe orizontală și tensiunea pe verticală. Datele reale formează un nor. Vrem o dreaptă care explică ansamblul punctelor și estimează comanda la o viteză între două măsurări.</p>
<p>Pentru o probă înainte unde accelerația are efect mic, scriem \(V_{\mathrm{pred}}=k_S+k_Vv\). \(k_S\) este intersecția cu axa tensiunii în modelul pe sensul pozitiv. \(k_V\) arată câți volți în plus cere fiecare unitate de viteză. Acea intersecție este extrapolată. Din ea singură nu afli exact tensiunea la care șasiul se desprinde din repaus.</p>
<h3>De ce pătrățim erorile?</h3>
<p>Pentru fiecare probă \(i\), reziduul este \(e_i=V_i-(b+mv_i)\). Dacă aduni reziduuri cu semne diferite, două erori mari se pot anula. Alegem să minimizăm \(J=\sum_i e_i^2\), unde \(m\) este panta și \(b\) interceptul. Derivând după \(b\) și egalând cu zero, rezultă \(b=\bar V-m\bar v\). Barele înseamnă medie. Deci dreapta trece prin centrul norului \((\bar v,\bar V)\). Derivata după \(m\) dă \(\sum_i v_i e_i=0\). Înlocuim expresia lui \(b\), grupăm termenii și obținem</p>
<p>\[m=\frac{\sum_i(v_i-\bar v)(V_i-\bar V)}{\sum_i(v_i-\bar v)^2}.\]</p>
<p>Numitorul măsoară cât de răspândite sunt vitezele. Dacă toate sunt identice, el este zero. Poți estima tensiunea la viteza aceea, însă măsurările nu îți spun cum se schimbă tensiunea când modifici viteza.</p>
<h3>Calcul complet pe patru puncte</h3>
<table><thead><tr><th>Viteză (in/s)</th><th>Tensiune (V)</th></tr></thead><tbody><tr><td>10</td><td>0,80</td></tr><tr><td>20</td><td>1,50</td></tr><tr><td>30</td><td>1,80</td></tr><tr><td>40</td><td>2,50</td></tr></tbody></table>
<p>Mediile sunt 25 in/s și 1,65 V. Produsele abaterilor, în ordine, sunt 12,75, 0,75, 0,75 și 12,75, cu suma 27. Suma pătratelor abaterilor vitezei este \(225+25+25+225=500\). Așadar \(k_V=27/500=0{,}054\) V per in/s și \(k_S=1{,}65-0{,}054\cdot25=0{,}30\) V. La 30 in/s modelul dă 1,92 V. Măsurarea a fost 1,80 V, deci acea probă are reziduul −0,12 V. În <a href="https://ftcprogrammingatlas.com/autonomy-lab.html#regresie">laboratorul de regresie</a> poți schimba panta și interceptul și poți vedea cât costă fiecare alegere.</p>
<h3>Ce arată graficul din Road Runner?</h3>
<p>În <code>rr:ftc:0.1.25</code>, Forward Ramp pregătește viteza encoderului în ticks/s pentru axa X și tensiunea estimată din nivelul de comandă și tensiunea bateriei pentru axa Y. Graficul publică panta ca <code>kV</code> și interceptul ca <code>kS</code>. Dacă un model în V per tick/s primește ulterior in/s, conversia pantei trebuie să folosească factorul măsurat în in/tick. Exemplul de mai sus folosește in/s pentru a face calculele ușor de citit.</p>
<p><code>kA</code> înmulțește accelerația. Un set de date cu accelerație apropiată de zero nu oferă informație suficientă ca să-i găsești valoarea. Ghidul RR 1.0 arată cum se rafinează <code>kS</code> și <code>kV</code> și se adaugă efectul lui <code>kA</code> cu <code>ManualFeedforwardTuner</code>. Exercițiu: dacă banda de reziduuri crește mereu la viteze mari, schimbarea lui <code>kS</code> mută dreapta cu aceeași valoare peste tot. Privește întâi dacă eroarea urmează panta, accelerația sau alt regim al mecanismului.</p>
<p><a href="https://rr.brott.dev/docs/v1-0/tuning/">Ghidul oficial de tuning</a> · <a href="https://github.com/acmerobotics/road-runner-ftc/blob/v0.1.25/web/tuning/common.ts">Codul regresiei din rr:ftc:0.1.25</a></p>
<h2>Ce se întâmplă la îmbinarea dintre două curbe?</h2>
<p>Așază două segmente astfel încât primul merge spre dreapta, iar al doilea în sus. Se întâlnesc în același punct, dar robotul ar trebui să schimbe instant direcția vitezei dacă traversează colțul cu viteză nenulă. Cu accelerație finită, trebuie să rotunjească trecerea sau să încetinească la zero.</p>
<table><thead><tr><th>Continuitate</th><th>Ce verifici la îmbinare</th></tr></thead><tbody><tr><td>\(C^0\)</td><td>Capetele coincid.</td></tr><tr><td>\(G^1\)</td><td>Vectorii tangenți nenuli au aceeași direcție și același sens. Lungimile lor pot diferi.</td></tr><tr><td>\(C^1\)</td><td>Derivata întâi are același vector din ambele părți în parametrizarea aleasă.</td></tr><tr><td>\(G^2\)</td><td>După parametrizarea prin lungimea de arc, direcția tangențială și curbura cu semn se potrivesc pentru curbe plane regulate.</td></tr><tr><td>\(C^2\)</td><td>Derivatele întâi și a doua se potrivesc în parametrizarea aleasă.</td></tr></tbody></table>
<p>De exemplu, un segment de la (0,0) la (4,0) are derivata \((4,0)\) în propriul parametru între 0 și 1. Următorul de la (4,0) la (10,0) are \((6,0)\). Este aceeași direcție, deci îmbinarea are \(G^1\). În acei parametri, derivatele diferă. Dacă numeri inci de-a lungul drumului, ambele derivate devin \((1,0)\). Asta explică de ce Road Runner reparametrizează după arc înainte să compare tangentele segmentelor.</p>
<p>Verifică și heading-ul. Două bucăți pot avea aceeași tangentă a centrului, dar robotul poate fi comandat să treacă brusc de la rotire la heading fix. Într-o traiectorie, accelerația tangentială vine din variația vitezei, iar cea normală din curbură. Schimbarea accelerației în timp se numește <em>jerk</em>. Un drum neted geometric poate fi parcurs cu un profil care comandă variații bruște ale accelerației.</p>
<p><a href="https://rr.brott.dev/docs/v1-0/guides/continuity/">Ghidul Road Runner despre continuitate</a> · <a href="https://ftcprogrammingatlas.com/node/999542">Lungimea de arc și curbura</a></p>
$lesson$),
  (999487, $lesson$<h2>Mini-lab / protocol de testare</h2>$lesson$, $lesson$<h2>Poți alege întâi răspunsul și abia după aceea câștigurile PI?</h2>$lesson$, $lesson$
<h2>Poți alege întâi răspunsul și abia după aceea câștigurile PI?</h2>
<p>Când dai o tensiune fixă unui flywheel, viteza urcă și apoi se așază. Aproximăm acest comportament prin \(T\dot\omega+\omega=gV\). \(\omega\) este viteza, \(V\) tensiunea, \(T\) constanta de timp și \(g\) câștigul la regim staționar. Când viteza s-a stabilizat, \(\dot\omega=0\), ceea ce dă \(\omega=gV\). Modelul presupune o zonă de lucru unde o aproximare liniară este rezonabilă.</p>
<p>Ținta constantă este \(r\). Dăm o comandă nominală \(r/g\), apoi o corecție PI. Notăm eroarea \(e=r-\omega\) și starea integratorului \(z\), cu \(\dot z=e\). Comanda completă este \(V=r/g+k_Pe+k_Iz\). Partea \(r/g\) susține ținta ideală, iar PI reacționează la abatere. Punem expresia tensiunii în model și folosim \(\omega=r-e\).</p>
<p>\[T\dot e+(1+gk_P)e+gk_Iz=0.\]</p>
<p>Derivăm în timp ca să înlocuim \(\dot z\) cu \(e\). Obținem \(T\ddot e+(1+gk_P)\dot e+gk_Ie=0\). Încercăm \(e(t)=e^{pt}\), deoarece derivata lui este tot o exponențială, înmulțită cu \(p\). Factorizând \(e^{pt}\), rămâne polinomul caracteristic</p>
<p>\[Tp^2+(1+gk_P)p+gk_I=0.\]</p>
<p>În exemplul ideal, să zicem că vrem modurile \(e^{-2t}\) și \(e^{-4t}\). Alegem rădăcinile −2 și −4 pe secundă, adică polinomul \(T(p+2)(p+4)\). Pentru \(T=0{,}5\,\mathrm s\) și \(g=2\) unități de viteză pe volt, potrivirea coeficienților dă \(1+2k_P=3\) și \(2k_I=4\). Rezultă \(k_P=1\), \(k_I=2\), în unitățile modelului. Asta înseamnă <strong>pole placement</strong>. Pleci de la modurile de răspuns dorite și găsești câștigurile care așază rădăcinile acolo. Variază rădăcinile și refă egalările ca exercițiu.</p>
<p>Polii spun cum se sting modurile naturale ale erorii, în ipotezele modelului. Ponderea fiecărui mod depinde de condițiile inițiale și de felul în care intră referința și perturbațiile. Tensiunea limitată, întârzierea, perioada de eșantionare și lansarea unei bile pot schimba răspunsul real. Câștigurile de aici sunt pentru un PI continuu care comandă volți. API-ul <code>DcMotorEx.setPIDFCoefficients</code> folosește convenția motorului și a controlerului FTC. Verifică mai întâi modelul și unitățile, apoi transferul în codul digital.</p>
<p>Vezi cum se estimează constanta de timp din măsurări la <a href="https://ftcprogrammingatlas.com/node/999543">Pedro AutoTune</a>. Aceeași formă exponențială apare în ambele modele de ordinul întâi.</p>
$lesson$);

do $publish$
declare
  item record;
  actual_count integer;
begin
  for item in select * from autonomy_lessons loop
    if (select count(*) from public.atlas_nodes n
        where n.project_id = 'ftc-main' and n.id = item.node_id
          and n.content_format = 'html'
          and (strpos(n.content, item.marker) > 0 or cardinality(string_to_array(n.content, item.anchor)) = 2)) <> 1
       or (select count(*) from public.atlas_team_nodes t
        where t.project_id = 'ftc-main' and t.team_id = 1 and t.source_public_node_id = item.node_id
          and t.content_format = 'html'
          and (strpos(t.content, item.marker) > 0 or cardinality(string_to_array(t.content, item.anchor)) = 2)) <> 1 then
      raise exception 'Cannot locate the autonomy lesson insertion point for node %', item.node_id;
    end if;
  end loop;

  update public.atlas_nodes n
  set content = replace(n.content, a.anchor, a.section || a.anchor), updated_at = now()
  from autonomy_lessons a
  where n.project_id = 'ftc-main' and n.id = a.node_id and strpos(n.content, a.marker) = 0;

  update public.atlas_team_nodes n
  set content = replace(n.content, a.anchor, a.section || a.anchor), updated_at = now()
  from autonomy_lessons a
  where n.project_id = 'ftc-main' and n.team_id = 1 and n.source_public_node_id = a.node_id
    and strpos(n.content, a.marker) = 0;

  select count(*) into actual_count
  from autonomy_lessons a
  join public.atlas_nodes g on g.id = a.node_id and g.project_id = 'ftc-main'
  join public.atlas_team_nodes t on t.source_public_node_id = g.id and t.project_id = g.project_id and t.team_id = 1
  where strpos(g.content, a.marker) > 0 and strpos(t.content, a.marker) > 0;
  if actual_count <> (select count(*) from autonomy_lessons) then
    raise exception 'Autonomy lesson verification failed: % pairs updated', actual_count;
  end if;
end
$publish$;

commit;

begin;
do $guard$ begin
if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999484) is distinct from 'eb5dda5747f3bb6655c55f8e19d562a1' then raise exception 'Dashboard source changed'; end if;
if (select position($oldfv$<section data-field-view-module="FV-DRAW-01" data-field-view-status="ro-source-checked-device-validation-pending" id="field-drawing-seasonal-backgrounds">
<h2>Field View: desenarea robotului și alegerea terenului de sezon</h2>
<p><strong>Nivel:</strong> după TelemetryPacket și @Config. <strong>Obiectiv:</strong> construiești o scenă cu fundal, grilă, traseu, țintă și robot, apoi schimbi numai imaginea terenului. Exemplul folosește API-urile din FTC Dashboard <strong>0.6.0</strong>, verificate în sursa tag-ului; compilarea într-un proiect FTC și testul pe Control Hub rămân de executat. Exemplele sunt date sintetice, nu rezultate de localizare.</p>
<p>În Field View, „drawer” este de obicei numele unei clase ajutătoare din proiectul unei echipe. Obiectul grafic oferit de Dashboard este <code>Canvas</code>, obținut din <code>packet.fieldOverlay()</code>. Poți scrie propriul drawer pentru a reutiliza desenarea. Canvas înregistrează operații; packet-ul este trimis browserului. Pentru a vedea robotul mișcându-se, trebuie să-i furnizezi un pose actualizat. Fundalul singur nu știe unde se află robotul.</p>
<h3>1. Prima scenă: un punct și direcția înainte</h3>
<p>Construiește mai întâi o scenă controlată. Desenează cercul la origine, apoi mută-l la x=24, y=12. Direcția din exemplu este axa locală +x a robotului. O linie de la centru la un punct din față arată heading-ul. Trimite împreună valori numerice cu unități: dacă desenul pare greșit, poți verifica numerele care l-au produs.</p>
<pre><code class="language-java">TelemetryPacket packet = new TelemetryPacket();
packet.fieldOverlay()
        .setFill("#FFAB00").fillCircle(24, 12, 2)
        .setStroke("#00C853").setStrokeWidth(1)
        .strokeLine(24, 12, 34, 12);
packet.put("x_in", 24);
packet.put("y_in", 12);
FtcDashboard.getInstance().sendTelemetryPacket(packet);</code></pre>
<p>Fragmentul presupune importurile Dashboard. În exemplul complet de mai jos sunt incluse. Metodele <code>fillCircle</code> și <code>strokeLine</code> folosesc coordonatele scenei; culoarea și grosimea se aplică operațiilor următoare. Nu pune o imagine opacă după robot, fiindcă îl poate acoperi. Ordinea utilizată aici este fundal, grilă, traseu, țintă, robot.</p>
<h3>2. Două cadre de coordonate care trebuie deosebite</h3>
<p>Folosește următoarea convenție pentru laborator: o scenă pătrată nominală de 144 inches, axa x spre dreapta și y în sus. Formele folosesc un cadru centrat. În varianta simplă, imaginea și grila folosesc cadrul paginii: originea sus-stânga, x spre dreapta, y în jos. De aceea imaginea începe la (0,0), deși robotul desenat la (0,0) apare în centru. <a href="https://acmerobotics.github.io/ftc-dashboard/fieldview.html">Documentația Field View</a> descrie aceste cadre și orientarea față de teren.</p>
<table><thead><tr><th>Reper</th><th>Forme: field (x,y)</th><th>Imagine: page (u,v)</th></tr></thead><tbody>
<tr><td>Centru</td><td>(0,0)</td><td>(72,72)</td></tr>
<tr><td>Stânga-sus</td><td>(−72,72)</td><td>(0,0)</td></tr>
<tr><td>Dreapta-jos</td><td>(72,−72)</td><td>(144,144)</td></tr>
<tr><td>Punct asimetric</td><td>(24,−12)</td><td>(96,84)</td></tr>
</tbody></table>
<p>În această convenție, <code>u=x+72</code> și <code>v=72-y</code>; invers, <code>x=u-72</code>, <code>y=72-v</code>. Pentru o imagine W×H pixeli care acoperă exact scena, marginile continue sunt <code>px=W*u/144</code> și <code>py=H*v/144</code>. Un pixel nu este un inch. Nu trimite coordonate în pixeli la metoda de desenare a robotului.</p>
<p>Pentru un localizator cu origine în colțul stânga-jos și axe aliniate, pe un pătrat de 144 inches, conversia ar fi <code>xD=xL-72</code>, <code>yD=yL-72</code>. Este o ipoteză de lucru, nu o regulă universală Pedro sau Road Runner. Verifică versiunea, configurația, unitățile și orientarea localizatorului. Dacă adaptorul bibliotecii a convertit deja coordonatele, încă o scădere cu 72 deplasează desenul din nou. Nu schimba pose-ul folosit de control doar pentru a corecta o reprezentare.</p>
<h3>3. Cum înlocuiești DECODE cu BIOBUZZ sau cu alt teren</h3>
<p>Sursa <a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.6.0/DashboardCore/src/main/java/com/acmerobotics/dashboard/telemetry/TelemetryPacket.java">TelemetryPacket din 0.6.0</a> include DECODE în desenarea implicită. Poți furniza propriul fundal în packet. Nu trebuie să modifici biblioteca pentru acest exemplu.</p>
<ol>
<li>Alege o sursă din catalog. Pentru BIOBUZZ pornește de la <a href="https://ftc-resources.firstinspires.org/ftc/archive/2027/field">Playing Field Resources FIRST</a>, unde sunt listate CAD Onshape și STEP. Aici nu este confirmat un PNG top-down gata de încărcat.</li>
<li>Pregătește o vedere ortografică de sus, fără perspectivă. Orientează-o după reperele terenului. Decupează aceeași suprafață pe care o reprezinți numeric; marginile cu spectatori, titluri sau stațiile de alianță nu trebuie întinse peste saltea.</li>
<li>Exportă un fișier pătrat. 1024×1024 este un punct de pornire practic, nu o cerință oficială. Păstrează detalii lizibile și verifică dimensiunea fișierului. Un render 3D oblic nu devine top-down prin simpla schimbare a raportului de aspect.</li>
<li>Salvează fișierul în <code>TeamCode/src/main/assets/images/biobuzz.png</code>. Directorul assets este sub main, separat de java și res.</li>
<li>Construiește și instalează aplicația Robot Controller actualizată. Verifică imaginea direct la <code>http://192.168.43.1:8080/images/biobuzz.png</code> pentru configurația obișnuită Control Hub; folosește hostul propriei conexiuni dacă diferă.</li>
<li>Creează <code>new TelemetryPacket(false)</code>, apoi desenează imaginea și elementele scenei în acel packet.</li>
</ol>
<pre><code class="language-java">TelemetryPacket packet = new TelemetryPacket(false);
packet.fieldOverlay()
        .setAlpha(0.5)
        .drawImage("/images/biobuzz.png", 0, 0, 144, 144)
        .setAlpha(1.0)
        .drawGrid(0, 0, 144, 144, 7, 7);</code></pre>
<p>În apelul imaginii, primele două numere fixează colțul, iar ultimele două dimensiunea desenată în inches de scenă. Șapte linii pe fiecare direcție formează șase intervale. Valoarea 144 descrie scena nominală Dashboard din acest exemplu; nu certifică dimensiunile măsurate ale oricărui teren.</p>
<p>Calea Android Studio și ruta HTTP sunt lucruri distincte. Un path de Windows, un fișier de pe laptop sau <code>/assets/images/...</code> nu înlocuiește ruta <code>/images/...</code>. Asset-ul împachetat este servit de robot; browserul nu are nevoie să descarce imaginea de pe GitHub la fiecare pornire. Folosește nume și extensii identice, inclusiv majusculele.</p>
<p><code>false</code> se aplică packet-ului creat. Un alt producător care trimite packet-uri implicite poate introduce din nou desenarea implicită. Centralizează scena într-un producător vizual și investighează separat traficul suplimentar din MultipleTelemetry. Schimbarea fundalului nu actualizează harta AprilTag, regulile jocului, traseele sau calibrarea odometriei.</p>
<h3>4. Un drawer reutilizabil pentru conturul robotului</h3>
<p>Clasa următoare acceptă x/y în inches, heading în radiani și dimensiuni ale conturului. Originea desenului este centrul dreptunghiului. Dacă originea reală a localizatorului este în alt punct, transformă offset-ul în mod explicit înainte de apel. Nu ascunde această diferență schimbând imaginea.</p>
<pre><code class="language-java">package org.firstinspires.ftc.teamcode;

import com.acmerobotics.dashboard.canvas.Canvas;

/** Drawing only. Inputs: Dashboard field inches, radians, robot +x forward. */
public final class FieldDrawing {
    private FieldDrawing() { }

    public static void robot(Canvas c, double x, double y, double heading,
                             double length, double width) {
        double[] lx = {length / 2, length / 2, -length / 2, -length / 2};
        double[] ly = {width / 2, -width / 2, -width / 2, width / 2};
        double[] gx = new double[4];
        double[] gy = new double[4];
        double cos = Math.cos(heading);
        double sin = Math.sin(heading);
        for (int i = 0; i &lt; 4; i++) {
            gx[i] = x + lx[i] * cos - ly[i] * sin;
            gy[i] = y + lx[i] * sin + ly[i] * cos;
        }
        c.setAlpha(1.0).setStroke("#00C853").setStrokeWidth(1);
        c.strokePolygon(gx, gy);
        c.strokeLine(x, y, x + length / 2 * cos, y + length / 2 * sin);
    }
}
</code></pre>
<p>Fiecare colț local (a,b) este rotit și translatat: <code>gx=x+a*cos(h)-b*sin(h)</code>, <code>gy=y+a*sin(h)+b*cos(h)</code>. La heading zero, fața este spre +x; la 90° este spre +y. Conturul de 18×16 din laborator este ilustrativ. În proiectul real folosește dimensiunile și originea robotului tău. O linie pentru direcție este suficientă pentru a detecta o confuzie grade/radiani.</p>
<p>Pentru puncte folosește cercuri; pentru o listă de puncte ordonate, <code>strokePolyline(xs,ys)</code>; pentru un contur închis, <code>strokePolygon(xs,ys)</code>. Cele două tablouri trebuie să aibă punctele corespunzătoare. O polilinie leagă eșantioane și nu calculează automat o curbă Bézier sau o traiectorie executabilă. Poziția țintă, pose-ul estimat și istoricul pot avea culori diferite, explicate într-o legendă.</p>
<h3>5. Exemplu complet: selector de teren și pose sintetic</h3>
<p>Copiază cele două fișiere Java în pachetul indicat sau adaptează declarația package. <a href="https://github.com/KiyamaPaD/FTC-Programming-Atlas/tree/main/docs/field-view">Fișierele sursă și catalogul</a> sunt disponibile în repository. Exemplul nu citește senzori și nu comandă motoare. Rata de publicare aleasă este aproximativ 10 Hz; scheduling-ul folosește diferențe nanoTime fără sleep în loop. Într-un robot real rulezi controlul la fiecare ciclu și limitezi numai blocul de vizualizare.</p>
<pre><code class="language-java">package org.firstinspires.ftc.teamcode;

import com.acmerobotics.dashboard.FtcDashboard;
import com.acmerobotics.dashboard.canvas.Canvas;
import com.acmerobotics.dashboard.config.Config;
import com.acmerobotics.dashboard.telemetry.TelemetryPacket;
import com.qualcomm.robotcore.eventloop.opmode.OpMode;
import com.qualcomm.robotcore.eventloop.opmode.TeleOp;

/** Synthetic demonstration; no hardware is read or commanded. Dashboard 0.6.0 API. */
@Config
@TeleOp(name = "Atlas Field Drawing", group = "Atlas")
public class AtlasFieldDrawing extends OpMode {
    // 0 grid, 1 BIOBUZZ, 2 DECODE, 3 ITD, 4 CENTERSTAGE, 5 POWERPLAY,
    // 6 FREIGHT FRENZY, 7 ULTIMATE GOAL, 8 SKYSTONE, 9 custom.
    public static volatile int FIELD_INDEX = 0;
    public static volatile double X_IN = 0;
    public static volatile double Y_IN = 0;
    public static volatile double HEADING_DEG = 0;

    private static final String[] IMAGES = {
        "", "biobuzz.png", "decode.webp", "into-the-deep.png",
        "centerstage.webp", "powerplay.png", "freight-frenzy.png",
        "ultimate-goal.jpg", "skystone.png", "custom.png"
    };
    private long lastSendNs;
    private boolean sent;

    @Override public void init() {
        sent = false;
        telemetry.addLine("Synthetic pose only. Add chosen images to assets/images.");
        telemetry.update();
    }

    @Override public void loop() {
        long now = System.nanoTime();
        if (sent &amp;&amp; now - lastSendNs &lt; 100_000_000L) return;
        sent = true;
        lastSendNs = now;

        int requested = FIELD_INDEX;
        int selected = requested &gt;= 0 &amp;&amp; requested &lt; IMAGES.length ? requested : 0;
        double x = X_IN;
        double y = Y_IN;
        double headingDeg = HEADING_DEG;
        boolean valid = Double.isFinite(x) &amp;&amp; Double.isFinite(y)
                &amp;&amp; Double.isFinite(headingDeg)
                &amp;&amp; Math.abs(x) &lt;= 72 &amp;&amp; Math.abs(y) &lt;= 72;
        TelemetryPacket packet = new TelemetryPacket(false);
        Canvas c = packet.fieldOverlay();
        if (selected != 0) {
            c.setAlpha(0.5).drawImage("/images/" + IMAGES[selected], 0, 0, 144, 144);
        }
        c.setAlpha(1.0).setStroke("#808080").setStrokeWidth(1);
        c.drawGrid(0, 0, 144, 144, 7, 7);
        c.setStroke("#448AFF").strokePolyline(
                new double[] {-48, -12, 24}, new double[] {-24, 24, 12});
        c.setFill("#FFAB00").fillCircle(24, 12, 2);
        if (valid) FieldDrawing.robot(c, x, y, Math.toRadians(headingDeg), 18, 16);
        packet.put("source", "synthetic pose; no localizer");
        packet.put("field_index_requested", requested);
        packet.put("field_index_used", selected);
        packet.put("pose_valid", valid);
        packet.put("x_in", x);
        packet.put("y_in", y);
        packet.put("heading_deg", headingDeg);
        FtcDashboard.getInstance().sendTelemetryPacket(packet);
    }
}
</code></pre>
<table><thead><tr><th>FIELD_INDEX</th><th>Fundal / fișier local</th></tr></thead><tbody>
<tr><td>0</td><td>Grilă, fără imagine</td></tr>
<tr><td>1</td><td>BIOBUZZ: biobuzz.png, pregătit separat din sursă</td></tr>
<tr><td>2</td><td>DECODE: decode.webp</td></tr>
<tr><td>3</td><td>INTO THE DEEP: into-the-deep.png</td></tr>
<tr><td>4</td><td>CENTERSTAGE: centerstage.webp</td></tr>
<tr><td>5</td><td>POWERPLAY: powerplay.png</td></tr>
<tr><td>6</td><td>FREIGHT FRENZY: freight-frenzy.png</td></tr>
<tr><td>7</td><td>ULTIMATE GOAL: ultimate-goal.jpg</td></tr>
<tr><td>8</td><td>SKYSTONE: skystone.png</td></tr>
<tr><td>9</td><td>Orice sezon / teren propriu: custom.png</td></tr>
</tbody></table>
<p>Descarcă numai imaginile pe care le folosești și redenumește-le conform tabelului. Fișierele nu sunt incluse automat în exemplul Java. Un index invalid alege explicit grila; un index valid cu fișier lipsă nu are detecție HTTP automată în Java. Pentru acest caz revino manual la 0 și verifică ruta. FIELD_INDEX alege doar fundalul, nu mută pose-ul. Valorile finite și poziția în intervalul demonstrativ sunt verificate înainte de desenarea robotului; acestea nu reprezintă limite de siguranță pentru control.</p>
<h3>6. Catalog de surse pentru sezoane</h3>
<p>Verificat la 18 decembrie 2026. „Fișier” deschide asset-ul identificat în repository; „Raw” duce la conținutul imaginii. Existența fișierului este verificată în inventarul sursei, dar crop-ul, orientarea și calibrarea pentru robotul tău rămân de validat. Sufixul „official” din unele nume upstream nu înseamnă certificare geometrică suplimentară de către Atlas.</p>
<table><thead><tr><th>Sezon</th><th>Joc</th><th>Surse</th><th>Disponibilitate</th></tr></thead><tbody>
<tr><td>2026–2027</td><td>BIOBUZZ</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2027">FIRST — sezon</a></td><td>CAD oficial; export top-down de pregătit</td></tr>
<tr><td>2025–2026</td><td>DECODE</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2026">FIRST — sezon</a> · <a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.6.0/client/public/decode.webp">fișier</a> · <a href="https://raw.githubusercontent.com/acmerobotics/ftc-dashboard/v0.6.0/client/public/decode.webp">Raw</a></td><td>Fișier raster identificat; verifică orientarea și crop-ul</td></tr>
<tr><td>2024–2025</td><td>INTO THE DEEP</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2025">FIRST — sezon</a> · <a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.4.17/client/public/into-the-deep.png">fișier</a> · <a href="https://raw.githubusercontent.com/acmerobotics/ftc-dashboard/v0.4.17/client/public/into-the-deep.png">Raw</a></td><td>Fișier raster identificat; verifică orientarea și crop-ul</td></tr>
<tr><td>2023–2024</td><td>CENTERSTAGE</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2024">FIRST — sezon</a> · <a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.4.17/client/public/centerstage.webp">fișier</a> · <a href="https://raw.githubusercontent.com/acmerobotics/ftc-dashboard/v0.4.17/client/public/centerstage.webp">Raw</a></td><td>Fișier raster identificat; verifică orientarea și crop-ul</td></tr>
<tr><td>2022–2023</td><td>POWERPLAY</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2023">FIRST — sezon</a> · <a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.4.17/client/public/powerplay.png">fișier</a> · <a href="https://raw.githubusercontent.com/acmerobotics/ftc-dashboard/v0.4.17/client/public/powerplay.png">Raw</a></td><td>Fișier raster identificat; verifică orientarea și crop-ul</td></tr>
<tr><td>2021–2022</td><td>FREIGHT FRENZY</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2022">FIRST — sezon</a> · <a href="https://github.com/NoahBres/MeepMeep/blob/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2021-freightfrenzy/field-2021-official.png">fișier</a> · <a href="https://raw.githubusercontent.com/NoahBres/MeepMeep/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2021-freightfrenzy/field-2021-official.png">Raw</a></td><td>Fișier raster identificat; verifică orientarea și crop-ul</td></tr>
<tr><td>2020–2021</td><td>ULTIMATE GOAL</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2021">FIRST — sezon</a> · <a href="https://github.com/NoahBres/MeepMeep/blob/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2020-ultimategoal/field-2020-innov8rz-dark.jpg">fișier</a> · <a href="https://raw.githubusercontent.com/NoahBres/MeepMeep/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2020-ultimategoal/field-2020-innov8rz-dark.jpg">Raw</a></td><td>Fișier raster identificat; verifică orientarea și crop-ul</td></tr>
<tr><td>2019–2020</td><td>SKYSTONE</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2020">FIRST — sezon</a> · <a href="https://github.com/NoahBres/MeepMeep/blob/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2019-skystone/field-2019-skystone-official.png">fișier</a> · <a href="https://raw.githubusercontent.com/NoahBres/MeepMeep/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2019-skystone/field-2019-skystone-official.png">Raw</a></td><td>Fișier raster identificat; verifică orientarea și crop-ul</td></tr>
<tr><td>2018–2019</td><td>ROVER RUCKUS</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2019">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2017–2018</td><td>RELIC RECOVERY</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2018">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2016–2017</td><td>VELOCITY VORTEX</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2017">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2015–2016</td><td>RES-Q</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2016">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2014–2015</td><td>CASCADE EFFECT</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2015">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2013–2014</td><td>BLOCK PARTY!</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2014">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2012–2013</td><td>RING IT UP!</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2013">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2011–2012</td><td>BOWLED OVER!</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2012">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2010–2011</td><td>GET OVER IT!</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2011">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2009–2010</td><td>HOT SHOT!</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2010">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2008–2009</td><td>FACE OFF!</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2009">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2007–2008</td><td>QUAD QUANDARY</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2008">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2006–2007</td><td>HANGIN'-A-ROUND</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2007">FIRST — sezon</a></td><td>Pagină de arhivă fără resurse de joc listate</td></tr>
<tr><td>2005–2006</td><td>HALF-PIPE HUSTLE</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2006">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
</tbody></table>
<p>Asset-urile DECODE, INTO THE DEEP, CENTERSTAGE și POWERPLAY sunt legate de tag-uri Dashboard identificate. Pentru SKYSTONE, ULTIMATE GOAL și FREIGHT FRENZY folosim linkuri la un commit al arhivei MeepMeep a autorului. Repository-ul NoahBres anunță mutarea proiectului; aceste linkuri sunt referințe istorice de fișiere, nu instrucțiuni de instalare a versiunii vechi. Nu retrograda Dashboard ca să obții un fundal.</p>
<p>Pentru sezoanele fără raster confirmat, linkul conduce la arhiva FIRST a sezonului, nu la o imagine presupusă. Caută Game and Season Materials, manualul și resursele de teren disponibile. O diagramă poate conține cote și margini care cer pregătire; pentru 2006–2007 pagina verificată nu listează materiale de joc. <a href="https://ftc-resources.firstinspires.org/ftc/archive">Indexul oficial complet</a> rămâne punctul de pornire pentru resurse suplimentare.</p>
<p>Catalogul oferă linkuri, fără a republica imaginile. Verifică termenii sursei și atribuirea autorilor înainte de redistribuire. O licență pentru cod nu dovedește automat aceleași drepturi pentru fiecare asset de joc. În fișa terenului notează sursa, versiunea, data descărcării, autorul, crop-ul, orientarea și suprafața mapată. Păstrează originalul separat de copia pregătită.</p>
<h3>7. Laborator: de la grilă la terenul ales</h3>
<ol>
<li>Pornește cu FIELD_INDEX=0. Confirmă că vezi grila, polilinia albastră, ținta galbenă și robotul verde în centru.</li>
<li>Setează X_IN=24, Y_IN=−12, HEADING_DEG=0. Fața trebuie să arate spre dreapta în convenția laboratorului. La 90° trebuie să arate în sus. Verifică și 180° și 270°.</li>
<li>Testează centru și colțurile cu cercuri de reper. Un robot centrat chiar pe margine va ieși parțial din teren, deoarece are dimensiuni; aceasta nu este automat o eroare de coordonate.</li>
<li>Adaugă o imagine, verifică ruta HTTP direct și selectează indexul ei. Confirmă că obiectele desenate nu se deplasează când schimbi numai fundalul.</li>
<li>Alege trei repere asimetrice și necoliniare din teren. Compară cu imaginea; o grilă simetrică poate ascunde o rotație sau oglindire. Revizuiește orientarea exportului dacă reperele nu corespund.</li>
<li>Abia după verificarea scenei sintetice înlocuiește valorile X/Y/heading cu un snapshot al localizatorului. Actualizează localizatorul conform contractului bibliotecii, o singură dată pe ciclu dacă așa cere integrarea. Adaugă unitățile și timpul probei.</li>
</ol>
<p>În raport separă observațiile: „imaginea s-a încărcat”, „reperele grafice sunt aliniate” și „localizarea urmărește robotul real” sunt trei verificări diferite. O simulare reușită nu demonstrează precizia odometriei. Pentru istoric folosește un buffer limitat și o politică de eșantionare; nu adăuga puncte într-o listă fără limită.</p>
<h3>8. Depanare după dovezi</h3>
<table><thead><tr><th>Simptom</th><th>Test</th><th>Acțiune</th></tr></thead><tbody>
<tr><td>Rămâne DECODE</td><td>Rulează doar exemplul și caută packet-uri create fără false</td><td>Verifică build-ul instalat și producătorii vizuali</td></tr>
<tr><td>Imagine lipsă</td><td>Deschide /images/numele-exact.ext și verifică statusul în Network</td><td>Corectează ruta, majusculele, împachetarea și deploy-ul</td></tr>
<tr><td>Imagine veche după înlocuire</td><td>Compară fișierul servit cu originalul și build-ul</td><td>Folosește un nume nou sau reîncărcare fără cache după ce ai confirmat deploy-ul</td></tr>
<tr><td>Robot deplasat constant</td><td>Testează pose sintetic și inventariază conversiile</td><td>Aplică adaptorul de cadru o singură dată</td></tr>
<tr><td>Poziție corectă, orientare greșită</td><td>Testează heading cardinal și reper asimetric</td><td>Verifică radianii, axa înainte, rotația și reflexia</td></tr>
<tr><td>Fundal întins / repere nealiniate</td><td>Inspectează crop-ul și modul ortografic</td><td>Reexportă aceeași suprafață pătrată, fără margini exterioare</td></tr>
<tr><td>Desenul îngheață</td><td>Compară timestamp-ul și numerele pose-ului</td><td>Separă blocarea sursei de date de lipsa transmiterii</td></tr>
</tbody></table>
<p>Nu modifica firmware-ul sau calibrarea odometriei pentru un 404 al imaginii. Dacă datele sintetice funcționează, iar pose-ul real nu, continuă diagnosticul în adaptor/localizator. Pentru o problemă de performanță măsoară timpul buclei cu și fără vizualizare; numărul ales de 10 Hz nu reprezintă un benchmark hardware.</p>
<h3>9. Verificare de înțelegere</h3>
<details><summary>De ce folosim (0,0) pentru imagine și tot (0,0) pentru robotul din centru?</summary><p>Metodele din exemplu au cadre implicite diferite: imaginea folosește page frame, conturul field frame. Valorile egale nu indică aceeași poziție fizică între cadre.</p></details>
<details><summary>Dacă aleg BIOBUZZ în Config, am actualizat și harta AprilTag?</summary><p>Nu. Indexul schimbă calea imaginii. Harta de tag-uri și localizarea au configurații și surse separate.</p></details>
<details><summary>Pot folosi pentru toate sezoanele o fotografie făcută din tribune?</summary><p>Perspectiva și porțiunile ascunse fac maparea geometrică dificilă. Alege un raster top-down verificat sau exportă ortografic CAD-ul; testează reperele înainte de integrare.</p></details>
<h3>Surse și limitele validării</h3>
<ul>
<li><a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.6.0/DashboardCore/src/main/java/com/acmerobotics/dashboard/canvas/Canvas.java">Canvas.java, Dashboard 0.6.0 — semnăturile operațiilor folosite</a></li>
<li><a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.6.0/DashboardCore/src/main/java/com/acmerobotics/dashboard/telemetry/TelemetryPacket.java">TelemetryPacket.java, Dashboard 0.6.0 — fundal implicit și constructor</a></li>
<li><a href="https://acmerobotics.github.io/ftc-dashboard/fieldview.html">Field View — cadre, assets, imagini și grilă</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/archive/2027/field">FIRST BIOBUZZ — resurse de teren și CAD</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/archive">FIRST — arhiva sezoanelor</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999566">Continuare: cinematică și transformări de coordonate</a></li>
</ul>
<p><strong>Stare editorială:</strong> ghid RO și exemple cu API verificat în sursă; nu este o certificare de compilare Android sau de testare pe Control Hub. Traducerea EN a acestei extensii, capturile reale și integrarea completă cu localizatoare/vision rămân separate de acest laborator. Imaginile de sezon se procură separat din sursele catalogate.</p>
</section>$oldfv$ in content) from public.atlas_nodes where project_id='ftc-main' and id=999484)=0 then raise exception 'Field section not found'; end if;
end $guard$;
update public.atlas_nodes set content=replace(content,$oldfv$<section data-field-view-module="FV-DRAW-01" data-field-view-status="ro-source-checked-device-validation-pending" id="field-drawing-seasonal-backgrounds">
<h2>Field View: desenarea robotului și alegerea terenului de sezon</h2>
<p><strong>Nivel:</strong> după TelemetryPacket și @Config. <strong>Obiectiv:</strong> construiești o scenă cu fundal, grilă, traseu, țintă și robot, apoi schimbi numai imaginea terenului. Exemplul folosește API-urile din FTC Dashboard <strong>0.6.0</strong>, verificate în sursa tag-ului; compilarea într-un proiect FTC și testul pe Control Hub rămân de executat. Exemplele sunt date sintetice, nu rezultate de localizare.</p>
<p>În Field View, „drawer” este de obicei numele unei clase ajutătoare din proiectul unei echipe. Obiectul grafic oferit de Dashboard este <code>Canvas</code>, obținut din <code>packet.fieldOverlay()</code>. Poți scrie propriul drawer pentru a reutiliza desenarea. Canvas înregistrează operații; packet-ul este trimis browserului. Pentru a vedea robotul mișcându-se, trebuie să-i furnizezi un pose actualizat. Fundalul singur nu știe unde se află robotul.</p>
<h3>1. Prima scenă: un punct și direcția înainte</h3>
<p>Construiește mai întâi o scenă controlată. Desenează cercul la origine, apoi mută-l la x=24, y=12. Direcția din exemplu este axa locală +x a robotului. O linie de la centru la un punct din față arată heading-ul. Trimite împreună valori numerice cu unități: dacă desenul pare greșit, poți verifica numerele care l-au produs.</p>
<pre><code class="language-java">TelemetryPacket packet = new TelemetryPacket();
packet.fieldOverlay()
        .setFill("#FFAB00").fillCircle(24, 12, 2)
        .setStroke("#00C853").setStrokeWidth(1)
        .strokeLine(24, 12, 34, 12);
packet.put("x_in", 24);
packet.put("y_in", 12);
FtcDashboard.getInstance().sendTelemetryPacket(packet);</code></pre>
<p>Fragmentul presupune importurile Dashboard. În exemplul complet de mai jos sunt incluse. Metodele <code>fillCircle</code> și <code>strokeLine</code> folosesc coordonatele scenei; culoarea și grosimea se aplică operațiilor următoare. Nu pune o imagine opacă după robot, fiindcă îl poate acoperi. Ordinea utilizată aici este fundal, grilă, traseu, țintă, robot.</p>
<h3>2. Două cadre de coordonate care trebuie deosebite</h3>
<p>Folosește următoarea convenție pentru laborator: o scenă pătrată nominală de 144 inches, axa x spre dreapta și y în sus. Formele folosesc un cadru centrat. În varianta simplă, imaginea și grila folosesc cadrul paginii: originea sus-stânga, x spre dreapta, y în jos. De aceea imaginea începe la (0,0), deși robotul desenat la (0,0) apare în centru. <a href="https://acmerobotics.github.io/ftc-dashboard/fieldview.html">Documentația Field View</a> descrie aceste cadre și orientarea față de teren.</p>
<table><thead><tr><th>Reper</th><th>Forme: field (x,y)</th><th>Imagine: page (u,v)</th></tr></thead><tbody>
<tr><td>Centru</td><td>(0,0)</td><td>(72,72)</td></tr>
<tr><td>Stânga-sus</td><td>(−72,72)</td><td>(0,0)</td></tr>
<tr><td>Dreapta-jos</td><td>(72,−72)</td><td>(144,144)</td></tr>
<tr><td>Punct asimetric</td><td>(24,−12)</td><td>(96,84)</td></tr>
</tbody></table>
<p>În această convenție, <code>u=x+72</code> și <code>v=72-y</code>; invers, <code>x=u-72</code>, <code>y=72-v</code>. Pentru o imagine W×H pixeli care acoperă exact scena, marginile continue sunt <code>px=W*u/144</code> și <code>py=H*v/144</code>. Un pixel nu este un inch. Nu trimite coordonate în pixeli la metoda de desenare a robotului.</p>
<p>Pentru un localizator cu origine în colțul stânga-jos și axe aliniate, pe un pătrat de 144 inches, conversia ar fi <code>xD=xL-72</code>, <code>yD=yL-72</code>. Este o ipoteză de lucru, nu o regulă universală Pedro sau Road Runner. Verifică versiunea, configurația, unitățile și orientarea localizatorului. Dacă adaptorul bibliotecii a convertit deja coordonatele, încă o scădere cu 72 deplasează desenul din nou. Nu schimba pose-ul folosit de control doar pentru a corecta o reprezentare.</p>
<h3>3. Cum înlocuiești DECODE cu BIOBUZZ sau cu alt teren</h3>
<p>Sursa <a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.6.0/DashboardCore/src/main/java/com/acmerobotics/dashboard/telemetry/TelemetryPacket.java">TelemetryPacket din 0.6.0</a> include DECODE în desenarea implicită. Poți furniza propriul fundal în packet. Nu trebuie să modifici biblioteca pentru acest exemplu.</p>
<ol>
<li>Alege o sursă din catalog. Pentru BIOBUZZ pornește de la <a href="https://ftc-resources.firstinspires.org/ftc/archive/2027/field">Playing Field Resources FIRST</a>, unde sunt listate CAD Onshape și STEP. Aici nu este confirmat un PNG top-down gata de încărcat.</li>
<li>Pregătește o vedere ortografică de sus, fără perspectivă. Orientează-o după reperele terenului. Decupează aceeași suprafață pe care o reprezinți numeric; marginile cu spectatori, titluri sau stațiile de alianță nu trebuie întinse peste saltea.</li>
<li>Exportă un fișier pătrat. 1024×1024 este un punct de pornire practic, nu o cerință oficială. Păstrează detalii lizibile și verifică dimensiunea fișierului. Un render 3D oblic nu devine top-down prin simpla schimbare a raportului de aspect.</li>
<li>Salvează fișierul în <code>TeamCode/src/main/assets/images/biobuzz.png</code>. Directorul assets este sub main, separat de java și res.</li>
<li>Construiește și instalează aplicația Robot Controller actualizată. Verifică imaginea direct la <code>http://192.168.43.1:8080/images/biobuzz.png</code> pentru configurația obișnuită Control Hub; folosește hostul propriei conexiuni dacă diferă.</li>
<li>Creează <code>new TelemetryPacket(false)</code>, apoi desenează imaginea și elementele scenei în acel packet.</li>
</ol>
<pre><code class="language-java">TelemetryPacket packet = new TelemetryPacket(false);
packet.fieldOverlay()
        .setAlpha(0.5)
        .drawImage("/images/biobuzz.png", 0, 0, 144, 144)
        .setAlpha(1.0)
        .drawGrid(0, 0, 144, 144, 7, 7);</code></pre>
<p>În apelul imaginii, primele două numere fixează colțul, iar ultimele două dimensiunea desenată în inches de scenă. Șapte linii pe fiecare direcție formează șase intervale. Valoarea 144 descrie scena nominală Dashboard din acest exemplu; nu certifică dimensiunile măsurate ale oricărui teren.</p>
<p>Calea Android Studio și ruta HTTP sunt lucruri distincte. Un path de Windows, un fișier de pe laptop sau <code>/assets/images/...</code> nu înlocuiește ruta <code>/images/...</code>. Asset-ul împachetat este servit de robot; browserul nu are nevoie să descarce imaginea de pe GitHub la fiecare pornire. Folosește nume și extensii identice, inclusiv majusculele.</p>
<p><code>false</code> se aplică packet-ului creat. Un alt producător care trimite packet-uri implicite poate introduce din nou desenarea implicită. Centralizează scena într-un producător vizual și investighează separat traficul suplimentar din MultipleTelemetry. Schimbarea fundalului nu actualizează harta AprilTag, regulile jocului, traseele sau calibrarea odometriei.</p>
<h3>4. Un drawer reutilizabil pentru conturul robotului</h3>
<p>Clasa următoare acceptă x/y în inches, heading în radiani și dimensiuni ale conturului. Originea desenului este centrul dreptunghiului. Dacă originea reală a localizatorului este în alt punct, transformă offset-ul în mod explicit înainte de apel. Nu ascunde această diferență schimbând imaginea.</p>
<pre><code class="language-java">package org.firstinspires.ftc.teamcode;

import com.acmerobotics.dashboard.canvas.Canvas;

/** Drawing only. Inputs: Dashboard field inches, radians, robot +x forward. */
public final class FieldDrawing {
    private FieldDrawing() { }

    public static void robot(Canvas c, double x, double y, double heading,
                             double length, double width) {
        double[] lx = {length / 2, length / 2, -length / 2, -length / 2};
        double[] ly = {width / 2, -width / 2, -width / 2, width / 2};
        double[] gx = new double[4];
        double[] gy = new double[4];
        double cos = Math.cos(heading);
        double sin = Math.sin(heading);
        for (int i = 0; i &lt; 4; i++) {
            gx[i] = x + lx[i] * cos - ly[i] * sin;
            gy[i] = y + lx[i] * sin + ly[i] * cos;
        }
        c.setAlpha(1.0).setStroke("#00C853").setStrokeWidth(1);
        c.strokePolygon(gx, gy);
        c.strokeLine(x, y, x + length / 2 * cos, y + length / 2 * sin);
    }
}
</code></pre>
<p>Fiecare colț local (a,b) este rotit și translatat: <code>gx=x+a*cos(h)-b*sin(h)</code>, <code>gy=y+a*sin(h)+b*cos(h)</code>. La heading zero, fața este spre +x; la 90° este spre +y. Conturul de 18×16 din laborator este ilustrativ. În proiectul real folosește dimensiunile și originea robotului tău. O linie pentru direcție este suficientă pentru a detecta o confuzie grade/radiani.</p>
<p>Pentru puncte folosește cercuri; pentru o listă de puncte ordonate, <code>strokePolyline(xs,ys)</code>; pentru un contur închis, <code>strokePolygon(xs,ys)</code>. Cele două tablouri trebuie să aibă punctele corespunzătoare. O polilinie leagă eșantioane și nu calculează automat o curbă Bézier sau o traiectorie executabilă. Poziția țintă, pose-ul estimat și istoricul pot avea culori diferite, explicate într-o legendă.</p>
<h3>5. Exemplu complet: selector de teren și pose sintetic</h3>
<p>Copiază cele două fișiere Java în pachetul indicat sau adaptează declarația package. <a href="https://github.com/KiyamaPaD/FTC-Programming-Atlas/tree/main/docs/field-view">Fișierele sursă și catalogul</a> sunt disponibile în repository. Exemplul nu citește senzori și nu comandă motoare. Rata de publicare aleasă este aproximativ 10 Hz; scheduling-ul folosește diferențe nanoTime fără sleep în loop. Într-un robot real rulezi controlul la fiecare ciclu și limitezi numai blocul de vizualizare.</p>
<pre><code class="language-java">package org.firstinspires.ftc.teamcode;

import com.acmerobotics.dashboard.FtcDashboard;
import com.acmerobotics.dashboard.canvas.Canvas;
import com.acmerobotics.dashboard.config.Config;
import com.acmerobotics.dashboard.telemetry.TelemetryPacket;
import com.qualcomm.robotcore.eventloop.opmode.OpMode;
import com.qualcomm.robotcore.eventloop.opmode.TeleOp;

/** Synthetic demonstration; no hardware is read or commanded. Dashboard 0.6.0 API. */
@Config
@TeleOp(name = "Atlas Field Drawing", group = "Atlas")
public class AtlasFieldDrawing extends OpMode {
    // 0 grid, 1 BIOBUZZ, 2 DECODE, 3 ITD, 4 CENTERSTAGE, 5 POWERPLAY,
    // 6 FREIGHT FRENZY, 7 ULTIMATE GOAL, 8 SKYSTONE, 9 custom.
    public static volatile int FIELD_INDEX = 0;
    public static volatile double X_IN = 0;
    public static volatile double Y_IN = 0;
    public static volatile double HEADING_DEG = 0;

    private static final String[] IMAGES = {
        "", "biobuzz.png", "decode.webp", "into-the-deep.png",
        "centerstage.webp", "powerplay.png", "freight-frenzy.png",
        "ultimate-goal.jpg", "skystone.png", "custom.png"
    };
    private long lastSendNs;
    private boolean sent;

    @Override public void init() {
        sent = false;
        telemetry.addLine("Synthetic pose only. Add chosen images to assets/images.");
        telemetry.update();
    }

    @Override public void loop() {
        long now = System.nanoTime();
        if (sent &amp;&amp; now - lastSendNs &lt; 100_000_000L) return;
        sent = true;
        lastSendNs = now;

        int requested = FIELD_INDEX;
        int selected = requested &gt;= 0 &amp;&amp; requested &lt; IMAGES.length ? requested : 0;
        double x = X_IN;
        double y = Y_IN;
        double headingDeg = HEADING_DEG;
        boolean valid = Double.isFinite(x) &amp;&amp; Double.isFinite(y)
                &amp;&amp; Double.isFinite(headingDeg)
                &amp;&amp; Math.abs(x) &lt;= 72 &amp;&amp; Math.abs(y) &lt;= 72;
        TelemetryPacket packet = new TelemetryPacket(false);
        Canvas c = packet.fieldOverlay();
        if (selected != 0) {
            c.setAlpha(0.5).drawImage("/images/" + IMAGES[selected], 0, 0, 144, 144);
        }
        c.setAlpha(1.0).setStroke("#808080").setStrokeWidth(1);
        c.drawGrid(0, 0, 144, 144, 7, 7);
        c.setStroke("#448AFF").strokePolyline(
                new double[] {-48, -12, 24}, new double[] {-24, 24, 12});
        c.setFill("#FFAB00").fillCircle(24, 12, 2);
        if (valid) FieldDrawing.robot(c, x, y, Math.toRadians(headingDeg), 18, 16);
        packet.put("source", "synthetic pose; no localizer");
        packet.put("field_index_requested", requested);
        packet.put("field_index_used", selected);
        packet.put("pose_valid", valid);
        packet.put("x_in", x);
        packet.put("y_in", y);
        packet.put("heading_deg", headingDeg);
        FtcDashboard.getInstance().sendTelemetryPacket(packet);
    }
}
</code></pre>
<table><thead><tr><th>FIELD_INDEX</th><th>Fundal / fișier local</th></tr></thead><tbody>
<tr><td>0</td><td>Grilă, fără imagine</td></tr>
<tr><td>1</td><td>BIOBUZZ: biobuzz.png, pregătit separat din sursă</td></tr>
<tr><td>2</td><td>DECODE: decode.webp</td></tr>
<tr><td>3</td><td>INTO THE DEEP: into-the-deep.png</td></tr>
<tr><td>4</td><td>CENTERSTAGE: centerstage.webp</td></tr>
<tr><td>5</td><td>POWERPLAY: powerplay.png</td></tr>
<tr><td>6</td><td>FREIGHT FRENZY: freight-frenzy.png</td></tr>
<tr><td>7</td><td>ULTIMATE GOAL: ultimate-goal.jpg</td></tr>
<tr><td>8</td><td>SKYSTONE: skystone.png</td></tr>
<tr><td>9</td><td>Orice sezon / teren propriu: custom.png</td></tr>
</tbody></table>
<p>Descarcă numai imaginile pe care le folosești și redenumește-le conform tabelului. Fișierele nu sunt incluse automat în exemplul Java. Un index invalid alege explicit grila; un index valid cu fișier lipsă nu are detecție HTTP automată în Java. Pentru acest caz revino manual la 0 și verifică ruta. FIELD_INDEX alege doar fundalul, nu mută pose-ul. Valorile finite și poziția în intervalul demonstrativ sunt verificate înainte de desenarea robotului; acestea nu reprezintă limite de siguranță pentru control.</p>
<h3>6. Catalog de surse pentru sezoane</h3>
<p>Verificat la 18 decembrie 2026. „Fișier” deschide asset-ul identificat în repository; „Raw” duce la conținutul imaginii. Existența fișierului este verificată în inventarul sursei, dar crop-ul, orientarea și calibrarea pentru robotul tău rămân de validat. Sufixul „official” din unele nume upstream nu înseamnă certificare geometrică suplimentară de către Atlas.</p>
<table><thead><tr><th>Sezon</th><th>Joc</th><th>Surse</th><th>Disponibilitate</th></tr></thead><tbody>
<tr><td>2026–2027</td><td>BIOBUZZ</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2027">FIRST — sezon</a></td><td>CAD oficial; export top-down de pregătit</td></tr>
<tr><td>2025–2026</td><td>DECODE</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2026">FIRST — sezon</a> · <a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.6.0/client/public/decode.webp">fișier</a> · <a href="https://raw.githubusercontent.com/acmerobotics/ftc-dashboard/v0.6.0/client/public/decode.webp">Raw</a></td><td>Fișier raster identificat; verifică orientarea și crop-ul</td></tr>
<tr><td>2024–2025</td><td>INTO THE DEEP</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2025">FIRST — sezon</a> · <a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.4.17/client/public/into-the-deep.png">fișier</a> · <a href="https://raw.githubusercontent.com/acmerobotics/ftc-dashboard/v0.4.17/client/public/into-the-deep.png">Raw</a></td><td>Fișier raster identificat; verifică orientarea și crop-ul</td></tr>
<tr><td>2023–2024</td><td>CENTERSTAGE</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2024">FIRST — sezon</a> · <a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.4.17/client/public/centerstage.webp">fișier</a> · <a href="https://raw.githubusercontent.com/acmerobotics/ftc-dashboard/v0.4.17/client/public/centerstage.webp">Raw</a></td><td>Fișier raster identificat; verifică orientarea și crop-ul</td></tr>
<tr><td>2022–2023</td><td>POWERPLAY</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2023">FIRST — sezon</a> · <a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.4.17/client/public/powerplay.png">fișier</a> · <a href="https://raw.githubusercontent.com/acmerobotics/ftc-dashboard/v0.4.17/client/public/powerplay.png">Raw</a></td><td>Fișier raster identificat; verifică orientarea și crop-ul</td></tr>
<tr><td>2021–2022</td><td>FREIGHT FRENZY</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2022">FIRST — sezon</a> · <a href="https://github.com/NoahBres/MeepMeep/blob/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2021-freightfrenzy/field-2021-official.png">fișier</a> · <a href="https://raw.githubusercontent.com/NoahBres/MeepMeep/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2021-freightfrenzy/field-2021-official.png">Raw</a></td><td>Fișier raster identificat; verifică orientarea și crop-ul</td></tr>
<tr><td>2020–2021</td><td>ULTIMATE GOAL</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2021">FIRST — sezon</a> · <a href="https://github.com/NoahBres/MeepMeep/blob/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2020-ultimategoal/field-2020-innov8rz-dark.jpg">fișier</a> · <a href="https://raw.githubusercontent.com/NoahBres/MeepMeep/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2020-ultimategoal/field-2020-innov8rz-dark.jpg">Raw</a></td><td>Fișier raster identificat; verifică orientarea și crop-ul</td></tr>
<tr><td>2019–2020</td><td>SKYSTONE</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2020">FIRST — sezon</a> · <a href="https://github.com/NoahBres/MeepMeep/blob/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2019-skystone/field-2019-skystone-official.png">fișier</a> · <a href="https://raw.githubusercontent.com/NoahBres/MeepMeep/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2019-skystone/field-2019-skystone-official.png">Raw</a></td><td>Fișier raster identificat; verifică orientarea și crop-ul</td></tr>
<tr><td>2018–2019</td><td>ROVER RUCKUS</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2019">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2017–2018</td><td>RELIC RECOVERY</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2018">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2016–2017</td><td>VELOCITY VORTEX</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2017">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2015–2016</td><td>RES-Q</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2016">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2014–2015</td><td>CASCADE EFFECT</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2015">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2013–2014</td><td>BLOCK PARTY!</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2014">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2012–2013</td><td>RING IT UP!</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2013">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2011–2012</td><td>BOWLED OVER!</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2012">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2010–2011</td><td>GET OVER IT!</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2011">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2009–2010</td><td>HOT SHOT!</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2010">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2008–2009</td><td>FACE OFF!</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2009">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2007–2008</td><td>QUAD QUANDARY</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2008">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
<tr><td>2006–2007</td><td>HANGIN'-A-ROUND</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2007">FIRST — sezon</a></td><td>Pagină de arhivă fără resurse de joc listate</td></tr>
<tr><td>2005–2006</td><td>HALF-PIPE HUSTLE</td><td><a href="https://ftc-resources.firstinspires.org/ftc/archive/2006">FIRST — sezon</a></td><td>Arhivă oficială; raster top-down neconfirmat</td></tr>
</tbody></table>
<p>Asset-urile DECODE, INTO THE DEEP, CENTERSTAGE și POWERPLAY sunt legate de tag-uri Dashboard identificate. Pentru SKYSTONE, ULTIMATE GOAL și FREIGHT FRENZY folosim linkuri la un commit al arhivei MeepMeep a autorului. Repository-ul NoahBres anunță mutarea proiectului; aceste linkuri sunt referințe istorice de fișiere, nu instrucțiuni de instalare a versiunii vechi. Nu retrograda Dashboard ca să obții un fundal.</p>
<p>Pentru sezoanele fără raster confirmat, linkul conduce la arhiva FIRST a sezonului, nu la o imagine presupusă. Caută Game and Season Materials, manualul și resursele de teren disponibile. O diagramă poate conține cote și margini care cer pregătire; pentru 2006–2007 pagina verificată nu listează materiale de joc. <a href="https://ftc-resources.firstinspires.org/ftc/archive">Indexul oficial complet</a> rămâne punctul de pornire pentru resurse suplimentare.</p>
<p>Catalogul oferă linkuri, fără a republica imaginile. Verifică termenii sursei și atribuirea autorilor înainte de redistribuire. O licență pentru cod nu dovedește automat aceleași drepturi pentru fiecare asset de joc. În fișa terenului notează sursa, versiunea, data descărcării, autorul, crop-ul, orientarea și suprafața mapată. Păstrează originalul separat de copia pregătită.</p>
<h3>7. Laborator: de la grilă la terenul ales</h3>
<ol>
<li>Pornește cu FIELD_INDEX=0. Confirmă că vezi grila, polilinia albastră, ținta galbenă și robotul verde în centru.</li>
<li>Setează X_IN=24, Y_IN=−12, HEADING_DEG=0. Fața trebuie să arate spre dreapta în convenția laboratorului. La 90° trebuie să arate în sus. Verifică și 180° și 270°.</li>
<li>Testează centru și colțurile cu cercuri de reper. Un robot centrat chiar pe margine va ieși parțial din teren, deoarece are dimensiuni; aceasta nu este automat o eroare de coordonate.</li>
<li>Adaugă o imagine, verifică ruta HTTP direct și selectează indexul ei. Confirmă că obiectele desenate nu se deplasează când schimbi numai fundalul.</li>
<li>Alege trei repere asimetrice și necoliniare din teren. Compară cu imaginea; o grilă simetrică poate ascunde o rotație sau oglindire. Revizuiește orientarea exportului dacă reperele nu corespund.</li>
<li>Abia după verificarea scenei sintetice înlocuiește valorile X/Y/heading cu un snapshot al localizatorului. Actualizează localizatorul conform contractului bibliotecii, o singură dată pe ciclu dacă așa cere integrarea. Adaugă unitățile și timpul probei.</li>
</ol>
<p>În raport separă observațiile: „imaginea s-a încărcat”, „reperele grafice sunt aliniate” și „localizarea urmărește robotul real” sunt trei verificări diferite. O simulare reușită nu demonstrează precizia odometriei. Pentru istoric folosește un buffer limitat și o politică de eșantionare; nu adăuga puncte într-o listă fără limită.</p>
<h3>8. Depanare după dovezi</h3>
<table><thead><tr><th>Simptom</th><th>Test</th><th>Acțiune</th></tr></thead><tbody>
<tr><td>Rămâne DECODE</td><td>Rulează doar exemplul și caută packet-uri create fără false</td><td>Verifică build-ul instalat și producătorii vizuali</td></tr>
<tr><td>Imagine lipsă</td><td>Deschide /images/numele-exact.ext și verifică statusul în Network</td><td>Corectează ruta, majusculele, împachetarea și deploy-ul</td></tr>
<tr><td>Imagine veche după înlocuire</td><td>Compară fișierul servit cu originalul și build-ul</td><td>Folosește un nume nou sau reîncărcare fără cache după ce ai confirmat deploy-ul</td></tr>
<tr><td>Robot deplasat constant</td><td>Testează pose sintetic și inventariază conversiile</td><td>Aplică adaptorul de cadru o singură dată</td></tr>
<tr><td>Poziție corectă, orientare greșită</td><td>Testează heading cardinal și reper asimetric</td><td>Verifică radianii, axa înainte, rotația și reflexia</td></tr>
<tr><td>Fundal întins / repere nealiniate</td><td>Inspectează crop-ul și modul ortografic</td><td>Reexportă aceeași suprafață pătrată, fără margini exterioare</td></tr>
<tr><td>Desenul îngheață</td><td>Compară timestamp-ul și numerele pose-ului</td><td>Separă blocarea sursei de date de lipsa transmiterii</td></tr>
</tbody></table>
<p>Nu modifica firmware-ul sau calibrarea odometriei pentru un 404 al imaginii. Dacă datele sintetice funcționează, iar pose-ul real nu, continuă diagnosticul în adaptor/localizator. Pentru o problemă de performanță măsoară timpul buclei cu și fără vizualizare; numărul ales de 10 Hz nu reprezintă un benchmark hardware.</p>
<h3>9. Verificare de înțelegere</h3>
<details><summary>De ce folosim (0,0) pentru imagine și tot (0,0) pentru robotul din centru?</summary><p>Metodele din exemplu au cadre implicite diferite: imaginea folosește page frame, conturul field frame. Valorile egale nu indică aceeași poziție fizică între cadre.</p></details>
<details><summary>Dacă aleg BIOBUZZ în Config, am actualizat și harta AprilTag?</summary><p>Nu. Indexul schimbă calea imaginii. Harta de tag-uri și localizarea au configurații și surse separate.</p></details>
<details><summary>Pot folosi pentru toate sezoanele o fotografie făcută din tribune?</summary><p>Perspectiva și porțiunile ascunse fac maparea geometrică dificilă. Alege un raster top-down verificat sau exportă ortografic CAD-ul; testează reperele înainte de integrare.</p></details>
<h3>Surse și limitele validării</h3>
<ul>
<li><a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.6.0/DashboardCore/src/main/java/com/acmerobotics/dashboard/canvas/Canvas.java">Canvas.java, Dashboard 0.6.0 — semnăturile operațiilor folosite</a></li>
<li><a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.6.0/DashboardCore/src/main/java/com/acmerobotics/dashboard/telemetry/TelemetryPacket.java">TelemetryPacket.java, Dashboard 0.6.0 — fundal implicit și constructor</a></li>
<li><a href="https://acmerobotics.github.io/ftc-dashboard/fieldview.html">Field View — cadre, assets, imagini și grilă</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/archive/2027/field">FIRST BIOBUZZ — resurse de teren și CAD</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/archive">FIRST — arhiva sezoanelor</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999566">Continuare: cinematică și transformări de coordonate</a></li>
</ul>
<p><strong>Stare editorială:</strong> ghid RO și exemple cu API verificat în sursă; nu este o certificare de compilare Android sau de testare pe Control Hub. Traducerea EN a acestei extensii, capturile reale și integrarea completă cu localizatoare/vision rămân separate de acest laborator. Imaginile de sezon se procură separat din sursele catalogate.</p>
</section>$oldfv$,$newfv$<section data-field-view-module="FV-DRAW-01" data-field-view-status="ro-source-checked-device-validation-pending" id="field-drawing-seasonal-backgrounds">
<h2>Field View: desenarea robotului și alegerea terenului de sezon</h2>
<p><strong>Nivel:</strong> după TelemetryPacket și @Config. <strong>Obiectiv:</strong> construiești o scenă cu fundal, grilă, traseu, țintă și robot, apoi schimbi numai imaginea terenului. Exemplul folosește API-urile din FTC Dashboard <strong>0.6.0</strong>, verificate în sursa tag-ului; compilarea într-un proiect FTC și testul pe Control Hub rămân de executat. Exemplele sunt date sintetice, nu rezultate de localizare.</p>
<p>În Field View, „drawer” este de obicei numele unei clase ajutătoare din proiectul unei echipe. Obiectul grafic oferit de Dashboard este <code>Canvas</code>, obținut din <code>packet.fieldOverlay()</code>. Poți scrie propriul drawer pentru a reutiliza desenarea. Canvas înregistrează operații; packet-ul este trimis browserului. Pentru a vedea robotul mișcându-se, trebuie să-i furnizezi un pose actualizat. Fundalul singur nu știe unde se află robotul.</p>
<h3>1. Prima scenă: un punct și direcția înainte</h3>
<p>Construiește mai întâi o scenă controlată. Desenează cercul la origine, apoi mută-l la x=24, y=12. Direcția din exemplu este axa locală +x a robotului. O linie de la centru la un punct din față arată heading-ul. Trimite împreună valori numerice cu unități: dacă desenul pare greșit, poți verifica numerele care l-au produs.</p>
<pre><code class="language-java">TelemetryPacket packet = new TelemetryPacket();
packet.fieldOverlay()
        .setFill("#FFAB00").fillCircle(24, 12, 2)
        .setStroke("#00C853").setStrokeWidth(1)
        .strokeLine(24, 12, 34, 12);
packet.put("x_in", 24);
packet.put("y_in", 12);
FtcDashboard.getInstance().sendTelemetryPacket(packet);</code></pre>
<p>Fragmentul presupune importurile Dashboard. În exemplul complet de mai jos sunt incluse. Metodele <code>fillCircle</code> și <code>strokeLine</code> folosesc coordonatele scenei; culoarea și grosimea se aplică operațiilor următoare. Nu pune o imagine opacă după robot, fiindcă îl poate acoperi. Ordinea utilizată aici este fundal, grilă, traseu, țintă, robot.</p>
<h3>2. Două cadre de coordonate care trebuie deosebite</h3>
<p>Folosește următoarea convenție pentru laborator: o scenă pătrată nominală de 144 inches, axa x spre dreapta și y în sus. Formele folosesc un cadru centrat. În varianta simplă, imaginea și grila folosesc cadrul paginii: originea sus-stânga, x spre dreapta, y în jos. De aceea imaginea începe la (0,0), deși robotul desenat la (0,0) apare în centru. <a href="https://acmerobotics.github.io/ftc-dashboard/fieldview.html">Documentația Field View</a> descrie aceste cadre și orientarea față de teren.</p>
<table><thead><tr><th>Reper</th><th>Forme: field (x,y)</th><th>Imagine: page (u,v)</th></tr></thead><tbody>
<tr><td>Centru</td><td>(0,0)</td><td>(72,72)</td></tr>
<tr><td>Stânga-sus</td><td>(−72,72)</td><td>(0,0)</td></tr>
<tr><td>Dreapta-jos</td><td>(72,−72)</td><td>(144,144)</td></tr>
<tr><td>Punct asimetric</td><td>(24,−12)</td><td>(96,84)</td></tr>
</tbody></table>
<p>În această convenție, <code>u=x+72</code> și <code>v=72-y</code>; invers, <code>x=u-72</code>, <code>y=72-v</code>. Pentru o imagine W×H pixeli care acoperă exact scena, marginile continue sunt <code>px=W*u/144</code> și <code>py=H*v/144</code>. Un pixel nu este un inch. Nu trimite coordonate în pixeli la metoda de desenare a robotului.</p>
<p>Pentru un localizator cu origine în colțul stânga-jos și axe aliniate, pe un pătrat de 144 inches, conversia ar fi <code>xD=xL-72</code>, <code>yD=yL-72</code>. Este o ipoteză de lucru, nu o regulă universală Pedro sau Road Runner. Verifică versiunea, configurația, unitățile și orientarea localizatorului. Dacă adaptorul bibliotecii a convertit deja coordonatele, încă o scădere cu 72 deplasează desenul din nou. Nu schimba pose-ul folosit de control doar pentru a corecta o reprezentare.</p>
<h3>3. Cum înlocuiești DECODE cu BIOBUZZ sau cu alt teren</h3>
<p>Sursa <a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.6.0/DashboardCore/src/main/java/com/acmerobotics/dashboard/telemetry/TelemetryPacket.java">TelemetryPacket din 0.6.0</a> include DECODE în desenarea implicită. Poți furniza propriul fundal în packet. Nu trebuie să modifici biblioteca pentru acest exemplu.</p>
<ol>
<li>Descarcă o imagine top-down din tabelul de mai jos. Pentru BIOBUZZ folosește <a href="https://dcsrobotics.club/images/biobuzz_field_topdown.jpg">JPG-ul DCS Robotics</a>; pentru celelalte sezoane există linkuri directe PNG/JPG, cu numele locale indicate.</li>
<li>Folosește imaginea top-down descărcată și verifică orientarea după reperele terenului. Decupează aceeași suprafață pe care o reprezinți numeric; marginile cu spectatori, titluri sau stațiile de alianță nu trebuie întinse peste saltea.</li>
<li>Dacă imaginea are margini exterioare, decupează copia locală la pătratul terenului. 1024×1024 este un punct de pornire practic, nu o cerință oficială. Păstrează detalii lizibile și verifică dimensiunea fișierului. Un render 3D oblic nu devine top-down prin simpla schimbare a raportului de aspect.</li>
<li>Salvează fișierul în <code>TeamCode/src/main/assets/images/biobuzz.jpg</code>. Directorul assets este sub main, separat de java și res.</li>
<li>Construiește și instalează aplicația Robot Controller actualizată. Verifică imaginea direct la <code>http://192.168.43.1:8080/images/biobuzz.jpg</code> pentru configurația obișnuită Control Hub; folosește hostul propriei conexiuni dacă diferă.</li>
<li>Creează <code>new TelemetryPacket(false)</code>, apoi desenează imaginea și elementele scenei în acel packet.</li>
</ol>
<pre><code class="language-java">TelemetryPacket packet = new TelemetryPacket(false);
packet.fieldOverlay()
        .setAlpha(0.5)
        .drawImage("/images/biobuzz.jpg", 0, 0, 144, 144)
        .setAlpha(1.0)
        .drawGrid(0, 0, 144, 144, 7, 7);</code></pre>
<p>În apelul imaginii, primele două numere fixează colțul, iar ultimele două dimensiunea desenată în inches de scenă. Șapte linii pe fiecare direcție formează șase intervale. Valoarea 144 descrie scena nominală Dashboard din acest exemplu; nu certifică dimensiunile măsurate ale oricărui teren.</p>
<p>Calea Android Studio și ruta HTTP sunt lucruri distincte. Un path de Windows, un fișier de pe laptop sau <code>/assets/images/...</code> nu înlocuiește ruta <code>/images/...</code>. Asset-ul împachetat este servit de robot; browserul nu are nevoie să descarce imaginea de pe GitHub la fiecare pornire. Folosește nume și extensii identice, inclusiv majusculele.</p>
<p><code>false</code> se aplică packet-ului creat. Un alt producător care trimite packet-uri implicite poate introduce din nou desenarea implicită. Centralizează scena într-un producător vizual și investighează separat traficul suplimentar din MultipleTelemetry. Schimbarea fundalului nu actualizează harta AprilTag, regulile jocului, traseele sau calibrarea odometriei.</p>
<h3>4. Un drawer reutilizabil pentru conturul robotului</h3>
<p>Clasa următoare acceptă x/y în inches, heading în radiani și dimensiuni ale conturului. Originea desenului este centrul dreptunghiului. Dacă originea reală a localizatorului este în alt punct, transformă offset-ul în mod explicit înainte de apel. Nu ascunde această diferență schimbând imaginea.</p>
<pre><code class="language-java">package org.firstinspires.ftc.teamcode;

import com.acmerobotics.dashboard.canvas.Canvas;

/** Drawing only. Inputs: Dashboard field inches, radians, robot +x forward. */
public final class FieldDrawing {
    private FieldDrawing() { }

    public static void robot(Canvas c, double x, double y, double heading,
                             double length, double width) {
        double[] lx = {length / 2, length / 2, -length / 2, -length / 2};
        double[] ly = {width / 2, -width / 2, -width / 2, width / 2};
        double[] gx = new double[4];
        double[] gy = new double[4];
        double cos = Math.cos(heading);
        double sin = Math.sin(heading);
        for (int i = 0; i &lt; 4; i++) {
            gx[i] = x + lx[i] * cos - ly[i] * sin;
            gy[i] = y + lx[i] * sin + ly[i] * cos;
        }
        c.setAlpha(1.0).setStroke("#00C853").setStrokeWidth(1);
        c.strokePolygon(gx, gy);
        c.strokeLine(x, y, x + length / 2 * cos, y + length / 2 * sin);
    }
}
</code></pre>
<p>Fiecare colț local (a,b) este rotit și translatat: <code>gx=x+a*cos(h)-b*sin(h)</code>, <code>gy=y+a*sin(h)+b*cos(h)</code>. La heading zero, fața este spre +x; la 90° este spre +y. Conturul de 18×16 din laborator este ilustrativ. În proiectul real folosește dimensiunile și originea robotului tău. O linie pentru direcție este suficientă pentru a detecta o confuzie grade/radiani.</p>
<p>Pentru puncte folosește cercuri; pentru o listă de puncte ordonate, <code>strokePolyline(xs,ys)</code>; pentru un contur închis, <code>strokePolygon(xs,ys)</code>. Cele două tablouri trebuie să aibă punctele corespunzătoare. O polilinie leagă eșantioane și nu calculează automat o curbă Bézier sau o traiectorie executabilă. Poziția țintă, pose-ul estimat și istoricul pot avea culori diferite, explicate într-o legendă.</p>
<h3>5. Exemplu complet: selector de teren și pose sintetic</h3>
<p>Copiază cele două fișiere Java în pachetul indicat sau adaptează declarația package. <a href="https://github.com/KiyamaPaD/FTC-Programming-Atlas/tree/main/docs/field-view">Fișierele sursă și catalogul</a> sunt disponibile în repository. Exemplul nu citește senzori și nu comandă motoare. Rata de publicare aleasă este aproximativ 10 Hz; scheduling-ul folosește diferențe nanoTime fără sleep în loop. Într-un robot real rulezi controlul la fiecare ciclu și limitezi numai blocul de vizualizare.</p>
<pre><code class="language-java">package org.firstinspires.ftc.teamcode;

import com.acmerobotics.dashboard.FtcDashboard;
import com.acmerobotics.dashboard.canvas.Canvas;
import com.acmerobotics.dashboard.config.Config;
import com.acmerobotics.dashboard.telemetry.TelemetryPacket;
import com.qualcomm.robotcore.eventloop.opmode.OpMode;
import com.qualcomm.robotcore.eventloop.opmode.TeleOp;

/** Synthetic demonstration; no hardware is read or commanded. Dashboard 0.6.0 API. */
@Config
@TeleOp(name = "Atlas Field Drawing", group = "Atlas")
public class AtlasFieldDrawing extends OpMode {
    // 0 grid, 1 BIOBUZZ, 2 DECODE, 3 ITD, 4 CENTERSTAGE, 5 POWERPLAY,
    // 6 FREIGHT FRENZY, 7 ULTIMATE GOAL, 8 SKYSTONE, 9 custom.
    public static volatile int FIELD_INDEX = 0;
    public static volatile double X_IN = 0;
    public static volatile double Y_IN = 0;
    public static volatile double HEADING_DEG = 0;

    private static final String[] IMAGES = {
        "", "biobuzz.jpg", "decode.png", "into-the-deep.png",
        "centerstage.png", "powerplay.png", "freight-frenzy.png",
        "ultimate-goal.jpg", "skystone.png", "custom.png"
    };
    private long lastSendNs;
    private boolean sent;

    @Override public void init() {
        sent = false;
        telemetry.addLine("Synthetic pose only. Add chosen images to assets/images.");
        telemetry.update();
    }

    @Override public void loop() {
        long now = System.nanoTime();
        if (sent &amp;&amp; now - lastSendNs &lt; 100_000_000L) return;
        sent = true;
        lastSendNs = now;

        int requested = FIELD_INDEX;
        int selected = requested &gt;= 0 &amp;&amp; requested &lt; IMAGES.length ? requested : 0;
        double x = X_IN;
        double y = Y_IN;
        double headingDeg = HEADING_DEG;
        boolean valid = Double.isFinite(x) &amp;&amp; Double.isFinite(y)
                &amp;&amp; Double.isFinite(headingDeg)
                &amp;&amp; Math.abs(x) &lt;= 72 &amp;&amp; Math.abs(y) &lt;= 72;
        TelemetryPacket packet = new TelemetryPacket(false);
        Canvas c = packet.fieldOverlay();
        if (selected != 0) {
            c.setAlpha(0.5).drawImage("/images/" + IMAGES[selected], 0, 0, 144, 144);
        }
        c.setAlpha(1.0).setStroke("#808080").setStrokeWidth(1);
        c.drawGrid(0, 0, 144, 144, 7, 7);
        c.setStroke("#448AFF").strokePolyline(
                new double[] {-48, -12, 24}, new double[] {-24, 24, 12});
        c.setFill("#FFAB00").fillCircle(24, 12, 2);
        if (valid) FieldDrawing.robot(c, x, y, Math.toRadians(headingDeg), 18, 16);
        packet.put("source", "synthetic pose; no localizer");
        packet.put("field_index_requested", requested);
        packet.put("field_index_used", selected);
        packet.put("pose_valid", valid);
        packet.put("x_in", x);
        packet.put("y_in", y);
        packet.put("heading_deg", headingDeg);
        FtcDashboard.getInstance().sendTelemetryPacket(packet);
    }
}
</code></pre>
<table><thead><tr><th>FIELD_INDEX</th><th>Fundal / fișier local</th></tr></thead><tbody>
<tr><td>0</td><td>Grilă, fără imagine</td></tr>
<tr><td>1</td><td>BIOBUZZ: biobuzz.jpg, descărcat din catalog; decupează marginile exterioare</td></tr>
<tr><td>2</td><td>DECODE: decode.png</td></tr>
<tr><td>3</td><td>INTO THE DEEP: into-the-deep.png</td></tr>
<tr><td>4</td><td>CENTERSTAGE: centerstage.png</td></tr>
<tr><td>5</td><td>POWERPLAY: powerplay.png</td></tr>
<tr><td>6</td><td>FREIGHT FRENZY: freight-frenzy.png</td></tr>
<tr><td>7</td><td>ULTIMATE GOAL: ultimate-goal.jpg</td></tr>
<tr><td>8</td><td>SKYSTONE: skystone.png</td></tr>
<tr><td>9</td><td>Orice sezon / teren propriu: custom.png</td></tr>
</tbody></table>
<p>Descarcă numai imaginile pe care le folosești și redenumește-le conform tabelului. Fișierele nu sunt incluse automat în exemplul Java. Un index invalid alege explicit grila; un index valid cu fișier lipsă nu are detecție HTTP automată în Java. Pentru acest caz revino manual la 0 și verifică ruta. FIELD_INDEX alege doar fundalul, nu mută pose-ul. Valorile finite și poziția în intervalul demonstrativ sunt verificate înainte de desenarea robotului; acestea nu reprezintă limite de siguranță pentru control.</p>
<h3>6. Imagini de teren de descărcat: PNG / JPG</h3>
<p>Acestea sunt <strong>fișiere imagine efective</strong>, cu link direct de descărcare, pentru a fi puse în <code>TeamCode/src/main/assets/images/</code>. Nu ai nevoie de modele CAD. La 18 decembrie 2026 au fost verificate răspunsul HTTP 200, tipul raster, decodarea fișierului și dimensiunile imaginilor de mai jos.</p>
<p><strong>BIOBUZZ:</strong> <a href="https://dcsrobotics.club/images/biobuzz_field_topdown.jpg">descarcă imaginea top-down JPG</a> · <a href="https://dcsrobotics.club/images/biobuzz_field_coordinates.jpg">varianta cu axe, pentru referință</a> · <a href="https://dcsrobotics.club/2026-2027/">pagina autorului, DCS Robotics #15815</a>. JPG este acceptat pentru acest exemplu la fel ca PNG. Originalul de 1564×862 include zonele de alianță și etichete în afara terenului; decupează copia locală la pătratul terenului înainte de a o întinde pe scena 144×144. Nu prezenta întregul dreptunghi ca un fundal deja calibrat.</p>
<table><thead><tr><th>Sezon / joc</th><th>Descarcă imaginea</th><th>Rezoluție</th><th>Nume în assets/images</th><th>Pregătire</th></tr></thead><tbody>
<tr><td>2026–2027 BIOBUZZ</td><td><a href="https://dcsrobotics.club/images/biobuzz_field_topdown.jpg">Descarcă JPG</a> · <a href="https://dcsrobotics.club/2026-2027/">sursă</a></td><td>1564×862</td><td><code>biobuzz.jpg</code></td><td>Decupează zonele exterioare; păstrează orientarea documentată</td></tr>
<tr><td>2025–2026 DECODE</td><td><a href="https://raw.githubusercontent.com/rh-robotics/MeepMeep/6f45a1189e74d2618c8e9c7714f096ba9c9e9574/src/main/resources/background/season-2025-decode/field-2025-juice-dark.png">Descarcă PNG</a> · <a href="https://github.com/rh-robotics/MeepMeep/blob/6f45a1189e74d2618c8e9c7714f096ba9c9e9574/src/main/resources/background/season-2025-decode/field-2025-juice-dark.png">sursă</a></td><td>640×640</td><td><code>decode.png</code></td><td>Pătrată; verifică orientarea pe repere</td></tr>
<tr><td>2024–2025 INTO THE DEEP</td><td><a href="https://raw.githubusercontent.com/acmerobotics/ftc-dashboard/v0.4.17/client/public/into-the-deep.png">Descarcă PNG</a> · <a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.4.17/client/public/into-the-deep.png">sursă</a></td><td>4096×4096</td><td><code>into-the-deep.png</code></td><td>Pătrată; verifică orientarea pe repere</td></tr>
<tr><td>2023–2024 CENTERSTAGE</td><td><a href="https://raw.githubusercontent.com/rh-robotics/MeepMeep/6f45a1189e74d2618c8e9c7714f096ba9c9e9574/src/main/resources/background/season-2023-centerstage/field-2023-juice-dark.png">Descarcă PNG</a> · <a href="https://github.com/rh-robotics/MeepMeep/blob/6f45a1189e74d2618c8e9c7714f096ba9c9e9574/src/main/resources/background/season-2023-centerstage/field-2023-juice-dark.png">sursă</a></td><td>4096×4096</td><td><code>centerstage.png</code></td><td>Pătrată; verifică orientarea pe repere</td></tr>
<tr><td>2022–2023 POWERPLAY</td><td><a href="https://raw.githubusercontent.com/acmerobotics/ftc-dashboard/v0.4.17/client/public/powerplay.png">Descarcă PNG</a> · <a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.4.17/client/public/powerplay.png">sursă</a></td><td>2270×2270</td><td><code>powerplay.png</code></td><td>Pătrată; verifică orientarea pe repere</td></tr>
<tr><td>2021–2022 FREIGHT FRENZY</td><td><a href="https://raw.githubusercontent.com/NoahBres/MeepMeep/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2021-freightfrenzy/field-2021-official.png">Descarcă PNG</a> · <a href="https://github.com/NoahBres/MeepMeep/blob/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2021-freightfrenzy/field-2021-official.png">sursă</a></td><td>906×906</td><td><code>freight-frenzy.png</code></td><td>Pătrată; verifică orientarea pe repere</td></tr>
<tr><td>2020–2021 ULTIMATE GOAL</td><td><a href="https://raw.githubusercontent.com/NoahBres/MeepMeep/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2020-ultimategoal/field-2020-innov8rz-dark.jpg">Descarcă JPG</a> · <a href="https://github.com/NoahBres/MeepMeep/blob/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2020-ultimategoal/field-2020-innov8rz-dark.jpg">sursă</a></td><td>4980×4980</td><td><code>ultimate-goal.jpg</code></td><td>Pătrată; verifică orientarea pe repere</td></tr>
<tr><td>2019–2020 SKYSTONE</td><td><a href="https://raw.githubusercontent.com/NoahBres/MeepMeep/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2019-skystone/field-2019-skystone-official.png">Descarcă PNG</a> · <a href="https://github.com/NoahBres/MeepMeep/blob/d95047785f54cf3974828c1e3ab0cd371a0df372/src/main/resources/background/season-2019-skystone/field-2019-skystone-official.png">sursă</a></td><td>600×600</td><td><code>skystone.png</code></td><td>Pătrată; verifică orientarea pe repere</td></tr>
</tbody></table>
<p>Pentru DECODE și CENTERSTAGE sunt oferite variantele PNG comunitare <code>juice-dark</code> din MeepMeep; restul provenienței este păstrat în catalogul JSON. Linkurile GitHub sunt fixate la tag-uri sau commit-uri. Deschide linkul direct și folosește Save image as / Salvează imaginea ca, apoi copiază fișierul în assets/images cu numele din tabel. Nu salva pagina GitHub HTML ca și cum ar fi imagine și nu schimba numai extensia .jpg în .png: păstrează formatul real sau convertește fișierul într-un editor.</p>
<p>Dashboard 0.6.0 include DECODE în format WebP; poți păstra și acel format, dacă folosești numele și extensia corespunzătoare. PNG-urile din acest tabel sunt o alegere comodă pentru descărcare, nu o obligație de format. Nu instala versiuni vechi Dashboard ca să obții un fundal.</p>
<details><summary>Sezoane mai vechi: index de căutare, fără imagini directe confirmate</summary><p>Catalogul de proveniență păstrează și paginile FIRST pentru 2005–2019. Aceste pagini sunt puncte de căutare istorice; nu le numărăm drept imagini gata de descărcat. Pentru un sezon fără fișier verificat este afișată explicit lipsa imaginii, fără a înlocui resursa cerută cu un model CAD.</p></details>
<p>Resursele sunt legate la autorii lor, fără republicarea imaginilor în Atlas. Păstrează atribuirea și verifică termenii sursei înainte de redistribuire. Dimensiunile raster și încărcarea HTTP nu certifică orientarea sau precizia geometrică pe robot. Testează trei repere asimetrice după ce adaugi imaginea.</p>
<h3>7. Laborator: de la grilă la terenul ales</h3>
<ol>
<li>Pornește cu FIELD_INDEX=0. Confirmă că vezi grila, polilinia albastră, ținta galbenă și robotul verde în centru.</li>
<li>Setează X_IN=24, Y_IN=−12, HEADING_DEG=0. Fața trebuie să arate spre dreapta în convenția laboratorului. La 90° trebuie să arate în sus. Verifică și 180° și 270°.</li>
<li>Testează centru și colțurile cu cercuri de reper. Un robot centrat chiar pe margine va ieși parțial din teren, deoarece are dimensiuni; aceasta nu este automat o eroare de coordonate.</li>
<li>Adaugă o imagine, verifică ruta HTTP direct și selectează indexul ei. Confirmă că obiectele desenate nu se deplasează când schimbi numai fundalul.</li>
<li>Alege trei repere asimetrice și necoliniare din teren. Compară cu imaginea; o grilă simetrică poate ascunde o rotație sau oglindire. Revizuiește orientarea imaginii dacă reperele nu corespund.</li>
<li>Abia după verificarea scenei sintetice înlocuiește valorile X/Y/heading cu un snapshot al localizatorului. Actualizează localizatorul conform contractului bibliotecii, o singură dată pe ciclu dacă așa cere integrarea. Adaugă unitățile și timpul probei.</li>
</ol>
<p>În raport separă observațiile: „imaginea s-a încărcat”, „reperele grafice sunt aliniate” și „localizarea urmărește robotul real” sunt trei verificări diferite. O simulare reușită nu demonstrează precizia odometriei. Pentru istoric folosește un buffer limitat și o politică de eșantionare; nu adăuga puncte într-o listă fără limită.</p>
<h3>8. Depanare după dovezi</h3>
<table><thead><tr><th>Simptom</th><th>Test</th><th>Acțiune</th></tr></thead><tbody>
<tr><td>Rămâne DECODE</td><td>Rulează doar exemplul și caută packet-uri create fără false</td><td>Verifică build-ul instalat și producătorii vizuali</td></tr>
<tr><td>Imagine lipsă</td><td>Deschide /images/numele-exact.ext și verifică statusul în Network</td><td>Corectează ruta, majusculele, împachetarea și deploy-ul</td></tr>
<tr><td>Imagine veche după înlocuire</td><td>Compară fișierul servit cu originalul și build-ul</td><td>Folosește un nume nou sau reîncărcare fără cache după ce ai confirmat deploy-ul</td></tr>
<tr><td>Robot deplasat constant</td><td>Testează pose sintetic și inventariază conversiile</td><td>Aplică adaptorul de cadru o singură dată</td></tr>
<tr><td>Poziție corectă, orientare greșită</td><td>Testează heading cardinal și reper asimetric</td><td>Verifică radianii, axa înainte, rotația și reflexia</td></tr>
<tr><td>Fundal întins / repere nealiniate</td><td>Inspectează crop-ul și raportul de aspect</td><td>Decupează aceeași suprafață pătrată, fără margini exterioare</td></tr>
<tr><td>Desenul îngheață</td><td>Compară timestamp-ul și numerele pose-ului</td><td>Separă blocarea sursei de date de lipsa transmiterii</td></tr>
</tbody></table>
<p>Nu modifica firmware-ul sau calibrarea odometriei pentru un 404 al imaginii. Dacă datele sintetice funcționează, iar pose-ul real nu, continuă diagnosticul în adaptor/localizator. Pentru o problemă de performanță măsoară timpul buclei cu și fără vizualizare; numărul ales de 10 Hz nu reprezintă un benchmark hardware.</p>
<h3>9. Verificare de înțelegere</h3>
<details><summary>De ce folosim (0,0) pentru imagine și tot (0,0) pentru robotul din centru?</summary><p>Metodele din exemplu au cadre implicite diferite: imaginea folosește page frame, conturul field frame. Valorile egale nu indică aceeași poziție fizică între cadre.</p></details>
<details><summary>Dacă aleg BIOBUZZ în Config, am actualizat și harta AprilTag?</summary><p>Nu. Indexul schimbă calea imaginii. Harta de tag-uri și localizarea au configurații și surse separate.</p></details>
<details><summary>Pot folosi pentru toate sezoanele o fotografie făcută din tribune?</summary><p>Perspectiva și porțiunile ascunse fac maparea geometrică dificilă. Alege o imagine top-down din sursele de mai sus; testează reperele înainte de integrare.</p></details>
<h3>Surse și limitele validării</h3>
<ul>
<li><a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.6.0/DashboardCore/src/main/java/com/acmerobotics/dashboard/canvas/Canvas.java">Canvas.java, Dashboard 0.6.0 — semnăturile operațiilor folosite</a></li>
<li><a href="https://github.com/acmerobotics/ftc-dashboard/blob/v0.6.0/DashboardCore/src/main/java/com/acmerobotics/dashboard/telemetry/TelemetryPacket.java">TelemetryPacket.java, Dashboard 0.6.0 — fundal implicit și constructor</a></li>
<li><a href="https://acmerobotics.github.io/ftc-dashboard/fieldview.html">Field View — cadre, assets, imagini și grilă</a></li>
<li><a href="https://dcsrobotics.club/2026-2027/">DCS Robotics — imaginile top-down BIOBUZZ, cu și fără axe</a></li>
<li><a href="https://ftc-resources.firstinspires.org/ftc/archive">FIRST — arhiva sezoanelor</a></li>
<li><a href="https://ftcprogrammingatlas.com/node/999566">Continuare: cinematică și transformări de coordonate</a></li>
</ul>
<p><strong>Stare editorială:</strong> ghid RO și exemple cu API verificat în sursă; nu este o certificare de compilare Android sau de testare pe Control Hub. Traducerea EN a acestei extensii, capturile reale și integrarea completă cu localizatoare/vision rămân separate de acest laborator. Imaginile de sezon se procură separat din sursele catalogate.</p>
</section>$newfv$) where project_id='ftc-main' and id=999484;
commit;

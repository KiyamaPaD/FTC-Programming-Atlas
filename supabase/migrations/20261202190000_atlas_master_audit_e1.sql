-- Master audit lot E1/01. Correct confirmed defects while retaining IDs and team-local links.
begin;
set local lock_timeout = '10s';
select pg_advisory_xact_lock(hashtext('ftc-main:curriculum-expansion'));

create temporary table audit_node_baseline (
  public_id bigint primary key, team_node_id bigint not null unique, public_hash text, team_hash text
) on commit drop;

create temporary table audit_text_patches (
  public_id bigint not null, seq integer not null, old_html text not null, new_html text not null,
  primary key (public_id, seq)
) on commit drop;

create temporary table audit_snippet_patches (
  public_id bigint primary key, team_snippet_id bigint not null, public_hash text, team_hash text,
  public_description_hash text, team_description_hash text, new_code text, new_description text
) on commit drop;

insert into audit_node_baseline values
  (999488, 32, $atlas_text$f2c3d8adbe9bd571a886f473867d94e4$atlas_text$, $atlas_text$cddd4eb1f79b153830dff01453295adc$atlas_text$),
  (999522, 68, $atlas_text$57b6eada26724d5581d4821702104eee$atlas_text$, $atlas_text$5fab5fa312cdfac2a0d0bf8094215ca6$atlas_text$),
  (999619, 164, $atlas_text$23f61d001e33df79ec8040d1e05b0818$atlas_text$, $atlas_text$e6542f95aba427e8397467f0d5fc640a$atlas_text$),
  (999682, 227, $atlas_text$2fa821729dad8415d3d09ffdc8f1beec$atlas_text$, $atlas_text$5aa08994ae3b22e0d51914b372f6e5e3$atlas_text$),
  (999689, 234, $atlas_text$b898cf77f76c3dba1544c58da58848b5$atlas_text$, $atlas_text$449b4e32f54e970665b321c349497743$atlas_text$),
  (999695, 240, $atlas_text$99a7bfdaf73d96dba897e860ce49fbfa$atlas_text$, $atlas_text$3903500b94797472d380d0db10f863f4$atlas_text$);

insert into audit_text_patches values
  (999488, 0, $atlas_text$<strong>SDK 12 / Lynx:</strong>$atlas_text$, $atlas_text$<strong>Referința Java Lynx OpenRC-Turbo, snapshot 63035e7:</strong>$atlas_text$),
  (999488, 1, $atlas_text$Implementarea setVelocity(ticks/s) trece$atlas_text$, $atlas_text$În aceeași referință, implementarea setVelocity(ticks/s) trece$atlas_text$),
  (999488, 2, $atlas_text$<h2>Referințe pentru contractele verificate</h2>$atlas_text$, $atlas_text$<p>Pentru o probă cu coeficienți temporari, salvează înainte atât modul, cât și obiectul PIDFCoefficients, inclusiv algorithm. După comandarea opririi, verifică starea mecanismului prin măsurare și restaurează configurația originală cu setPIDFCoefficients pentru modul RUN_USING_ENCODER și setMode pentru modul salvat. Verifică prin citire după restaurare. Dacă modul inițial este STOP_AND_RESET_ENCODER, reselectarea lui poate reseta poziția encoderului, deci probele temporare trebuie pregătite dintr-un mod care poate fi restaurat fără acel efect. Confirmarea apelului setPower(0) spune că ai cerut oprirea. Viteza fizică trebuie măsurată separat.</p>
<h2>Referințe pentru contractele verificate</h2>$atlas_text$),
  (999522, 0, $atlas_text$FIȘIER COMPLET — VelocityEma.java. τ și dt în secunde; invalid/gap&gt;0,25 s→NaN+reset, apoi reinițializare la prima citire validă. Un obiect per axă. Returnarea vechii valori la input invalid ar ascunde lipsa datelor.$atlas_text$, $atlas_text$FIȘIER COMPLET — VelocityEma.java. Un obiect per axă. observe() primește viteza și două timestamp-uri în nanosecunde pe același ceas monoton. Consumă rezultatul numai când status este VALID. Pragurile de vârstă și de pauză sunt configurabile.$atlas_text$),
  (999522, 1, $atlas_text$FRAGMENT — VelocityEma ema, motor și dt/sampleFresh din caller. Păstrează raw în CSV; întreruperea acquisition invalidează explicit filtrul.$atlas_text$, $atlas_text$FRAGMENT — într-un OpMode. ema este o instanță VelocityEma. sampleTicksPerSecond și sampleNanos aparțin aceleiași observații. sampleNanos și nowNanos folosesc același ceas monoton. Păstrează măsurarea brută și statusul în log.$atlas_text$),
  (999522, 2, $atlas_text$NaN, lipsa freshness și un gap prea mare invalidează rezultatul; helperul returnează NaN și resetează istoricul. Returnarea ultimei valori bune ar face datele stale să arate stabile. Timeout-ul de 250 ms din exemplu este o politică didactică, nu o specificație universală de senzor.$atlas_text$, $atlas_text$O observație cu valoare nefinită sau datată în viitor are status INVALID și resetează filtrul. Un duplicat, o probă mai veche decât ultima acceptată sau o observație care depășește vârsta admisă are status STALE, iar istoricul rămâne intact. În ambele cazuri ieșirea numerică este NaN. După o pauză mai mare decât pragul de continuitate, următoarea probă proaspătă inițializează din nou filtrul și este VALIDĂ. De exemplu, poți alege 50 ms pentru vârstă și 250 ms pentru continuitate, apoi să ajustezi pragurile pe baza ritmului de observație și a mecanismului.$atlas_text$),
  (999522, 3, $atlas_text$<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$, $atlas_text$<h3>Ce ajunge la READY, telemetrie și control</h3>
<p>Folosește starea VALID pentru o observație nouă la momentul apelului. Dacă stochezi rezultatul și îl folosești mai târziu, recalculează vârsta din sampleNanos. Pentru STALE ori INVALID, dezactivează confirmarea READY și tratează explicit lipsa de feedback în bucla actuatorului. Telemetria poate afișa ultima probă bună cu vârsta ei. Pentru cameră, timestamp-ul trebuie convertit pe ceasul monoton al buclei înainte de comparație. Atribuirea timpului curent unui cadru recitit îi ascunde vârsta.</p>
<h2>Mini-lab: măsoară înainte să schimbi</h2>$atlas_text$),
  (999619, 0, $atlas_text$\int_C 1,\mathrm ds$atlas_text$, $atlas_text$\int_C 1\,\mathrm ds$atlas_text$),
  (999619, 1, $atlas_text$\rho,\mathrm ds$atlas_text$, $atlas_text$\rho\,\mathrm ds$atlas_text$),
  (999619, 2, $atlas_text$Când dublezi numărul de coarde, suma se apropie de aproximativ 14,94 in.$atlas_text$, $atlas_text$La opt coarde obții 14,91038 in. Ca referință, integrarea vitezei parametrice dă 14,9437553 in. Eroarea scade de la 0,13392 in pentru patru coarde la 0,03338 in pentru opt, iar la 512 coarde rămân aproximativ 0,00000814 in în acest exemplu.$atlas_text$),
  (999619, 3, $atlas_text$<h3>Verifică singur cu patru segmente</h3>$atlas_text$, $atlas_text$<h3>Cum alegi precizia și cum recuperezi parametrul?</h3>
<p>Pentru o Bézier, coarda între capetele unei porțiuni este o limită inferioară. Lungimea poligonului ei de control este o limită superioară. A doua limită vine din integrarea normei derivatei și inegalitatea triunghiului aplicată termenilor Bernstein nenegativi. Subdivide cu De Casteljau și însumează separat limitele fiecărei porțiuni. Când diferența totală intră sub toleranța în in sau cm pe care ai ales-o, lungimea este în intervalul rezultat. Limitează separat adâncimea de subdiviziune ca să poți raporta o toleranță neatinsă.</p>
<p>Pentru a inversa \(s(u)\), caută binar distanța cerută între două intrări consecutive ale tabelului acumulat, apoi interpolează u între ele. Dacă două intrări au aceeași distanță, definește o convenție, de pildă primul u care atinge distanța. Pe o curbă constantă, lungimea este zero și s nu are inversă unică. Un punct staționar izolat poate lăsa s strict crescătoare pe ansamblu, dar o împărțire prin viteza parametrică în acel punct rămâne problematică. De aceea căutarea în tabel are un avantaj față de un pas Newton neprotejat.</p>
<h3>Verifică singur cu patru segmente</h3>$atlas_text$),
  (999689, 0, $atlas_text$Derivata din diferența măsurătorilor este −1000 TPS/s în acest exemplu.$atlas_text$, $atlas_text$Viteza măsurată crește cu 20 TPS, deci \(\Delta y/\Delta t=+1000\,\mathrm{TPS/s}\). Ținta rămâne fixă, iar eroarea scade cu 20 TPS, deci \(\Delta e/\Delta t=-1000\,\mathrm{TPS/s}\). Această a doua valoare intră în termenul D.$atlas_text$),
  (999689, 1, $atlas_text$<h3>Verifică de unde vine durata unei iterații</h3>$atlas_text$, $atlas_text$<p><strong>Când se schimbă și ținta.</strong> Dacă r trece de la 1500 la 1530 TPS, iar y de la 1400 la 1420 TPS în 20 ms, eroarea crește de la 100 la 110 TPS. Derivata clasică între erorile celor două iterații este +500 TPS/s. În FTCLib 2.1.1, <code>calculate(1420, 1530)</code> calculează mai întâi eroarea de referință cu noua țintă și ultima măsurare, adică 130 TPS. Diferența folosită de acel apel devine \((110-130)/0{,}02=-1000\,\mathrm{TPS/s}\). Așa obții același termen D pentru o schimbare de măsurare, chiar dacă ținta a sărit. P și F răspund imediat la noua țintă.</p>
<h3>Verifică de unde vine durata unei iterații</h3>$atlas_text$),
  (999695, 0, $atlas_text$<p><strong>Verificare.</strong>$atlas_text$, $atlas_text$<h3>Unde se termină formula și unde începe contractul senzorului</h3>
<p>În TimeBasedEma, primul apel fixează starea numerică, inclusiv la dt = 0. După inițializare, dt = 0 și intervalele negative sunt erori, iar valorile NaN și infinite sunt respinse. Un interval mare este o intrare matematică validă numai pentru modelul în care intrarea declarată rămâne constantă pe acel interval. La o pauză de comunicație, ipoteza poate fi falsă. Pentru READY sau control, folosește exemplul VelocityEma din lecția legată, care diferențiază o probă proaspătă de una duplicată, expirată sau invalidă.</p>
<p><strong>Verificare.</strong>$atlas_text$),
  (999695, 1, $atlas_text$<p><a href="https://ftcprogrammingatlas.com/study-library.html?$atlas_text$, $atlas_text$<p><a href="{{ema}}">EMA în FTC și contractul de prospețime</a></p>
<p><a href="https://ftcprogrammingatlas.com/study-library.html?$atlas_text$);

insert into audit_snippet_patches values
  (2077, 506, $atlas_text$d86202b45b5572092ec67180ab8484f2$atlas_text$, $atlas_text$d86202b45b5572092ec67180ab8484f2$atlas_text$, $atlas_text$cb09cd2efdc775030c2a557c64edb97e$atlas_text$, $atlas_text$cb09cd2efdc775030c2a557c64edb97e$atlas_text$, $atlas_text$public final class VelocityEma
{
    public enum Status { VALID, STALE, INVALID }

    public static final class Result
    {
        public final Status status;
        public final long sampleNanos;
        public final double ticksPerSecond;

        private Result(Status status, long sampleNanos, double ticksPerSecond)
        {
            this.status = status;
            this.sampleNanos = sampleNanos;
            this.ticksPerSecond = ticksPerSecond;
        }
    }

    private final double tauSeconds;
    private final long maxAgeNanos;
    private final long maxGapNanos;
    private boolean initialized;
    private long previousSampleNanos;
    private double filtered;

    public VelocityEma(double tauSeconds, long maxAgeNanos, long maxGapNanos)
    {
        if (!Double.isFinite(tauSeconds) || tauSeconds <= 0 || maxAgeNanos <= 0 || maxGapNanos <= 0)
        {
            throw new IllegalArgumentException("Positive finite tau and positive time limits required");
        }
        this.tauSeconds = tauSeconds;
        this.maxAgeNanos = maxAgeNanos;
        this.maxGapNanos = maxGapNanos;
    }

    public Result observe(double rawTicksPerSecond, long sampleNanos, long nowNanos)
    {
        long age = nowNanos - sampleNanos;
        if (!Double.isFinite(rawTicksPerSecond) || age < 0)
        {
            reset();
            return new Result(Status.INVALID, sampleNanos, Double.NaN);
        }

        long gap = initialized ? sampleNanos - previousSampleNanos : 0;
        if (age > maxAgeNanos || (initialized && gap <= 0))
        {
            return new Result(Status.STALE, sampleNanos, Double.NaN);
        }

        double next = rawTicksPerSecond;
        if (initialized && gap <= maxGapNanos)
        {
            double alpha = -Math.expm1(-(gap * 1e-9) / tauSeconds);
            next = (1 - alpha) * filtered + alpha * rawTicksPerSecond;
        }
        if (!Double.isFinite(next))
        {
            reset();
            return new Result(Status.INVALID, sampleNanos, Double.NaN);
        }

        filtered = next;
        previousSampleNanos = sampleNanos;
        initialized = true;
        return new Result(Status.VALID, sampleNanos, filtered);
    }

    public void reset()
    {
        initialized = false;
    }
}
$atlas_text$, $atlas_text$FIȘIER COMPLET — VelocityEma.java. Un obiect per axă. observe() primește viteza și două timestamp-uri în nanosecunde pe același ceas monoton. Consumă rezultatul numai când status este VALID. Pragurile de vârstă și de pauză sunt configurabile.$atlas_text$),
  (2320, 763, $atlas_text$3894554e5c87aea1e96e4e948decb806$atlas_text$, $atlas_text$3894554e5c87aea1e96e4e948decb806$atlas_text$, $atlas_text$d3b732585d84c705c117ce13c4f744ca$atlas_text$, $atlas_text$d3b732585d84c705c117ce13c4f744ca$atlas_text$, $atlas_text$public final class TimeBasedEma
{
    private final double timeConstant;
    private double filtered = Double.NaN;

    public TimeBasedEma(double timeConstant)
    {
        if (!Double.isFinite(timeConstant) || timeConstant <= 0)
        {
            throw new IllegalArgumentException("Positive finite time constant required");
        }
        this.timeConstant = timeConstant;
    }

    public void reset()
    {
        filtered = Double.NaN;
    }

    public double update(double measurement, double dt)
    {
        boolean uninitialized = Double.isNaN(filtered);
        if (!Double.isFinite(measurement) || !Double.isFinite(dt)
                || dt < 0 || (!uninitialized && dt == 0))
        {
            throw new IllegalArgumentException("Finite measurement and a valid time interval required");
        }

        if (uninitialized)
        {
            filtered = measurement;
            return filtered;
        }

        double alpha = -Math.expm1(-dt / timeConstant);
        double next = (1 - alpha) * filtered + alpha * measurement;
        if (!Double.isFinite(next))
        {
            throw new ArithmeticException("Non-finite filter result");
        }
        filtered = next;
        return filtered;
    }
}
$atlas_text$, $atlas_text$MODEL NUMERIC JAVA — TimeBasedEma.java. Pentru mostre validate. dt=0 este permis la inițializare; un interval invalid ulterior produce excepție. Modelul acceptă pauze lungi dacă intrarea poate fi tratată ca fiind constantă pe acea durată. Pentru control în FTC, folosește VelocityEma și contractul de prospețime.$atlas_text$),
  (2199, 628, $atlas_text$1024fb718a3b2069844af24103ba7472$atlas_text$, $atlas_text$1024fb718a3b2069844af24103ba7472$atlas_text$, $atlas_text$9f08fc106db7b653f7d5da93d5ec3bb0$atlas_text$, $atlas_text$9f08fc106db7b653f7d5da93d5ec3bb0$atlas_text$, $atlas_text$// Variabilele sampleTicksPerSecond, sampleNanos și nowNanos provin din stratul de achiziție.
VelocityEma.Result sample = ema.observe(sampleTicksPerSecond, sampleNanos, nowNanos);
telemetry.addData("raw ticks/s", sampleTicksPerSecond);
telemetry.addData("EMA status", sample.status);
if (sample.status == VelocityEma.Status.VALID)
{
    telemetry.addData("EMA ticks/s", sample.ticksPerSecond);
}
// Pentru STALE sau INVALID, nu confirma READY și aplică politica mecanismului.
$atlas_text$, $atlas_text$FRAGMENT — într-un OpMode. ema este o instanță VelocityEma. sampleTicksPerSecond și sampleNanos aparțin aceleiași observații. sampleNanos și nowNanos folosesc același ceas monoton. Păstrează măsurarea brută și statusul în log.$atlas_text$);

do $apply$
declare
  item record;
  patch record;
  g_body text;
  t_body text;
  g_new text;
  t_new text;
begin
  for item in select * from audit_node_baseline order by public_id loop
    select content into strict g_body from public.atlas_nodes
      where project_id='ftc-main' and id=item.public_id and content_format='html' for update;
    select content into strict t_body from public.atlas_team_nodes
      where project_id='ftc-main' and team_id=1 and id=item.team_node_id
        and source_public_node_id=item.public_id and content_format='html' for update;
    if md5(g_body) is distinct from item.public_hash or md5(t_body) is distinct from item.team_hash then
      raise exception 'Lesson % changed since audit snapshot',item.public_id;
    end if;
    for patch in select * from audit_text_patches where public_id=item.public_id order by seq loop
      if cardinality(string_to_array(g_body,patch.old_html)) <> 2
         or cardinality(string_to_array(t_body,patch.old_html)) <> 2 then
        raise exception 'Lesson % patch % did not match exactly once in both copies',item.public_id,patch.seq;
      end if;
      g_new := replace(patch.new_html,'{{ema}}','https://ftcprogrammingatlas.com/node/999522');
      t_new := replace(patch.new_html,'{{ema}}','https://ftcprogrammingatlas.com/#team-1-node-68');
      g_body := replace(g_body,patch.old_html,g_new);
      t_body := replace(t_body,patch.old_html,t_new);
    end loop;
    update public.atlas_nodes set content=g_body
      where project_id='ftc-main' and id=item.public_id and content is distinct from g_body;
    update public.atlas_team_nodes set content=t_body
      where project_id='ftc-main' and team_id=1 and id=item.team_node_id and content is distinct from t_body;
  end loop;

  for item in select * from audit_snippet_patches order by public_id loop
    if not exists (
      select 1 from public.atlas_global_publication_map
      where project_id='ftc-main' and source_team_id=1 and entity_kind='code'
        and public_id=item.public_id and source_id=item.team_snippet_id
    ) then raise exception 'Snippet % publication mapping changed',item.public_id; end if;
    update public.atlas_node_code_snippets set code=item.new_code, description=item.new_description
      where project_id='ftc-main' and id=item.public_id and md5(code)=item.public_hash
        and md5(description)=item.public_description_hash;
    if not found then raise exception 'Global snippet % changed since audit snapshot',item.public_id; end if;
    update public.atlas_team_node_code_snippets set code=item.new_code, description=item.new_description
      where project_id='ftc-main' and team_id=1 and id=item.team_snippet_id and md5(code)=item.team_hash
        and md5(description)=item.team_description_hash;
    if not found then raise exception 'Team snippet % changed since audit snapshot',item.team_snippet_id; end if;
  end loop;

  update public.atlas_nodes set difficulty_id=3, tag='Advanced'
    where project_id='ftc-main' and id=999682 and difficulty_id=1 and tag='Beginner';
  if not found then raise exception 'Motor model public difficulty changed since audit snapshot'; end if;
  update public.atlas_team_nodes set team_difficulty_id=3, tag='Advanced'
    where project_id='ftc-main' and team_id=1 and id=227 and source_public_node_id=999682
      and team_difficulty_id=1 and tag='Beginner';
  if not found then raise exception 'Motor model team difficulty changed since audit snapshot'; end if;

  update public.atlas_team_nodes t
    set source_snapshot=public.atlas_public_source_snapshot('ftc-main',n.public_id)
    from audit_node_baseline n
    where t.project_id='ftc-main' and t.team_id=1 and t.id=n.team_node_id;
end
$apply$;

commit;

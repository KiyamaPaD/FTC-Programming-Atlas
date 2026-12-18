> Checkpoint 19 decembrie 2026: extensiile tehnice CSE-01–35 și Field View sunt publicate în EN în cele 15 lecții existente. CSE-36 este arhivat din fluxul de lectură pentru a respecta eliminarea exercițiilor. Inventarul de mai jos păstrează istoricul ramurii; starea curentă și următorul departament sunt în [raportul EN](../audits/2026-12-19-english/README.md) și [planul de etape](../plans/department-sequence.md).

# CSE — RO înainte de EN

**Stare curentă, 18 decembrie 2026:** toate cele 36 de teme au secțiuni RO în nodurile existente; inventar automat 36/36, fără duplicate. Acoperirea parțială și verificările restante sunt păstrate în [closure-ro.md](closure-ro.md). Nu mai sunt teme RO noi din acest roadmap. Auditul aprofundat, EN și probele hardware/media rămân separate. [robot-recovery-challenge-ro.md](robot-recovery-challenge-ro.md) este fișă de evaluare neadministrată.

## Istoricul integrărilor

Primele șase teme sunt integrate în nodurile Global existente, cu păstrarea textului și resurselor anterioare:

| Temă | Nod | Migrare |
| --- | --- | --- |
| CSE-01 — Arhitectura sistemului de control | 999586 | 20261215031000_cse_architecture_ro.sql |
| CSE-02 — Control Hub în profunzime | 999483 | 20261215140000_cse_control_hub_ro.sql |
| CSE-03 — Expansion Hub și RS485 | 999529 | 20261215143000_cse_expansion_rs485_ro.sql |
| CSE-04 — Driver Hub | 999573 | 20261215150000_cse_driver_hub_ro.sql |
| CSE-05 — Alimentare și defecte | 999490 | 20261215153000_cse_power_faults_ro.sql |
| CSE-06 — Stație de diagnostic HDMI | 999493 | 20261215160000_cse_hdmi_diagnostics_ro.sql |

CSE-05 trimite și către 999681 (Electricitate pentru FTC) și 999517 (Current-Aware Motor Control). Nu sunt create noduri duplicate.

Extensiile sunt RO. EN anterior este păstrat cu note explicite privind extensiile netraduse; traducerea urmează după etapa RO. Global conține documentație și exemple neutre, fără incidente private. Laboratoarele hardware și media suplimentară rămân de verificat. Integrarea primelor șase teme nu încheie ramura de 36 de teme.

Mostra CSE-01-arhitectura-RO-draft.md este versiunea editorială inițială; corpul live extins este definit în migrare și se citește la https://ftcprogrammingatlas.com/node/999586. Progresul detaliat este în docs/master-audit-tracker.md.

CSE-07 are nucleul documentat RO integrat în 999493 prin 20261215163000_cse_android_settings_ro.sql. Auditul vizual complet pe versiuni OS rămâne DEVICE AUDIT PENDING / MEDIA REQUIRED; nu este declarat complet. Căile și defaulturile neconfirmate sunt marcate explicit. CSE-08 este integrat în Global 999469 prin 20261215170000_cse_usb_debugging_ro.sql. Procedurile sunt documentate; defaulturile, capturile și verificarea pe dispozitiv rămân deschise, versiunea OS nefiind cunoscută. CSE-09 — Apps, Storage & Permissions este publicat în RO în 999493 prin 20261215173000_cse_apps_storage_permissions_ro.sql. Secțiunea și nota EN au fost confirmate după aplicarea migrării. Verificarea hardware și capturile OS rămân deschise. CSE-10 — Android Boot, Services & Crash Loops este integrat în RO în 999530 prin 20261215180000_cse_boot_crash_loops_ro.sql. Validarea hardware și media suplimentară rămân deschise. CSE-11 — Firmware vs OS vs Software vs SDK este integrat în RO în 999586 prin 20261215183000_cse_firmware_os_sdk_ro.sql. Secțiunea și nota EN sunt confirmate în DB. Validarea pe dispozitiv rămâne deschisă. CSE-12 — REV Hardware Client 1 are workflow-ul legacy RO integrat în 999493 prin 20261215190000_cse_rhc1_workflow_ro.sql. Pagina REV consultată marchează RHC1 end of life; capitolul nu îl recomandă implicit pentru stații noi. Turul vizual complet și probele pe dispozitive rămân deschise. CSE-13 — REV Hardware Client 2 are workflow-ul RO pe versiuni integrat în 999493 prin 20261215193000_cse_rhc2_workflow_ro.sql. Reper documentar RHC2 1.5.0; turul vizual și probele pe dispozitive rămân deschise. Compatibilitatea RC pe telefoane este legată de adăugarea din 1.4.4; cerința generică 26.x nu este extinsă la Lynx/DUO. CSE-14 — Firmware Updates & Recovery este integrat în RO în 999493 prin 20261215200000_cse_firmware_recovery_ro.sql. Recovery ION este delimitat de procedurile DUO; validarea pe dispozitive și capturile rămân deschise. CSE-15 — Backup, Restore & Version Management este integrat în RO în 999493 prin 20261215203000_cse_baseline_backup_restore_ro.sql. Șablonul [robot-baseline-template.md](robot-baseline-template.md) este legat din lecție. Verificarea locală de fișiere nu este restore hardware; validarea pe dispozitive rămâne deschisă. CSE-16 — TCP/IP & Networking Fundamentals este integrat în RO în 999574 prin 20261215210000_cse_networking_fundamentals_ro.sql. Laboratorul local de URL/subrețea a trecut; conectivitatea și validarea pe dispozitive rămân deschise. CSE-17 — Control Hub Access Point este integrat în RO în 999574 prin 20261215213000_cse_control_hub_access_point_ro.sql. Include identificare, acces local, setări și recuperare Wi-Fi documentate, cu diferențele RHC2 față de capturile vechi. Verificarea hardware și capturile proprii rămân deschise. CSE-18 — 2,4 GHz versus 5 GHz, interferență și metrici este integrat în RO în 999574 prin 20261216003000_cse_wireless_bands_metrics_ro.sql. Laboratorul sintetic local a trecut; măsurătorile radio și capturile proprii rămân deschise. CSE-19 — servere HTTP, porturi și conflicte de bind este integrat în RO în 999530 prin 20261216110000_cse_http_bind_conflicts_ro.sql, cu trimitere către 999574. Laboratorul local de conflict/eliberare a endpoint-ului a trecut; verificarea Android și a integrării bibliotecilor rămâne deschisă. CSE-20 — Wireless Diagnostics este integrat în RO în 999574 prin 20261216113000_cse_wireless_diagnostics_ro.sql. Include protocolul, dosare fictive și [wireless-diagnostic-report-template.md](wireless-diagnostic-report-template.md). Măsurătorile și capturile proprii rămân deschise; Modulul IV nu este declarat complet validat hardware. CSE-21 — Android Debug Bridge are nucleul RO documentat în 999469 prin 20261216120000_cse_adb_station_usb_ro.sql. Completează CSE-08 cu stația Platform-Tools, CMD/PowerShell, PATH și selecția transportului USB. Comenzile Windows/ADB și hardware-ul nu au fost executate în această etapă; validarea rămâne deschisă. CSE-22 — Logcat & Stack Trace Analysis este integrat în RO în 999530 prin 20261217200000_cse_logcat_stacktrace_ro.sql. Include export, filtre și lanțuri de excepții, cu exemple fictive; validarea ADB/IDE pe dispozitive rămâne deschisă. Urmează CSE-23 — Processes, Threads, CPU & Memory. Mai sunt 14 teme RO noi până la CSE-36; auditul final, EN și verificările restante sunt etape separate.

## Ordinea următoarelor ramuri

Se continuă CSE până la CSE-36 și etapele de închidere. Setul Field View este planificat numai după întreaga ramură CSE, conform instrucțiunii utilizatorului. Cerințele viitoare sunt păstrate în [field-view-after-cse.md](../plans/field-view-after-cse.md); nu sunt declarate implementate sau verificate tehnic.


## Lotul CSE-23–27

Integrat în RO prin 20261217210000_cse_23_27_android_axon_servo_ro.sql: CSE-23 în 999547, CSE-24 în 999531, CSE-25–26 în 999511 și CSE-27 în 999474. Cinci extensii, aproximativ 5278 de cuvinte, fără noduri duplicate. Conținutul anterior și EN sunt păstrate, cu marcaje EN pending pentru extensii.

Nucleele documentate nu certifică validarea fizică sau turul vizual complet MK2. Modelul de coadă și calculele duty cycle sunt sintetice, nu teste hardware. Starea detaliată și sursele sunt în tracker.

**Următorul lot: CSE-28–32. Rămân 9 teme RO noi**, apoi auditul de închidere și EN, cu verificările hardware/media restante păstrate explicit.


## Lotul CSE-28–32

Publicat prin 20261218001000_cse_28_32_servo_hub_recovery_ro.sql: Servo Hub în 999474, catalog LED în 999586, izolare în 999490, software recovery în 999530, comunicații în 999574. Aproximativ 4600 de cuvinte noi. 156 de teste și release/build mobil trecute. Catalogul LED este condiționat de versiune; probele fizice și media rămân deschise.

Urmează ultimul lot: **CSE-33–36, patru teme RO**. EN și verificările restante sunt etape separate.


## Ultimul lot, CSE-33–36

Integrat prin 20261218110000_cse_33_36_reliability_capstone_ro.sql: cazuri publice/scenarii în 999530, mentenanță și protocoale de meci în 999514, challenge în 999586. Aproximativ 3333 de cuvinte noi. Nu sunt revendicate incidente private, validare fizică sau promovarea unui examen. Lista de 36 este închisă ca inventar de teme; vezi [closure-ro.md](closure-ro.md) pentru stările și limitele efective.

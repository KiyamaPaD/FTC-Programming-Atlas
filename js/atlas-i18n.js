import { fetchPublicTranslations } from './atlas-translations.mjs?v=164'
import { readAtlasLanguage, persistAtlasLanguage } from './atlas-language.mjs?v=165'
// FTC Programming Atlas
// v165 · English FTC Android Studio workflow
//
// Source language: Romanian
// Secondary language: English
//
// This module is deliberately isolated from atlas-script.js:
// - static interface text is translated client-side;
// - English node title/documentation and relationship-label translations
//   are stored in public.atlas_translations;
// - missing translations fall back to Romanian;
// - language preference is persisted in localStorage.

const SUPABASE_URL = 'https://sznohntrlyynbhdigdgb.supabase.co'
const SUPABASE_KEY = 'sb_publishable_Qv7L9k8PD2zN1LKuXXHzMQ_FfGDR_e4'
const PROJECT_ID = 'ftc-main'
const AUTH_STORAGE_KEY = 'sb-sznohntrlyynbhdigdgb-auth-token'
const LANGUAGE_STORAGE_KEY = 'ftc_atlas_language_v1'
const SECONDARY_LANGUAGE = 'en'

const SUPPORTED_LANGUAGES = new Set(['ro', 'en'])

const UI_EN = new Map(Object.entries({
  "Te poți autentifica prin email. Folosește adresa pe care ai primit invitația la echipă.": "Sign in by email. Use the address that received your team invitation.",
  "Cont Atlas": "Atlas account",
  "Profilul tău": "Your profile",
  "Adresa de email": "Email address",
  "nume@exemplu.ro": "name@example.com",
  "Trimite linkul de autentificare": "Send sign-in link",
  "Am deja un cod sau un token": "I already have a code or token",
  "Cod sau token din email": "Code or token from email",
  "Verifică și intră": "Verify and sign in",
  "Deconectare": "Sign out",
  "Se trimite emailul…": "Sending email…",
  "Verifică emailul. Poți deschide linkul primit sau copia codul aici.": "Check your email. Open the link or paste the code here.",
  "Emailul de autentificare nu a putut fi trimis.": "The sign-in email could not be sent.",
  "Se verifică codul…": "Verifying code…",
  "Introdu adresa de email și codul sau tokenul primit.": "Enter your email address and the code or token you received.",
  "Codul nu a putut fi verificat.": "The code could not be verified.",
  "Te-ai autentificat.": "You’re signed in.",
  "Se închide sesiunea…": "Signing out…",
  "Te-ai deconectat.": "You’re signed out.",
  "Deconectarea a eșuat.": "Could not sign out.",
  "Editor activ": "Editor active",
  "Atlas public": "Public Atlas",
  "Harta echipei": "Team map",
  "Roadmap-uri": "Roadmaps",
  "Actualizează": "Refresh",
  "Membri și invitații": "Members and invites",
  "Setările echipei": "Team settings",
  "Roluri și acces la departamente": "Roles and department access",
  "Datele echipei și departamentele active": "Team details and active departments",
  "Vezi invitațiile": "View invitations",
  "Registrul echipei": "Team directory",
  "Caută membri": "Search members",
  "Nume, rol sau departament": "Name, role or department",
  "Filtrează după rol": "Filter by role",
  "Toate rolurile": "All roles",
  "Membri activi": "Active members",
  "Invitații în așteptare": "Pending invitations",
  "Dezactivat": "Inactive",
  "Niciun membru nu corespunde filtrelor.": "No members match these filters.",
  "Nu există invitații în așteptare.": "There are no pending invitations.",
  "Copiază linkul": "Copy link",
  "Alege rolul și departamentele înainte să generezi linkul.": "Choose the role and departments before generating an invite link.",
  "Poate consulta materialele din departamentele alocate.": "Can read material in assigned departments.",
  "Poate edita în departamentele alocate. Alege cel puțin unul.": "Can edit in assigned departments. Select at least one.",
  "Poate edita în toate departamentele echipei.": "Can edit in every team department.",
  "Poate edita în toată echipa și administra membrii, invitațiile și setările.": "Can edit across the team and manage members, invites and settings.",
  "Salvează modificările": "Save changes",
  "Invitație creată. Linkul a fost copiat.": "Invitation created. The link was copied.",
  "Invitație creată. Linkul este disponibil în lista de invitații.": "Invitation created. The link is available in the invites list.",
  "Închide administrarea echipelor": "Close team management",
  "Închide previzualizarea rolului": "Close role preview",
  "Închide membrii și accesul": "Close members and access",
  "Caută în documentație": "Search documentation",
  "Registrul echipei nu a putut fi încărcat.": "The team directory could not be loaded.",
  "Închide setările echipei": "Close team settings",
  "Citit": "Read",
  "Am citit acest nod": "I have read this node",
  "✓ Citit": "\u2713 Read",
  "Echipă": "Team",
  "Formule LaTeX": "LaTeX formulas",
  "Șablon": "Preset",
  "Afișare": "Display",
  "În text": "Inline",
  "Bloc separat": "Display block",
  "Sursă LaTeX": "LaTeX source",
  "Previzualizare formulă": "Formula preview",
  "Inserează formula": "Insert formula",
  "Copiază LaTeX": "Copy LaTeX",
  "Copiază pentru Atlas": "Copy for Atlas",
  "Tabel cu derulare orizontală": "Horizontally scrollable table",
  "Se încarcă bifele…": "Loading read markers\u2026",
  "Bifele nu au putut fi încărcate.": "Read markers could not be loaded.",
  "Bifa nu a putut fi salvată. Încearcă din nou.": "The read marker could not be saved. Try again.",
  "Reîncearcă": "Try again",
  "Bifa este personală și apare în toate roadmap-urile acestui nod.": "Your read marker appears in every roadmap containing this node.",
  "Deschide un traseu și bifează nodurile citite. Bifa se sincronizează cu documentația și harta.": "Open a roadmap and check the nodes you have read. Read markers are shared with the document and map.",
  "Roadmaps globale": "Global Roadmaps",
  "Colecția Programming, explicată și îngrijită de InfotronX. Citești fără cont; autentifică-te pentru a salva progresul. Progresul echipelor rămâne separat.": "Explore the collection maintained by InfotronX. Read without an account, or sign in to save your progress. Team progress is tracked separately.",

  'Navigare': 'Navigation',
  'Unelte': 'Tools',
  'Comenzi Atlas': 'Atlas controls',
  'Comenzi mobile': 'Mobile controls',
  'Deschide navigarea': 'Open navigation',
  'Deschide Quick Panel': 'Open Quick Panel',
  'Închide meniurile': 'Close menus',
  'Departamente': 'Departments',
  'Bibliotecă': 'Library',
  'Filtre': 'Filters',
  'Hartă': 'Map',
  'Nod': 'Node',
  'Relații': 'Relations',
  'Administrare': 'Manage',
  'Acțiuni': 'Actions',
  'nod · relație · layout': 'node · relation · layout',
  'View as role': 'View as role',
  'Preview rol': 'Role preview',
  'Ieși din preview': 'Exit preview',
  'Simulează interfața și permisiunile pe Atlasul activ.': 'Simulate the interface and permissions on the active Atlas.',
  'Rol': 'Role',
  'Departament simulat': 'Simulated department',
  'Pornește preview': 'Start preview',
  'Anulează': 'Cancel',
  'opțional': 'optional',
  'Documentația echipei · Explore și Roadmaps': 'Team documentation · Explore and Roadmaps',
  'Nicio selecție': 'No selection',
  'Nod selectat': 'Selected node',
  'Relație selectată': 'Selected relation',
  'Documentație Team Atlas.': 'Team Atlas documentation.',
  'Media pentru documentul curent.': 'Media for the current document.',
  'Inserează': 'Insert',
  'Inserează aici': 'Insert here',
  'Announcements': 'Announcements',
  'Istoric': 'History',
  'Layout': 'Layout',
  'Exit layout': 'Exit layout',
  'Editare activă': 'Editing active',
  'Alege sursa': 'Choose source',
  'Alege destinația': 'Choose destination',
  'Auto': 'Auto',
  'Mai multe acțiuni': 'More actions',
  'Ajutor': 'Help',
  'Detalii': 'Details',
  'Surse și referințe': 'Sources & references',
  'Conexiuni': 'Connections',
  'Bibliotecă de cod': 'Code Library',
  'Harta mea': 'My map',
  'Harta oficială': 'Official map',
  'Aranjează nodurile': 'Arrange nodes',
  'Aranjare hartă': 'Arranging your map',
  'Gata': 'Done',
  'Resetează aranjamentul': 'Reset layout',
  'Pozițiile personale se salvează în acest browser.': 'Personal positions are saved in this browser.',
  'Caută exemple de cod': 'Search code examples',
  'Caută PIDF, setPower, PedroPathing…': 'Search PIDF, setPower, PedroPathing…',
  'Toate limbajele': 'All languages',
  'Alege și alte lecții ·': 'Choose more lessons ·',
  'Caută lecții': 'Search lessons',
  'Folosește un nod public ca bază pentru documentația internă a echipei.': 'Use a public lesson as a starting point for your team’s documentation.',
  'Titlu în Team Atlas': 'Title in Team Atlas',
  'Copiază și code snippets': 'Include code examples',
  'Exemplele de cod sunt duplicate și devin independente de nodul public.': 'Your team gets its own editable code examples.',
  'Copiile folosesc lecțiile originale în română. Se preiau referințele, media externă și relațiile dintre lecțiile copiate în același lot. Fișierele rămân disponibile din sursa Global.': 'Copies use the Romanian source lessons. References, external media, and links between lessons in the same batch are included. Files remain accessible from the Global lesson.',

  'Limbaj': 'Language',
  'Mai mult': 'More',
  'Notă': 'Note',
  'Curăță format': 'Clear formatting',
  'Text': 'Text',
  'Salvează documentul': 'Save document',
  'Istoric versiuni': 'Version history',
  'Importă în Team Atlas': 'Copy to Team Atlas',
  'Compară sursa publică': 'Compare public source',
  'Deschide sursa publică': 'Open public source',
  'Copiază link-ul privat': 'Copy private link',
  'Adaugă relație': 'Add relation',
  'Invitații': 'Invitations',
  'Reset filtre': 'Reset filters',
  'Selecție': 'Selection',
  'Fișiere': 'Files',
  'Cod': 'Code',
  '+ Nod': '+ Node',
  '+ Relație': '+ Relation',
  '+ Punct': '+ Point',
  '− Punct': '− Point',
  'Editează': 'Edit',
  'Șterge': 'Delete',
  'Traseu automat': 'Auto route',
  'Verifică': 'Verify',
  'manual interactiv pentru generațiile următoare':
    'interactive manual for future generations',
  'Explorează Atlasul':
    'Explore the Atlas',
  'departament':
    'department',
  'Se încarcă departamentele...':
    'Loading departments...',
  'Nu există departamente active.':
    'No active departments.',
  'Navigare principală':
    'Primary navigation',
  'Explore':
    'Explore',
  'Roadmaps':
    'Roadmaps',
  'Resources':
    'Resources',
  'Announcements':
    'Announcements',
  'Parcursuri recomandate':
    'Recommended paths',
  'Resurse utile':
    'Useful resources',
  'Anunțuri universale':
    'Universal announcements',
  'căutare, filtre și hartă':
    'search, filters and map',
  'Cont':
    'Account',
  'Profil':
    'Profile',
  'login și acces':
    'login and access',
  'Adresa de email este folosită pentru autentificare și controlul accesului.':
    'Your email address is used for authentication and access control.',
  'Click sau tap pe un nod pentru documentație. Folosește scroll pentru zoom și drag pe fundal pentru pan.':
    'Click or tap a node to open its documentation. Use the scroll wheel to zoom and drag the background to pan.',
  'Editor Mode este disponibil doar conturilor autorizate. Controalele de editare nu fac parte din interfața publică.':
    'Editor Mode is available only to authorized accounts. Editing controls are not part of the public interface.',
  'Învață în ordinea care are sens pentru tine.':
    'Learn in the order that makes sense for you.',
  'Roadmap-urile oferă un traseu recomandat prin Atlas, dar nu blochează noduri. Toată documentația publică rămâne accesibilă oricând.':
    'Roadmaps provide a recommended path through the Atlas without locking nodes. All public documentation remains accessible at any time.',
  'Acces liber la toate nodurile':
    'Open access to all nodes',
  'Roadmaps publicate':
    'Published roadmaps',
  'Niciun roadmap publicat momentan.':
    'No roadmap has been published yet.',
  'Roadmap-urile pentru acest departament vor apărea aici, separat de harta de concepte.':
    'Roadmaps for this department will appear here, separately from the concept map.',
  'Poți continua să explorezi toate nodurile direct din Atlas.':
    'You can keep exploring every node directly in the Atlas.',
  'Documentație și resurse care merită păstrate aproape.':
    'Documentation and resources worth keeping close.',
  'Aici vor fi grupate resurse relevante pentru departamentul selectat: documentație oficială, ghiduri și materiale de referință.':
    'Relevant resources for the selected department will be grouped here: official documentation, guides and reference material.',
  'Surse externe + resurse Atlas':
    'External sources + Atlas resources',
  'Nicio resursă publicată momentan.':
    'No resource has been published yet.',
  'Lista va fi organizată pe departamente și topicuri.':
    'The list will be organized by department and topic.',
  'Surse':
    'Sources',
  'Linkuri clare către materialele originale.':
    'Clear links to original material.',
  'Resursele vor putea indica sursa și nodurile relevante din Atlas.':
    'Resources can point to their source and the relevant Atlas nodes.',
  'Actualizări publice importante pentru comunitatea Atlas: Game Manual, sezon, events, resurse și schimbări relevante ale platformei.':
    'Important public updates for the Atlas community: Game Manual, season, events, resources and relevant platform changes.',
  'Niciun anunț publicat momentan.':
    'No announcement has been published yet.',
  'Anunțurile scrise de administratorii Atlasului vor apărea aici și vor rămâne disponibile pentru consultare.':
    'Announcements written by Atlas administrators will appear here and remain available for reference.',
  'Aici sunt grupate resurse relevante pentru departamentul selectat: documentație oficială, ghiduri și materiale de referință.':
    'Relevant resources for the selected department are grouped here: official documentation, guides and reference material.',
  'Deschide sursa':
    'Open source',
  'Deschide resursa':
    'Open resource',
  'Pinned':
    'Pinned',
  'Important':
    'Important',
  'Featured':
    'Featured',
  'Universal':
    'Universal',
  'Public Content':
    'Public Content',
  'Administrează Announcements și Useful Resources. Acest panou este disponibil doar editorilor autorizați.':
    'Manage Announcements and Useful Resources. This panel is available only to authorized editors.',
  '+ Nou':
    '+ New',
  'Announcement nou':
    'New announcement',
  'Resource nou':
    'New resource',
  'Completează datele și publică atunci când este gata.':
    'Complete the details and publish when it is ready.',
  'Rezumat':
    'Summary',
  'Conținut':
    'Content',
  'Link sursă (opțional)':
    'Source link (optional)',
  'Nod asociat (opțional)':
    'Related node (optional)',
  'Data publicării':
    'Publication date',
  'Publicat':
    'Published',
  'Tip':
    'Type',
  'Sursă':
    'Source',
  'Descriere':
    'Description',
  'Ordine':
    'Order',
  'Departamente':
    'Departments',
  'Fără selecție = resursa este universală și apare în toate departamentele.':
    'No selection = the resource is universal and appears in every department.',
  'Activ':
    'Active',
  'Pregătit pentru editare.':
    'Ready to edit.',
  'Curăță':
    'Clear',
  'Se salvează...':
    'Saving...',
  'Salvat.':
    'Saved.',
  'Se șterge...':
    'Deleting...',
  'Șters.':
    'Deleted.',
  'Editează announcement':
    'Edit announcement',
  'Editează resource':
    'Edit resource',
  'Modificările publicate devin vizibile imediat după salvare.':
    'Published changes become visible immediately after saving.',
  'Resursele inactive rămân salvate, dar nu apar public.':
    'Inactive resources remain saved but are not shown publicly.',
  'Adaugă o resursă utilă și alege departamentele unde trebuie să apară.':
    'Add a useful resource and choose the departments where it should appear.',
  'Roadmap Manager':
    'Roadmap Manager',
  'Construiește trasee recomandate. Nodurile rămân mereu accesibile, indiferent de progres.':
    'Build recommended learning paths. Nodes always remain accessible regardless of progress.',
  'Roadmaps publice':
    'Public roadmaps',
  'Ordinea din roadmap este orientativă, nu un sistem de unlock.':
    'Roadmap order is guidance, not an unlock system.',
  '+ Roadmap nou':
    '+ New roadmap',
  'Roadmap nou':
    'New roadmap',
  'Alege departamentul și adaugă nodurile în ordinea recomandată.':
    'Choose the department and add nodes in the recommended order.',
  'Pași recomandați':
    'Recommended steps',
  'Notă scurtă':
    'Short note',
  '+ Adaugă pas':
    '+ Add step',
  'Activ / public':
    'Active / public',
  'Nu ai adăugat încă niciun pas. Roadmap-ul poate fi salvat și completat ulterior.':
    'You have not added any steps yet. The roadmap can be saved and completed later.',
  'Poți reordona pașii fără să blochezi accesul la niciun nod.':
    'You can reorder steps without blocking access to any node.',
  'Roadmap încărcat pentru editare.':
    'Roadmap loaded for editing.',
  'Niciun nod nu este blocat.':
    'No node is locked.',
  'Progresul este salvat în contul tău. Niciun nod nu este blocat.':
    'Your progress is saved to your account. No node is locked.',
  'Toate nodurile sunt accesibile.':
    'All nodes are accessible.',
  'Loghează-te pentru a salva progresul.':
    'Log in to save your progress.',
  'Manage roadmaps':
    'Manage roadmaps',
  'Recommended':
    'Recommended',
  'Optional':
    'Optional',
  'Your Team':
    'Your Team',
  'Team Space':
    'Team Space',
  'Spațiul echipei':
    'Team space',
  'Your Team · Private':
    'Your Team · Private',
  'Rolul tău':
    'Your role',
  'Departamente active':
    'Active departments',
  'Structura echipei':
    'Team structure',
  'Acestea sunt departamentele activate momentan pentru Team Space.':
    'These are the departments currently enabled for Team Space.',
  'Private workspace':
    'Private workspace',
  'Team-only content':
    'Team-only content',
  'Fundația este pregătită pentru note private, resurse interne și team roadmaps. Acestea vor fi adăugate în fazele următoare.':
    'The foundation is ready for private notes, internal resources and team roadmaps. These will be added in the next phases.',
  'Coordination':
    'Coordination',
  'Announcements & tasks':
    'Announcements & tasks',
  'Următoarea extensie poate adăuga anunțuri interne, notificări și coordonare pe departamente.':
    'The next extension can add internal announcements, notifications and department coordination.',
  'Team Space este privat. Datele de aici sunt citibile doar de membrii activi ai echipei și de editorii platformei autorizați.':
    'Team Space is private. Data here can only be read by active team members and authorized platform editors.',
  'Team Setup':
    'Team Setup',
  'Creează sau configurează spațiul privat al echipei. Acest control rămâne separat de interfața publică.':
    'Create or configure the team private space. This control stays separate from the public interface.',
  'Numele echipei':
    'Team name',
  'Descriere':
    'Description',
  'Numele tău în Team Atlas':
    'Your name in Team Atlas',
  'Departamente active':
    'Active departments',
  'Creează prima echipă sau editează echipa curentă.':
    'Create the first team or edit the current team.',
  'Echipă nouă':
    'New team',
  'Solicită echipă':
    'Request a team',
  'Cerere în așteptare':
    'Request pending',
  'Cererea ajunge la Platform Admin pentru aprobare.':
    'The request goes to a Platform Admin for approval.',
  'După aprobare devii Team Leader și poți invita singur membrii echipei.':
    'After approval, you become Team Leader and can invite your own members.',
  'Trimite cererea':
    'Send request',
  'Se trimite cererea...':
    'Sending request...',
  'Cereri de echipă':
    'Team requests',
  'Nicio cerere în așteptare.':
    'No pending requests.',
  'Respinge':
    'Reject',
  '+ Creează direct':
    '+ Create directly',
  'Creare directă de Platform Admin.':
    'Direct creation by Platform Admin.',
  'Creezi direct o echipă și devii Team Leader temporar pentru configurarea inițială.':
    'You are creating a team directly and temporarily become Team Leader for initial setup.',
  'Creezi o echipă nouă în Team Atlas. Vei deveni Team Leader pentru această echipă.':
    'You are creating a new team in Team Atlas. You will become Team Leader for this team.',
  'Completează datele noii echipe.':
    'Complete the new team details.',
  'Editezi configurația Team Atlas pentru echipa selectată.':
    'You are editing the Team Atlas configuration for the selected team.',
  'Se salvează...':
    'Saving...',
  'Salvat.':
    'Saved.',
  'Permisiunile Team Space sunt separate de drepturile de editor ale Atlasului public.':
    'Team Space permissions are separate from public Atlas editor rights.',
  'Niciun departament configurat':
    'No department configured',
  'Nu ai momentan un Team Space activ pe acest cont.':
    'You currently have no active Team Space on this account.',
  'Team invitations':
    'Team invitations',
  'Acceptă':
    'Accept',
  'Refuză':
    'Decline',
  'Members & Invites':
    'Members & Invites',
  'Invită membri, atribuie roluri și configurează departamentele. Invitația este acceptată doar de contul cu email-ul invitat.':
    'Invite members, assign roles and configure departments. An invitation can only be accepted by the account using the invited email.',
  'Membri':
    'Members',
  'Roluri active în Team Atlas':
    'Active Team Atlas roles',
  'Invitații pending':
    'Pending invitations',
  'Linkurile expiră automat':
    'Links expire automatically',
  'Invită un membru':
    'Invite a member',
  'Creează invitația și distribuie link-ul persoanei potrivite.':
    'Create the invitation and share the link with the right person.',
  'Nume afișat':
    'Display name',
  'Departamente':
    'Departments',
  'Atlas nu trimite automat un email separat în această fază. După creare, copiezi link-ul invitației și îl trimiți persoanei. Ea trebuie să se logheze cu exact email-ul invitat.':
    'Atlas does not send a separate invitation email in this phase. After creating the invitation, copy the link and send it to the person. They must log in using exactly the invited email.',
  'Membru activ':
    'Active member',
  'Pregătit.':
    'Ready.',
  'Invitație nouă':
    'New invitation',
  'Creează invitația':
    'Create invitation',
  'Team onboarding':
    'Team onboarding',
  'Un rezumat scurt al rolului tău în documentația Team Atlas.':
    'A short overview of your role in Team Atlas documentation.',
  'Parcurge pașii de mai jos.':
    'Review the steps below.',
  'Mai târziu':
    'Later',
  'Am înțeles · finalizează':
    'Got it · complete',
  'Getting started':
    'Getting started',
  'Start onboarding':
    'Start onboarding',
  'View onboarding':
    'View onboarding',
  'Manage team':
    'Manage team',
  'Team Leader':
    'Team Leader',
  'Coordinator':
    'Coordinator',
  'Mentor':
    'Mentor',
  'Member':
    'Member',
  'Invitație creată. Link-ul a fost copiat.':
    'Invitation created. The link was copied.',
  'Membru actualizat.':
    'Member updated.',
  'Invitație revocată.':
    'Invitation revoked.',
  'Onboarding finalizat.':
    'Onboarding completed.',
  'Team Atlas':
    'Team Atlas',
  'Team settings':
    'Team settings',
  'Members':
    'Members',
  'Departament în Team Atlas':
    'Team Atlas department',
  'Coordinatorii pot edita doar nodurile din departamentele la care sunt asignați.':
    'Coordinators can edit only nodes in departments they are assigned to.',
  'Documentația echipei':
    'Team documentation',
  'Explorează harta și traseele de învățare ale echipei.':
    "Explore the team's map and learning paths.",
  'Harta și traseele de lucru ale echipei.':
    "The team's map and working paths.",
  'Announcements globale':
    'Global announcements',
  'Editor Mode':
    'Editor Mode',
  'Teams & access':
    'Teams & access',
  'Administrează echipele, accesul și Atlasul activ.':
    'Manage teams, access, and the active Atlas.',
  'Platform Admin · echipe, acces și Atlas activ.':
    'Platform Admin · teams, access, and active Atlas.',
  'Setările și accesul echipei tale.':
    'Your team settings and access.',
  'Atlas activ':
    'Active Atlas',
  'Deschide Atlas':
    'Open Atlas',
  'Echipa ta':
    'Your team',
  'administrare platformă':
    'platform administration',
  'settings & access':
    'settings & access',
  'Members & access':
    'Members & access',
  'Roluri, departamente și invitații.':
    'Roles, departments, and invitations.',
  'Nume, număr FTC, descriere și departamente.':
    'Name, FTC number, description, and departments.',
  'Cum folosești Atlasul':
    'How to use the Atlas',
  'Platform Admin · tutorial editabil':
    'Platform Admin · editable tutorial',
  'documentație privată a echipei':
    'private team documentation',
  'Rolul tău nu permite editarea documentației acestei echipe.':
    'Your role does not allow editing this team documentation.',
  'Doar Team Leader, Department Coordinator, Mentor sau Platform Admin poate modifica Team Atlas.':
    'Only a Team Leader, Department Coordinator, Mentor or Platform Admin can edit Team Atlas.',
  'Doar editorii aprobați pot modifica atlasul public.':
    'Only approved editors can edit the public Atlas.',
  'Alege un departament pe care ai voie să îl editezi.':
    'Choose a department you are allowed to edit.',
  'Rolul tău nu permite editarea codului din acest nod.':
    'Your role does not allow editing code in this node.',
  'Rolul tău nu permite editarea acestui nod.':
    'Your role does not allow editing this node.',
  'Rolul tău nu permite ștergerea acestui nod.':
    'Your role does not allow deleting this node.',
  'Nu ai permisiunea de a conecta aceste două noduri.':
    'You do not have permission to connect these two nodes.',
  'Nu ai permisiunea de a edita această relație.':
    'You do not have permission to edit this relationship.',
  'Rolul tău nu permite editarea media din acest nod.':
    'Your role does not allow editing media in this node.',
  'Rolul tău nu permite editarea fișierelor din acest nod.':
    'Your role does not allow editing files in this node.',
  'Taxonomy':
    'Taxonomy',
  'Doar Team Leader, Mentor sau Platform Admin poate modifica taxonomia Team Atlas.':
    'Only a Team Leader, Mentor or Platform Admin can edit Team Atlas taxonomy.',
  'Doar editorii aprobați pot modifica taxonomia Atlasului public.':
    'Only approved editors can edit public Atlas taxonomy.',
  'Copy to Team Atlas':
    'Copy to Team Atlas',
  'Folosește un nod public ca bază pentru documentația internă a echipei.':
    'Use a public node as the starting point for your team documentation.',
  'Echipă':
    'Team',
  'Departament':
    'Department',
  'Titlu în Team Atlas':
    'Title in Team Atlas',
  'Copiază și code snippets':
    'Copy code snippets too',
  'Copiază în Team Atlas':
    'Copy to Team Atlas',
  'Open public source':
    'Open public source',
  'Copiat din Public Atlas':
    'Copied from Public Atlas',
  'Sursă':
    'Source',
  'Poți copia în Team Atlas doar un nod din Atlasul public.':
    'Only a public Atlas node can be copied to Team Atlas.',
  'Nu ai momentan o echipă/departament în care poți crea documentație.':
    'You currently have no team/department where you can create documentation.',
  'Alege echipa și departamentul.':
    'Choose the team and department.',
  'Nu ai drept de editare în departamentul ales.':
    'You do not have edit permission in the selected department.',
  'Nodul public nu mai există.':
    'The public node no longer exists.',
  'Nodul public sursă nu mai este disponibil.':
    'The source public node is no longer available.',
  'Quick Find':
    'Quick Find',
  'Salvate și recente':
    'Saved & Recent',
  'Biblioteci': 'Libraries',
  'Galerie': 'Gallery',
  'Documentație': 'Documentation',
  'Caută în bibliotecă': 'Search library',
  'Caută după titlu, lecție sau sursă…': 'Search by title, lesson, or source…',
  'Mai multe': 'Show more',
  'Saved & Recent':
    'Saved & Recent',
  'Clear recent':
    'Clear recent',
  'Save document':
    'Save document',
  'Remove from saved':
    'Remove from saved',
  'Bookmark-ul nu a putut fi actualizat.':
    'The bookmark could not be updated.',
  'Bookmark-ul nu a putut fi șters.':
    'The bookmark could not be removed.',
  'Documentul public nu mai este disponibil.':
    'The public document is no longer available.',
  'Documentul Team Atlas nu mai este disponibil.':
    'The Team Atlas document is no longer available.',
  'Nu mai ai acces la Team Atlas-ul acestui document.':
    'You no longer have access to this document\'s Team Atlas.',
  'Loghează-te pentru a salva documente Team Atlas.':
    'Sign in to save Team Atlas documents.',
  'Loghează-te pentru a deschide documentația Team Atlas.':
    'Sign in to open Team Atlas documentation.',
  'Compare public source':
    'Compare public source',
  'Open public source':
    'Open public source',
  'Mark source reviewed':
    'Mark source reviewed',
  'Sync selected':
    'Sync selected',
  'Apply public':
    'Apply public',
  'Public changed':
    'Public changed',
  'Team customized':
    'Team customized',
  'Conflict / both changed':
    'Conflict / both changed',
  'Source baseline current':
    'Source baseline current',
  'Public source unavailable':
    'Public source unavailable',
  'Edit layout':
    'Edit layout',
  'Exit layout edit':
    'Exit layout edit',
  'Save layout':
    'Save layout',
  'Discard':
    'Discard',
  'Unsaved changes':
    'Unsaved changes',
  'VIEW MODE':
    'VIEW MODE',
  'EDIT LAYOUT MODE':
    'EDIT LAYOUT MODE',
  'Ai modificări de layout nesalvate. Folosește Save layout sau Discard înainte să schimbi secțiunea.':
    'You have unsaved layout changes. Use Save layout or Discard before changing sections.',
  'Salvează sau folosește Discard înainte să ieși din Layout Edit Mode.':
    'Save or use Discard before leaving Layout Edit Mode.',
  'Nu ai drept de sync pentru acest document.':
    'You do not have permission to sync this document.',
  'Version history':
    'Version history',
  'Restore this version':
    'Restore this version',
  'Indexul documentației':
    'Documentation index',
  'Documentation Index':
    'Documentation Index',
  'Recently updated':
    'Recently updated',
  'Flat list':
    'Flat list',
  'All documents':
    'All documents',
  'Version history este disponibil în Editor Mode pentru documentele pe care le poți edita.':
    'Version history is available in Editor Mode for documents you can edit.',
  'Version history nu a putut fi deschis.':
    'Version history could not be opened.',
  'Versiunea nu a putut fi restaurată.':
    'The version could not be restored.',
  'Documentation Health':
    'Documentation Health',
  'Needs attention':
    'Needs attention',
  'Review queue':
    'Review queue',
  'Missing sources':
    'Missing sources',
  'No primary source':
    'No primary source',
  'Stale':
    'Stale',
  'Thin content':
    'Thin content',
  'Orphaned':
    'Orphaned',
  'No tags':
    'No tags',
  'Public source newer':
    'Public source newer',
  'Quality lens on map':
    'Quality lens on map',
  'Copy report':
    'Copy report',
  'All editable departments':
    'All editable departments',
  'Documentation Health este disponibil în Editor Mode pentru documentele pe care le poți edita.':
    'Documentation Health is available in Editor Mode for documents you can edit.',
  'Sources & review':
    'Sources & review',
  'Review state':
    'Review state',
  'Reviewed':
    'Reviewed',
  'Needs review':
    'Needs review',
  'Not reviewed':
    'Not reviewed',
  'Clear state':
    'Clear state',
  'Save review':
    'Save review',
  'Sources & references':
    'Sources & references',
  'New reference':
    'New reference',
  'Save reference':
    'Save reference',
  'Primary source':
    'Primary source',
  'Referenced by':
    'Referenced by',
  'Related docs':
    'Related docs',
  'Cuprins':
    'Outline',
  'Last edit':
    'Last edit',
  'Nu ai drept de editare pentru metadata acestui document.':
    'You do not have permission to edit this document metadata.',
  'Sursa nu a putut fi salvată.':
    'The source could not be saved.',
  'Sursa nu a putut fi ștearsă.':
    'The source could not be deleted.',
  'Review state nu a putut fi salvat.':
    'The review state could not be saved.',
  'Review state nu a putut fi șters.':
    'The review state could not be cleared.',
  'Copy private Team Atlas link':
    'Copy private Team Atlas link',
  'Link privat copiat':
    'Private link copied',
  'Copiază link-ul privat Team Atlas:':
    'Copy the private Team Atlas link:',
  'Nu ai acces la Team Atlas-ul din acest link.':
    'You do not have access to the Team Atlas in this link.',
  'Nodul Team Atlas din acest link nu mai este disponibil.':
    'The Team Atlas node in this link is no longer available.',
  'Team Index':
    'Team Index',
  'Indexul documentației echipei':
    'Team documentation index',
  'Index':
    'Index',
  'Atlas map':
    'Atlas map',
  'Team documentation index':
    'Team documentation index',
  'Fără categorie':
    'Uncategorized',
  'Private team scope':
    'Private team scope',
  'Team Roadmaps':
    'Team Roadmaps',
  'Parcursuri prin documentația echipei':
    'Recommended paths through team documentation',
  'Roadmaps':
    'Roadmaps',
  'Manage team roadmaps':
    'Manage team roadmaps',
  'Rolul tău nu permite administrarea roadmap-urilor Team Atlas.':
    'Your role does not allow managing Team Atlas roadmaps.',
  'Doar editorii aprobați pot administra roadmap-urile publice.':
    'Only approved editors can manage public roadmaps.',
  'Progresul Team Atlas nu a putut fi salvat.':
    'Team Atlas progress could not be saved.',
  'Copy private Team Atlas link':
    'Copy private Team Atlas link',
  'Creat de':
    'Created by',
  'navigare, editare și relații':
    'navigation, editing and relationships',
  'Neautentificat. Poți citi atlasul, dar pentru editare trebuie login.':
    'Not signed in. You can read the Atlas, but editing requires login.',
  'Neautentificat. Atlasul este în Reader Mode.':
    'Not signed in. The Atlas is in Reader Mode.',
  'Editor Mode activ':
    'Editor Mode active',
  'Logat ca editor':
    'Signed in as editor',
  'Momentan ești în Reader Mode.':
    'You are currently in Reader Mode.',
  'Logat doar pentru view:':
    'Signed in with read-only access:',
  'Trimite magic link':
    'Send magic link',
  'Adresa de email este folosită pentru autentificare și controlul accesului de editor.':
    'Your email address is used for authentication and editor access control.',
  'Toate categoriile':
    'All categories',
  'Toate dificultățile':
    'All difficulty levels',
  'Etichete':
    'Tags',
  'Se încarcă etichetele...':
    'Loading tags...',
  'Arată toate nodurile':
    'Show all nodes',
  'Fit selecția':
    'Fit selection',
  'Editor mode':
    'Editor mode',
  'Editor tools':
    'Editor tools',
  'WASD mută local · F salvează poziția':
    'WASD moves locally · F saves position',
  '+ Nod nou':
    '+ New node',
  'Editează':
    'Edit',
  'Șterge':
    'Delete',
  'Adaugă relație':
    'Add relation',
  'Editează muchie':
    'Edit edge',
  'Șterge muchie':
    'Delete edge',
  'Salvează poziția · F':
    'Save position · F',
  '+ Punct muchie':
    '+ Edge point',
  '− Punct muchie':
    '− Edge point',
  'Traseu automat':
    'Automatic path',
  'Media nod':
    'Node media',
  'Fișiere nod':
    'Node files',
  'Nod cod':
    'Node code',
  'Niciun nod selectat.':
    'No node selected.',
  'Niciun nod deschis':
    'No node open',
  'Apasă pe un nod din hartă ca să vezi documentația completă. Poți muta nodurile, crea relații între ele și folosi harta ca un atlas viu.':
    'Select a node on the map to open its full documentation. You can move nodes, create relationships between them, and use the map as a living Atlas.',
  'Click sau tap pe un nod pentru documentație. Zoom cu scroll și pan cu drag pe fundal. În Editor Mode poți redimensiona nodurile, selecta o muchie, adăuga mai multe puncte și trage fiecare punct numerotat. WASD mută rapid nodul selectat doar local; apasă F sau „Salvează poziția” ca să trimiți o singură actualizare în Supabase. Săgețile păstrează mutarea fină cu salvare directă.':
    'Click or tap a node to open its documentation. Scroll to zoom and drag the background to pan. In Editor Mode you can resize nodes, select an edge, add multiple points, and drag each numbered control point. WASD moves the selected node quickly and locally; press F or “Save position” to send a single update to Supabase. Arrow keys keep precise movement with direct saving.',
  'Creează nod':
    'Create node',
  'Editează nod':
    'Edit node',
  'Adaugi un titlu, o categorie și explicația completă. Poți folosi asta pentru capitole mari, tutoriale, debugging sau concepte de bază.':
    'Add a title, category, and full explanation. Use nodes for major chapters, tutorials, debugging, or fundamental concepts.',
  'Titlu':
    'Title',
  'Categorie':
    'Category',
  'Dificultate':
    'Difficulty',
  'Poți selecta oricâte etichete. Administrarea lor completă va fi în panoul Taxonomy Manager.':
    'You can select any number of tags. Full management is available in the Taxonomy Manager.',
  'Documentație completă':
    'Full documentation',
  'Normal':
    'Normal',
  'Titlu mare':
    'Large heading',
  'Subtitlu':
    'Subheading',
  'Titlu mic':
    'Small heading',
  'Citat / notă':
    'Quote / note',
  'Mărime normală':
    'Normal size',
  'Mic':
    'Small',
  'Mare':
    'Large',
  'Foarte mare':
    'Very large',
  '• Listă':
    '• List',
  '1. Listă':
    '1. List',
  'Poți folosi Bold, Italic, Underline, titluri, dimensiuni de text, liste și linkuri. Paste-ul este sanitizat automat.':
    'You can use bold, italic, underline, headings, text sizes, lists, and links. Pasted content is sanitized automatically.',
  'Relație între':
    'Relation between',
  'Eticheta relației':
    'Relation label',
  'Renunță':
    'Cancel',
  'Salvează':
    'Save',
  'Închide':
    'Close',
  'Upload fișier':
    'Upload file',
  'Imagini și videoclipuri de maximum 50 MB. Sunt salvate în Supabase Storage.':
    'Images and videos up to 50 MB. Files are stored in Supabase Storage.',
  'Fișier':
    'File',
  'Descriere':
    'Description',
  'Încarcă fișierul':
    'Upload file',
  'Link video':
    'Video link',
  'Acceptă YouTube sau un URL HTTPS direct către un fișier video.':
    'Accepts YouTube or a direct HTTPS URL to a video file.',
  'Adaugă linkul':
    'Add link',
  'Încarcă screenshoturi și videoclipuri sau adaugă un link YouTube/direct. Media apare în documentația completă.':
    'Upload screenshots and videos or add a YouTube/direct link. Media appears inside the full documentation.',
  'Încarcă fișiere individuale sau un folder întreg. Structura folderelor este păstrată în documentația nodului.':
    'Upload individual files or an entire folder. Folder structure is preserved in the node documentation.',
  'Fișiere':
    'Files',
  'Selectează unul sau mai multe fișiere: ZIP, PDF, TXT, Java, Python, JSON, XML și alte formate. Maximum 100 MB per fișier.':
    'Select one or more files: ZIP, PDF, TXT, Java, Python, JSON, XML, and other formats. Maximum 100 MB per file.',
  'Încarcă fișierele':
    'Upload files',
  'Folder complet':
    'Complete folder',
  'Alege un folder din PC. Atlas păstrează numele folderului și subfolderele pentru fiecare fișier.':
    'Choose a folder from your computer. The Atlas preserves the folder name and subfolders for every file.',
  'Folder':
    'Folder',
  'Încarcă folderul':
    'Upload folder',
  'Adaugă snippet-uri selectabile și ușor de copiat. Ciornele sunt salvate automat, inclusiv dacă schimbi tab-ul sau browserul reîncarcă pagina.':
    'Add selectable, easy-to-copy snippets. Drafts are saved automatically, even when switching tabs or reloading the browser.',
  'snippet nou':
    'new snippet',
  'Adaugă cod în documentația nodului':
    'Add code to the node documentation',
  'Limbaj':
    'Language',
  'Text simplu':
    'Plain text',
  'Cod':
    'Code',
  'Adaugă snippet-ul':
    'Add snippet',
  'Ciornă salvată automat în browser. Fereastra se închide doar din X, Închide sau Escape.':
    'Draft automatically saved in the browser. The window closes only with X, Close, or Escape.',
  'Administrează categoriile, dificultățile și etichetele.':
    'Manage categories, difficulty levels, and tags.',
  'Categorii':
    'Categories',
  'Dificultăți':
    'Difficulty levels',
  '+ Categorie':
    '+ Category',
  '+ Dificultate':
    '+ Difficulty',
  '+ Etichetă':
    '+ Tag',
  'Adaugă element':
    'Add item',
  'Configurează numele, descrierea, ordinea și vizibilitatea.':
    'Configure the name, description, order, and visibility.',
  'Nume':
    'Name',
  'Ordine':
    'Order',
  'Activ':
    'Active',
  'Inactiv':
    'Inactive',
  'Mută nodurile în':
    'Move nodes to',
  'Anulează':
    'Cancel',
  'Mută și șterge':
    'Move and delete',
  'Tutorial complet de folosire':
    'Complete usage tutorial',
  'Editor Mode: poți modifica tutorialul și salva schimbările pentru toți utilizatorii.':
    'Editor Mode: you can edit the tutorial and save changes for all users.',
  'Reader Mode: poți citi și selecta textul, dar numai editorii îl pot modifica.':
    'Reader Mode: you can read and select the text, but only editors can modify it.',
  'Se încarcă harta.':
    'Loading the Atlas.',
  'Pregătim nodurile, documentația și relațiile dintre concepte.':
    'Preparing nodes, documentation, and relationships between concepts.',
  'Reîncearcă':
    'Retry',
  'Conexiune indisponibilă':
    'Connection unavailable',
  'Atlasul nu a putut fi încărcat':
    'The Atlas could not be loaded',
  'Verifică internetul și încearcă din nou.':
    'Check your internet connection and try again.',
  'Verifică din nou':
    'Check again',
  'Atlas gol':
    'Empty Atlas',
  'Nu există încă noduri':
    'There are no nodes yet',
  'Poți crea primul nod folosind butonul „Nod nou” din Editor Tools.':
    'You can create the first node using the “New node” button in Editor Tools.',
  'Atlasul nu conține momentan documentație publicată.':
    'The Atlas does not currently contain published documentation.',
  'Documentația ocupă tot ecranul. Închide cu X pentru a reveni la hartă.':
    'Documentation uses the full screen. Close with X to return to the map.',
  'Fără documentație încă.':
    'No documentation yet.',
  'Copiat':
    'Copied',
  'Copiază':
    'Copy',
  'Descarcă':
    'Download'
}))

const ATTRIBUTE_EN = new Map(Object.entries({
  'Email pentru magic link...': 'Email for magic link...',
  'Caută topic, categorie, dificultate, etichetă sau text...':
    'Search topic, category, difficulty, tag, or text...',
  'Filtrează după categorie': 'Filter by category',
  'Filtrează după dificultate': 'Filter by difficulty',
  'Formatare documentație': 'Documentation formatting',
  'Tip paragraf': 'Paragraph type',
  'Mărime text': 'Text size',
  'Listă cu buline': 'Bulleted list',
  'Listă numerotată': 'Numbered list',
  'Adaugă link': 'Add link',
  'Șterge formatarea': 'Clear formatting',
  'Scrie aici explicația completă...': 'Write the full explanation here...',
  'Ex: folosește aceleași concepte / depinde de / continuă în':
    'Example: uses the same concepts / depends on / continues in',
  'Închide Media Manager': 'Close Media Manager',
  'Ex: Poziția odometriei': 'Example: Odometry position',
  'Ce trebuie observat în imagine sau video?':
    'What should be noticed in the image or video?',
  'Ex: Test autonom complet': 'Example: Complete autonomous test',
  'Contextul videoclipului...': 'Video context...',
  'Închide managerul de fișiere': 'Close file manager',
  'Închide Nod cod': 'Close Node code',
  'Ex: Configurare motor cu encoder': 'Example: Motor configuration with encoder',
  'Explică unde se folosește și ce trebuie observat.':
    'Explain where it is used and what should be noticed.',
  'Lipește sau scrie codul aici...': 'Paste or write code here...',
  'Închide Taxonomy Manager': 'Close Taxonomy Manager',
  'Tipul taxonomiei': 'Taxonomy type',
  'Închide editorul': 'Close editor',
  'Toggle controls': 'Toggle controls'
}))


// v53 · Full English UI coverage
const UI_EN_V53 = new Map(Object.entries({
  "Fără etichete": "No tags",
  "relații": "relationships",
  "documentație": "documentation",
  "nod cod": "node code",
  "Snippet-uri de cod": "Code snippets",
  "Adaugă cod": "Add code",
  "Acest nod nu are încă exemple de cod.": "This node does not have any code examples yet.",
  "Screenshoturi și videoclipuri": "Screenshots and videos",
  "Administrează": "Manage",
  "fișiere": "files",
  "Fișiere": "Files",
  "Fișiere și foldere": "Files and folders",
  "Adaugă fișiere": "Add files",
  "Poți atașa arhive, PDF-uri, proiecte, configurații, surse și foldere întregi.": "You can attach archives, PDFs, projects, configuration files, source files, and complete folders.",
  "Nicio relație încă": "No relationships yet",
  "Poți adăuga una din Editor Mode.": "You can add one from Editor Mode.",
  "Niciun snippet încă": "No snippets yet",
  "Scrie sau lipește primul exemplu folosind formularul de mai sus.": "Write or paste the first example using the form above.",
  "Fiecare exemplu apare în documentație cu buton de copiere.": "Each example appears in the documentation with a copy button.",
  "Imaginile și videoclipurile apar sub documentația nodului.": "Images and videos appear below the node documentation.",
  "Nicio imagine sau filmare": "No images or videos yet",
  "Încarcă un screenshot/video ori adaugă un link YouTube.": "Upload a screenshot/video or add a YouTube link.",
  "Niciun fișier atașat": "No attached files",
  "Poți încărca fișiere individuale sau un folder întreg.": "You can upload individual files or a complete folder.",
  "Creează relație": "Create relationship",
  "Editează relație": "Edit relationship",
  "Conexiunea este reală și editabilă. Poți să-i dai o etichetă clară, ca să aibă sens vizual și logic.": "The connection is real and editable. Give it a clear label so the relationship makes sense visually and logically.",
  "Schimbi eticheta fără să pierzi conexiunea dintre noduri.": "Change the label without losing the connection between the nodes.",
  "Fără categorie": "No category",
  "Nespecificată": "Unspecified",
  "Nu există etichete active.": "There are no active tags.",
  "Nu există etichete. Le vom administra din Taxonomy Manager.": "There are no tags yet. Manage them from the Taxonomy Manager.",
  "Alege categoria": "Choose category",
  "Alege dificultatea": "Choose difficulty",
  "Fără descriere.": "No description.",
  "Mută în sus": "Move up",
  "Mută în jos": "Move down",
  "Dezactivează": "Deactivate",
  "Activează": "Activate",
  "Poți edita, dezactiva, reordona sau șterge în siguranță.": "You can edit, deactivate, reorder, or safely delete items.",
  "Modificările apar imediat în filtre și în editorul nodurilor.": "Changes appear immediately in filters and in the node editor.",
  "Numele și ordinea pot fi schimbate ulterior din acest panou.": "The name and order can be changed later from this panel.",
  "Elementul nu mai există.": "The item no longer exists.",
  "Nu poți șterge ultimul element de acest tip. Creează mai întâi un înlocuitor sau dezactivează-l.": "You cannot delete the last item of this type. Create a replacement first or deactivate it.",
  "Alege un înlocuitor.": "Choose a replacement.",
  "Nodul nu mai există.": "The node no longer exists.",
  "Titlu afișat": "Display title",
  "Implicit: numele fișierului": "Default: file name",
  "Ce conține fișierul?": "What does the file contain?",
  "Imagine": "Image",
  "Videoclip": "Video",
  "Fișier indisponibil": "File unavailable",
  "Deschide videoclipul": "Open video",
  "Rădăcina nodului": "Node root",
  "Indisponibil": "Unavailable",
  "Explică exemplul...": "Explain the example...",
  "Copiază": "Copy",
  "Descarcă": "Download",
  "Ciornă salvată automat în acest browser.": "Draft automatically saved in this browser.",
  "Am restaurat automat ciorna nesalvată.": "The unsaved draft was restored automatically.",
  "Am restaurat modificările nesalvate.": "Unsaved changes were restored automatically.",
  "Selectează mai întâi o muchie.": "Select an edge first.",
  "Muchia selectată nu mai există.": "The selected edge no longer exists.",
  "Selectează mai întâi un nod.": "Select a node first.",
  "Adaugă relație": "Add relationship",
  "Anulează": "Cancel",
  "Mod relație activ": "Relationship mode active",
  "Folosește „+ Punct muchie”, apoi trage fiecare punct numerotat.": "Use “+ Edge point”, then drag each numbered point.",
  "Poziție nesalvată": "Unsaved position",
  "Ieși din Editor": "Exit Editor",
  "Se salvează poziția...": "Saving position...",
  "Trebuie să fii autentificat ca editor.": "You must be signed in as an editor.",
  "Doar editorii aprobați pot modifica atlasul.": "Only approved editors can modify the Atlas.",
  "Activează mai întâi Editor Mode.": "Enable Editor Mode first.",
  "Scrie email-ul mai întâi.": "Enter your email first.",
  "Magic link trimis.": "Magic link sent.",
  "Se încarcă harta...": "Loading the Atlas...",
  "Nu există încă noduri": "There are no nodes yet",
  "Nu mai există nimic de făcut undo.": "There is nothing left to undo.",
  "Nu mai există nimic de făcut redo.": "There is nothing left to redo.",
  "Muchia nu a putut fi selectată.": "The edge could not be selected.",
  "Traseul relației nu a putut fi salvat.": "The relationship path could not be saved.",
  "Punctul nu a putut fi adăugat.": "The point could not be added.",
  "Punctul nu a putut fi șters.": "The point could not be removed.",
  "Dimensiunea nodului nu a putut fi salvată.": "The node size could not be saved.",
  "Dimensiunea automată s-ar suprapune peste alt nod.": "The automatic size would overlap another node.",
  "Browserul nu a permis copierea automată.": "The browser did not allow automatic copying.",
  "Elementul media nu a fost șters.": "The media item was not deleted.",
  "Ordinea media nu a fost salvată.": "The media order was not saved.",
  "Fișierul nu a fost șters.": "The file was not deleted.",
  "Ordinea fișierelor nu a fost salvată.": "The file order was not saved.",
  "Snippet-ul de cod nu a fost șters.": "The code snippet was not deleted.",
  "Ordinea snippet-urilor nu a fost salvată.": "The code snippet order was not saved.",
  "Ordinea nu a putut fi salvată.": "The order could not be saved.",
  "Elementul nu a putut fi înlocuit și șters.": "The item could not be replaced and deleted.",
  "Muchia nu a fost ștearsă.": "The edge was not deleted.",
  "Eroare la ștergerea media.": "Error deleting media.",
  "Eroare la salvarea fișierului.": "Error saving the file.",
  "Eroare la ștergerea fișierului.": "Error deleting the file.",
  "Eroare la reordonarea fișierelor.": "Error reordering files.",
  "Eroare la ștergerea codului.": "Error deleting code.",
  "Eroare la ștergere.": "Delete error.",
  "Eroare la ștergerea relației.": "Error deleting the relationship.",
  "Eroare la ștergerea muchiei.": "Error deleting the edge.",
  "Eroare la adăugarea codului.": "Error adding code.",
  "Eroare la adăugarea linkului.": "Error adding the link.",
  "Eroare la ștergerea elementului.": "Error deleting the item.",
  "Alege mai întâi o imagine sau un videoclip.": "Choose an image or video first.",
  "Sunt acceptate numai imagini și videoclipuri.": "Only images and videos are accepted.",
  "Format neacceptat. Folosește JPG, PNG, WEBP, GIF, MP4, WebM sau MOV.": "Unsupported format. Use JPG, PNG, WEBP, GIF, MP4, WebM, or MOV.",
  "Fișierul depășește limita de 50 MB.": "The file exceeds the 50 MB limit.",
  "Fișier încărcat cu succes.": "File uploaded successfully.",
  "Se adaugă linkul...": "Adding link...",
  "Link adăugat cu succes.": "Link added successfully.",
  "Elementul media nu mai există.": "The media item no longer exists.",
  "Se salvează textul...": "Saving text...",
  "Titlul și descrierea au fost salvate.": "Title and description saved.",
  "Se șterge elementul...": "Deleting item...",
  "Element șters.": "Item deleted.",
  "Se salvează ordinea...": "Saving order...",
  "Ordinea a fost salvată.": "Order saved.",
  "Alege cel puțin un fișier.": "Choose at least one file.",
  "Batch-ul depășește limita totală de 500 MB.": "The batch exceeds the 500 MB total limit.",
  "Fișierul nu mai există.": "The file no longer exists.",
  "Se șterge fișierul...": "Deleting file...",
  "Fișier șters.": "File deleted.",
  "Scrie sau lipește codul înainte de salvare.": "Write or paste code before saving.",
  "Se salvează snippet-ul...": "Saving snippet...",
  "Snippet-ul a fost adăugat.": "Snippet added.",
  "Snippet-ul nu mai există.": "The snippet no longer exists.",
  "Se șterge snippet-ul...": "Deleting snippet...",
  "Snippet șters.": "Snippet deleted.",
  "Se salvează...": "Saving...",
  "Selectează codul": "Select code",
  "Salvează tutorialul": "Save tutorial",
  "Conținut tutorial": "Tutorial content",
  "Alegi separat categoria, dificultatea și etichetele. Nodul este poziționat automat într-un loc liber.": "Choose the category, difficulty, and tags separately. The node is automatically positioned in a free location.",
  "Modifici categoria, dificultatea, etichetele și documentația într-un singur loc.": "Edit the category, difficulty, tags, and documentation in one place.",
  "Documentația este prea mare. Limita este 150.000 de caractere HTML.": "The documentation is too large. The limit is 150,000 HTML characters.",
  "Nodul selectat nu mai există.": "The selected node no longer exists.",
  "Nodul sursă nu mai există.": "The source node no longer exists.",
  "Muchia pe care încerci să o editezi nu mai există.": "The edge you are trying to edit no longer exists.",
  "Relația nu mai există.": "The relationship no longer exists.",
  "Modul relație nu a putut fi schimbat.": "Relationship mode could not be changed."
}))

for (const [source, target] of UI_EN_V53) {
  UI_EN.set(source, target)
}

const ATTRIBUTE_EN_V53 = new Map(Object.entries({
  "Mută în sus": "Move up",
  "Mută în jos": "Move down",
  "Fișiere": "Files",
  "Nod cod": "Node code",
  "Deschide documentația": "Open documentation",
  "Închide": "Close"
}))

for (const [source, target] of ATTRIBUTE_EN_V53) {
  ATTRIBUTE_EN.set(source, target)
}

;[
  ['Verifică codul', 'Verify code'],
  ['Trimite cod / link', 'Send code / link'],
  ['Email trimis. Deschide linkul primit sau introdu codul / tokenul în câmpul de verificare.', 'Email sent. Open the link you received or enter the code / token in the verification field.'],
  ['Introdu email-ul și codul / tokenul primit pe email.', 'Enter your email and the code / token received by email.'],
  ['Email trimis. Introdu în aplicație codul OTP primit pe email.', 'Email sent. Enter the OTP code from the email in the app.'],
  ['Introdu email-ul și codul OTP primit pe email.', 'Enter your email and the OTP code from the email.'],
  ['Autentificare reușită.', 'Signed in successfully.'],
  ['Supabase nu a returnat o sesiune validă.', 'Supabase did not return a valid session.'],
  ['Eroare la verificarea codului.', 'Error verifying the code.']
].forEach(([source, target]) => UI_EN.set(source, target))

;[
  ['Cod OTP...', 'OTP code...'],
  ['Cod OTP / token...', 'OTP code / token...']
].forEach(([source, target]) => ATTRIBUTE_EN.set(source, target))

const TAXONOMY_WORDS_EN = {
  categorie: 'category',
  categorii: 'categories',
  dificultate: 'difficulty level',
  dificultăți: 'difficulty levels',
  etichetă: 'tag',
  etichete: 'tags'
}

function pluralizeEnglish(count, singular, plural = `${singular}s`) {
  return Number(count) === 1 ? singular : plural
}

function translateRuntimeText(value) {
  const text = normalizeUiText(value)
  if (!text) return text

  const openDocument = text.match(/^Deschide documentația:\s*(.+)$/)
  if (openDocument) return `Open documentation: ${openDocument[1]}`
  const exact = UI_EN.get(text)
  if (exact) return exact

  let match

  match = text.match(/^Atlas activ\s*·\s*(.+)$/i)
  if (match) return `Active Atlas · ${match[1]}`

  match = text.match(/^Preview\s*·\s*(Membru|Coordonator departament|Team Leader|Mentor)(.*)$/i)
  if (match) {
    const roleLabels = {
      'membru': 'Member',
      'coordonator departament': 'Department Coordinator',
      'team leader': 'Team Leader',
      'mentor': 'Mentor'
    }
    return `Role preview · ${roleLabels[match[1].toLowerCase()] || match[1]}${match[2]}`
  }

  match = text.match(/^·\s*(Membru|Coordonator departament|Team Leader|Mentor)$/i)
  if (match) {
    const roleLabels = {
      'membru': 'Member',
      'coordonator departament': 'Department Coordinator',
      'team leader': 'Team Leader',
      'mentor': 'Mentor'
    }
    return `· ${roleLabels[match[1].toLowerCase()] || match[1]}`
  }

  match = text.match(/^(\d+)\s*\/\s*(\d+)\s+citite$/i)
  if (match) return `${match[1]} / ${match[2]} read`

  match = text.match(/^Citit: (.+)$/)
  if (match) return `Read: ${match[1]}`

  match = text.match(/^(\d+)\s*\/\s*(\d+)\s+finalizate$/i)
  if (match) return `${match[1]} / ${match[2]} completed`

  match = text.match(/^Echipe și acces\s*·\s*(\d+)$/i)
  if (match) return `Teams & access · ${match[1]}`

  match = text.match(/^(\d+)\s+anunțuri\s*·\s*(\d+)\s+publicate$/i)
  if (match) return `${match[1]} announcements · ${match[2]} published`

  match = text.match(/^(\d+)\s+roadmap-uri\s*·\s*(\d+)\s+active$/i)
  if (match) return `${match[1]} roadmaps · ${match[2]} active`

  match = text.match(/^·?\s*(\d+)\s+roadmap-uri$/i)
  if (match) return `${text.startsWith('·') ? '· ' : ''}${match[1]} roadmaps`

  match = text.match(/^(\d+)\s+pași$/i)
  if (match) return `${match[1]} ${pluralizeEnglish(Number(match[1]), 'step')}`

  match = text.match(/^(\d+)\s+membri activi$/i)
  if (match) return `${match[1]} active ${pluralizeEnglish(Number(match[1]), 'member')}`

  match = text.match(/^·\s*(\d+)\s+invitații în așteptare$/i)
  if (match) return `· ${match[1]} pending ${pluralizeEnglish(Number(match[1]), 'invite')}`

  match = text.match(/^·?\s*(\d+)\s+membri$/i)
  if (match) return `${text.startsWith('·') ? '· ' : ''}${match[1]} ${pluralizeEnglish(Number(match[1]), 'member')}`

  match = text.match(/^·?\s*(\d+)\s+departamente$/i)
  if (match) return `${text.startsWith('·') ? '· ' : ''}${match[1]} ${pluralizeEnglish(Number(match[1]), 'department')}`

  match = text.match(/^(\d+)\s+în așteptare$/i)
  if (match) return `${match[1]} pending`

  match = text.match(/^(\d+)\s+cereri în așteptare$/i)
  if (match) return `${match[1]} pending ${pluralizeEnglish(Number(match[1]), 'request')}`

  match = text.match(/^·\s*(\d+)\s+cereri în așteptare$/i)
  if (match) return `· ${match[1]} pending ${pluralizeEnglish(Number(match[1]), 'request')}`

  match = text.match(/^Revoci invitația pentru\s+(.+)\?$/i)
  if (match) return `Revoke the invitation for ${match[1]}?`

  match = text.match(/^Ultima cerere a fost respinsă:\s*(.+)$/i)
  if (match) return `The last request was rejected: ${match[1]}`

  match = text.match(/^Aprobat\s*·\s*Team #(.+)\.$/i)
  if (match) return `Approved · Team #${match[1]}.`

  match = text.match(/^·\s*expiră\s+(.+)$/i)
  if (match) return `· expires ${match[1]}`

  match = text.match(/^(.+)\s+·\s+trimisă\s+(.+)$/i)
  if (match) return `${match[1]} · submitted ${match[2]}`

  match = text.match(/^(\d+)\s+(categorie|categorii|dificultate|dificultăți|etichetă|etichete)$/i)
  if (match) {
    const count = Number(match[1])
    const word = match[2].toLowerCase()

    if (word === 'categorie' || word === 'categorii') {
      return `${count} ${pluralizeEnglish(count, 'category', 'categories')}`
    }

    if (word === 'dificultate' || word === 'dificultăți') {
      return `${count} ${pluralizeEnglish(count, 'difficulty level', 'difficulty levels')}`
    }

    return `${count} ${pluralizeEnglish(count, 'tag', 'tags')}`
  }

  match = text.match(/^(\d+)\s+(?:etichetă|etichete)\s*·\s*(\d+)\s+relații$/i)
  if (match) {
    const tags = Number(match[1])
    const relations = Number(match[2])
    return `${tags} ${pluralizeEnglish(tags, 'tag')} · ${relations} ${pluralizeEnglish(relations, 'relation')}`
  }

  match = text.match(/^·?\s*(\d+)\s+(nod|noduri)$/i)
  if (match) {
    const count = Number(match[1])
    return `${text.startsWith('·') ? '· ' : ''}${count} ${pluralizeEnglish(count, 'node')}`
  }

  match = text.match(/^(\d+)\s+(fișier|fișiere)$/i)
  if (match) {
    const count = Number(match[1])
    return `${count} ${pluralizeEnglish(count, 'file')}`
  }

  match = text.match(/^(\d+)\s+(cale de folder|căi de folder)$/i)
  if (match) {
    const count = Number(match[1])
    return `${count} ${pluralizeEnglish(count, 'folder path')}`
  }

  match = text.match(/^(\d+)\s+(snippet de cod|snippet-uri de cod)$/i)
  if (match) {
    const count = Number(match[1])
    return `${count} ${pluralizeEnglish(count, 'code snippet')}`
  }

  match = text.match(/^(\d+)\s+(element media|elemente media)$/i)
  if (match) {
    const count = Number(match[1])
    return `${count} media ${pluralizeEnglish(count, 'item')}`
  }

  match = text.match(/^·?\s*(\d+)\s+active\s*·\s*(\d+)\s+utilizări în noduri\.\s*Poți edita, dezactiva, reordona sau șterge în siguranță\.$/i)
  if (match) {
    const active = Number(match[1])
    const usage = Number(match[2])
    return `· ${active} active · ${usage} ${pluralizeEnglish(usage, 'node use')}. You can edit, deactivate, reorder, or safely delete items.`
  }

  match = text.match(/^(\d+)\s+utilizări în noduri\.$/i)
  if (match) {
    const count = Number(match[1])
    return `${count} ${pluralizeEnglish(count, 'node use')}.`
  }

  match = text.match(/^Media\s*·\s*(.+)$/i)
  if (match) return `Media · ${match[1]}`

  match = text.match(/^Fișiere\s*·\s*(.+)$/i)
  if (match) return `Files · ${match[1]}`

  match = text.match(/^(?:Nod cod|Cod)\s*·\s*(.+)$/i)
  if (match) return `Code · ${match[1]}`

  match = text.match(/^Ordine:\s*(.+)$/i)
  if (match) return `Order: ${match[1]}`

  match = text.match(/^Rang:\s*(.+)$/i)
  if (match) return `Rank: ${match[1]}`

  match = text.match(/^Nu există încă\s+(categorii|dificultăți|etichete)\.$/i)
  if (match) {
    const word = TAXONOMY_WORDS_EN[match[1].toLowerCase()] || match[1]
    return `There are no ${word} yet.`
  }

  match = text.match(/^Editează\s+(categorie|dificultate|etichetă)$/i)
  if (match) {
    return `Edit ${TAXONOMY_WORDS_EN[match[1].toLowerCase()] || match[1]}`
  }

  match = text.match(/^Adaugă\s+(categorie|dificultate|etichetă)$/i)
  if (match) {
    return `Add ${TAXONOMY_WORDS_EN[match[1].toLowerCase()] || match[1]}`
  }

  match = text.match(/^\+\s*(Categorie|Dificultate|Etichetă)$/i)
  if (match) {
    const source = match[1].toLowerCase()
    return `+ ${TAXONOMY_WORDS_EN[source] || match[1]}`
  }

  match = text.match(/^Creează o\s+(categorie|dificultate|etichetă)\s+nouă fără să modifici codul\.$/i)
  if (match) {
    return `Create a new ${TAXONOMY_WORDS_EN[match[1].toLowerCase()] || match[1]} without changing the source code.`
  }

  match = text.match(/^Înlocuiește\s+(categorie|dificultate|etichetă)$/i)
  if (match) {
    return `Replace ${TAXONOMY_WORDS_EN[match[1].toLowerCase()] || match[1]}`
  }

  match = text.match(/^Folosită de\s+(\d+)\s+(nod|noduri)\. La ștergere, eticheta este eliminată din noduri, nodurile rămân intacte, iar istoricul Undo\/Redo este resetat pentru siguranță\.$/i)
  if (match) {
    const count = Number(match[1])
    return `Used by ${count} ${pluralizeEnglish(count, 'node')}. When deleted, the tag is removed from the nodes, the nodes remain intact, and Undo/Redo history is reset for safety.`
  }

  match = text.match(/^Folosită de\s+(\d+)\s+(nod|noduri)\. Dacă este în uz, vei putea muta nodurile într-un element înlocuitor înainte de ștergere\. Orice ștergere resetează istoricul Undo\/Redo pentru siguranță\.$/i)
  if (match) {
    const count = Number(match[1])
    return `Used by ${count} ${pluralizeEnglish(count, 'node')}. If it is in use, you can move the nodes to a replacement item before deletion. Any deletion resets Undo/Redo history for safety.`
  }

  match = text.match(/^„(.+)” este folosită de\s+(\d+)\s+(nod|noduri)\. Nodurile vor fi mutate în elementul ales, apoi elementul vechi va fi șters\.$/i)
  if (match) {
    const count = Number(match[2])
    return `“${match[1]}” is used by ${count} ${pluralizeEnglish(count, 'node')}. The nodes will be moved to the selected item, then the old item will be deleted.`
  }

  match = text.match(/^Documentație FTC despre\s+(.+)\s+în FTC Programming Atlas\.$/i)
  if (match) return `FTC documentation about ${match[1]} in FTC Programming Atlas.`

  match = text.match(/^Supabase a răspuns cu eroarea:\s*(.+)$/i)
  if (match) return `Supabase returned an error: ${match[1]}`

  match = text.match(/^Nodul\s+(\d+)\s+nu a fost șters\.$/i)
  if (match) return `Node ${match[1]} was not deleted.`

  match = text.match(/^Poți folosi maximum\s+(\d+)\s+puncte pe o muchie\.$/i)
  if (match) return `You can use a maximum of ${match[1]} points on an edge.`

  match = text.match(/^Deschide documentația:\s*(.+)$/i)
  if (match) return `Open documentation: ${match[1]}`

  match = text.match(/^Sursa:\s*(.+)\. Acum apasă pe nodul destinație\.$/i)
  if (match) return `Source: ${match[1]}. Now select the destination node.`

  match = text.match(/^Se încarcă\s+(.+)\.\.\.$/i)
  if (match) return `Uploading ${match[1]}...`

  match = text.match(/^Pregătim\s+(\d+)\s+(fișier|fișiere)\.\.\.$/i)
  if (match) {
    const count = Number(match[1])
    return `Preparing ${count} ${pluralizeEnglish(count, 'file')}...`
  }

  match = text.match(/^Se încarcă\s+(\d+)\/(\d+):\s*(.+)$/i)
  if (match) return `Uploading ${match[1]}/${match[2]}: ${match[3]}`

  match = text.match(/^(\d+)\s+(fișier încărcat|fișiere încărcate) cu succes\.$/i)
  if (match) {
    const count = Number(match[1])
    return `${count} ${pluralizeEnglish(count, 'file')} uploaded successfully.`
  }

  match = text.match(/^Poți încărca maximum\s+(\d+)\s+de fișiere într-un singur batch\.$/i)
  if (match) return `You can upload at most ${match[1]} files in a single batch.`

  match = text.match(/^„(.+)” depășește limita de 100 MB\.$/i)
  if (match) return `“${match[1]}” exceeds the 100 MB limit.`

  match = text.match(/^Sigur vrei să ștergi muchia\s+"(.+)"\?$/i)
  if (match) return `Are you sure you want to delete the edge "${match[1]}"?`

  match = text.match(/^Sigur vrei să ștergi nodul\s+"(.+)"\?$/i)
  if (match) return `Are you sure you want to delete the node "${match[1]}"?`

  match = text.match(/^Sigur vrei să ștergi\s+„(.+)”\?$/i)
  if (match) return `Are you sure you want to delete “${match[1]}”?`

  match = text.match(/^Eroare la salvarea poziției nodului:\s*(.+)$/i)
  if (match) return `Error saving the node position: ${match[1]}`

  match = text.match(/^Eroare la mutarea nodului:\s*(.+)$/i)
  if (match) return `Error moving the node: ${match[1]}`

  match = text.match(/^Eroare la salvarea tutorialului:\s*(.+)$/i)
  if (match) return `Error saving the tutorial: ${match[1]}`

  match = text.match(/^Eroare la salvare nod:\s*(.+)$/i)
  if (match) return `Error saving the node: ${match[1]}`

  match = text.match(/^Eroare la salvarea relației:\s*(.+)$/i)
  if (match) return `Error saving the relationship: ${match[1]}`

  match = text.match(/^Eroare la ștergere:\s*(.+)$/i)
  if (match) return `Delete error: ${match[1]}`

  match = text.match(/^Eroare la ștergerea relației:\s*(.+)$/i)
  if (match) return `Error deleting the relationship: ${match[1]}`

  match = text.match(/^Ai modificat poziția nodului „(.+)”, dar nu ai salvat-o\. OK = salvează poziția în Supabase și continuă\. Cancel = rămâi aici fără să pierzi modificarea\.$/i)
  if (match) {
    return `You changed the position of “${match[1]}” but have not saved it. OK = save the position to Supabase and continue. Cancel = stay here without losing the change.`
  }



  match = text.match(/^snippet de cod\. Fiecare exemplu apare în documentație cu buton de copiere\.$/i)
  if (match) {
    return 'code snippet. Each example appears in the documentation with a copy button.'
  }

  match = text.match(/^snippet-uri de cod\. Fiecare exemplu apare în documentație cu buton de copiere\.$/i)
  if (match) {
    return 'code snippets. Each example appears in the documentation with a copy button.'
  }

  match = text.match(/^element media\. Imaginile și videoclipurile apar sub documentația nodului\.$/i)
  if (match) {
    return 'media item. Images and videos appear below the node documentation.'
  }

  match = text.match(/^elemente media\. Imaginile și videoclipurile apar sub documentația nodului\.$/i)
  if (match) {
    return 'media items. Images and videos appear below the node documentation.'
  }

  match = text.match(/^fișier\s*·$/i)
  if (match) return 'file ·'

  match = text.match(/^fișiere\s*·$/i)
  if (match) return 'files ·'

  match = text.match(/^cale de folder\s*·\s*(.+)\s+total\.$/i)
  if (match) return `folder path · ${match[1]} total.`

  match = text.match(/^căi de folder\s*·\s*(.+)\s+total\.$/i)
  if (match) return `folder paths · ${match[1]} total.`

  match = text.match(/^(\d+)\s+relații$/i)
  if (match) {
    const count = Number(match[1])
    return `${count} ${pluralizeEnglish(count, 'relationship')}`
  }

  match = text.match(/^(\d+)\s+topicuri încărcate din atlas\.$/i)
  if (match) {
    const count = Number(match[1])
    return `${count} ${pluralizeEnglish(count, 'topic')} loaded from the Atlas.`
  }

  match = text.match(/^punctul\s+(\d+)\s+selectat$/i)
  if (match) return `point ${match[1]} selected`

  match = text.match(/^(\d+)\s+(punct de traseu|puncte de traseu)$/i)
  if (match) {
    const count = Number(match[1])
    return `${count} ${pluralizeEnglish(count, 'route point')}`
  }

  match = text.match(/^Media\s*·\s*(.+)$/i)
  if (match) return `Media · ${match[1]}`

  match = text.match(/^Fișiere\s*·\s*(.+)$/i)
  if (match) return `Files · ${match[1]}`

  match = text.match(/^Nod cod\s*·\s*(.+)$/i)
  if (match) return `Node code · ${match[1]}`

  // Dynamic admin rows often combine role / department / status in one text node.
  // Translate the stable UI fragments without touching user-authored names.
  let composed = text
    .replace(/\bCoordonator departament\b/g, 'Department Coordinator')
    .replace(/\bMembru\b/g, 'Member')
    .replace(/\bdezactivat\b/g, 'disabled')
    .replace(/\bexpiră\s+/g, 'expires ')
    .replace(/\b(\d+)\s+pași\b/g, (_, count) => `${count} ${pluralizeEnglish(Number(count), 'step')}`)
    .replace(/\bOpțional\b/g, 'Optional')
    .replace(/\bRecomandat\b/g, 'Recommended')
    .replace(/\bActiv\b/g, 'Active')

  if (composed !== text) return composed

  return text
}

function installEnglishDialogTranslation() {
  if (language !== 'en') return
  if (window.__atlasEnglishDialogsInstalled) return

  window.__atlasEnglishDialogsInstalled = true

  const nativeAlert = window.alert.bind(window)
  const nativeConfirm = window.confirm.bind(window)
  const nativePrompt = window.prompt.bind(window)

  window.alert = (message) =>
    nativeAlert(translateRuntimeText(String(message ?? '')))

  window.confirm = (message) =>
    nativeConfirm(translateRuntimeText(String(message ?? '')))

  window.prompt = (message, defaultValue) =>
    nativePrompt(
      translateRuntimeText(String(message ?? '')),
      defaultValue
    )
}


// Additional v53 flow/status strings that are generated by atlas-script.js.
;[
  ['Selectează mai întâi textul pe care vrei să pui link-ul.', 'Select the text you want to link first.'],
  ['Link invalid. Folosește o adresă http:// sau https://.', 'Invalid link. Use an http:// or https:// address.'],
  ['Muchia creată', 'Edge created'],
  ['Muchia actualizată', 'Edge updated'],
  ['Muchie selectată', 'Selected edge'],
  ['relație', 'relationship'],
  ['punct de traseu', 'route point'],
  ['puncte de traseu', 'route points'],
  ['Niciun nod nu corespunde filtrelor.', 'No nodes match the current filters.'],
  ['topicuri încărcate din atlas.', 'topics loaded from the Atlas.'],
  ['Alege mai întâi nodul sursă, apoi apasă pe nodul destinație.', 'Select the source node first, then select the destination node.'],
  ['apasă F sau „Salvează poziția”.', 'press F or “Save position”.'],
  ['Adaugă media', 'Add media'],
  ['Acest nod nu are încă imagini sau videoclipuri.', 'This node does not have images or videos yet.'],
  ['Adaugă fișiere', 'Add files'],
  ['Snippet nou', 'New snippet'],
  ['Avansat', 'Advanced'],
  ['Atlas nu trimite email automat. Copiază link-ul invitației.', 'Atlas does not send email automatically. Copy the invite link.'],
  ['Ordine recomandată, fără unlock.', 'Recommended order, no unlock.'],
  ['Nicio sursă.', 'No sources.'],
  ['Nicio relație.', 'No relations.'],
  ['Șterge nodul', 'Delete node'],
  ['Nicio media.', 'No media.'],
  ['Niciun fișier.', 'No files.'],
  ['Niciun snippet.', 'No snippets.'],
  ['Niciun announcement.', 'No announcements.'],
  ['Nicio resursă.', 'No resources.'],
  ['Niciun roadmap.', 'No roadmaps.'],
  ['element', 'item'],
  ['elemente', 'items'],
  ['fișier', 'file'],
  ['fișiere', 'files'],
  ['snippet', 'snippet'],
  ['snippet-uri', 'snippets'],
  ['utilizări', 'uses'],
  ['Poți atașa arhive, PDF-uri, proiecte, configurații, surse și foldere întregi.', 'You can attach archives, PDFs, projects, configuration files, source files, and complete folders.'],
  ['Rădăcina nodului', 'Node root'],
  ['Fără documentație încă.', 'No documentation yet.'],
  ['Fără etichete', 'No tags']
].forEach(([source, target]) => UI_EN.set(source, target))


;[
  ['Ex: Dashboard după tuning', 'Example: Dashboard after tuning'],
  ['Implicit: numele fișierului', 'Default: file name'],
  ['Ce conține fișierul?', 'What does the file contain?']
].forEach(([source, target]) => ATTRIBUTE_EN.set(source, target))


// v90 · final runtime strings introduced by the polish/hardening phases.
;[
  ['Ești offline. Poți consulta ce este deja încărcat, dar sincronizarea poate eșua.',
    'You are offline. You can keep reading loaded content, but online sync may fail.'],
  ['Conexiune restabilită.', 'Connection restored.'],
  ['Conexiune indisponibilă. Modificările online pot eșua.',
    'Connection unavailable. Online changes may fail.'],
  ['Se încarcă datele editorului...', 'Loading editor data...'],
  ['Se încarcă roadmaps...', 'Loading roadmaps...'],
  ['Se încarcă versiunile...', 'Loading versions...'],
  ['Version history nu a putut fi încărcat.', 'Version history could not be loaded.'],
  ['Documentul nu mai este disponibil.', 'The document is no longer available.'],
  ['Documentul nu a putut fi deschis.', 'The document could not be opened.'],
  ['Eroare la salvare.', 'Save failed.'],
  ['Eroare la upload.', 'Upload failed.'],
  ['Eroare la undo.', 'Undo failed.'],
  ['Eroare la redo.', 'Redo failed.'],
  ['Eroare la upload-ul folderului.', 'Folder upload failed.'],
  ['Baseline-ul nu a putut fi actualizat.', 'The source baseline could not be updated.'],
  ['Sync-ul nu a putut fi finalizat.', 'Sync could not be completed.'],
  ['Layout-ul nu a putut fi salvat.', 'The layout could not be saved.'],
  ['Operația nu a putut fi salvată.', 'The operation could not be saved.'],
  ['Progresul nu a putut fi salvat.', 'Progress could not be saved.'],
  ['Roadmap-urile nu au putut fi încărcate.', 'Roadmaps could not be loaded.'],
  ['Roadmap-ul nu a putut fi salvat.', 'The roadmap could not be saved.'],
  ['Roadmap-ul nu a putut fi șters.', 'The roadmap could not be deleted.'],
  ['Conținutul public nu a putut fi încărcat.', 'Public content could not be loaded.'],
  ['Eroare la salvarea conținutului public.', 'Public content could not be saved.'],
  ['Eroare la ștergerea conținutului public.', 'Public content could not be deleted.'],
  ['Element încărcat pentru editare.', 'Item loaded for editing.'],
  ['Titlul trebuie să aibă cel puțin 2 caractere.', 'The title must be at least 2 characters long.'],
  ['Titlul trebuie să aibă cel puțin 3 caractere.', 'The title must be at least 3 characters long.'],
  ['Alege un departament valid.', 'Choose a valid department.'],
  ['Alege un nod pentru pasul nou.', 'Choose a node for the new step.'],
  ['Acest nod există deja în roadmap.', 'This node is already in the roadmap.'],
  ['Nu există încă roadmaps în acest scope.', 'There are no roadmaps in this scope yet.'],
  ['Nu există membri.', 'There are no members.'],
  ['Nu există invitații pending.', 'There are no pending invitations.'],
  ['FTC Programming Atlas · se încarcă...', 'FTC Programming Atlas · loading...'],
  ['Se încarcă...', 'Loading...'],
  ['Invitația nu a putut fi procesată.', 'The invitation could not be processed.'],
  ['Invitația nu a putut fi revocată.', 'The invitation could not be revoked.'],
  ['Onboarding-ul nu a putut fi salvat.', 'Onboarding could not be saved.'],
  ['Team Space nu a putut fi salvat.', 'Team Space could not be saved.'],
  ['Importul a eșuat.', 'Import failed.'],
  ['Importul în Team Atlas a eșuat.', 'Import into Team Atlas failed.'],
  ['Nodul nu a putut fi selectat.', 'The node could not be selected.'],
  ['Nodul nou nu a putut fi deschis.', 'The new node could not be opened.'],
  ['Editor Mode nu a putut fi schimbat.', 'Editor Mode could not be changed.'],
  ['Eroare la login.', 'Sign-in failed.'],
  ['Eroare la logout.', 'Sign-out failed.'],
  ['Eroare la resetarea dimensiunii.', 'Size reset failed.'],
  ['Eroare la redimensionare.', 'Resize failed.'],
  ['Eroare la mutare.', 'Move failed.'],
  ['Nodul s-ar suprapune peste alt nod.', 'The node would overlap another node.'],
  ['Click deschide documentația · layout-ul nu se modifică.',
    'Click opens documentation · the layout stays unchanged.'],
  ['Drag mută · resize handles redimensionează · săgețile fac nudge · Ctrl/Cmd+Z/Y lucrează local.',
    'Drag moves · resize handles resize · arrow keys nudge · Ctrl/Cmd+Z/Y work locally.'],
  ['Există o poziție locală veche nesalvată.', 'There is an older unsaved local position.'],
  ['Selectează cel puțin un câmp sau folosește Mark source reviewed.',
    'Select at least one field or use Mark source reviewed.'],
  ['Se actualizează baseline-ul...', 'Updating source baseline...'],
  ['Se sincronizează câmpurile selectate...', 'Syncing selected fields...'],
  ['Nu există încă versiuni salvate pentru acest document.',
    'There are no saved versions for this document yet.'],
  ['Prima versiune va fi creată automat la următorul checkpoint.',
    'The first version will be created automatically at the next checkpoint.'],
  ['Versiunea selectată nu mai este disponibilă.', 'The selected version is no longer available.']
].forEach(([source, target]) => UI_EN.set(source, target))



// v102 · complete bilingual coverage for the team-first admin surface.
;[
  ['Global', 'Global'],
  ['Anunț nou', 'New announcement'],
  ['Editează anunțul', 'Edit announcement'],
  ['Niciun anunț.', 'No announcements.'],
  ['Gestionează', 'Manage'],
  ['Copiază', 'Copy'],
  ['Revocă', 'Revoke'],
  ['dezactivat', 'disabled'],
  ['în așteptare', 'pending'],
  ['Actualizări importante pentru toate echipele.', 'Important updates for all teams.'],
  ['Administrează singurul conținut global al Atlasului.', 'Manage the Atlas\'s only global content.'],
  ['Completează datele și publică atunci când este gata.', 'Complete the details and publish when it is ready.'],
  ['Categorie', 'Category'],
  ['Pe scurt, ce s-a schimbat?', 'In short, what changed?'],
  ['Detaliile anunțului...', 'Announcement details...'],
  ['Link sursă', 'Source link'],
  ['Editează announcement', 'Edit announcement'],
  ['Niciun announcement.', 'No announcements.'],
  ['Fără titlu', 'Untitled'],
  ['Link-ul sursă trebuie să fie un URL http:// sau https:// valid.', 'The source link must be a valid http:// or https:// URL.'],
  ['Roadmap Manager', 'Roadmap Manager'],
  ['Construiește trasee recomandate. Nodurile rămân mereu accesibile, indiferent de progres.', 'Build recommended paths. Nodes always remain accessible regardless of progress.'],
  ['Ordine recomandată, fără unlock.', 'Recommended order, no unlock.'],
  ['Roadmap nou', 'New roadmap'],
  ['Editează roadmap', 'Edit roadmap'],
  ['Alege departamentul și adaugă nodurile în ordinea recomandată.', 'Choose the department and add nodes in the recommended order.'],
  ['Poți reordona pașii fără să blochezi accesul la niciun nod.', 'You can reorder the steps without blocking access to any node.'],
  ['Ce recomandă acest roadmap și pentru cine?', 'What does this roadmap recommend, and for whom?'],
  ['Pași recomandați', 'Recommended steps'],
  ['Nod', 'Node'],
  ['Notă scurtă', 'Short note'],
  ['Opțional', 'Optional'],
  ['Recomandat', 'Recommended'],
  ['Opțional...', 'Optional...'],
  ['+ Adaugă pas', '+ Add step'],
  ['Activ', 'Active'],
  ['Draft', 'Draft'],
  ['Niciun roadmap.', 'No roadmaps.'],
  ['Marchează ca finalizat', 'Mark as complete'],
  ['Marchează ca nefinalizat', 'Mark as incomplete'],
  ['Progresul este salvat în contul tău. Niciun nod nu este blocat.', 'Progress is saved to your account. No node is locked.'],
  ['Scrie aici documentația completă.', 'Write the full documentation here.'],
  ['Poți explica simplu conceptul, de ce e important, cum îl folosiți pe robot și ce greșeli apar cel mai des.', 'Explain the concept simply, why it matters, how you use it on the robot, and which mistakes happen most often.'],
  ['Paste-ul este curățat automat.', 'Pasted content is cleaned automatically.'],
  ['Teams & access', 'Teams & access'],
  ['Echipe și acces', 'Teams & access'],
  ['Vezi ca rol', 'View as role'],
  ['Membri și acces', 'Members & access'],
  ['Setări echipă', 'Team settings'],
  ['Membru', 'Member'],
  ['Coordonator departament', 'Department Coordinator'],
  ['Fixat', 'Pinned'],
  ['Administrează echipele, accesul și Atlasul activ.', 'Manage teams, access, and the active Atlas.'],
  ['Platform Admin · echipe, acces și Atlas activ.', 'Platform Admin · teams, access, and active Atlas.'],
  ['Setările și accesul echipei tale.', 'Your team settings and access.'],
  ['Cereri de echipă', 'Team requests'],
  ['Nicio cerere în așteptare.', 'No pending requests.'],
  ['Acceptă', 'Approve'],
  ['Respinge', 'Reject'],
  ['Atlas activ', 'Active Atlas'],
  ['ATLAS ACTIV', 'ACTIVE ATLAS'],
  ['Deschide Atlas', 'Open Atlas'],
  ['Setări', 'Settings'],
  ['Membri', 'Members'],
  ['Echipa ta', 'Your team'],
  ['setări și acces', 'settings & access'],
  ['Fără descriere.', 'No description.'],
  ['Nu există echipe disponibile.', 'No teams are available.'],
  ['Teams nu a putut fi încărcat.', 'Teams could not be loaded.'],
  ['Motivul respingerii (opțional):', 'Rejection reason (optional):'],
  ['Se creează echipa...', 'Creating team...'],
  ['Cerere respinsă.', 'Request rejected.'],
  ['Cerere în așteptare', 'Request pending'],
  ['Ultima cerere a fost respinsă. Poți trimite una nouă.', 'The last request was rejected. You can submit a new one.'],
  ['Ultima cerere a fost aprobată. Poți solicita o altă echipă dacă ai nevoie.', 'The last request was approved. You can request another team if needed.'],
  ['Trimite cererea. Platform Admin o aprobă sau o respinge.', 'Submit the request. A Platform Admin will approve or reject it.'],
  ['După aprobare devii Team Leader și poți invita singur membrii echipei.', 'After approval, you become Team Leader and can invite your team members yourself.'],
  ['Team settings', 'Team settings'],
  ['Nume, număr FTC, descriere și departamente.', 'Name, FTC number, description, and departments.'],
  ['Nicio echipă selectată.', 'No team selected.'],
  ['Numele echipei', 'Team name'],
  ['FTC Team Number', 'FTC Team Number'],
  ['Avansat', 'Advanced'],
  ['Descriere', 'Description'],
  ['Numele tău în Team Atlas', 'Your name in Team Atlas'],
  ['Departamente active', 'Active departments'],
  ['Solicită echipă', 'Request a team'],
  ['Cererea ajunge la Platform Admin pentru aprobare.', 'The request is sent to a Platform Admin for approval.'],
  ['Trimite cererea', 'Submit request'],
  ['Creează echipă', 'Create team'],
  ['Creare directă de Platform Admin.', 'Direct creation by Platform Admin.'],
  ['Creezi direct o echipă și devii Team Leader temporar pentru configurarea inițială.', 'You are creating a team directly and temporarily become Team Leader for initial setup.'],
  ['Ai deja o cerere de echipă în așteptare.', 'You already have a pending team request.'],
  ['Crearea directă este disponibilă doar Platform Admin-ului. Folosește „Solicită echipă”.', 'Direct team creation is available only to Platform Admin. Use “Request a team”.'],
  ['Doar Team Leader-ul sau un editor Atlas poate configura această echipă.', 'Only the Team Leader or an Atlas editor can configure this team.'],
  ['Numele echipei trebuie să aibă cel puțin 2 caractere.', 'The team name must be at least 2 characters long.'],
  ['Scrie numele tău pentru Team Atlas.', 'Enter your name for Team Atlas.'],
  ['Cererea nu a putut fi trimisă.', 'The request could not be submitted.'],
  ['Nu ai permisiunea de a configura această echipă.', 'You do not have permission to configure this team.'],
  ['Scrie un nume de afișat în Team Atlas.', 'Enter a display name for Team Atlas.'],
  ['Nu există o echipă activă pentru editare.', 'There is no active team to edit.'],
  ['Members & access', 'Members & access'],
  ['Roluri, departamente și invitații.', 'Roles, departments, and invitations.'],
  ['Roluri active în Team Atlas', 'Active Team Atlas roles'],
  ['Invitații pending', 'Pending invitations'],
  ['Linkurile expiră automat', 'Links expire automatically'],
  ['Invită un membru', 'Invite a member'],
  ['Creează invitația și distribuie link-ul persoanei potrivite.', 'Create the invitation and share the link with the right person.'],
  ['Nume afișat', 'Display name'],
  ['Departamente', 'Departments'],
  ['Atlas nu trimite email automat. Copiază link-ul invitației.', 'Atlas does not send email automatically. Copy the invite link.'],
  ['Membru activ', 'Active member'],
  ['Invitație nouă', 'New invitation'],
  ['Creează invitația', 'Create invitation'],
  ['Editează membrul', 'Edit member'],
  ['Actualizează rolul, departamentele sau accesul în Team Space.', 'Update the role, departments, or access in Team Atlas.'],
  ['Salvează membrul', 'Save member'],
  ['Copiază link-ul invitației:', 'Copy the invitation link:'],
  ['Un Department Coordinator trebuie să aibă cel puțin un departament.', 'A Department Coordinator must have at least one department.'],
  ['Members & Invites nu a putut fi încărcat.', 'Members & Invites could not be loaded.'],
  ['Invitație creată. Link-ul a fost copiat.', 'Invitation created. The link was copied.'],
  ['Invitație revocată.', 'Invitation revoked.'],
  ['Invitația nu a putut fi revocată.', 'The invitation could not be revoked.'],
  ['Editor', 'Editor'],
  ['Editor Mode', 'Editor Mode'],
  ['Ajutor', 'Help'],
  ['Rolul tău nu permite administrarea roadmap-urilor echipei.', 'Your role does not allow managing team roadmaps.'],
  ['Se respinge cererea...', 'Rejecting request...'],
  ['Poate edita noduri, relații, layout și roadmap-uri în toate departamentele echipei.', 'Can edit nodes, relationships, layout, and roadmaps across all team departments.'],
  ['Poate administra Taxonomy, Team Settings, Members și invitațiile echipei.', 'Can manage Taxonomy, Team Settings, Members, and team invitations.'],
  ['Nu poate vedea sau schimba alte echipe ca Platform Admin.', 'Cannot view or switch to other teams like a Platform Admin.'],
  ['Poate edita documentația și layout-ul în toate departamentele echipei.', 'Can edit documentation and layout across all team departments.'],
  ['Poate administra Taxonomy și roadmap-uri.', 'Can manage Taxonomy and roadmaps.'],
  ['Nu poate schimba echipa activă și nu primește administrarea membrilor ca Platform Admin.', 'Cannot switch the active team and does not get Platform Admin member management.'],
  ['Poate edita noduri, relații, layout și roadmap-uri doar în departamentul simulat.', 'Can edit nodes, relationships, layout, and roadmaps only in the simulated department.'],
  ['Nu poate administra Taxonomy, Team Settings sau Members.', 'Cannot manage Taxonomy, Team Settings, or Members.'],
  ['Vede numai zona echipei și departamentul la care are acces.', 'Can see only the team area and the department they can access.'],
  ['Poate citi documentația, folosi roadmap-uri și biblioteca personală.', 'Can read documentation, use roadmaps, and use the personal library.'],
  ['Nu poate activa Editor Mode și nu poate modifica noduri sau administrare.', 'Cannot enable Editor Mode or modify nodes or administration.'],
  ['Vede numai echipa sa și departamentul simulat.', 'Can see only their team and the simulated department.'],
  ['Role Preview este disponibil Platform Admin-ului pe un Team Atlas activ.', 'Role Preview is available to Platform Admin on an active Team Atlas.'],
  ['Alege un departament pentru rolul simulat.', 'Choose a department for the simulated role.'],
  ['Crearea unei echipe noi este disponibilă momentan doar editorilor Atlas în Editor Mode.', 'Creating a new team directly is currently available only to Atlas editors in Editor Mode.'],
  ['Aprobat.', 'Approved.'],
  ['Link copiat.', 'Link copied.']
].forEach(([source, target]) => UI_EN.set(source, target))

;[
  ['Pe scurt, ce s-a schimbat?', 'In short, what changed?'],
  ['Detaliile anunțului...', 'Announcement details...'],
  ['Ce recomandă acest roadmap și pentru cine?', 'What does this roadmap recommend, and for whom?'],
  ['Opțional...', 'Optional...'],
  ['Scurtă descriere a echipei...', 'Short team description...'],
  ['Ex: Cristi', 'Example: Cristi'],
  ['Ex: InfotronX', 'Example: InfotronX'],
  ['Ex: 19119', 'Example: 19119'],
  ['Ex: Programming Foundations', 'Example: Programming Foundations'],
  ['Ex: Game Manual v1.3', 'Example: Game Manual v1.3'],
  ['Ex: Alex', 'Example: Alex'],
  ['Ex: Localization Basics', 'Example: Localization Basics']
].forEach(([source, target]) => ATTRIBUTE_EN.set(source, target))

// v104 · remaining Team Roadmaps / Team Admin / Role Preview bilingual coverage.
;[
  ['Navigare', 'Navigation'],
  ['Arată navigarea', 'Show navigation'],
  ['Ascunde navigarea', 'Hide navigation'],
  ['Parcursuri recomandate prin documentația echipei.', "Recommended paths through your team's documentation."],
  ['Administrează roadmap-urile', 'Manage roadmaps'],
  ['Roadmap-uri echipă', 'Team roadmaps'],
  ['Roadmap echipă', 'Team roadmap'],
  ['Niciun roadmap în acest departament.', 'No roadmap in this department yet.'],
  ['Sunt trasee recomandate prin documentația echipei, nu task-uri. Nu au deadline-uri și nu blochează niciun nod.', "They are recommended paths through the team's documentation, not tasks. They have no deadlines and do not lock any node."],
  ['Toată documentația rămâne accesibilă direct din hartă.', 'All documentation remains directly accessible from the map.'],
  ['Progres personal · fără blocări · documentația rămâne liberă.', 'Personal progress · no locks · documentation stays open.'],
  ['Atlas activ', 'Active Atlas'],
  ['ATLAS ACTIV', 'ACTIVE ATLAS'],
  ['Vezi ca rol', 'View as role'],
  ['Simulează interfața și permisiunile pe Atlasul activ.', 'Simulate the interface and permissions on the active Atlas.'],
  ['Departament simulat', 'Simulated department'],
  ['Coordonator departament', 'Department Coordinator'],
  ['Membru', 'Member'],
  ['Pornește preview', 'Start preview'],
  ['Ieși din preview', 'Exit preview'],
  ['Poate edita noduri, relații, layout și roadmap-uri în toate departamentele echipei.', 'Can edit nodes, relationships, layout, and roadmaps across all team departments.'],
  ['Poate administra Taxonomy, Team Settings, Members și invitațiile echipei.', 'Can manage Taxonomy, Team Settings, Members, and team invitations.'],
  ['Nu poate vedea sau schimba alte echipe ca Platform Admin.', 'Cannot view or switch to other teams like a Platform Admin.'],
  ['Poate edita documentația și layout-ul în toate departamentele echipei.', 'Can edit documentation and layout across all team departments.'],
  ['Poate administra Taxonomy și roadmap-uri.', 'Can manage Taxonomy and roadmaps.'],
  ['Nu poate schimba echipa activă și nu primește administrarea membrilor ca Platform Admin.', 'Cannot switch the active team and does not get Platform Admin member management.'],
  ['Poate edita noduri, relații, layout și roadmap-uri doar în departamentul simulat.', 'Can edit nodes, relationships, layout, and roadmaps only in the simulated department.'],
  ['Nu poate administra Taxonomy, Team Settings sau Members.', 'Cannot manage Taxonomy, Team Settings, or Members.'],
  ['Vede numai zona echipei și departamentul la care are acces.', 'Can see only the team area and the department they can access.'],
  ['Poate citi documentația, folosi roadmap-uri și biblioteca personală.', 'Can read documentation, use roadmaps, and use the personal library.'],
  ['Nu poate activa Editor Mode și nu poate modifica noduri sau administrare.', 'Cannot enable Editor Mode or modify nodes or administration.'],
  ['Vede numai echipa sa și departamentul simulat.', 'Can see only their team and the simulated department.']
].forEach(([source, target]) => UI_EN.set(source, target))

ATTRIBUTE_EN.set('Arată navigarea', 'Show navigation')
ATTRIBUTE_EN.set('Ascunde navigarea', 'Hide navigation')

// Navigation and accessible names share the same locale as the visible reader.
;[
 ['Biblioteci','Libraries'],['Bibliotecă','Library'],['Anunțuri','Announcements'],
 ['Deschide navigarea','Open navigation'],['Închide navigarea','Close navigation'],
 ['Deschide Quick Panel','Open Quick Panel'],['Ascunde Quick Panel','Hide Quick Panel'],
 ['Închide meniurile','Close menus'],['Comenzi Atlas','Atlas controls'],
 ['Navigare Atlas','Atlas navigation'],['Deschide autentificarea','Open sign in'],
 ['Spațiu Atlas','Atlas workspace'],['Atlas Global','Global Atlas'],['Secțiuni globale','Global sections'],
 ['Filtrează nodurile de pe hartă','Filter map nodes'],['continuă cu','continues with'],
 ['materiale fizice și print','physical media and print'],
 ['Se încarcă documentația acestui nod...','Loading this document...'],
 ['Uploading documentația acestui nod...','Loading this document...'],
 ['Se încarcă exemplele de cod și media acestui nod...','Loading code and media...'],
 ['Uploading exemplele de cod și media acestui nod...','Loading code and media...']
].forEach(([source,target])=>{ UI_EN.set(source,target); ATTRIBUTE_EN.set(source,target) })

const CONTENT_SKIP_SELECTOR = [
  'script',
  'style',
  'pre',
  'code',
  '.node-title',
  '.node-preview',
  '.doc-text',
  '.media-card-copy',
  '.file-card-copy',
  '.code-snippet-description',
  '.atlas-i18n-modal'
].join(',')

let language = detectLanguage()
let translationRows = []
let translationMap = new Map()
let scanQueued = false
let translationLoadFinished = false

function detectLanguage() {
  return readAtlasLanguage()
}

function normalizeUiText(value) {
  return String(value || '')
    .replace(/\s+/g, ' ')
    .trim()
}

function translationKey(entityType, entityId, fieldName, targetLanguage = 'en') {
  return `${entityType}:${Number(entityId)}:${fieldName}:${targetLanguage}`
}

function getTranslation(entityType, entityId, fieldName) {
  return translationMap.get(
    translationKey(entityType, entityId, fieldName, SECONDARY_LANGUAGE)
  ) || null
}

function rebuildTranslationMap() {
  translationMap = new Map()

  translationRows.forEach((row) => {
    translationMap.set(
      translationKey(
        row.entity_type,
        row.entity_id,
        row.field_name,
        row.language
      ),
      row
    )
  })
}

let savingLanguage = false
async function setLanguage(nextLanguage) {
  if (!SUPPORTED_LANGUAGES.has(nextLanguage) || savingLanguage) return
  savingLanguage=true
  try {
    if (!await persistAtlasLanguage(nextLanguage)) throw new Error('Unable to save language preference.')
    const url=new URL(window.location.href)
    url.searchParams.delete('lang')
    window.location.replace(url)
  } catch(error) {
    alert(language==='en'?'Language preference could not be saved: '+error.message:'Preferința de limbă nu a putut fi salvată: '+error.message)
  } finally { savingLanguage=false }
}

function translateTextNode(node) {
  if (language !== 'en') return
  if (!(node instanceof Text)) return

  const parent = node.parentElement
  if (!parent) return

  const entity = parent.closest(DYNAMIC_ENTITY_SELECTOR)
  if (entity && translationLoadFinished && dynamicEntityTranslation(entity)?.value) return

  const raw = node.nodeValue || ''
  const normalized = normalizeUiText(raw)

  const insideProtectedContent = Boolean(
    parent.closest(CONTENT_SKIP_SELECTOR)
  )

  const protectedSystemText = new Set([
    'Fără documentație încă.',
    'No documentation yet.'
  ])

  if (
    insideProtectedContent &&
    !protectedSystemText.has(normalized)
  ) {
    return
  }
  if (!normalized) return

  const translated = translateRuntimeText(normalized)
  if (!translated || translated === normalized) return

  const leading = raw.match(/^\s*/)?.[0] || ''
  const trailing = raw.match(/\s*$/)?.[0] || ''

  const nextValue = `${leading}${translated}${trailing}`

  if (node.nodeValue !== nextValue) {
    node.nodeValue = nextValue
  }
}

function translateAttributes(element) {
  if (language !== 'en') return
  if (!(element instanceof Element)) return
  if (element.closest('.atlas-i18n-modal')) return

  ;['placeholder', 'aria-label', 'data-placeholder', 'title'].forEach((attribute) => {
    if (!element.hasAttribute(attribute)) return

    const current = element.getAttribute(attribute)
    const translated = ATTRIBUTE_EN.get(normalizeUiText(current))

    if (translated && current !== translated) {
      element.setAttribute(attribute, translated)
    }
  })
}

function translateStaticTree(root = document.body) {
  if (language !== 'en' || !root) return

  if (root instanceof Element) {
    translateAttributes(root)
  }

  const walker = document.createTreeWalker(
    root,
    NodeFilter.SHOW_ELEMENT | NodeFilter.SHOW_TEXT
  )

  let current

  while ((current = walker.nextNode())) {
    if (current instanceof Text) {
      translateTextNode(current)
    } else if (current instanceof Element) {
      translateAttributes(current)
    }
  }
}

function plainTextFromHtml(value) {
  const template = document.createElement('template')
  template.innerHTML = String(value || '')

  return (template.content.textContent || '')
    .replace(/\s+/g, ' ')
    .trim()
}

function sanitizeTranslatedHtml(value) {
  const template=document.createElement('template')
  template.innerHTML=String(value||'')
  const allowed=new Set('P DIV BR STRONG B EM I U H1 H2 H3 H4 H5 H6 BLOCKQUOTE UL OL LI A PRE CODE TABLE CAPTION THEAD TBODY TFOOT TR TH TD SPAN S FIGURE FIGCAPTION IMG HR DL DT DD SUB SUP'.split(' '))
  const dangerous=new Set('SCRIPT STYLE IFRAME OBJECT EMBED SVG MATH FORM INPUT BUTTON TEXTAREA SELECT OPTION TEMPLATE NOSCRIPT'.split(' '))
  for(const element of [...template.content.querySelectorAll('*')]){
    if(dangerous.has(element.tagName)){element.remove();continue}
    if(!allowed.has(element.tagName)){element.replaceWith(...element.childNodes);continue}
    const tag=element.tagName,embed=tag==='DIV'&&['code','media','file'].includes(element.dataset.atlasEmbed)&&/^[1-9]\d*$/.test(element.dataset.atlasId||'')
    for(const attr of [...element.attributes]){
      const name=attr.name.toLowerCase()
      if(embed&&['data-atlas-embed','data-atlas-id','contenteditable'].includes(name))continue
      if(['TH','TD'].includes(tag)&&['colspan','rowspan','scope'].includes(name))continue
      if(tag==='IMG'&&['alt','title'].includes(name))continue
      if((tag==='A'&&name==='href')||(tag==='IMG'&&name==='src')){
        const raw=attr.value.trim()
        try{if(raw&&!/[\\\u0000-\u001f\u007f]/.test(raw)&&!raw.startsWith('//')&&['http:','https:'].includes(new URL(raw,'https://ftcprogrammingatlas.com/').protocol)){element.setAttribute(name,raw);continue}}catch{}
      }
      element.removeAttribute(name)
    }
    if(tag==='A'&&element.hasAttribute('href')&&!element.getAttribute('href').startsWith('#')){element.setAttribute('target','_blank');element.setAttribute('rel','noopener noreferrer')}
    if(tag==='IMG'&&!element.hasAttribute('src'))element.remove()
    if(embed)element.setAttribute('contenteditable','false')
  }
  return template.innerHTML
}

function getCurrentNodeId() {
  const routeMatch = window.location.pathname.match(
    /^\/node\/(\d+)(?:\/|$)/
  )

  if (routeMatch) {
    return Number(routeMatch[1])
  }

  const selected = document.querySelector(
    '.node.active[data-node-id]'
  )

  const id = Number(selected?.dataset.nodeId)

  return Number.isSafeInteger(id) && id > 0 ? id : null
}


const EDGE_TRANSLATION_FACTOR = 1000000

function edgeTranslationId(sourceId, targetId) {
  const source = Number(sourceId)
  const target = Number(targetId)

  if (
    !Number.isSafeInteger(source) ||
    !Number.isSafeInteger(target) ||
    source <= 0 ||
    target <= 0
  ) {
    return null
  }

  // atlas_edges currently uses a composite source/target identity.
  // Encode that pair into the bigint entity_id used by atlas_translations.
  return source * EDGE_TRANSLATION_FACTOR + target
}

function getCurrentEdgeSelection() {
  const selected =
    document.querySelector(
      '.edge-group.selected[data-edge-source][data-edge-target]'
    ) ||
    document.querySelector(
      '.edge-group.selected .edge-label-hit[data-source][data-target]'
    )

  if (!selected) return null

  const sourceId = Number(
    selected.dataset.edgeSource ?? selected.dataset.source
  )
  const targetId = Number(
    selected.dataset.edgeTarget ?? selected.dataset.target
  )

  if (
    !Number.isSafeInteger(sourceId) ||
    !Number.isSafeInteger(targetId) ||
    sourceId <= 0 ||
    targetId <= 0
  ) {
    return null
  }

  return { sourceId, targetId }
}

function applyEdgeTranslations() {
  if (language !== 'en') return
  if (!translationLoadFinished) return

  document
    .querySelectorAll(
      '.edge-group[data-edge-source][data-edge-target]'
    )
    .forEach((group) => {
      const sourceId = Number(group.dataset.edgeSource)
      const targetId = Number(group.dataset.edgeTarget)
      const entityId = edgeTranslationId(sourceId, targetId)

      if (!entityId) return

      const labelTranslation = getTranslation(
        'edge',
        entityId,
        'label'
      )

      if (!labelTranslation?.value) return

      const labelGroup = group.querySelector('.edge-label')
      const label = labelGroup?.querySelector('text')

      if (label && label.textContent !== labelTranslation.value) {
        label.textContent = labelTranslation.value
      }

      // Relationship label geometry is initially sized from the Romanian
      // source label. Re-size it after applying the English translation so
      // longer English labels never overflow the badge.
      const labelWidth = Math.max(
        76,
        String(labelTranslation.value).length * 6.6
      )

      const labelRect = labelGroup?.querySelector('rect')
      const hitRect = group.querySelector(
        '.edge-label-hit rect'
      )

      if (labelRect) {
        labelRect.setAttribute('x', String(-labelWidth / 2))
        labelRect.setAttribute('width', String(labelWidth))
      }

      if (hitRect) {
        hitRect.setAttribute(
          'x',
          String(-labelWidth / 2 - 8)
        )
        hitRect.setAttribute(
          'width',
          String(labelWidth + 16)
        )
      }
    })

  document
    .querySelectorAll(
      '.relation-item[data-relation-source][data-relation-target]'
    )
    .forEach((item) => {
      const sourceId = Number(item.dataset.relationSource)
      const targetId = Number(item.dataset.relationTarget)
      const entityId = edgeTranslationId(sourceId, targetId)

      if (!entityId) return

      const labelTranslation = getTranslation(
        'edge',
        entityId,
        'label'
      )

      const targetTranslation = getTranslation(
        'node',
        targetId,
        'title'
      )

      const title = item.querySelector('strong')
      const label = item.querySelector('span')

      if (
        title &&
        targetTranslation?.value &&
        title.textContent !== targetTranslation.value
      ) {
        title.textContent = targetTranslation.value
      }

      if (
        label &&
        labelTranslation?.value &&
        label.textContent !== labelTranslation.value
      ) {
        label.textContent = labelTranslation.value
      }
    })
}

function setMetaContent(selector, value) {
  const element = document.querySelector(selector)
  if (element) element.setAttribute('content', value)
}

function englishSeoDescription(title, content) {
  const plain = plainTextFromHtml(content || '')
    .replace(/\s+/g, ' ')
    .trim()

  if (!plain) {
    return `FTC programming documentation for ${title || 'this topic'} in FTC Programming Atlas.`
  }

  const prefix = `${title || 'FTC Programming'} — `
  const maxLength = 159
  const available = Math.max(40, maxLength - prefix.length)

  const excerpt =
    plain.length > available
      ? `${plain.slice(0, available - 1).trimEnd()}…`
      : plain

  return `${prefix}${excerpt}`
}

function applyEnglishClientSeo() {
  if (language !== 'en') return
  if (!translationLoadFinished) return

  const nodeId = getCurrentNodeId()

  if (!nodeId) {
    const title =
      'FTC Programming Atlas | FTC Robotics Programming Guide'
    const description =
      'Learn FTC robotics programming with interactive maps, guided roadmaps, and hands-on Java examples.'

    document.title = title
    setMetaContent('meta[name="description"]', description)
    setMetaContent('meta[property="og:locale"]', 'en_US')
    setMetaContent('meta[property="og:title"]', title)
    setMetaContent('meta[property="og:description"]', description)
    setMetaContent('meta[name="twitter:title"]', title)
    setMetaContent('meta[name="twitter:description"]', description)
    return
  }

  const titleTranslation = getTranslation(
    'node',
    nodeId,
    'title'
  )

  const contentTranslation = getTranslation(
    'node',
    nodeId,
    'content'
  )

  if (!titleTranslation?.value) return

  const title = `${titleTranslation.value} | FTC Programming Atlas`
  const description = englishSeoDescription(
    titleTranslation.value,
    contentTranslation?.value || ''
  )

  document.title = title
  setMetaContent('meta[name="description"]', description)
  setMetaContent('meta[property="og:locale"]', 'en_US')
  setMetaContent('meta[property="og:title"]', title)
  setMetaContent('meta[property="og:description"]', description)
  setMetaContent('meta[name="twitter:title"]', title)
  setMetaContent('meta[name="twitter:description"]', description)
}

const renderedMathTranslations = new WeakMap()

function hasMathTranslation(element, translation) {
  return element.hasAttribute('data-atlas-math-content') && renderedMathTranslations.get(element) === translation
}

function refreshTranslatedMath(element, translation, scrollTop) {
  if (!element.hasAttribute('data-atlas-math-content')) return
  renderedMathTranslations.set(element, translation)
  document.dispatchEvent(new CustomEvent('atlas:math-refresh', { detail: { surface: element, scrollTop } }))
}

function applyNodeTranslations() {
  if (language !== 'en') return
  if (!translationLoadFinished) return

  document
    .querySelectorAll('.node[data-node-id]')
    .forEach((nodeElement) => {
      const nodeId = Number(nodeElement.dataset.nodeId)
      if (!Number.isSafeInteger(nodeId)) return

      const titleTranslation = getTranslation(
        'node',
        nodeId,
        'title'
      )

      const contentTranslation = getTranslation(
        'node',
        nodeId,
        'content'
      )

      if (titleTranslation?.value) {
        const title = nodeElement.querySelector('.node-title')

        if (
          title &&
          title.textContent !== titleTranslation.value
        ) {
          title.textContent = titleTranslation.value
        }

        nodeElement.setAttribute(
          'aria-label',
          `Open documentation: ${titleTranslation.value}`
        )
      }

      if (contentTranslation?.value) {
        const preview = nodeElement.querySelector('.node-preview')
        const plain = contentTranslation.content_format === 'html'
          ? plainTextFromHtml(contentTranslation.value)
          : String(contentTranslation.value)

        if (preview && preview.textContent !== plain) {
          preview.textContent = plain
        }
      }
    })

  const detailNodeId = getCurrentNodeId()

  if (!detailNodeId) return

  const detailTitleTranslation = getTranslation(
    'node',
    detailNodeId,
    'title'
  )

  const detailContentTranslation = getTranslation(
    'node',
    detailNodeId,
    'content'
  )

  const detailTitle = document.querySelector(
    '#detailPanel .detail-title'
  )

  if (
    detailTitle &&
    detailTitleTranslation?.value &&
    detailTitle.textContent !== detailTitleTranslation.value
  ) {
    detailTitle.textContent = detailTitleTranslation.value
  }

  const documentation = document.querySelector(
    '#detailPanel .doc-text'
  )

  if (documentation && detailContentTranslation?.value && !hasMathTranslation(documentation, detailContentTranslation)) {
    const reader = documentation.closest('.detail-content')
    const scrollTop = reader?.scrollTop
    if (detailContentTranslation.content_format === 'html') {
      const safeHtml = sanitizeTranslatedHtml(
        detailContentTranslation.value
      )

      if (documentation.innerHTML !== safeHtml) {
        documentation.innerHTML = safeHtml
        documentation.classList.add('rich')
        documentation.classList.remove('plain')
      }
    } else {
      const text = String(detailContentTranslation.value)

      if (documentation.textContent !== text) {
        documentation.textContent = text
        documentation.classList.add('plain')
        documentation.classList.remove('rich')
      }
    }
    refreshTranslatedMath(documentation, detailContentTranslation, scrollTop)
  }
}


function applyContextNodeTitleTranslations() {
  if (language !== 'en') return
  if (!translationLoadFinished) return

  const nodeId = getCurrentNodeId()
  if (!nodeId) return

  const titleTranslation = getTranslation(
    'node',
    nodeId,
    'title'
  )

  if (!titleTranslation?.value) return

  const translatedTitle = titleTranslation.value

  const managerPrefixes = [
    ['#mediaManagerTitle', 'Media'],
    ['#fileManagerTitle', 'Files'],
    ['#codeManagerTitle', 'Node code']
  ]

  managerPrefixes.forEach(([selector, prefix]) => {
    const element = document.querySelector(selector)
    if (!element || !element.textContent.includes('·')) return

    const nextText = `${prefix} · ${translatedTitle}`
    if (element.textContent !== nextText) {
      element.textContent = nextText
    }
  })

  const selectedTitle = document.querySelector(
    '#selectedStrip > strong'
  )

  if (
    selectedTitle &&
    !document.querySelector(
      '#selectedStrip strong + br + .edge-label'
    ) &&
    selectedTitle.textContent &&
    selectedTitle.textContent !== translatedTitle &&
    !/edge|muchie/i.test(selectedTitle.textContent)
  ) {
    const selectedNodeElement = document.querySelector(
      `.node.active[data-node-id="${nodeId}"]`
    )

    if (selectedNodeElement) {
      selectedTitle.textContent = translatedTitle
    }
  }
}


const DYNAMIC_TRANSLATION_CONFIG = {
  announcement: {
    table: 'atlas_announcements',
    labelRo: 'Announcement public',
    labelEn: 'Public announcement',
    select: 'id,title,summary,content',
    fields: [
      { name: 'title', labelRo: 'Titlu', labelEn: 'Title', control: 'input', maxLength: 180 },
      { name: 'summary', labelRo: 'Rezumat', labelEn: 'Summary', control: 'textarea', maxLength: 500 },
      { name: 'content', labelRo: 'Conținut', labelEn: 'Content', control: 'textarea', maxLength: 12000 }
    ]
  },
  resource: {
    table: 'atlas_resources',
    labelRo: 'Resursă publică',
    labelEn: 'Public resource',
    select: 'id,title,description',
    fields: [
      { name: 'title', labelRo: 'Titlu', labelEn: 'Title', control: 'input', maxLength: 180 },
      { name: 'description', labelRo: 'Descriere', labelEn: 'Description', control: 'textarea', maxLength: 3000 }
    ]
  },
  roadmap: {
    table: 'atlas_roadmaps',
    labelRo: 'Roadmap public',
    labelEn: 'Public roadmap',
    select: 'id,title,description',
    fields: [
      { name: 'title', labelRo: 'Titlu', labelEn: 'Title', control: 'input', maxLength: 180 },
      { name: 'description', labelRo: 'Descriere', labelEn: 'Description', control: 'textarea', maxLength: 1500 }
    ]
  }
}

const DYNAMIC_ENTITY_SELECTOR = '[data-atlas-i18n-entity][data-atlas-i18n-id][data-atlas-i18n-field]'

function dynamicEntityTranslation(element) {
  return getTranslation(
    element.dataset.atlasI18nEntity,
    Number(element.dataset.atlasI18nId),
    element.dataset.atlasI18nField
  )
}

function translateDynamicEntity(element) {
  if (!translationLoadFinished) return

  const translation = dynamicEntityTranslation(element)
  if (!translation?.value || hasMathTranslation(element, translation)) return

  if (element.textContent !== translation.value) {
    element.textContent = translation.value
  }
  refreshTranslatedMath(element, translation)
}

function applyDynamicEntityTranslations(root = document) {
  if (language !== 'en' || !translationLoadFinished) return

  if (root instanceof Element && root.matches(DYNAMIC_ENTITY_SELECTOR)) {
    translateDynamicEntity(root)
  }
  root.querySelectorAll(DYNAMIC_ENTITY_SELECTOR).forEach(translateDynamicEntity)
}

function dynamicTranslationHeaders({ write = false } = {}) {
  const headers = {
    apikey: SUPABASE_KEY,
    accept: 'application/json'
  }

  const accessToken = getAccessToken()

  if (accessToken) {
    headers.authorization = `Bearer ${accessToken}`
  }

  if (write) {
    headers['content-type'] = 'application/json'
  }

  return headers
}

async function fetchDynamicTranslationSource(entityType, entityId) {
  const config = DYNAMIC_TRANSLATION_CONFIG[entityType]

  if (!config || !Number.isFinite(Number(entityId))) {
    throw new Error(
      language === 'en'
        ? 'Unsupported translation target.'
        : 'Ținta de traducere nu este suportată.'
    )
  }

  const url = new URL(`${SUPABASE_URL}/rest/v1/${config.table}`)
  url.searchParams.set('select', config.select)
  url.searchParams.set('project_id', `eq.${PROJECT_ID}`)
  url.searchParams.set('id', `eq.${Number(entityId)}`)
  url.searchParams.set('limit', '1')

  const response = await fetch(url, {
    headers: dynamicTranslationHeaders()
  })

  if (!response.ok) {
    throw new Error(
      `Translation source lookup failed with HTTP ${response.status}`
    )
  }

  const rows = await response.json()
  const row = Array.isArray(rows) ? rows[0] || null : null

  if (!row) {
    throw new Error(
      language === 'en'
        ? 'The source item is no longer available.'
        : 'Elementul-sursă nu mai este disponibil.'
    )
  }

  const fields = config.fields.map((field) => ({
    ...field,
    sourceValue: String(row[field.name] || '')
  }))

  if (entityType === 'roadmap') {
    const stepsUrl = new URL(
      `${SUPABASE_URL}/rest/v1/atlas_roadmap_steps`
    )
    stepsUrl.searchParams.set(
      'select',
      'node_id,position,note'
    )
    stepsUrl.searchParams.set(
      'project_id',
      `eq.${PROJECT_ID}`
    )
    stepsUrl.searchParams.set(
      'roadmap_id',
      `eq.${Number(entityId)}`
    )
    stepsUrl.searchParams.set('order', 'position.asc')

    const stepsResponse = await fetch(stepsUrl, {
      headers: dynamicTranslationHeaders()
    })

    if (stepsResponse.ok) {
      const steps = await stepsResponse.json()

      ;(Array.isArray(steps) ? steps : [])
        .filter((step) => String(step.note || '').trim())
        .forEach((step) => {
          fields.push({
            name: `step:${Number(step.node_id)}:note`,
            labelRo: `Notă pas ${String(
              Number(step.position || 0)
            ).padStart(2, '0')}`,
            labelEn: `Step ${String(
              Number(step.position || 0)
            ).padStart(2, '0')} note`,
            control: 'textarea',
            maxLength: 280,
            sourceValue: String(step.note || '')
          })
        })
    } else {
      console.warn(
        '[Atlas i18n] Roadmap step notes could not be loaded.',
        stepsResponse.status
      )
    }
  }

  return {
    config,
    row,
    fields
  }
}

async function saveDynamicEntityTranslations(
  entityType,
  entityId,
  fieldValues
) {
  const accessToken = getAccessToken()

  if (!accessToken) {
    throw new Error(
      language === 'en'
        ? 'Editor authentication is required.'
        : 'Este necesară autentificarea de editor.'
    )
  }

  const entries = Object.entries(fieldValues)
  const now = new Date().toISOString()
  const rowsToSave = entries
    .filter(([, value]) => String(value || '').trim())
    .map(([fieldName, value]) => ({
      project_id: PROJECT_ID,
      entity_type: entityType,
      entity_id: Number(entityId),
      field_name: fieldName,
      language: SECONDARY_LANGUAGE,
      value: String(value || '').trim(),
      content_format: 'plain',
      updated_at: now
    }))

  if (rowsToSave.length > 0) {
    const url = new URL(
      `${SUPABASE_URL}/rest/v1/atlas_translations`
    )
    url.searchParams.set(
      'on_conflict',
      'project_id,entity_type,entity_id,field_name,language'
    )

    const response = await fetch(url, {
      method: 'POST',
      headers: {
        ...dynamicTranslationHeaders({ write: true }),
        authorization: `Bearer ${accessToken}`,
        prefer:
          'resolution=merge-duplicates,return=representation'
      },
      body: JSON.stringify(rowsToSave)
    })

    if (!response.ok) {
      const body = await response.text()
      throw new Error(
        `Translation save failed with HTTP ${response.status}: ${body}`
      )
    }

    const savedRows = await response.json()

    ;(Array.isArray(savedRows) ? savedRows : rowsToSave).forEach(
      (row) => {
        translationMap.set(
          translationKey(
            row.entity_type,
            row.entity_id,
            row.field_name,
            row.language
          ),
          row
        )
      }
    )
  }

  const emptyFields = entries
    .filter(([, value]) => !String(value || '').trim())
    .map(([fieldName]) => fieldName)

  for (const fieldName of emptyFields) {
    const url = new URL(
      `${SUPABASE_URL}/rest/v1/atlas_translations`
    )

    url.searchParams.set('project_id', `eq.${PROJECT_ID}`)
    url.searchParams.set('entity_type', `eq.${entityType}`)
    url.searchParams.set('entity_id', `eq.${Number(entityId)}`)
    url.searchParams.set('language', `eq.${SECONDARY_LANGUAGE}`)
    url.searchParams.set('field_name', `eq.${fieldName}`)

    const response = await fetch(url, {
      method: 'DELETE',
      headers: {
        ...dynamicTranslationHeaders(),
        authorization: `Bearer ${accessToken}`,
        prefer: 'return=minimal'
      }
    })

    if (!response.ok) {
      const body = await response.text()
      throw new Error(
        `Translation delete failed with HTTP ${response.status}: ${body}`
      )
    }

    translationMap.delete(
      translationKey(entityType, entityId, fieldName)
    )
  }
}

async function removeAllDynamicEntityTranslations(
  entityType,
  entityId
) {
  const accessToken = getAccessToken()

  if (!accessToken) {
    throw new Error(
      language === 'en'
        ? 'Editor authentication is required.'
        : 'Este necesară autentificarea de editor.'
    )
  }

  const url = new URL(
    `${SUPABASE_URL}/rest/v1/atlas_translations`
  )

  url.searchParams.set('project_id', `eq.${PROJECT_ID}`)
  url.searchParams.set('entity_type', `eq.${entityType}`)
  url.searchParams.set('entity_id', `eq.${Number(entityId)}`)
  url.searchParams.set('language', `eq.${SECONDARY_LANGUAGE}`)

  const response = await fetch(url, {
    method: 'DELETE',
    headers: {
      ...dynamicTranslationHeaders(),
      authorization: `Bearer ${accessToken}`,
      prefer: 'return=minimal'
    }
  })

  if (!response.ok) {
    const body = await response.text()
    throw new Error(
      `Translation delete failed with HTTP ${response.status}: ${body}`
    )
  }

  const prefix = `${entityType}:${Number(entityId)}:`
  for (const key of [...translationMap.keys()]) {
    if (key.startsWith(prefix)) {
      translationMap.delete(key)
    }
  }
}

function dynamicTranslationFieldMarkup(
  entityType,
  entityId,
  field
) {
  const translation = getTranslation(
    entityType,
    entityId,
    field.name
  )
  const value = translation?.value || ''
  const label =
    language === 'en' ? field.labelEn : field.labelRo
  const control =
    field.control === 'input'
      ? `
        <input
          data-atlas-i18n-dynamic-field="${escapeHtmlAttribute(field.name)}"
          maxlength="${Number(field.maxLength || 1000)}"
          value="${escapeHtmlAttribute(value)}"
        />
      `
      : `
        <textarea
          data-atlas-i18n-dynamic-field="${escapeHtmlAttribute(field.name)}"
          maxlength="${Number(field.maxLength || 10000)}"
        >${escapeHtml(value)}</textarea>
      `

  return `
    <div class="atlas-i18n-dynamic-field">
      <section class="atlas-i18n-source">
        <strong>RO · ${escapeHtml(label)}</strong>
        <p>${escapeHtml(field.sourceValue || '')}</p>
      </section>

      <div class="field">
        <label>EN · ${escapeHtml(label)}</label>
        ${control}
      </div>
    </div>
  `
}

async function openDynamicEntityTranslationManager(
  entityType,
  entityId
) {
  const config = DYNAMIC_TRANSLATION_CONFIG[entityType]

  if (!config) return

  closeTranslationManager()

  let source

  try {
    source = await fetchDynamicTranslationSource(
      entityType,
      entityId
    )
  } catch (error) {
    window.alert(error.message)
    return
  }

  const backdrop = document.createElement('div')
  backdrop.id = 'atlasI18nBackdrop'
  backdrop.className =
    'modal-backdrop atlas-i18n-backdrop open'

  const entityLabel =
    language === 'en'
      ? config.labelEn
      : config.labelRo

  backdrop.innerHTML = `
    <div
      class="modal atlas-i18n-modal"
      role="dialog"
      aria-modal="true"
      aria-labelledby="atlasI18nTitle"
    >
      <div class="modal-head">
        <div>
          <h3 id="atlasI18nTitle">${escapeHtml(entityLabel)} · RO → EN</h3>
          <p>${
            language === 'en'
              ? 'Romanian remains the source. Empty English fields automatically fall back to Romanian.'
              : 'Româna rămâne sursa. Câmpurile EN goale folosesc automat varianta în română.'
          }</p>
        </div>

        <button
          class="icon-btn"
          type="button"
          data-atlas-i18n-close
          aria-label="${language === 'en' ? 'Close' : 'Închide'}"
        >✕</button>
      </div>

      <div class="atlas-i18n-body">
        <div class="atlas-i18n-dynamic-fields">
          ${source.fields
            .map((field) =>
              dynamicTranslationFieldMarkup(
                entityType,
                Number(entityId),
                field
              )
            )
            .join('')}
        </div>

        <div
          class="atlas-i18n-status"
          id="atlasI18nStatus"
          aria-live="polite"
        ></div>
      </div>

      <div class="modal-foot">
        <button
          class="btn atlas-i18n-danger"
          id="atlasI18nRemoveBtn"
          type="button"
        >${
          language === 'en'
            ? 'Remove English translations'
            : 'Șterge traducerile EN'
        }</button>

        <button
          class="btn"
          type="button"
          data-atlas-i18n-close
        >${language === 'en' ? 'Cancel' : 'Renunță'}</button>

        <button
          class="btn primary"
          id="atlasI18nSaveBtn"
          type="button"
        >${language === 'en' ? 'Save English' : 'Salvează EN'}</button>
      </div>
    </div>
  `

  document.body.appendChild(backdrop)

  backdrop
    .querySelectorAll('[data-atlas-i18n-close]')
    .forEach((button) => {
      button.addEventListener(
        'click',
        closeTranslationManager
      )
    })

  const collectValues = (clear = false) => {
    const values = {}

    backdrop
      .querySelectorAll('[data-atlas-i18n-dynamic-field]')
      .forEach((field) => {
        values[field.dataset.atlasI18nDynamicField] =
          clear ? '' : field.value
      })

    return values
  }

  const saveButton = backdrop.querySelector(
    '#atlasI18nSaveBtn'
  )
  const removeButton = backdrop.querySelector(
    '#atlasI18nRemoveBtn'
  )
  const status = backdrop.querySelector(
    '#atlasI18nStatus'
  )

  saveButton?.addEventListener('click', async () => {
    saveButton.disabled = true
    if (removeButton) removeButton.disabled = true
    status.textContent =
      language === 'en'
        ? 'Saving translations...'
        : 'Se salvează traducerile...'

    try {
      await saveDynamicEntityTranslations(
        entityType,
        Number(entityId),
        collectValues()
      )

      translationLoadFinished = true
      scheduleApply()

      status.textContent =
        language === 'en'
          ? 'English translations saved.'
          : 'Traducerile EN au fost salvate.'

      window.setTimeout(
        closeTranslationManager,
        450
      )
    } catch (error) {
      status.textContent = error.message
    } finally {
      saveButton.disabled = false
      if (removeButton) removeButton.disabled = false
    }
  })

  removeButton?.addEventListener('click', async () => {
    const confirmed = window.confirm(
      language === 'en'
        ? 'Remove every English translation for this item?'
        : 'Ștergi toate traducerile EN pentru acest element?'
    )

    if (!confirmed) return

    removeButton.disabled = true
    if (saveButton) saveButton.disabled = true

    status.textContent =
      language === 'en'
        ? 'Removing translations...'
        : 'Se șterg traducerile...'

    try {
      await removeAllDynamicEntityTranslations(
        entityType,
        Number(entityId)
      )

      scheduleApply()

      status.textContent =
        language === 'en'
          ? 'English translations removed.'
          : 'Traducerile EN au fost șterse.'

      window.setTimeout(
        closeTranslationManager,
        450
      )
    } catch (error) {
      status.textContent = error.message
    } finally {
      removeButton.disabled = false
      if (saveButton) saveButton.disabled = false
    }
  })
}

function installDynamicTranslationEditor() {
  if (window.__atlasDynamicTranslationEditorInstalled) return

  window.__atlasDynamicTranslationEditorInstalled = true

  document.addEventListener('click', (event) => {
    const button = event.target.closest(
      '[data-atlas-i18n-edit][data-atlas-i18n-id]'
    )

    if (!button) return

    event.preventDefault()
    event.stopPropagation()

    openDynamicEntityTranslationManager(
      button.dataset.atlasI18nEdit,
      Number(button.dataset.atlasI18nId)
    ).catch((error) => {
      console.error(
        '[Atlas i18n] Dynamic translation editor failed:',
        error
      )
      window.alert(error.message)
    })
  })
}

function scheduleApply() {
  if (scanQueued) return
  scanQueued = true

  requestAnimationFrame(() => {
    scanQueued = false

    if (language === 'en') {
      translateStaticTree(document.body)
      applyDynamicEntityTranslations()
    }

    updateLanguageSwitcher()
  })
}

function injectLanguageSwitcher() {
  if (document.getElementById('atlasLanguageSwitcher')) return

  const host =
    document.querySelector('.tools-header-right') ||
    document.querySelector('.tools-header') || document.querySelector('.study-header nav') || document.querySelector('main')

  if (!host) return

  const switcher = document.createElement('div')
  switcher.id = 'atlasLanguageSwitcher'
  switcher.className = 'atlas-language-switcher'
  switcher.setAttribute('role', 'group')
  switcher.setAttribute(
    'aria-label',
    language === 'en' ? 'Language' : 'Limbă'
  )

  switcher.innerHTML = `
    <button type="button" data-atlas-language="en">EN</button>
    <button type="button" data-atlas-language="ro">RO</button>
  `

  const collapseButton = document.getElementById('collapseBtn')

  if (collapseButton?.parentElement === host) {
    host.insertBefore(switcher, collapseButton)
  } else {
    host.appendChild(switcher)
  }

  switcher.addEventListener('click', (event) => {
    const button = event.target.closest(
      '[data-atlas-language]'
    )

    if (!button) return

    setLanguage(button.dataset.atlasLanguage)
  })

  updateLanguageSwitcher()
}

function updateLanguageSwitcher() {
  document
    .querySelectorAll('[data-atlas-language]')
    .forEach((button) => {
      const active =
        button.dataset.atlasLanguage === language

      button.classList.toggle('active', active)
      button.setAttribute(
        'aria-pressed',
        active ? 'true' : 'false'
      )
    })
}

function injectStyles() {
  if (document.getElementById('atlasI18nStyles')) return

  const style = document.createElement('style')
  style.id = 'atlasI18nStyles'

  style.textContent = `
    .atlas-language-switcher {
      display: inline-flex;
      align-items: center;
      gap: 3px;
      padding: 3px;
      border: 1px solid rgba(177, 76, 255, 0.18);
      border-radius: 10px;
      background: rgba(255,255,255,0.025);
      flex-shrink: 0;
    }

    .atlas-language-switcher button {
      min-width: 34px;
      height: 28px;
      padding: 0 7px;
      border: 0;
      border-radius: 7px;
      background: transparent;
      color: #9d9da8;
      font: inherit;
      font-size: 0.69rem;
      font-weight: 800;
      cursor: pointer;
    }

    .atlas-language-switcher button.active {
      color: #fff;
      background:
        linear-gradient(
          135deg,
          rgba(177,76,255,0.26),
          rgba(255,77,109,0.18)
        );
      box-shadow: inset 0 0 0 1px rgba(255,77,109,0.18);
    }

    .atlas-i18n-manager-button {
      width: 100%;
    }

    .atlas-i18n-backdrop {
      z-index: 150 !important;
    }

    .atlas-i18n-modal {
      width: min(900px, 100%);
      max-height: min(92vh, 900px);
      display: flex;
      flex-direction: column;
    }

    .atlas-i18n-body {
      min-height: 0;
      overflow: auto;
      padding: 18px;
      display: grid;
      gap: 16px;
    }

    .atlas-i18n-source {
      padding: 14px;
      border-radius: 14px;
      border: 1px solid rgba(255,255,255,0.06);
      background: rgba(255,255,255,0.025);
    }

    .atlas-i18n-source strong {
      display: block;
      margin-bottom: 7px;
      color: #f3f3f5;
    }

    .atlas-i18n-source p {
      margin: 0;
      color: #9d9da8;
      line-height: 1.55;
      white-space: pre-wrap;
      max-height: 130px;
      overflow: auto;
    }

    .atlas-i18n-editor {
      min-height: 280px;
      padding: 14px;
      border-radius: 12px;
      border: 1px solid rgba(177,76,255,0.18);
      background: rgba(255,255,255,0.03);
      color: #f3f3f5;
      line-height: 1.7;
      outline: none;
      overflow: auto;
    }

    .atlas-i18n-editor:focus {
      border-color: rgba(255,77,109,0.44);
      background: rgba(255,255,255,0.045);
    }

    .atlas-i18n-toolbar {
      display: flex;
      flex-wrap: wrap;
      gap: 7px;
      margin-bottom: 8px;
    }

    .atlas-i18n-toolbar button {
      min-width: 38px;
      min-height: 34px;
      padding: 6px 9px;
      border-radius: 9px;
      border: 1px solid rgba(177,76,255,0.17);
      background: rgba(255,255,255,0.025);
      color: #e8e8ed;
      cursor: pointer;
      font-weight: 700;
    }

    .atlas-i18n-dynamic-fields {
      display: grid;
      gap: 16px;
    }

    .atlas-i18n-dynamic-field {
      display: grid;
      gap: 10px;
    }

    .atlas-i18n-dynamic-field textarea {
      width: 100%;
      min-height: 96px;
      resize: vertical;
    }

    .atlas-i18n-dynamic-field input {
      width: 100%;
    }

    .atlas-i18n-status {
      min-height: 22px;
      color: #d5a9ff;
      font-size: 0.82rem;
    }

    .atlas-i18n-danger {
      color: #ffc2cd !important;
      border-color: rgba(255,77,109,0.25) !important;
      background: rgba(255,77,109,0.07) !important;
    }

    @media (max-width: 920px), (pointer: coarse) {
      .atlas-language-switcher button {
        min-width: 32px;
      }

      .atlas-i18n-backdrop {
        padding: 0 !important;
      }

      .atlas-i18n-modal {
        width: 100%;
        height: var(--atlas-viewport-height, 100dvh);
        max-height: var(--atlas-viewport-height, 100dvh);
        border-radius: 0 !important;
      }

      .atlas-i18n-body {
        flex: 1 1 auto;
        padding: 14px;
      }

      .atlas-i18n-editor {
        min-height: 42dvh;
      }
    }
  `

  document.head.appendChild(style)
}

async function loadTranslations() {
  try {
    translationRows = await fetchPublicTranslations({ origin: SUPABASE_URL, projectId: PROJECT_ID, key: SUPABASE_KEY })
    rebuildTranslationMap()
  } catch (error) {
    console.warn(
      '[Atlas i18n] Translations are unavailable. ' +
      'Run the bilingual foundation (15) and v90 dynamic-content migration (33) first.',
      error
    )
  } finally {
    translationLoadFinished = true
    scheduleApply()
  }
}

function getAccessToken() {
  try {
    const raw = localStorage.getItem(AUTH_STORAGE_KEY)
    if (!raw) return null

    let parsed = JSON.parse(raw)

    if (typeof parsed === 'string') {
      parsed = JSON.parse(parsed)
    }

    return (
      parsed?.access_token ||
      parsed?.session?.access_token ||
      parsed?.currentSession?.access_token ||
      null
    )
  } catch {
    return null
  }
}

async function fetchBaseNode(nodeId) {
  const url = new URL(`${SUPABASE_URL}/rest/v1/atlas_nodes`)
  url.searchParams.set(
    'select',
    'id,title,content,content_format'
  )
  url.searchParams.set(
    'project_id',
    `eq.${PROJECT_ID}`
  )
  url.searchParams.set('id', `eq.${nodeId}`)
  url.searchParams.set('limit', '1')

  const response = await fetch(url, {
    headers: {
      apikey: SUPABASE_KEY,
      accept: 'application/json'
    }
  })

  if (!response.ok) {
    throw new Error(
      `Node lookup failed with HTTP ${response.status}`
    )
  }

  const rows = await response.json()
  return Array.isArray(rows) ? rows[0] || null : null
}

async function saveNodeTranslation(
  nodeId,
  titleValue,
  contentValue
) {
  const accessToken = getAccessToken()

  if (!accessToken) {
    throw new Error(
      language === 'en'
        ? 'Editor authentication is required.'
        : 'Este necesară autentificarea de editor.'
    )
  }

  const now = new Date().toISOString()

  const rows = [
    {
      project_id: PROJECT_ID,
      entity_type: 'node',
      entity_id: nodeId,
      field_name: 'title',
      language: SECONDARY_LANGUAGE,
      value: titleValue.trim(),
      content_format: 'plain',
      updated_at: now
    },
    {
      project_id: PROJECT_ID,
      entity_type: 'node',
      entity_id: nodeId,
      field_name: 'content',
      language: SECONDARY_LANGUAGE,
      value: sanitizeTranslatedHtml(contentValue),
      content_format: 'html',
      updated_at: now
    }
  ]

  const url = new URL(
    `${SUPABASE_URL}/rest/v1/atlas_translations`
  )

  url.searchParams.set(
    'on_conflict',
    'project_id,entity_type,entity_id,field_name,language'
  )

  const response = await fetch(url, {
    method: 'POST',
    headers: {
      apikey: SUPABASE_KEY,
      authorization: `Bearer ${accessToken}`,
      'content-type': 'application/json',
      prefer: 'resolution=merge-duplicates,return=representation'
    },
    body: JSON.stringify(rows)
  })

  if (!response.ok) {
    const body = await response.text()
    throw new Error(
      `Translation save failed with HTTP ${response.status}: ${body}`
    )
  }

  const savedRows = await response.json()

  ;(Array.isArray(savedRows) ? savedRows : rows).forEach(
    (saved) => {
      const key = translationKey(
        saved.entity_type,
        saved.entity_id,
        saved.field_name,
        saved.language
      )

      translationMap.set(key, saved)
    }
  )
}

async function removeNodeTranslation(nodeId) {
  const accessToken = getAccessToken()

  if (!accessToken) {
    throw new Error(
      language === 'en'
        ? 'Editor authentication is required.'
        : 'Este necesară autentificarea de editor.'
    )
  }

  const url = new URL(
    `${SUPABASE_URL}/rest/v1/atlas_translations`
  )

  url.searchParams.set('project_id', `eq.${PROJECT_ID}`)
  url.searchParams.set('entity_type', 'eq.node')
  url.searchParams.set('entity_id', `eq.${nodeId}`)
  url.searchParams.set(
    'language',
    `eq.${SECONDARY_LANGUAGE}`
  )
  url.searchParams.set(
    'field_name',
    'in.(title,content)'
  )

  const response = await fetch(url, {
    method: 'DELETE',
    headers: {
      apikey: SUPABASE_KEY,
      authorization: `Bearer ${accessToken}`,
      prefer: 'return=minimal'
    }
  })

  if (!response.ok) {
    const body = await response.text()
    throw new Error(
      `Translation delete failed with HTTP ${response.status}: ${body}`
    )
  }

  translationMap.delete(
    translationKey('node', nodeId, 'title')
  )
  translationMap.delete(
    translationKey('node', nodeId, 'content')
  )
}


async function fetchBaseEdge(sourceId, targetId) {
  const url = new URL(`${SUPABASE_URL}/rest/v1/atlas_edges`)
  url.searchParams.set(
    'select',
    'source_id,target_id,label'
  )
  url.searchParams.set(
    'project_id',
    `eq.${PROJECT_ID}`
  )
  url.searchParams.set('source_id', `eq.${Number(sourceId)}`)
  url.searchParams.set('target_id', `eq.${Number(targetId)}`)
  url.searchParams.set('limit', '1')

  const response = await fetch(url, {
    headers: {
      apikey: SUPABASE_KEY,
      accept: 'application/json'
    }
  })

  if (!response.ok) {
    throw new Error(
      `Relation lookup failed with HTTP ${response.status}`
    )
  }

  const rows = await response.json()
  return Array.isArray(rows) ? rows[0] || null : null
}

async function saveEdgeTranslation(sourceId, targetId, labelValue) {
  const accessToken = getAccessToken()

  if (!accessToken) {
    throw new Error(
      language === 'en'
        ? 'Editor authentication is required.'
        : 'Este necesară autentificarea de editor.'
    )
  }

  const entityId = edgeTranslationId(sourceId, targetId)

  if (!entityId) {
    throw new Error(
      language === 'en'
        ? 'Invalid relation identity.'
        : 'Identitatea relației nu este validă.'
    )
  }

  const row = {
    project_id: PROJECT_ID,
    entity_type: 'edge',
    entity_id: entityId,
    field_name: 'label',
    language: SECONDARY_LANGUAGE,
    value: labelValue.trim(),
    content_format: 'plain',
    updated_at: new Date().toISOString()
  }

  const url = new URL(
    `${SUPABASE_URL}/rest/v1/atlas_translations`
  )

  url.searchParams.set(
    'on_conflict',
    'project_id,entity_type,entity_id,field_name,language'
  )

  const response = await fetch(url, {
    method: 'POST',
    headers: {
      apikey: SUPABASE_KEY,
      authorization: `Bearer ${accessToken}`,
      'content-type': 'application/json',
      prefer: 'resolution=merge-duplicates,return=representation'
    },
    body: JSON.stringify(row)
  })

  if (!response.ok) {
    const body = await response.text()
    throw new Error(
      `Relation translation save failed with HTTP ${response.status}: ${body}`
    )
  }

  const saved = await response.json()
  const savedRow = Array.isArray(saved) ? saved[0] || row : row

  translationMap.set(
    translationKey('edge', entityId, 'label'),
    savedRow
  )
}

async function removeEdgeTranslation(sourceId, targetId) {
  const accessToken = getAccessToken()

  if (!accessToken) {
    throw new Error(
      language === 'en'
        ? 'Editor authentication is required.'
        : 'Este necesară autentificarea de editor.'
    )
  }

  const entityId = edgeTranslationId(sourceId, targetId)

  if (!entityId) return

  const url = new URL(
    `${SUPABASE_URL}/rest/v1/atlas_translations`
  )

  url.searchParams.set('project_id', `eq.${PROJECT_ID}`)
  url.searchParams.set('entity_type', 'eq.edge')
  url.searchParams.set('entity_id', `eq.${entityId}`)
  url.searchParams.set('language', `eq.${SECONDARY_LANGUAGE}`)
  url.searchParams.set('field_name', 'eq.label')

  const response = await fetch(url, {
    method: 'DELETE',
    headers: {
      apikey: SUPABASE_KEY,
      authorization: `Bearer ${accessToken}`,
      prefer: 'return=minimal'
    }
  })

  if (!response.ok) {
    const body = await response.text()
    throw new Error(
      `Relation translation delete failed with HTTP ${response.status}: ${body}`
    )
  }

  translationMap.delete(
    translationKey('edge', entityId, 'label')
  )
}

async function openEdgeTranslationManager(selection) {
  const { sourceId, targetId } = selection
  const entityId = edgeTranslationId(sourceId, targetId)

  closeTranslationManager()

  let edge

  try {
    edge = await fetchBaseEdge(sourceId, targetId)
  } catch (error) {
    window.alert(error.message)
    return
  }

  if (!edge) {
    window.alert(
      language === 'en'
        ? 'The selected relation no longer exists.'
        : 'Relația selectată nu mai există.'
    )
    return
  }

  const labelTranslation = getTranslation(
    'edge',
    entityId,
    'label'
  )

  const backdrop = document.createElement('div')
  backdrop.id = 'atlasI18nBackdrop'
  backdrop.className =
    'modal-backdrop atlas-i18n-backdrop open'

  backdrop.innerHTML = `
    <div
      class="modal atlas-i18n-modal"
      role="dialog"
      aria-modal="true"
      aria-labelledby="atlasI18nTitle"
    >
      <div class="modal-head">
        <div>
          <h3 id="atlasI18nTitle">${
            language === 'en'
              ? 'Relation translation · Romanian → English'
              : 'Traducere relație · Română → Engleză'
          }</h3>
          <p>${
            language === 'en'
              ? 'Translate the relation label shown on the Atlas map and inside node documentation.'
              : 'Tradu eticheta relației afișată pe hartă și în documentația nodurilor.'
          }</p>
        </div>

        <button
          class="icon-btn"
          type="button"
          data-atlas-i18n-close
          aria-label="${language === 'en' ? 'Close' : 'Închide'}"
        >✕</button>
      </div>

      <div class="atlas-i18n-body">
        <section class="atlas-i18n-source">
          <strong>RO · ${
            escapeHtml(edge.label || 'relație')
          }</strong>
          <p>${
            language === 'en'
              ? 'Original relation label'
              : 'Eticheta originală a relației'
          }</p>
        </section>

        <div class="field">
          <label for="atlasI18nEdgeLabelInput">EN · ${
            language === 'en'
              ? 'Relation label'
              : 'Eticheta relației'
          }</label>

          <input
            id="atlasI18nEdgeLabelInput"
            maxlength="240"
            value="${escapeHtmlAttribute(
              labelTranslation?.value || ''
            )}"
            placeholder="${
              language === 'en'
                ? 'Example: depends on / uses / continues to'
                : 'Ex: depends on / uses / continues to'
            }"
          />
        </div>

        <div
          class="atlas-i18n-status"
          id="atlasI18nStatus"
          aria-live="polite"
        ></div>
      </div>

      <div class="modal-foot">
        <button
          class="btn atlas-i18n-danger"
          id="atlasI18nRemoveBtn"
          type="button"
        >${
          language === 'en'
            ? 'Remove English translation'
            : 'Șterge traducerea EN'
        }</button>

        <button
          class="btn"
          type="button"
          data-atlas-i18n-close
        >${language === 'en' ? 'Cancel' : 'Renunță'}</button>

        <button
          class="btn primary"
          id="atlasI18nSaveBtn"
          type="button"
        >${language === 'en' ? 'Save English' : 'Salvează EN'}</button>
      </div>
    </div>
  `

  document.body.appendChild(backdrop)

  backdrop
    .querySelectorAll('[data-atlas-i18n-close]')
    .forEach((button) => {
      button.addEventListener(
        'click',
        closeTranslationManager
      )
    })

  document
    .getElementById('atlasI18nSaveBtn')
    ?.addEventListener('click', async () => {
      const status = document.getElementById(
        'atlasI18nStatus'
      )
      const saveButton = document.getElementById(
        'atlasI18nSaveBtn'
      )
      const labelValue =
        document.getElementById(
          'atlasI18nEdgeLabelInput'
        )?.value || ''

      if (!labelValue.trim()) {
        status.textContent =
          language === 'en'
            ? 'Add the English relation label first.'
            : 'Adaugă mai întâi eticheta relației în engleză.'
        return
      }

      saveButton.disabled = true
      status.textContent =
        language === 'en'
          ? 'Saving relation translation...'
          : 'Se salvează traducerea relației...'

      try {
        await saveEdgeTranslation(
          sourceId,
          targetId,
          labelValue
        )

        status.textContent =
          language === 'en'
            ? 'English relation translation saved.'
            : 'Traducerea EN a relației a fost salvată.'

        translationLoadFinished = true
  
        window.setTimeout(
          closeTranslationManager,
          450
        )
      } catch (error) {
        status.textContent = error.message
      } finally {
        saveButton.disabled = false
      }
    })

  document
    .getElementById('atlasI18nRemoveBtn')
    ?.addEventListener('click', async () => {
      const confirmed = window.confirm(
        language === 'en'
          ? 'Remove the English translation for this relation?'
          : 'Ștergi traducerea EN pentru această relație?'
      )

      if (!confirmed) return

      const status = document.getElementById(
        'atlasI18nStatus'
      )

      try {
        status.textContent =
          language === 'en'
            ? 'Removing relation translation...'
            : 'Se șterge traducerea relației...'

        await removeEdgeTranslation(
          sourceId,
          targetId
        )

        status.textContent =
          language === 'en'
            ? 'English relation translation removed.'
            : 'Traducerea EN a relației a fost ștearsă.'

        window.setTimeout(() => {
          closeTranslationManager()
          window.location.reload()
        }, 450)
      } catch (error) {
        status.textContent = error.message
      }
    })
}

function injectTranslationManagerButton() {
  if (
    document.getElementById(
      'atlasTranslationManagerBtn'
    )
  ) {
    return
  }

  const editorAdminActions = document.querySelector(
    '#editorAdminSection .compact-grid'
  )

  if (!editorAdminActions) return

  const button = document.createElement('button')
  button.id = 'atlasTranslationManagerBtn'
  button.type = 'button'
  button.className =
    'btn atlas-i18n-manager-button'
  button.textContent =
    language === 'en'
      ? 'RO / EN translations'
      : 'Traduceri RO / EN'

  button.addEventListener('click', () => {
    openTranslationManager()
  })

  editorAdminActions.appendChild(button)
}

function closeTranslationManager() {
  document
    .getElementById('atlasI18nBackdrop')
    ?.remove()
}

function execEditorCommand(command, value = null) {
  const editor = document.getElementById(
    'atlasI18nContentEditor'
  )

  if (!editor) return

  editor.focus()

  if (command === 'createLink') {
    const url = window.prompt(
      language === 'en'
        ? 'HTTPS link:'
        : 'Link HTTPS:'
    )

    if (!url || !/^https?:\/\//i.test(url.trim())) {
      return
    }

    document.execCommand(
      'createLink',
      false,
      url.trim()
    )

    return
  }

  document.execCommand(command, false, value)
}

async function openTranslationManager() {
  const edgeSelection = getCurrentEdgeSelection()

  if (edgeSelection) {
    await openEdgeTranslationManager(edgeSelection)
    return
  }

  const nodeId = getCurrentNodeId()

  if (!nodeId) {
    window.alert(
      language === 'en'
        ? 'Select a node or relation first.'
        : 'Selectează mai întâi un nod sau o relație.'
    )
    return
  }

  closeTranslationManager()

  let node

  try {
    node = await fetchBaseNode(nodeId)
  } catch (error) {
    window.alert(error.message)
    return
  }

  if (!node) {
    window.alert(
      language === 'en'
        ? 'The selected node no longer exists.'
        : 'Nodul selectat nu mai există.'
    )
    return
  }

  try {
    const rows = await fetchPublicTranslations({ origin: SUPABASE_URL, projectId: PROJECT_ID, key: SUPABASE_KEY, nodeId })
    rows.forEach(row => translationMap.set(translationKey(row.entity_type,row.entity_id,row.field_name,row.language),row))
  } catch (error) { window.alert(error.message); return }

  const titleTranslation = getTranslation(
    'node',
    nodeId,
    'title'
  )

  const contentTranslation = getTranslation(
    'node',
    nodeId,
    'content'
  )

  const sourcePlain = node.content_format === 'html'
    ? plainTextFromHtml(node.content)
    : String(node.content || '')

  const backdrop = document.createElement('div')
  backdrop.id = 'atlasI18nBackdrop'
  backdrop.className =
    'modal-backdrop atlas-i18n-backdrop open'

  backdrop.innerHTML = `
    <div
      class="modal atlas-i18n-modal"
      role="dialog"
      aria-modal="true"
      aria-labelledby="atlasI18nTitle"
    >
      <div class="modal-head">
        <div>
          <h3 id="atlasI18nTitle">${
            language === 'en'
              ? 'Node translation · Romanian → English'
              : 'Traducere nod · Română → Engleză'
          }</h3>
          <p>${
            language === 'en'
              ? 'Romanian remains the source language. If an English field is empty, readers automatically see the Romanian version.'
              : 'Româna rămâne limba-sursă. Dacă un câmp EN lipsește, cititorii văd automat varianta în română.'
          }</p>
        </div>

        <button
          class="icon-btn"
          type="button"
          data-atlas-i18n-close
          aria-label="${
            language === 'en' ? 'Close' : 'Închide'
          }"
        >✕</button>
      </div>

      <div class="atlas-i18n-body">
        <section class="atlas-i18n-source">
          <strong>RO · ${escapeHtml(node.title || '')}</strong>
          <p>${escapeHtml(sourcePlain || '')}</p>
        </section>

        <div class="field">
          <label for="atlasI18nTitleInput">EN · ${
            language === 'en' ? 'Title' : 'Titlu'
          }</label>
          <input
            id="atlasI18nTitleInput"
            maxlength="240"
            value="${escapeHtmlAttribute(
              titleTranslation?.value || ''
            )}"
            placeholder="${
              language === 'en'
                ? 'English node title'
                : 'Titlul nodului în engleză'
            }"
          />
        </div>

        <div class="field">
          <label>EN · ${
            language === 'en'
              ? 'Full documentation'
              : 'Documentație completă'
          }</label>

          <div
            class="atlas-i18n-toolbar"
            role="toolbar"
            aria-label="${
              language === 'en'
                ? 'English translation formatting'
                : 'Formatarea traducerii EN'
            }"
          >
            <button type="button" data-i18n-command="bold"><strong>B</strong></button>
            <button type="button" data-i18n-command="italic"><em>I</em></button>
            <button type="button" data-i18n-command="underline"><u>U</u></button>
            <button type="button" data-i18n-command="formatBlock" data-i18n-value="h2">H2</button>
            <button type="button" data-i18n-command="formatBlock" data-i18n-value="h3">H3</button>
            <button type="button" data-i18n-command="insertUnorderedList">• ${
              language === 'en' ? 'List' : 'Listă'
            }</button>
            <button type="button" data-i18n-command="insertOrderedList">1. ${
              language === 'en' ? 'List' : 'Listă'
            }</button>
            <button type="button" data-i18n-command="createLink">Link</button>
            <button type="button" data-i18n-command="removeFormat">Tx</button>
          </div>

          <div
            id="atlasI18nContentEditor"
            class="atlas-i18n-editor"
            contenteditable="true"
            role="textbox"
            aria-multiline="true"
          >${sanitizeTranslatedHtml(
            contentTranslation?.value || ''
          )}</div>
        </div>

        <div
          class="atlas-i18n-status"
          id="atlasI18nStatus"
          aria-live="polite"
        ></div>
      </div>

      <div class="modal-foot">
        <button
          class="btn atlas-i18n-danger"
          id="atlasI18nRemoveBtn"
          type="button"
        >${
          language === 'en'
            ? 'Remove English translation'
            : 'Șterge traducerea EN'
        }</button>

        <button
          class="btn"
          type="button"
          data-atlas-i18n-close
        >${
          language === 'en' ? 'Cancel' : 'Renunță'
        }</button>

        <button
          class="btn primary"
          id="atlasI18nSaveBtn"
          type="button"
        >${
          language === 'en'
            ? 'Save English'
            : 'Salvează EN'
        }</button>
      </div>
    </div>
  `

  document.body.appendChild(backdrop)

  backdrop
    .querySelectorAll('[data-atlas-i18n-close]')
    .forEach((button) => {
      button.addEventListener(
        'click',
        closeTranslationManager
      )
    })

  backdrop
    .querySelector('.atlas-i18n-toolbar')
    ?.addEventListener('click', (event) => {
      const button = event.target.closest(
        '[data-i18n-command]'
      )

      if (!button) return

      execEditorCommand(
        button.dataset.i18nCommand,
        button.dataset.i18nValue || null
      )
    })

  document
    .getElementById('atlasI18nSaveBtn')
    ?.addEventListener('click', async () => {
      const status = document.getElementById(
        'atlasI18nStatus'
      )
      const saveButton = document.getElementById(
        'atlasI18nSaveBtn'
      )

      const titleValue =
        document.getElementById(
          'atlasI18nTitleInput'
        )?.value || ''

      const contentValue =
        document.getElementById(
          'atlasI18nContentEditor'
        )?.innerHTML || ''

      if (!titleValue.trim()) {
        status.textContent =
          language === 'en'
            ? 'Add an English title first.'
            : 'Adaugă mai întâi titlul în engleză.'
        return
      }

      saveButton.disabled = true
      status.textContent =
        language === 'en'
          ? 'Saving translation...'
          : 'Se salvează traducerea...'

      try {
        await saveNodeTranslation(
          nodeId,
          titleValue,
          contentValue
        )

        status.textContent =
          language === 'en'
            ? 'English translation saved.'
            : 'Traducerea EN a fost salvată.'

        translationLoadFinished = true
  
        window.setTimeout(
          closeTranslationManager,
          450
        )
      } catch (error) {
        status.textContent = error.message
      } finally {
        saveButton.disabled = false
      }
    })

  document
    .getElementById('atlasI18nRemoveBtn')
    ?.addEventListener('click', async () => {
      const confirmed = window.confirm(
        language === 'en'
          ? 'Remove the English title and documentation for this node?'
          : 'Ștergi titlul și documentația EN pentru acest nod?'
      )

      if (!confirmed) return

      const status = document.getElementById(
        'atlasI18nStatus'
      )

      try {
        status.textContent =
          language === 'en'
            ? 'Removing translation...'
            : 'Se șterge traducerea...'

        await removeNodeTranslation(nodeId)

        status.textContent =
          language === 'en'
            ? 'English translation removed.'
            : 'Traducerea EN a fost ștearsă.'

        window.setTimeout(() => {
          closeTranslationManager()
          window.location.reload()
        }, 450)
      } catch (error) {
        status.textContent = error.message
      }
    })
}

function escapeHtml(value) {
  return String(value ?? '')
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#039;')
}

function escapeHtmlAttribute(value) {
  return escapeHtml(value)
}

function startObserver() {
  if (language !== 'en') return

  const observer = new MutationObserver((records) => {
    const addedNodes = new Set()
    const changedEntities = new Set()

    for (const record of records) {
      if (!record.target.isConnected) continue

      if (record.type === 'attributes') {
        translateAttributes(record.target)
      } else if (record.type === 'characterData') {
        translateTextNode(record.target)
      } else {
        for (const node of record.addedNodes) {
          if (node.isConnected) addedNodes.add(node)
        }
      }

      if (record.type !== 'attributes') {
        const element = record.target instanceof Element ? record.target : record.target.parentElement
        const entity = element?.closest(DYNAMIC_ENTITY_SELECTOR)
        if (entity) changedEntities.add(entity)
      }
    }

    for (const node of addedNodes) {
      if (node instanceof Text) {
        translateTextNode(node)
      } else if (node instanceof Element) {
        translateStaticTree(node)
        applyDynamicEntityTranslations(node)
      }
    }

    for (const entity of changedEntities) translateDynamicEntity(entity)
  })

  observer.observe(document.documentElement, {
    childList: true,
    subtree: true,
    characterData: true,
    attributes: true,
    attributeFilter: ['placeholder', 'aria-label', 'data-placeholder', 'title']
  })
}

function init() {
  document.documentElement.lang = language
  document.documentElement.dataset.atlasLanguage = language

  installEnglishDialogTranslation()
  installDynamicTranslationEditor()
  injectStyles()
  injectLanguageSwitcher()

  if (language === 'en') {
    translateStaticTree(document.body)
  }

  startObserver()
  loadTranslations()
  scheduleApply()

  window.addEventListener('popstate', scheduleApply)
}

if (document.readyState === 'loading') {
  document.addEventListener(
    'DOMContentLoaded',
    init,
    { once: true }
  )
} else {
  init()
}


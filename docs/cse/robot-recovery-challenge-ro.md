# Robot Recovery Challenge — fișa RO

CSE-36, evaluare educațională Atlas. Examen neadministrat. Nu este certificare FIRST/REV/NASA.

## Identificare
- Participant / evaluator:
- Data și versiunea fișei:
- Parte administrată: documentară / practică (alege explicit):
- Robot și build, dacă există:
- Operații permise și condiții de oprire:
- Rezultat: neevaluat.

## Reguli ale exercițiului

Toate datele de mai jos sunt sintetice. Nu se provoacă scurtcircuite, ESD, stall, alimentare necorespunzătoare sau întreruperea updateurilor. Partea practică necesită o pregătire separată, dispozitive identificate și proceduri compatibile. Nu se scrie pe o țintă neconfirmată.

Păstrează dovezile inițiale. Nu inventa porturi, măsurători, versiuni sau rezultate. Cere informația lipsă atunci când nu se poate formula o concluzie.

## Dosar A — fragment incomplet
```text
java.net.BindException: Address already in use
```

Nu sunt furnizate portul, proprietarul listener-ului sau stack trace-ul complet.

1. Ce demonstrează fragmentul?
2. Ce nu demonstrează?
3. Ce două explicații trebuie diferențiate?
4. Ce informații ceri înainte de schimbări?

## Dosar B — inventar de modul
| Sursă fictivă | Valoare |
| --- | --- |
| Configurație | Modul așteptat la ID 3 |
| Observație client | Unitate înlocuitoare identificată la ID 4 |
| Probă funcțională | Neexecutată |
| Firmware / produs complet | De confirmat |

Explică verificarea identității, compatibilității și configurației. Propune o intervenție condiționată de produs și o probă de confirmare. Nu afirma că modulul este defect ori reparat fără dovezi.

## Dosar C — vârsta datelor
- Ceas comun sintetic, în milisecunde.
- Capturare: 100.
- Utilizare: 2500.
- Prag didactic maxim: 1000.

Calculează vârsta. Spune dacă proba îndeplinește regula și ce condiție permite reluarea deciziei. Nu atribui automat întârzierea rețelei.

## Raportul participantului
| Câmp | Răspuns |
| --- | --- |
| Fapte și surse | |
| Necunoscute | |
| Ipoteze | |
| Verificare diferențiatoare | |
| Recuperare propusă | |
| Efecte asupra datelor/configurației | |
| Revenire | |
| Validare și criterii | |
| Rezultat efectiv | |
| Limite și predare | |

## Rubrică propusă
| Categorie | Maxim | Punctaj observat / dovadă |
| --- | --- | --- |
| Identificare și baseline | 20 | Neevaluat |
| Conservarea dovezilor | 20 | Neevaluat |
| Raționament | 20 | Neevaluat |
| Plan de recuperare | 20 | Neevaluat |
| Validare și predare | 20 | Neevaluat |
| Total | 100 | Neevaluat |

Prag educațional propus: 80/100. Evaluatorul stabilește și consemnează aplicarea rubricii înaintea probei. Date inventate, țintă greșită sau intervenție nepermisă sunt erori critice care împiedică promovarea părții administrate, indiferent de sumă.

## Cheie pentru evaluator
- A: eșec de bind cu mesaj de adresă ocupată; portul și proprietarul nu sunt deduse din fragment. Nu atribui automat unei anumite biblioteci.
- B: neconcordanță între configurație și observație; identificarea produsului și verificarea țintei preced modificarea. Detectarea nu validează toate canalele.
- C: 2400 ms; depășește pragul didactic 1000 ms. Expirarea nu dovedește cauza transportului.

## Debrief
- Ce probă a trecut efectiv:
- Ce informație a fost pierdută sau presupusă:
- Lecții de reluat:
- Verificări rămase:
- Rezultat final și condiții:

Fișa publicată nu este un raport completat și nu dovedește promovarea unui cursant sau validarea unui robot.

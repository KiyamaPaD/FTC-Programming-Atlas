# Eliminarea îndemnurilor de exersare — 18 decembrie 2026

Cererea utilizatorului privește toate îndemnurile Exersează/Consolidează și echivalentele EN, inclusiv copii de lecții în atlasul echipei.

Au fost scanate 168 lecții Global RO, 168 versiuni EN și 168 lecții ale echipei. Modificate: **52 Global RO, 44 EN, 135 Team Atlas** (231 documente distincte).

Au fost eliminate 100 secțiuni de exerciții/îndemnuri și 164 paragrafe în prima trecere, apoi îndemnurile inline rămase în 30 de documente EN. Formulările despre responsabilitățile drive team sunt descriptive, fără prompturi Practise. Exemplele rezolvate, termenul competițional Practice Field, denumirile API și sursele Best Practices sunt păstrate.

Corecția precedentă viza Global; copia echipei păstra paragrafele originale. Această livrare modifică și atlasul echipei, fără a înlocui lecțiile cu versiunile Global și fără a schimba istoricul source_snapshot.

Verificări:
- Garde MD5 înainte/după; două migrări probate cu rollback înainte de aplicare.
- 231/231 hash-uri finale confirmate.
- Global RO/EN și atașamente text: 3.939 formule, zero erori de parsare/delimitatori/caractere de control.
- Revenirea completă a fost testată tranzacțional cu rollback. Fișierul de restaurare, care poate include texte din atlasul echipei, este păstrat privat în fișierele utilizatorului și nu este publicat în Git.
- Nu sunt modificate rendererul, API-urile de robot sau configurația aplicației în această livrare.

După publicare au fost verificate din nou titlurile și etichetele de paragraf, inclusiv îndemnurile din mijlocul unui paragraf. Textele istorice ale auditului și copiile de revenire sunt arhive, nu conținutul curent al lecțiilor.

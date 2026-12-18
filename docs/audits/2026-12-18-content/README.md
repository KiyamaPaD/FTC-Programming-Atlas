# Audit formule și încărcare editorială — 18 decembrie 2026

Au fost parcurse automat toate cele **168 de documente Global RO**, **168 de documente EN** și cele **24 de atașamente text** eligibile pentru formule. Cele **443 de atașamente de cod** au inventar separat, inclusiv grupurile cu conținut identic. Nu sunt pretinse compilarea tuturor exemplelor sau verificarea hardware a fiecărui program.

## Rezultat publicat

- 127 lecții RO și 104 versiuni EN modificate, cu 78.122 caractere eliminate net.
- 238 paragrafe cu întrebări izolate Practice/Exersează, 10 provocări repetitive, 36 mini-recapitulări, 8 liste de întrebări de evaluare și 6 paragrafe de evaluare eliminate. Sunt păstrate explicațiile, exemplele rezolvate, laboratoarele cu metodă, listele operaționale și fiecare URL distinct al surselor.
- 33 note de publicare consolidate în câte o limită de validare pe lecție. Textele anterioare sunt păstrate în archived-editorial-notes.json; EN nu mai stivuiește câte o notificare pentru fiecare extensie CSE.
- O fișă text de lifecycle repetată a fost scoasă din fluxul lecției; atașamentul rămâne în bibliotecă. Fișierele Java nu sunt șterse.
- Cardurile inline nu mai repetă titlul și descrierea identice cu elementele imediat precedente din lecție. O explicație diferită rămâne afișată.

## Formule

Audit inițial: 4.010 expresii recunoscute în text eligibil, o eroare KaTeX strict și delimitatori despărțiți de parsarea HTML în două documente. Cuvântul românesc „ieșire” este trecut din mathrm în text. Comparațiile sunt codificate ca text HTML, inclusiv în Dashboard RO și bang-bang EN.

Audit după curățare: **3.941 formule, zero erori de parsare, zero avertismente de delimitatori și zero caractere de control**. Scăderea numărului provine din paragrafele de exerciții eliminate. Acest rezultat privește corpusul și setările KaTeX ale aplicației, nu certifică aspectul vizual pe orice ecran.

Protecția din renderer rulează înainte de HTML parsing, astfel încât un `<` dintr-o formulă viitoare să nu devină tag HTML. Este idempotentă, păstrează entitățile deja codificate și nu activează HTML în KaTeX. Securitatea trust:false și sanitizarea rămân active.

## Probe și revenire

- 161/161 teste ale aplicației; release checks v159 și mobile web build trecute.
- Patru loturi SQL testate cu rollback înainte de publicare, cu hash înainte/după pentru fiecare document. După aplicare, toate cele 231 de hash-uri publicate corespund rezultatului așteptat.
- Ultimul lot a necesitat recuperarea înregistrării migrării după o coliziune de timestamp; conținutul era deja aplicat și a fost verificat prin hash înaintea înregistrării de recuperare.
- [rollback.sql](rollback.sql) restaurează exact textele anterioare și refuză suprascrierea dacă documentele s-au schimbat între timp. Nu rula revenirea peste editări ulterioare fără revizuire.
- Inventarul [changes.json](changes.json) indică documentele și motivele; [math-before.json](math-before.json) și [math-after.json](math-after.json) păstrează rezultatele scannerului.

Reproducere pe exporturi JSON actuale, filtrate la proiectul ftc-main:

```bash
python3 scripts/audit-content-html.py --nodes nodes.json --translations translations.json --snippets snippets.json --output math-input.json
node scripts/audit-math-corpus.mjs math-input.json math-report.json --check
npm test
npm run release:check
```

O trecere editorială și un scan de formule nu dovedesc validitatea fiecărui model fizic sau compatibilitatea fiecărui exemplu FTC cu orice versiune de SDK. Listele utile de diagnostic și exemplele practice au rămas în documentație; inventarul de cod nu este raport de compilare.

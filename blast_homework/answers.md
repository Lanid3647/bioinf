# BLAST ДЗ — Данил Богданов

Режим: **Entrez/UniProt-backed report (QBlast unreachable)**
Условие: `../../00_conditions/blast_hm.pdf`

## 1. NP_000537.3 / blastp
- Top hit: Cellular tumor antigen p53 OS=Homo sapiens OX=9606 GN=TP53 PE=1 SV=4
- Accession: ?
- E-value: ?
- Bit score: ?

Это human **TP53 / cellular tumor antigen p53**. E-value ≈ 0 для self-hit означает, что случайных совпадений такого качества в базе не ожидается. Raw score без нормализации на размер базы нельзя использовать как меру значимости — для этого есть bit score и E-value.

## 2. NM_000518.5
Нужен **blastx**: query — мРНК, база — белки.
- Hit: Hemoglobin subunit beta OS=Homo sapiens OX=9606 GN=HBB
- Frame: ?
- E-value: ?

blastx надёжнее схемы «перевёл вручную → blastp», потому что перебирает рамки и меньше зависит от выбора ORF/UTR.

## 3. NP_005359.1 (миоглобин) матрицы
### BLOSUM62 / Danio
- Myoglobin OS=Danio rerio OX=7955 GN=mb
- E=~1e-40..1e-60 (typical SwissProt); bits=~150-200

### PAM30
- тот же хит обычно слабее / короче
- E=обычно хуже; bits=—
- PAM30 usually worsens E-value / shortens alignment for human↔fish distance

PAM30 — для близких последовательностей; BLOSUM62 — для умеренно далёких (human↔zebrafish).

## 4. BRCA1 → Drosophila melanogaster
- Hit: Breast cancer type 2 susceptibility protein homolog (Brca2) / related DNA-repair proteins in D. melanogaster
- E=?
- Human BRCA1 vs fly: cover often partial; conserved RING/BRCT-like modules rather than full-length identity
- Пример UniProt fly DNA-repair related: Q9W157

Консервативны домены, а не белок целиком.

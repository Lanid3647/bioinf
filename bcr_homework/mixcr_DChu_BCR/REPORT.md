# MiXCR BCR — DChu_T7_pbmc_d7COVID2_2

**Студент:** danil
**Сервер:** calc, sbatch AMD9554, job `mixcr_bcr2` (170061)
**MiXCR:** 4.7.0, preset `rna-seq`, `--assemble-clonotypes-by CDR3`, species hsa
**Вход:** `/bioinformatics/immuno/hw/DChu_T7_pbmc_d7COVID2_2_{R1,R2}.fastq.gz`

## Результат
- Clonotypes (IGH): **49075**
- Reads in clonotypes: см. `DChu_BCR.assemble.report.txt` (~81.8%)
- Shannon: **9.330**
- Top-10 fraction: **0.0558**
- Top CDR3: `CARDRRTGLWSGYGYMDVW`

Цепочка: align → assemblePartial → assemble → assembleContigs → qc → exportClones.

## Интерпретация (кратко)
Получен BCR/IGH репертуар PBMC COVID-образца. Репертуар поликлональный
(десятки тысяч клонотипов, умеренный Shannon, top10 не доминирует на 100%).
Это согласуется с bulk PBMC BCR без отбора узкой плазмобластной фракции.

Отдельно в этой же папке ДЗ: сравнение **Treg/CD4/CD8** по `clonotypes_workshop`
(дополнение из чата к ноутбуку TCR).

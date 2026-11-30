# Интерпретация Treg / CD4 / CD8

Данные: готовые MiXCR clonotype tables из `/bioinformatics/immuno/clonotypes_workshop`
(на login-ноде MiXCR не запускался — только чтение уже посчитанных таблиц).

По факту `clonotype_summary.csv`:
- Treg: ~7.7–8.7k клонотипов, Shannon ≈ 8.8, top10 ≈ 0.6–1.0%.
- CD4: 15k–49k клонотипов, Shannon ≈ 9.5–10.6 (глубже секвенирование).
- CD8: 38k–54k клонотипов, Shannon ≈ 10.4–10.7, top10 ≈ 0.2–0.5%.

Вывод: в этих workshop-выборках (часто naive/UCB) все три субпопуляции поликлональны
без доминирующих клонов. Различия richness/Shannon в первую очередь связаны с глубиной
библиотек (total_count), а не с острой клональной экспансией. Сравнивать diversity
корректно только после нормализации по глубине.

Ограничение: это TCR(TRB) clonotypes_workshop. Полный BCR FASTQ→MiXCR — только через sbatch.

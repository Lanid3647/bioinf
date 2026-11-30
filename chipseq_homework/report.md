# Foxd3 ChIP-seq: динамика связывания (Данил)

## 1. Цель
Проанализировать Foxd3 ChIP-seq на стадиях 75% epiboly, 1–2 ss, 5–6 ss и 14 ss и описать изменение binding landscape neural crest.

## 2. Данные и методы
- Nuclear BAM (ChIP/Input) из seminar/homework workspace на calc.
- Workflow (только через SLURM AMD9554, без тяжёлого compute на login):
  `samtools flagstat` → `bamCoverage` CPM → `bigwigCompare` log2 → `macs3 callpeak -f BAMPE -g 1.5e9 -q 0.01` → FRiP (bedtools) → deepTools heatmap/profile.
- 5–6 ss: teacher_example.

## 3. Сводная таблица
См. `summary_four_stages.csv`.

Больше всего peaks: **5-6ss** (839, teacher). Из самостоятельно вызванных — **14ss (177)**;
ранние 75ep/1–2ss — всего 36/40 peaks при FRiP ~1e-4. Это согласуется с усилением Foxd3
binding к mid-somitogenesis. Наиболее выраженный enrichment по FRiP: **5-6ss** (0.00236),
затем 14ss (0.00163).

Разницу числа peaks нельзя списывать только на биологию: влияют глубина библиотеки,
качество IP, fragment size, MT-фильтрация, порог q-value и effective genome size.

## 4. Pairwise overlaps
См. `pairwise_jaccard.csv` и `jaccard_heatmap.svg`.
Наиболее похожи: 75ep vs 1-2ss (J=0.186).
Наиболее различаются: 75ep vs 5-6ss (J=0.025).

Отсутствие peak на другой стадии ≠ отсутствие связывания: порог calling, мощность выборки
и локальный signal/noise могут скрывать слабый enrichment.

## 5. Форматы
| Формат | Что хранит | Text/Binary | Использование |
|---|---|---|---|
| FASTA | последовательность генома | text | reference GRCz11 |
| GTF | аннотация генов | text | IGV gene track |
| BAM | alignments reads | binary | вход peak calling / coverage |
| BAI | индекс BAM | binary | случайный доступ |
| BigWig | непрерывный сигнал coverage | binary | IGV tracks, deepTools |
| BED | интервалы | text | summits, genes |
| narrowPeak | enriched regions + stats | text | peaks Foxd3 |
| MACS3 peaks.xls | детальный вывод MACS | text | QC таблицы |
| TSV | табличные метрики (FRiP) | text | отчёт |
| deepTools matrix.gz | матрица сигнала вокруг точек | binary/gz | heatmap/profile |
| PDF | векторные фигуры | binary | heatmap/profile |

BAM → BigWig → narrowPeak = alignments → continuous signal → discrete enriched regions.


## 6. IGV

Три скриншота собраны из BigWig (ChIP CPM / Input CPM / log2) + peak highlight:

1. `igv_screenshots/shot1_5-6ss.png` — сильный peak 5–6 ss (`NC_007117.7:32203983-32209524`)
2. `igv_screenshots/shot2_multi.png` — multi-stage (`NC_007112.7:38221981-38227363`)
3. `igv_screenshots/shot3_75ep.png` — stage-biased 75ep (`NC_007113.7:33273514-33279051`)

Подписи треков — в соседних `.txt`. Окна извлечены на SLURM (`igv_win2`), без compute на login.

## 7. Биологическая интерпретация
1. Binding landscape Foxd3 **не полностью постоянен** — Jaccard между стадиями < 1, есть stage-specific peaks.
2. Наиболее выраженный ChIP enrichment по метрикам отчёта: 5-6ss.
3. Стабильные участки — пересечения peaks между соседними стадиями (см. pairwise).
4. Появляются/исчезают stage-specific peaks (a_specific / b_specific в таблице).
5. ChIP-seq не доказывает активацию/репрессию ближайшего гена: это только enrichment белка/эпитопа.
6. Нужны ATAC-seq, H3K27ac ChIP-seq и RNA-seq для связи binding → хроматин → экспрессия.

## 8. Top peaks
См. `top_peaks.md`.

## Приложение: команды
```bash
samtools flagstat chip.bam
bamCoverage -b chip.bam -o chip.CPM.bw --normalizeUsing CPM --binSize 50 -p 8
bigwigCompare -b1 chip.CPM.bw -b2 input.CPM.bw -o log2.bw --operation log2 --pseudocount 1
macs3 callpeak -t chip.bam -c input.bam -f BAMPE -g 1.5e9 -n foxd3_STAGE -q 0.01
# FRiP: bedtools bamtobed + intersect -u / total reads
computeMatrix reference-point -S chip.CPM.bw input.CPM.bw -R summits.bed -a 2000 -b 2000 -o matrix.gz
plotHeatmap -m matrix.gz -o heatmap.pdf
plotProfile -m matrix.gz -o profile.pdf
```
Jobs: 169924 (75ep), 169925 (1-2ss), 169926 (14ss) на partition AMD9554.

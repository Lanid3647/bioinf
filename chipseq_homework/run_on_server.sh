#!/bin/bash
# Chip-seq homework pipeline for course server (when SSH works)
# Stages for homework: 75ep and 1-2ss (+ compare to 5-6ss / 14ss already in reference)
set -euo pipefail
STAGE="${1:?usage: $0 <75ep|1-2ss|5-6ss|14ss>}"
BASE="$HOME/chipseq_seminar"
DATA="$BASE/data"
RES="$BASE/results/$STAGE"
mkdir -p "$RES/signal" "$RES/peaks" "$RES/plots"

CHIP="$DATA/foxd3_${STAGE}_chip.nuclear.bam"
INPUT="$DATA/foxd3_${STAGE}_input.nuclear.bam"

samtools flagstat "$CHIP" | tee "$RES/chip.flagstat.txt"
samtools flagstat "$INPUT" | tee "$RES/input.flagstat.txt"

bamCoverage -b "$CHIP" -o "$RES/signal/chip.CPM.bw" --normalizeUsing CPM --binSize 50
bamCoverage -b "$INPUT" -o "$RES/signal/input.CPM.bw" --normalizeUsing CPM --binSize 50
bigwigCompare -b1 "$RES/signal/chip.CPM.bw" -b2 "$RES/signal/input.CPM.bw" \
  -o "$RES/signal/log2_IP_Input.bw" --operation log2 --pseudocount 1

macs3 callpeak -t "$CHIP" -c "$INPUT" -f BAM -g 1.5e9 -n "foxd3_${STAGE}" \
  --outdir "$RES/peaks" -q 0.05

# FRiP
TOTAL=$(samtools view -c "$CHIP")
INPEAK=$(bedtools intersect -a <(samtools view -b "$CHIP" | bedtools bamtobed -i stdin) \
  -b "$RES/peaks/foxd3_${STAGE}_peaks.narrowPeak" -u | wc -l)
python - <<PY
total=int("$TOTAL"); inpeak=int("$INPEAK");
print(f"FRiP\t{inpeak/total if total else 0:.4f}")
open("$RES/frip.tsv","w").write(f"stage\tFRiP\n$STAGE\t{inpeak/total if total else 0:.4f}\n")
PY

# heatmap/profile need computeMatrix + plotHeatmap (deepTools)
computeMatrix reference-point -S "$RES/signal/chip.CPM.bw" "$RES/signal/input.CPM.bw" \
  -R "$RES/peaks/foxd3_${STAGE}_summits.bed" -a 2000 -b 2000 -o "$RES/plots/matrix.gz"
plotHeatmap -m "$RES/plots/matrix.gz" -o "$RES/plots/heatmap.pdf" --samplesLabel "Foxd3 ChIP" "Input"
plotProfile -m "$RES/plots/matrix.gz" -o "$RES/plots/profile.pdf" --samplesLabel "Foxd3 ChIP" "Input"

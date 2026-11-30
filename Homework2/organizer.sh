#!/bin/bash
# Homework2 task 4 — Danil
mkdir -p fastqs
for i in $(seq 1 10); do
  echo "This is sample number $i" > "fastqs/sample_${i}.fastq"
done

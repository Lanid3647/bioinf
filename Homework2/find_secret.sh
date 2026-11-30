#!/bin/bash
# Homework2 task 1 — Danil
if [ -f "./super_secret_key.txt" ]; then
  echo "Found it!" > found.log
else
  ls ./super_secret_key.txt 2>/dev/null
  echo "I did my best"
fi

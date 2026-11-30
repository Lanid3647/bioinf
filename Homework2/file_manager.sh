#!/bin/bash
if [ -f report.txt ]; then
  echo "File exists, removing..."
  rm -f report.txt
else
  echo "File not found, creating..."
  : > report.txt
fi

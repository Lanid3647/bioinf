#!/bin/bash
# Homework2 task 3 — Danil
set -euo pipefail
if [ $# -lt 1 ]; then
  echo "No project name provided" >&2
  exit 1
fi
NAME="$1"
mkdir -p "$NAME/data" "$NAME/scripts" "$NAME/results"
: > "$NAME/data/raw_data.txt"
chmod 600 "$NAME/data/raw_data.txt"
cat > "$NAME/scripts/run_analysis.sh" <<EOF
#!/bin/bash
echo "Hello from $NAME"
EOF
# keep literal shebang in file:
printf '%s\n' '#!/bin/bash' "echo \"Hello from $NAME\"" > "$NAME/scripts/run_analysis.sh"
chmod +x "$NAME/scripts/run_analysis.sh"

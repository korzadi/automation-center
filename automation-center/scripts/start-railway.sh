#!/bin/sh
set -eu

DATA_FOLDER="/home/node/.n8n"

if [ "$(id -u)" = "0" ]; then
  mkdir -p "$DATA_FOLDER"
  chown -R node:node "$DATA_FOLDER"
  exec su -s /bin/sh node "$0" "$@"
fi

MARKER="${DATA_FOLDER}/.automation-center-repo-workflows-imported"

if [ ! -f "$MARKER" ]; then
  IMPORT_DIR="/tmp/automation-center-workflows"
  mkdir -p "$IMPORT_DIR"
  index=0
  while IFS= read -r workflow_file; do
    cp "$workflow_file" "$IMPORT_DIR/$index.json"
    index=$((index + 1))
  done <<EOF
$(find /opt/workflows -type f -name '*.json' -print | sort)
EOF
  echo "Importing $index repository workflows (inactive by default)..."
  n8n import:workflow --separate --input="$IMPORT_DIR"
  touch "$MARKER"
  echo "Repository workflow import completed: $index workflows."
fi

exec n8n start

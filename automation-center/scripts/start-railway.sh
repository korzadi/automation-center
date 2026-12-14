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
  echo "Importing workflows from the Automation Center repository (inactive by default)..."
  find /opt/workflows -type f -name '*.json' -print | sort | while IFS= read -r workflow_file; do
    n8n import:workflow --input="$workflow_file"
  done
  touch "$MARKER"
  echo "Repository workflow import completed."
fi

exec n8n start

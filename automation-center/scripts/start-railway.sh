#!/bin/sh
set -eu

USER_FOLDER="${N8N_USER_FOLDER:-/home/node}"
N8N_DATA_FOLDER="${USER_FOLDER}/.n8n"
MARKER="${N8N_DATA_FOLDER}/.automation-center-repo-workflows-imported"

mkdir -p "$N8N_DATA_FOLDER"

if [ ! -f "$MARKER" ]; then
  echo "Importing workflows from the Automation Center repository (inactive by default)..."
  find /opt/workflows -type f -name '*.json' -print | sort | while IFS= read -r workflow_file; do
    n8n import:workflow --input="$workflow_file"
  done
  touch "$MARKER"
  echo "Repository workflow import completed."
fi

exec n8n start

#!/bin/sh
# Uso: DATABASE_URL=... scripts/backup.sh [carpeta]
set -eu
umask 077
dir=${1:-backups}; mkdir -p "$dir"
out="$dir/ac-$(date +%Y%m%d-%H%M%S).dump"
pg_dump -Fc -d "$DATABASE_URL" -f "$out"
pg_restore -l "$out" >/dev/null
echo "$out"

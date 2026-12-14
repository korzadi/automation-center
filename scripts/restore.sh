#!/bin/sh
# Uso: DATABASE_URL=<base VACIA> scripts/restore.sh archivo.dump
set -eu
pg_restore --exit-on-error --no-owner -d "$DATABASE_URL" "$1"

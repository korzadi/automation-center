#!/usr/bin/env bash
# Uso: scripts/preparar.sh            arranca Docker y crea base y tablas
#      scripts/preparar.sh importar   importa los workflows (sobrescribe los del mismo id)
set -euo pipefail
cd "$(dirname "$0")/.."
if [ "${1:-}" = importar ]; then
  for d in workflows/*/; do
    docker compose exec -T n8n n8n import:workflow --separate --input="/opt/$d"
  done
  exit 0
fi
if [ ! -f .env ]; then
  ( umask 077
    printf 'POSTGRES_PASSWORD=%s\nN8N_ENCRYPTION_KEY=%s\nTZ=Europe/Madrid\n' \
      "$(openssl rand -hex 16)" "$(openssl rand -hex 32)" > .env )
fi
docker compose up -d --wait postgres
sql() { docker compose exec -T postgres psql -U n8n -v ON_ERROR_STOP=1 "$@"; }
[ "$(sql -d n8n -tAc "SELECT 1 FROM pg_database WHERE datname='automation'")" = 1 ] ||
  sql -d n8n -c 'CREATE DATABASE automation'
for f in database/migrations/*.sql; do sql -q -d automation < "$f"; done
docker compose up -d
echo "Listo. Abre http://localhost:5678, crea tu cuenta y ejecuta: scripts/preparar.sh importar"

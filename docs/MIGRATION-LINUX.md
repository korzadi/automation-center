# Migración a Linux
1. Desactiva los flujos en Railway (evita publicar dos veces).
2. Copia la base de la app (`scripts/backup.sh`) y la base de n8n (pg_dump).
3. En Linux: `.env` con la MISMA N8N_ENCRYPTION_KEY, `docker compose up -d`, y restaura en bases vacías.
La app usa la base `automation` y n8n la base `n8n`; la crea `scripts/preparar.sh`.

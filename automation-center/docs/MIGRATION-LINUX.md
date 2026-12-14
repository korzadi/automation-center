# Migración a Linux
1. Desactiva los flujos en Railway (evita publicar dos veces).
2. Copia la base de la app (`scripts/backup.sh`) y la base de n8n (pg_dump).
3. En Linux: `.env` con la MISMA N8N_ENCRYPTION_KEY, `docker compose up -d`, y restaura en bases vacías.
El compose usa la base `n8n` para ambas cosas: si las separas, crea la segunda y ajusta las credenciales.

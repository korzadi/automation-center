# Automation Center - entrega 1 (núcleo VYTRON)

## Instalar en Railway
1. En el PostgreSQL ejecuta `database/migrations/001_init.sql` (mejor en una base aparte de la interna de n8n).
2. Importa los 3 JSON de `workflows/`.
3. Crea las credenciales Postgres y Telegram (token de @BotFather; el bot debe ser administrador del canal) y asígnalas a cada nodo.
4. En los ajustes de "Ingesta" y "Publicar", elige "AC - Registro de errores" como Error Workflow y revisa la zona horaria.
5. Desactiva el flujo VYTRON antiguo. Ejecuta Ingesta a mano, luego Publicar, y actívalos.

## Linux
`cp .env.example .env`, rellénalo y `docker compose up -d`. Para migrar datos: `pg_dump` en Railway, `pg_restore` en Linux y usa la MISMA N8N_ENCRYPTION_KEY.
El compose crea las tablas en la base `n8n` solo la primera vez.

## Estado y pendientes
Ver docs/INFORME.md.

# Ampliación
1. Ejecuta `002_platform.sql` e importa los workflows nuevos. Reimporta "Publicar en Telegram" sobre el anterior (no lo dupliques).
2. IA: `INSERT INTO ai_providers VALUES ('primary','https://api.openai.com/v1','TU_MODELO'),('fallback','http://TU_OLLAMA:11434/v1','TU_MODELO');`
   En cada nodo IA crea una credencial Header Auth: `Authorization` = `Bearer CLAVE`. El límite diario de tokens está en `budgets` (aproximado).
3. Discord: crea un webhook en el canal y ponlo como credencial en "Enviar".
4. MCP: `pip install -r mcp-server/requirements.txt`; configura en tu cliente `python mcp-server/server.py` con N8N_URL, N8N_API_KEY y MCP_ROLE.
   La API pública de n8n usada aquí no incluye una operación para ejecutar un workflow arbitrario; usa un webhook.

# Redes pendientes (requisitos sin verificar contra documentación actual)
Facebook/Instagram: app de Meta, cuenta de página/profesional y revisión de permisos. YouTube: OAuth y cuota. TikTok: auditoría de la app para publicar en público. X: API de pago según uso. LinkedIn: permisos según producto. Reddit: aprobación y reglas de cada subreddit.

# Entrega 3
- Ejecuta `003_leads.sql`.
- Facebook: pon el ID de tu página (token de página). X: credencial OAuth2. LinkedIn: ID de persona. Reddit: subreddit. Activa solo las redes que tengas aprobadas. Los fallos no se reintentan solos.
- Formulario: credencial Header Auth en el webhook. Llama desde TU servidor (no pongas la clave en el navegador): POST /webhook/ac-lead con `{"email","name","message","consent":true}`. No incluye rate limiting: ponlo en el proxy. Define cuánto tiempo conservas los contactos.
- Informe: cambia TU_CHAT_ID_PRIVADO.
- Copias: `scripts/backup.sh`; restaurar con `scripts/restore.sh` en una base vacía. Guarda aparte N8N_ENCRYPTION_KEY.

# Entrega 4
- Ejecuta `004_messages_moderation.sql` y reimporta Mantenimiento.
- Google: en Google Cloud activa las API de Gmail, Sheets, Calendar y Drive y crea credenciales OAuth2 en n8n. Sustituye los ID_... y crea la pestaña "Publicaciones" con columnas id,title,summary,url,source,sent_at.
- Gmail solo clasifica por asunto; no responde.
- Moderación: bot administrador con permiso de borrar y modo privacidad desactivado (@BotFather). Usa un bot distinto si ya tienes otro trigger de Telegram. Añade términos: `INSERT INTO blocked_terms VALUES ('texto');` Borra por coincidencia de texto, también a administradores.
- Contactos en Drive: son datos personales; usa una carpeta no compartida y define su borrado.

# Entrega 5
- Ejecuta `005_brands_ops.sql` y reimporta Ingesta, Telegram, las demás redes y Mantenimiento.
- Nueva marca: inserta en `projects` (con telegram_chat) y en `feeds`. Ingesta, resumen, Telegram y campañas son multi-marca; las demás redes solo publican VYTRON.
- Campañas, tareas y vídeos/imágenes se cargan insertando filas en `campaigns`, `tasks` y `media_queue`.
- HubSpot: token de app privada. Imagen: Header Auth de OpenAI y nombre del modelo. TikTok: credencial OAuth2 genérica.
- Los flujos multimedia no reintentan: revisa las filas `failed`.

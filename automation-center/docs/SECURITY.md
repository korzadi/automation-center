# Seguridad
- Secretos solo en credenciales de n8n o variables de entorno; nunca en JSON.
- Webhook con Header Auth; límite global básico de 20 contactos nuevos por minuto (no sustituye a un proxy con rate limiting por IP).
- MCP con roles reader/operator/admin, sin borrado. La API key de n8n sigue teniendo sus propios permisos: protégela.
- Retención: mensajes y moderación 90 días. Contactos: sin borrado automático.
- Pendiente: usuarios y permisos por cliente, separación estricta entre marcas, cifrado de copias.

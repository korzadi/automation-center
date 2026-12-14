# Arquitectura
n8n ejecuta flujos independientes que se comunican por tablas PostgreSQL, sin subworkflows.
RSS -> contents -> resumen IA -> publicadores (contents / publications).
Operaciones: leads, campaigns, tasks, media_queue, messages. Errores en errors, cambios en audit_log.
MCP: proceso local (stdio) que usa la API pública de n8n.
Compromiso: simple y fácil de depurar, a cambio de repetir lógica entre publicadores.

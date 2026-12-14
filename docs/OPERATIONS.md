# Operación
- Fallos: `SELECT * FROM errors ORDER BY id DESC LIMIT 20;` y filas `failed` en contents, publications, campaigns, media_queue.
- Reintentar: cambia status a pending (campaigns: scheduled; publications: borra la fila) tras comprobar que no se publicó.
- Copia semanal de la base con `scripts/backup.sh` y prueba de restauración mensual.

# Instalación (Railway)
1. Base PostgreSQL aparte para la app. 2. Ejecuta `database/migrations/*.sql` en orden.
3. Importa `workflows/`. 4. Asigna credenciales y sustituye TU_... e ID_....
5. Elige "AC - Registro de errores" como Error Workflow. 6. Prueba a mano y activa de uno en uno.
Importar de nuevo un flujo con el mismo id lo sobrescribe, incluidos tus ajustes: exporta antes.
Detalles de cada función en `GUIA.md`.

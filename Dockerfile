FROM n8nio/n8n:3.5.6
COPY --chown=node:node workflows /opt/workflows
# Importar: n8n import:workflow --separate --input=/opt/workflows/<carpeta>

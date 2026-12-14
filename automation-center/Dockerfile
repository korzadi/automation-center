FROM n8nio/n8n:3.5.6
COPY --chown=node:node workflows /opt/workflows
# Workflow imports are performed explicitly after deployment; do not import on every restart.

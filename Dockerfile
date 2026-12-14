FROM n8nio/n8n:3.5.6
COPY --chown=node:node workflows /opt/workflows
COPY --chown=node:node scripts/start-railway.sh /usr/local/bin/start-automation-center.sh
USER root

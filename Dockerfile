FROM n8nio/n8n:latest

USER root

# Render uses port 10000
ENV N8N_PORT=10000
EXPOSE 10000

# This ensures the command is run from the correct location
ENTRYPOINT ["n8n"]
CMD ["start"]
FROM n8nio/n8n:latest

# Set the port for Render
ENV N8N_PORT=10000
EXPOSE 10000

# Copy your workflow into the container
COPY workflow.json /etc/n8n/workflow.json

# Tell n8n to import the workflow on startup
ENV N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS=false
CMD ["n8n", "start"]
FROM ubuntu:22.04

# Install Dropbear SSH, Cron, and Logrotate
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y dropbear cron logrotate && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Note: Simulating Dropbear. Specific version v2022.83 requested, using repo version for simulation.

# Create log directory
RUN mkdir -p /var/log/edge-logs

# Copy scripts and configs
COPY generate_logs.sh /usr/local/bin/
COPY logrotate.conf /etc/logrotate.d/edge-app
COPY entrypoint.sh /entrypoint.sh

# Set permissions
RUN chmod +x /usr/local/bin/generate_logs.sh /entrypoint.sh
RUN chmod 644 /etc/logrotate.d/edge-app

# Entrypoint
ENTRYPOINT ["/entrypoint.sh"]

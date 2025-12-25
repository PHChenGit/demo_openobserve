#!/bin/bash

# Configure cron to run logrotate every minute for simulation purposes
# Normally logrotate runs daily, but we want to see immediate results
echo "*/1 * * * * root /usr/sbin/logrotate /etc/logrotate.d/edge-app" >> /etc/cron.d/force-rotate
chmod 0644 /etc/cron.d/force-rotate

# Start Cron
service cron start

# Start Dropbear SSH Server in background
# -R: Create hostkeys if missing
# -E: Log to stderr
# -p 22: Listen on port 22
/usr/sbin/dropbear -R -E -p 22

# Start Log Generator in background
/usr/local/bin/generate_logs.sh &

# Wait for the log file to appear
while [ ! -f /var/log/edge-logs/app.log ]; do
  sleep 0.5
done

# Keep container alive and show logs
tail -f /var/log/edge-logs/app.log

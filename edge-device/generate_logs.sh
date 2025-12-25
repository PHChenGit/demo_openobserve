#!/bin/bash
LOG_FILE="/var/log/edge-logs/app.log"
mkdir -p $(dirname $LOG_FILE)

echo "Starting Log Generation to $LOG_FILE..."

while true; do
  # Generate a simulated log line
  echo "$(date '+%Y-%m-%d %H:%M:%S') - [INFO] - Sample log message from Edge Device random_val=$RANDOM" >> $LOG_FILE
  sleep 1
done

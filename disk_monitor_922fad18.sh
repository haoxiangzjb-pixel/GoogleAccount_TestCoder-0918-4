#!/bin/bash

# Disk usage monitoring script
# Alerts if disk usage exceeds 80%

THRESHOLD=80

# Get disk usage percentage for root filesystem (remove % sign)
USAGE=$(df / | awk 'NR==2 {gsub(/%/,""); print $5}')

if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is at ${USAGE}%, which exceeds the ${THRESHOLD}% threshold!"
    exit 1
else
    echo "OK: Disk usage is at ${USAGE}%, within acceptable limits."
    exit 0
fi

#!/bin/bash

# Check disk usage and alert if over 80%
THRESHOLD=80

# Get the disk usage percentage (removing the % symbol)
USAGE=$(df / | grep -v Filesystem | awk '{print $5}' | sed 's/%//')

# Convert to integer (in case there are decimals)
USAGE_INT=${USAGE%.*}

if [ "$USAGE_INT" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is ${USAGE}% which is above the threshold of ${THRESHOLD}%!"
    exit 1
else
    echo "Disk usage is ${USAGE}%, which is within acceptable limits."
    exit 0
fi
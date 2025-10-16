#!/bin/bash

# Check disk usage and alert if over 80%
THRESHOLD=80

# Get the disk usage percentage for the root filesystem
usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than threshold
if [ "$usage" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is ${usage}% which is above the threshold of ${THRESHOLD}%"
    exit 1
else
    echo "Disk usage is ${usage}% - within acceptable limits"
    exit 0
fi
#!/bin/bash
# Script to get list of processes and save to a file with random name

# Get the process list using ps command
processes=$(ps aux)

# Generate a random filename
random_filename="processes_$(date +%s%N).csv"

# Save the process list to the file
echo "$processes" > "$random_filename"

echo "Process list saved to $random_filename"
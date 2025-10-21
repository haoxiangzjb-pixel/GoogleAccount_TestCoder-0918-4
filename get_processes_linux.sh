#!/bin/bash
# Bash script to get a list of processes and save to a file with a random name
# This serves as an equivalent to the PowerShell script in a Linux environment

# Generate a random filename
random_filename="processes_$(date +%s)_$(openssl rand -hex 4).txt"

# Get the list of processes and save to the randomly named file
ps aux > "$random_filename"

echo "Process list saved to $random_filename"
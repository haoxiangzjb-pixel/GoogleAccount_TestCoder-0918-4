#!/bin/bash
# Script to get list of processes and save to a file with random name

# Get the list of processes and save to a file with random name
randomFileName="processes_$(shuf -i 1-1000000 -n 1).csv"

# Using ps command to get process list in a format similar to PowerShell's Get-Process
echo "USER,PID,%CPU,%MEM,VSZ,RSS,TTY,STAT,START,TIME,CMD" > "$randomFileName"
ps aux | tail -n +2 | awk '{printf("%s,%s,%.2f,%.2f,%s,%s,%s,%s,%s,%s,\\\"%s\\\"\\n",$1,$2,$3,$4,$5,$6,$7,$8,$9,$10,substr($0, index($0,$11)))}' >> "$randomFileName"

echo "Process list saved to $randomFileName"
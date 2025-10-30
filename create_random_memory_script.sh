#!/bin/bash

# Create a random filename with .sh extension
random_filename="memory_check_$(date +%s)_$$.sh"

# Content for the memory checking script
memory_script_content='#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="

# Display memory usage in a human-readable format
free -h

echo ""
echo "Detailed Memory Information:"
echo "----------------------------"
# More detailed memory information
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo ""
echo "Memory Usage Percentage:"
# Calculate and display memory usage percentage
total_mem=$(free | awk '"'"'NR==2{print $2}'"'"')
used_mem=$(free | awk '"'"'NR==2{print $3}'"'"')
mem_percentage=$(awk "BEGIN {printf \"%0.2f\", ($used_mem/$total_mem) * 100}")
echo "Memory Usage: $mem_percentage%"

echo ""
echo "Top 5 processes using the most memory:"
# Show top 5 processes by memory usage
ps aux --sort=-%mem | head -6'

# Write the content to the randomly named file
echo "$memory_script_content" > "$random_filename"

# Make the script executable
chmod +x "$random_filename"

echo "Memory checking script created: $random_filename"
echo "You can run it with: ./$random_filename"
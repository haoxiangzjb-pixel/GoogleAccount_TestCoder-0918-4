#!/bin/bash

# Script to check system memory usage and save to a randomly named .sh file

# Function to generate a random filename
generate_random_filename() {
    local random_name="memory_check_$(date +%s%N | cut -c1-10).sh"
    echo "$random_name"
}

# Get memory usage information
get_memory_info() {
    echo "# Memory Usage Report - $(date)"
    echo "# Generated on $(hostname)"
    echo ""
    echo "# Memory information:"
    free -h
    echo ""
    echo "# Detailed memory information:"
    cat /proc/meminfo
}

# Generate random filename
random_file=$(generate_random_filename)

# Get memory information and save to the randomly named file
get_memory_info > "$random_file"

echo "Memory usage information saved to: $random_file"

# Display the content of the created file
echo ""
echo "Content of $random_file:"
echo "========================"
cat "$random_file"
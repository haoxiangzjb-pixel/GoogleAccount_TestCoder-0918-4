#!/bin/bash

# Script to check system memory usage and save to a randomly named .sh file

# Function to generate random filename
generate_random_filename() {
    local random_name="memory_check_$(date +%s)_$$.sh"
    echo "$random_name"
}

# Get memory usage information
get_memory_info() {
    echo "# Memory usage information generated on $(date)"
    echo "# System: $(uname -a)"
    echo ""
    echo "# Memory usage details:"
    free -h
    echo ""
    echo "# Detailed memory information:"
    cat /proc/meminfo
}

# Generate random filename
RANDOM_FILENAME=$(generate_random_filename)

# Get memory information and save to the randomly named file
get_memory_info > "$RANDOM_FILENAME"

echo "Memory usage information has been saved to $RANDOM_FILENAME"

# Display the content of the created file
echo ""
echo "Content of $RANDOM_FILENAME:"
echo "=============================="
cat "$RANDOM_FILENAME"
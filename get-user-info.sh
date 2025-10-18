#!/bin/bash

# Script to get current user information and save to a randomly named .ps1 file (for compatibility with the request)

# Get current user information
username=$(whoami)
userid=$(id -u)
groupid=$(id -g)
homedir=$(echo $HOME)
shell=$(echo $SHELL)
hostname=$(hostname)
current_time=$(date)

# Create content for the output file
content="# User Information
# Generated on: $current_time

\$UserInfo = @{
    UserName = '$username'
    UserID = '$userid'
    GroupID = '$groupid'
    HomeDirectory = '$homedir'
    Shell = '$shell'
    Hostname = '$hostname'
    Date = '$current_time'
}

# Display the information
\$UserInfo | Format-List
"

# Generate random filename
random_filename="UserInfo_$(shuf -i 10000-99999 -n 1).ps1"

# Save to the randomly named file
echo "$content" > "$random_filename"

echo "Current user information has been saved to: $random_filename"
echo "User Information:"
echo "Username: $username"
echo "UserID: $userid"
echo "GroupID: $groupid"
echo "Home Directory: $homedir"
echo "Shell: $shell"
echo "Hostname: $hostname"
echo "Date: $current_time"
# PowerShell script to get a list of processes and save to a file with a random name
# This script is designed to run on Windows systems with PowerShell installed

# Generate a more unique random filename using timestamp and random string
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$randomPart = -join ((65..90) + (97..122) | Get-Random -Count 8 | ForEach-Object {[char]$_})
$randomFileName = "processes_${timestamp}_${randomPart}.txt"

# Get the list of processes with selected properties and format as text
$processes = Get-Process | Select-Object Name, Id, CPU, WorkingSet, Path

# Write the formatted process list to the randomly named file
"Process List - Generated on $(Get-Date)" | Out-File -FilePath $randomFileName
"=" * 80 | Out-File -FilePath $randomFileName -Append
$processes | Format-Table -AutoSize | Out-File -FilePath $randomFileName -Append

Write-Host "Process list saved to $randomFileName"
# PowerShell script to get a list of processes and save to a file with a random name
# This script is designed to run on Windows systems with PowerShell installed

# Generate a random filename
$randomFileName = "processes_" + (Get-Random -Maximum 99999) + ".txt"

# Get the list of processes and export to the randomly named file
Get-Process | Out-File -FilePath $randomFileName

Write-Host "Process list saved to $randomFileName"
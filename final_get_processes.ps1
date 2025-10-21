# PowerShell script to get a list of processes and save to a file with a random name
# This script is designed to run on Windows systems with PowerShell installed

# Generate a random filename using a combination of timestamp and random string for uniqueness
$timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$randomString = -join ((65..90) + (97..122) | Get-Random -Count 6 | ForEach-Object {[char]$_})
$randomFileName = "ProcessList_${timestamp}_${randomString}.txt"

# Get the list of all processes with common properties and format as a table
$processList = Get-Process | Select-Object Name, Id, CPU, WorkingSet, StartTime, Path

# Write header information to the file
"Process List Report" | Out-File -FilePath $randomFileName
"Generated on: $(Get-Date)" | Out-File -FilePath $randomFileName -Append
"=" * 50 | Out-File -FilePath $randomFileName -Append

# Write the formatted process list to the file
$processList | Format-Table -AutoSize | Out-File -FilePath $randomFileName -Append

# Output confirmation message
Write-Host "Process list saved to $randomFileName"
Write-Host "File location: $(Resolve-Path $randomFileName)"
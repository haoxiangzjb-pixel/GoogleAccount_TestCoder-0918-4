# PowerShell script to get a list of processes and save to a file with a random name
# This script is designed to run on Windows systems with PowerShell installed

# Function to generate a random filename
function Get-RandomFileName {
    param(
        [string]$Prefix = "ProcessList",
        [string]$Extension = "txt"
    )
    
    $timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
    $randomString = -join ((65..90) + (97..122) | Get-Random -Count 8 | ForEach-Object {[char]$_})
    return "${Prefix}_${timestamp}_${randomString}.${Extension}"
}

# Generate a random filename
$randomFileName = Get-RandomFileName -Prefix "ProcessList" -Extension "txt"

try {
    # Get the list of all processes with useful properties
    $processList = Get-Process | Select-Object Name, Id, CPU, WorkingSet, StartTime, Path, Company
    
    # Write header information to the file
    "Process List Report" | Out-File -FilePath $randomFileName
    "Generated on: $(Get-Date)" | Out-File -FilePath $randomFileName -Append
    "Total Processes: $($processList.Count)" | Out-File -FilePath $randomFileName -Append
    "=".PadRight(80, "=") | Out-File -FilePath $randomFileName -Append

    # Write the formatted process list to the file
    $processList | Format-Table -AutoSize | Out-File -FilePath $randomFileName -Append
    
    # Output confirmation message
    Write-Host "Process list saved to $randomFileName" -ForegroundColor Green
    Write-Host "File location: $(Resolve-Path $randomFileName)" -ForegroundColor Cyan
    Write-Host "Total processes captured: $($processList.Count)" -ForegroundColor Yellow
}
catch {
    Write-Error "Failed to get process list or save to file: $_"
    exit 1
}
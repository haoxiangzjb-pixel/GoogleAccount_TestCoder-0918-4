# PowerShell script to get list of processes and save to a file with random name

try {
    # Get the list of processes
    $processes = Get-Process

    # Generate a random filename with timestamp for better uniqueness
    $timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
    $randomNumber = Get-Random -Maximum 10000
    $randomName = "processes_${timestamp}_${randomNumber}.txt"

    # Format the output to include process name, ID, and CPU time
    $formattedProcesses = $processes | Select-Object Name, Id, CPU, WorkingSet, Path | Sort-Object CPU -Descending

    # Save the processes to the file with UTF8 encoding
    $formattedProcesses | Out-File -FilePath $randomName -Encoding UTF8

    Write-Host "Process list saved to: $randomName"
    Write-Host "Total processes: $($processes.Count)"
} 
catch {
    Write-Error "An error occurred: $_"
}
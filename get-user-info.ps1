# PowerShell script to get current user information and save to a randomly named file

# Get current user information
$userInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CurrentTimeZone, BootUpTime
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
$userDetails = Get-WmiObject -Class Win32_UserAccount -Filter "Name='$($env:USERNAME)'"

# Create a hashtable with user information
$userData = @{
    "ComputerName" = $env:COMPUTERNAME
    "UserName" = $env:USERNAME
    "UserDomain" = $env:USERDOMAIN
    "UserSID" = $currentUser
    "FullName" = $userDetails.FullName
    "Description" = $userDetails.Description
    "Caption" = $userDetails.Caption
    "DateTime" = Get-Date
}

# Generate a random filename
$randomName = "UserInfo_" + (Get-Date -Format "yyyyMMdd_HHmmss") + "_" + (Get-Random -Maximum 10000) + ".ps1"
$outputPath = Join-Path $PSScriptRoot $randomName

# Save the user information to the randomly named file
$userData | Out-File -FilePath $outputPath -Encoding UTF8

Write-Host "User information saved to: $outputPath"
Write-Host "Current User: $($userData.UserName)"
Write-Host "Computer: $($userData.ComputerName)"
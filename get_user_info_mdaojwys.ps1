# Generated PowerShell script with user information
# Created on 2025-10-29 13:07:13

Write-Host "User Information Report" -ForegroundColor Green
Write-Host "=========================" -ForegroundColor Green

# User Information
$UserInfo = @{
    "username" = "root"
    "home_dir" = "/root"
    "current_dir" = "/workspace"
    "platform" = "Linux"
    "platform_release" = "4.19.91-c8dfc93.al7.x86_64"
    "platform_version" = "#1 SMP Tue Sep 26 10:25:51 UTC 2023"
    "hostname" = "c-69021140-0160e5df-d211f2855040"
    "processor" = ""
    "machine" = "x86_64"
    "uid" = 0
    "gid" = 0
    "distro" = "Debian GNU/Linux 12 (bookworm)"
}

Write-Host ""
Write-Host "Collected Information:" -ForegroundColor Yellow
foreach ($key in $UserInfo.Keys) {
    Write-Host "$key : $($UserInfo[$key])"
}

# Save to a randomly named file
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$randomNum = Get-Random -Maximum 10000
$randomFileName = "UserInfo_$timestamp`_$randomNum.txt"

# Create output content
$output = "User Information Report`n"
$output += "=========================`n`n"
foreach ($key in $UserInfo.Keys) {
    $output += "$key : $($UserInfo[$key])`n"
}

$output | Out-File -FilePath $randomFileName
Write-Host "User information saved to: $randomFileName" -ForegroundColor Cyan

# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, WindowsInstallationType, WindowsBuildLabEx
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userDetails = @{
    Name = $currentUser.Name
    UserPrincipalName = $currentUser.User.Value
    AuthenticationType = $currentUser.AuthenticationType
    IsAuthenticated = $currentUser.IsAuthenticated
    Groups = ($currentUser.Groups | ForEach-Object { try { $_.Value } catch { $_.Translate([System.Security.Principal.NTAccount]).Value } }) -join ", "
}

# Create a random filename
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"

# Prepare content to save
$content = @"
# User Information Generated on: $(Get-Date)
# User Name: $($userDetails.Name)
# User Principal Name: $($userDetails.UserPrincipalName)
# Authentication Type: $($userDetails.AuthenticationType)
# Is Authenticated: $($userDetails.IsAuthenticated)
# Groups: $($userDetails.Groups)

# System Information
# Windows Product Name: $($currentUserInfo.WindowsProductName)
# Windows Version: $($currentUserInfo.WindowsVersion)
# Windows Installation Type: $($currentUserInfo.WindowsInstallationType)
# Windows Build: $($currentUserInfo.WindowsBuildLabEx)
"@

# Save to the randomly named file
$content | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "User information saved to: $randomFileName"
Write-Host "User: $($userDetails.Name)"
Write-Host "System: $($currentUserInfo.WindowsProductName)"
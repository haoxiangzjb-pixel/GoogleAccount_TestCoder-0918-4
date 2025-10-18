# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserSID = (Get-WmiObject Win32_UserAccount | Where-Object {$_.Name -eq $env:USERNAME -and $_.Domain -eq $env:USERDOMAIN}).SID
    HomeDirectory = $env:HOMEDRIVE + $env:HOMEPATH
    UserProfile = $env:USERPROFILE
    LogonServer = $env:LOGONSERVER
    Date = Get-Date
}

# Convert to PowerShell hashtable string format
$userInfoString = "`$UserInfo = @{\n"
$userInfoString += "    UserName = '$($currentUserInfo.UserName)'\n"
$userInfoString += "    UserDomain = '$($currentUserInfo.UserDomain)'\n"
$userInfoString += "    ComputerName = '$($currentUserInfo.ComputerName)'\n"
$userInfoString += "    UserSID = '$($currentUserInfo.UserSID)'\n"
$userInfoString += "    HomeDirectory = '$($currentUserInfo.HomeDirectory)'\n"
$userInfoString += "    UserProfile = '$($currentUserInfo.UserProfile)'\n"
$userInfoString += "    LogonServer = '$($currentUserInfo.LogonServer)'\n"
$userInfoString += "    Date = '$($currentUserInfo.Date)'\n"
$userInfoString += "}\n\n"
$userInfoString += "# Display the information\n"
$userInfoString += "`$UserInfo | Format-List\n"

# Generate random filename
$randomFileName = "UserInfo_" + (Get-Random -Maximum 99999) + ".ps1"

# Save to the randomly named file
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Current user information has been saved to: $randomFileName"
Write-Host "User Information:"
$currentUserInfo | Format-List
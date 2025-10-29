# PowerShell script to get current user information
# Get current user details
$userInfo = Get-ComputerInfo
$currentUserName = $env:USERNAME
$currentUserDomain = $env:USERDOMAIN
$userSID = (Get-CimInstance -ClassName Win32_UserAccount -Filter "Name='$currentUserName'").SID

# Create output object
$userDetails = @{
    "Username" = $currentUserName
    "Domain" = $currentUserDomain
    "SID" = $userSID
    "ComputerName" = $userInfo.CsName
    "OSName" = $userInfo.OSName
    "TotalPhysicalMemory" = $userInfo.TotalPhysicalMemory
}

# Output the user information
$userDetails | Format-List

# Save to a randomly named file
$randomFileName = "UserInfo_" + (Get-Date -Format "yyyyMMdd_HHmmss") + "_" + (Get-Random -Maximum 10000) + ".txt"
$userDetails | Out-File -FilePath $randomFileName
Write-Host "User information saved to: $randomFileName"
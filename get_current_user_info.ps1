# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = @{
    "UserName" = $env:USERNAME
    "UserDomain" = $env:USERDOMAIN
    "ComputerName" = $env:COMPUTERNAME
    "HomeDirectory" = $env:HOMEPATH
    "UserProfile" = $env:USERPROFILE
    "DateCollected" = Get-Date
}

# Generate a random filename with .ps1 extension
$randomFileName = "UserInfo_" + (Get-Random -Maximum 1000000) + ".ps1"

# Convert the user info to a PowerShell hashtable string format
$infoString = "@{`n"
foreach ($key in $currentUserInfo.Keys) {
    $infoString += "    '$key' = '$($currentUserInfo[$key])'`n"
}
$infoString += "}"

# Write the user information to the randomly named file
$infoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Output "Current user information has been saved to: $randomFileName"
Write-Output "User: $($currentUserInfo['UserName'])"
Write-Output "Domain: $($currentUserInfo['UserDomain'])"
Write-Output "Computer: $($currentUserInfo['ComputerName'])"
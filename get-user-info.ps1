# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$currentUserInfo = @{
    "UserName" = $env:USERNAME
    "UserDomain" = $env:USERDOMAIN
    "ComputerName" = $env:COMPUTERNAME
    "UserProfile" = $env:USERPROFILE
    "HomeDirectory" = $env:HOMEDRIVE + $env:HOMEPATH
    "LogonServer" = $env:LOGONSERVER
}

# 显示当前用户信息
Write-Host "当前用户信息："
Write-Host "用户名: $($currentUserInfo.UserName)"
Write-Host "用户域: $($currentUserInfo.UserDomain)"
Write-Host "计算机名: $($currentUserInfo.ComputerName)"
Write-Host "用户配置文件: $($currentUserInfo.UserProfile)"
Write-Host "主目录: $($currentUserInfo.HomeDirectory)"
Write-Host "登录服务器: $($currentUserInfo.LogonServer)"

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 9999) + ".ps1"

# 创建包含用户信息的新脚本内容
$newScriptContent = @"
# 保存的用户信息 - 生成时间: $(Get-Date)
`$savedUserInfo = @{
    "UserName" = "$($currentUserInfo.UserName)"
    "UserDomain" = "$($currentUserInfo.UserDomain)"
    "ComputerName" = "$($currentUserInfo.ComputerName)"
    "UserProfile" = "$($currentUserInfo.UserProfile)"
    "HomeDirectory" = "$($currentUserInfo.HomeDirectory)"
    "LogonServer" = "$($currentUserInfo.LogonServer)"
}

Write-Host "恢复的用户信息："
Write-Host "用户名: `$savedUserInfo.UserName"
Write-Host "用户域: `$savedUserInfo.UserDomain"
Write-Host "计算机名: `$savedUserInfo.ComputerName"
Write-Host "用户配置文件: `$savedUserInfo.UserProfile"
Write-Host "主目录: `$savedUserInfo.HomeDirectory"
Write-Host "登录服务器: `$savedUserInfo.LogonServer"
"@

# 保存到随机命名的.ps1文件
$newScriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "用户信息已保存到文件: $randomFileName"
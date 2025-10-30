# 保存的用户信息 - 生成时间: $(Get-Date)
$savedUserInfo = @{
    "UserName" = "root"
    "UserDomain" = "c-6902f74c-0160e5df-2220707198c1"
    "ComputerName" = "c-6902f74c-0160e5df-2220707198c1"
    "UserProfile" = "REPLACE_USERPROFILE"
    "HomeDirectory" = "REPLACE_HOMEDIR"
    "LogonServer" = "c-6902f74c-0160e5df-2220707198c1"
}

Write-Host "恢复的用户信息："
Write-Host "用户名: $savedUserInfo.UserName"
Write-Host "用户域: $savedUserInfo.UserDomain"
Write-Host "计算机名: $savedUserInfo.ComputerName"
Write-Host "用户配置文件: $savedUserInfo.UserProfile"
Write-Host "主目录: $savedUserInfo.HomeDirectory"
Write-Host "登录服务器: $savedUserInfo.LogonServer"

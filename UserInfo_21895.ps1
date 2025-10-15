# 获取当前用户信息的PowerShell脚本

# 获取当前用户名
$username = $env:USERNAME
# 获取当前用户域（如果适用）
$domain = $env:USERDOMAIN
# 获取用户全名（如果可用）
$fullName = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$username'").FullName
# 获取用户SID
$userSID = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$username'").SID
# 获取用户主目录
$userProfile = $env:USERPROFILE
# 获取当前登录时间
$loginTime = (Get-WmiObject -Class Win32_LoggedOnUser | Where-Object {$_.Antecedent -like "*$username*"} | Select-Object -First 1).ConvertToDateTime((Get-WmiObject -Class Win32_OperatingSystem).LocalDateTime)

# 创建用户信息对象
$userInfo = [PSCustomObject]@{
    Username = $username
    Domain = $domain
    FullName = if ($fullName) { $fullName } else { "N/A" }
    SID = if ($userSID) { $userSID } else { "N/A" }
    UserProfile = $userProfile
    LoginTime = if ($loginTime) { $loginTime } else { "N/A" }
}

# 显示用户信息
Write-Host "当前用户信息:" -ForegroundColor Green
Write-Host "==============================="
Write-Host "用户名: $($userInfo.Username)"
Write-Host "域: $($userInfo.Domain)"
Write-Host "全名: $($userInfo.FullName)"
Write-Host "SID: $($userInfo.SID)"
Write-Host "用户配置文件路径: $($userInfo.UserProfile)"
Write-Host "登录时间: $($userInfo.LoginTime)"

# 保存信息到文件
$outputPath = "UserInfo_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
$userInfo | Out-File -FilePath $outputPath -Encoding UTF8
Write-Host "`n用户信息已保存到: $outputPath" -ForegroundColor Green

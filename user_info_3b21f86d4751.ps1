# PowerShell脚本：获取当前用户信息
# 获取当前用户名
$username = $env:USERNAME
if (-not $username) {
    $username = $env:USER
}

# 获取用户域（如果适用）
$userdomain = $env:USERDOMAIN

# 获取用户主目录
$userHome = $env:USERPROFILE
if (-not $userHome) {
    $userHome = $env:HOME
}

# 获取当前用户的所有信息
$userInfo = Get-LocalUser -Name $username -ErrorAction SilentlyContinue

# 创建用户信息对象
$userDetails = [PSCustomObject]@{
    Username = $username
    Domain = $userdomain
    HomeDirectory = $userHome
    FullName = $userInfo.FullName
    Description = $userInfo.Description
    Enabled = $userInfo.Enabled
    AccountExpires = $userInfo.AccountExpires
    PasswordLastSet = $userInfo.PasswordLastSet
    LastLogon = $userInfo.LastLogon
    SID = $userInfo.SID
}

# 输出用户信息
Write-Host "当前用户信息："
$userDetails | Format-List

# 也可以将信息导出到文件
$outputPath = "userinfo_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
$userDetails | Out-File -FilePath $outputPath
Write-Host "用户信息已保存到: $outputPath"
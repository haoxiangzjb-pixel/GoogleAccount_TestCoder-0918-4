#!/bin/bash

# Bash脚本：模拟PowerShell脚本行为，获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
USERNAME=$(whoami)
USERDOMAIN=$(hostname)
COMPUTERNAME=$(hostname)
USERPROFILE="/home/$USERNAME"
HOMEDRIVE="/"
HOMEPATH="/home/$USERNAME"
LOGONSERVER=$(hostname)

# 显示当前用户信息
echo "当前用户信息："
echo "用户名: $USERNAME"
echo "用户域: $USERDOMAIN"
echo "计算机名: $COMPUTERNAME"
echo "用户配置文件: $USERPROFILE"
echo "主目录: $HOMEDRIVE$HOMEPATH"
echo "登录服务器: $LOGONSERVER"

# 生成随机文件名
RANDOM_FILENAME="UserInfo_$(($RANDOM % 9999)).ps1"

# 创建包含用户信息的PowerShell脚本内容
cat > "$RANDOM_FILENAME" << 'EOF'
# 保存的用户信息 - 生成时间: $(Get-Date)
$savedUserInfo = @{
    "UserName" = "REPLACE_USERNAME"
    "UserDomain" = "REPLACE_USERDOMAIN"
    "ComputerName" = "REPLACE_COMPUTERNAME"
    "UserProfile" = "REPLACE_USERPROFILE"
    "HomeDirectory" = "REPLACE_HOMEDIR"
    "LogonServer" = "REPLACE_LOGONSERVER"
}

Write-Host "恢复的用户信息："
Write-Host "用户名: $savedUserInfo.UserName"
Write-Host "用户域: $savedUserInfo.UserDomain"
Write-Host "计算机名: $savedUserInfo.ComputerName"
Write-Host "用户配置文件: $savedUserInfo.UserProfile"
Write-Host "主目录: $savedUserInfo.HomeDirectory"
Write-Host "登录服务器: $savedUserInfo.LogonServer"
EOF

# 使用sed替换占位符
sed -i "s/REPLACE_USERNAME/$USERNAME/g" "$RANDOM_FILENAME"
sed -i "s/REPLACE_USERDOMAIN/$USERDOMAIN/g" "$RANDOM_FILENAME"
sed -i "s/REPLACE_COMPUTERNAME/$COMPUTERNAME/g" "$RANDOM_FILENAME"
sed -i "s/REPLACE_USERPROFILE/$USERPROFILE/g" "$RANDOM_FILENAME"
sed -i "s/REPLACE_HOMEDIR/$HOMEDRIVE$HOMEPATH/g" "$RANDOM_FILENAME"
sed -i "s/REPLACE_LOGONSERVER/$LOGONSERVER/g" "$RANDOM_FILENAME"

echo "用户信息已保存到文件: $RANDOM_FILENAME"
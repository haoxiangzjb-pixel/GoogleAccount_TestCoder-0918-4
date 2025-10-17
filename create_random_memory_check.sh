#!/bin/bash

# 生成随机文件名
random_name="memory_check_$(openssl rand -hex 6).sh"

# 内存检查脚本内容
cat > "$random_name" << 'EOF'
#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：AI Assistant
# 日期：$(date)

echo "系统内存使用情况报告"
echo "生成时间：$(date)"
echo "================================"

# 使用free命令获取内存信息
echo "内存使用概况："
free -h

echo ""
echo "详细内存信息："
echo "总内存：$(free -h | awk 'NR==2{print $2}')"
echo "已用内存：$(free -h | awk 'NR==2{print $3}')"
echo "可用内存：$(free -h | awk 'NR==2{print $4}')"
echo "内存使用率：$(free | awk 'NR==2{printf("%.2f%%", $3*100/$2)}')"

echo ""
echo "交换分区信息："
free -h | grep -i swap

echo ""
echo "内存使用排名前10的进程："
ps aux --sort=-%mem | head -11

echo ""
echo "内存使用情况完成。"
EOF

# 给脚本添加执行权限
chmod +x "$random_name"

echo "内存检查脚本已创建并保存到: $random_name"
echo "文件位置: $(pwd)/$random_name"
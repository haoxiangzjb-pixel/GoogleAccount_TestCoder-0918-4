#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 创建一个随机命名的.pl文件
my $random_name = "log_stats_" . int(rand(10000)) . ".pl";
print "生成随机文件名: $random_name\n";

# 打开输出文件
open(my $out_fh, '>', $random_name) or die "无法创建文件 $random_name: $!";

# 写入脚本内容
print $out_fh <<'EOF';
#!/usr/bin/perl
use strict;
use warnings;

# 日志文件路径参数
my $log_file = $ARGV[0] || die "请提供日志文件路径作为参数\n";

# 检查文件是否存在
die "日志文件 $log_file 不存在\n" unless -e $log_file;

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 $log_file: $!";

# 统计错误数量
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    
    # 检查错误
    if ($line =~ /(?i)(error|exception|failed)/) {
        $error_count++;
        push @error_lines, $line;
    }
    
    # 检查警告
    if ($line =~ /(?i)(warning|warn)/) {
        $warning_count++;
    }
    
    # 检查严重错误
    if ($line =~ /(?i)(critical|fatal|emergency)/) {
        $critical_count++;
    }
}

close($fh);

# 输出统计结果
print "日志文件: $log_file\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "严重错误数量: $critical_count\n";

if (@error_lines) {
    print "\n错误详情:\n";
    for my $error_line (@error_lines) {
        print "  $error_line\n";
    }
}

# 保存统计结果到文件
my $output_file = "error_stats_" . time() . ".txt";
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 $output_file: $!";
print $out_fh "日志文件: $log_file\n";
print $out_fh "错误数量: $error_count\n";
print $out_fh "警告数量: $warning_count\n";
print $out_fh "严重错误数量: $critical_count\n";
print $out_fh "\n错误详情:\n";
for my $error_line (@error_lines) {
    print $out_fh "  $error_line\n";
}
close($out_fh);

print "\n统计结果已保存到 $output_file\n";
EOF

close($out_fh);

print "Perl脚本已保存到 $random_name\n";

# 设置脚本执行权限
chmod 0755, $random_name;

print "脚本已创建完成！\n";
print "使用方法: perl $random_name [日志文件路径]\n";
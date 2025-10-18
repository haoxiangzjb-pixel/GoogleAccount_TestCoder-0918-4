#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误模式]\n";
    print "例如: $0 /var/log/app.log\n";
    print "      $0 /var/log/app.log \"ERROR|FATAL\"\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || "ERROR";  # 默认查找ERROR

# 检查日志文件是否存在
if (!-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

# 读取文件并统计错误
while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /$error_pattern/i) {  # 不区分大小写匹配
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# 输出结果
print "日志文件: $log_file\n";
print "错误模式: $error_pattern\n";
print "错误总数: $error_count\n";
print "\n错误详情:\n";
for my $error_line (@error_lines) {
    print "$error_line\n";
}

# 生成随机命名的.pl文件
my $random_name = "log_stats_" . int(rand(10000)) . ".pl";

# 写入统计结果到随机命名的.pl文件
open(my $out_fh, '>', $random_name) or die "无法创建文件 '$random_name': $!";
print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 日志分析统计结果\n";
print $out_fh "# 生成时间: " . localtime() . "\n\n";
print $out_fh "my \$log_file = '$log_file';\n";
print $out_fh "my \$error_pattern = '$error_pattern';\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "\n";
print $out_fh "print \"日志文件: \$log_file\\n\";\n";
print $out_fh "print \"错误模式: \$error_pattern\\n\";\n";
print $out_fh "print \"错误总数: \$error_count\\n\";\n";
print $out_fh "\n# 错误详情:\n";
foreach my $line (@error_lines) {
    # 转义特殊字符
    $line =~ s/\\/\\\\/g;
    $line =~ s/"/\\"/g;
    print $out_fh "print \"$line\\n\";\n";
}
close($out_fh);

print "\n统计结果已保存到: $random_name\n";
#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误模式]\n";
    print "例如: $0 /var/log/system.log\n";
    print "例如: $0 /var/log/system.log 'ERROR'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'error|Error|ERROR|failed|Failed|FAILED|exception|Exception|EXCEPTION|critical|Critical|CRITICAL';

# 检查日志文件是否存在
if (!-e $log_file) {
    die "错误: 日志文件 '$log_file' 不存在!\n";
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 统计错误计数
my %error_count;
my $total_errors = 0;
my $line_number = 0;

while (my $line = <$fh>) {
    $line_number++;
    chomp($line);
    
    # 查找匹配错误模式的行
    if ($line =~ /($error_pattern)/gi) {
        my $error_type = $1;
        $error_count{$error_type}++;
        $total_errors++;
    }
}

close($fh);

# 显示统计结果
print "日志文件: $log_file\n";
print "总错误数: $total_errors\n";
print "错误类型统计:\n";
print "-" x 40 . "\n";

foreach my $error_type (sort keys %error_count) {
    print sprintf("%-20s: %d\n", $error_type, $error_count{$error_type});
}

# 生成随机命名的.pl文件来保存结果
my $random_name = "log_analysis_" . int(rand(10000)) . "_" . time() . ".pl";
my $output_file = $random_name;

# 创建包含分析结果的Perl脚本
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 日志分析结果\n";
print $out_fh "# 生成时间: " . localtime() . "\n";
print $out_fh "# 源日志文件: $log_file\n\n";

print $out_fh "# 错误统计结果\n";
print $out_fh "my \%error_stats = (\n";
foreach my $error_type (sort keys %error_count) {
    print $out_fh "    '$error_type' => $error_count{$error_type},\n";
}
print $out_fh ");\n\n";

print $out_fh "my \$total_errors = $total_errors;\n\n";

print $out_fh "# 打印结果\n";
print $out_fh "print \"日志分析结果:\\n\";\n";
print $out_fh "print \"总错误数: \$total_errors\\n\";\n";
print $out_fh "print \"错误类型统计:\\n\";\n";
print $out_fh "foreach my \$type (sort keys \%error_stats) {\n";
print $out_fh "    print \"\$type: \$error_stats{\$type}\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "\n分析结果已保存到: $output_file\n";

# 如果需要，也可以创建一个简单的测试日志文件
if ($log_file eq 'sample.log' || !-e $log_file) {
    print "\n创建示例日志文件 'sample.log' 用于测试...\n";
    open(my $sample_fh, '>', 'sample.log') or die "无法创建示例日志文件: $!";
    print $sample_fh "2023-01-01 10:00:00 INFO Application started\n";
    print $sample_fh "2023-01-01 10:01:00 ERROR Database connection failed\n";
    print $sample_fh "2023-01-01 10:02:00 WARNING Low memory\n";
    print $sample_fh "2023-01-01 10:03:00 ERROR Failed to process request\n";
    print $sample_fh "2023-01-01 10:04:00 INFO User login successful\n";
    print $sample_fh "2023-01-01 10:05:00 CRITICAL System exception occurred\n";
    print $sample_fh "2023-01-01 10:06:00 ERROR Database connection failed\n";
    close($sample_fh);
    
    print "示例日志文件 'sample.log' 已创建\n";
    print "您可以使用以下命令运行脚本: perl $0 sample.log\n";
}
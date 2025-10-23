#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Perl脚本：解析日志文件并统计错误次数

sub parse_log_file {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在\n";
        return;
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    # 逐行读取日志文件
    while (my $line = <$fh>) {
        chomp $line;
        
        # 检查是否包含错误关键词（不区分大小写）
        if ($line =~ /error|exception|fatal|critical|warning/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    print "总共发现 $error_count 个错误/警告\n";
    
    # 显示找到的错误行（可选，可以注释掉以处理大文件）
    foreach my $error_line (@error_lines) {
        print "错误行: $error_line\n";
    }
    
    return $error_count;
}

# 生成随机文件名
sub generate_random_filename {
    my $random_string = "";
    my @chars = ("a".."z", "A".."Z", 0..9);
    
    for (1..10) {
        $random_string .= $chars[rand @chars];
    }
    
    return $random_string . ".pl";
}

# 主程序
print "Perl日志解析器\n";
print "==============\n";

# 检查是否提供了日志文件作为参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    print "示例: $0 /path/to/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_count = parse_log_file($log_file);

# 生成随机文件名并保存结果
my $random_filename = generate_random_filename();
my $output_path = "/workspace/$random_filename";

open(my $out_fh, '>', $output_path) or die "无法创建输出文件 '$output_path': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";
print $out_fh "# 由日志解析器生成的错误统计结果\n";
print $out_fh "# 原始日志文件: $log_file\n";
print $out_fh "# 错误总数: $error_count\n\n";
print $out_fh "sub get_error_count {\n";
print $out_fh "    return $error_count;\n";
print $out_fh "}\n\n";
print $out_fh "# 打印错误统计\n";
print $out_fh "print \"从日志文件 '$log_file' 中解析出 $error_count 个错误/警告\\n\";\n";
print $out_fh "\n1; # Perl模块返回值\n";

close($out_fh);

print "\n结果已保存到随机命名的文件: $output_path\n";
print "文件名: $random_filename\n";
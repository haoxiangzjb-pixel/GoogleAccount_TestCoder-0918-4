#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名的函数
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# 主函数
sub main {
    # 检查命令行参数
    if (@ARGV < 1) {
        print "用法: $0 <日志文件路径> [错误模式]\n";
        print "例如: $0 /var/log/app.log\n";
        print "如果未指定错误模式，默认查找包含 'ERROR', 'error', 'Error', 'FATAL', 'CRITICAL' 的行\n";
        exit 1;
    }

    my $log_file = $ARGV[0];
    my $error_pattern = $ARGV[1] || 'ERROR|error|Error|FATAL|CRITICAL';

    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在\n";
        exit 1;
    }

    # 打开并读取日志文件
    open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

    my $error_count = 0;
    my @error_lines = ();

    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /($error_pattern)/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }

    close($fh);

    # 输出统计结果
    print "日志文件: $log_file\n";
    print "错误模式: $error_pattern\n";
    print "错误总数: $error_count\n";
    print "\n错误详情:\n";
    for my $error_line (@error_lines) {
        print "$error_line\n";
    }

    # 生成随机文件名并保存结果
    my $random_filename = generate_random_filename();
    open(my $output_fh, '>', $random_filename) or die "无法创建输出文件 '$random_filename': $!";

    print $output_fh "#!/usr/bin/perl\n";
    print $output_fh "use strict;\n";
    print $output_fh "use warnings;\n\n";
    print $output_fh "# 日志错误统计结果\n";
    print $output_fh "# 源日志文件: $log_file\n";
    print $output_fh "# 错误模式: $error_pattern\n";
    print $output_fh "# 错误总数: $error_count\n\n";
    print $output_fh "my \$error_count = $error_count;\n";
    print $output_fh "my \@error_lines = (\n";
    
    for my $error_line (@error_lines) {
        # 转义引号和反斜杠
        $error_line =~ s/\\/\\\\/g;
        $error_line =~ s/"/\\"/g;
        print $output_fh "    \"$error_line\",\n";
    }
    
    print $output_fh ");\n\n";
    print $output_fh "print \"日志错误统计结果:\\n\";\n";
    print $output_fh "print \"源日志文件: $log_file\\n\";\n";
    print $output_fh "print \"错误总数: \$error_count\\n\";\n";
    print $output_fh "print \"\\n错误详情:\\n\";\n";
    print $output_fh 'for my $line (@error_lines) {' . "\n";
    print $output_fh "    print \"\$line\\n\";\n";
    print $output_fh "}\n";

    close($output_fh);

    print "\n结果已保存到: $random_filename\n";
}

# 运行主函数
main();
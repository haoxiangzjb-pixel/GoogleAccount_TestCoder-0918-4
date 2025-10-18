#!/usr/bin/perl
# 日志分析统计结果
# 生成时间: Sat Oct 18 04:57:27 2025

my $log_file = '/workspace/sample.log';
my $error_pattern = 'ERROR|FATAL';
my $error_count = 5;

print "日志文件: $log_file\n";
print "错误模式: $error_pattern\n";
print "错误总数: $error_count\n";

# 错误详情:
print "2023-10-01 10:05:23 ERROR Database connection failed\n";
print "2023-10-01 10:08:30 ERROR Failed to process request\n";
print "2023-10-01 10:10:22 ERROR Authentication error\n";
print "2023-10-01 10:11:33 FATAL System shutdown initiated\n";
print "2023-10-01 10:12:40 ERROR Unable to connect to external service\n";

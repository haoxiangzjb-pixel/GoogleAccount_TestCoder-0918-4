#!/usr/bin/perl
use strict;
use warnings;

# 日志错误统计结果
# 源日志文件: sample.log
# 错误模式: ERROR|error|Error|FATAL|CRITICAL
# 错误总数: 4

my $error_count = 4;
my @error_lines = (
    "2023-10-01 10:01:23 ERROR Database connection failed",
    "2023-10-01 10:04:30 ERROR Failed to process request",
    "2023-10-01 10:06:15 FATAL System shutdown required",
    "2023-10-01 10:07:22 ERROR Authentication failed",
);

print "日志错误统计结果:\n";
print "源日志文件: sample.log\n";
print "错误总数: $error_count\n";
print "\n错误详情:\n";
for my $line (\2023-10-01 10:01:23 ERROR Database connection failed 2023-10-01 10:04:30 ERROR Failed to process request 2023-10-01 10:06:15 FATAL System shutdown required 2023-10-01 10:07:22 ERROR Authentication failed) {
    print "$line\n";
}

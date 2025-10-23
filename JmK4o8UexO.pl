#!/usr/bin/perl
use strict;
use warnings;

# 由日志解析器生成的错误统计结果
# 原始日志文件: /workspace/sample.log
# 错误总数: 7

sub get_error_count {
    return 7;
}

# 打印错误统计
print "从日志文件 '/workspace/sample.log' 中解析出 7 个错误/警告\n";

1; # Perl模块返回值

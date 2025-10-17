# 日志错误统计脚本

这个Perl脚本用于解析日志文件并统计错误数量，然后将结果保存到一个随机命名的.pl文件中。

## 功能

- 解析日志文件中的错误条目
- 统计错误总数
- 支持多种错误模式（ERROR, error, Error, FATAL, CRITICAL）
- 将结果保存到随机命名的Perl脚本文件中
- 生成的脚本可以独立运行以显示错误统计结果

## 使用方法

```bash
perl log_parser.pl <日志文件路径> [错误模式]
```

例如：

```bash
# 使用默认错误模式
perl log_parser.pl /var/log/app.log

# 使用自定义错误模式
perl log_parser.pl /var/log/app.log "ERROR|CRITICAL|FATAL"
```

## 输出

脚本会：
1. 在控制台显示错误统计信息
2. 生成一个随机命名的.pl文件（如：aB3cD9eF.pl）
3. 该文件包含完整的错误统计结果，可以独立运行

## 示例

```bash
perl log_parser.pl sample.log
```

输出：
```
日志文件: sample.log
错误模式: ERROR|error|Error|FATAL|CRITICAL
错误总数: 4

错误详情:
2023-10-01 10:01:23 ERROR Database connection failed
2023-10-01 10:04:30 ERROR Failed to process request
2023-10-01 10:06:15 FATAL System shutdown required
2023-10-01 10:07:22 ERROR Authentication failed

结果已保存到: aB3cD9eF.pl
```

生成的文件可以运行：
```bash
perl aB3cD9eF.pl
```
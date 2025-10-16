# Elixir 编译时信息宏

这个项目包含一个Elixir宏，用于在编译时收集信息并将其保存到随机命名的.ex文件中。

## 功能说明

`CompileTimeMacro` 模块定义了两个宏：

1. `print_and_save_compile_info/0` - 收集编译时信息并保存到随机命名的.ex文件，同时在编译时打印信息
2. `save_compile_info_only/0` - 仅保存编译时信息到随机文件，不打印到控制台

## 收集的信息

宏收集以下编译时信息：
- 当前模块名称
- 源文件路径
- 当前行号
- 当前函数
- 别名列表
- 上下文信息
- 上下文模块
- 当前日期和时间
- Elixir和Erlang版本信息

## 文件命名

生成的文件使用以下格式命名：
`compile_info_[时间戳]_[随机数].ex`

这确保了文件名的唯一性，避免冲突。

## 使用方法

```elixir
defmodule YourModule do
  require CompileTimeMacro

  def your_function do
    CompileTimeMacro.print_and_save_compile_info()
    :ok
  end
end
```

## 重要说明

由于环境中可能没有安装Elixir，要运行此代码，请确保：

1. 已安装Elixir (>= 1.0)
2. 运行命令：`elixir compile_time_macro.ex`

编译时，宏将执行并生成包含编译时信息的随机命名文件。
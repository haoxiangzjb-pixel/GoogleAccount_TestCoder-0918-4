# Elixir 编译时信息宏

这个项目包含一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 宏定义

`CompilerInfoMacro` 模块定义了两个宏：

1. `print_compile_time_info()` - 基本版本，打印编译时信息
2. `print_compile_time_info(message)` - 带消息参数的版本

## 编译时信息内容

宏会收集以下编译时信息：
- `module`: 当前模块名称
- `file`: 当前文件路径
- `line`: 当前行号
- `function`: 当前函数信息
- `timestamp`: 时间戳
- `random_suffix`: 随机后缀以确保文件名唯一
- `message`: 可选的自定义消息

## 使用方法

```elixir
defmodule TestModule do
  require CompilerInfoMacro

  # 使用宏不带消息
  result1 = CompilerInfoMacro.print_compile_time_info()

  # 使用宏带消息
  result2 = CompilerInfoMacro.print_compile_time_info("测试消息")

  def test_function do
    # 在函数内部使用宏
    CompilerInfoMacro.print_compile_time_info("来自函数的消息")
  end
end
```

## 输出

每次宏被调用时，它会在编译时：
1. 打印编译信息到控制台
2. 将信息保存到随机命名的.ex文件中（格式为 `compile_info_{timestamp}_{random_suffix}.ex`）

## 示例输出

运行示例后，您会看到类似以下的输出：
```
编译时信息:
%{
  file: "/workspace/test_complete.exs",
  function: nil,
  line: 72,
  module: TestModule,
  random_suffix: 325942,
  timestamp: 1760764553
}
```

同时会生成类似 `compile_info_1760764553_325942.ex` 的文件，包含格式化的编译信息。
defmodule CompilerInfo do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_time_info do
    # 获取当前时间戳
    timestamp = DateTime.utc_now()
    # 生成随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
    filename = "compile_info_#{random_suffix}.ex"

    # 收集编译时信息
    compile_info = %{
      file: __CALLER__.file,
      module: __CALLER__.module,
      function: __CALLER__.function,
      timestamp: timestamp,
      node: Node.self()
    }

    # 打印编译时信息
    IO.puts("编译时信息:")
    IO.puts("文件: #{inspect(compile_info.file)}")
    IO.puts("模块: #{inspect(compile_info.module)}")
    IO.puts("函数: #{inspect(compile_info.function)}")
    IO.puts("时间戳: #{inspect(compile_info.timestamp)}")
    IO.puts("节点: #{inspect(compile_info.node)}")

    # 将信息写入随机命名的文件
    content = """
    # 编译时信息
    # 生成时间: #{inspect(compile_info.timestamp)}
    # 源文件: #{inspect(compile_info.file)}
    # 模块: #{inspect(compile_info.module)}
    # 函数: #{inspect(compile_info.function)}
    # 节点: #{inspect(compile_info.node)}

    defmodule CompileInfoStorage do
      def get_compile_info do
        unquote(Macro.escape(compile_info))
      end
    end
    """

    File.write!(filename, content)
    IO.puts("编译时信息已保存到文件: #{filename}")

    # 返回一个简单的值，因为宏必须返回有效的Elixir语法
    quote do
      {:ok, unquote(Macro.escape(compile_info))}
    end
  end
end

# 使用示例
defmodule ExampleUsage do
  require CompilerInfo

  def example_function do
    CompilerInfo.print_compile_time_info()
    :completed
  end
end

# 直接调用宏来演示
CompilerInfo.print_compile_time_info()
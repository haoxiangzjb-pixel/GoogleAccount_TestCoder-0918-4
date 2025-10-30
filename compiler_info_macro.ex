defmodule CompilerInfoMacro do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_time_info(module_name \\ nil) do
    # 获取当前时间信息
    compile_time = DateTime.utc_now()
    file_name = 
      case module_name do
        nil -> 
          # 生成随机文件名
          random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
          "compile_info_#{random_suffix}.ex"
        name when is_atom(name) -> 
          "#{name}_compile_info.ex"
        name when is_binary(name) -> 
          "#{name}_compile_info.ex"
      end

    # 获取当前模块信息
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line

    # 创建信息字符串
    info_string = """
    # 编译时信息
    # 编译时间: #{DateTime.to_string(compile_time)}
    # 调用模块: #{inspect(module)}
    # 文件路径: #{file}
    # 行号: #{line}
    # 宏调用时的模块参数: #{inspect(module_name)}
    
    # 这些信息是在编译时生成的
    defmodule CompileInfo do
      def compile_time, do: #{inspect(compile_time)}
      def caller_module, do: #{inspect(module)}
      def caller_file, do: #{inspect(file)}
      def caller_line, do: #{inspect(line)}
    end
    """

    # 将信息写入文件
    File.write!(file_name, info_string)
    
    # 在编译时打印信息
    IO.puts("编译时信息已保存到文件: #{file_name}")
    IO.puts("编译时间: #{DateTime.to_string(compile_time)}")
    IO.puts("模块: #{inspect(module)}")
    IO.puts("文件: #{file}")
    IO.puts("行: #{line}")

    # 返回一个简单的表达式，这样宏可以被正常使用
    quote do
      unquote("Compile info saved to #{file_name}")
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompilerInfoMacro
  
  # 调用宏来打印编译时信息并保存到随机命名的文件
  CompilerInfoMacro.print_compile_time_info()
  
  def test_function do
    "This is a test function"
  end
end

defmodule AnotherTestModule do
  require CompilerInfoMacro
  
  # 使用指定名称调用宏
  CompilerInfoMacro.print_compile_time_info(:MyModule)
  
  def another_function do
    "This is another test function"
  end
end
defmodule CompileTimeLogger do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro log_compile_info(message) do
    # 获取当前时间戳作为随机部分
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    # 编译时打印信息
    IO.puts("Compile-time info: #{message}")

    # 准备要保存的信息
    compile_info = %{
      message: message,
      file: __CALLER__.file,
      line: __CALLER__.line,
      timestamp: timestamp,
      random_suffix: random_suffix
    }

    # 将信息保存到随机命名的.ex文件中
    file_content = """
    # Compile-time log generated at #{DateTime.to_string(DateTime.from_unix!(timestamp))}
    # Message: #{message}
    # Source file: #{__CALLER__.file}
    # Source line: #{__CALLER__.line}

    defmodule CompileInfo do
      def get_info do
        unquote(Macro.escape(compile_info))
      end
    end
    """

    File.write(filename, file_content)
    IO.puts("Compile-time info saved to #{filename}")

    # 返回原始表达式，不影响代码执行
    quote do
      unquote(message)
    end
  end
end
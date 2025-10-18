defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(message) do
    timestamp = System.system_time(:second)
    random_part = :rand.uniform(1000000)
    filename = "compile_info_#{timestamp}_#{random_part}.ex"
    
    quote do
      # 编译时信息
      compile_info_data = %{
        msg: unquote(message),
        file: __CALLER__.file,
        line: __CALLER__.line,
        module: __CALLER__.module,
        function: __CALLER__.function,
        timestamp: unquote(timestamp)
      }
      
      # 构建文件内容字符串
      file_content = 
        "# 编译时信息\n" <>
        "# 文件: " <> inspect(compile_info_data.file) <> "\n" <>
        "# 行号: " <> Integer.to_string(compile_info_data.line) <> "\n" <>
        "# 模块: " <> inspect(compile_info_data.module) <> "\n" <>
        "# 函数: " <> inspect(compile_info_data.function) <> "\n" <>
        "# 时间戳: " <> Integer.to_string(compile_info_data.timestamp) <> "\n" <>
        "\n" <>
        "# 消息: " <> inspect(compile_info_data.msg) <> "\n" <>
        "\n" <>
        "compile_info = " <> inspect(compile_info_data) <> "\n"
      
      # 将信息写入随机命名的文件
      File.write(unquote(filename), file_content)
      IO.puts("编译时信息已保存到: " <> unquote(filename))
      IO.inspect(compile_info_data, label: "编译时信息")
      
      # 返回编译信息
      unquote(Macro.escape(inspect(compile_info_data)))
    end
  end
  
  defmacro print_compile_info do
    print_compile_info("默认编译信息")
  end
end
defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(message) do
    timestamp = System.system_time(:second)
    random_part = :rand.uniform(1000000)
    filename = "compile_info_#{timestamp}_#{random_part}.ex"
    
    quote bind_quoted: [message: message, timestamp: timestamp, filename: filename] do
      # 编译时信息
      info_map = %{
        msg: message,
        file: __CALLER__.file,
        line: __CALLER__.line,
        module: __CALLER__.module,
        function: __CALLER__.function,
        timestamp: timestamp
      }
      
      # 构建文件内容字符串
      content = 
        "# 编译时信息\n" <>
        "# 文件: " <> inspect(info_map.file) <> "\n" <>
        "# 行号: " <> Integer.to_string(info_map.line) <> "\n" <>
        "# 模块: " <> inspect(info_map.module) <> "\n" <>
        "# 函数: " <> inspect(info_map.function) <> "\n" <>
        "# 时间戳: " <> Integer.to_string(info_map.timestamp) <> "\n" <>
        "\n" <>
        "# 消息: " <> inspect(info_map.msg) <> "\n" <>
        "\n" <>
        "compile_info = " <> inspect(info_map) <> "\n"
      
      # 将信息写入随机命名的文件
      File.write(filename, content)
      IO.puts("编译时信息已保存到: " <> filename)
      IO.inspect(info_map, label: "编译时信息")
      
      # 返回编译信息
      inspect(info_map)
    end
  end
  
  defmacro print_compile_info do
    print_compile_info("默认编译信息")
  end
end
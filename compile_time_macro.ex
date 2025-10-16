defmodule CompileTimeMacro do
  @moduledoc """
  定义一个Elixir宏用于在编译时收集信息并保存到随机命名的.ex文件中
  """

  @doc """
  宏：收集编译时信息并将其保存到随机命名的.ex文件中，同时在编译时打印信息
  """
  defmacro print_and_save_compile_info do
    # 获取当前时间戳和随机数用于生成唯一的文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(1000000)  # 使用更大的随机数范围以减少冲突
    filename = "/workspace/compile_info_#{timestamp}_#{random_suffix}.ex"

    # 收集编译时信息
    compile_info = %{
      module: __MODULE__,
      file: __CALLER__.file,
      line: __CALLER__.line,
      function: __ENV__.function,
      aliases: __ENV__.aliases,
      context: __ENV__.context,
      context_modules: __ENV__.context_modules,
      day: Date.utc_today(),
      time: Time.utc_now(),
      version: System.version(),
      elixir_version: System.build_info()[:elixir],
      otp_release: System.otp_release()
    }

    # 将信息保存到随机命名的文件中
    File.write!(filename, "# Compile-time information\n" <> inspect(compile_info, pretty: true))

    # 返回要在编译时执行的代码
    quote do
      IO.puts("Compile-time information saved to: #{unquote(filename)}")
      IO.inspect(unquote(Macro.escape(compile_info)), label: "Compile-time info")
    end
  end

  @doc """
  宏：只保存编译时信息到随机文件，不打印到控制台
  """
  defmacro save_compile_info_only do
    # 获取当前时间戳和随机数用于生成唯一的文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(1000000)
    filename = "/workspace/compile_info_#{timestamp}_#{random_suffix}.ex"

    # 收集编译时信息
    compile_info = %{
      module: __MODULE__,
      file: __CALLER__.file,
      line: __CALLER__.line,
      function: __ENV__.function,
      aliases: __ENV__.aliases,
      context: __ENV__.context,
      context_modules: __ENV__.context_modules,
      day: Date.utc_today(),
      time: Time.utc_now(),
      version: System.version(),
      elixir_version: System.build_info()[:elixir],
      otp_release: System.otp_release()
    }

    # 将信息保存到随机命名的文件中
    File.write!(filename, "# Compile-time information\n" <> inspect(compile_info, pretty: true))

    # 返回要在编译时执行的代码（只输出文件名）
    quote do
      IO.puts("Compile-time information saved to: #{unquote(filename)}")
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompileTimeMacro

  def test_function do
    IO.puts("Testing the compile-time macro:")
    CompileTimeMacro.print_and_save_compile_info()
    :ok
  end

  def test_save_only do
    IO.puts("Testing the save-only compile-time macro:")
    CompileTimeMacro.save_compile_info_only()
    :ok
  end
end

# 独立使用示例
defmodule AnotherTest do
  require CompileTimeMacro
  
  # 直接在模块定义中使用宏
  CompileTimeMacro.save_compile_info_only()
  
  def hello do
    :world
  end
end
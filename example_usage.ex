defmodule Example do
  require CompileTimeLogger

  def test_function do
    CompileTimeLogger.log_compile_info("This is a test message during compilation")
    IO.puts("Runtime: Function executed")
  end

  def another_function do
    CompileTimeLogger.log_compile_info("Another compile-time message")
    IO.puts("Runtime: Another function executed")
  end
end

# 使用宏
CompileTimeLogger.log_compile_info("Global compile-time message")
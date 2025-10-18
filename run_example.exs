# 编译宏模块
Code.compile_file("compile_info_macro.ex")

# 现在可以使用宏了
defmodule ExampleModule do
  require CompileInfoMacro

  # 使用宏打印自定义信息
  CompileInfoMacro.print_compile_info("这是示例模块的编译信息")

  def example_function do
    # 在函数内部使用宏
    CompileInfoMacro.print_compile_info("这是在函数内部的编译信息")
    :ok
  end

  def another_function do
    # 使用无参数版本的宏
    CompileInfoMacro.print_compile_info()
    :ok
  end
end

# 在模块外部使用宏
CompileInfoMacro.print_compile_info("这是在模块外部的编译信息")

# 调用函数以触发函数内部的宏
ExampleModule.example_function()
ExampleModule.another_function()
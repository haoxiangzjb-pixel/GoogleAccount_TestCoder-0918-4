import macros, random, times, strutils, os

# 定义一个宏来生成重复代码
macro generateRepeatedCode(count: static[int], code: untyped): untyped =
  result = newNimNode(nnkStmtList)
  for i in 0..<count:
    let newCode = code.copyNimTree()
    result.add(newCode)

# 另一个宏示例：生成重复的函数
macro generateRepeatedFunctions(funcNamePrefix: static[string], count: static[int]): untyped =
  result = newNimNode(nnkStmtList)
  for i in 0..<count:
    let funcName = ident(funcNamePrefix & $i)
    let funcNode = newProc(
      name = funcName,
      params = @[
        newIdentDefs(ident("x"), getType(int))
      ],
      body = newAssignment(
        newIdentNode("result"),
        newCall("x +", newIdentNode("x"), newLit(i))
      )
    )
    result.add(funcNode)

# 生成重复的变量声明
macro generateRepeatedVars(varPrefix: static[string], count: static[int], initialValue: static[int]): untyped =
  result = newNimNode(nnkStmtList)
  for i in 0..<count:
    let varName = ident(varPrefix & $i)
    let varNode = newVarStmt(varName, newLit(initialValue + i))
    result.add(varNode)

# 生成随机文件名的函数
proc generateRandomNimFilename(): string =
  let chars = "abcdefghijklmnopqrstuvwxyz0123456789"
  var filename = "generated_"
  
  randomize()
  for i in 0..10:  # 生成10个随机字符
    filename.add(chars[rand(chars.high)])
  
  filename.add(".nim")
  return filename

# 将宏代码写入随机命名的文件
proc saveMacroToFile() =
  let filename = generateRandomNimFilename()
  let macroCode = """import macros, random, times, strutils, os

# 定义一个宏来生成重复代码
macro generateRepeatedCode(count: static[int], code: untyped): untyped =
  result = newNimNode(nnkStmtList)
  for i in 0..<count:
    let newCode = code.copyNimTree()
    result.add(newCode)

# 另一个宏示例：生成重复的函数
macro generateRepeatedFunctions(funcNamePrefix: static[string], count: static[int]): untyped =
  result = newNimNode(nnkStmtList)
  for i in 0..<count:
    let funcName = ident(funcNamePrefix & $i)
    let funcNode = newProc(
      name = funcName,
      params = @[
        newIdentDefs(ident("x"), getType(int))
      ],
      body = newAssignment(
        newIdentNode("result"),
        newCall("x +", newIdentNode("x"), newLit(i))
      )
    )
    result.add(funcNode)

# 生成重复的变量声明
macro generateRepeatedVars(varPrefix: static[string], count: static[int], initialValue: static[int]): untyped =
  result = newNimNode(nnkStmtList)
  for i in 0..<count:
    let varName = ident(varPrefix & $i)
    let varNode = newVarStmt(varName, newLit(initialValue + i))
    result.add(varNode)

# 使用示例
proc main() =
  # 使用generateRepeatedCode宏生成重复代码
  generateRepeatedCode(3):
    echo "This is repeated code"
  
  # 使用generateRepeatedVars宏生成重复变量
  generateRepeatedVars("myVar", 5, 10)
  echo myVar0, " ", myVar1, " ", myVar2, " ", myVar3, " ", myVar4

when isMainModule:
  main()"""

  writeFile(filename, macroCode)
  echo "Macro code saved to: ", filename

when isMainModule:
  saveMacroToFile()
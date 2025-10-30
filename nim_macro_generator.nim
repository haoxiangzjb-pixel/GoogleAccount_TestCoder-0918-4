import macros, random, times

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
      parameters = @[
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
  
  # 使用generateRepeatedFunctions宏生成重复函数
  # 这将生成func0, func1, func2等函数
  # 为了演示，我们只调用其中一个
  # 注意：由于这些函数是宏生成的，实际调用需要在宏展开后
  
  # 使用generateRepeatedVars宏生成重复变量
  generateRepeatedVars("myVar", 5, 10)
  echo myVar0, " ", myVar1, " ", myVar2, " ", myVar3, " ", myVar4

when isMainModule:
  main()
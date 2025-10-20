; x86汇编程序 - 使用寄存器计算和并保存结果
section .data
    ; 数据段 - 定义变量
    num1 dd 100          ; 第一个数字
    num2 dd 200          ; 第二个数字
    num3 dd 300          ; 第三个数字
    sum_result dd 0      ; 存储计算结果

section .text
    global _start

_start:
    ; 从内存加载数值到寄存器
    mov eax, [num1]      ; 将num1的值加载到EAX寄存器
    mov ebx, [num2]      ; 将num2的值加载到EBX寄存器
    mov ecx, [num3]      ; 将num3的值加载到ECX寄存器
    
    ; 使用寄存器进行加法运算
    add eax, ebx         ; EAX = EAX + EBX
    add eax, ecx         ; EAX = EAX + ECX，此时EAX包含总和
    
    ; 将计算结果保存回内存
    mov [sum_result], eax ; 将EAX寄存器中的结果保存到sum_result变量
    
    ; 程序退出
    mov eax, 1           ; 系统调用号 (sys_exit)
    mov ebx, 0           ; 退出状态码
    int 0x80             ; 调用内核
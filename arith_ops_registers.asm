; x86汇编程序：使用寄存器执行算术运算
section .data
    val1 dd 100     ; 第一个值
    val2 dd 50      ; 第二个值
    sum_result dd 0 ; 存储加法结果
    diff_result dd 0; 存储减法结果

section .text
    global _start

_start:
    ; 加载值到寄存器
    mov eax, [val1]     ; 将val1加载到EAX
    mov ebx, [val2]     ; 将val2加载到EBX
    
    ; 计算和
    mov ecx, eax        ; 保存val1到ECX
    add ecx, ebx        ; ECX = val1 + val2
    mov [sum_result], ecx ; 保存加法结果
    
    ; 计算差
    mov edx, eax        ; 保存val1到EDX
    sub edx, ebx        ; EDX = val1 - val2
    mov [diff_result], edx ; 保存减法结果
    
    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    xor ebx, ebx        ; 清零EBX（相当于mov ebx, 0）
    int 0x80            ; 调用内核
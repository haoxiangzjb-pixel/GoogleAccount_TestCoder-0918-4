; x86汇编程序 - 使用寄存器进行加法计算
section .data
    result db 0          ; 存储结果的变量

section .text
    global _start

_start:
    ; 将值加载到寄存器中
    mov eax, 10          ; 将10加载到EAX寄存器
    mov ebx, 20          ; 将20加载到EBX寄存器
    
    ; 执行加法运算
    add eax, ebx         ; EAX = EAX + EBX (结果为30)
    
    ; 将结果保存到内存中
    mov [result], eax    ; 将EAX的值存储到result变量中
    
    ; 程序退出
    mov eax, 1           ; 系统调用号 (sys_exit)
    mov ebx, 0           ; 退出状态
    int 0x80             ; 调用内核
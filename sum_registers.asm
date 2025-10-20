section .text
    global _start

_start:
    ; 使用寄存器进行求和计算
    mov eax, 10      ; 将10放入EAX寄存器
    mov ebx, 20      ; 将20放入EBX寄存器
    add eax, ebx     ; EAX = EAX + EBX (10 + 20 = 30)
    
    ; 将结果保存到内存位置（可选）
    mov [result], eax ; 将结果保存到result变量
    
    ; 程序退出
    mov eax, 1       ; sys_exit系统调用号
    int 0x80         ; 调用内核

section .data
    result dd 0      ; 定义一个双字（32位）变量用于存储结果
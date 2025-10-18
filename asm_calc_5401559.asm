; x86汇编程序 - 使用寄存器计算和
section .data
    result_msg db 'The sum is: ', 0
    newline db 10, 0

section .bss
    result resb 4

section .text
    global _start

_start:
    ; 初始化寄存器，将一些值加载到寄存器中进行计算
    mov eax, 10      ; 将10放入EAX
    mov ebx, 20      ; 将20放入EBX
    mov ecx, 30      ; 将30放入ECX
    mov edx, 40      ; 将40放入EDX

    ; 计算和 (EAX + EBX + ECX + EDX)
    add eax, ebx     ; EAX = EAX + EBX = 10 + 20 = 30
    add eax, ecx     ; EAX = EAX + ECX = 30 + 30 = 60
    add eax, edx     ; EAX = EAX + EDX = 60 + 40 = 100

    ; 将结果保存到内存
    mov [result], eax

    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    xor ebx, ebx     ; 退出状态码
    int 0x80         ; 调用内核
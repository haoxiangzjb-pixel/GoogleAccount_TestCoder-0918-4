; x86汇编程序 - 使用寄存器计算和
; 计算多个数的和并保存到内存中

section .data
    numbers dd 5, 15, 25, 35      ; 四个要相加的数
    result  dd 0                  ; 存储结果

section .text
    global _start

_start:
    ; 将第一个数加载到EAX寄存器
    mov eax, [numbers]           ; EAX = 5
    mov ebx, [numbers+4]         ; EBX = 15 (第二个数)
    add eax, ebx                 ; EAX = EAX + EBX = 5 + 15 = 20
    
    mov ebx, [numbers+8]         ; EBX = 25 (第三个数)
    add eax, ebx                 ; EAX = EAX + EBX = 20 + 25 = 45
    
    mov ebx, [numbers+12]        ; EBX = 35 (第四个数)
    add eax, ebx                 ; EAX = EAX + EBX = 45 + 35 = 80
    
    ; 将最终结果保存到内存
    mov [result], eax            ; 将结果80保存到result变量中
    
    ; 程序退出
    mov eax, 1                   ; 系统调用号 (sys_exit)
    xor ebx, ebx                 ; 退出状态
    int 0x80                     ; 调用内核
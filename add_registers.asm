; x86汇编程序 - 使用多个寄存器计算和
section .data
    msg db 'Sum calculation complete', 0

section .text
    global _start

_start:
    ; 初始化寄存器
    mov eax, 5       ; 第一个数
    mov ebx, 15      ; 第二个数
    mov ecx, 25      ; 第三个数
    mov edx, 35      ; 第四个数
    
    ; 将寄存器值相加
    add eax, ebx     ; eax = eax + ebx (5 + 15 = 20)
    add eax, ecx     ; eax = eax + ecx (20 + 25 = 45)
    add eax, edx     ; eax = eax + edx (45 + 35 = 80)
    
    ; 结果现在在eax中 (80)
    
    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核
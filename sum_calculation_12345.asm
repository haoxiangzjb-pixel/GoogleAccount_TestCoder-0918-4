; x86汇编程序 - 使用寄存器计算和
section .data
    ; 数据段

section .text
    global _start

_start:
    ; 使用寄存器进行加法运算
    mov eax, 100     ; 将100放入eax寄存器
    mov ebx, 200     ; 将200放入ebx寄存器
    mov ecx, 300     ; 将300放入ecx寄存器
    
    ; 计算和
    add eax, ebx     ; eax = eax + ebx (100 + 200 = 300)
    add eax, ecx     ; eax = eax + ecx (300 + 300 = 600)
    
    ; 结果600现在存储在eax寄存器中
    ; 将结果存储到内存位置
    mov [sum_result], eax
    
    ; 程序正常退出
    mov eax, 1       ; sys_exit系统调用号
    xor ebx, ebx     ; ebx = 0 (退出状态)
    int 0x80         ; 调用内核

section .bss
    sum_result resd 1    ; 为结果预留空间
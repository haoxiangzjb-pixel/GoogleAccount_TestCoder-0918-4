; x86汇编程序 - 使用寄存器计算和
section .data
    msg db 'Sum result: ', 0      ; 输出消息
    result dd 0                   ; 存储结果的变量

section .text
    global _start

_start:
    ; 使用寄存器进行加法运算
    mov eax, 15          ; 将第一个数(15)加载到EAX寄存器
    mov ebx, 25          ; 将第二个数(25)加载到EBX寄存器
    mov ecx, 30          ; 将第三个数(30)加载到ECX寄存器
    
    ; 计算总和
    add eax, ebx         ; EAX = EAX + EBX (15 + 25 = 40)
    add eax, ecx         ; EAX = EAX + ECX (40 + 30 = 70)
    
    ; 将最终结果保存到内存
    mov [result], eax    ; 将EAX寄存器的值(70)存储到result变量
    
    ; 程序正常退出
    mov eax, 1           ; sys_exit系统调用号
    mov ebx, 0           ; 退出状态码
    int 0x80             ; 调用内核
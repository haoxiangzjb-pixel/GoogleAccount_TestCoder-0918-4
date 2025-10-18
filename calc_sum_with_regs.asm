; x86汇编程序：使用寄存器计算多个数的和
section .data
    numbers dd 5, 15, 25, 35    ; 四个数字
    count   dd 4                ; 数字个数
    total   dd 0                ; 存储总和

section .text
    global _start

_start:
    mov ecx, [count]            ; 将计数加载到ECX寄存器
    mov esi, numbers            ; 将数组地址加载到ESI寄存器
    mov eax, 0                  ; 初始化EAX为0（总和）
    
loop_start:
    cmp ecx, 0                  ; 检查计数器是否为0
    je loop_end                 ; 如果为0则跳转到结束
    
    add eax, [esi]              ; 将当前数字加到EAX
    add esi, 4                  ; 移动到下一个数字（每个数字4字节）
    dec ecx                     ; 计数器减1
    jmp loop_start              ; 跳转到循环开始
    
loop_end:
    mov [total], eax            ; 将最终结果存储到total变量
    
    ; 程序退出
    mov eax, 1                  ; sys_exit系统调用号
    mov ebx, 0                  ; 退出状态码
    int 0x80                    ; 调用内核
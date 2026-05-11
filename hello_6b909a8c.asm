section .data
    msg db 'Hello', 0xa
    len equ $ - msg

section .text
    global _start

_start:
    ; sys_write(fd=1, buf=msg, count=len)
    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout
    mov ecx, msg        ; message address
    mov edx, len        ; message length
    int 0x80

    ; sys_exit(status=0)
    mov eax, 1          ; sys_exit
    xor ebx, ebx        ; status 0
    int 0x80

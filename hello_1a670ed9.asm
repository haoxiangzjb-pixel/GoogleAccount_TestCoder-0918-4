section .data
    msg db 'Hello', 0

section .text
    global _start

_start:
    ; sys_write(fd=1, buf=msg, count=5)
    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout
    mov ecx, msg        ; message address
    mov edx, 5          ; length of "Hello"
    int 0x80

    ; sys_exit(status=0)
    mov eax, 1          ; sys_exit
    xor ebx, ebx        ; exit code 0
    int 0x80

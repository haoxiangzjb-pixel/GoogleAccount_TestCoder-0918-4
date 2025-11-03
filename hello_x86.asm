section .data
    hello_msg db 'Hello', 0Ah  ; 0Ah is the newline character
    msg_len equ $ - hello_msg   ; calculate the length of the message

section .text
    global _start

_start:
    ; write system call
    mov eax, 4          ; sys_write system call number
    mov ebx, 1          ; file descriptor (stdout)
    mov ecx, hello_msg  ; pointer to the message
    mov edx, msg_len    ; length of the message
    int 0x80            ; call kernel

    ; exit system call
    mov eax, 1          ; sys_exit system call number
    mov ebx, 0          ; exit status
    int 0x80            ; call kernel
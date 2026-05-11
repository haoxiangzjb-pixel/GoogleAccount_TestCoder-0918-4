; Bucle en ensamblador x86 usando etiquetas (NASM, Linux 32-bit)
section .data
    mensaje db "Iteración: ", 0
    newline db 10

section .bss
    contador resd 1

section .text
    global _start

_start:
    ; Inicializar contador a 5
    mov dword [contador], 5

inicio_bucle:
    ; Verificar si contador es 0
    cmp dword [contador], 0
    je fin_bucle

    ; Imprimir mensaje (simplificado, solo para demostración)
    ; En un programa real, aquí irían las llamadas al sistema
    
    ; Decrementar contador
    dec dword [contador]
    
    ; Saltar al inicio del bucle
    jmp inicio_bucle

fin_bucle:
    ; Salir del programa
    mov eax, 1      ; sys_exit
    xor ebx, ebx    ; código de salida 0
    int 0x80

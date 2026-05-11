; Bucle simple en ensamblador x86 (sintaxis NASM)
; Este bucle decrementa un contador desde 5 hasta 0

section .data
    mensaje db "Iteración completada", 10
    len_mensaje equ $ - mensaje

section .bss
    contador resd 1

section .text
    global _start

_start:
    ; Inicializar el contador a 5
    mov dword [contador], 5

inicio_bucle:
    ; Verificar si el contador es cero
    cmp dword [contador], 0
    je fin_bucle

    ; Aquí iría el código del cuerpo del bucle
    ; (en este ejemplo, solo imprimimos un mensaje)

    ; Imprimir mensaje (llamada al sistema write)
    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout
    mov ecx, mensaje    ; mensaje a escribir
    mov edx, len_mensaje; longitud del mensaje
    int 0x80            ; llamar al kernel

    ; Decrementar el contador
    dec dword [contador]

    ; Saltar al inicio del bucle
    jmp inicio_bucle

fin_bucle:
    ; Salir del programa (llamada al sistema exit)
    mov eax, 1          ; sys_exit
    xor ebx, ebx        ; código de salida 0
    int 0x80

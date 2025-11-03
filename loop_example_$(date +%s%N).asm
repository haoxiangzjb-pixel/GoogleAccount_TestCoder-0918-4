section .text
    global _start

_start:
    mov ecx, 10          ; Initialize counter

loop_start:
    ; Aquí va el cuerpo del bucle
    ; Por ejemplo, puedes decrementar el contador
    dec ecx              ; Decrementar ecx

    ; Verificar si el contador es cero
    cmp ecx, 0           ; Comparar ecx con 0
    jne loop_start       ; Salta a loop_start si no es igual (jne)

    ; Terminar programa
    mov eax, 1           ; sys_exit
    int 0x80             ; Llamada al sistema
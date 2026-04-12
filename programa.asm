; programa.asm — Laboratorio Post1 Unidad 4

CR          EQU 0Dh
LF          EQU 0Ah
TERMINADOR  EQU 24h
ITERACIONES EQU 5

section .data
    bienvenida  db "=== Laboratorio NASM - Unidad 4 ===", CR, LF, TERMINADOR
    separador   db "----------------------------------------", CR, LF, TERMINADOR
    etiqueta_a  db "Variable A (byte): ", TERMINADOR
    fin_msg     db "Programa finalizado correctamente.", CR, LF, TERMINADOR

    var_byte    db 42
    var_word    dw 1234h
    var_dword   dd 0DEADBEEFh
    tabla_bytes db 10, 20, 30, 40, 50

section .bss
    buffer      resb 80
    resultado   resw 1

section .text
    global main

main:
    ; Inicializar DS correctamente con NASM + ALINK
    mov ax, seg bienvenida
    mov ds, ax

    ; Imprimir bienvenida
    mov ah, 09h
    mov dx, bienvenida
    int 21h

    ; Imprimir separador
    mov dx, separador
    int 21h

    ; Imprimir etiqueta
    mov ah, 09h
    mov dx, etiqueta_a
    int 21h

    ; Imprimir var_byte como ASCII
    mov al, byte [var_byte]
    add al, 30h
    mov ah, 02h
    mov dl, al
    int 21h

    ; Nueva linea
    mov ah, 02h
    mov dl, CR
    int 21h
    mov dl, LF
    int 21h

    ; Recorrer tabla
    mov si, tabla_bytes
    mov cx, ITERACIONES

imprimir_tabla:
    mov al, byte [si]
    add al, 30h
    mov ah, 02h
    mov dl, al
    int 21h

    mov ah, 02h
    mov dl, 20h
    int 21h

    inc si
    loop imprimir_tabla

    ; Nueva linea
    mov ah, 02h
    mov dl, CR
    int 21h
    mov dl, LF
    int 21h

    ; Mensaje final
    mov ah, 09h
    mov dx, fin_msg
    int 21h

    mov ax, 4C00h
    int 21h
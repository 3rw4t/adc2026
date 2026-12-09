


.data
str1: .asciz "%d\n"
str2: .asciz "Todos los argumentos deben ser positivos\n"
.align 2

.text
.global main

main:
    push {r4, lr}

    @ Caso 1: todos positivos (1 + 2 + 3 + 4 + 5 = 15)
    mov r0, #1
    mov r1, #2
    mov r2, #3
    mov r3, #4
    mov r4, #5
    sub sp, sp, #8          @ reserva 8 bytes (alineado) y coloca el 5to arg en [sp]
    str r4, [sp]
    bl calculo
    add sp, sp, #8          @ libera los 8 bytes de la pila

    @ Caso 2: un argumento <= 0 
    mov r0, #1
    mov r1, #-2
    mov r2, #3
    mov r3, #4
    mov r4, #5
    sub sp, sp, #8
    str r4, [sp]
    bl calculo
    add sp, sp, #8

    mov r0, #0              @ return 0
    pop {r4, lr}
    bx lr
calculo:
    push {r4, lr}
    cmp r0, #0
    ble menor

    cmp r1, #0
    ble menor

    cmp r2, #0
    ble menor

    cmp r3, #0
    ble menor

    ldr r4, [sp, #8]

    cmp r4, #0
    ble menor
    
    add r4, r4, r0
    add r4, r4, r1
    add r4, r4, r2
    add r4, r4, r3
    
    mov r1, r4
    ldr r0, =str1
    bl printf
    
    mov r0, r4

    b final
menor:
    bl foo

final:
    pop {r4, lr}
    bx lr

foo:
    push {lr}
    sub sp, sp, #4
    ldr r0, =str2
    bl printf

    mov r0, #-1
    add sp, sp, #4
    pop {lr}
    bx lr
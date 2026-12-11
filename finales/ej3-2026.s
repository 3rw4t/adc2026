.data
vec1: .long 1,2,3,4,5,6,7,8,9,10  
vec2: .long 1,2,3,4,5,6,7,8,9,10
l: .byte 10
str: .asciz "La suma se ha realizado con exito."

.bss
vec3: .space 40,0

.text
.global main
main: 
    push {r4, lr }
    ldr r0, =l
    ldrb r0, [r0]
    ldr r1, =vec1
    ldr r2, =vec2
    ldr r3, =vec3

    bl suma
    ldr r0, =str
    bl puts

    pop {r4, lr}
    bx lr
suma:
    push { r4, r5, r6, lr}
    mov r4, #0

ciclo:
    ldr r5, [r1, r4, lsl #2]
    ldr r6, [r2, r4, lsl #2]
    add r5, r5, r6
    str r5, [r3, r4, lsl #2]

    add r4, r4, #1
    cmp r0, r4
    bne ciclo

    pop {r4,r5,r6,lr}
    bx lr

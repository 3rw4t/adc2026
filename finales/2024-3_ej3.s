.data
str1: .asciz "El resultado es: %f\n"
.align 2 @MUY IMPORTANTE PARA VLDR
a: .float 4095.0
b: .float 80.0

.text
.global main
main:
    push {r4, lr}
    
    ldr r0, =a
    vldr s0, [r0]
    ldr r1, =b
    vldr s1, [r0]
    
    vmul.f32 s2, s1, s0

    bl promedio


    vcvt.f64.f32 d0, s0
    vmov r2, r3, d0
    ldr r0, =str1
    bl printf

    mov r0, #0
    pop {r4, lr}
    bx lr

promedio:
    push {r4, lr}

    vadd.f32 s0, s0, s1
    vadd.f32 s0, s0, s2
    mov r0, #3
    vmov s1, r0

    vcvt.f32.s32 s1, s1
    vdiv.f32 s0, s0, s1 

    pop {r4, lr}
    bx lr

.data
vec: .float 1.0, 2.0, 3.0, 4.0, 5.0
str: .asciz "Resultado: %f\n"
.text
.global main
main:
    push %rbp
    movss vec, %xmm0
    movss vec+4, %xmm1
    movss vec+8, %xmm2
    movss vec+12, %xmm3
    movss vec+16, %xmm4

    call suma
    movq $1, %rax
    leaq str, %rdi 
    cvtss2sd %xmm0, %xmm0
    call printf
    mov $0, %rax
    pop %rbp
    ret

suma:
    addss %xmm1, %xmm0
    addss %xmm2, %xmm0
    addss %xmm3, %xmm0
    addss %xmm4, %xmm0 
    ret

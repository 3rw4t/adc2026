.data
vector1: .float 1.1, 2.2, 3.3, 4.4, 5.5
vector2: .float 6.6, 7.7, 8.8, 9.9, 10.0
str1: .asciz "Resultado de la suma:\n"
str2: .asciz "%.2f "
str3: .asciz "\n"

.bss
vector3: .space 20, 0

.text
.global main
main:
    pushq %rbp
    movq %rsp, %rbp
    leaq vector1, %rdi
    leaq vector2, %rsi
    leaq vector3, %rdx
    movq $5, %rcx
    call suma_vectores

    xorl %eax, %eax

    leaq str1, %rdi
    call printf
    
    subq $16, %rsp
    movq %rbx, 8(%rsp)

    movq $0, %rbx
ciclo_print:
    leaq str2, %rdi
    
    movl $1, %eax
    leaq vector3, %rdx
    movss (%rdx, %rbx, 4), %xmm0
    cvtss2sd %xmm0, %xmm0
    call printf

    inc %rbx
    cmp $5, %rbx 
    jnz ciclo_print

    leaq str3, %rdi
    xorl %eax, %eax
    call printf
    movq 8(%rsp), %rbx
    addq $16, %rsp

    xorl %eax, %eax
    movq %rbp, %rsp
    popq %rbp
    ret

suma_vectores:
    pushq %rbp
    movq %rsp, %rbp
    movq $0, %r8
ciclo:
    movss (%rdi, %r8, 4), %xmm0
    movss (%rsi, %r8, 4), %xmm1

    addss %xmm0, %xmm1
    movss %xmm1, (%rdx, %r8, 4)

    incq %r8
    cmp %r8, %rcx
    jnz ciclo

    movq %rbp, %rsp
    popq %rbp
    ret
# Compilar con: gcc 2024-2_ej-2.s -no-pie

# Uso: ./a.out STRING
# ejemplo
# ./a.out Hola mundo

# Resultado del ejemplo anterior:
# Cantidad de argumentos ingresados: 2
# Argumento 1: Hola
# Argumento 2: mundo


.data
str1: .asciz "La cantidad de argumentos es insuficiente\n"
str2: .asciz "Cantidad de argumentos ingresados: %d\n"
str3: .asciz "Argumento %d: %s\n"

.text
.global main
main:
    pushq %rbp              
    movq %rsp, %rbp
    pushq %rbx              # Cargo en la pila los valores de los registros callee saved que voy a usar: rbx, r12, r13, r14  
    pushq %r12
    pushq %r13
    pushq %r14

    cmpl $2, %edi           # Esto es %edi - 2, siendo %edi = argc
    jge mayor
    
    # Codigo si %edi es estrictamente menor a 2 (no mayor igual), jge = a mayor igual b

    leaq str1, %rdi
    xor %eax, %eax
    call printf
    jmp final


mayor:
    # Codigo si %edi es mayor o igual a 2

    # Guardo los valores de la llamada en registros callee saved (rbx, r12)
    movl %edi, %ebx # argc, cantidad de argumentos
    movq %rsi, %r12 # *argv[]
    
    # Imprimiendo str2: "Cantidad de argumentos ingresados: %d\n"
    xor %eax, %eax
    leaq str2, %rdi
    movl %ebx, %esi
    decl %esi
    call printf

    # Ya que se va a llamar a printf, es necesario tener nuestro indice i en un registro callee saved (Es decir, cuyo valor es preservado luego de una llamada a una función)
    movl $1, %r13d

imprimir:
    xor %eax, %eax  
    
    leaq str3, %rdi             # 1er arg: dirección del string del formato (str3)
    movl %r13d, %esi            # 2do arg: Entero a imprimir = 1 <= i <= argc - 1
    movq (%r12, %rsi, 8), %rdx  # 3er arg: Dirección en argv[i] 
    call printf
    
    incl %r13d                  # i++
    cmpl %r13d, %ebx

    jnz imprimir                # Mientras %rbx - %r13d != 0, esto es mientras i != argc, va a saltar a imprimir


    jmp final

final:
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    

    xor %eax, %eax
    movq %rbp, %rsp
    popq %rbp
    retq


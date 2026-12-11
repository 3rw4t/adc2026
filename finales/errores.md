# Errores de final de hoy (261210) 

## x86-64

### Prologo y epílogo en x86-64
cuándo es necesario usar ```movq %rsp, %rbp```?

Puede omitirse cuando no se usan variables locales en la pila ni se reciben argumentos por pila

### Direccionamiento absoluto en x86-64
ej cuando usar ```movl vec+4, %eax```?

Se usa cuando se quiere acceder a una posición con desplazamiento fijo. Y cuando los índices son constantes (se sabe que vec tiene 5 elementos y que cada uno es de 4 bytes) 

si se trabajase con un índice no fijo entonces se debe hacer lo siguiente
```ARM
leaq vec, %rax
mov (%rax, %rcx, 4)
```
donde en %rcx se guarda el valor actual del índice

### Como debuggear valores en memoria
Cómo ver vec3 en gdb?

        Completar

## ARM

### cargar byte de .data a registro:

```ldr r0, =a```              Pseudo instrucción, guarda los 32 bits de la direccion de a en r0

```ldrb r0, [r0]```

sufijos de tamaño:

    b - 1byte   | Extensión con ceros

    h - 2bytes  | Extensión con ceros

    sb - 1byte  | Extensión con signo

    sb - 2bytes | Extensión con signo


### Operando 2 
Por qué ```add r0, #2, r1``` es inválida?

Ya que la sintaxis de instrucciones ARM es

    instruccion/opcode[condicion][S] Rd, Rn, {Operando 2}

Donde Operando 2 puede ser

- Un valor inmediato (8 bits rotado hacia la derecha un numero par de posiciones)       =   ```add r0, r1, #5```
- Un registro desplazado una cantidad determinada con un entero sin signo de 5 bits     =   ```add r0, r1, lsl #2```
- un registro desplazado uan cantidad determinada por otro registro                     =   ```add r0, r1, asr r2```

### Ejecución condicional

    EQ = igual / resultado fue 0        
    NE = Distinto / resultado no fue 0  

    HI = mayor sin signo
    HS = mayor o igual sin signo
    LS = menor o igual sin signo
    LO = menor sin signo

    GT = Mayor con signo
    GE = Mayor o igual con signo
    LE = Menor o igual con signo
    LT = Menor con signo

### cmp 
cmp r0, r1 actualiza banderas de la operación r0 - r1 

### Carga de valor inmediato de 32 bits en un registro

- Opción 1: movt y movw

        mov r0, #0x11223344 -> no se puede, se debe hacer

        movt r0, #0x1122    movt carga los 16 bits MÁS significativos
        movw r0, #0x3344    movw carga los 16 bits MENOS signficativos 

- Opción 2: pseudoinstrucción ldr

        ldr r0, =0x11223344
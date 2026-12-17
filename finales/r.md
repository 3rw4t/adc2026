# 1- Fundamentos y representación de datos

## Modelo Von Neumann:

### Cuáles son sus componentes principales?

1. **Memoria principal**: Almacena tanto datos como instrucciones
2. **Unidad aritmética-lógica (ALU)**: Capaz de operar con datos binarios
3. **Unidad de control**: Interpreta las instrucciones en la memoria y las ejecuta
4. **Equipos de entrada/salida (I/O)**: Operados por la unidad de control

### Principal ventaja

La principal ventaja de esta arquitectura es su simplicidad y flexibilidad, derivadas del
uso de una  ́unica memoria para almacenar tanto instrucciones como datos, lo que simplifica
el dise ̃no del hardware y permite tratar a los programas como datos. Sin embargo, el uso de
una memoria compartida introduce una limitaci ́on conocida como el “cuello de botella” de von
Neumann, debida a la competencia por el acceso a memoria entre instrucciones y datos.

## Modelo de ejecución
Se pude modelar a la computadora como una máquina que ejecuta las instrucciones sobre un estado bien definido. Este estado está compuesto por:
1. **Un conjunto de registros**
2. **Memoria principal direccionable**
3. **Contador de programa**

Luego, cada instruccion se interpreta como una transformación del estado de la máquina.

La ejecución de un programa se describ como una secuencia de estas transformaciones, organizada mediante el ciclo de instrucción fetch-decode-execute:
1. **Fetch**: Se obtiene de memoria la instrucción apuntada por el PC
2. **Decode**: Se interpreta la instrucción.
3. **Execute**: Se realiza la operación y se actualiza el estado

## Organización de una computadora

1. **Unidad central de procesamiento (CPU)**: responsable de ejecutar las instrucciones almacenadas en la memoria principal
2. **Almacenamiento primario (RAM)**: Almacena datos y programas en ejecución
3. **Almacenamiento secundario**: Permite conservar información de manera persistente
4. **Dispositivos de entrada/salida**: posibilitan la interacción con el entorno
5. **Buses de conexión**: Permiten la transferencia de información entre estos componentes
## CPU

Principales componentes:

1. **ALU**: encargada de realizar los cálculos aritméticos y lógicos. Su función es generar nuevos datos y valores de dirección. Operaciones que realiza:
        
        - Operaciones aritméticas entre operandos
        - Operaciones lógicas de bits
        - Operaciones de desplazamiento de bits.

2. **Unidad de control**: Coordina y dirige el funcionamiento de la CPU. Busca las instrucciones en memoria, las decodifica y genera las señales de control necesarias para que la ALU, los registros y los buses las ejecuten
3. **Contador de programa**: es un registro especial en la CPU que contiene la direccion de memoria de la siguiente instrucción que debe ser ejecutada.
4. **Caché**: Combina la alta velocidad de acceso de los registros con el gran tamaño de la memoria principal. Contiene copias de porciones de la memoria principal. Cuando el procesador intenta leer una palabra de memoria, primero verifica si esa palabrá está en la caché. Se beneficia del fenómeno de localidad, que sugiere que cuando se carga un bloque de datos en la caché para satisfacer una referencia, es probable que se realicen referencias futaras a esa misma ubicación o a otras palabras dentro del mismo bloque
5. **Registros**: Un registro es una memoria de alta velocidad y baja capacidad, integrada en el microprocesador, que permite almacenar temporalmente y acceder a valores frecuentemente utilizados, especialmente en operaciones matemáticas. Se utilizan para almacenar: resultados de operaciones aritméticas, direcciones de memoria o valores intermedios durante la ejecución de un programa

## Buses

Conjunto de conductores eléctricos que transportan información entre los distintos componentes. Suelen estar diseñados para trannsferir datos en unidades de tamaño fijo, conocidas como palabras.

- **Bus de datos**: indica qué información se está transmitiendo
- **Bus de dirección**: señala hacia dónde sse trnasfiere la informaciópn
- **Bus de control**: especifica cómo se transfiere la información y qué se hará con ella.

## Memoria principal
Dispositivo de almacenamiento temporal que contiene tanto el programa como los datos que se están manipulando en ejecución.

Ofrece tiempos de acceso muy rápidos en comparación con los dispositivos de almacenamiento permanente, a costa de su volatibilidad, es decir, su contenido se pierde cuando se interrumpe el suministro de energía.

## Memoria secundaria
Conservan información incluso cuando la energía se desconecta. No son
accedidos directamente por la CPU durante la ejecuci ́on, sino que se utilizan como almacenamiento persistente cuyos datos deben transferirse a la memoria principal para su procesamiento

## Dispositivos de entrada/salida
Son la conexioń del sistema con el mundo externo. Ejemplos: teclado, mouse, pantalla, disco, etc.

Cada dispositivo E/S está conectado al bus de E/S mediante un controlador o un adaptador. Los **controladores** son conjuntos de chips integrados en el propio dispositivo o en la placa de circuito impreso principal del sistema. Un **adaptador**, en cambio, es una tarjeta que se conecta ea una ranura en la placa base.

## Clasificacion de arquitecturas
Conceptos previos:
- **Instrucción**: Es una operación elemental codificada en binario que la CPU puede ejectura, especificando la acción a realizar y los operandos involucrados.

- **ISA**: Conjunto de instrucciones de la arquitectura, hace referencia al conjunto real de instrucciones disponibles para controlar la CPU. Actúa como una interfaz entre el hardware y el software. Define:
    1. Tipos de datos admitidos
    2. Registros disponibles
    3. La forma en que el hardware gestiona la memoria principal.
    4. Memoria virtual.
    5. Conjunto de instrucciones ejecutables
    6. Modelo de entrada y salida

- **CISC(Complex Instruction Set Computer)**: Ejemplo: x86-64. Disponen de un conjunto amplio y variados de instrucciones, muchas de las cuales pueden ejecutar tareas complejas en una sola operación. Permito que los programas sean más compactos, pero a costa de una mayor complejidad en el hardware y tiempos de ejecución variables. 
- **RISC(Reduced Instruction Set Computer)**: Ejemplo: ARM. Se basan en un conjunto reducido y uniforme de instrucciones. En particular, la arquitectura del computador especifica qu ́e instrucciones existen y c ́omo deben comportarse, mientras que la microarquitectura determina c ́omo se ejecutan esas instrucciones en una implementaci ́on concretaeralmente de ejecución rápida y duración fija. Esto simplifica el diseño del procesador y facilita la implementacion de técnicas como las segmentación, lo que mejora el rendimiento y la eficiencia energética.

## Microarquitectura
Es el diseño interno de un procesador que termina cómo se implementan las intruccinoes definidas por la arquitectura del conjunto de instrucciones(ISA).

En particular, la arquitectura del computador especifica qué instrucciones existen y como deben comportarse, mientras que la microarquitectura determina como se ejecutan esas instrucciones en una implementacion concreta

Una arquitectura particular, como la x86-64, puede tener muchas microarquitecturas diferentes, como Intel Haswell vs Intel Skylake.


## Sistema binario

Una de las principales ventajas de los sistemas posicionales es que per-
miten definir reglas generales y sencillas para las operaciones aritm ́eticas.

Existe tambien una razon fundamental de naturaleza fısica
para su uso. En su nivel mas basico, una computadora solo puede registrar dos
estados: la presencia o ausencia de flujo electrico en una determinada parte
del circuito. Estos dos estados pueden asociarse, convencionalmente, a los
dıgitos 1 (flujo de electricidad) y 0 (ausencia de flujo). Por medio de circuitos
adecuados, una computadora puede entonces realizar conteo y operaciones
aritmeticas utilizando el sistema binario.

### Unidades de información

1. **Bit**: Unidad mínima de información en un sistema binario. Solo puede representar 1 o 0. 
2. **Nibble**: Conjunto de cuatro bits. Puede represetnar 2**4 = 16 valores distintos. Permite representar un dígito en formato hexadecimal
3. **Byte**: Unidad de información digital compuesta por 8 bits. Se utiliza para representar caracteres, números y otros tipos de datos. lka memoria principal está direccionada por bytes, lo que signfica que el elemento más pequeño al quese puede acceder de forma individual es un valor de 8 bits. Se puede representar con 2 nibbles.

4. Palabra: Es una unidad de datos cuyo tamaño está determinado por la arquitectura del procesador. En general, su longitud coincide con el tamaño de los registros de propósito general de la CPU.

### Banderas
Una bandera es un bit especial que se utiliza para indicarel resultado de ciertas operaciones o para controlar el comportamiento del procesador. Forman parte de un registro denominado registro de estado o registro de banderas.

1. Bandera de acarreo (Carry Flag): Se activa cuando ocurre un acarraeo en una suma o un péstamo en una resta en el bit más significativo, lo que indica que se ha excedido el rango representable para números sin signo.
2. Bandera de desbordamiento (Overflow Flag): Se activa cuando el resultado de una operación aritmética excede el rango representable para enteros con signo. 

        Suma:

        Positivo + Positivo = Negativo → OF = 1
        
        Negativo + Negativo = Positivo → OF = 1


### Representación en complemento a dos.
Es un sistema posicional para números enteros en el que los positivos se expresan en binario natural, mientras que los negativos se obtienen aplicacno el operador complemento a dos.

El operador complemento a dos de un número N se define como:

        C2(N)= 2**n - N

Donde n es la cantidad de bits que utilizamos para representar el número.

La principal ventaja de este sistema es poder operar con enteros negativos utilizando el mismo hardware que para enteros sin signo. 

Rango de valores representables: -2**(n - 1) <= x <= 2**(n - 1) - 1

## Representación de números reales



### Punto fijo
Se reserva una cantidad fija de bits para la parte entera y otra para la parte fraccionaria y no se almacena de forma explícita.

- **Rango**: Está determinado por la cantidad de bits asignados a la parte entera
- **Precisión**: Determinado por la cantidad de bits asignados a la parte fraccionaria.

Existe, por lo tanto, un compromiso entre rango y precisi ́on: aumentar
uno implica necesariamente reducir el otro

- **Ventajas**: La aritmética de punto fijo es relativamente simple.

- **Desventajas**: Rango y precisión muy limitados. 

### Punto flotante / IEEE 754

Se adopta una representación similar a la notación científica, donde un número se expresa como el producto de un significando y una potencia de 2.

Se divide en 3 campos:

1. **Signo (s)**: 1 bit (0 positivo, 1 negativo).
2. **Exponente sesgado (bias)**: se guarda sumándole un sesgo para evitar manejar signo en el exponente y facilitar comparaciones.
3. **Mantisa / Fracción**: guarda solo la parte fraccionaria porque el 1 entero es implícito (bit oculto) en números normalizados.

Formatos principales:

- **Precisión simple(float, 32 bits)**: 1 bit signo + 8 bits exponente (sesgo 127) + 23 bits mantisa 
- **Precisión doble(double, 64 bis)**: 1 bit signo + 11 bits exponente (sesgo 1023) + 52 bits mantisa

Valores especiales:

- **Exponente todo en 0**: cero (si mantisa = 0) o números subnormales/denormalizados (sin el 1, para valroes muy cercanos a 0)
- **Exponente todo en 1**: +- infinito (si mantisa = 0) o NaN (Not a number, si mantisa != 0)


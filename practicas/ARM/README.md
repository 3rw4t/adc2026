## Instalacion de herramientas para compilar/correr código ARM

```shell
sudo apt update
sudo apt install gcc-arm-linux-gnueabihf qemu-user
```


## Compilación de archivos ARM
Se crea el ejecutable 'calculo' a partir de 'calculo.s' de la siguiente manera

```shell
arm-linux-gnueabihf-gcc -g -static calculo.s -o calculo
```

## Ejecución de archivos ARM
Ejecución del programa del ejemplo anterior
```shell
qemu-arm ./calculo
```
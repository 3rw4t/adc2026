## Instalacion de herramientas para compilar/correr código ARM

```console
sudo apt update
sudo apt install gcc-arm-linux-gnueabihf qemu-user
```


## Compilación de archivos ARM
Se crea el ejecutable 'calculo' a partir de 'calculo.s' de la siguiente manera

```console
arm-linux-gnueabihf-gcc -g -static calculo.s -o calculo
```

## Ejecución de archivos ARM
Ejecución del programa del ejemplo anterior
```console
qemu-arm ./calculo
```
#!/bin/bash

# Verificamos que se haya pasado un parámetro
if [ -z "$1" ]; then
    echo "Error: Debés ingresar un nombre como parámetro."
    echo "Uso: $0 nombre_archivo_o_directorio"
    exit 1
fi

nombre="$1"

# Verificamos si existe
if [ -e "$nombre" ]; then
    echo "El elemento '$nombre' existe."

    if [ -f "$nombre" ]; then
        echo "Es un archivo regular."

    elif [ -d "$nombre" ]; then
        echo "Es un directorio."

    else
        echo "Existe, pero no es ni archivo ni directorio común."

    fi
else
	echo "No existe ningun archivo con ese nombre"
fi

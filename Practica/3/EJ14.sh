#!/bin/bash
# Verifica que haya al menos 3 argumentos
if [ "$#" -ne 3 ]; then
    echo "Uso: $0 <directorio> -a|-b <CADENA>"
    exit 1
fi

DIR="$1"
OPCION="$2"
CADENA="$3"

# Verifica que el directorio exista
if [ ! -d "$DIR" ]; then
    echo "Error: El directorio '$DIR' no existe."
    exit 1
fi

# Itera sobre los archivos regulares en el directorio
for archivo in "$DIR"/*; do
    if [ -f "$archivo" ]; then
        nombre=$(basename "$archivo")
        case "$OPCION" in
            -a)
                nuevo="${nombre}${CADENA}"
                ;;
            -b)
                nuevo="${CADENA}${nombre}"
                ;;
            *)
                echo "Opción inválida: $OPCION. Use -a o -b."
                exit 1
                ;;
        esac
        mv "$archivo" "$DIR/$nuevo"
    fi
done

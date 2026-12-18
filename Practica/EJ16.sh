#!/bin/bash

# Verifica que se pase la extensión como parámetro
if [ $# -ne 1 ]; then
    echo "Uso: $0 <extension>"
    exit 1
fi

EXT="$1"
OUTPUT="reporte.txt"

# Limpia el archivo de salida
> "$OUTPUT"

# Buscar todos los archivos con la extensión en /home
find /home -type f -name "*.$EXT" 2>/dev/null | \
while read ruta; do
    # Extraer el usuario con cut (el 3er campo de la ruta /home/usuario/archivo)
    usuario=$(echo "$ruta" | cut -d'/' -f3)
    echo "$usuario"
done | sort | uniq -c | awk '{print $2, $1}' > "$OUTPUT"

echo "Reporte generado en $OUTPUT"


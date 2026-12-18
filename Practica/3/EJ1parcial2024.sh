#!/bin/bash

if [$# -lt 1]then
	echo "Faltan parametros"
	exit 1
fi

cont=0

for ruta in "$@"; do
	if [-f "$ruta"]; then
		tar -czvf archivo_comprimido.tar.gz "$ruta"
	elif [-d "$ruta"]; then
		if [-r "$ruta"]; then
			tar -czv directorio_comprimido.tar.gz "$ruta"
		elif [-w "$ruta"]; then
			rm -rf "$ruta"
		fi
	else
		echo "el elemento no pertenece a File system"
		cont+=1
	fi
done

echo "la cantidad de elementos que no se encontraron en file system son $cont "

exit 0

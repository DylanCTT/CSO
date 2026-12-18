#!/bin/bash

while true; do
    echo "====== MENÚ ======"
    echo "1) Listar"
    echo "2) Donde Estoy"
    echo "3) QuienEsta"
    echo "4) Salir"
    echo "=================="
    read -p "Elegí una opción (1-3): " opcion

    case $opcion in
        1)
            echo "Listado del contenido en directorio: $(ls)"
            ;;
        2)
            echo "Directorio actual: $(pwd)"
            ;;
	3)
	    echo "Usuarios conectados: $(who)"
	    ;;
        4)
            echo "Saliendo del programa..."
            break
            ;;
        *)
            echo "Opción inválida. Por favor, intentá de nuevo."
            ;;
    esac

    echo ""  # Línea en blanco para separar ciclos
done



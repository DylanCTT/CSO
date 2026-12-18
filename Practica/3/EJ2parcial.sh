#!/bin/bash

# =================================================================
# 1. VALIDACIONES INICIALES Y CARGA DEL ARREGLO
# =================================================================

# Validamos que se reciba al menos 1 parámetro
if [ $# -lt 1 ]; then
    echo "Error: Debe ingresar al menos un valor de consumo."
    exit 1
fi

# Declaramos el arreglo vacío
CONSUMOS=()

# Recorremos todos los parámetros ingresados ($@)
for VALOR in "$@"; do
    # Si quiero saber si algo es mayor a otra cosa es -mt (more than)
    # Validamos que cada valor sea mayor o igual a cero (-lt (less than) 0 es menor a 0)
    if [ "$VALOR" -lt 0 ]; then
        echo "Error: El valor '$VALOR' es negativo. Todos deben ser >= 0."
        exit 1
    fi
    # Agregamos el valor válido al arreglo
    CONSUMOS+=("$VALOR")
done

# =================================================================
# 2. DEFINICIÓN DE FUNCIONES
# =================================================================

# Calcula e imprime la cantidad total de memoria consumida
consumo_total() {
    local total=0
    for val in "${CONSUMOS[@]}"; do
        total=$((total + val))
    done
    echo "Consumo total de memoria: $total MB"
}

# Imprime los consumos de aquellos procesos que utilizan más de 500 MB
procesos_altos() {
    echo -n "Procesos altos (> 500 MB): "
    for val in "${CONSUMOS[@]}"; do
        if [ "$val" -gt 500 ]; then
            echo -n "$val "
        fi
    done
    echo "" # Salto de línea final
}

# Devuelve (imprime) la cantidad de procesos que consumen 500 MB o menos
procesos_bajos() {
    local cant=0
    for val in "${CONSUMOS[@]}"; do
        if [ "$val" -le 500 ]; then
            cant=$((cant + 1))
        fi
    done
    echo "Cantidad de procesos bajos (<= 500 MB): $cant"
}

# Determina e imprime el mayor consumo registrado (una sola vez si se repite)
consumo_maximo() {
    # Inicializamos el máximo con el primer elemento del arreglo
    local max="${CONSUMOS[0]}"
    
    for val in "${CONSUMOS[@]}"; do
        # Si encontramos uno estrictamente mayor (-gt), actualizamos max.
        # Al usar -gt (y no -ge), si se repite el máximo, no hace nada y queda uno solo.
        if [ "$val" -gt "$max" ]; then
            max="$val"
        fi
    done
    echo "Consumo máximo registrado: $max MB"
}

# Imprime los consumos en orden inverso al que fueron ingresados
invertir() {
    echo -n "Consumos en orden inverso: "
    # Calculamos el último índice (cantidad de elementos menos 1)
    local ultimo_indice=$(( ${#CONSUMOS[@]} - 1 ))
    
    # Recorremos desde el último índice hacia atrás hasta el 0
    for (( i=ultimo_indice; i>=0; i-- )); do
        echo -n "${CONSUMOS[$i]} "
    done
    echo "" # Salto de línea final
}

# =================================================================
# 3. INVOCACIÓN DE FUNCIONES
# =================================================================

consumo_total
procesos_altos
procesos_bajos
consumo_maximo
invertir

exit 0

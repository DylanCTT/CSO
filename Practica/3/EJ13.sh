#Este script muestra numeros del 1 al 100 y sus cuadrados
for i in {1..100}; do
	echo "El numero actual es: " $i
	echo "Su cuadrado es: "$((i*i))
done

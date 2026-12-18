if [ "$#" -ne 1 ]; then
    echo "agregue nombre del usuario a esperar"
    exit 1
fi

user=$1
while who|grep $user; do
	sleep 10
done

echo "usuario $1 logueado en el sistema"


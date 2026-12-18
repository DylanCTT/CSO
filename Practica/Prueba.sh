# !/bin/bash
nombre="vboxuser"
home=$(grep "^vboxuser:" /etc/passwd | cut -d: -f6)
echo "$home" 
cont=$(find "$home" -name "Prueba.sh" -type f)
echo "$cont"
echo "asndoa"


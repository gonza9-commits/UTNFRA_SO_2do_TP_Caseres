USUARIO=$1
LISTA=$2 

ANT_IFS=$IFS 
IFS=$'\n' 
for LINEA in cat $LISTA | grep -v ^# 
do 
	USUARIO=$(echo $LINEA |awk -F ':' '{print $1}') 
	GRUPO=$(echo $LINEA |awk -F ':' '{print $2}') 
	echo "sudo useradd -m -s /bin/bash -g $GRUPO $USUARIO" 
	sudo groupadd $GRUPO 
	sudo useradd -m -s /bin/bash -g $GRUPO -p "$(grep caseres /etc/shadow | awk -F ':' '{print $2}')" 
done 
IFS=$ANT_IFS

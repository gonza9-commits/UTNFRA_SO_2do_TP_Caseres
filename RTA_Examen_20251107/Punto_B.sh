sudo vim /usr/local/bin/caseresAltaUser-Groups.sh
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

cd /usr/local/bin
chmod +x caseresAltaUser-Groups.sh
cd 
cd RTA_Examen_20251107
cp /usr/local/bin/caseresAltaUser-Groups.sh

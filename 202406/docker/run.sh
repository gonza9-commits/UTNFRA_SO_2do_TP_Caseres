#!/bin/bash
docker stop web1-running-caseres 2>/dev/null
docker rm web1-running-caseres 2>/dev/null
sudo docker run -d -p 8080:80 --name web1-running-caseres gonzalocaseres9/web1-caseres
echo "Contenedor web1-running-caseres iniciado en http://localhost:8080"

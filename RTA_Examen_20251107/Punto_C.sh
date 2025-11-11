cd UTN-FRA_SO_Examenes/202406/docker/
vim index.html
lo cambie con mis datos
ls
vim Dockerfile
escribi lo siguiente en el archivo Dockerfile
FROM nginx:latest
COPY index.html /usr/share/nginx/html/
EXPOSE 80
antes de escribir presione i para pasar a modo insert y despues de escribirlo guarde con :wq
sudo docker login
sudo docker tag web1-caseres gonzalocaseres9/web1-caseres
vim run.sh
#!/bin/bash
docker stop web1-running-caseres 2>/dev/null
docker rm web1-running-caseres 2>/dev/null
sudo docker run -d -p 8080:80 --name web1-running-caseres gonzalocaseres9/web1-caseres
echo "Contenedor web1-running-caseres iniciado en http://localhost:8080"
chmod +x run.sh
./run.sh

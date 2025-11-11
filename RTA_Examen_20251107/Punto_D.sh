cd UTN-FRA_SO_Examenes/202406/ansible/
ls
ls roles
ls roles/2do_parcial
cd roles/2do_parcial/
mkdir templates
cd templates
vim datos_alumno.j2
puse i para insert
escribi:
Nombre: Gonzalo Roman Apellido: Caseres
Division: 115
puse escape
y guarde y sali con :wq
vim datos_equipo.j2
hice lo mismo con datos_equipo.j2, solo que dentro de dicho archivo escribi:
IP: {{ ansible_default_ipv4.address }}
Distribución: {{ ansible_facts.distribution }}
Cantidad de Cores: 2
ls
cd ..
cd tasks
ls
vim main.yml
dentro de ese archivo escribi:

# tasks file for 2do_parcial

- name: "Datos del alumno"
  template:
    src: datos_alumno.j2
    dest: /tmp/2do_parcial/alumno/datos_alumno.txt

- name: "Datos del equipo"
  template:
    src: datos_equipo.j2
    dest: /tmp/2do_parcial/equipo/datos_equipo.txt
guarde y sali con :wq despues de hacer escape y de haber escrito todo eso en modo insert
mkdir -p /tmp/2do_parcial/alumno
mkdir -p /tmp/2do_parcial/equipo
ls -l /tmp/2do_parcial/
sudo cat /etc/sudoers
sudo ls -l /etc/sudoers.d
sudo cat /etc/sudoers.d/vagrant
sudo vim /etc/sudoers.d/2PSupervisores
presione i para el modo insert y escribi: 
%2PSupervisores ALL=(ALL) NOPASSWD:ALL
sali con escape y guarde y sali con :wq
sudo ls -l /etc/sudoers.d
sudo chmod 440 /etc/sudoers.d/2PSupervisores
sudo ls -l /etc/sudoers.d

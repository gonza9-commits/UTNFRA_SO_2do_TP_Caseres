 sudo fdisk /dev/sdd
n
p
1
enter
enter
t
8e
w
sudo vgcreate vg_datos /dev/sdd1
sudo lvcreate -L 5MB vg_datos -n lv_docker
sudo lvcreate -L 1.5GB vg_datos -n lv_workareas
sudo mkfs.ext4 /dev/mapper/vg_datos-lv_docker
sudo mkfs.ext4 /dev/mapper/vg_datos-lv_workareas
sudo mount /dev/mapper/vg_datos-lv_docker /var/lib/docker/
df -h
sudo mkdir -p /work/
sudo mount /dev/mapper/vg_datos-lv_workareas /work/
df -h
sudo fdisk -l
sudo fdisk /dev/sdc
n
p
1
enter
enter
t
8e
w
sudo pvcreate /dev/sdc1
sudo vgcreate vg_temp /dev/sdc1
sudo lvcreate -L 512MB vg_temp -n lv_swap
sudo mkswap /dev/mapper/vg_temp-lv_swap
sudo swapon /dev/mapper/vg_temp-lv_swap
free -h
sudo systemctl restart docker
sudo systemctl status docker

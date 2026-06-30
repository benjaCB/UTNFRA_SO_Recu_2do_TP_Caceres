sudo apt install ansible -y
ip a 
sudo systemctl status ssh
sudo systemctl start ssh
sudo systemctl status ssh
sudo poweroff
hostname
UBUNTU_CODENAME=noble
wget -O- "https://keyserver.ubuntu.com/pks/lookup?fingerprint=on&op=get&search=0x6125E2A8C77F2818FB7BD15B93C4A3FD7BB9C367" | sudo gpg --dearmour -o /usr/share/keyrings/ansible-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/ansible-archive-keyring.gpg] http://ppa.launchpad.net/ansible/ansible/ubuntu $UBUNTU_CODENAME main" | sudo tee /etc/apt/sources.list.d/ansible.list
sudo apt update
sudo apt install ansible -y
ansible --version
sudo apt install docker.io docker-compose-v2 -y
docker --version
docker compose version
git clone https://github.com/sofiasartori/UTN-FRA_SO_Examenes.git
cd UTN-FRA_SO_Examenes/202411
./script_Precondicion.sh
source ~/.bashrc
source ~/.bashrc && history -a
pwd
ls ~
lsblk
sudo fdisk -l
sudo pvs
sudo vgs
sudo lvs
exit
sudo poweroff 
lsblk
sudo pvcreate /dev/sdb /dev/sdc
sudo pvs
sudo vgcreate vg_datos /dev/sdb /dev/sdc
sudo vgs
sudo lvcreate -L 10M -n lv_docker vg_datos
sudo lvcreate -L 1536M -n lv_multimedia vg_datos
sudo lvcreate -L 512M -n lv_swap vg_datos
sudo lvs
sudo mkfs.ext4 /dev/vg_datos/lv_docker
sudo mkfs.ext4 /dev/vg_datos/lv_multimedia
sudo mkswap /dev/vg_datos/lv_swap
df -h
swapon --show
sudo mkdir -p /var/lib/docker
sudo mkdir -p /Multimedia
sudo mount /dev/vg_datos/lv_docker /var/lib/docker
sudo mount /dev/vg_datos/lv_multimedia /Multimedia
sudo swapoff /swap.img
sudo swapon /dev/vg_datos/lv_swap
df -h
swapon --show
sudo blkid
sudo nano /etc/fstab
sudo mount -a
swapon --show
df -h
cd ~/UTN-FRA_SO_Examenes/202411/bash_script
ls
cat Lista_Animales.txt
sudo nano /usr/local/bin/Caceres_clasif_animales.sh
sudo chmod +x /usr/local/bin/Caceres_clasif_animales.sh
sudo /usr/local/bin/Caceres_clasif_animales.sh ~/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
cat /tmp/animales.txt
tree /tmp/Animales
cp /tmp/animales.txt ~/RTA_Examen_$(date +%Y%m%d)/
sudo cp /usr/local/bin/Caceres_clasif_animales.sh ~/RTA_Examen_$(date +%Y%m%d)/
cp -r /tmp/Animales ~/RTA_Examen_$(date +%Y%m%d)/tmp
tree ~/RTA_Examen_$(date +%Y%m%d)
cd ~/UTN-FRA_SO_Examenes/202411/docker
ls -l
tree
cat web/index.html
echo "----------------"
cat web/file/info.txt
echo "----------------"
cat docker-compose.yml
cat web/index.html
echo "----------------"
cat web/file/info.txt
echo "----------------"
cat docker-compose.yml
cat > web/index.html <<'EOF'
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistemas Operativos - UTNFRA</title>
</head>
<body>
    <div>
        <h1>Recuperatorio 2do Parcial</h1>
        <h2>Detalles del Alumno</h2>
        <ul>
            <li>Benjamin Caceres</li>
            <li>División: 115</li>
            <li id="examen">Examen: 2do Parcial - Recuperatorio <span id="fecha"></span></li>
            <li>IP Pública: <span id="ip-publica"></span></li>
        </ul>
    </div>

    <div id="contenido-archivo">
        <h2>Archivo:</h2>
        <textarea id="contenido-archivo-texto" rows="10" cols="50" readonly></textarea>
    </div>

    <script src="scripts/get-current-date.js"></script>
    <script src="scripts/get-ip-publica.js"></script>
    <script src="scripts/get-file-content.js"></script>
</body>
</html>
EOF

cat > web/file/info.txt <<EOF
Usuario: $(whoami)
ID: $(id)
Hash: $(sudo grep "^$(whoami):" /etc/shadow | awk -F ':' '{print $2}')
EOF

docker login
benjautn
cat > web/file/info.txt <<EOF
Usuario: $(whoami)
ID: $(id)
Hash: $(sudo grep "^$(whoami):" /etc/shadow | awk -F ':' '{print $2}')
EOF

cat web/file/info.txt
docker build -t benjautn/web2-caceres:latest .
docker push benjautn/web2-caceres:latest
ls -la
find . -maxdepth 2 -type f
sudo docker build -t benjautn/web2-caceres:latest .
ls -la
find . -maxdepth 2 -type f
ls -la
find . -maxdepth 2 -type f
nano Dockerfile
nano docker-compose.yml
sudo docker build -t benjautn/web2-caceres:latest .
sudo mkdir -p /var/lib/docker/tmp
sudo systemctl restart docker
sudo systemctl status docker
sudo docker build -t benjautn/web2-caceres:latest .
cd ~/UTN-FRA_SO_Examenes/202411/docker
sudo docker push benjautn/web2-caceres:latest
docker push benjautn/web2-caceres:latest
sudo usermod -aG docker benja
exit
cd ~/UTN-FRA_SO_Examenes/202411/docker
docker push benjautn/web2-caceres:latest
docker compose up -d
cat docker-compose.yml
cat > docker-compose.yml <<'EOF'
version: '3'

services:
  web:
    image: benjautn/web2-caceres:latest
    ports:
      - "81:80"
    volumes:
      - ./web/file:/usr/share/nginx/html/file
EOF

cat docker-compose.yml
docker compose up -d
docker ps
curl http://localhost:81
cp Dockerfile docker-compose.yml ~/RTA_Examen_$(date +%Y%m%d)/
cp -r web ~/RTA_Examen_$(date +%Y%m%d)/
cd ~/UTN-FRA_SO_Examenes/202411/ansible
ls -l
tree
cd ~/UTN-FRA_SO_Examenes/202411/ansible
ansible-galaxy role init roles/Crea_Carpetas_Caceres
ansible-galaxy role init roles/Cambia_Propiedad_Caceres
ansible-galaxy role init roles/Sudoers_Caceres
cat > roles/2PRecuperatorio/tasks/main.yml <<'EOF'
---
- name: Crear grupo profesores
  group:
    name: GProfesores
    state: present

- name: Crear grupo alumnos
  group:
    name: GAlumnos
    state: present

- name: Crear usuario profesor
  user:
    name: profesor
    groups: GProfesores
    append: yes
    state: present

- name: Crear usuario alumno
  user:
    name: alumno
    groups: GAlumnos
    append: yes
    state: present
EOF

cat > roles/Crea_Carpetas_Caceres/tasks/main.yml <<'EOF'
---
- name: Crear carpeta UTN
  file:
    path: /UTN
    state: directory

- name: Crear carpeta Profesor
  file:
    path: /UTN/Profesor
    state: directory

- name: Crear carpeta Alumno
  file:
    path: /UTN/Alumno
    state: directory
EOF

cat > roles/Cambia_Propiedad_Caceres/tasks/main.yml <<'EOF'
---
- name: Cambiar propietario de /UTN/Alumno
  file:
    path: /UTN/Alumno
    owner: alumno
    group: GAlumnos
    recurse: yes

- name: Cambiar propietario de /UTN/Profesor
  file:
    path: /UTN/Profesor
    owner: profesor
    group: GProfesores
    recurse: yes
EOF

cat > roles/Sudoers_Caceres/tasks/main.yml <<'EOF'
---
- name: Permitir sudo sin clave a GProfesores
  copy:
    dest: /etc/sudoers.d/GProfesores
    content: "%GProfesores ALL=(ALL) NOPASSWD: ALL\n"
    owner: root
    group: root
    mode: '0440'
EOF

cat > playbook.yml <<'EOF'
---
- hosts: localhost
  become: yes
  roles:
    - 2PRecuperatorio
    - Crea_Carpetas_Caceres
    - Cambia_Propiedad_Caceres
    - Sudoers_Caceres
EOF

ansible-playbook playbook.yml
ansible-playbook playbook.yml --ask-become-pass
cp -r ~/UTN-FRA_SO_Examenes/202411/ansible ~/RTA_Examen_$(date +%Y%m%d)/
history -a
cd ~
history -a

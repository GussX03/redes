# Comandos principales usados en el proyecto

## Usuarios y grupos

sudo useradd -m -s /bin/bash sysadmin
sudo passwd sysadmin
sudo useradd -m -s /bin/bash juan
sudo passwd juan
sudo groupadd proyecto
sudo usermod -aG proyecto sysadmin
sudo usermod -aG proyecto juan

## Árbol de directorios

sudo mkdir -p /srv/proyecto/{publico,privado,docs,logs,respaldos}
sudo chown -R sysadmin:proyecto /srv/proyecto
sudo chmod -R 2770 /srv/proyecto
sudo chmod 775 /srv/proyecto/publico
sudo chmod 770 /srv/proyecto/privado
sudo chmod 700 /srv/proyecto/logs

## Cuotas

# Editar /etc/fstab y añadir usrquota,grpquota a la línea del root
sudo mount -o remount /
sudo quotacheck -cum /
sudo quotaon /
sudo setquota -u juan 100000 120000 10000 12000 /

## Samba

sudo apt install -y samba smbclient cifs-utils
sudo nano /etc/samba/smb.conf   # pegar el fragmento de config/smb.conf.example
sudo smbpasswd -a juan
sudo smbpasswd -a sysadmin
sudo systemctl restart smbd
smbclient -L localhost -U juan

## Apache

sudo apt install -y apache2
sudo mkdir -p /var/www/proyecto
echo "<h1>Servidor del Proyecto de Redes</h1>" | sudo tee /var/www/proyecto/index.html
sudo nano /etc/apache2/sites-available/proyecto.conf   # pegar config/apache-proyecto.conf.example
sudo a2ensite proyecto.conf
sudo systemctl reload apache2

## Disco extra

sudo fdisk -l
sudo fdisk /dev/sdb
sudo mkfs.ext4 /dev/sdb1
sudo mkdir /mnt/datos
sudo mount /dev/sdb1 /mnt/datos
echo "/dev/sdb1 /mnt/datos ext4 defaults 0 2" | sudo tee -a /etc/fstab

## Scripts

sudo cp scripts/*.sh /usr/local/bin/
sudo chmod +x /usr/local/bin/*.sh
sudo /usr/local/bin/backup.sh
sudo /usr/local/bin/auditoria.sh
sudo /usr/local/bin/health.sh

## Cron (como root)

crontab -e
# 0 3 * * * /usr/local/bin/backup.sh
# 0 */6 * * * /usr/local/bin/auditoria.sh


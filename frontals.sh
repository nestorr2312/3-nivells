#!/bin/bash
sudo apt update
sudo apt install -y apache2 php libapache2-mod-php php-mysql nfs-common [cite: 64]
sudo a2enmod rewrite [cite: 128]

sudo mkdir -p /var/www/html
sudo mount -t nfs 172.31.30.202:/var/www/html /var/www/html
echo "172.31.30.202:/var/www/html /var/www/html nfs auto,nofail,noatime,nolock,intr,tcp,actimeo=1800 0 0" >> /etc/fstab

cd /tmp && wget https://wordpress.org/latest.tar.gz
tar -xzvf latest.tar.gz
sudo cp -r wordpress/* /var/www/html/ [cite: 193]

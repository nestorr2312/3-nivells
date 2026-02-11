#!/bin/bash
sudo apt update
sudo apt install -y mysql-server

sudo sed -i 's/127.0.0.1/0.0.0.0/' /etc/mysql/mysql.conf.d/mysqld.cnf
sudo systemctl restart mysql

sudo mysql -e "CREATE DATABASE wordpress_db;"
sudo mysql -e "CREATE USER 'nestor'@'%' IDENTIFIED BY 'Jodopa2006';"
sudo mysql -e "GRANT ALL PRIVILEGES ON wordpress_db.* TO 'nestor'@'%';"
sudo mysql -e "FLUSH PRIVILEGES;"

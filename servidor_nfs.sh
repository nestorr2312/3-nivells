#!/bin/bash
sudo apt update
sudo apt install -y nfs-kernel-server
sudo mkdir -p /var/www/html [cite: 55]
sudo chown -R nobody:nogroup /var/www/html [cite: 56]

echo "/var/www/html 54.242.106.182(rw,sync,no_root_squash,no_subtree_check)" >> /etc/exports
echo "/var/www/html 54.90.248.179(rw,sync,no_root_squash,no_subtree_check)" >> /etc/exports
sudo exportfs -a [cite: 59]
sudo systemctl restart nfs-kernel-server [cite: 61]

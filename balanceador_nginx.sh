#!/bin/bash
sudo apt update
sudo apt install -y nginx certbot python3-certbot-nginx [cite: 26]

cat <<EOF > /etc/nginx/sites-available/wordpress
upstream backend_cluster {
    server 54.242.106.182;
    server 54.90.248.179;
}
server {
    listen 80;
    server_name nesagutor.duckdns.org;
    location / {
        proxy_pass http://backend_cluster;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
    }
}
EOF
ln -sf /etc/nginx/sites-available/wordpress /etc/nginx/sites-enabled/ [cite: 19]
rm -f /etc/nginx/sites-enabled/default [cite: 20]
systemctl restart nginx [cite: 25]

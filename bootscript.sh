#!/bin/sh

#3xui
printf 'y\n8888\n' | bash -c "$(curl -Ls https://raw.githubusercontent.com/mhsanaei/3x-ui/master/install.sh)" 

#nginxui
apt install -y nginx
bash -c "$(curl -L https://cloud.nginxui.com/install.sh)" @ install -r https://cloud.nginxui.com/

#Cloudreve
wget https://github.com/cloudreve/cloudreve/releases/download/4.8.0/cloudreve_4.8.0_linux_amd64.tar.gz
mkdir -p /usr/local/cloudreve/data/
tar -zxvf cloudreve_4.8.0_linux_amd64.tar.gz -C /usr/local/cloudreve

wget https://github.com/Robertzi/server/raw/refs/heads/main/cloudreve/cloudreve.service -P /etc/systemd/system/

wget https://github.com/Robertzi/server/raw/refs/heads/main/cloudreve/conf.ini -P /usr/local/cloudreve/data

systemctl daemon-reload
systemctl enable cloudreve
systemctl start cloudreve

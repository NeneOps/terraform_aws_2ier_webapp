#!/bin/bash

sudo yum update -y
sudo groupadd docker
sudo useradd John -G docker
sudo yum install git wget unzip httpd -y
sudo systemctl start httpd
sudo systemctl enable httpd
cd /opt
sudo wget https://github.com/kserge2001/web-consulting/archive/refs/heads/dev.zip
sudo unzip dev.zip
sudo cp -r /opt/web-consulting-dev/* /var/www/html


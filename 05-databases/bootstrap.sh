#!/bin/bash

server=$1
env=$2

dnf install ansible -y
ansible-pull -U https://github.com/Gyeshwanth/ansible-roboshop-roles--terraform.git -e server=$server -e env=$env main.yaml



# even we can use this also
##!/bin/bash
#
#server=$1
#dnf install ansible -y
#mkdir -p /var/log/roboshop/ansible.log
#chown -R ec2-user:ec2-user /var/log/roboshop/ansible.log
#chmod 755 -R /var/log/roboshop/ansible.log
#touch /var/log/roboshop/ansible.log
#
#cd /home/ec2-user
#git clone https://github.com/Gyeshwanth/ansible-roboshop-roles--terraform.git
#cd ansible-roboshop-roles--terraform
#git pull
#
#ansible-playbook -e server=$server main.yaml
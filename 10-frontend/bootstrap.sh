#!/bin/bash

server=$1
env=$2
dnf install ansible -y

ansible-pull -U https://github.com/Gyeshwanth/ansible-roboshop-roles--terraform.git -e server=$server -e env=$env main.yaml

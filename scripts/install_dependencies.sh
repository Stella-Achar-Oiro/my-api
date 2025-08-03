#!/bin/bash
yum update -y
yum install -y python3 python3-pip nginx

# Install CodeDeploy agent
yum install -y ruby wget
cd /home/ec2-user
wget https://aws-codedeploy-us-east-1.s3.us-east-1.amazonaws.com/latest/install
chmod +x ./install
./install auto

# Install Python dependencies
cd /var/www/api
pip3 install -r requirements.txt
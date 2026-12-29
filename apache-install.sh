#! /bin/bash
sudo -i
yum update -y
yum install nginx -y
systemctl start nginx   
echo "<h1>Welcome to StackSimplify ! AWS Infra created using Terraform in ap-southeast-2 Region</h1>" | sudo tee /usr/share/nginx/html

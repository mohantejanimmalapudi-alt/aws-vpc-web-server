#!/bin/bash
dnf install -y httpd
echo "<h1>Hello! Welcome to Mohan's first AWS server</h1>" > /var/www/html/index.html
systemctl enable --now httpd

#!/bin/bash

# Update the package index
echo "Updating package lists..."
sudo apt update -y

# Install Nginx web server
echo "Installing Nginx..."
sudo apt install nginx -y

# Adjust the firewall to allow Nginx Full (HTTP & HTTPS) traffic
echo "Configuring firewall..."
sudo ufw allow 'Nginx Full'
sudo ufw enable -y # Enable UFW if not already active
sudo ufw status

# Create a simple "Hello World" index.html file
echo "Creating a simple index.html page..."
echo '<!DOCTYPE html>
<html>
<head>
<title>Hello World</title>
</head>
<body>
<h1>Hello, Nginx on Ubuntu!</h1>
<p>This page was deployed by a script.</p>
</body>
</html>' | sudo tee /var/www/html/index.html > /dev/null

# Restart Nginx to ensure all changes are applied
echo "Restarting Nginx service..."
sudo systemctl restart nginx

# Check Nginx status
echo "Checking Nginx status:"
sudo systemctl status nginx --no-pager

echo "Nginx setup is complete. You can access your server's IP address in a web browser."

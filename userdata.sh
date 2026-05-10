#!/bin/bash
apt update -y
apt install -y apache2

# Start and enable Apache
systemctl start apache2
systemctl enable apache2

# Create a simple HTML file
cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
    <title>Terraform Project</title>
    <style>
        body { background-color: #333; color: white; text-align: center; font-family: Arial; }
    </style>
</head>
<body>
    <h1>Deployed via Terraform!</h1>
    <p>This infrastructure was created automatically by  Abhishek Veeramalla's tutorial.</p>
</body>
</html>
EOF
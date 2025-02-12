#!/bin/bash
# Update packages and install Apache
yum update -y
yum install -y httpd

# Start Apache and enable it on boot
systemctl start httpd
systemctl enable httpd

# Create a basic index.html file
cat <<EOF > /var/www/html/index.html
<html>
<head>
    <title>Welcome to Akshay's Web Server</title>
</head>
<body>
    <h1>Deployed via Terraform ASG! --> $(hostname -f)</h1>
    <p>Instance ID: $(curl -s http://169.254.169.254/latest/meta-data/instance-id)</p>
    <p>Private IP: $(curl -s http://169.254.169.254/latest/meta-data/local-ipv4)</p>
</body>
</html>
EOF

# Restart Apache to load new content
systemctl restart httpd
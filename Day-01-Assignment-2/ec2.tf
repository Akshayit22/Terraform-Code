resource "aws_instance" "web_server" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public_subnet.id
  vpc_security_group_ids      = [aws_security_group.web_sg.id]
  associate_public_ip_address = true
  key_name                    = var.key_name

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install -y httpd
              systemctl start httpd
              systemctl enable httpd
              echo "<h1>Welcome to My Terraform Web Server - AKT</h1>" > /var/www/html/index.html
              EOF

  tags = {
    Name = "MyTerraformEC2-AKT"
  }

  lifecycle {
    ignore_changes = [ tags, tags_all ]
  }
}
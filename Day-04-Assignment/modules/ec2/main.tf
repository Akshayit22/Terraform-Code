data "aws_ami" "amazon_linux_2023" {
  most_recent = true

  filter {
    name   = "name"
    values = ["al2023-ami-*-kernel-6.1-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "owner-id"
    values = ["137112412989"] # Official AWS Owner ID for Amazon Linux AMIs
  }
}

resource "aws_instance" "web" {
  count           = var.instance_count
  ami             = data.aws_ami.amazon_linux_2023.id
  instance_type   = var.instance_type
  subnet_id       = var.subnet_id
  key_name        = var.key_name
  security_groups = [var.security_group]

  tags = {
    Name        = var.instance_name
    Environment = "training"
  }

  lifecycle {
    ignore_changes = [tags]
  }

  provisioner "file" {
    source      = "${path.module}/mysql-connection.php"
    destination = "/var/www/html/mysql-connection.php"

    connection {
      type        = "ssh"
      user        = "ec2-user"
      private_key = file("${path.module}/${var.private_key_path}")
      host        = self.public_ip
    }
  }

  provisioner "remote-exec" {
    inline = [
      "sudo yum install -y httpd php mariadb105",
      "sudo dnf install -y mariadb105-server",
      "sudo systemctl start httpd",
      "sudo systemctl enable httpd",
      "sudo systemctl start mariadb",
      "sudo systemctl enable mariadb"
    ]

    connection {
      type        = "ssh"
      user        = "ec2-user"
      private_key = file("${path.module}/${var.private_key_path}")
      host        = self.public_ip
    }
  }
}

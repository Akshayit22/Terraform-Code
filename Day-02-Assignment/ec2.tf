
# Fetch latest Amazon Linux 2023 AMI (64-bit x86)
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



resource "aws_launch_template" "ec2_template" {
  name          = "web-server-template-${var.owner}"
  image_id      = data.aws_ami.amazon_linux_2023.id # Fetch dynamically
  instance_type = var.instance_type
  key_name      = var.key_name
  user_data     = filebase64("${path.module}/userdata.sh")

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.ec2_sg.id]
  }

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name  = "web-server-${var.owner}"
      Owner = var.owner
    }
  }

  lifecycle {
    ignore_changes = [tags, tags_all]
  }
}
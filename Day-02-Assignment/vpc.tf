resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr

  lifecycle {
    ignore_changes = [tags]
  }

  tags = {
    Name = "ak-cft-VPC"
  }
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  lifecycle {
    ignore_changes = [tags]
  }

  tags = {
    Name = "igw-${var.owner}"
  }
}
resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr

  tags = {
    Name = "ak-cft-VPC"
  }

  lifecycle {
    ignore_changes = [tags]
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

  lifecycle {
    ignore_changes = [tags]
  }
}
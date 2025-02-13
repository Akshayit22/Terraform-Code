resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr

  tags = {
    Name        = "Vpc-akshay"
    Environment = "training"
  }

  lifecycle {
    ignore_changes = [tags]
  }
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name        = "ig-akshay"
    Environment = "training"
  }

  lifecycle {
    ignore_changes = [tags]
  }
}

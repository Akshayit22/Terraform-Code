
resource "aws_db_subnet_group" "db_subnet_group" {
  name       = "db-subnet-group"
  subnet_ids = var.private_subnet_id

  tags = {
    Name        = "rds-subnet-group"
    Environment = "training"
  }

  lifecycle {
    ignore_changes = [tags]
  }
}


resource "aws_db_instance" "mysql" {
  identifier             = var.cluster_name
  engine                 = var.db_engine
  instance_class         = var.db_instance_class
  allocated_storage      = 20
  db_name                = var.db_name
  username               = var.db_username
  password               = var.db_password
  publicly_accessible    = false
  skip_final_snapshot    = true
  db_subnet_group_name   = aws_db_subnet_group.db_subnet_group.name
  vpc_security_group_ids = [var.db_security_group]

  tags = {
    Name        = "rds-mysql"
    Environment = "training"
  }

  lifecycle {
    ignore_changes = [tags]
  }
}

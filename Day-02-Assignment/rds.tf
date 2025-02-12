resource "aws_db_subnet_group" "db_subnet_group" {
  name       = "db-subnet-group-${var.owner}"
  subnet_ids = aws_subnet.private[*].id
  lifecycle {
    ignore_changes = [tags]
  }
}


resource "aws_db_instance" "mysql" {
  identifier             = "mysql-rds-${var.owner}"
  engine                 = "mysql"
  instance_class         = var.db_instance_class
  allocated_storage      = 20
  db_name                = var.db_name
  username               = var.db_username
  password               = var.db_password
  publicly_accessible    = false
  skip_final_snapshot    = true
  db_subnet_group_name   = aws_db_subnet_group.db_subnet_group.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]

  lifecycle {
    ignore_changes = [tags]
  }
}


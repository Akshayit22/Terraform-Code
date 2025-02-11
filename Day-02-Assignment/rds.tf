resource "aws_db_subnet_group" "db_subnet_group" {
  name       = "db-subnet-group-${var.owner}"
  subnet_ids = aws_subnet.private[*].id
}


resource "aws_db_instance" "mysql" {
  identifier             = "rds-${var.owner}"
  engine                 = "mysql"
  instance_class         = var.db_instance_class
  allocated_storage      = 20
  db_name                = var.db_name
  username               = var.db_username
  password               = var.db_password
  publicly_accessible    = false
  vpc_security_group_ids = [aws_security_group.rds_sg.id]
  db_subnet_group_name   = aws_db_subnet_group.db_subnet_group.name
  skip_final_snapshot    = true
}



variable "db_username" {
  #   default = "admin"
}

variable "db_password" {
  #   default = "SuperSecurePassword!"
  sensitive = true
}

variable "db_instance_class" {
  #   default = "db.t3.micro"
}

variable "db_name" {
  #   default = "mydatabase"
}

variable "cluster_name" {
  # default = "akshay-mysql-db"
}

variable "db_engine" {
  #default = "mysql"
}

variable "db_security_group" {

}

# variable "db_subnet_name" {

# }

variable "private_subnet_id" {

}
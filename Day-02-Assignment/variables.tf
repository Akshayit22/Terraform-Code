variable "aws_region" {
  default = "us-west-2"
}

variable "owner" {
  default = "akshay"
}

variable "instance_type" {
  default = "t2.micro"
}

variable "db_username" {
  default = "admin"
}

variable "db_password" {
  default = "SuperSecurePassword!"
  sensitive = true
}

variable "db_instance_class" {
  default = "db.t3.micro"
}

variable "db_name" {
  default = "mydatabase"
}

variable "key_name" {
  description = "EC2 Key Pair"
  default     = "akshay-devops"
}

variable "my_ip" {
  description = "Your public IP for SSH access"
  default     = "122.164.80.74/32"
}

# ---


variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.3.0/24", "10.0.4.0/24"]
}




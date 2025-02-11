variable "region" {
  description = "AWS Region"
  default     = "us-east-1"
}

variable "vpc_name" {
  description = "Name of the VPC"
  default     = "akshay-terraform-vpc"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  description = "CIDR block for public subnet"
  default     = "10.0.1.0/24"
}

variable "availability_zone" {
  description = "AWS Availability Zone"
  default     = "us-east-1a"
}

variable "instance_type" {
  description = "Instance type for EC2"
  default     = "t2.micro"
}

variable "ami_id" {
  description = "AMI ID for EC2"
  default     = "ami-085ad6ae776d8f09c"
}

variable "key_name" {
  description = "SSH Key Pair"
  default     = "akshay-dev-use1"
}

variable "my_ip" {
  description = "Your public IP for SSH access"
  default     = "122.164.80.74/32"
}
terraform {
  required_version = ">= 1.6.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

provider "aws" {
    alias = "Oregon"
  region = "us-weat-2"
}

provider "aws" {
    alias = "Mumbai"
  region = "ap-south-1"
}

/*
# EC2 instance
resource "aws_instance" "myec2fromterraform" {
  ami             = "ami-085ad6ae776d8f09c"
  instance_type   = "t2.micro"
  subnet_id       = "subnet-00554edb39fb24cdb"
  security_groups = ["sg-04f1356166fb0b127"]
  
  key_name        = "akshay-dev-use1"
  associate_public_ip_address = true

  tags = {
    Name = "MyTerraformEC2-AKT"
  }
}
*/

resource "aws_iam_user" "demouser" {
  name = "terraform-user"
}

resource "time_sleep" "wait_150_seconds" {
  create_duration = "151s"
}
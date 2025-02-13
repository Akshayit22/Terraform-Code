terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.86.1"
    }
  }
}

provider "aws" {
  region = "us-west-2"
}

provider "aws" {
  alias  = "NVirginia"
  region = "us-east-1"
}

provider "aws" {
  alias  = "Mumbai"
  region = "ap-south-1"
}

/*
# for Create resources (like EC2 instances and S3 buckets) across multiple  AWS regions.

resource "aws_instance" "web" {
  provider      = aws.Mumbai 
  ami           = "ami-0abcdef1234567890"  
  instance_type = "t2.micro"

  tags = {
    Name = "Mumbai-region"
  }
}

resource "aws_instance" "web1" {
  provider      = aws.NVirginia 
  ami           = "ami-0abcdef1234567890"  
  instance_type = "t2.micro"

  tags = {
    Name = "NVirginia-region"
  }
}

resource "aws_s3_bucket" "my_bucket" {
  provider = aws.Mumbai  
  bucket   = "my-multi-region-bucket-12345"  
  acl      = "private"
  
  tags = {
    Name = "Mumbai-S3-ap"
  }
}
*/
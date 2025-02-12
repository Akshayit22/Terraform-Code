terraform {
  backend "s3" {
    bucket         = "akshay-s3-bucket-terraform"
    key            = "Day-04-Assignment/terraform2.tfstate"
    region         = "us-east-1"
    dynamodb_table = "akshay-terraform-state-locking"
  }
}
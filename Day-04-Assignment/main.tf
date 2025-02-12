

module "vpc" {
  source              = "./modules/vpc"
  vpc_cidr            = "10.0.0.0/16"
  vpc_name            = "training-vpc"
  public_subnet_cidrs = ["10.0.1.0/24", "10.0.2.0/24"]
  availability_zones  = ["us-east-1a", "us-east-1b"]
}

module "ec2" {
  source           = "./modules/ec2"
  instance_name    = "Apache2-Instance"
  instance_type    = "t2.micro"
  instance_count   = 1
  key_name         = "my-key"
  security_group   = "sg-xxxxxxxx"
  subnet_id        = module.vpc.public_subnet_ids[0]
  private_key_path = "~/.ssh/my-key.pem"
}
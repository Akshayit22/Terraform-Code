

module "vpc" {
  source               = "./modules/vpc"
  vpc_cidr             = "10.0.0.0/16"
  vpc_name             = "training-vpc"
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]
}

module "security_group" {
  source = "./modules/security_groups"
  vpc_id = module.vpc.vpc_id
}

module "ec2" {
  source           = "./modules/ec2"
  instance_name    = "Apache2-Instance"
  instance_type    = "t2.micro"
  instance_count   = 1
  key_name         = "akshay-devops"
  security_group   = module.security_group.ec2_sg_id
  subnet_id        = module.vpc.public_subnet_ids[0]
  private_key_path = "akshay-devops.pem"
}


module "rds" {
  source            = "./modules/rds"
  db_username       = "admin"
  db_password       = "SuperSecurePassword!"
  db_instance_class = "db.t3.micro"
  db_name           = "mydatabase"
  cluster_name      = "akshay-mysql-db"
  db_engine         = "mysql"
  private_subnet_id = module.vpc.private_subnet_ids
  db_security_group = module.security_group.db_sg_id
}
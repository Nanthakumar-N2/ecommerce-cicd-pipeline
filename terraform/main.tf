# Main Terraform Configuration
# This file orchestrates all modules

# Get latest Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# VPC Module - Creates networking infrastructure
module "vpc" {
  source = "./modules/vpc"

  environment        = var.environment
  vpc_cidr           = var.vpc_cidr
  availability_zones = var.availability_zones
  enable_nat_gateway = var.enable_nat_gateway
}

# S3 Module - Creates storage buckets
module "s3" {
  source = "./modules/s3"

  environment = var.environment
}

# EC2 Module - Creates compute resources
module "ec2" {
  source = "./modules/ec2"

  environment        = var.environment
  vpc_id             = module.vpc.vpc_id
  vpc_cidr           = module.vpc.vpc_cidr
  public_subnet_ids  = module.vpc.public_subnet_ids
  ami_id             = var.ami_id != "" ? var.ami_id : data.aws_ami.amazon_linux_2023.id
  key_name           = var.key_pair_name
  app_instance_count = var.app_instance_count
  enable_alb         = var.enable_alb

  # Database connection info (passed to app servers)
  db_host     = module.rds.db_address
  db_name     = var.db_name
  db_user     = var.db_username
  db_password = var.db_password

  depends_on = [module.vpc]
}

# RDS Module - Creates database
module "rds" {
  source = "./modules/rds"

  environment             = var.environment
  vpc_id                  = module.vpc.vpc_id
  db_subnet_group_name    = module.vpc.db_subnet_group_name
  app_security_group_id   = module.ec2.app_security_group_id
  db_name                 = var.db_name
  db_username             = var.db_username
  db_password             = var.db_password
  db_instance_class       = var.db_instance_class
  backup_retention_period = var.backup_retention_period

  depends_on = [module.vpc, module.ec2]
}

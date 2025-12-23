# Test Environment Configuration

environment = "test"
aws_region  = "us-east-1"

# VPC Configuration
vpc_cidr           = "10.0.0.0/16"
availability_zones = ["us-east-1a", "us-east-1b"]
enable_nat_gateway = false # Save costs for testing

# EC2 Configuration
app_instance_count = 2
enable_alb         = true # Set to false to save $16/month
key_pair_name      = "ecommerce-key"

# RDS Configuration
db_name                 = "ecommerce"
db_username             = "admin"
db_password             = "TestPassword123!" # Change this!
db_instance_class       = "db.t3.micro"
backup_retention_period = 0 # No backups for testing

# Monitoring
enable_detailed_monitoring = false

# Tags
additional_tags = {
  CostCenter = "DevOps-Learning"
  Purpose    = "CI-CD-Pipeline-Demo"
}

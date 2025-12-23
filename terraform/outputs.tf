# VPC Outputs
output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.vpc.private_subnet_ids
}

# EC2 Outputs
output "jenkins_public_ip" {
  description = "Jenkins server public IP"
  value       = module.ec2.jenkins_public_ip
}

output "jenkins_url" {
  description = "Jenkins URL"
  value       = "http://${module.ec2.jenkins_public_ip}:8080"
}

output "app_server_public_ips" {
  description = "Application server public IPs"
  value       = module.ec2.app_server_public_ips
}

output "monitoring_public_ip" {
  description = "Monitoring server public IP"
  value       = module.ec2.monitoring_public_ip
}

output "grafana_url" {
  description = "Grafana dashboard URL"
  value       = "http://${module.ec2.monitoring_public_ip}:3000"
}

output "prometheus_url" {
  description = "Prometheus URL"
  value       = "http://${module.ec2.monitoring_public_ip}:9090"
}

output "alb_dns_name" {
  description = "Application Load Balancer DNS name"
  value       = var.enable_alb ? module.ec2.alb_dns_name : "ALB not enabled"
}

output "application_url" {
  description = "Application URL"
  value       = var.enable_alb ? "http://${module.ec2.alb_dns_name}" : "http://${module.ec2.app_server_public_ips[0]}"
}

# RDS Outputs
output "db_endpoint" {
  description = "RDS endpoint"
  value       = module.rds.db_endpoint
  sensitive   = true
}

output "db_address" {
  description = "RDS address"
  value       = module.rds.db_address
}

output "db_name" {
  description = "Database name"
  value       = module.rds.db_name
}

# S3 Outputs
output "artifacts_bucket_name" {
  description = "Artifacts S3 bucket name"
  value       = module.s3.artifacts_bucket_name
}

output "terraform_state_bucket_name" {
  description = "Terraform state S3 bucket name"
  value       = module.s3.terraform_state_bucket_name
}

# SSH Connection Commands
output "ssh_jenkins" {
  description = "SSH command for Jenkins server"
  value       = "ssh -i ~/.ssh/${var.key_pair_name}.pem ec2-user@${module.ec2.jenkins_public_ip}"
}

output "ssh_app_server_1" {
  description = "SSH command for App Server 1"
  value       = "ssh -i ~/.ssh/${var.key_pair_name}.pem ec2-user@${module.ec2.app_server_public_ips[0]}"
}

output "ssh_monitoring" {
  description = "SSH command for Monitoring server"
  value       = "ssh -i ~/.ssh/${var.key_pair_name}.pem ec2-user@${module.ec2.monitoring_public_ip}"
}

# Summary
output "deployment_summary" {
  description = "Deployment summary"
  value = {
    environment    = var.environment
    region         = var.aws_region
    vpc_id         = module.vpc.vpc_id
    jenkins_url    = "http://${module.ec2.jenkins_public_ip}:8080"
    grafana_url    = "http://${module.ec2.monitoring_public_ip}:3000"
    app_url        = var.enable_alb ? "http://${module.ec2.alb_dns_name}" : "http://${module.ec2.app_server_public_ips[0]}"
    estimated_cost = var.enable_alb ? "$16-20/month" : "$2-5/month"
  }
}

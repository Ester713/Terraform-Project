# Region
region = "us-east-1"

# Environment
environment = "dev"

# Project
project = "resume-portal"

# VPC
vpc_cidr = "10.0.0.0/16"

# Public Subnets
public_subnet_1_cidr = "10.0.1.0/24"
public_subnet_2_cidr = "10.0.2.0/24"

# Private Subnets - EC2
private_subnet_1_cidr = "10.0.3.0/24"
private_subnet_2_cidr = "10.0.4.0/24"

# Private Subnets - RDS
private_subnet_3_cidr = "10.0.5.0/24"
private_subnet_4_cidr = "10.0.6.0/24"

# Availability Zones
az_1 = "us-east-1a"
az_2 = "us-east-1b"

# RDS
rds_instance_class      = "db.t3.medium"
rds_allocated_storage   = 20
rds_multi_az            = true
rds_deletion_protection = true
db_name                 = "resumeportal"
db_username             = "rpadmin"
db_password             = "YourStrongPassword123!"

# SNS
alert_email = "kleenitfacmgt@gmail.com"

# SES
ses_domain       = "kleenitmaids.com"
ses_sender_email = "noreply@kleenitmaids.com"
route53_zone_id  = "Z01419701HPXEPINXLN2X"

# Compute
instance_type       = "t3.medium"
acm_certificate_arn = "arn:aws:acm:us-east-1:964775859386:certificate/ff8b176b-1931-48a4-8aeb-4ae5f6c78f25"
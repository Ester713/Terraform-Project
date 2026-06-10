# Region
variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

# Environment
variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

# Project
variable "project" {
  description = "Project name"
  type        = string
  default     = "resume-portal"
}

# VPC
variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

# Public Subnets
variable "public_subnet_1_cidr" {
  description = "Public Subnet 1 CIDR block"
  type        = string
  default     = "10.0.1.0/24"
}

variable "public_subnet_2_cidr" {
  description = "Public Subnet 2 CIDR block"
  type        = string
  default     = "10.0.2.0/24"
}

# Private Subnets - EC2
variable "private_subnet_1_cidr" {
  description = "Private Subnet 1 CIDR block - EC2"
  type        = string
  default     = "10.0.3.0/24"
}

variable "private_subnet_2_cidr" {
  description = "Private Subnet 2 CIDR block - EC2"
  type        = string
  default     = "10.0.4.0/24"
}

# Private Subnets - RDS
variable "private_subnet_3_cidr" {
  description = "Private Subnet 3 CIDR block - RDS"
  type        = string
  default     = "10.0.5.0/24"
}

variable "private_subnet_4_cidr" {
  description = "Private Subnet 4 CIDR block - RDS"
  type        = string
  default     = "10.0.6.0/24"
}

# Availability Zones
variable "az_1" {
  description = "Availability Zone 1"
  type        = string
  default     = "us-east-1a"
}

variable "az_2" {
  description = "Availability Zone 2"
  type        = string
  default     = "us-east-1b"
}

# RDS Variables
variable "rds_instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.medium"
}

variable "rds_allocated_storage" {
  description = "RDS allocated storage in GB"
  type        = number
  default     = 20
}

variable "rds_multi_az" {
  description = "Enable Multi-AZ for RDS"
  type        = bool
  default     = true
}

variable "rds_deletion_protection" {
  description = "Enable deletion protection for RDS"
  type        = bool
  default     = true
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "resumeportal"
}

variable "db_username" {
  description = "Database master username"
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "Database master password"
  type        = string
  sensitive   = true
}

# SNS Variables
variable "alert_email" {
  description = "Email address for alerts"
  type        = string
  default     = "kleenitfacmgt@gmail.com"
}

# SES Variables
variable "ses_domain" {
  description = "Domain for SES email sending"
  type        = string
  default     = "kleenitmaids.com"
}

variable "ses_sender_email" {
  description = "Sender email address for SES"
  type        = string
  default     = "noreply@kleenitmaids.com"
}

variable "route53_zone_id" {
  description = "Route53 Hosted Zone ID"
  type        = string
  default     = "Z01419701HPXEPINXLN2X"
}

# Compute Variables
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.medium"
}

variable "acm_certificate_arn" {
  description = "ACM Certificate ARN for HTTPS"
  type        = string
  default     = "arn:aws:acm:us-east-1:964775859386:certificate/ff8b176b-1931-48a4-8aeb-4ae5f6c78f25"
}
# RDS Subnet Group
resource "aws_db_subnet_group" "main" {
  name        = "${var.project}-${var.environment}-rds-subnet-group"
  description = "RDS subnet group for ${var.project} ${var.environment}"
  subnet_ids  = [
    aws_subnet.private_subnet_3.id,
    aws_subnet.private_subnet_4.id
  ]

  tags = {
    Name = "${var.project}-${var.environment}-rds-subnet-group"
  }
}

# RDS Parameter Group
resource "aws_db_parameter_group" "main" {
  name        = "${var.project}-${var.environment}-rds-pg"
  family      = "postgres15"
  description = "RDS parameter group for ${var.project} ${var.environment}"

  parameter {
    name  = "log_connections"
    value = "1"
  }

  parameter {
    name  = "log_disconnections"
    value = "1"
  }

  parameter {
    name  = "log_duration"
    value = "1"
  }

  tags = {
    Name = "${var.project}-${var.environment}-rds-pg"
  }
}

# RDS PostgreSQL Instance
resource "aws_db_instance" "main" {
  identifier        = "${var.project}-${var.environment}-rds"
  engine            = "postgres"
  engine_version    = "15.12"
  instance_class    = var.rds_instance_class
  allocated_storage = var.rds_allocated_storage
  storage_type      = "gp3"

  # Database credentials
  db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  # Network
  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.rds.id]
  publicly_accessible    = false
  port                   = 5432

  # Encryption
  storage_encrypted = true
  kms_key_id        = aws_kms_key.rds.arn

  # High availability
  multi_az = var.rds_multi_az

  # Backup
  backup_retention_period   = 7
  backup_window             = "03:00-04:00"
  maintenance_window        = "Mon:04:00-Mon:05:00"
  delete_automated_backups  = false

  # Parameter group
  parameter_group_name = aws_db_parameter_group.main.name

  # Performance insights
  performance_insights_enabled          = true
  performance_insights_retention_period = 7
  performance_insights_kms_key_id       = aws_kms_key.rds.arn

  # Enhanced monitoring
  monitoring_interval = 60
  monitoring_role_arn = aws_iam_role.rds_monitoring.arn

  # Deletion protection
  deletion_protection = var.rds_deletion_protection
  skip_final_snapshot       = true
  final_snapshot_identifier = "${var.project}-${var.environment}-final-snapshot"

  tags = {
    Name = "${var.project}-${var.environment}-rds"
  }
}

# IAM Role for RDS Enhanced Monitoring
resource "aws_iam_role" "rds_monitoring" {
  name = "${var.project}-${var.environment}-rds-monitoring-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "monitoring.rds.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Name = "${var.project}-${var.environment}-rds-monitoring-role"
  }
}

# Attach AWS managed policy for RDS monitoring
resource "aws_iam_role_policy_attachment" "rds_monitoring" {
  role       = aws_iam_role.rds_monitoring.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonRDSEnhancedMonitoringRole"
}


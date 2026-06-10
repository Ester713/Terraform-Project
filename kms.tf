# Data source to get current account ID dynamically
data "aws_caller_identity" "current" {}

# S3 KMS Key
resource "aws_kms_key" "s3" {
  description              = "Encrypts resumes in the S3 bucket - PII data"
  key_usage                = "ENCRYPT_DECRYPT"
  customer_master_key_spec = "SYMMETRIC_DEFAULT"
  multi_region             = false
  enable_key_rotation      = true
  rotation_period_in_days  = 90
  deletion_window_in_days  = 7

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "EnableRootAccess"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::964775859386:root"
        }
        Action   = "kms:*"
        Resource = "*"
      },
      {
        Sid    = "KeyAdministrators"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::964775859386:root"
        }
        Action = [
          "kms:Create*",
          "kms:Describe*",
          "kms:Enable*",
          "kms:List*",
          "kms:Put*",
          "kms:Update*",
          "kms:Revoke*",
          "kms:Disable*",
          "kms:Get*",
          "kms:Delete*",
          "kms:ScheduleKeyDeletion",
          "kms:CancelKeyDeletion"
        ]
        Resource = "*"
      }
    ]
  })

  tags = {
    Name = "${var.project}-${var.environment}-s3-kms-key"
  }
}

resource "aws_kms_alias" "s3" {
  name          = "alias/${var.project}-${var.environment}-s3-key"
  target_key_id = aws_kms_key.s3.key_id
}

# RDS KMS Key
resource "aws_kms_key" "rds" {
  description              = "Encrypts the RDS PostgreSQL database"
  key_usage                = "ENCRYPT_DECRYPT"
  customer_master_key_spec = "SYMMETRIC_DEFAULT"
  multi_region             = false
  enable_key_rotation      = true
  rotation_period_in_days  = 90
  deletion_window_in_days  = 7

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "EnableRootAccess"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::964775859386:root"
        }
        Action   = "kms:*"
        Resource = "*"
      },
      {
        Sid    = "KeyAdministrators"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::964775859386:root"
        }
        Action = [
          "kms:Create*",
          "kms:Describe*",
          "kms:Enable*",
          "kms:List*",
          "kms:Put*",
          "kms:Update*",
          "kms:Revoke*",
          "kms:Disable*",
          "kms:Get*",
          "kms:Delete*",
          "kms:ScheduleKeyDeletion",
          "kms:CancelKeyDeletion"
        ]
        Resource = "*"
      }
    ]
  })

  tags = {
    Name = "${var.project}-${var.environment}-rds-kms-key"
  }
}

resource "aws_kms_alias" "rds" {
  name          = "alias/${var.project}-${var.environment}-rds-key"
  target_key_id = aws_kms_key.rds.key_id
}

# Secrets Manager KMS Key
resource "aws_kms_key" "secrets" {
  description              = "Encrypts credentials in Secrets Manager"
  key_usage                = "ENCRYPT_DECRYPT"
  customer_master_key_spec = "SYMMETRIC_DEFAULT"
  multi_region             = false
  enable_key_rotation      = true
  rotation_period_in_days  = 90
  deletion_window_in_days  = 7

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "EnableRootAccess"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::964775859386:root"
        }
        Action   = "kms:*"
        Resource = "*"
      },
      {
        Sid    = "KeyAdministrators"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::964775859386:root"
        }
        Action = [
          "kms:Create*",
          "kms:Describe*",
          "kms:Enable*",
          "kms:List*",
          "kms:Put*",
          "kms:Update*",
          "kms:Revoke*",
          "kms:Disable*",
          "kms:Get*",
          "kms:Delete*",
          "kms:ScheduleKeyDeletion",
          "kms:CancelKeyDeletion"
        ]
        Resource = "*"
      },
      {
        Sid    = "AllowSESAccess"
        Effect = "Allow"
        Principal = {
          Service = "ses.amazonaws.com"
        }
        Action = [
          "kms:GenerateDataKey",
          "kms:Decrypt"
        ]
        Resource = "*"
      }
    ]
  })

  tags = {
    Name = "${var.project}-${var.environment}-secrets-kms-key"
  }
}

resource "aws_kms_alias" "secrets" {
  name          = "alias/${var.project}-${var.environment}-secrets-key"
  target_key_id = aws_kms_key.secrets.key_id
}

# Outputs
output "s3_kms_key_arn" {
  description = "KMS Key ARN for S3"
  value       = aws_kms_key.s3.arn
}

output "s3_kms_key_id" {
  description = "KMS Key ID for S3"
  value       = aws_kms_key.s3.key_id
}

output "rds_kms_key_arn" {
  description = "KMS Key ARN for RDS"
  value       = aws_kms_key.rds.arn
}

output "rds_kms_key_id" {
  description = "KMS Key ID for RDS"
  value       = aws_kms_key.rds.key_id
}

output "secrets_kms_key_arn" {
  description = "KMS Key ARN for Secrets Manager"
  value       = aws_kms_key.secrets.arn
}

output "secrets_kms_key_id" {
  description = "KMS Key ID for Secrets Manager"
  value       = aws_kms_key.secrets.key_id
}
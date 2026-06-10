# Frontend S3 Bucket
resource "aws_s3_bucket" "frontend" {
  bucket        = "${var.project}-${var.environment}-frontend"
  force_destroy = true

  tags = {
    Name = "${var.project}-${var.environment}-frontend"
  }
}

# Block all public access - Frontend
resource "aws_s3_bucket_public_access_block" "frontend" {
  bucket                  = aws_s3_bucket.frontend.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Enable versioning - Frontend
resource "aws_s3_bucket_versioning" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Enable encryption - Frontend
# Using AES256 — frontend files are not sensitive
resource "aws_s3_bucket_server_side_encryption_configuration" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Resume S3 Bucket
resource "aws_s3_bucket" "resume" {
  bucket        = "${var.project}-${var.environment}-resume-files"
  force_destroy = true

  tags = {
    Name = "${var.project}-${var.environment}-resume-files"
  }
}

# Block all public access - Resume
resource "aws_s3_bucket_public_access_block" "resume" {
  bucket                  = aws_s3_bucket.resume.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Enable versioning - Resume
resource "aws_s3_bucket_versioning" "resume" {
  bucket = aws_s3_bucket.resume.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Enable encryption - Resume
# Using KMS — resume files contain PII data
resource "aws_s3_bucket_server_side_encryption_configuration" "resume" {
  bucket = aws_s3_bucket.resume.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = aws_kms_key.s3.arn
    }
    bucket_key_enabled = true
  }
}

# Lifecycle policy - Resume bucket only
resource "aws_s3_bucket_lifecycle_configuration" "resume" {
  bucket = aws_s3_bucket.resume.id

  rule {
    id     = "archive-old-resumes"
    status = "Enabled"

    transition {
      days          = 90
      storage_class = "STANDARD_IA"
    }

    transition {
      days          = 365
      storage_class = "GLACIER"
    }
  }
}

# Outputs
output "frontend_bucket_id" {
  description = "Frontend S3 Bucket ID"
  value       = aws_s3_bucket.frontend.id
}

output "frontend_bucket_arn" {
  description = "Frontend S3 Bucket ARN"
  value       = aws_s3_bucket.frontend.arn
}

output "resume_bucket_id" {
  description = "Resume S3 Bucket ID"
  value       = aws_s3_bucket.resume.id
}

output "resume_bucket_arn" {
  description = "Resume S3 Bucket ARN"
  value       = aws_s3_bucket.resume.arn
}

# S3 Bucket Policy — Allow ALB access logs
resource "aws_s3_bucket_policy" "resume" {
  bucket = aws_s3_bucket.resume.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "AllowALBAccessLogs"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::127311923021:root"
        }
        Action   = "s3:PutObject"
        Resource = "${aws_s3_bucket.resume.arn}/alb-logs/*"
      }
    ]
  })
}


# S3 Bucket Policy — Allow ALB access logs
resource "aws_s3_bucket_policy" "alb_logs" {
  bucket = aws_s3_bucket.resume.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "AllowALBAccessLogs"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::127311923021:root"
        }
        Action   = "s3:PutObject"
        Resource = "${aws_s3_bucket.resume.arn}/alb-logs/*"
      }
    ]
  })
}
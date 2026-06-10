# Secrets Manager — Store RDS Credentials
resource "aws_secretsmanager_secret" "rds_credentials" {
  name        = "${var.project}/${var.environment}/rds-credentials"
  description = "RDS PostgreSQL credentials for ${var.project} ${var.environment}"
  kms_key_id  = aws_kms_key.secrets.arn

  tags = {
    Name = "${var.project}-${var.environment}-rds-credentials"
  }
}

resource "aws_secretsmanager_secret_version" "rds_credentials" {
  secret_id = aws_secretsmanager_secret.rds_credentials.id

  secret_string = jsonencode({
    username = var.db_username
    password = var.db_password
    host     = aws_db_instance.main.address
    port     = aws_db_instance.main.port
    dbname   = var.db_name
    engine   = "postgres"
  })
}
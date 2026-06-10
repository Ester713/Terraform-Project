# SNS Topic for Infrastructure Alerts
resource "aws_sns_topic" "alerts" {
  name              = "${var.project}-${var.environment}-alerts"
  kms_master_key_id = aws_kms_key.secrets.arn

  tags = {
    Name = "${var.project}-${var.environment}-alerts"
  }
}

# SNS Topic for Application Alerts
resource "aws_sns_topic" "application" {
  name              = "${var.project}-${var.environment}-application-alerts"
  kms_master_key_id = aws_kms_key.secrets.arn

  tags = {
    Name = "${var.project}-${var.environment}-application-alerts"
  }
}
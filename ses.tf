# SES Domain Identity
resource "aws_ses_domain_identity" "main" {
  domain = var.ses_domain
}

# SES Domain DKIM
resource "aws_ses_domain_dkim" "main" {
  domain = aws_ses_domain_identity.main.domain
}

# SES Domain Mail From
resource "aws_ses_domain_mail_from" "main" {
  domain           = aws_ses_domain_identity.main.domain
  mail_from_domain = "mail.${var.ses_domain}"
}

# SES Email Identity — confirmation sender
resource "aws_ses_email_identity" "sender" {
  email = var.ses_sender_email
}

# SES Configuration Set
resource "aws_ses_configuration_set" "main" {
  name = "${var.project}-${var.environment}-config-set"

  delivery_options {
    tls_policy = "Require"
  }

  reputation_metrics_enabled = true
  sending_enabled            = true
}

# SES Event Destination — send bounces and complaints to SNS
resource "aws_ses_event_destination" "sns" {
  name                   = "${var.project}-${var.environment}-ses-events"
  configuration_set_name = aws_ses_configuration_set.main.name
  enabled                = true

  matching_types = [
    "bounce",
    "complaint",
    "delivery"
  ]

  sns_destination {
    topic_arn = aws_sns_topic.application.arn
  }
}

# Route53 records for SES verification
resource "aws_route53_record" "ses_verification" {
  zone_id = var.route53_zone_id
  name    = "_amazonses.${var.ses_domain}"
  type    = "TXT"
  ttl     = 600
  records = [aws_ses_domain_identity.main.verification_token]
}

# Route53 DKIM records
resource "aws_route53_record" "ses_dkim" {
  count   = 3
  zone_id = var.route53_zone_id
  name    = "${aws_ses_domain_dkim.main.dkim_tokens[count.index]}._domainkey.${var.ses_domain}"
  type    = "CNAME"
  ttl     = 600
  records = ["${aws_ses_domain_dkim.main.dkim_tokens[count.index]}.dkim.amazonses.com"]
}

# Route53 MX record for mail from domain
resource "aws_route53_record" "ses_mail_from_mx" {
  zone_id = var.route53_zone_id
  name    = aws_ses_domain_mail_from.main.mail_from_domain
  type    = "MX"
  ttl     = 600
  records = ["10 feedback-smtp.us-east-1.amazonses.com"]
}

# Route53 SPF record for mail from domain
resource "aws_route53_record" "ses_mail_from_spf" {
  zone_id = var.route53_zone_id
  name    = aws_ses_domain_mail_from.main.mail_from_domain
  type    = "TXT"
  ttl     = 600
  records = ["v=spf1 include:amazonses.com ~all"]
}

# Outputs
output "ses_domain_identity_arn" {
  description = "SES Domain Identity ARN"
  value       = aws_ses_domain_identity.main.arn
}

output "ses_verification_token" {
  description = "SES Domain Verification Token"
  value       = aws_ses_domain_identity.main.verification_token
}

output "ses_dkim_tokens" {
  description = "SES DKIM Tokens"
  value       = aws_ses_domain_dkim.main.dkim_tokens
}

output "ses_configuration_set" {
  description = "SES Configuration Set Name"
  value       = aws_ses_configuration_set.main.name
}
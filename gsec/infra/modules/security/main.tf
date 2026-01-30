
variable "project_name" {}
variable "environment" {}

resource "aws_secretsmanager_secret" "db_password" {
  name = "${var.project_name}-db-password-${var.environment}"
}

resource "aws_secretsmanager_secret_version" "db_password_value" {
  secret_id     = aws_secretsmanager_secret.db_password.id
  secret_string = jsonencode({ password = "CHANGE_ME" })
}

resource "aws_wafv2_web_acl" "waf" {
  name  = "${var.project_name}-waf-${var.environment}"
  scope = "REGIONAL"
  default_action { allow {} }
  rules = [{ name="RateLimit", priority=1, action={block={}}, statement={rate_based_statement={limit=100,aggregate_key_type="IP"}}, visibility_config={cloudwatch_metrics_enabled=true,metric_name="RateLimit",sampled_requests_enabled=true}}]
  visibility_config={cloudwatch_metrics_enabled=true,metric_name="WAF",sampled_requests_enabled=true}
}


variable "project_name" {}
variable "environment" {}

resource "aws_cognito_user_pool" "users" {
  name = "${var.project_name}-users-${var.environment}"

  password_policy {
    minimum_length = 12
    require_uppercase = true
    require_numbers = true
    require_symbols = true
  }
}

resource "aws_cognito_user_pool_client" "app" {
  name = "${var.project_name}-client-${var.environment}"
  user_pool_id = aws_cognito_user_pool.users.id
  generate_secret = false
}

output "user_pool_id" { value = aws_cognito_user_pool.users.id }
output "user_pool_client_id" { value = aws_cognito_user_pool_client.app.id }

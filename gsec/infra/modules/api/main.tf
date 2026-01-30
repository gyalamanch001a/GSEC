
variable "project_name" {}
variable "environment" {}
variable "vault_bucket" {}

resource "aws_iam_role" "lambda_role" {
  name = "${var.project_name}-lambda-role-${var.environment}"
  assume_role_policy = jsonencode({Version="2012-10-17",Statement=[{Effect="Allow",Principal={Service="lambda.amazonaws.com"},Action="sts:AssumeRole"}]})
}

resource "aws_iam_role_policy" "lambda_policy" {
  role = aws_iam_role.lambda_role.id
  policy = jsonencode({
    Version = "2012-10-17",
    Statement=[
      {Effect="Allow",Action=["s3:GetObject","s3:PutObject"],Resource="${var.vault_bucket}/*"},
      {Effect="Allow",Action=["logs:CreateLogGroup","logs:CreateLogStream","logs:PutLogEvents"],Resource="*"}
    ]
  })
}

resource "aws_lambda_function" "api" {
  function_name = "${var.project_name}-api-${var.environment}"
  role = aws_iam_role.lambda_role.arn
  runtime = "python3.11"
  handler = "handler.handler"
  filename = "../../lambda/lambda.zip"
  timeout = 10

  environment { variables = { VAULT_BUCKET = var.vault_bucket } }
}

resource "aws_apigatewayv2_api" "http_api" {
  name = "${var.project_name}-api-${var.environment}"
  protocol_type = "HTTP"
}

resource "aws_apigatewayv2_integration" "lambda" {
  api_id = aws_apigatewayv2_api.http_api.id
  integration_type = "AWS_PROXY"
  integration_uri = aws_lambda_function.api.invoke_arn
}

resource "aws_apigatewayv2_route" "upload" {
  api_id = aws_apigatewayv2_api.http_api.id
  route_key = "POST /vault/upload"
  target = "integrations/${aws_apigatewayv2_integration.lambda.id}"
}

output "api_endpoint" { value = aws_apigatewayv2_api.http_api.api_endpoint }

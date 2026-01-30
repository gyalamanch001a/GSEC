
variable "project_name" {}
variable "environment" {}

resource "aws_s3_bucket" "vaults" {
  bucket = "${var.project_name}-vaults-${var.environment}"

  versioning { enabled = true }

  server_side_encryption_configuration {
    rule { apply_server_side_encryption_by_default { sse_algorithm = "AES256" } }
  }

  lifecycle { prevent_destroy = true }

  tags = { Project = var.project_name, Environment = var.environment }
}

output "vault_bucket" { value = aws_s3_bucket.vaults.bucket }

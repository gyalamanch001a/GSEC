
variable "project_name" {}
variable "environment" {}
variable "vpc_id" {}
variable "subnet_ids" { type = list(string) }

resource "aws_db_subnet_group" "db_subnets" {
  name       = "${var.project_name}-subnet-${var.environment}"
  subnet_ids = var.subnet_ids
}

resource "aws_db_instance" "metadata" {
  identifier        = "${var.project_name}-db-${var.environment}"
  engine            = "postgres"
  instance_class    = "db.t3.micro"
  allocated_storage = 20

  username = "vaultadmin"
  password = "CHANGE_ME"
  db_subnet_group_name = aws_db_subnet_group.db_subnets.name
  skip_final_snapshot  = true
}

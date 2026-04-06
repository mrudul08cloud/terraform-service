variable "environment" {}

locals {
  db_class = {
    dev   = "db.t3.micro"
    stage = "db.t3.small"
    prod  = "db.t3.medium"
  }
}

resource "aws_db_instance" "db" {
  allocated_storage   = 20
  engine              = "mysql"
  instance_class      = local.db_class[var.environment]
  username            = "admin"
  password            = "Password123!"
  skip_final_snapshot = true
}
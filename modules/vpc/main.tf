variable "environment" {}

locals {
  vpc_cidr = {
    dev   = "10.0.0.0/16"
    stage = "10.1.0.0/16"
    prod  = "10.2.0.0/16"
  }
}

resource "aws_vpc" "main" {
  cidr_block = local.vpc_cidr[var.environment]

  tags = {
    Name = "vpc-${var.environment}"
  }
}

output "vpc_id" {
  value = aws_vpc.main.id
}
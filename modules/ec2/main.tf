variable "environment" {}
variable "sg_id" {}

locals {
  instance_type = {
    dev   = "t2.micro"
    stage = "t2.small"
    prod  = "t3.medium"
  }
}

resource "aws_instance" "web" {
  ami                    = "ami-0f5ee92e2d63afc18"
  instance_type          = local.instance_type[var.environment]
  vpc_security_group_ids = [var.sg_id]

  tags = {
    Name = "ec2-${var.environment}"
  }
}
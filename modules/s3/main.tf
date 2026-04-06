variable "environment" {}

resource "aws_s3_bucket" "bucket" {
  bucket = "myapp-${var.environment}-bucket-12345"
}
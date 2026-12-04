
provider "aws" {
  region = "us-east-1"
}

# Get default VPC
data "aws_vpc" "default" {
  default = true
}

resource "aws_s3_bucket" "frontend" {
  bucket = "ajay-angular-frontend-2026-demo"
}


output "frontend_bucket_name" {
  description = "S3 bucket name for Angular deployment"
  value       = aws_s3_bucket.frontend.bucket
}
resource "aws_s3_bucket" "frontend" {
  bucket = "ajay-angular-frontend-2026-demo2"
}

resource "aws_s3_bucket_public_access_block" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}
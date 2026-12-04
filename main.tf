
provider "aws" {
  region = "us-east-1"
}

# Get default VPC
data "aws_vpc" "default" {
  default = true
}

# Security Group
resource "aws_security_group" "web_sg" {
  name        = "angular-web-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = data.aws_vpc.default.id

  # SSH access
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # HTTP access
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# EC2 Instance
resource "aws_instance" "name" {
  ami           = "ami-000d209a4fc9822c4"
  instance_type = "t3.micro"

  key_name = "dev1"

  vpc_security_group_ids = [
    aws_security_group.web_sg.id
  ]

  associate_public_ip_address = true

  tags = {
    Name = "myinstanceq"
  }
}

# EC2 Public IP
output "ec2_public_ip" {
  value = aws_instance.name.public_ip
}


resource "aws_s3_bucket" "frontend" {
  bucket = "ajay-angular-frontend-2026-demo"
}


output "frontend_bucket_name" {
  description = "S3 bucket name for Angular deployment"
  value       = aws_s3_bucket.frontend.bucket
}
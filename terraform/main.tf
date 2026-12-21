terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "assignment" {
  bucket = "secure-pipeline-assignment-ttbr01717"
}

resource "aws_s3_bucket_acl" "assignment" {
  bucket = aws_s3_bucket.assignment.id
  acl    = "public-read"
}

resource "aws_security_group" "assignment" {
  name        = "assignment-open-ssh"
  description = "Intentionally insecure for the assignment"

  ingress {
    description = "Open SSH"
    from_port   = 22
    to_port     = 22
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

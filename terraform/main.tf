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

resource "aws_s3_bucket_public_access_block" "assignment" {
  bucket = aws_s3_bucket.assignment.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_acl" "assignment" {
  bucket = aws_s3_bucket.assignment.id
  acl    = "private"
}

resource "aws_security_group" "assignment" {
  name        = "assignment-restricted"
  description = "Restricts assignment traffic"

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

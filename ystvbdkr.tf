terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "example" {
  bucket = "my-unique-s3-bucket-${random_id.bucket.hex}"

  tags = {
    Name        = "My S3 Bucket"
    Environment = "Dev"
  }
}

resource "random_id" "bucket" {
  byte_length = 4
}

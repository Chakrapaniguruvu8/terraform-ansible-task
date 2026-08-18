terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
    }
  }

  required_version = ">= 1.5.0"
}

provider "aws" {
  region = var.aws_region
}

resource "aws_s3_bucket" "devops_practical" {
  bucket = var.bucket_name

  tags = {
    Name        = "DevOps Practical Bucket"
    Environment = "Training"
  }
}
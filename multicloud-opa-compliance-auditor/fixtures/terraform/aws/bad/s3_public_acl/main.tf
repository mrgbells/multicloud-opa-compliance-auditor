terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = ">= 5.0" }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "bad_acl" {
  bucket = "example-bad-acl"
  acl    = "public-read"
}

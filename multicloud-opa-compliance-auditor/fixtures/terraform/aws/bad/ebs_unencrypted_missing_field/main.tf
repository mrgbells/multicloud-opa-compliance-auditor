terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = ">= 5.0" }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_ebs_volume" "bad_missing" {
  availability_zone = "us-east-1a"
  size              = 8
  # encrypted omitted (policy requires explicit true)
}

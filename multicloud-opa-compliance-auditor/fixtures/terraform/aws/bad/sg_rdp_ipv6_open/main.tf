terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = ">= 5.0" }
  }
}
provider "aws" { region = "us-east-1" }

resource "aws_security_group_rule" "rdp_ipv6" {
  type               = "ingress"
  from_port          = 3389
  to_port            = 3389
  protocol           = "tcp"
  ipv6_cidr_blocks   = ["::/0"]
  security_group_id  = "sg-123456"
}

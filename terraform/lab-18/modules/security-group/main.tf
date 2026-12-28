terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

resource "aws_security_group" "application" {
  name        = "application-security-group"
  description = "Application security group"

  dynamic "ingress" {
    for_each = var.allowed_ports

    content {
      from_port   = ingress.value
      to_port     = ingress.value
      protocol    = "tcp"
      cidr_blocks = var.allowed_cidr_bloks
    }
  }
}

output "ingress_rules" {
  value = aws_security_group.application.ingress
}
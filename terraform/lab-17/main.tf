terraform {
  required_version = ">= 1.17.0"
}

locals {
  application_name = "${var.environment}-web-application"
}

resource "terraform_data" "application" {
  input = {
    name        = local.application_name
    environment = var.environment
    memory_gb   = var.memory_gb
  }

  lifecycle {
    precondition {
      condition = (
        var.environment != "production" ||
        var.memory_gb >= 8
      )
      error_message = "Production applications require at least 8 GB of memory."
    }
  }
}

output "application_name" {
  value = local.application_name
}

output "application_details" {
  value = terraform_data.application.output
}
terraform {
  required_version = ">= 1.17.0"
}

resource "terraform_data" "application" {
  input = {
    name        = "web-application"
    environment = var.environment
    memory_gb   = var.memory_gb
    encrypted   = var.encrypted
  }

  lifecycle {
    precondition {
      condition = (
        var.environment != "production" ||
        var.memory_gb >= 8
      )

      error_message = "Production applications require at least 8 GB of memory."
    }

    postcondition {
      condition     = self.output.encrypted == true
      error_message = "Application storage must be encrypted."
    }
  }
}

output "application_details" {
  value = terraform_data.application.output
}
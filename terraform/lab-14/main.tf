terraform {
  required_version = ">= 1.17.0"
}

resource "terraform_data" "application" {
  input = "web-application"
}

output "application_id" {
  value = terraform_data.application.id
}

output "application_input" {
  value = terraform_data.application.input
}
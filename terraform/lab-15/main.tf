terraform {
  required_version = ">= 1.17.0"
}

resource "terraform_data" "frontend" {
  input = "web-application"
}

output "application-id" {
  value = terraform_data.frontend.id
}
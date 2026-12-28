terraform {
  required_version = ">= 1.17.0"
}

resource "terraform_data" "application" {
  input = local.application_config
}

output "application_config" {
  value = local.application_config
}
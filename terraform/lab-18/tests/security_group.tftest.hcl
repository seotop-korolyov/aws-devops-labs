mock_provider "aws" {}

run "verify_dynamic_ingress" {
  command = plan

  module {
    source = "./modules/security-group"
  }

  variables {
    allowed_ports = [80, 443, 8080]
  }

  assert {
    condition = length(output.ingress_rules) == 3

    error_message = "Expected three ingress rules."
  }

  assert {
    condition = toset([
      for rule in output.ingress_rules : rule.from_port
    ]) == toset([80, 443, 8080])

    error_message = "Unexpected ingress port configuration."
  }
}

run "verify_empty_ingress" {
  command = plan

  module {
    source = "./modules/security-group"
  }

  variables {
    allowed_ports = []
  }

  override_resource {
    target = aws_security_group.application

    override_during = plan

    values = {
      ingress = []
    }
  }

  assert {
    condition = length(output.ingress_rules) == 0

    error_message = "Expected zero ingress rules."
  }

}
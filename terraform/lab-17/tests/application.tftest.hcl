run "default_application_name" {
  command = plan

  assert {
    condition = (
      output.application_name == "dev-web-application"
    )

    error_message = "The default application name is incorrect."
  }
}

run "production_application_name" {
  command = plan

  variables {
    environment = "production"
    memory_gb   = 8
  }

  assert {
    condition = (
      output.application_name == "production-web-application"
    )

    error_message = "The production application name is incorrect."
  }
}

run "verify_application_details" {
  command = apply

  variables {
    environment = "staging"
    memory_gb   = 6
  }

  assert {
    condition = (
      output.application_details.environment == "staging"
    )

    error_message = "The application environment is incorrect."
  }

  assert {
    condition = (
      output.application_details.memory_gb == 6
    )

    error_message = "The application memory is incorrect."
  }

  assert {
    condition = (
      output.application_details.name == "staging-web-application"
    )

    error_message = "The application name is incorrect."
  }
}
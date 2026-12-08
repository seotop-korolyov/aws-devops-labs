run "reject_invalid_environment" {
  command = plan

  variables {
    environment = "testing"
  }

  expect_failures = [
    var.environment
  ]
}

run "reject_insufficient_memory" {
  command = plan

  variables {
    environment = "dev"
    memory_gb   = 1
  }

  expect_failures = [
    var.memory_gb
  ]
}

run "reject_insufficient_production_memory" {
  command = plan

  variables {
    environment = "production"
    memory_gb   = 4
  }

  expect_failures = [
    terraform_data.application
  ]
}
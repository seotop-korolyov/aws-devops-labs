check "recommended_memory" {
  assert {
    condition = (
      terraform_data.application.output.memory_gb >= 8
    )
    error_message = "Application memory is below the recommended 8 GB."
  }
}
variable "environment" {
  description = "Application deployment environment"
  type        = string
  default     = "dev"

  validation {
    condition = contains(
      ["dev", "staging", "production"],
      var.environment
    )
    error_message = "Invalid deployment environment."
  }
}

variable "memory_gb" {
  description = "Application memory in GB"
  type        = number
  default     = 4

  validation {
    condition     = var.memory_gb >= 2
    error_message = "Application memory must be at least 2 GB."
  }
}
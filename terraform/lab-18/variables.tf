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

variable "applications" {
  description = "Application deployment configurations"

  type = map(object({
    memory_gb             = number
    instance_count        = optional(number, 1)
    monitoring_enabled    = optional(bool, false)
    backup_retention_days = optional(number, 7)
  }))

  default = {

    frontend = {
      memory_gb = 2
    }

    backend = {
      memory_gb          = 4
      instance_count     = 2
      monitoring_enabled = true
    }

    database = {
      memory_gb             = 8
      backup_retention_days = 30
    }
  }
}
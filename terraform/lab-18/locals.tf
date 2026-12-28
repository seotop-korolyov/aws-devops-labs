locals {
  environment_configs = {
    dev = {
      instance_count        = 1
      memory_gb             = 2
      monitoring_enabled    = false
      backup_retention_days = 1
    }

    staging = {
      instance_count        = 2
      memory_gb             = 4
      monitoring_enabled    = true
      backup_retention_days = 7
    }

    production = {
      instance_count        = 3
      memory_gb             = 8
      monitoring_enabled    = true
      backup_retention_days = 30
    }
  }

  selected_config = local.environment_configs[var.environment]

  application_config = {
    environment           = var.environment
    instance_count        = local.selected_config.instance_count
    memory_gb             = local.selected_config.memory_gb
    monitoring_enabled    = local.selected_config.monitoring_enabled
    backup_retention_days = local.selected_config.backup_retention_days
  }

  memory_by_environment = {
    for name, config in local.environment_configs :
    name => config.memory_gb
  }

  monitored_environments = [
    for name, config in local.environment_configs :
    name if config.monitoring_enabled
  ]

  total_memory_by_environment = {
    for name, config in local.environment_configs :
    name => config.memory_gb * config.instance_count
  }

  environment_instances = flatten([
    for name, config in local.environment_configs : [
      for i in range(config.instance_count) : {
        name        = "${name}-${i + 1}"
        environment = name
        memory_gb   = config.memory_gb
      }
    ]
  ])

  default_tags = {
    ManagedBy = "Terraform"
    Project   = "DevOps-Learning"
    Owner     = "Infrastructure"
  }

  environment_tags = {
    Environment = var.environment
    Owner       = "Platform_Team"
  }

  common_tags = merge(
    local.default_tags,
    local.environment_tags
  )

  instances_by_name = {
    for instance in local.environment_instances :
    instance.name => {
      environment = instance.environment,
      memory_gb   = instance.memory_gb
    }
  }

  instance_memory = {
    for instance in local.environment_instances :
    instance.name => instance.memory_gb
  }

  application_total_memory = {
    for name, config in var.applications :
    name => config.memory_gb * config.instance_count
  }

  monitored_applications = [
    for name, config in var.applications :
    name if config.monitoring_enabled
  ]

  application_backup_retention = {
    for name, config in var.applications :
    name => config.backup_retention_days
  }
}

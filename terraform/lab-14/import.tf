resource "terraform_data" "database" {
  input = "production_database"
}

import {
  to = terraform_data.database
  id = "existing-db-id"
}

output "database_id" {
  value = terraform_data.database.id
}
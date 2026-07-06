output "id" {
  value = databricks_service_principal.this.id
}

output "application_id" {
  value = databricks_service_principal.this.application_id
}

output "secret" {
  value     = var.create_secret ? databricks_service_principal_secret.this[0].secret : null
  sensitive = true
}

resource "databricks_service_principal" "this" {
  display_name = var.display_name
}

resource "databricks_service_principal_secret" "this" {
  count                = var.create_secret ? 1 : 0
  service_principal_id = databricks_service_principal.this.id
}

resource "databricks_system_schema" "this" {
  schema = var.schema
  state  = var.state
}

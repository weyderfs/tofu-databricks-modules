resource "databricks_catalog_workspace_binding" "this" {
  catalog_name = var.catalog_name
  workspace_id = var.workspace_id
  binding_type = var.binding_type
}

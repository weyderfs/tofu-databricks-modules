resource "databricks_schema" "this" {
  catalog_name = var.catalog_name
  name         = var.name
  comment      = var.comment
  storage_root = var.storage_root
  properties   = var.properties
  owner        = var.owner
}

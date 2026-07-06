resource "databricks_catalog" "this" {
  name          = var.name
  comment       = var.comment
  storage_root  = var.storage_root
  properties    = var.properties
  owner         = var.owner
  force_destroy = var.force_destroy
}

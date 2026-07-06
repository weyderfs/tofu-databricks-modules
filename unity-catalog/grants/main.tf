resource "databricks_grants" "this" {
  metastore          = var.metastore
  catalog            = var.catalog
  schema             = var.schema
  external_location  = var.external_location
  storage_credential = var.storage_credential
  volume             = var.volume
  table              = var.table

  dynamic "grant" {
    for_each = var.grants
    content {
      principal  = grant.value.principal
      privileges = grant.value.privileges
    }
  }
}

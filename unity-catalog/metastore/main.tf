resource "databricks_metastore" "this" {
  name          = var.name
  region        = var.aws_region
  storage_root  = var.storage_root
  force_destroy = var.force_destroy
  owner         = var.owner

  delta_sharing_scope                               = var.delta_sharing_scope
  delta_sharing_recipient_token_lifetime_in_seconds = var.delta_sharing_recipient_token_lifetime_in_seconds
}

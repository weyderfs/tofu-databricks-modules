resource "databricks_storage_credential" "this" {
  name         = var.name
  comment      = var.comment
  owner        = var.owner
  metastore_id = var.metastore_id

  aws_iam_role {
    role_arn = var.role_arn
  }

  skip_validation = var.skip_validation

  dynamic "provider_config" {
    for_each = var.workspace_id != null ? [var.workspace_id] : []
    content {
      workspace_id = provider_config.value
    }
  }
}

resource "databricks_metastore_data_access" "this" {
  metastore_id = var.metastore_id
  name         = var.name
  is_default   = var.is_default

  aws_iam_role {
    role_arn = var.role_arn
  }
}

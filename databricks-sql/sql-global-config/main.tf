resource "databricks_sql_global_config" "this" {
  security_policy           = var.security_policy
  enable_serverless_compute = var.enable_serverless_compute
}

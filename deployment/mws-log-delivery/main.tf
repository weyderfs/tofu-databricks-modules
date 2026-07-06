resource "databricks_mws_log_delivery" "this" {
  account_id               = var.account_id
  config_name              = var.config_name
  log_type                 = var.log_type
  output_format            = var.output_format
  status                   = var.status
  credentials_id           = var.credentials_id
  storage_configuration_id = var.storage_configuration_id
  delivery_path_prefix     = var.delivery_path_prefix
  workspace_ids_filter     = length(var.workspace_ids) > 0 ? var.workspace_ids : null
}

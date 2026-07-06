variable "account_id" {
  type        = string
  description = "(Required) Databricks account ID."
}

variable "config_name" {
  type        = string
  description = "(Required) Name of the log delivery configuration."
}

variable "log_type" {
  type        = string
  description = "(Required) Type of log delivery. Valid values: AUDIT_LOGS, BILLABLE_USAGE."
}

variable "output_format" {
  type        = string
  description = "(Required) Output format for the log delivery. Valid values: JSON, CSV."
}

variable "status" {
  type        = string
  default     = "ENABLED"
  description = "(Optional) Status of the log delivery configuration. Valid values: ENABLED, DISABLED."
}

variable "credentials_id" {
  type        = string
  description = "(Required) ID of the MWS credentials configuration."
}

variable "storage_configuration_id" {
  type        = string
  description = "(Required) ID of the MWS storage configuration."
}

variable "delivery_path_prefix" {
  type        = string
  description = "(Required) Prefix for the delivery path in the S3 bucket."
}

variable "workspace_ids" {
  type        = list(number)
  default     = []
  description = "(Optional) List of workspace IDs to filter log delivery. If empty, logs are delivered to all workspaces."
}

variable "account_id" {
  type        = string
  description = "(Required) Databricks account ID."
}

variable "storage_configuration_name" {
  type        = string
  description = "(Required) Name of the MWS storage configuration."
}

variable "bucket_name" {
  type        = string
  description = "(Required) Name of the S3 bucket for log delivery."
}

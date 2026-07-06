variable "account_id" {
  type        = string
  description = "(Required) Databricks account ID."
}

variable "credentials_name" {
  type        = string
  description = "(Required) Name of the MWS credentials configuration."
}

variable "role_arn" {
  type        = string
  description = "(Required) ARN of the IAM role granted to Databricks for log delivery."
}

variable "metastore_id" {
  type        = string
  description = "(Required) ID of the metastore to attach the data access configuration to."
}

variable "name" {
  type        = string
  description = "(Required) Name of the data access configuration."
}

variable "role_arn" {
  type        = string
  description = "(Required) ARN of the AWS IAM role used as the storage credential."
}

variable "is_default" {
  type        = bool
  default     = false
  description = "(Optional) Whether this data access configuration is the metastore default."
}

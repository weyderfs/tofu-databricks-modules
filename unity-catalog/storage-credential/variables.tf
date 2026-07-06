variable "name" {
  type        = string
  description = "(Required) Name of the storage credential."
}

variable "role_arn" {
  type        = string
  description = "(Required) ARN of the AWS IAM role for the storage credential."
}

variable "comment" {
  type        = string
  default     = null
  description = "(Optional) Free-form text describing the storage credential."
}

variable "skip_validation" {
  type        = bool
  default     = false
  description = "(Optional) Whether to skip validation of the storage credential on creation."
}

variable "owner" {
  type        = string
  default     = null
  description = "(Optional) Principal (user email or group display name) that owns the storage credential. When null, ownership is left unchanged."
}

variable "metastore_id" {
  type        = string
  default     = null
  description = "(Optional) Metastore ID. Required when using an account-level provider; ignored when using a workspace-level provider."
}

variable "workspace_id" {
  type        = string
  default     = null
  description = "(Optional) Workspace ID that owns the resource lifecycle. Required when using an account-level provider (via provider_config); ignored when using a workspace-level provider."
}

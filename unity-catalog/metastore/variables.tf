variable "name" {
  type        = string
  description = "(Required) Name of the Unity Catalog metastore."
}

variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "(Optional) AWS region where the metastore is deployed."
}

variable "storage_root" {
  type        = string
  default     = null
  description = "(Optional) S3 URI used as the metastore storage root (e.g. s3://bucket/prefix)."
}

variable "force_destroy" {
  type        = bool
  default     = false
  description = "(Optional) Whether to allow deletion of the metastore even when it is not empty."
}

variable "owner" {
  type        = string
  default     = null
  description = "(Optional) Principal (user email or group display name) that owns the metastore. Owners have full admin permissions over the metastore and all its catalogs. When null, ownership is left unchanged."
}

variable "delta_sharing_scope" {
  type        = string
  default     = "INTERNAL"
  description = "(Optional) Delta Sharing scope. Valid values: INTERNAL, INTERNAL_AND_EXTERNAL."
}

variable "delta_sharing_recipient_token_lifetime_in_seconds" {
  type        = number
  default     = 0
  description = "(Optional) Expiration duration for Delta Sharing recipient tokens in seconds. 0 means no expiration."
}

variable "name" {
  type        = string
  description = "(Required) Name of the external location."
}

variable "url" {
  type        = string
  description = "(Required) S3 URL for the external location (e.g. s3://bucket-name/path)."
}

variable "credential_name" {
  type        = string
  description = "(Required) Name of the storage credential used by this external location."
}

variable "comment" {
  type        = string
  default     = null
  description = "(Optional) Free-form text describing the external location."
}

variable "owner" {
  type        = string
  default     = null
  description = "(Optional) Username, group name, or service principal application_id that owns the external location. Defaults to the identity that created the resource."
}

variable "force_destroy" {
  type        = bool
  default     = false
  description = "(Optional) Whether to force deletion of the external location even if it contains data."
}

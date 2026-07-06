variable "name" {
  type        = string
  description = "(Required) Name of the volume."
}

variable "catalog_name" {
  type        = string
  description = "(Required) Name of the parent catalog."
}

variable "schema_name" {
  type        = string
  description = "(Required) Name of the parent schema."
}

variable "volume_type" {
  type        = string
  description = "(Required) Volume type. Valid values: MANAGED, EXTERNAL."
}

variable "storage_location" {
  type        = string
  default     = null
  description = "(Optional) S3 URL for the volume storage location. Required for EXTERNAL volumes."
}

variable "comment" {
  type        = string
  default     = null
  description = "(Optional) Free-form text describing the volume."
}

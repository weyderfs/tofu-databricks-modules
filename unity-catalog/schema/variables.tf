variable "catalog_name" {
  type        = string
  description = "(Required) Name of the parent catalog."
}

variable "name" {
  type        = string
  description = "(Required) Name of the schema."
}

variable "storage_root" {
  type        = string
  default     = null
  description = "(Optional) S3 URL used as the managed storage root for the schema."
}

variable "comment" {
  type        = string
  default     = null
  description = "(Optional) Free-form text describing the schema."
}

variable "properties" {
  type        = map(string)
  default     = {}
  description = "(Optional) Extensible key-value metadata for the schema."
}

variable "owner" {
  type        = string
  default     = null
  description = "(Optional) Username, group name, or service principal application_id that owns the schema. Defaults to the identity that created the resource."
}

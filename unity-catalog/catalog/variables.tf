variable "name" {
  type        = string
  description = "(Required) Name of the catalog."
}

variable "storage_root" {
  type        = string
  default     = null
  description = "(Optional) S3 URL used as the managed storage root for the catalog."
}

variable "comment" {
  type        = string
  default     = null
  description = "(Optional) Free-form text describing the catalog."
}

variable "properties" {
  type        = map(string)
  default     = {}
  description = "(Optional) Extensible key-value metadata for the catalog."
}

variable "owner" {
  type        = string
  default     = null
  description = "(Optional) Username, group name, or service principal application_id that owns the catalog. Defaults to the identity that created the resource."
}

variable "force_destroy" {
  type        = bool
  default     = false
  description = "(Optional) When true, allows deleting the catalog even if it contains non-empty schemas (drops them cascadingly)."
}

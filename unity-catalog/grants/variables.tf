variable "grants" {
  type = list(object({
    principal  = string
    privileges = list(string)
  }))
  description = "(Required) List of grants to apply. Each entry specifies a principal and a list of privileges."
}

variable "metastore" {
  type        = string
  default     = null
  description = "(Optional) ID of the metastore to grant privileges on."
}

variable "catalog" {
  type        = string
  default     = null
  description = "(Optional) Name of the catalog to grant privileges on."
}

variable "schema" {
  type        = string
  default     = null
  description = "(Optional) Fully qualified name of the schema to grant privileges on (e.g. catalog.schema)."
}

variable "external_location" {
  type        = string
  default     = null
  description = "(Optional) Name of the external location to grant privileges on."
}

variable "storage_credential" {
  type        = string
  default     = null
  description = "(Optional) Name of the storage credential to grant privileges on."
}

variable "volume" {
  type        = string
  default     = null
  description = "(Optional) Fully qualified name of the volume to grant privileges on."
}

variable "table" {
  type        = string
  default     = null
  description = "(Optional) Fully qualified name of the table to grant privileges on."
}

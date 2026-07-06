variable "catalog_name" {
  type        = string
  description = "(Required) Name of the catalog to bind to the workspace."
}

variable "workspace_id" {
  type        = string
  description = "(Required) ID of the workspace to bind the catalog to."
}

variable "binding_type" {
  type        = string
  default     = "BINDING_TYPE_READ_WRITE"
  description = "(Optional) Binding type. Valid values: BINDING_TYPE_READ_WRITE, BINDING_TYPE_READ_ONLY."
}

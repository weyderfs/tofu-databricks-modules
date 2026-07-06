variable "metastore_id" {
  type        = string
  description = "(Required) ID of the metastore to assign to the workspace."
}

variable "workspace_id" {
  type        = string
  description = "(Required) ID of the workspace to assign the metastore to."
}

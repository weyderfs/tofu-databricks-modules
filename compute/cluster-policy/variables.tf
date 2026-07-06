variable "name" {
  type        = string
  description = "(Required) Name of the cluster policy."
}

variable "definition" {
  type        = string
  description = "(Required) Policy definition as a JSON string."
}

variable "max_clusters_per_user" {
  type        = number
  default     = null
  description = "(Optional) Maximum number of clusters allowed per user. Null means no limit."
}

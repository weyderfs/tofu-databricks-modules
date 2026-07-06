variable "display_name" {
  type        = string
  description = "(Required) Display name of the group."
}

variable "members" {
  type        = list(string)
  default     = []
  description = "(Optional) List of user emails (user_name) that must belong to the group. Each user must already exist in the Databricks account."
}

variable "service_principals" {
  type        = list(string)
  default     = []
  description = "(Optional) List of service principal application IDs (client_id) that must belong to the group. Each service principal must already exist in the Databricks account."
}

variable "external_id" {
  type        = string
  default     = null
  description = "(Optional) ID of the group in an external identity provider (used for SCIM sync)."
}

variable "allow_cluster_create" {
  type        = bool
  default     = false
  description = "(Optional) Allow group members to create clusters. Applies at workspace level."
}

variable "allow_instance_pool_create" {
  type        = bool
  default     = false
  description = "(Optional) Allow group members to create instance pools. Applies at workspace level."
}

variable "databricks_sql_access" {
  type        = bool
  default     = false
  description = "(Optional) Grant Databricks SQL access to group members."
}

variable "workspace_access" {
  type        = bool
  default     = false
  description = "(Optional) Grant workspace access to group members."
}

variable "force" {
  type        = bool
  default     = false
  description = "(Optional) Ignore existing groups with the same display name and take them over instead of failing."
}

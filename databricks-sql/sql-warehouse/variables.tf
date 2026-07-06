variable "name" {
  type        = string
  description = "(Required) Name of the SQL warehouse."
}

variable "cluster_size" {
  type        = string
  description = "(Required) Size of the SQL warehouse cluster. Valid values: 2X-Small, X-Small, Small, Medium, Large, X-Large, 2X-Large, 3X-Large, 4X-Large."
}

variable "warehouse_type" {
  type        = string
  default     = "SERVERLESS"
  description = "(Optional) Warehouse type. Valid values: SERVERLESS, PRO, CLASSIC."
}

variable "max_num_clusters" {
  type        = number
  default     = 1
  description = "(Optional) Maximum number of clusters for multi-cluster warehouses."
}

variable "min_num_clusters" {
  type        = number
  default     = 1
  description = "(Optional) Minimum number of clusters for multi-cluster warehouses."
}

variable "auto_stop_mins" {
  type        = number
  default     = 10
  description = "(Optional) Minutes of inactivity before the warehouse auto-stops."
}

variable "enable_photon" {
  type        = bool
  default     = true
  description = "(Optional) Whether to enable Photon query engine."
}

variable "spot_instance_policy" {
  type        = string
  default     = null
  description = "(Optional) Spot instance policy. Valid values: COST_OPTIMIZED, RELIABILITY_OPTIMIZED. Not applicable to serverless warehouses."
}

variable "enable_serverless_compute" {
  type        = bool
  default     = false
  description = "(Optional) Whether to enable serverless compute for the SQL warehouse. Requires warehouse_type = PRO."
}

variable "tags" {
  type = list(object({
    key   = string
    value = string
  }))
  default     = []
  description = "(Optional) List of custom tags to apply to the SQL warehouse."
}

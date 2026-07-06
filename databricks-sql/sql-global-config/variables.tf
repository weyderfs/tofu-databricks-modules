variable "security_policy" {
  type        = string
  default     = "DATA_ACCESS_CONTROL"
  description = "(Optional) Security policy for SQL warehouses. Valid values: DATA_ACCESS_CONTROL, PASSTHROUGH."
}

variable "enable_serverless_compute" {
  type        = bool
  default     = true
  description = "(Optional) Whether to enable serverless compute as the default for SQL warehouses."
}

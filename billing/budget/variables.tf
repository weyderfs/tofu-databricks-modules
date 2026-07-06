variable "name" {
  type        = string
  description = "(Required) Display name of the budget."
}

variable "quantity_threshold" {
  type        = number
  description = "(Required) Budget threshold amount in the configured quantity type."
}

variable "alert_email" {
  type        = string
  description = "(Required) Email address to receive budget alert notifications."
}

variable "workspace_ids" {
  type        = list(string)
  description = "(Required) List of workspace IDs to include in the budget filter."
}

variable "time_period" {
  type        = string
  default     = "MONTH"
  description = "(Optional) Time period for the budget alert. Valid values: MONTH."
}

variable "trigger_type" {
  type        = string
  default     = "CUMULATIVE_SPENDING_EXCEEDED"
  description = "(Optional) Trigger type for the budget alert. Valid values: CUMULATIVE_SPENDING_EXCEEDED."
}

variable "quantity_type" {
  type        = string
  default     = "LIST_PRICE_DOLLARS_USD"
  description = "(Optional) Quantity type for the budget threshold. Valid values: LIST_PRICE_DOLLARS_USD."
}

variable "action_type" {
  type        = string
  default     = "EMAIL_NOTIFICATION"
  description = "(Optional) Action type for the budget alert. Valid values: EMAIL_NOTIFICATION."
}

variable "filter_tags" {
  type = list(object({
    key    = string
    values = list(string)
  }))
  default     = []
  description = "(Optional) List of tag filters to apply to the budget."
}

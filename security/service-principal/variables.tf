variable "display_name" {
  type        = string
  description = "(Required) Display name of the service principal."
}

variable "create_secret" {
  type        = bool
  default     = true
  description = "(Optional) Whether to create an OAuth secret for the service principal."
}

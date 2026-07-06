variable "label" {
  type        = string
  description = "(Required) Human-readable label for the IP access list."
}

variable "list_type" {
  type        = string
  description = "(Required) Type of IP access list. Valid values: ALLOW, BLOCK."
}

variable "ip_addresses" {
  type        = list(string)
  description = "(Required) List of IP addresses or CIDR blocks."
}

variable "enabled" {
  type        = bool
  default     = true
  description = "(Optional) Whether the IP access list is enabled."
}

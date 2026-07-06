variable "schema" {
  type        = string
  description = "(Required) Name of the system schema to enable. Valid values: access, billing, compute, lineage, marketplace, operational_data."
}

variable "state" {
  type        = string
  default     = "enable"
  description = "(Optional) State of the system schema. Valid values: enable, disable."
}

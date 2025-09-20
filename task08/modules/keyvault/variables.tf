variable "name" {
  type        = string
  description = "value"
}

variable "location" {
  type        = string
  description = "value"
}

variable "resource_group_name" {
  type        = string
  description = "value"
}

variable "sku_name" {
  type        = string
  default     = "standard"
  description = "value"
}

variable "tags" {
  type        = map(string)
  description = "value"
}

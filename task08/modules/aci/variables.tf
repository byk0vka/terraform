variable "location" {
  type        = string
  description = "asda"
}

variable "name" {
  type        = string
  description = "qweq"
}

variable "cpu" {
  type        = number
  default     = 1
  description = "1231"
}

variable "image" {
  type        = string
  description = "qweqq"
}

variable "memory" {
  type        = number
  default     = 1.5
  description = "number"
}

variable "resource_group_name" {
  type        = string
  description = "opfgh"
}

variable "environment_variables" {
  type        = map(string)
  description = "asa"
}

variable "secure_environment_variables" {
  sensitive   = true
  type        = map(string)
  description = "asa"
}

variable "acr_login_server" {
  type        = string
  description = "value"
}

variable "acr_admin_username" {
  type        = string
  description = "value"
}

variable "acr_admin_password" {
  sensitive   = true
  type        = string
  description = "value"
}

variable "tags" {
  type        = map(string)
  description = "value"
}

variable "dns_name_label" {
  type        = string
  description = "value"
}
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

variable "capacity" {
  type        = number
  default     = 2
  description = "value"
}

variable "family" {
  type        = string
  default     = "C"
  description = "asda"
}

variable "sku_name" {
  type        = string
  default     = "Basic"
  description = "value"
}

variable "keyvault_id" {
  type        = string
  description = "Key Vault ID to store secrets"
}

variable "redis_hostname_secret_name" {
  type        = string
  default     = "redis-hostname"
  description = "value"
}

variable "redis_primary_key_secret_name" {
  type        = string
  default     = "redis-primary-key"
  description = "value"
}

variable "tags" {
  type        = map(string)
  description = "value"
}

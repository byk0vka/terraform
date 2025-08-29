variable "rg_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure location for all resources"
  type        = string
  default     = "East US"
}

variable "student_email" {
  description = "Email of the student (used in tags)"
  type        = string
}

variable "storageaccount_name" {
  description = "Name of the Storage Account (must be globally unique, lowercase)"
  type        = string
}

variable "vnet_name" {
  description = "Name of the Virtual Network"
  type        = string
}

variable "subnet1_name" {
  description = "Name of the first subnet"
  type        = string
}

variable "subnet2_name" {
  description = "Name of the second subnet"
  type        = string
}

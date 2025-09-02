variable "rg_name" {
  description = "rg naem"
  type        = string
}

variable "vnet_name" {
  description = "nvet name"
  type        = string
}

variable "subnet_name" {
  description = "subnet ame"
  type        = string
}

variable "nic_name" {
  description = "nic name"
  type        = string
}

variable "nsg_name" {
  description = "nsg name"
  type        = string
}

variable "nsg_rule_http" {
  description = "http nsg"
  type        = string
}

variable "nsg_rule_ssh" {
  description = "nsg rules for ssh"
  type        = string
}

variable "public_ip" {
  description = "ip"
  type        = string
}

variable "domain_name_label" {
  description = "dns"
  type        = string
}

variable "vm_name" {
  description = "name"
  type        = string
}

variable "vm_os_version" {
  description = "OS version"
  type        = string
}

variable "vm_SKU" {
  description = "Virtual machine size"
  type        = string
}

variable "student_email" {
  description = "Tag value"
  type        = string
}

variable "vm_admin_username" {
  description = "vm adnim username"
  type        = string
}

variable "vm_password" {
  description = "mv password"
  type        = string
  sensitive   = true
}

variable "ipconfig_name" {
  description = "ipconfig name"
  type        = string
}

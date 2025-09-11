variable "name_prefix" {
  type = string
}

variable "location" {
  type = string
}

variable "login_secret_name" {
  type = string
}

variable "password_secret_name" {
  type = string
}

variable "firewall_name" {
  type = string
}

variable "sku_name" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "verification_ip" {
  type = string
}

variable "administrator_login" {
  type = string
}

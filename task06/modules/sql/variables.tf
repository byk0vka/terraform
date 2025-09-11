variable "resource_group_name" {
  type        = string
  description = "asda"
}

variable "tags" {
  type        = map(string)
  description = "dfgdf"
}

variable "key_vault_id" {
  type        = string
  description = "ertet"
}

variable "login_secret_name" {
  type        = string
  description = "okiogpdg"
}

variable "password_secret_name" {
  type        = string
  description = "trihjort"
}

variable "sql_server" {
  type = object({
    name                = string
    version             = string
    location            = string
    administrator_login = string
  })
  description = "pjkioptr"
}

variable "sql_db" {
  type = object({
    name        = string
    sku_name    = string
    max_size_gb = number
  })
  description = "vbnvb"
}

variable "firewall" {
  type = object({
    name               = string
    allowed_ip_address = string
  })
  description = "sdxcz"
}

variable "allow_azure" {
  type = object({
    name = string
    ips  = string
  })
  description = "oprtoyr"
}
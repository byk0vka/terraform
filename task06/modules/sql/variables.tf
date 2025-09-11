variable "resource_group_name" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "key_vault_id" {
  type = string
}

variable "login_secret_name" {
  type = string
}

variable "password_secret_name" {
  type = string
}

variable "sql_server" {
  type = object({
    name                = string
    version             = string
    location            = string
    administrator_login = string
  })
}

variable "sql_db" {
  type = object({
    name        = string
    sku_name    = string
    max_size_gb = number
  })
}

variable "firewall" {
  type = object({
    name               = string
    allowed_ip_address = string
  })
}

variable "allow_azure" {
  type = object({
    name = string
    ips  = string
  })
}
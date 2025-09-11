variable "service_plan" {
  type = object({
    sku_name = string
    os_type  = string
  })
}

variable "asp_name" {
  type = string
}

variable "app_name" {
  type = string
}

variable "verification_ip" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "dotnet_version" {
  type = string
}

variable "sql_connection_string" {
  type      = string
  sensitive = true
}
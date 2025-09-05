variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
}

variable "resource_groups" {
  description = "Resource groups map"
  type = map(object({
    name     = string
    location = string
  }))
}

variable "app_service_plans" {
  description = "App Service Plans map"
  type = map(object({
    name     = string
    rg_key   = string
    location = string
    sku_name = string
    capacity = number
    os_type  = string
  }))
}

variable "web_apps" {
  description = "Web Apps map"
  type = map(object({
    name               = string
    rg_key             = string
    plan_key           = string
    location           = string
    allow_ip_rule_name = string
    allow_tm_rule_name = string
    verification_ip    = string
  }))
}

variable "traffic_manager" {
  description = "Traffic Manager configuration"
  type = object({
    name           = string
    rg_key         = string
    location       = string
    routing_method = string
    ttl            = number
  })
}

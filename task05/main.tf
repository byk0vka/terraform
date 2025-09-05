module "resource_groups" {
  source   = "./modules/resource_group"
  for_each = var.resource_groups

  name     = each.value.name
  location = each.value.location
  tags     = var.tags
}

module "app_service_plans" {
  source   = "./modules/app_service_plan"
  for_each = var.app_service_plans

  name                = each.value.name
  location            = each.value.location
  resource_group_name = module.resource_groups[each.value.rg_key].name
  sku_name            = each.value.sku_name
  capacity            = each.value.capacity
  os_type             = each.value.os_type
  tags                = var.tags
}

module "web_apps" {
  source   = "./modules/app_service"
  for_each = var.web_apps

  name                = each.value.name
  location            = each.value.location
  resource_group_name = module.resource_groups[each.value.rg_key].name
  service_plan_id     = module.app_service_plans[each.value.plan_key].id
  allow_ip_rule_name  = each.value.allow_ip_rule_name
  allow_tm_rule_name  = each.value.allow_tm_rule_name
  verification_ip     = each.value.verification_ip
  tags                = var.tags
}

locals {
  tm_endpoints = { for k, wa in module.web_apps : k => { name = wa.name, target_resource_id = wa.id, endpoint_location = wa.location } }
}

module "traffic_manager" {
  source              = "./modules/traffic_manager"
  name                = var.traffic_manager.name
  resource_group_name = module.resource_groups[var.traffic_manager.rg_key].name
  routing_method      = var.traffic_manager.routing_method
  ttl                 = var.traffic_manager.ttl
  tags                = var.tags
  endpoints           = local.tm_endpoints
}

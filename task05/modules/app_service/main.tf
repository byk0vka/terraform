locals {
  ip_rules = [
    { name = var.allow_ip_rule_name, action = "Allow", priority = 100, ip_address = "${var.verification_ip}/32", service_tag = null },
    { name = var.allow_tm_rule_name, action = "Allow", priority = 110, ip_address = null, service_tag = "AzureTrafficManager" }
  ]
}

resource "azurerm_windows_web_app" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  service_plan_id     = var.service_plan_id
  https_only          = false

  site_config {
    ip_restriction_default_action = "Deny"

    dynamic "ip_restriction" {
      for_each = local.ip_rules
      content {
        name        = ip_restriction.value.name
        action      = ip_restriction.value.action
        priority    = ip_restriction.value.priority
        ip_address  = ip_restriction.value.ip_address
        service_tag = ip_restriction.value.service_tag
      }
    }
  }

  tags = var.tags
}

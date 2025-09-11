resource "azurerm_service_plan" "service_plan" {
  name                = var.asp_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku_name            = var.service_plan.sku_name
  os_type             = var.service_plan.os_type
  tags                = var.tags
}

resource "azurerm_linux_web_app" "linux" {
  location            = var.location
  name                = var.app_name
  service_plan_id     = azurerm_service_plan.service_plan.id
  resource_group_name = var.resource_group_name
  https_only          = false
  tags                = var.tags

  connection_string {
    name  = "sql_connection"
    type  = "SQLAzure"
    value = var.sql_connection_string
  }

  site_config {
    application_stack {
      dotnet_version = var.dotnet_version
    }

    ip_restriction_default_action = "Deny"

    ip_restriction {
      action     = "Allow"
      ip_address = "${var.verification_ip}/32"
      priority   = 100
    }
  }
}
resource "azurerm_container_group" "aci" {
  location            = var.location
  name                = var.name
  os_type             = "Linux"
  dns_name_label      = var.dns_name_label
  resource_group_name = var.resource_group_name
  ip_address_type     = "Public"

  container {
    cpu    = var.cpu
    image  = var.image
    memory = var.memory
    name   = "${var.name}-app"

    ports {
      port     = 8080
      protocol = "TCP"
    }

    environment_variables        = var.environment_variables
    secure_environment_variables = var.secure_environment_variables
  }

  image_registry_credential {
    server   = var.acr_login_server
    username = var.acr_admin_username
    password = var.acr_admin_password
  }

  tags = var.tags
}
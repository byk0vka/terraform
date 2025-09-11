resource "azurerm_resource_group" "rg" {
  name     = local.resource_group_name
  location = var.location
  tags     = var.tags
}

data "azurerm_key_vault" "kv" {
  name                = local.key_vault_name
  resource_group_name = local.key_vault_rg_name
}

module "sql" {
  source = "./modules/sql"

  sql_server = {
    name                = local.sql_server_name
    location            = azurerm_resource_group.rg.location
    administrator_login = var.administrator_login
    version             = "12.0"
  }
  resource_group_name = azurerm_resource_group.rg.name
  sql_db = {
    name        = local.sql_db_name
    sku_name    = "S2"
    max_size_gb = 50
  }
  tags                 = var.tags
  login_secret_name    = var.login_secret_name
  password_secret_name = var.password_secret_name
  key_vault_id         = data.azurerm_key_vault.kv.id
  allow_azure = {
    name = "allow-azure"
    ips  = "0.0.0.0"
  }
  firewall = {
    name               = var.firewall_name
    allowed_ip_address = var.verification_ip
  }
}

module "webapp" {
  source = "./modules/webapp"

  asp_name            = local.asp_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  service_plan = {
    sku_name = "P0v3"
    os_type  = "Linux"
  }
  app_name              = local.app_name
  sql_connection_string = module.sql.sql_connection_string
  dotnet_version        = "8.0"
  verification_ip       = var.verification_ip
  tags                  = var.tags
}
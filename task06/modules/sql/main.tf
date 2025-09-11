resource "random_password" "sql_password" {
  length = 16
}

resource "azurerm_mssql_server" "sql_server" {
  location                     = var.sql_server.location
  name                         = var.sql_server.name
  resource_group_name          = var.resource_group_name
  version                      = var.sql_server.version
  administrator_login          = var.sql_server.administrator_login
  administrator_login_password = random_password.sql_password.result
  tags                         = var.tags
}

resource "azurerm_mssql_firewall_rule" "firewall" {
  name             = var.firewall.name
  server_id        = azurerm_mssql_server.sql_server.id
  start_ip_address = var.firewall.allowed_ip_address
  end_ip_address   = var.firewall.allowed_ip_address
}

resource "azurerm_mssql_firewall_rule" "allow-azure" {
  name             = var.allow_azure.name
  server_id        = azurerm_mssql_server.sql_server.id
  start_ip_address = var.allow_azure.ips
  end_ip_address   = var.allow_azure.ips
}

resource "azurerm_mssql_database" "sql_db" {
  name        = var.sql_db.name
  server_id   = azurerm_mssql_server.sql_server.id
  tags        = var.tags
  sku_name    = var.sql_db.sku_name
  max_size_gb = var.sql_db.max_size_gb

}

resource "azurerm_key_vault_secret" "sql_login" {
  name         = var.login_secret_name
  key_vault_id = var.key_vault_id
  value        = azurerm_mssql_server.sql_server.administrator_login
  tags         = var.tags
}

resource "azurerm_key_vault_secret" "sql_password" {
  name         = var.password_secret_name
  key_vault_id = var.key_vault_id
  value        = azurerm_mssql_server.sql_server.administrator_login_password
  tags         = var.tags
}

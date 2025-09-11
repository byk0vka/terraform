output "sql_server" {
  value = azurerm_mssql_server.sql_server.name
}

output "sql_db" {
  value = azurerm_mssql_database.sql_db.name
}

output "sql_login" {
  value = azurerm_key_vault_secret.sql_login.value
}

output "sql_password" {
  value = azurerm_key_vault_secret.sql_password.value
}

output "fqdn" {
  value = azurerm_mssql_server.sql_server.fully_qualified_domain_name
}

output "sql_connection_string" {
  value     = "Server=tcp:${azurerm_mssql_server.sql_server.fully_qualified_domain_name},1433;Initial Catalog=${azurerm_mssql_database.sql_db.name};Persist Security Info=False;User ID=${azurerm_mssql_server.sql_server.administrator_login};Password=${azurerm_mssql_server.sql_server.administrator_login_password};MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  sensitive = true
}
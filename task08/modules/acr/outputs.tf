output "login_server" {
  value       = azurerm_container_registry.acr.login_server
  description = "value"
}

output "admin_username" {
  value       = azurerm_container_registry.acr.admin_username
  description = "value"
}

output "admin_password" {
  value       = azurerm_container_registry.acr.admin_password
  description = "value"
}

output "task_id" {
  value       = azurerm_container_registry_task.task.id
  description = "value"
}
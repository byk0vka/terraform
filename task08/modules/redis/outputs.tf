output "hostname" {
  value       = azurerm_redis_cache.this.hostname
  description = "value"
}

output "primary_key" {
  sensitive   = true
  value       = azurerm_redis_cache.this.primary_access_key
  description = "value"
}

output "kv_secret_hostname_id" {
  value       = azurerm_key_vault_secret.hostname.id
  description = "value"
}

output "kv_secret_primary_key_id" {
  value       = azurerm_key_vault_secret.primary_key.id
  description = "value"
}

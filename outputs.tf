output "rg_id" {
  description = "The ID of the resource group"
  value       = azurerm_resource_group.rg.id
}

output "sa_blob_endpoint" {
  description = "The primary blob endpoint for the storage account"
  value       = azurerm_storage_account.sa.primary_blob_endpoint
}

output "vnet_id" {
  description = "The ID of the virtual network"
  value       = azurerm_virtual_network.vnet.id
}

output "vm_public_ip" {
  description = "vm public ip"
  value       = azurerm_public_ip.public_ip.ip_address
}

output "vm_fqdn" {
  description = "idk how to describe this one"
  value       = azurerm_public_ip.public_ip.fqdn
}

output "outbound_ip_address_list" {
  value = azurerm_linux_web_app.linux.outbound_ip_address_list
}

output "hostname" {
  value = azurerm_linux_web_app.linux.default_hostname
}
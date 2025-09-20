output "id" {
  value = azurerm_kubernetes_cluster.this.id
  description = "value"
}

output "kube_config_host" {
  value = azurerm_kubernetes_cluster.this.kube_config[0].host
  description = "value"
}

output "kube_config_cluster_ca_certificate" {
  value = azurerm_kubernetes_cluster.this.kube_config[0].cluster_ca_certificate
  description = "value"
}

output "kube_config_token" {
  sensitive = true
  value     = azurerm_kubernetes_cluster.this.kube_config[0].token
  description = "value"
}

output "kubelet_client_id" {
  value = azurerm_kubernetes_cluster.this.kubelet_identity[0].client_id
  description = "value"
}

output "tenant_id" {
  value = azurerm_kubernetes_cluster.this.identity[0].tenant_id
  description = "value"
}

variable "keyvault_id" {
  type = string
  description = "value"
}

variable "acr_id" {
  type = string
  description = "value"
}
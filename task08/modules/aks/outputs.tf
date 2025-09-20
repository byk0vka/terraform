output "id" {
  value       = azurerm_kubernetes_cluster.k8s.id
  description = "value"
}

output "kube_config_host" {
  value       = azurerm_kubernetes_cluster.k8s.kube_config[0].host
  description = "value"
}

output "kube_config_cluster_ca_certificate" {
  value       = azurerm_kubernetes_cluster.k8s.kube_config[0].cluster_ca_certificate
  description = "value"
}

output "kubelet_client_id" {
  value       = azurerm_kubernetes_cluster.k8s.kubelet_identity[0].client_id
  description = "value"
}

output "tenant_id" {
  value       = azurerm_kubernetes_cluster.k8s.identity[0].tenant_id
  description = "value"
}

output "kube_config_client_key" {
  sensitive   = true
  value       = azurerm_kubernetes_cluster.k8s.kube_config[0].client_key
  description = "value"
}

output "kube_config_client_certificate" {
  value       = azurerm_kubernetes_cluster.k8s.kube_config[0].client_certificate
  description = "value"
}
resource "azurerm_kubernetes_cluster" "k8s" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  dns_prefix          = "${var.name}-dns"

  default_node_pool {
    name                 = var.default_node_pool_name
    node_count           = var.default_node_count
    vm_size              = var.node_size
    os_disk_type         = var.os_disk_type
    type                 = "VirtualMachineScaleSets"
    vnet_subnet_id       = null
    orchestrator_version = null
    os_disk_size_gb      = 30
  }

  identity {
    type = "SystemAssigned"
  }

  key_vault_secrets_provider {
    secret_rotation_enabled = true
  }

  role_based_access_control_enabled = true
  local_account_disabled            = false
  tags                              = var.tags
}

resource "azurerm_role_assignment" "acr_pull" {
  scope                = var.acr_id
  role_definition_name = "Container Registry Repository Contributor"
  principal_id         = azurerm_kubernetes_cluster.k8s.kubelet_identity[0].object_id
}

resource "azurerm_key_vault_access_policy" "aks_kv_secrets" {
  key_vault_id = var.keyvault_id
  tenant_id    = azurerm_kubernetes_cluster.k8s.identity[0].tenant_id
  object_id    = azurerm_kubernetes_cluster.k8s.kubelet_identity[0].object_id
}
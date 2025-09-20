resource "azurerm_resource_group" "rg" {
  name     = local.rg_name
  location = var.location
  tags     = local.common_tags
}

module "keyvault" {
  source              = "./modules/keyvault"
  name                = local.keyvault_name
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  sku_name            = "standard"
  tags                = local.common_tags
}

module "acr" {
  source              = "./modules/acr"
  name                = local.acr_name
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  sku                 = var.acr_sku
  image_name          = local.image_name
  git_repo_url        = var.git_repo_url
  git_branch          = var.git_branch
  git_pat             = var.git_pat
  tags                = local.common_tags
}

module "aks" {
  source                 = "./modules/aks"
  name                   = local.aks_name
  location               = var.location
  resource_group_name    = azurerm_resource_group.rg.name
  default_node_pool_name = "system"
  default_node_count     = 1
  node_size              = "Standard_D2ads_v5"
  os_disk_type           = "Ephemeral"
  keyvault_id            = module.keyvault.id
  acr_id                 = "/subscriptions/${data.azurerm_client_config.current.subscription_id}/resourceGroups/${azurerm_resource_group.rg.name}/providers/Microsoft.ContainerRegistry/registries/${local.acr_name}"
  tags                   = local.common_tags
}

data "azurerm_client_config" "current" {}

module "redis" {
  source                        = "./modules/redis"
  name                          = local.redis_name
  location                      = var.location
  resource_group_name           = azurerm_resource_group.rg.name
  capacity                      = 2
  family                        = "C"
  sku_name                      = "Basic"
  keyvault_id                   = module.keyvault.id
  redis_hostname_secret_name    = "redis-hostname"
  redis_primary_key_secret_name = "redis-primary-key"
  tags                          = local.common_tags
}

data "azurerm_key_vault_secret" "redis_hostname" {
  name         = "redis-hostname"
  key_vault_id = module.keyvault.id
  depends_on   = [module.redis]
}

data "azurerm_key_vault_secret" "redis_primary_key" {
  name         = "redis-primary-key"
  key_vault_id = module.keyvault.id
  depends_on   = [module.redis]
}

module "aci" {
  source              = "./modules/aci"
  name                = local.aci_name
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_name_label      = replace(local.aci_name, "_", "-")
  image               = "${module.acr.login_server}/${local.image_name}:latest"

  acr_login_server   = module.acr.login_server
  acr_admin_username = module.acr.admin_username
  acr_admin_password = module.acr.admin_password

  environment_variables = {
    CREATOR        = "ACI"
    REDIS_PORT     = "6380"
    REDIS_SSL_MODE = "true"
  }

  secure_environment_variables = {
    REDIS_URL = data.azurerm_key_vault_secret.redis_hostname.value
    REDIS_PWD = data.azurerm_key_vault_secret.redis_primary_key.value
  }

  tags = local.common_tags

  depends_on = [
    module.redis,
    module.acr
  ]
}

resource "kubectl_manifest" "spc" {
  yaml_body = templatefile("${path.module}/k8s-manifests/secret-provider.yaml.tftpl", {
    aks_kv_access_identity_id  = module.aks.kubelet_client_id
    kv_name                    = module.keyvault.name
    tenant_id                  = module.aks.tenant_id
    redis_url_secret_name      = "redis-hostname"
    redis_password_secret_name = "redis-primary-key"
  })

  wait       = true
  depends_on = [module.aks]
}

resource "kubectl_manifest" "deployment" {
  yaml_body = templatefile("${path.module}/k8s-manifests/deployment.yaml.tftpl", {
    acr_login_server = module.acr.login_server
    app_image_name   = local.image_name
    image_tag        = "latest"
  })

  wait = true

  wait_for {
    field {
      key   = "status.availableReplicas"
      value = "1"
    }
  }

  depends_on = [
    module.aks,
    kubectl_manifest.spc,
    module.acr
  ]
}

resource "kubectl_manifest" "service" {
  yaml_body = file("${path.module}/k8s-manifests/service.yaml")

  wait = true

  depends_on = [kubectl_manifest.deployment]
}

data "kubernetes_service" "app" {
  metadata {
    name = "cmtr-bc3d1hyo-mod8-app-svc"
  }

  depends_on = [kubectl_manifest.service]
}

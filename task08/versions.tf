terraform {
  required_version = ">= 1.5.7"

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.7.2"
    }

    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.26.0"
    }

    kubectl = {
      source  = "alekc/kubectl"
      version = ">= 2.0.4"
    }

    azurerm = {
      version = ">= 3.110.0, < 4.0.0"
      source  = "hashicorp/azurerm"
    }
  }
}

provider "azurerm" {
  features {}
}

provider "kubernetes" {
  host                   = module.aks.kube_config_host
  cluster_ca_certificate = base64decode(module.aks.kube_config_cluster_ca_certificate)
  client_certificate     = base64decode(module.aks.kube_config_client_certificate)
  client_key             = base64decode(module.aks.kube_config_client_key)
}

provider "kubectl" {
  host                   = module.aks.kube_config_host
  cluster_ca_certificate = base64decode(module.aks.kube_config_cluster_ca_certificate)
  client_certificate     = base64decode(module.aks.kube_config_client_certificate)
  client_key             = base64decode(module.aks.kube_config_client_key)
  load_config_file       = false
}

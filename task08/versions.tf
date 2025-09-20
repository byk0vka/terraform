terraform {
  required_version = ">= 1.5.7"

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.7.2"
    }

    kubernetes = {
      source = "hashicorp/kubernetes"
      version = ">= 2.26.0"
    }

    kubectl = {
      source = "alekc/kubectl"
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
  host = module.aks.kube_config_host
  token = module.aks.kube_config_token
  cluster_ca_certificate = base64decode(module.aks.kube_config_cluster_ca_certificate)
}

provider "kubectl" {
  host                   = module.aks.kube_config_host
  token                  = module.aks.kube_config_token
  cluster_ca_certificate = base64decode(module.aks.kube_config_cluster_ca_certificate)
  load_config_file       = false
}

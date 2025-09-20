resource "azurerm_container_registry" "acr" {
  location            = var.location
  name                = var.name
  resource_group_name = var.resource_group_name
  sku                 = var.sku
  tags                = var.tags
  admin_enabled       = true
}

resource "azurerm_container_registry_task" "task" {
  container_registry_id = azurerm_container_registry.acr.id
  name                  = "${var.name}-task"
  enabled               = true
  platform {
    os = "Linux"
  }

  agent_setting {
    cpu = "2"
  }

  docker_step {
    dockerfile_path      = "application/Dockerfile"
    image_names          = ["${azurerm_container_registry.acr.login_server}/${var.image_name}:{{.Run.ID}}"]
    context_path         = "${var.git_repo_url}#${var.git_branch}:task08"
    context_access_token = var.git_pat
  }
  tags = var.tags


  source_trigger {
    name           = "src"
    events         = ["commit"]
    repository_url = var.git_repo_url # было в source_repository{}
    source_type    = "Github"         # было в source_repository{}
    branch         = var.git_branch   # было в source_repository{}

    authentication {
      token      = var.git_pat
      token_type = "PAT"
    }
  }


}

resource "azurerm_container_registry_task_schedule_run_now" "task_run" {
  container_registry_task_id = azurerm_container_registry_task.task.id
  depends_on                 = [azurerm_container_registry_task.task]
}
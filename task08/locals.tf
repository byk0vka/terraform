locals {
  name_prefix = var.name_prefix

  rg_name       = "${local.name_prefix}-rg"
  aci_name      = "${local.name_prefix}-ci"
  acr_name      = "cmtrbc3d1hyomod8cr"
  aks_name      = "${local.name_prefix}-aks"
  keyvault_name = "${local.name_prefix}-kv"
  redis_name    = "${local.name_prefix}-redis"

  common_tags = merge(
    {
      "Creator" = "umarbek_klichev@epam.com"
    },
    var.tags
  )

  app_name   = "${local.name_prefix}-app"
  image_name = local.app_name
}

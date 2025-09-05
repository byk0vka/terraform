tags = { Creator = "umarbek_klichev@epam.com" }

resource_groups = {
  rg1 = { name = "cmaz-bc3d1hyo-mod5-rg-01", location = "West Europe" }
  rg2 = { name = "cmaz-bc3d1hyo-mod5-rg-02", location = "North Europe" }
  rg3 = { name = "cmaz-bc3d1hyo-mod5-rg-03", location = "Switzerland North" }
}

app_service_plans = {
  asp1 = { name = "cmaz-bc3d1hyo-mod5-asp-01", rg_key = "rg1", location = "westeurope", tier = "PremiumV3", size = "P0v3", capacity = 2, os_type = "Windows" }
  asp2 = { name = "cmaz-bc3d1hyo-mod5-asp-02", rg_key = "rg2", location = "northeurope", tier = "PremiumV3", size = "P1v3", capacity = 1, os_type = "Windows" }
}

web_apps = {
  app1 = { name = "cmaz-bc3d1hyo-mod5-app-01", rg_key = "rg1", plan_key = "asp1", location = "West Europe", allow_ip_rule_name = "allow-ip", allow_tm_rule_name = "allow-tm", verification_ip = "18.153.146.156" }
  app2 = { name = "cmaz-bc3d1hyo-mod5-app-02", rg_key = "rg2", plan_key = "asp2", location = "North Europe", allow_ip_rule_name = "allow-ip", allow_tm_rule_name = "allow-tm", verification_ip = "18.153.146.156" }
}

traffic_manager = { name = "cmaz-bc3d1hyo-mod5-traf", rg_key = "rg3", location = "Switzerland North", routing_method = "Performance", ttl = 30 }

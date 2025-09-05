variable "name" {
  description = "The name of the Web App"
  type        = string
}

variable "location" {
  description = "The Azure region for the Web App"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Web App"
  type        = string
}

variable "service_plan_id" {
  description = "The ID of the App Service Plan where this Web App will be hosted"
  type        = string
}

variable "allow_ip_rule_name" {
  description = "Name for the IP allow rule (verification agent)"
  type        = string
}

variable "allow_tm_rule_name" {
  description = "Name for the Traffic Manager service tag allow rule"
  type        = string
}

variable "verification_ip" {
  description = "IP address of the verification agent to allow"
  type        = string
}

variable "tags" {
  description = "Tags to apply to the Web App"
  type        = map(string)
  default     = {}
}

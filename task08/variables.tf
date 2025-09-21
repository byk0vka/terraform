variable "name_prefix" {
  type        = string
  default     = "cmtr-bc3d1hyo-mod8"
  description = "Base prefix for resource names"
}

variable "location" {
  type        = string
  default     = "eastus"
  description = "Azure region"
}

variable "acr_sku" {
  type        = string
  default     = "Basic"
  description = "ACR SKU (Basic/Standard/Premium)"
}

variable "git_repo_url" {
  type        = string
  description = "Git repo URL with this code (used by ACR Task)"
}

variable "git_branch" {
  type        = string
  default     = "main"
  description = "value"
}

variable "git_pat" {
  type        = string
  sensitive   = true
  description = "Git Personal Access Token (used as context_access_token in ACR Task)"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Extra tags"
}

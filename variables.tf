variable "project_name" {
  description = "Short project name used in resource naming"
  type        = string
  default     = "appfound"
}

variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition     = contains(["dev", "qa", "prod"], var.environment)
    error_message = "Environment must be dev, qa, or prod."
  }
}

variable "location" {
  description = "Azure region (can be overridden via TF_VAR_location)"
  type        = string
  default     = "centralindia"
}

variable "app_url" {
  description = "Application URL passed from GitHub Repository/Environment Variables"
  type        = string
  default     = "https://dev.example.com"
}

variable "storage_account_name" {
  description = "Globally unique Storage Account name (3-24 lowercase letters/numbers)"
  type        = string
  default     = "stappfounddevaditi01"
}

variable "vnet_address_space" {
  description = "CIDR block for the Virtual Network"
  type        = list(string)
  default     = ["10.10.0.0/16"]
}

variable "subnets" {
  description = "Map of subnets to create inside the Virtual Network"
  type = map(object({
    address_prefixes = list(string)
  }))
}

variable "storage_containers" {
  description = "Set of blob container names to create"
  type        = set(string)
  default     = ["app-logs", "uploads", "backups"]
}

variable "extra_tags" {
  description = "Additional custom tags merged into common_tags"
  type        = map(string)
  default     = {}
}
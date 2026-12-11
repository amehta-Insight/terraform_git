terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-aditi"
    storage_account_name = "sttfstateaditi001"
    container_name       = "tfstate"
    key                  = "app-foundation/dev.terraform.tfstate"
    use_oidc             = true
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "app_rg" {
  name     = "rg-${var.project_name}-${var.environment}"
  location = var.location
  tags     = local.common_tags
}

module "networking" {
  source = "./modules/networking"

  vnet_name           = "vnet-${var.project_name}-${var.environment}"
  location            = azurerm_resource_group.app_rg.location
  resource_group_name = azurerm_resource_group.app_rg.name
  address_space       = var.vnet_address_space
  subnets             = var.subnets
  tags                = local.common_tags
}

module "storage" {
  source = "./modules/storage"

  storage_account_name = var.storage_account_name
  location             = azurerm_resource_group.app_rg.location
  resource_group_name  = azurerm_resource_group.app_rg.name
  containers           = var.storage_containers
  tags                 = local.common_tags
}
output "resource_group_name" {
  description = "Name of the Azure Resource Group"
  value       = azurerm_resource_group.app_rg.name
}

output "vnet_id" {
  description = "ID of the Virtual Network"
  value       = module.networking.vnet_id
}

output "subnet_ids" {
  description = "Map of subnet names to their IDs"
  value       = module.networking.subnet_ids
}

output "storage_account_name" {
  description = "Name of the Storage Account"
  value       = module.storage.storage_account_name
}

output "storage_primary_blob_endpoint" {
  description = "Primary HTTPS blob endpoint"
  value       = module.storage.primary_blob_endpoint
}
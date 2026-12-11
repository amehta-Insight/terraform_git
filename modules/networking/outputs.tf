output "vnet_id" {
  value = azurerm_virtual_network.app_vnet.id
}

output "subnet_ids" {
  value = { for subnet_name, subnet in azurerm_subnet.app_subnets : subnet_name => subnet.id }
}
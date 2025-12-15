# virtual network name 
output "virtual_network_name" {
  description = "virtual network name"
  value       = azurerm_virtual_network.myvnet.name
}

# virtual network ID 
output "virtual_network_id" {
  description = "virtual network ID"
  value       = azurerm_virtual_network.myvnet.id
}

# web subnet name 
output "websubnet_name" {
  description = "web subnet name"
  value       = azurerm_subnet.websubnet.name
}

# web subnet id 
output "websubnet_id" {
  description = "websubnet ID "
  value       = azurerm_subnet.websubnet.id
}

# web subnet nsg name 
output "websubnet_nsg_name" {
  description = "websubnet network security group name"
  value       = azurerm_network_security_group.websubnet_nsg.name
}

# web subnet nsg id 
output "websubnet_nsg_id" {
  description = "web subnet network security group id "
  value       = azurerm_network_security_group.websubnet_nsg.id
}

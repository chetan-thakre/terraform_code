# appsubnet creation 
resource "azurerm_subnet" "appsubnet" {
  name                 = "${local.resource_name_prefix}-${var.app_subnet_name}"
  virtual_network_name = azurerm_virtual_network.myvnet.name
  resource_group_name  = azurerm_resource_group.myRG.name
  address_prefixes     = var.app_subnet_address
}

# appsubnet network security group creation
resource "azurerm_network_security_group" "appsubnet_nsg" {
  location            = azurerm_resource_group.myRG.location
  name                = "${azurerm_subnet.appsubnet.name}-nsg"
  resource_group_name = azurerm_resource_group.myRG.name
}

# appsubnet and nsg association
resource "azurerm_subnet_network_security_group_association" "appsubnet_nsg_association" {
  depends_on                = [azurerm_network_security_rule.app_nsg_rules_inbound]
  subnet_id                 = azurerm_subnet.appsubnet.id
  network_security_group_id = azurerm_network_security_group.appsubnet_nsg.id
}

# local inbound port map variable 
locals {
  app_inbound_ports_map = {
    "100" : "80",
    "110" : "443",
    "120" : "8080",
    "130" : "22"
  }
}

# app subnet security group rules 
resource "azurerm_network_security_rule" "app_nsg_rules_inbound" {
  for_each                    = local.app_inbound_ports_map
  name                        = "Rule-Port-${each.value}"
  priority                    = each.key
  direction                   = "Outbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = each.value
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.myRG.name
  network_security_group_name = azurerm_network_security_group.appsubnet_nsg.name
}
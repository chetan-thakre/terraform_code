# bastionsubnet creation 
resource "azurerm_subnet" "bastionsubnet" {
  name                 = "${local.resource_name_prefix}-${var.bastion_subnet_name}"
  virtual_network_name = azurerm_virtual_network.myvnet.name
  resource_group_name  = azurerm_resource_group.myRG.name
  address_prefixes     = var.bastion_subnet_address
}

# bastionsubnet network security group creation
resource "azurerm_network_security_group" "bastionsubnet_nsg" {
  location            = azurerm_resource_group.myRG.location
  name                = "${azurerm_subnet.bastionsubnet.name}-nsg"
  resource_group_name = azurerm_resource_group.myRG.name
}

# bastionsubnet and nsg association
resource "azurerm_subnet_network_security_group_association" "bastionsubnet_nsg_association" {
  depends_on                = [azurerm_network_security_rule.bastion_nsg_rules_inbound]
  subnet_id                 = azurerm_subnet.bastionsubnet.id
  network_security_group_id = azurerm_network_security_group.bastionsubnet_nsg.id
}

# local inbound port map variable 
locals {
  bastion_inbound_ports_map = {
    "100" : "22",
    "110" : "389"
  }
}

# bastion subnet security group rules 
resource "azurerm_network_security_rule" "bastion_nsg_rules_inbound" {
  for_each                    = local.bastion_inbound_ports_map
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
  network_security_group_name = azurerm_network_security_group.bastionsubnet_nsg.name
}
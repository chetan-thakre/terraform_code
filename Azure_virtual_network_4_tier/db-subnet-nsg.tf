# dbsubnet creation 
resource "azurerm_subnet" "dbsubnet" {
  name                 = "${local.resource_name_prefix}-${var.db_subnet_name}"
  virtual_network_name = azurerm_virtual_network.myvnet.name
  resource_group_name  = azurerm_resource_group.myRG.name
  address_prefixes     = var.db_subnet_address
}

# dbsubnet network security group creation
resource "azurerm_network_security_group" "dbsubnet_nsg" {
  location            = azurerm_resource_group.myRG.location
  name                = "${azurerm_subnet.dbsubnet.name}-nsg"
  resource_group_name = azurerm_resource_group.myRG.name
}

# dbsubnet and nsg association
resource "azurerm_subnet_network_security_group_association" "dbsubnet_nsg_association" {
  depends_on                = [azurerm_network_security_rule.db_nsg_rules_inbound]
  subnet_id                 = azurerm_subnet.dbsubnet.id
  network_security_group_id = azurerm_network_security_group.dbsubnet_nsg.id
}

# local inbound port map variable 
locals {
  db_inbound_ports_map = {
    "100" : "3306",
    "110" : "1433",
    "120" : "5432"
  }
}

# db subnet security group rules 
resource "azurerm_network_security_rule" "db_nsg_rules_inbound" {
  for_each                    = local.db_inbound_ports_map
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
  network_security_group_name = azurerm_network_security_group.dbsubnet_nsg.name
}
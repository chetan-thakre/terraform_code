# Websubnet creation 
resource "azurerm_subnet" "websubnet" {
  name                 = "${local.resource_name_prefix}-${var.web_subnet_name}"
  virtual_network_name = azurerm_virtual_network.myvnet.name
  resource_group_name  = azurerm_resource_group.myRG.name
  address_prefixes     = var.web_subnet_address
}

# Websubnet network security group creation
resource "azurerm_network_security_group" "websubnet_nsg" {
  location            = azurerm_resource_group.myRG.location
  name                = "${azurerm_subnet.websubnet.name}-nsg"
  resource_group_name = azurerm_resource_group.myRG.name
}

# websubnet and nsg association
resource "azurerm_subnet_network_security_group_association" "websubnet_nsg_association" {
  depends_on                = [azurerm_network_security_rule.web_nsg_rules_inbound]
  subnet_id                 = azurerm_subnet.websubnet.id
  network_security_group_id = azurerm_network_security_group.websubnet_nsg.id
}

# local inbound port map variable 
locals {
  web_inbound_ports_map = {
    "100" : "80",
    "110" : "443",
    "120" : "22"
  }
}

# web subnet security group rules 
resource "azurerm_network_security_rule" "web_nsg_rules_inbound" {
  for_each                    = local.web_inbound_ports_map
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
  network_security_group_name = azurerm_network_security_group.websubnet_nsg.name
}
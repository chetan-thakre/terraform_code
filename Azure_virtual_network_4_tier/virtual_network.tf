# Virtual network definition

resource "azurerm_virtual_network" "myvnet" {
  name                = "${local.resource_name_prefix}-${var.vnet_name}"
  resource_group_name = azurerm_resource_group.myRG.name
  location            = azurerm_resource_group.myRG.location
  address_space       = var.vnet_address_space
  tags                = local.common_tags
}
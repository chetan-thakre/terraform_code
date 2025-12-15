# Resource Group 1 
resource "azurerm_resource_group" "myRG" {
  name     = "${local.resource_name_prefix}-${var.resource_group_name}"
  location = var.resource_group_location
  tags     = local.common_tags
}

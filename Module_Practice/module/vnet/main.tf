resource "azurerm_virtual_network" "vnet_module" {
  name                = var.vnet_name
  location            = var.vnet_location
  resource_group_name = var.vnet_resource_group_name
  address_space       = ["10.0.0.0/16"]
}
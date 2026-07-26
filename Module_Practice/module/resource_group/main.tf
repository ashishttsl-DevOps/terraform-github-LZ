resource "azurerm_resource_group" "rg_module" {
  name     = var.rg_name
  location = var.rg_location
}
# output block is used to expose the resource group name and location from this child module to other child modules
# output "rg_output" {
#   value = azurerm_resource_group.rg_module.name
# }
# output "rg_o_location" {
#   value = azurerm_resource_group.rg_module.location
# }
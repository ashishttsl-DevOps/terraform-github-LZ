resource "azurerm_storage_account" "sa_module" {
  name                     = var.sa_name
  resource_group_name      = var.sa_resource_group_name
  location                 = var.sa_location
  account_tier             = "Standard"
  account_replication_type = "GRS"
}
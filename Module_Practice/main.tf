module "rg_module" {
  source      = "./Module/Resource_group"
  rg_name     = var.rg_name1
  rg_location = var.rg_location1
}

module "sa_module" {
  source                 = "./Module/SA"
  sa_name                = var.sa_name1
  sa_resource_group_name = module.rg_module.rg_output
  sa_location            = module.rg_module.rg_o_location
}
module "vnet_module" {
  source                 = "./Module/vnet"
  vnet_name                = var.vnet_name1
  vnet_location            = module.rg_module.rg_o_location
  vnet_resource_group_name = module.rg_module.rg_output
}
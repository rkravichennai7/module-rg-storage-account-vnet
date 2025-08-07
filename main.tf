module "mehul_rg" {
  source = "../child_module/rg"
  rg_name = var.rg_name
  rg_location = var.rg_location
}
module "mehul_storage_account" {
depends_on = [ module.mehul_rg ]
  source = "../child_module/storage"
  rg_name = var.rg_name
  rg_location = var.rg_location
  storage_name = var.storage_name
}

module "mehul_virtual_network" {
  source = "../child_module/vnet"
  depends_on = [ module.mehul_rg ]
  rg_name = var.rg_name
  rg_location = var.rg_location
  vnet_name = var.vnet_name
}


